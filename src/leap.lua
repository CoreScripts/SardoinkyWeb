local var_0_0 = {}
local var_0_1 = 16
local var_0_2 = 26
local var_0_3 = 0.25

function var_0_0.along(arg_1_0, arg_1_1, arg_1_2, arg_1_3, arg_1_4, arg_1_5, arg_1_6)
	local var_1_0 = 2 * arg_1_2 - (arg_1_0 + arg_1_4) / 2
	local var_1_1 = 2 * arg_1_3 - (arg_1_1 + arg_1_5) / 2
	local var_1_2 = 1 - arg_1_6
	local var_1_3 = var_1_2 * var_1_2 * arg_1_0 + 2 * arg_1_6 * var_1_2 * var_1_0 + arg_1_6 * arg_1_6 * arg_1_4
	local var_1_4 = var_1_2 * var_1_2 * arg_1_1 + 2 * arg_1_6 * var_1_2 * var_1_1 + arg_1_6 * arg_1_6 * arg_1_5
	local var_1_5 = 2 * var_1_2 * (var_1_0 - arg_1_0) + 2 * arg_1_6 * (arg_1_4 - var_1_0)
	local var_1_6 = 2 * var_1_2 * (var_1_1 - arg_1_1) + 2 * arg_1_6 * (arg_1_5 - var_1_1)

	return var_1_3, var_1_4, math.atan2(var_1_6, var_1_5)
end

function var_0_0.stretch(arg_2_0, arg_2_1, arg_2_2)
	if arg_2_2 then
		return 1 - arg_2_1 * 0.5, 1 + arg_2_1
	end

	return 1 + arg_2_0, 1 - arg_2_0 * 0.6
end

function var_0_0.drawWithShadow(arg_3_0, arg_3_1, arg_3_2, arg_3_3, arg_3_4, arg_3_5, arg_3_6, arg_3_7)
	love.graphics.setColor(0, 0, 0, var_0_3)
	love.graphics.draw(arg_3_0, arg_3_1 + var_0_1, arg_3_2 + var_0_2, arg_3_3, arg_3_4, arg_3_5, arg_3_6, arg_3_7)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(arg_3_0, arg_3_1, arg_3_2, arg_3_3, arg_3_4, arg_3_5, arg_3_6, arg_3_7)
end

return var_0_0
