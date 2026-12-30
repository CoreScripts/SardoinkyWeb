local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = {}
local var_0_3 = {
	K = 220,
	POKE = 5,
	PIVOT_UP = 26,
	HOVER_RATE = 10,
	REST = -0.08,
	D = 9,
	FROM_RIGHT = 160,
	MAX = 0.6,
	HOVER_TILT = 0.12,
	SHOW_W = 54,
	PIVOT = {
		0.5,
		0.03
	}
}
local var_0_4 = {
	TILT_D = 10,
	TILT_K = 1800,
	POP_D = 32,
	PUSH = 16,
	POP = 0.3,
	KICK = 6,
	POP_K = 1200
}
local var_0_5 = 0.008333333333333333
local var_0_6 = {
	hovered = false,
	hoverTilt = 0,
	swing = 0,
	acc = 0,
	pivX = 0,
	swingV = 0,
	pivY = 0,
	hoverSide = 1,
	jigglePopV = 0,
	jigglePop = 0,
	jiggleTiltV = 0,
	jiggleTilt = 0
}

local function var_0_7()
	return var_0_3.REST + var_0_6.hoverTilt + var_0_6.swing + var_0_6.jiggleTilt
end

local function var_0_8()
	return require("tierlist").owned()
end

local function var_0_9()
	return var_0_1.images.tierlistBoard
end

local function var_0_10()
	local var_4_0 = var_0_9()

	return var_4_0 and var_0_3.SHOW_W / var_4_0:getWidth() or 1
end

local function var_0_11(arg_5_0)
	var_0_6.jiggleTiltV = var_0_6.jiggleTiltV + (love.math.random() < 0.5 and -1 or 1) * var_0_4.KICK * arg_5_0
	var_0_6.jigglePopV = var_0_6.jigglePopV - var_0_4.PUSH * arg_5_0
end

local function var_0_12(arg_6_0, arg_6_1, arg_6_2, arg_6_3, arg_6_4, arg_6_5)
	arg_6_1 = arg_6_1 + (-arg_6_2 * arg_6_0 - arg_6_3 * arg_6_1) * var_0_5

	return var_0_0.clamp(arg_6_0 + arg_6_1 * var_0_5, arg_6_4, arg_6_5), arg_6_1
end

local function var_0_13()
	var_0_6.swing, var_0_6.swingV = var_0_12(var_0_6.swing, var_0_6.swingV, var_0_3.K, var_0_3.D, -var_0_3.MAX, var_0_3.MAX)
	var_0_6.jiggleTilt, var_0_6.jiggleTiltV = var_0_12(var_0_6.jiggleTilt, var_0_6.jiggleTiltV, var_0_4.TILT_K, var_0_4.TILT_D, -0.5, 0.5)
	var_0_6.jigglePop, var_0_6.jigglePopV = var_0_12(var_0_6.jigglePop, var_0_6.jigglePopV, var_0_4.POP_K, var_0_4.POP_D, -0.5, 2)
end

local function var_0_14(arg_8_0, arg_8_1, arg_8_2, arg_8_3)
	local var_8_0 = var_0_9()

	if not var_8_0 then
		return
	end

	love.graphics.draw(var_8_0, arg_8_0, arg_8_1, arg_8_2, arg_8_3, arg_8_3, var_0_3.PIVOT[1] * var_8_0:getWidth(), var_0_3.PIVOT[2] * var_8_0:getHeight())
end

function var_0_2.drawIcon(arg_9_0, arg_9_1, arg_9_2, arg_9_3, arg_9_4)
	local var_9_0 = var_0_9()

	if not var_9_0 then
		return
	end

	local var_9_1 = 74 * (arg_9_2 or 1) / var_9_0:getWidth()

	if arg_9_4 then
		love.graphics.setColor(0, 0, 0, arg_9_4)
	else
		love.graphics.setColor(1, 1, 1, 1)
	end

	love.graphics.draw(var_9_0, arg_9_0, arg_9_1, arg_9_3 or 0, var_9_1, var_9_1, var_9_0:getWidth() / 2, var_9_0:getHeight() / 2)
end

function var_0_2.draw(arg_10_0, arg_10_1)
	if not var_0_8() then
		var_0_6.seenAt = nil

		return
	end

	var_0_6.pivX, var_0_6.pivY = arg_10_0 - var_0_3.FROM_RIGHT, arg_10_1 - var_0_3.PIVOT_UP

	local var_10_0 = love.timer.getDelta()

	var_0_6.acc = math.min(var_0_6.acc + var_10_0, 0.1)

	while var_0_6.acc >= var_0_5 do
		var_0_6.acc = var_0_6.acc - var_0_5

		var_0_13()
	end

	var_0_6.hoverTilt = var_0_0.approach(var_0_6.hoverTilt, var_0_6.hovered and var_0_6.hoverSide * var_0_3.HOVER_TILT or 0, var_0_3.HOVER_RATE, math.min(var_10_0, 0.1))
	var_0_6.seenAt = love.timer.getTime()

	local var_10_1 = var_0_10() * (1 + var_0_6.jigglePop * var_0_4.POP)

	love.graphics.setColor(0, 0, 0, 0.18)
	var_0_14(var_0_6.pivX + 3, var_0_6.pivY + 4, var_0_7(), var_10_1)
	love.graphics.setColor(1, 1, 1, 1)
	var_0_14(var_0_6.pivX, var_0_6.pivY, var_0_7(), var_10_1)
end

local function var_0_15(arg_11_0, arg_11_1)
	local var_11_0 = var_0_9()

	if not var_11_0 or not var_0_6.seenAt or love.timer.getTime() - var_0_6.seenAt > 0.1 then
		return false
	end

	local var_11_1 = var_0_10()
	local var_11_2 = -var_0_7()
	local var_11_3 = math.cos(var_11_2)
	local var_11_4 = math.sin(var_11_2)
	local var_11_5 = arg_11_0 - var_0_6.pivX
	local var_11_6 = arg_11_1 - var_0_6.pivY
	local var_11_7 = var_11_5 * var_11_3 - var_11_6 * var_11_4 + var_0_3.PIVOT[1] * var_11_0:getWidth() * var_11_1
	local var_11_8 = var_11_5 * var_11_4 + var_11_6 * var_11_3 + var_0_3.PIVOT[2] * var_11_0:getHeight() * var_11_1

	return var_11_7 >= -2 and var_11_8 >= -2 and var_11_7 <= var_11_0:getWidth() * var_11_1 + 2 and var_11_8 <= var_11_0:getHeight() * var_11_1 + 2
end

function var_0_2.hit(arg_12_0, arg_12_1)
	if not var_0_8() then
		var_0_6.hovered = false

		return false
	end

	local var_12_0 = var_0_15(arg_12_0, arg_12_1)

	if var_12_0 and not var_0_6.hovered then
		var_0_6.hoverSide = -var_0_6.hoverSide
	end

	var_0_6.hovered = var_12_0

	return var_12_0
end

function var_0_2.press(arg_13_0, arg_13_1)
	if not var_0_8() or not var_0_15(arg_13_0, arg_13_1) then
		return false
	end

	var_0_6.swingV = var_0_6.swingV + (arg_13_0 < var_0_6.pivX and -1 or 1) * var_0_3.POKE

	var_0_11(1)
	var_0_1.playSfx(var_0_1.sounds.btnClick, true)
	require("scenes").switch("tierlist", {
		back = "game"
	})

	return true
end

function var_0_2.target()
	local var_14_0 = var_0_9()

	if not var_0_8() or not var_14_0 or not var_0_6.seenAt then
		return nil
	end

	local var_14_1 = var_0_10()
	local var_14_2 = var_14_0:getWidth() * var_14_1
	local var_14_3 = var_14_0:getHeight() * var_14_1

	return var_0_6.pivX, var_0_6.pivY + var_14_3 * (0.5 - var_0_3.PIVOT[2]), var_14_2, var_14_3
end

return var_0_2
