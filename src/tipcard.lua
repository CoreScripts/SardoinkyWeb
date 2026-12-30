local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("sketch")
local var_0_3 = require("viewport")
local var_0_4 = {}

var_0_4.__index = var_0_4

local var_0_5 = 0.22
local var_0_6 = 22
local var_0_7 = 260
local var_0_8 = 8
local var_0_9 = 18

function var_0_4.new()
	return setmetatable({}, var_0_4)
end

function var_0_4.show(arg_2_0, arg_2_1, arg_2_2, arg_2_3, arg_2_4, arg_2_5)
	if arg_2_1 ~= arg_2_0.key then
		arg_2_0.key, arg_2_0.since = arg_2_1, love.timer.getTime()
		arg_2_0.x, arg_2_0.y = nil
	end

	arg_2_0.text, arg_2_0.ax, arg_2_0.ay, arg_2_0.above = arg_2_2, arg_2_3, arg_2_4, arg_2_5
end

function var_0_4.hide(arg_3_0)
	arg_3_0.key = nil
end

local function var_0_10(arg_4_0, arg_4_1)
	local var_4_0, var_4_1 = arg_4_0:getWrap(arg_4_1, var_0_7 - var_0_8 * 2)
	local var_4_2 = 0

	for iter_4_0, iter_4_1 in ipairs(var_4_1) do
		var_4_2 = math.max(var_4_2, arg_4_0:getWidth(iter_4_1))
	end

	local var_4_3 = math.floor(var_4_2 + var_0_8 * 2 + 4)
	local var_4_4 = #var_4_1 * arg_4_0:getHeight() + var_0_8 + 4

	return var_4_3, var_4_4
end

local function var_0_11(arg_5_0, arg_5_1, arg_5_2)
	local var_5_0, var_5_1 = var_0_3.dims()
	local var_5_2 = var_0_0.clamp(arg_5_0.ax - arg_5_1 / 2, 4, var_5_0 - arg_5_1 - 4)
	local var_5_3 = arg_5_0.ay + var_0_9

	if arg_5_0.above or var_5_3 + arg_5_2 > var_5_1 - 4 then
		return var_5_2, arg_5_0.ay - arg_5_2 - 12, true
	end

	return var_5_2, var_5_3, false
end

local function var_0_12(arg_6_0, arg_6_1, arg_6_2, arg_6_3, arg_6_4, arg_6_5, arg_6_6)
	var_0_0.setColor(var_0_0.INK_FILL, arg_6_6)
	love.graphics.rectangle("fill", arg_6_0, arg_6_1, arg_6_2, arg_6_3)
	math.randomseed(1741)
	var_0_0.setInk(0.6 * arg_6_6)
	love.graphics.setLineWidth(1.6)
	var_0_2.sketchRect(arg_6_0, arg_6_1, arg_6_2, arg_6_3, 0.35, 1)
	love.graphics.setFont(arg_6_5)
	var_0_0.setInk(0.85 * arg_6_6)
	love.graphics.printf(arg_6_4, arg_6_0 + var_0_8, arg_6_1 + var_0_8 / 2 + 2, arg_6_2 - var_0_8 * 2, "center")
end

function var_0_4.draw(arg_7_0)
	if not arg_7_0.key or not arg_7_0.text then
		return
	end

	local var_7_0 = var_0_1.fonts.tiny
	local var_7_1 = love.timer.getTime()
	local var_7_2, var_7_3 = var_0_10(var_7_0, arg_7_0.text)
	local var_7_4, var_7_5, var_7_6 = var_0_11(arg_7_0, var_7_2, var_7_3)

	if not arg_7_0.x then
		arg_7_0.x, arg_7_0.y = var_7_4, var_7_5
	end

	local var_7_7 = math.min(0.05, love.timer.getDelta())

	arg_7_0.x = var_0_0.approach(arg_7_0.x, var_7_4, var_0_6, var_7_7)
	arg_7_0.y = var_0_0.approach(arg_7_0.y, var_7_5, var_0_6, var_7_7)

	local var_7_8 = math.floor(arg_7_0.x)
	local var_7_9 = math.floor(arg_7_0.y)
	local var_7_10 = var_0_0.clamp((var_7_1 - (arg_7_0.since or var_7_1)) / var_0_5, 0, 1)
	local var_7_11 = var_0_0.easeOutBack(var_7_10, 1.9)
	local var_7_12 = (1 - var_7_10) * (var_7_6 and 6 or -6)
	local var_7_13 = var_7_8 + var_7_2 / 2
	local var_7_14 = var_7_9 + var_7_3 / 2

	love.graphics.push()
	love.graphics.translate(var_7_13, var_7_14 + var_7_12)
	love.graphics.scale(var_7_11, var_7_11)
	love.graphics.translate(-var_7_13, -var_7_14)
	var_0_12(var_7_8, var_7_9, var_7_2, var_7_3, arg_7_0.text, var_7_0, var_7_10)
	love.graphics.pop()
	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_4
