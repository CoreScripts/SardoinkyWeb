local var_0_0 = require("state")
local var_0_1 = require("kvfile")
local var_0_2 = require("util")
local var_0_3 = {}
local var_0_4 = 13
local var_0_5 = {
	{
		0.9,
		0.62,
		0.58
	},
	{
		0.3,
		0.52,
		0.72
	},
	{
		0.86,
		0.68,
		0.28
	},
	{
		0.4,
		0.62,
		0.4
	},
	{
		0.82,
		0.52,
		0.3
	},
	{
		0.36,
		0.6,
		0.62
	},
	{
		0.72,
		0.4,
		0.5
	},
	{
		0.5,
		0.56,
		0.3
	},
	{
		0.3,
		0.42,
		0.7
	},
	{
		0.58,
		0.3,
		0.42
	},
	{
		0.28,
		0.5,
		0.46
	},
	{
		0.5,
		0.3,
		0.62
	},
	{
		0.22,
		0.12,
		0.3
	}
}
local var_0_6 = {
	"deckhand",
	"bosun",
	"first_mate",
	"captain",
	"commodore",
	"admiral",
	"fleet_admiral",
	"sea_lord",
	"tidemaster",
	"abyss_king",
	"drowned_king",
	"the_chosen",
	"the_fathomless"
}
local var_0_7 = {
	0,
	1,
	4,
	10,
	15,
	27,
	33,
	41,
	47,
	55,
	63,
	68,
	72
}

local function var_0_8()
	return require("slots").path("magazines.txt")
end

local var_0_9 = 7
local var_0_10 = 1
local var_0_11 = {}

function var_0_3.available()
	return var_0_4
end

function var_0_3.nameOf(arg_3_0)
	local var_3_0 = var_0_6[arg_3_0]

	return var_3_0 and require("i18n").t("rank." .. var_3_0) or nil
end

function var_0_3.colorOf(arg_4_0)
	return var_0_5[((arg_4_0 or 1) - 1) % #var_0_5 + 1]
end

function var_0_3.levelOf(arg_5_0)
	return var_0_7[arg_5_0] or 0
end

function var_0_3.rankAtLevel(arg_6_0)
	local var_6_0 = 1

	for iter_6_0 = 2, var_0_4 do
		if (arg_6_0 or 0) >= (var_0_7[iter_6_0] or math.huge) then
			var_6_0 = iter_6_0
		end
	end

	return var_6_0
end

function var_0_3.isNotInDemo(arg_7_0)
	return arg_7_0 ~= nil and arg_7_0 > var_0_4
end

local var_0_12 = {
	[9] = 2,
	[5] = 1
}
local var_0_13 = false

local function var_0_14()
	return require("caselevels")
end

local function var_0_15()
	return require("cases")
end

local function var_0_16(arg_10_0)
	if var_0_11[arg_10_0] then
		return true
	end

	local var_10_0 = var_0_14()

	for iter_10_0, iter_10_1 in ipairs(var_0_15().byMagazine[arg_10_0] or {}) do
		if var_10_0.opened(iter_10_1.id) > 0 then
			return true
		end
	end

	return false
end

local var_0_17 = {}
local var_0_18

function var_0_3.playedFrom(arg_11_0)
	local var_11_0 = var_0_14().version()

	if var_11_0 ~= var_0_18 then
		var_0_17, var_0_18 = {}, var_11_0
	end

	local var_11_1 = var_0_17[arg_11_0]

	if var_11_1 == nil then
		var_11_1 = false

		local var_11_2 = var_0_14()
		local var_11_3 = var_0_15().byMagazine or {}

		for iter_11_0 = arg_11_0, #var_11_3 do
			for iter_11_1, iter_11_2 in ipairs(var_11_3[iter_11_0] or {}) do
				if var_11_2.opened(iter_11_2.id) > 0 then
					var_11_1 = true

					break
				end
			end

			if var_11_1 then
				break
			end
		end

		var_0_17[arg_11_0] = var_11_1
	end

	return var_11_1
end

local var_0_19 = {}
local var_0_20
local var_0_21
local var_0_22
local var_0_23 = 0

local function var_0_24()
	local var_12_0 = var_0_0.level()
	local var_12_1 = var_0_14().version()

	if var_12_0 ~= var_0_20 or var_12_1 ~= var_0_21 or var_0_23 ~= var_0_22 then
		var_0_20, var_0_21, var_0_22 = var_12_0, var_12_1, var_0_23
		var_0_19 = {}
	end
end

function var_0_3.gateOf(arg_13_0)
	if not arg_13_0 or arg_13_0 < 1 or arg_13_0 > var_0_4 then
		return "level"
	end

	if arg_13_0 == 1 then
		return nil
	end

	var_0_24()

	local var_13_0 = var_0_19[arg_13_0]

	if var_13_0 == nil then
		var_13_0 = not var_0_16(arg_13_0) and var_0_0.level() < (var_0_7[arg_13_0] or 0) and "level" or false
		var_0_19[arg_13_0] = var_13_0
	end

	return var_13_0 or nil
end

function var_0_3.isOwned(arg_14_0)
	if not arg_14_0 or arg_14_0 < 1 or arg_14_0 > var_0_4 then
		return false
	end

	return var_0_3.gateOf(arg_14_0) == nil
end

function var_0_3.lockLabel(arg_15_0)
	return require("i18n").t("stall.lvl", var_0_7[arg_15_0] or 0)
end

local var_0_25 = {}

function var_0_3.isSide(arg_16_0)
	return var_0_25[arg_16_0] == true
end

function var_0_3.offers()
	local var_17_0 = {}
	local var_17_1 = false

	for iter_17_0 = 2, var_0_4 do
		if not var_0_3.isOwned(iter_17_0) then
			if var_0_25[iter_17_0] then
				var_17_0[#var_17_0 + 1] = iter_17_0
			elseif not var_17_1 then
				var_17_0[#var_17_0 + 1] = iter_17_0
				var_17_1 = true
			end
		end
	end

	return var_17_0
end

function var_0_3.load()
	var_0_10 = 1
	var_0_11 = {}
	var_0_13 = false

	local var_18_0 = 1
	local var_18_1 = {}
	local var_18_2 = false

	for iter_18_0, iter_18_1 in var_0_1.pairs(var_0_8()) do
		var_18_2 = true

		if iter_18_0 == "schema" then
			var_18_0 = var_0_2.finite(iter_18_1, 1)
		elseif iter_18_0 == "selected" then
			var_0_10 = var_0_2.finite(iter_18_1, var_0_10)
		else
			local var_18_3 = iter_18_0:match("^owned%.(%d+)$")

			if var_18_3 and iter_18_1 == "true" then
				var_18_1[#var_18_1 + 1] = tonumber(var_18_3)
			end
		end
	end

	local var_18_4 = var_18_2 and var_18_0 < 2
	local var_18_5 = var_18_2 and var_18_0 < 3
	local var_18_6 = var_18_2 and var_18_0 < 4
	local var_18_7 = var_18_2 and var_18_0 < 7

	if var_18_4 and var_0_10 >= 2 then
		var_0_10 = var_0_10 + 1
	end

	if var_18_5 then
		if var_0_10 == 5 then
			var_0_10 = 4
		elseif var_0_10 >= 6 then
			var_0_10 = var_0_10 - 1
		end
	end

	if var_18_6 then
		if var_0_10 == 2 then
			var_0_10 = 3
		elseif var_0_10 >= 3 then
			var_0_10 = 4
		end
	end

	if var_18_7 and var_0_10 >= 6 then
		var_0_10 = var_0_10 - 1
	end

	for iter_18_2, iter_18_3 in ipairs(var_18_1) do
		if var_18_4 and iter_18_3 >= 2 then
			iter_18_3 = iter_18_3 + 1
		end

		if var_18_5 then
			if iter_18_3 == 5 then
				iter_18_3 = nil
			elseif iter_18_3 and iter_18_3 >= 6 then
				iter_18_3 = iter_18_3 - 1
			end
		end

		if var_18_6 and iter_18_3 then
			if iter_18_3 == 2 then
				iter_18_3 = 3
			elseif iter_18_3 == 3 then
				iter_18_3 = 4
				var_0_11[5] = true
			elseif iter_18_3 >= 4 then
				iter_18_3 = nil
			end
		end

		if var_18_7 and iter_18_3 and iter_18_3 >= 6 then
			iter_18_3 = iter_18_3 - 1
		end

		if iter_18_3 and iter_18_3 <= var_0_4 and iter_18_3 > 1 then
			var_0_11[iter_18_3] = true
		end
	end

	if var_18_6 then
		var_0_11[2] = true
	end

	var_0_13 = var_18_2 and var_18_0 < 6
	var_0_23 = var_0_23 + 1

	if var_0_10 > var_0_4 or not var_0_3.isOwned(var_0_10) then
		var_0_10 = 1
	end
end

local function var_0_26()
	local var_19_0 = {
		"schema=" .. var_0_9,
		"selected=" .. var_0_10
	}

	for iter_19_0 in pairs(var_0_11) do
		var_19_0[#var_19_0 + 1] = "owned." .. iter_19_0 .. "=true"
	end

	var_0_1.write(var_0_8(), var_19_0)
end

function var_0_3.save()
	var_0_26()
	require("save").flush()
end

function var_0_3.migratePieceGates(arg_21_0)
	if not var_0_13 then
		return
	end

	var_0_13 = false

	for iter_21_0, iter_21_1 in pairs(var_0_12) do
		if iter_21_1 <= (arg_21_0 or 0) then
			var_0_11[iter_21_0] = true
		end
	end

	var_0_23 = var_0_23 + 1

	var_0_26()
end

function var_0_3.resetRun()
	var_0_11, var_0_10 = {}, 1
	var_0_13 = false
	var_0_23 = var_0_23 + 1

	var_0_3.save()
end

function var_0_3.coopGrant(arg_23_0)
	if not arg_23_0 or arg_23_0 < 2 or arg_23_0 > var_0_4 or var_0_11[arg_23_0] then
		return
	end

	var_0_11[arg_23_0] = true
	var_0_23 = var_0_23 + 1

	var_0_3.save()
end

return var_0_3
