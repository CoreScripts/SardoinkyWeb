local var_0_0 = {}
local var_0_1 = {}
local var_0_2 = 0

function var_0_0.after(arg_1_0, arg_1_1, arg_1_2)
	table.insert(var_0_1, {
		time = arg_1_0,
		fn = arg_1_1,
		tag = arg_1_2
	})
end

function var_0_0.now()
	return var_0_2
end

function var_0_0.advance(arg_3_0, arg_3_1)
	for iter_3_0, iter_3_1 in ipairs(var_0_1) do
		if iter_3_1.tag == arg_3_1 then
			iter_3_1.time = iter_3_1.time - arg_3_0
		end
	end
end

function var_0_0.clear()
	var_0_1 = {}
end

function var_0_0.update(arg_5_0)
	var_0_2 = var_0_2 + arg_5_0

	local var_5_0 = var_0_1

	for iter_5_0 = #var_5_0, 1, -1 do
		local var_5_1 = var_5_0[iter_5_0]

		if var_5_1 then
			var_5_1.time = var_5_1.time - arg_5_0

			if var_5_1.time <= 0 then
				var_5_1.fn()

				if var_5_0[iter_5_0] == var_5_1 then
					table.remove(var_5_0, iter_5_0)
				end
			end
		end
	end
end

return var_0_0
