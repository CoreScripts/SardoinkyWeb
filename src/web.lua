-- Sardoinky web compatibility layer. Loaded before main.lua.
local function makeSteamStub()
    local stub = {}
    local function index(_, key)
        if key == "init" or key == "isSubscribed" then
            return function() return true end
        end
        if key == "restartAppIfNecessary" then
            return function() return false end
        end
        if key == "getPersonaName" then
            return function() return "Web Player" end
        end
        local value = makeSteamStub()
        rawset(stub, key, value)
        return value
    end
    return setmetatable({}, {
        __index = index,
        __call = function() return true end,
        __tostring = function() return "Steam web stub" end,
    })
end

package.preload["luasteam"] = function()
    return makeSteamStub()
end

package.preload["ffi"] = function()
    return makeSteamStub()
end

Steam = makeSteamStub()

local platform = {}
platform.isWeb = true
platform.isDev = false
platform.isSteamDeck = false
platform.isFused = false
platform.os = "Web"
package.preload["platform"] = function()
    return platform
end

if love and love.window and love.window.showMessageBox then
    love.window.showMessageBox = function()
        return 1
    end
end

-- Phones get a smaller backing store: the full-screen passes cost the most there, and the
-- page scales the canvas up to the viewport anyway.
do
    local function pickSize()
        local target

        if type(arg) == "table" then
            for index = 1, #arg do
                if arg[index] == "--res" and type(arg[index + 1]) == "string" then
                    target = arg[index + 1]
                end
            end
        end

        local width, height = (target or ""):match("^(%d+)x(%d+)$")
        width, height = tonumber(width), tonumber(height)

        if not width or not height then
            local ok, screenWidth, screenHeight = pcall(love.window.getDesktopDimensions)

            if not ok or not screenWidth or not screenHeight or screenWidth <= 0 or screenHeight <= 0 then
                return nil
            end

            width = math.max(640, math.min(1280, math.floor(math.min(screenWidth, screenHeight) * 1.5 + 0.5)))
            height = math.floor(width * 9 / 16 + 0.5)
        end

        if width < 320 or height < 180 then
            return nil
        end

        return width, height
    end

    local width, height = pickSize()

    if width and height and love and love.timer and love.timer.step then
        local applied = false
        local step = love.timer.step

        love.timer.step = function(...)
            if not applied then
                applied = true

                local currentWidth, currentHeight = love.graphics.getDimensions()

                if currentWidth ~= width or currentHeight ~= height then
                    local ok, message = pcall(love.window.setMode, width, height, {
                        fullscreen = false,
                        resizable = false,
                        vsync = 1,
                        highdpi = false,
                        usedpiscale = false
                    })
                    print("[web] render size " .. width .. "x" .. height .. (ok and "" or (" (setMode failed: " .. tostring(message) .. ")")))
                end
            end

            return step(...)
        end
    else
        print("[web] render size unchanged at " .. love.graphics.getWidth() .. "x" .. love.graphics.getHeight())
    end
end

-- The web shell keeps its loading bar up until the game has actually presented a frame.
do
    local present = love.graphics.present
    local announced = false
    love.graphics.present = function(...)
        local result = present(...)
        if not announced then
            announced = true
            print("[web] first frame presented")
        end
        return result
    end
end

-- Saves live in the in-memory filesystem until the page pushes them to IndexedDB, and
-- love.js only does that from a beforeunload handler that mobile browsers drop. Tell the
-- page whenever a file is written so it can flush the save right away.
do
    for _, name in ipairs({"write", "remove"}) do
        local original = love.filesystem[name]

        if original then
            love.filesystem[name] = function(...)
                local results = {original(...)}

                print("[web] files changed")

                return unpack(results)
            end
        end
    end

    if love.filesystem.getSaveDirectory then
        print("[web] save directory: " .. tostring(love.filesystem.getSaveDirectory()))
    end
end

if love and love.graphics then
    local ok, renderer, version, vendor = pcall(love.graphics.getRendererInfo)
    if ok then
        print("[web] renderer: " .. tostring(renderer) .. " / " .. tostring(version) .. " / " .. tostring(vendor))
    end
    for _, name in ipairs({"newImage", "newCanvas", "newShader", "newFont"}) do
        local original = love.graphics[name]
        if original then
            love.graphics[name] = function(...)
                local n = select("#", ...)
                local args = {...}
                local result = {pcall(original, unpack(args, 1, n))}
                if not result[1] then
                    local parts = {}
                    for index = 1, n do
                        local value = args[index]
                        parts[#parts + 1] = type(value) == "string" and ('"' .. value .. '"') or type(value)
                    end
                    print("[web] " .. name .. " failed: " .. tostring(result[2]))
                    print("[web] args(" .. n .. "): " .. table.concat(parts, ", "))
                    print(debug.traceback("", 2))
                    error(result[2], 0)
                end
                return unpack(result, 2, #result)
            end
        end
    end
end
