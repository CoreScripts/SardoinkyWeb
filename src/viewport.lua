local var_0_0 = {}
local var_0_1 = 640
local var_0_2 = 1024
local var_0_3 = 1600
local var_0_4 = var_0_2

local function var_0_5()
	local var_1_0 = require("prefs")
	local var_1_1 = var_1_0.get("resW")
	local var_1_2 = var_1_0.get("resH")

	if not var_1_1 or not var_1_2 or not (var_1_2 > 0) then
		return var_0_2
	end

	local var_1_3 = var_0_1 * var_1_1 / var_1_2

	return math.max(var_0_2, math.min(var_0_3, math.floor(var_1_3 + 0.5)))
end

local var_0_6 = -1
local var_0_7 = -1
local var_0_8 = -1
local var_0_9 = 1
local var_0_10 = 0
local var_0_11 = 0

local function var_0_12()
	local var_2_0, var_2_1 = love.graphics.getDimensions()
	local var_2_2 = var_0_5()

	if var_2_0 == var_0_6 and var_2_1 == var_0_7 and var_2_2 == var_0_8 then
		return var_0_9, var_0_10, var_0_11
	end

	var_0_6, var_0_7, var_0_8 = var_2_0, var_2_1, var_2_2
	var_0_4 = var_2_2
	var_0_9 = math.min(var_2_0 / var_0_4, var_2_1 / var_0_1)
	var_0_10 = math.floor((var_2_0 - var_0_4 * var_0_9) * 0.5 + 0.5)
	var_0_11 = 0

	return var_0_9, var_0_10, var_0_11
end

function var_0_0.dims()
	var_0_12()

	return var_0_4, var_0_1
end

function var_0_0.scale()
	return (var_0_12())
end

local function var_0_13()
	local var_5_0, var_5_1, var_5_2 = var_0_12()

	return var_5_1, var_5_2, math.floor(var_0_4 * var_5_0), math.floor(var_0_1 * var_5_0)
end

var_0_0.contentRect = var_0_13

function var_0_0.apply()
	local var_6_0, var_6_1, var_6_2 = var_0_12()

	love.graphics.push()
	love.graphics.translate(var_6_1, var_6_2)
	love.graphics.scale(var_6_0, var_6_0)
	love.graphics.setScissor(var_0_13())
end

function var_0_0.unapply()
	love.graphics.setScissor()
	love.graphics.pop()
end

function var_0_0.setLogicalScissor(arg_8_0, arg_8_1, arg_8_2, arg_8_3)
	local var_8_0, var_8_1, var_8_2 = var_0_12()

	love.graphics.setScissor(math.floor(var_8_1 + arg_8_0 * var_8_0), math.floor(var_8_2 + arg_8_1 * var_8_0), math.ceil(arg_8_2 * var_8_0), math.ceil(arg_8_3 * var_8_0))
end

function var_0_0.clearLogicalScissor()
	love.graphics.setScissor(var_0_13())
end

function var_0_0.toLogical(arg_10_0, arg_10_1)
	local var_10_0, var_10_1, var_10_2 = var_0_12()

	return (arg_10_0 - var_10_1) / var_10_0, (arg_10_1 - var_10_2) / var_10_0
end

local var_0_14

function var_0_0.setPointerOverride(arg_11_0)
	var_0_14 = arg_11_0
end

function var_0_0.mouse()
	if var_0_14 then
		local var_12_0, var_12_1 = var_0_14()

		if var_12_0 then
			return var_12_0, var_12_1
		end
	end

	local var_12_2, var_12_3 = love.mouse.getPosition()

	return var_0_0.toLogical(var_12_2, var_12_3)
end

function var_0_0.fullscreenFill(arg_13_0, arg_13_1, arg_13_2, arg_13_3)
	local var_13_0, var_13_1, var_13_2, var_13_3 = love.graphics.getScissor()

	love.graphics.setScissor()
	love.graphics.push()
	love.graphics.origin()
	love.graphics.setColor(arg_13_0, arg_13_1, arg_13_2, arg_13_3 or 1)

	local var_13_4, var_13_5 = love.graphics.getDimensions()

	love.graphics.rectangle("fill", 0, 0, var_13_4, var_13_5)
	love.graphics.pop()

	if var_13_0 then
		love.graphics.setScissor(var_13_0, var_13_1, var_13_2, var_13_3)
	end
end

return var_0_0
