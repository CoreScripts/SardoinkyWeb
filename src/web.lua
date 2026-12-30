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
