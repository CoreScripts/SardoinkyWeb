local var_0_0 = {}

local function var_0_1(arg_1_0)
	local var_1_0 = love.filesystem.getInfo(arg_1_0) and love.filesystem.read(arg_1_0)

	if not var_1_0 or var_1_0 == "" then
		return nil
	end

	return var_1_0
end

function var_0_0.pairs(arg_2_0)
	local var_2_0 = (var_0_1(arg_2_0) or ""):gmatch("[^\r\n]+")

	return function()
		for iter_3_0 in var_2_0 do
			local var_3_0, var_3_1 = iter_3_0:match("^([%w_%.%+]+)=(.+)$")

			if var_3_0 then
				return var_3_0, var_3_1
			end
		end
	end
end

local function var_0_2(arg_4_0)
	local var_4_0 = require("rankguard").seal(arg_4_0)

	if not var_4_0 then
		return arg_4_0
	end

	return "seal=" .. var_4_0 .. "\n" .. arg_4_0
end

local function var_0_3(arg_5_0)
	local var_5_0 = arg_5_0:match("[^/]+$")

	return require("rankguard").SEALED[var_5_0]
end

function var_0_0.write(arg_6_0, arg_6_1)
	local var_6_0 = table.concat(arg_6_1, "\n")

	if var_0_3(arg_6_0) then
		var_6_0 = var_0_2(var_6_0)
	end

	return love.filesystem.write(arg_6_0, var_6_0)
end

function var_0_0.dump(arg_7_0, arg_7_1)
	local var_7_0 = {}

	for iter_7_0 in pairs(arg_7_1) do
		table.insert(var_7_0, iter_7_0)
	end

	table.sort(var_7_0)

	local var_7_1 = {}

	for iter_7_1, iter_7_2 in ipairs(var_7_0) do
		var_7_1[iter_7_1] = iter_7_2 .. "=" .. tostring(arg_7_1[iter_7_2])
	end

	return var_0_0.write(arg_7_0, var_7_1)
end

function var_0_0.sealBroken(arg_8_0)
	if not require("rankguard").available() then
		return false
	end

	local var_8_0 = var_0_1(arg_8_0)

	if not var_8_0 then
		return false
	end

	local var_8_1, var_8_2 = var_8_0:match("^seal=(%x+)\n(.*)$")

	return var_8_1 == nil or var_8_1 ~= require("rankguard").seal(var_8_2)
end

function var_0_0.sealInPlace(arg_9_0)
	local var_9_0 = var_0_1(arg_9_0)

	if not var_9_0 or var_9_0:match("^seal=") then
		return
	end

	love.filesystem.write(arg_9_0, var_0_2(var_9_0))
end

return var_0_0
