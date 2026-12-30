local var_0_0 = require("kvfile")
local var_0_1 = require("util")
local var_0_2 = {}
local var_0_3 = "settings.txt"
local var_0_4 = require("platform").isWeb
local var_0_5 = {
	resW = 1280,
	sfxVolume = 1,
	popFlash = true,
	georgeOn = true,
	fullscreen = false,
	vsync = true,
	musicVolume = 1,
	resH = 720,
	crtStrength = 0.67,
	masterVolume = 1,
	crt = false
}

local function var_0_6(arg_1_0)
	return arg_1_0 == "true"
end

local var_0_7 = {
	fullscreen = var_0_6,
	resW = function(arg_2_0)
		return var_0_1.finite(arg_2_0, 1280)
	end,
	resH = function(arg_3_0)
		return var_0_1.finite(arg_3_0, 720)
	end,
	masterVolume = function(arg_4_0)
		return var_0_1.finite(arg_4_0, 1)
	end,
	musicVolume = function(arg_5_0)
		return var_0_1.finite(arg_5_0, 1)
	end,
	sfxVolume = function(arg_6_0)
		return var_0_1.finite(arg_6_0, 1)
	end,
	crt = var_0_6,
	crtStrength = function(arg_7_0)
		return var_0_1.clamp(var_0_1.finite(arg_7_0, 0.67), 0, 1)
	end,
	vsync = var_0_6,
	popFlash = var_0_6,
	georgeOn = var_0_6,
	language = function(arg_8_0)
		return arg_8_0
	end
}

local function var_0_8(arg_9_0)
	local var_9_0 = require("resources")

	if var_9_0.music and var_9_0.music.bgm then
		var_9_0.music.bgm:setVolume(arg_9_0 * var_9_0.musicFade())
	end
end

local function var_0_9(arg_10_0)
	love.audio.setVolume(arg_10_0)
end

local function var_0_10(arg_11_0, arg_11_1)
	local var_11_0, var_11_1 = love.window.getDesktopDimensions()

	if var_11_0 and var_11_1 and var_11_0 > 0 and var_11_1 > 0 then
		local var_11_2 = math.min(1, var_11_0 / arg_11_0, (var_11_1 - 72) / arg_11_1)

		arg_11_0, arg_11_1 = math.floor(arg_11_0 * var_11_2 + 0.5), math.floor(arg_11_1 * var_11_2 + 0.5)
	end

	return arg_11_0, arg_11_1
end

local function var_0_11(arg_12_0, arg_12_1)
	local var_12_0, var_12_1, var_12_2 = love.window.getMode()

	return var_12_0 == arg_12_0 and var_12_1 == arg_12_1 and var_12_2 and not var_12_2.fullscreen and (var_12_2.vsync or 0) ~= 0 == (var_0_5.vsync and true or false)
end

local function var_0_12()
	if var_0_4 then
		return
	end

	if var_0_5.fullscreen then
		if not love.window.getFullscreen() then
			love.window.setFullscreen(true, "desktop")
		end

		return
	end

	local var_13_0, var_13_1 = var_0_10(var_0_5.resW, var_0_5.resH)

	if var_0_11(var_13_0, var_13_1) then
		return
	end

	love.window.setMode(var_13_0, var_13_1, {
		minheight = 540,
		minwidth = 960,
		fullscreen = false,
		resizable = false,
		vsync = var_0_5.vsync and 1 or 0
	})
	require("input").forgetCursor()
end

local var_0_13 = {
	fullscreen = function()
		var_0_12()
	end,
	masterVolume = var_0_9,
	musicVolume = var_0_8,
	crt = function(arg_15_0)
		require("crt").setEnabled(arg_15_0)
	end,
	crtStrength = function(arg_16_0)
		require("crt").setStrength(arg_16_0)
	end,
	vsync = function(arg_17_0)
		love.window.setVSync(arg_17_0 and 1 or 0)
	end,
	language = function(arg_18_0)
		require("i18n").set(arg_18_0)
	end
}

local function var_0_14()
	local var_19_0, var_19_1 = love.window.getDesktopDimensions()

	if not var_0_4 and var_19_0 and var_19_1 and var_19_0 > 0 and var_19_1 > 0 then
		var_0_5.resH = 720
		var_0_5.resW = math.floor(720 * (var_19_0 / var_19_1) + 0.5)
	end

	if require("platform").isSteamDeck then
		var_0_5.fullscreen = true
	end
end

function var_0_2.load()
	if not love.filesystem.getInfo(var_0_3) then
		var_0_14()

		return
	end

	for iter_20_0, iter_20_1 in var_0_0.pairs(var_0_3) do
		local var_20_0 = var_0_7[iter_20_0]

		if var_20_0 then
			var_0_5[iter_20_0] = var_20_0(iter_20_1)
		end
	end

	if var_0_4 then
		var_0_5.fullscreen = false
	end
end

function var_0_2.save()
	var_0_0.dump(var_0_3, var_0_5)
end

function var_0_2.get(arg_22_0)
	return var_0_5[arg_22_0]
end

function var_0_2.set(arg_23_0, arg_23_1, arg_23_2)
	var_0_5[arg_23_0] = arg_23_1

	local var_23_0 = var_0_13[arg_23_0]

	if var_23_0 then
		var_23_0(arg_23_1)
	end

	if not arg_23_2 then
		var_0_2.save()
	end
end

function var_0_2.setResolution(arg_24_0, arg_24_1)
	var_0_5.resW, var_0_5.resH = arg_24_0, arg_24_1

	if not var_0_5.fullscreen then
		var_0_12()
	end

	var_0_2.save()
end

function var_0_2.apply()
	var_0_12()
	var_0_9(var_0_5.masterVolume)
	var_0_8(var_0_5.musicVolume)
	require("crt").setEnabled(var_0_5.crt)
	require("crt").setStrength(var_0_5.crtStrength)
	love.window.setVSync(var_0_5.vsync and 1 or 0)

	local var_25_0 = require("i18n")

	var_25_0.set(var_0_5.language or var_25_0.fromSteam(require("steam").gameLanguage()))
end

return var_0_2
