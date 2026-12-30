local var_0_0 = require("util")
local var_0_1 = require("viewport")
local var_0_2 = {}

local function var_0_3(arg_1_0, arg_1_1, arg_1_2)
	if arg_1_2 == 0 then
		return arg_1_0, arg_1_1
	end

	local var_1_0 = math.abs(math.cos(arg_1_2))
	local var_1_1 = math.abs(math.sin(arg_1_2))

	return arg_1_0 * var_1_0 + arg_1_1 * var_1_1, arg_1_0 * var_1_1 + arg_1_1 * var_1_0
end

local function var_0_4(arg_2_0, arg_2_1, arg_2_2, arg_2_3, arg_2_4, arg_2_5, arg_2_6, arg_2_7)
	local var_2_0 = arg_2_0[arg_2_1]

	if var_2_0 then
		var_2_0:setViewport(arg_2_2, arg_2_3, arg_2_4, arg_2_5, arg_2_6, arg_2_7)
	else
		var_2_0 = love.graphics.newQuad(arg_2_2, arg_2_3, arg_2_4, arg_2_5, arg_2_6, arg_2_7)
		arg_2_0[arg_2_1] = var_2_0
	end

	return var_2_0
end

function var_0_2.draw(arg_3_0, arg_3_1, arg_3_2, arg_3_3, arg_3_4, arg_3_5, arg_3_6, arg_3_7, arg_3_8, arg_3_9, arg_3_10, arg_3_11, arg_3_12, arg_3_13)
	if not arg_3_0 then
		return
	end

	arg_3_7 = arg_3_7 or 0.4
	arg_3_8 = arg_3_8 or 0.025
	arg_3_11 = arg_3_11 or 0

	local var_3_0, var_3_1 = arg_3_0:getDimensions()
	local var_3_2, var_3_3 = var_0_3(arg_3_5, arg_3_6, arg_3_11)
	local var_3_4 = var_3_2 / arg_3_7
	local var_3_5 = var_3_3 / arg_3_7
	local var_3_6 = var_0_4(arg_3_1, arg_3_2, (arg_3_12 or 0) % var_3_0, (arg_3_13 or 0) % var_3_1, var_3_4, var_3_5, var_3_0, var_3_1)

	if not arg_3_9 then
		var_0_1.setLogicalScissor(arg_3_3, arg_3_4, arg_3_5, arg_3_6)
	end

	love.graphics.setBlendMode("add")

	if arg_3_10 then
		var_0_0.setColor(arg_3_10, arg_3_8)
	else
		var_0_0.setInk(arg_3_8)
	end

	if arg_3_11 ~= 0 then
		love.graphics.draw(arg_3_0, var_3_6, arg_3_3 + arg_3_5 / 2, arg_3_4 + arg_3_6 / 2, arg_3_11, arg_3_7, arg_3_7, var_3_4 / 2, var_3_5 / 2)
	else
		love.graphics.draw(arg_3_0, var_3_6, arg_3_3, arg_3_4, 0, arg_3_7, arg_3_7)
	end

	love.graphics.setBlendMode("alpha")

	if not arg_3_9 then
		var_0_1.clearLogicalScissor()
	end
end

return var_0_2
