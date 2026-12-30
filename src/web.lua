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

-- Diagnose GL resource failures with the offending arguments and a traceback.
if love and love.graphics then
    local function describe(value)
        if type(value) == "string" then
            return '"' .. value .. '"'
        end
        return type(value)
    end
    for _, name in ipairs({"newImage", "newCanvas", "newShader", "newFont"}) do
        local original = love.graphics[name]
        if original then
            love.graphics[name] = function(...)
                local result = {pcall(original, ...)}
                if not result[1] then
                    print("[web] love.graphics." .. name .. " failed: " .. tostring(result[2]))
                    local args = {}
                    for index = 1, select("#", ...) do
                        args[#args + 1] = describe((select(index, ...)))
                    end
                    print("[web] args: " .. table.concat(args, ", "))
                    print(debug.traceback("", 2))
                    error(result[2], 0)
                end
                return unpack(result, 2, #result)
            end
        end
    end
    local ok, renderer, version, vendor = pcall(love.graphics.getRendererInfo)
    if ok then
        print("[web] renderer: " .. tostring(renderer) .. " / " .. tostring(version) .. " / " .. tostring(vendor))
    end
    local limits = love.graphics.getSystemLimits()
    for key, value in pairs(limits) do
        print("[web] limit " .. tostring(key) .. " = " .. tostring(value))
    end
end
