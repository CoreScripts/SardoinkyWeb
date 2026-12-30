local var_0_0 = {}
local var_0_1 = 16
local var_0_2 = 12
local var_0_3 = 8
local var_0_4 = {}

function var_0_0.roughLine(arg_1_0, arg_1_1, arg_1_2, arg_1_3, arg_1_4, arg_1_5)
	arg_1_4 = arg_1_4 or 1

	if not arg_1_5 then
		local var_1_0 = arg_1_2 - arg_1_0
		local var_1_1 = arg_1_3 - arg_1_1

		arg_1_5 = math.max(2, math.floor(math.sqrt(var_1_0 * var_1_0 + var_1_1 * var_1_1) / var_0_1))
	end

	var_0_4[1], var_0_4[2] = arg_1_0, arg_1_1

	local var_1_2 = 2

	for iter_1_0 = 1, arg_1_5 - 1 do
		local var_1_3 = iter_1_0 / arg_1_5

		var_0_4[var_1_2 + 1] = arg_1_0 + (arg_1_2 - arg_1_0) * var_1_3 + (math.random() - 0.5) * 2 * arg_1_4
		var_0_4[var_1_2 + 2] = arg_1_1 + (arg_1_3 - arg_1_1) * var_1_3 + (math.random() - 0.5) * 2 * arg_1_4
		var_1_2 = var_1_2 + 2
	end

	var_0_4[var_1_2 + 1], var_0_4[var_1_2 + 2] = arg_1_2, arg_1_3

	local var_1_4 = var_1_2 + 2

	for iter_1_1 = #var_0_4, var_1_4 + 1, -1 do
		var_0_4[iter_1_1] = nil
	end

	love.graphics.line(var_0_4)
end

function var_0_0.sketchLine(arg_2_0, arg_2_1, arg_2_2, arg_2_3, arg_2_4, arg_2_5)
	for iter_2_0 = 1, arg_2_5 or 2 do
		var_0_0.roughLine(arg_2_0, arg_2_1, arg_2_2, arg_2_3, arg_2_4)
	end
end

function var_0_0.sketchRect(arg_3_0, arg_3_1, arg_3_2, arg_3_3, arg_3_4, arg_3_5)
	local var_3_0 = arg_3_0 + arg_3_2
	local var_3_1 = arg_3_1 + arg_3_3

	for iter_3_0 = 1, arg_3_5 or 2 do
		var_0_0.roughLine(arg_3_0, arg_3_1, var_3_0, arg_3_1, arg_3_4)
		var_0_0.roughLine(var_3_0, arg_3_1, var_3_0, var_3_1, arg_3_4)
		var_0_0.roughLine(var_3_0, var_3_1, arg_3_0, var_3_1, arg_3_4)
		var_0_0.roughLine(arg_3_0, var_3_1, arg_3_0, arg_3_1, arg_3_4)
	end
end

function var_0_0.dashedLine(arg_4_0, arg_4_1, arg_4_2, arg_4_3, arg_4_4, arg_4_5, arg_4_6)
	arg_4_4 = arg_4_4 or var_0_2
	arg_4_5 = arg_4_5 or var_0_3

	local var_4_0 = arg_4_2 - arg_4_0
	local var_4_1 = arg_4_3 - arg_4_1
	local var_4_2 = math.sqrt(var_4_0 * var_4_0 + var_4_1 * var_4_1)

	if var_4_2 < 0.5 then
		return
	end

	local var_4_3, var_4_4 = var_4_0 / var_4_2, var_4_1 / var_4_2
	local var_4_5 = 0

	while var_4_5 < var_4_2 do
		local var_4_6 = math.min(var_4_5 + arg_4_4, var_4_2)

		var_0_0.roughLine(arg_4_0 + var_4_3 * var_4_5, arg_4_1 + var_4_4 * var_4_5, arg_4_0 + var_4_3 * var_4_6, arg_4_1 + var_4_4 * var_4_6, arg_4_6)

		var_4_5 = var_4_5 + arg_4_4 + arg_4_5
	end
end

function var_0_0.dashedRect(arg_5_0, arg_5_1, arg_5_2, arg_5_3, arg_5_4, arg_5_5, arg_5_6, arg_5_7)
	local var_5_0 = arg_5_0 + arg_5_2
	local var_5_1 = arg_5_1 + arg_5_3

	for iter_5_0 = 1, arg_5_7 or 1 do
		var_0_0.dashedLine(arg_5_0, arg_5_1, var_5_0, arg_5_1, arg_5_4, arg_5_5, arg_5_6)
		var_0_0.dashedLine(var_5_0, arg_5_1, var_5_0, var_5_1, arg_5_4, arg_5_5, arg_5_6)
		var_0_0.dashedLine(var_5_0, var_5_1, arg_5_0, var_5_1, arg_5_4, arg_5_5, arg_5_6)
		var_0_0.dashedLine(arg_5_0, var_5_1, arg_5_0, arg_5_1, arg_5_4, arg_5_5, arg_5_6)
	end
end

return var_0_0
