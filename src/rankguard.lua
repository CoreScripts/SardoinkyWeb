local var_0_0 = {}

var_0_0.FORMAT = 1
var_0_0.SEALED = {
	["magazines.txt"] = true,
	["upgrades.txt"] = true,
	["run.txt.tmp"] = true,
	["run.txt"] = true
}

local var_0_1 = 1
local var_0_2 = 1000000
local var_0_3 = 30
local var_0_4 = 2147483647
local var_0_5 = 4294967296
local var_0_6 = {
	183,
	41,
	222,
	9,
	150,
	77,
	201,
	14,
	96,
	248,
	33,
	172,
	5,
	119,
	238,
	61,
	140,
	27,
	209,
	88,
	163,
	250,
	12,
	74,
	191,
	46,
	131,
	225,
	58,
	104,
	17,
	236
}
local var_0_7

local function var_0_8()
	if not var_0_7 then
		local var_1_0 = {}

		for iter_1_0, iter_1_1 in ipairs(var_0_6) do
			var_1_0[iter_1_0] = string.char((iter_1_1 + iter_1_0 * 37) % 256)
		end

		var_0_7 = table.concat(var_1_0)
	end

	return var_0_7
end

local var_0_9 = love and love.data and love.data.hash and love.data.encode and love.data.unpack and true or false

function var_0_0.available()
	return var_0_9
end

local function var_0_10(arg_3_0, arg_3_1)
	return love.data.hash("sha256", var_0_8() .. "\x00" .. arg_3_0 .. "\x00" .. arg_3_1)
end

function var_0_0.seal(arg_4_0)
	if not var_0_9 then
		return nil
	end

	return love.data.encode("string", "hex", var_0_10("seal", arg_4_0))
end

local function var_0_11(arg_5_0)
	local var_5_0, var_5_1 = love.data.unpack(">I4I4", var_0_10("sign", arg_5_0))

	return var_5_0, var_5_1
end

local function var_0_12(arg_6_0)
	return arg_6_0 >= 2147483648 and arg_6_0 - var_0_5 or arg_6_0
end

local function var_0_13(arg_7_0)
	return math.floor(tonumber(arg_7_0) or 0) % var_0_5
end

local function var_0_14(arg_8_0, arg_8_1, arg_8_2, arg_8_3, arg_8_4, arg_8_5)
	return table.concat({
		arg_8_2,
		tostring(arg_8_0),
		arg_8_1,
		arg_8_3,
		arg_8_4,
		arg_8_5
	}, ":")
end

function var_0_0.details(arg_9_0, arg_9_1)
	if not var_0_9 then
		return nil
	end

	local var_9_0 = require("state")

	var_9_0.checkWallet()

	local var_9_1 = var_9_0.unranked and var_0_1 or 0
	local var_9_2 = require("steam").encodeCash(var_9_0.lifetimeEarned)
	local var_9_3 = math.min(math.floor(var_9_0.playSeconds or 0), var_0_4)
	local var_9_4, var_9_5 = var_0_11(var_0_14(arg_9_0, arg_9_1, var_0_0.FORMAT, var_9_1, var_9_2, var_9_3))

	return {
		var_0_0.FORMAT,
		var_9_1,
		var_9_2,
		var_9_3,
		var_0_12(var_9_4),
		var_0_12(var_9_5)
	}
end

local function var_0_15(arg_10_0)
	return math.floor(tonumber(arg_10_0) or 0)
end

local function var_0_16(arg_11_0, arg_11_1, arg_11_2, arg_11_3, arg_11_4, arg_11_5, arg_11_6)
	local var_11_0, var_11_1 = var_0_11(var_0_14(arg_11_0, arg_11_1, arg_11_2, arg_11_3, arg_11_4, arg_11_5))

	return var_0_13(arg_11_6[5]) == var_11_0 and var_0_13(arg_11_6[6]) == var_11_1
end

local function var_0_17(arg_12_0, arg_12_1)
	local var_12_0 = require("steam").decodeCash(arg_12_0)

	if var_12_0 <= var_0_2 then
		return true
	end

	return math.log10(var_12_0 / var_0_2) <= math.max(0, arg_12_1) / var_0_3
end

function var_0_0.entryOk(arg_13_0, arg_13_1, arg_13_2)
	if not var_0_9 or type(arg_13_2) ~= "table" or #arg_13_2 < 6 then
		return false
	end

	local var_13_0 = var_0_15(arg_13_2[1])
	local var_13_1 = var_0_15(arg_13_2[2])
	local var_13_2 = var_0_15(arg_13_2[3])
	local var_13_3 = var_0_15(arg_13_2[4])

	if var_13_0 ~= var_0_0.FORMAT then
		return false
	end

	arg_13_1 = var_0_15(arg_13_1)

	if not var_0_16(arg_13_0, arg_13_1, var_13_0, var_13_1, var_13_2, var_13_3, arg_13_2) then
		return false
	end

	if var_13_1 % 2 == 1 then
		return false
	end

	return var_0_17(var_13_2, var_13_3)
end

return var_0_0
