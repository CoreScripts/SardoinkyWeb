local var_0_0 = {}

var_0_0.PREMIUM_JACKPOT_MULT = 2

local function var_0_1(arg_1_0)
	local var_1_0 = require("fish")
	local var_1_1
	local var_1_2
	local var_1_3

	for iter_1_0, iter_1_1 in ipairs(arg_1_0) do
		local var_1_4 = var_1_0.byId[iter_1_1.species]

		if var_1_4 then
			if not var_1_2 or var_1_2 < var_1_4.value then
				var_1_1, var_1_2, var_1_3 = iter_1_0, var_1_4.value, false
			elseif var_1_4.value == var_1_2 then
				var_1_3 = true
			end
		end
	end

	return var_1_1, var_1_3
end

local function var_0_2(arg_2_0)
	local var_2_0 = {}

	for iter_2_0, iter_2_1 in pairs(arg_2_0) do
		var_2_0[iter_2_0] = iter_2_1
	end

	return var_2_0
end

function var_0_0.bendPool(arg_3_0, arg_3_1)
	if not arg_3_0 or arg_3_1 == 1 then
		return arg_3_0
	end

	local var_3_0, var_3_1 = var_0_1(arg_3_0)

	if var_3_1 then
		return arg_3_0
	end

	local var_3_2 = {}

	for iter_3_0, iter_3_1 in ipairs(arg_3_0) do
		local var_3_3 = var_0_2(iter_3_1)
		local var_3_4 = iter_3_0 == var_3_0

		var_3_3.weight = (iter_3_1.weight or 0) * (var_3_4 and arg_3_1 or 1)
		var_3_3.boosted = var_3_4 or nil
		var_3_2[iter_3_0] = var_3_3
	end

	return var_3_2
end

function var_0_0.gildable(arg_4_0)
	return arg_4_0 ~= nil and not arg_4_0.mystery
end

return var_0_0
