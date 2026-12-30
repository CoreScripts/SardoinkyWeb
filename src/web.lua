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

local window = love.window
if window then
    local function identity()
        return true
    end
    window.setMode = identity
    window.setFullscreen = identity
end
