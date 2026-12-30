local var_0_0 = {}
local var_0_1 = 4
local var_0_2

local function var_0_3()
	local var_1_0 = require("mrshrimp")

	return var_1_0.available() and not var_1_0.away and not require("net").started
end

local function var_0_4()
	local var_2_0 = require("magazines")
	local var_2_1 = 0

	for iter_2_0 = 1, var_2_0.available() do
		if var_2_0.isOwned(iter_2_0) then
			var_2_1 = iter_2_0
		end
	end

	return var_2_1
end

local function var_0_5()
	local var_3_0 = require("state")

	if var_3_0.shrimpRank == nil or not var_0_3() then
		return nil
	end

	local var_3_1 = var_0_4()

	if var_3_1 <= var_3_0.shrimpRank then
		return nil
	end

	if not var_3_0.rankupShown then
		return "rankup"
	end

	if not var_3_0.companyTold and var_3_0.shrimpRank < var_0_1 and var_3_1 >= var_0_1 then
		return "company_rank"
	end

	return nil
end

local function var_0_6(arg_4_0)
	local var_4_0 = require("mrshrimp")

	if arg_4_0.companyTold or not var_4_0.available() or var_4_0.away then
		return
	end

	if not require("magazines").isOwned(var_0_1) then
		return
	end

	arg_4_0.companyTold = true

	require("save").markDirty()
	var_4_0.queueTalk("company")
end

local function var_0_7()
	local var_5_0 = require("state")

	if var_5_0.shrimpRank == nil then
		var_5_0.shrimpRank = var_0_4()

		require("save").markDirty()

		return
	end

	local var_5_1 = var_0_5()
	local var_5_2 = var_0_4()

	if var_5_2 > var_5_0.shrimpRank then
		var_5_0.shrimpRank = var_5_2

		require("save").markDirty()
	end

	if var_5_1 then
		if var_5_1 == "rankup" then
			var_5_0.rankupShown = true
		end

		if var_5_1 == "company_rank" then
			var_5_0.companyTold = true
		end

		require("mrshrimp").queueTalk(var_5_1)

		var_0_2 = var_5_1
	end

	var_0_6(var_5_0)
end

function var_0_0.update()
	var_0_7()
end

function var_0_0.holdsStall()
	local var_7_0 = require("mrshrimp")

	if not var_7_0.available() or require("net").started then
		var_0_2 = nil

		return false
	end

	if var_0_2 then
		if var_7_0.busyWith(var_0_2) or var_7_0.leaning() then
			return true
		end

		var_0_2 = nil
	end

	return var_0_5() ~= nil
end

function var_0_0.onUpgrade(arg_8_0)
	if arg_8_0 ~= "inst_luck" then
		return
	end

	local var_8_0 = require("state")

	if var_8_0.luckBuyShown or not var_0_3() then
		return
	end

	var_8_0.luckBuyShown = true

	require("save").markDirty()
	require("mrshrimp").queueTalk("luckbuy")
end

function var_0_0.reset()
	var_0_2 = nil
end

return var_0_0
