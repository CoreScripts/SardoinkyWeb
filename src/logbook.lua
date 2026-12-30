local var_0_0 = {}

var_0_0.BRONZE, var_0_0.SILVER, var_0_0.GOLD = 1, 2, 3

local var_0_1 = {
	common = {
		10,
		50,
		250
	},
	uncommon = {
		5,
		25,
		100
	},
	rare = {
		3,
		10,
		40
	},
	epic = {
		2,
		5,
		20
	},
	legendary = {
		1,
		3,
		10
	},
	eldritch = {
		1,
		3,
		10
	},
	exclusive = {
		3,
		10,
		40
	}
}

var_0_0.MASTERY = var_0_1

local function var_0_2()
	return require("fishlevels")
end

function var_0_0.version()
	return var_0_2().version()
end

function var_0_0.logVersion()
	return var_0_2().logVersion()
end

local var_0_3

local function var_0_4()
	local var_4_0 = require("cases")
	local var_4_1 = require("fish")
	local var_4_2 = require("state")

	var_0_3 = {
		catchable = {},
		cansFor = {},
		soldCans = {},
		sorted = {},
		tier = {}
	}

	local var_4_3 = {}
	local var_4_4 = {}

	for iter_4_0, iter_4_1 in ipairs(var_4_0.byMagazine) do
		var_4_4[iter_4_0] = iter_4_1
	end

	var_4_4[#var_4_4 + 1] = var_4_0.fairCans

	for iter_4_2, iter_4_3 in ipairs(var_4_4) do
		local var_4_5 = {}

		for iter_4_4, iter_4_5 in ipairs(iter_4_3) do
			var_4_5[#var_4_5 + 1] = iter_4_5
		end

		table.sort(var_4_5, function(arg_5_0, arg_5_1)
			if arg_5_0.cost ~= arg_5_1.cost then
				return arg_5_0.cost < arg_5_1.cost
			end

			return arg_5_0.id < arg_5_1.id
		end)

		for iter_4_6, iter_4_7 in ipairs(var_4_5) do
			if not iter_4_7.noSet then
				var_0_3.soldCans[#var_0_3.soldCans + 1] = iter_4_7
			end

			local var_4_6 = 0

			for iter_4_8, iter_4_9 in ipairs(iter_4_7.fishPool or {}) do
				var_4_6 = var_4_6 + (iter_4_9.weight or 0)
			end

			for iter_4_10, iter_4_11 in ipairs(iter_4_7.fishPool or {}) do
				local var_4_7 = iter_4_11.species

				if var_4_1.byId[var_4_7] then
					var_0_3.catchable[var_4_7] = true

					local var_4_8 = var_0_3.cansFor[var_4_7]

					if not var_4_8 then
						var_4_8 = {}
						var_0_3.cansFor[var_4_7] = var_4_8
					end

					if var_4_8[#var_4_8] ~= iter_4_7 then
						var_4_8[#var_4_8 + 1] = iter_4_7
					end

					if not var_4_3[var_4_7] then
						var_4_3[var_4_7] = {
							rank = iter_4_2,
							cost = iter_4_7.cost,
							share = var_4_6 > 0 and (iter_4_11.weight or 0) / var_4_6 or 0
						}
					end

					local var_4_9 = var_4_0.RARITY_RANK[var_4_0.dropRarity(iter_4_7, var_4_7)] or 1

					if var_4_9 > (var_4_0.RARITY_RANK[var_0_3.tier[var_4_7]] or 0) then
						var_0_3.tier[var_4_7] = var_4_0.RARITY_BY_RANK[var_4_9]
					end
				end
			end
		end
	end

	for iter_4_12, iter_4_13 in ipairs(var_4_1.types) do
		local var_4_10 = iter_4_13.onceIn and var_4_0.byId[iter_4_13.onceIn]

		if var_4_10 then
			var_0_3.catchable[iter_4_13.id] = true
			var_0_3.cansFor[iter_4_13.id] = {
				var_4_10
			}
			var_4_3[iter_4_13.id] = {
				share = 0,
				rank = var_4_0.magazineOf[var_4_10.id] or #var_4_4,
				cost = var_4_10.cost
			}
		end
	end

	local var_4_11 = {}

	for iter_4_14, iter_4_15 in ipairs(var_4_1.types) do
		var_4_11[iter_4_15.id] = iter_4_14
		var_0_3.sorted[#var_0_3.sorted + 1] = iter_4_15
	end

	table.sort(var_0_3.sorted, function(arg_6_0, arg_6_1)
		local var_6_0 = var_4_3[arg_6_0.id]
		local var_6_1 = var_4_3[arg_6_1.id]

		if var_6_0 and var_6_1 then
			if var_6_0.rank ~= var_6_1.rank then
				return var_6_0.rank < var_6_1.rank
			end

			if var_6_0.cost ~= var_6_1.cost then
				return var_6_0.cost < var_6_1.cost
			end

			if var_6_0.share ~= var_6_1.share then
				return var_6_0.share > var_6_1.share
			end
		elseif var_6_0 or var_6_1 then
			return var_6_0 ~= nil
		end

		return var_4_11[arg_6_0.id] < var_4_11[arg_6_1.id]
	end)
end

local function var_0_5()
	if not var_0_3 then
		var_0_4()
	end

	return var_0_3
end

local var_0_6 = -1
local var_0_7 = {}

local function var_0_8()
	local var_8_0 = var_0_0.logVersion()

	if var_8_0 ~= var_0_6 then
		var_0_6, var_0_7 = var_8_0, {}
	end

	return var_0_7
end

local var_0_9 = -1
local var_0_10 = {}

local function var_0_11()
	local var_9_0 = var_0_0.version()

	if var_9_0 ~= var_0_9 then
		var_0_9, var_0_10 = var_9_0, {}
	end

	return var_0_10
end

function var_0_0.catchable()
	return var_0_5().catchable
end

function var_0_0.isListed(arg_11_0)
	return arg_11_0 ~= nil and (var_0_5().catchable[arg_11_0] == true or var_0_2().isCaught(arg_11_0))
end

function var_0_0.isNewCatch(arg_12_0)
	if not arg_12_0 or arg_12_0.isEmpty or arg_12_0.isTicket or arg_12_0.isPickle then
		return false
	end

	local var_12_0 = arg_12_0.type and arg_12_0.type.id

	if not var_12_0 then
		return false
	end

	return not var_0_2().isCaught(var_12_0)
end

function var_0_0.count()
	local var_13_0 = var_0_8()

	if not var_13_0.logged then
		local var_13_1 = var_0_2()
		local var_13_2 = 0
		local var_13_3 = 0

		for iter_13_0 in pairs(var_0_5().catchable) do
			var_13_3 = var_13_3 + 1

			if var_13_1.isCaught(iter_13_0) then
				var_13_2 = var_13_2 + 1
			end
		end

		var_13_0.logged, var_13_0.total = var_13_2, var_13_3
	end

	return var_13_0.logged, var_13_0.total
end

local var_0_12 = {}

function var_0_0.setProgress(arg_14_0)
	local var_14_0 = arg_14_0 and arg_14_0.fishPool

	if not var_14_0 then
		return 0, 0, false
	end

	local var_14_1 = var_0_0.logVersion()
	local var_14_2 = var_0_12[arg_14_0]

	if not var_14_2 or var_14_2.v ~= var_14_1 or var_14_2.src ~= var_14_0 then
		local var_14_3 = var_0_2()
		local var_14_4 = {}
		local var_14_5 = 0
		local var_14_6 = 0

		for iter_14_0, iter_14_1 in ipairs(var_14_0) do
			if not var_14_4[iter_14_1.species] then
				var_14_4[iter_14_1.species] = true
				var_14_6 = var_14_6 + 1

				if var_14_3.isCaught(iter_14_1.species) then
					var_14_5 = var_14_5 + 1
				end
			end
		end

		var_14_2 = {
			v = var_14_1,
			src = var_14_0,
			found = var_14_5,
			total = var_14_6
		}
		var_0_12[arg_14_0] = var_14_2
	end

	return var_14_2.found, var_14_2.total, var_14_2.total > 0 and var_14_2.found >= var_14_2.total
end

function var_0_0.setsDone()
	local var_15_0 = var_0_8()

	if not var_15_0.setsDone then
		local var_15_1 = 0

		for iter_15_0, iter_15_1 in ipairs(var_0_5().soldCans) do
			local var_15_2, var_15_3, var_15_4 = var_0_0.setProgress(iter_15_1)

			if var_15_4 then
				var_15_1 = var_15_1 + 1
			end
		end

		var_15_0.setsDone, var_15_0.setsTotal = var_15_1, #var_0_5().soldCans
	end

	return var_15_0.setsDone, var_15_0.setsTotal
end

local var_0_13 = {}

function var_0_0.cansFor(arg_16_0)
	return var_0_5().cansFor[arg_16_0] or var_0_13
end

function var_0_0.order()
	local var_17_0 = var_0_8()

	if not var_17_0.order then
		local var_17_1 = {}

		for iter_17_0, iter_17_1 in ipairs(var_0_5().sorted) do
			if var_0_0.isListed(iter_17_1.id) then
				var_17_1[#var_17_1 + 1] = iter_17_1
			end
		end

		var_17_0.order = var_17_1
	end

	return var_17_0.order
end

function var_0_0.tierOf(arg_18_0)
	local var_18_0 = var_0_5().tier[arg_18_0]

	if var_18_0 then
		return var_18_0
	end

	local var_18_1 = arg_18_0 and require("fish").byId[arg_18_0]

	return var_18_1 and var_18_1.rarity or "common"
end

local function var_0_14(arg_19_0)
	return var_0_1[var_0_0.tierOf(arg_19_0)] or var_0_1.common
end

var_0_0.thresholds = var_0_14

function var_0_0.hasMedals(arg_20_0)
	local var_20_0 = arg_20_0 and require("fish").byId[arg_20_0]

	return not var_20_0 or not var_20_0.onceIn
end

function var_0_0.mastery(arg_21_0)
	if not var_0_0.hasMedals(arg_21_0) then
		return 0
	end

	local var_21_0 = var_0_2().caught(arg_21_0)
	local var_21_1 = var_0_14(arg_21_0)
	local var_21_2 = 0

	for iter_21_0 = 1, #var_21_1 do
		if var_21_0 >= var_21_1[iter_21_0] then
			var_21_2 = iter_21_0
		end
	end

	return var_21_2
end

return var_0_0
