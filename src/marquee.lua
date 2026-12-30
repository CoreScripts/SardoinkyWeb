local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("floatingtext")
local var_0_3 = {
	CREAM = {
		0.96,
		0.92,
		0.82
	},
	INK = {
		0.35,
		0.08,
		0.1
	}
}
local var_0_4 = 14
local var_0_5 = 4
local var_0_6 = 2.5
local var_0_7 = 14
local var_0_8 = 6
local var_0_9 = 0.4
local var_0_10 = 0.1
local var_0_11 = 4
local var_0_12

local function var_0_13(arg_1_0, arg_1_1, arg_1_2)
	local var_1_0, var_1_1 = arg_1_0:getDimensions()
	local var_1_2 = arg_1_1 - 2 * var_0_11
	local var_1_3 = arg_1_2 - 2 * var_0_11
	local var_1_4 = var_1_2 / var_0_9
	local var_1_5 = var_1_3 / var_0_9

	if var_0_12 then
		var_0_12:setViewport(0, 0, var_1_4, var_1_5, var_1_0, var_1_1)
	else
		var_0_12 = love.graphics.newQuad(0, 0, var_1_4, var_1_5, var_1_0, var_1_1)
	end

	local var_1_6, var_1_7, var_1_8, var_1_9 = love.graphics.getColorMask()

	love.graphics.setColorMask(var_1_6, var_1_7, var_1_8, false)
	love.graphics.setBlendMode("subtract")
	love.graphics.setColor(1 - var_0_3.INK[1], 1 - var_0_3.INK[2], 1 - var_0_3.INK[3], var_0_10)
	love.graphics.draw(arg_1_0, var_0_12, -var_1_2 / 2, -var_1_3 / 2, 0, var_0_9, var_0_9)
	love.graphics.setBlendMode("alpha")
	love.graphics.setColorMask(var_1_6, var_1_7, var_1_8, var_1_9)
end

local function var_0_14(arg_2_0, arg_2_1, arg_2_2)
	if arg_2_0 < arg_2_1 then
		return -arg_2_1 / 2 + arg_2_0, -arg_2_2 / 2
	elseif arg_2_0 < arg_2_1 + arg_2_2 then
		return arg_2_1 / 2, -arg_2_2 / 2 + (arg_2_0 - arg_2_1)
	elseif arg_2_0 < 2 * arg_2_1 + arg_2_2 then
		return arg_2_1 / 2 - (arg_2_0 - arg_2_1 - arg_2_2), arg_2_2 / 2
	else
		return -arg_2_1 / 2, arg_2_2 / 2 - (arg_2_0 - 2 * arg_2_1 - arg_2_2)
	end
end

local function var_0_15(arg_3_0, arg_3_1, arg_3_2)
	local var_3_0 = 2 * (arg_3_0 + arg_3_1)
	local var_3_1 = math.max(8, math.floor(var_3_0 / var_0_4 / 2) * 2)
	local var_3_2 = arg_3_2 * var_0_7 % var_3_1

	for iter_3_0 = 0, var_3_1 - 1 do
		local var_3_3, var_3_4 = var_0_14(iter_3_0 / var_3_1 * var_3_0, arg_3_0, arg_3_1)
		local var_3_5 = (var_3_2 - iter_3_0) % var_3_1
		local var_3_6 = math.max(0, 1 - var_3_5 / var_0_8)
		local var_3_7 = iter_3_0 % 2 == 0 and var_0_5 or var_0_6

		if var_3_6 > 0 then
			love.graphics.setColor(1, 0.85, 0.45, 0.35 * var_3_6)
			love.graphics.circle("fill", var_3_3, var_3_4, var_3_7 * 2.2, 16)
		end

		love.graphics.setColor(1, 0.55 + 0.4 * var_3_6, 0.3 + 0.35 * var_3_6, 0.6 + 0.4 * var_3_6)
		love.graphics.circle("fill", var_3_3, var_3_4, var_3_7, 12)
	end
end

function var_0_3.draw(arg_4_0, arg_4_1, arg_4_2, arg_4_3, arg_4_4, arg_4_5, arg_4_6)
	var_0_0.setColor(var_0_3.CREAM, 1)
	love.graphics.rectangle("fill", -arg_4_0 / 2, -arg_4_1 / 2, arg_4_0, arg_4_1)

	if arg_4_6 then
		var_0_13(arg_4_6, arg_4_0, arg_4_1)
	end

	math.randomseed(arg_4_5 or 7021)
	var_0_0.setColor(var_0_0.ROYALE, 1)
	love.graphics.setLineWidth(2.6)
	var_0_1.sketchRect(-arg_4_0 / 2, -arg_4_1 / 2, arg_4_0, arg_4_1, 0.5, 2)
	love.graphics.setLineWidth(1.6)
	var_0_15(arg_4_0, arg_4_1, arg_4_4)
	var_0_2.draw(arg_4_2, arg_4_3, -arg_4_3:getWidth(arg_4_2) / 2, 2, var_0_3.INK, 1, 0.4)
	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_3
