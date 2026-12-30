local var_0_0 = require("viewport")
local var_0_1 = require("scenes")
local var_0_2 = require("util")
local var_0_3 = require("resources")
local var_0_4 = require("floatingtext")
local var_0_5 = require("prefs")
local var_0_6 = require("background")
local var_0_7 = require("keyart")
local var_0_8 = {}
local var_0_9 = 14
local var_0_10 = 0.28
local var_0_11 = 0.72
local var_0_12 = "panel.loading"
local var_0_13 = 0
local var_0_14 = 0.45
local var_0_15 = 0.55
local var_0_16 = {
	1,
	1,
	1
}
local var_0_17
local var_0_18
local var_0_19
local var_0_20 = 0
local var_0_21 = 1.8
local var_0_22 = false
local var_0_23 = 0
local var_0_24 = 0
local var_0_25 = ""
local var_0_26 = false
local var_0_27
local var_0_28 = false
local var_0_29
local var_0_30 = {
	0,
	0
}

local function var_0_31(arg_1_0, arg_1_1, arg_1_2)
	if arg_1_0 and arg_1_0:getWidth() == arg_1_1 and arg_1_0:getHeight() == arg_1_2 then
		return arg_1_0
	end

	if arg_1_0 then
		arg_1_0:release()
	end

	return love.graphics.newCanvas(arg_1_1, arg_1_2)
end

local function var_0_32()
	local var_2_0, var_2_1 = love.graphics.getDimensions()

	var_0_17 = var_0_31(var_0_17, var_2_0, var_2_1)
	var_0_18 = var_0_31(var_0_18, var_2_0, var_2_1)
end

local function var_0_33()
	if var_0_17 then
		var_0_17:release()

		var_0_17 = nil
	end

	if var_0_18 then
		var_0_18:release()

		var_0_18 = nil
	end
end

function var_0_8.load()
	var_0_19 = love.graphics.newShader("assets/shaders/tin_peel.glsl")
end

function var_0_8.isActive()
	return var_0_22
end

function var_0_8.audioSilent()
	return var_0_22 and var_0_20 >= var_0_14 and var_0_20 < var_0_15
end

local function var_0_34()
	love.graphics.setCanvas(var_0_18)
	love.graphics.clear(0, 0, 0, 1)

	if var_0_26 then
		love.graphics.setCanvas()

		return
	end

	var_0_7.drawWall()
	var_0_0.apply()
	var_0_7.draw()

	local var_7_0, var_7_1 = var_0_0.dims()
	local var_7_2 = var_0_3.fonts.big
	local var_7_3 = var_7_2:getWidth(var_0_25)

	var_0_4.draw(var_0_25, var_7_2, var_7_0 / 2 - var_7_3 / 2, var_7_1 / 2, var_0_16, 1, 0, love.timer.getTime() - var_0_24)
	var_0_0.unapply()
	love.graphics.setCanvas()
end

local function var_0_35()
	love.graphics.setCanvas({
		var_0_17,
		stencil = true
	})
	love.graphics.clear(var_0_2.DARK_BG[1], var_0_2.DARK_BG[2], var_0_2.DARK_BG[3], 1)
	var_0_6.drawLast()
	var_0_0.apply()
	var_0_1.draw()
	var_0_0.unapply()
	love.graphics.setCanvas()
end

function var_0_8.start(arg_9_0, arg_9_1, arg_9_2)
	if not var_0_19 then
		if arg_9_2 and arg_9_2.onCovered then
			arg_9_2.onCovered()
		end

		return
	end

	if var_0_22 and var_0_27 then
		return
	end

	var_0_28 = arg_9_2 and arg_9_2.fade and true or false
	var_0_26 = (arg_9_2 and arg_9_2.black or var_0_28) and true or false
	var_0_27 = arg_9_2 and arg_9_2.onCovered or nil
	var_0_29 = arg_9_2 and arg_9_2.onDark or nil

	var_0_32()
	var_0_35()

	var_0_20 = 0
	var_0_21 = arg_9_0 or 1.8
	var_0_23 = love.math.random()
	var_0_22 = true
	var_0_24 = love.timer.getTime()
	var_0_25 = arg_9_1 or require("i18n").t(var_0_12)
end

local function var_0_36(arg_10_0)
	if arg_10_0 < 0.5 then
		return 4 * arg_10_0 * arg_10_0 * arg_10_0
	end

	local var_10_0 = -2 * arg_10_0 + 2

	return 1 - var_10_0 * var_10_0 * var_10_0 * 0.5
end

local function var_0_37(arg_11_0)
	if arg_11_0 < var_0_14 then
		return 1 - (1 - var_0_13) * var_0_36(arg_11_0 / var_0_14)
	elseif arg_11_0 < var_0_15 then
		return var_0_13
	else
		local var_11_0 = (arg_11_0 - var_0_15) / (1 - var_0_15)

		return var_0_13 + (1 - var_0_13) * var_0_36(var_11_0)
	end
end

function var_0_8.update(arg_12_0)
	if not var_0_22 then
		return
	end

	var_0_20 = var_0_20 + (arg_12_0 or 0) / var_0_21

	if var_0_29 and var_0_20 >= var_0_10 then
		local var_12_0 = var_0_29

		var_0_29 = nil

		var_12_0()
	end

	if var_0_27 and var_0_20 >= var_0_11 then
		var_0_20 = var_0_11

		local var_12_1 = var_0_27

		var_0_27 = nil

		var_12_1()

		return
	end

	if var_0_20 >= 1 then
		var_0_20 = 1
		var_0_22 = false

		var_0_33()
	end

	if var_0_22 then
		local var_12_2, var_12_3 = love.graphics.getDimensions()

		var_0_18 = var_0_31(var_0_18, var_12_2, var_12_3)

		var_0_34()
	end

	local var_12_4 = var_0_5.get("musicVolume") or 1

	if var_0_3.music and var_0_3.music.bgm then
		var_0_3.music.bgm:setVolume(var_12_4 * var_0_37(var_0_20) * var_0_3.musicFade())
	end
end

local function var_0_38(arg_13_0, arg_13_1, arg_13_2, arg_13_3, arg_13_4)
	love.graphics.setShader(var_0_19)

	var_0_30[1], var_0_30[2] = arg_13_3, arg_13_4

	var_0_19:send("peel", var_0_36(arg_13_1))
	var_0_19:send("screen_size", var_0_30)
	var_0_19:send("seed", var_0_23)
	var_0_19:send("jitter_amp", var_0_9)
	var_0_19:send("direction", arg_13_2)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(arg_13_0, 0, 0)
	love.graphics.setShader()
end

local function var_0_39(arg_14_0, arg_14_1)
	if var_0_20 < var_0_10 then
		local var_14_0 = 1 - var_0_36(var_0_20 / var_0_10)

		love.graphics.setColor(0, 0, 0, 1)
		love.graphics.rectangle("fill", 0, 0, arg_14_0, arg_14_1)
		love.graphics.setColor(var_14_0, var_14_0, var_14_0, 1)
		love.graphics.draw(var_0_17, 0, 0)
	else
		local var_14_1 = 0

		if var_0_20 >= var_0_11 then
			var_14_1 = var_0_36((var_0_20 - var_0_11) / (1 - var_0_11))
		end

		love.graphics.setColor(0, 0, 0, 1 - var_14_1)
		love.graphics.rectangle("fill", 0, 0, arg_14_0, arg_14_1)
	end

	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_40(arg_15_0, arg_15_1)
	if var_0_20 < var_0_10 then
		love.graphics.setColor(1, 1, 1, 1)
		love.graphics.draw(var_0_18, 0, 0)
		var_0_38(var_0_17, var_0_20 / var_0_10, 1, arg_15_0, arg_15_1)
	elseif var_0_20 < var_0_11 then
		love.graphics.setColor(1, 1, 1, 1)
		love.graphics.draw(var_0_18, 0, 0)
	else
		local var_15_0 = (var_0_20 - var_0_11) / (1 - var_0_11)

		var_0_38(var_0_18, var_15_0, -1, arg_15_0, arg_15_1)
	end
end

function var_0_8.draw()
	if not var_0_22 or not var_0_19 then
		return
	end

	local var_16_0, var_16_1 = love.graphics.getDimensions()

	love.graphics.push()
	love.graphics.origin()

	if var_0_28 then
		var_0_39(var_16_0, var_16_1)
	else
		var_0_40(var_16_0, var_16_1)
	end

	love.graphics.pop()
end

return var_0_8
