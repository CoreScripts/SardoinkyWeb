local var_0_0 = require("util")
local var_0_1 = require("viewport")
local var_0_2 = {}
local var_0_3 = 1.18
local var_0_4 = 70
local var_0_5 = 16
local var_0_6 = 0.18
local var_0_7 = 0.1
local var_0_8 = 200
local var_0_9 = 10
local var_0_10 = 0.018
local var_0_11 = 200
local var_0_12 = 100

var_0_2.CINEMA_MAX = var_0_4
var_0_2.CINEMA_TILT = var_0_10

local var_0_13 = 1
local var_0_14 = 0
local var_0_15 = 0
local var_0_16 = 0
local var_0_17 = {}

function var_0_2.reset()
	var_0_13, var_0_14 = 1, 0
	var_0_15, var_0_16 = 0, 0
	var_0_17 = {}
end

function var_0_2.holdBars(arg_2_0, arg_2_1)
	var_0_17[arg_2_1 or "default"] = arg_2_0 and true or nil
end

function var_0_2.zoom()
	return var_0_13
end

function var_0_2.bars()
	return var_0_15
end

function var_0_2.push(arg_5_0)
	var_0_14 = var_0_14 + arg_5_0
end

function var_0_2.step(arg_6_0, arg_6_1, arg_6_2)
	local var_6_0
	local var_6_1

	if arg_6_1 == "drag" and arg_6_2 then
		var_6_0 = 1 + arg_6_2 * (var_0_3 - 1)
		var_6_1 = var_0_5 + arg_6_2 * (var_0_4 - var_0_5)
	else
		var_6_0, var_6_1 = 1, 0
	end

	if next(var_0_17) then
		var_6_1 = var_0_4
	end

	if arg_6_1 == "spring" then
		var_0_13, var_0_14 = var_0_0.spring(var_0_13, var_0_14, var_6_0, var_0_8, var_0_9, arg_6_0)
		var_0_15, var_0_16 = var_0_0.spring(var_0_15, var_0_16, var_6_1, var_0_8, var_0_9, arg_6_0)

		if var_0_15 < 0 then
			var_0_15 = 0
		end
	else
		local var_6_2 = arg_6_1 == "drag" and var_0_6 or var_0_7

		var_0_13 = var_0_0.lerp(var_0_13, var_6_0, var_6_2)
		var_0_15 = var_0_0.lerp(var_0_15, var_6_1, var_6_2)
		var_0_14 = 0
		var_0_16 = 0
	end
end

local function var_0_18(arg_7_0, arg_7_1, arg_7_2, arg_7_3, arg_7_4, arg_7_5)
	love.graphics.push()
	love.graphics.translate(arg_7_0, arg_7_1)
	love.graphics.rotate(var_0_10)

	if arg_7_2 then
		love.graphics.rectangle("fill", -arg_7_3 / 2, -arg_7_5, arg_7_3, arg_7_4 + arg_7_5)
	else
		love.graphics.rectangle("fill", -arg_7_3 / 2, -arg_7_4, arg_7_3, arg_7_4 + arg_7_5)
	end

	love.graphics.pop()
end

function var_0_2.drawBars()
	if var_0_15 <= 0.5 then
		return
	end

	local var_8_0, var_8_1, var_8_2, var_8_3 = love.graphics.getScissor()

	love.graphics.setScissor()
	love.graphics.push()
	love.graphics.origin()

	local var_8_4, var_8_5 = love.graphics.getDimensions()
	local var_8_6 = var_0_1.scale()
	local var_8_7 = var_0_15 * var_8_6
	local var_8_8 = var_8_4 + var_0_11 * var_8_6 * 2

	love.graphics.setColor(0, 0, 0, 1)
	var_0_18(var_8_4 / 2, 0, true, var_8_8, var_8_7, var_0_12 * var_8_6)
	var_0_18(var_8_4 / 2, var_8_5, false, var_8_8, var_8_7, var_0_12 * var_8_6)
	love.graphics.pop()

	if var_8_0 then
		love.graphics.setScissor(var_8_0, var_8_1, var_8_2, var_8_3)
	end
end

return var_0_2
