local var_0_0 = require("state")
local var_0_1 = require("kvfile")
local var_0_2 = require("slots")
local var_0_3 = {}

local function var_0_4()
	return var_0_2.path("deco.txt")
end

var_0_3.themes = {
	{
		name = "HARBOR",
		id = "harbor",
		cost = 0,
		color = {
			0.251,
			0.325,
			0.373
		}
	},
	{
		name = "ESPRESSO",
		id = "espresso",
		cost = 250,
		color = {
			0.2,
			0.14,
			0.1
		}
	},
	{
		name = "SLATE",
		id = "slate",
		cost = 750,
		color = {
			0.16,
			0.17,
			0.19
		}
	},
	{
		name = "FOREST",
		id = "forest",
		cost = 2000,
		color = {
			0.09,
			0.2,
			0.14
		}
	},
	{
		name = "PLUM",
		id = "plum",
		cost = 6000,
		color = {
			0.18,
			0.11,
			0.22
		}
	},
	{
		name = "TEAL",
		id = "teal",
		cost = 12000,
		color = {
			0.07,
			0.2,
			0.22
		}
	},
	{
		name = "WINE",
		id = "wine",
		cost = 30000,
		color = {
			0.22,
			0.1,
			0.12
		}
	},
	{
		name = "MIDNIGHT",
		id = "midnight",
		cost = 75000,
		color = {
			0.05,
			0.06,
			0.09
		}
	},
	{
		name = "GOLD",
		id = "gold",
		cost = 0,
		color = {
			0.46,
			0.35,
			0.11
		}
	}
}
var_0_3.REWARDS = {
	teal = "workaholic",
	midnight = "earned_quadrillion",
	plum = "cannery_baron",
	disco = "gummy_worm",
	forest = "first_epic",
	slate = "earned_million",
	gold = "earned_nonillion",
	espresso = "making_bank",
	bunting = "employee_month",
	lights = "full_tin",
	wine = "earned_trillion"
}
var_0_3.rewardOf = {}

for iter_0_0, iter_0_1 in pairs(var_0_3.REWARDS) do
	var_0_3.rewardOf[iter_0_1] = iter_0_0
end

require("i18n").bindList(var_0_3.themes, "deco", {
	"name"
})

var_0_3.byId = {}

for iter_0_2, iter_0_3 in ipairs(var_0_3.themes) do
	var_0_3.byId[iter_0_3.id] = iter_0_3
end

var_0_3.owned = {
	harbor = true
}
var_0_3.selected = "harbor"
var_0_3.lights = false
var_0_3.HANGS = {
	"bunting",
	"disco"
}
var_0_3.hung = {}

local var_0_5 = {
	disco = true,
	bunting = true,
	lights = true
}

var_0_3.noticed = {}
var_0_3.SLOTS = 3
var_0_3.badges = {}

local var_0_6 = "badges.txt"
local var_0_7 = false

local function var_0_8(arg_2_0, arg_2_1)
	local var_2_0 = var_0_3.rewardOf[arg_2_0]

	if not var_2_0 then
		return
	end

	if var_2_0 == "lights" then
		var_0_3.lights = arg_2_1
	elseif var_0_5[var_2_0] then
		var_0_3.hung[var_2_0] = arg_2_1 or nil
	elseif arg_2_1 then
		var_0_3.selected = var_2_0
	elseif var_0_3.selected == var_2_0 then
		var_0_3.selected = "harbor"
	end
end

local function var_0_9()
	local var_3_0 = require("achievements")

	local function var_3_1(arg_4_0)
		local var_4_0 = var_0_3.REWARDS[arg_4_0]

		return var_4_0 ~= nil and var_3_0.unlocked[var_4_0] == true
	end

	if var_3_1(var_0_3.selected) then
		var_0_3.selected = "harbor"
	end

	if var_3_1("lights") then
		var_0_3.lights = false
	end

	for iter_3_0, iter_3_1 in ipairs(var_0_3.HANGS) do
		if var_3_1(iter_3_1) then
			var_0_3.hung[iter_3_1] = nil
		end
	end

	local var_3_2

	for iter_3_2 = 1, var_0_3.SLOTS do
		if var_0_3.groupOf(var_0_3.badges[iter_3_2]) == "hang" then
			var_3_2 = var_0_3.badges[iter_3_2]
		end
	end

	if var_3_2 then
		var_0_3.lights, var_0_3.hung = false, {}
	end

	for iter_3_3 = 1, var_0_3.SLOTS do
		if var_0_3.badges[iter_3_3] then
			var_0_8(var_0_3.badges[iter_3_3], true)
		end
	end
end

local function var_0_10(arg_5_0, arg_5_1)
	local var_5_0 = require("achievements")

	if not var_5_0.unlocked[arg_5_1] then
		return false
	end

	local var_5_1 = var_0_3.groupOf(arg_5_1)

	for iter_5_0, iter_5_1 in ipairs(var_5_0.defs) do
		if iter_5_1.id == arg_5_1 then
			for iter_5_2, iter_5_3 in pairs(arg_5_0) do
				if iter_5_3 == arg_5_1 or var_5_1 and var_0_3.groupOf(iter_5_3) == var_5_1 then
					return false
				end
			end

			return true
		end
	end

	return false
end

local function var_0_11()
	local var_6_0 = {
		slots = var_0_3.SLOTS
	}

	for iter_6_0 = 1, var_0_3.SLOTS do
		if var_0_3.badges[iter_6_0] then
			var_6_0["badge." .. iter_6_0] = var_0_3.badges[iter_6_0]
		end
	end

	var_0_1.dump(var_0_6, var_6_0)

	var_0_7 = true
end

function var_0_3.loadBadges()
	var_0_3.badges = {}
	var_0_7 = love.filesystem.getInfo(var_0_6) ~= nil

	for iter_7_0, iter_7_1 in var_0_1.pairs(var_0_6) do
		local var_7_0 = tonumber(iter_7_0:match("^badge%.(%d+)$"))

		iter_7_1 = require("achievements").RENAMED[iter_7_1] or iter_7_1

		if var_7_0 and var_7_0 >= 1 and var_7_0 <= var_0_3.SLOTS and var_0_10(var_0_3.badges, iter_7_1) then
			var_0_3.badges[var_7_0] = iter_7_1
		end
	end
end

local function var_0_12()
	local var_8_0 = require("achievements")
	local var_8_1 = {}
	local var_8_2 = {}

	if var_0_3.selected ~= "harbor" then
		var_8_1[#var_8_1 + 1] = var_0_3.selected
	end

	if var_0_3.lights then
		var_8_1[#var_8_1 + 1] = "lights"
	end

	for iter_8_0, iter_8_1 in ipairs(var_0_3.HANGS) do
		if var_0_3.hung[iter_8_1] then
			var_8_1[#var_8_1 + 1] = iter_8_1
		end
	end

	for iter_8_2, iter_8_3 in ipairs(var_8_1) do
		local var_8_3 = var_0_3.REWARDS[iter_8_3]

		if var_8_3 and var_8_0.unlocked[var_8_3] and #var_8_2 < var_0_3.SLOTS and var_0_10(var_8_2, var_8_3) then
			var_8_2[#var_8_2 + 1] = var_8_3
		end
	end

	return var_8_2
end

function var_0_3.load()
	var_0_3.owned = {
		harbor = true
	}
	var_0_3.selected = "harbor"
	var_0_3.lights = false
	var_0_3.hung = {}
	var_0_3.noticed = {}

	local var_9_0 = {}
	local var_9_1 = false

	for iter_9_0, iter_9_1 in var_0_1.pairs(var_0_4()) do
		if iter_9_0 == "badgeSlots" then
			var_9_1 = true
		elseif iter_9_0:match("^badge%.") then
			local var_9_2 = tonumber(iter_9_0:sub(7))

			if var_9_2 and var_9_2 >= 1 and var_9_2 <= var_0_3.SLOTS and var_9_2 % 1 == 0 and var_0_10(var_9_0, iter_9_1) then
				var_9_0[var_9_2] = iter_9_1
			end
		elseif iter_9_0 == "selected" then
			if var_0_3.byId[iter_9_1] then
				var_0_3.selected = iter_9_1
			end
		elseif iter_9_0 == "lights" then
			var_0_3.lights = iter_9_1 == "true"
		elseif iter_9_0:match("^hang%.") then
			local var_9_3 = iter_9_0:sub(6)

			for iter_9_2, iter_9_3 in ipairs(var_0_3.HANGS) do
				if iter_9_3 == var_9_3 and iter_9_1 == "true" then
					var_0_3.hung[var_9_3] = true
				end
			end
		elseif iter_9_0:match("^noticed%.") then
			if iter_9_1 == "true" then
				var_0_3.noticed[iter_9_0:sub(9)] = true
			end
		else
			local var_9_4 = iter_9_0:match("^owned%.(.+)$")

			if var_9_4 and (var_0_3.byId[var_9_4] or var_0_5[var_9_4]) and iter_9_1 == "true" then
				var_0_3.owned[var_9_4] = true
			end
		end
	end

	if not var_0_3.byId[var_0_3.selected] then
		var_0_3.selected = "harbor"
	end

	if var_0_3.lights then
		var_0_3.owned.lights = true
	end

	for iter_9_4 in pairs(var_0_3.hung) do
		var_0_3.owned[iter_9_4] = true
	end

	if not var_0_7 then
		if not var_9_1 then
			var_9_0 = var_0_12()
		end

		if next(var_9_0) then
			var_0_3.badges = {}

			for iter_9_5 = 1, var_0_3.SLOTS do
				var_0_3.badges[iter_9_5] = var_9_0[iter_9_5]
			end

			var_0_11()
		end
	end

	var_0_9()
end

function var_0_3.save()
	local var_10_0 = {
		badgeSlots = true,
		selected = var_0_3.selected,
		lights = var_0_3.lights
	}

	for iter_10_0 in pairs(var_0_3.owned) do
		var_10_0["owned." .. iter_10_0] = true
	end

	for iter_10_1 in pairs(var_0_3.noticed) do
		var_10_0["noticed." .. iter_10_1] = true
	end

	for iter_10_2 in pairs(var_0_3.hung) do
		var_10_0["hang." .. iter_10_2] = true
	end

	var_0_1.dump(var_0_4(), var_10_0)
	require("save").flush()
end

function var_0_3.isOwned(arg_11_0)
	if var_0_5[arg_11_0] and require("gamble").NOT_IN_DEMO then
		return true
	end

	if var_0_3.owned[arg_11_0] then
		return true
	end

	local var_11_0 = var_0_3.REWARDS[arg_11_0]

	return var_11_0 and require("achievements").unlocked[var_11_0] and true or false
end

function var_0_3.tableId()
	local var_12_0 = var_0_3.byId[var_0_3.selected]

	if not var_12_0 or not var_0_3.isOwned(var_12_0.id) then
		return "harbor"
	end

	return var_12_0.id
end

function var_0_3.slotOf(arg_13_0)
	for iter_13_0 = 1, var_0_3.SLOTS do
		if var_0_3.badges[iter_13_0] == arg_13_0 then
			return iter_13_0
		end
	end
end

function var_0_3.groupOf(arg_14_0)
	local var_14_0 = arg_14_0 and var_0_3.rewardOf[arg_14_0]

	if not var_14_0 then
		return nil
	end

	if var_0_5[var_14_0] then
		return "hang"
	end

	if var_0_3.byId[var_14_0] then
		return "color"
	end

	return nil
end

function var_0_3.slotFor(arg_15_0)
	if var_0_3.slotOf(arg_15_0) then
		return nil
	end

	local var_15_0 = var_0_3.groupOf(arg_15_0)

	if var_15_0 then
		for iter_15_0 = 1, var_0_3.SLOTS do
			if var_0_3.badges[iter_15_0] and var_0_3.groupOf(var_0_3.badges[iter_15_0]) == var_15_0 then
				return iter_15_0
			end
		end
	end

	for iter_15_1 = 1, var_0_3.SLOTS do
		if not var_0_3.badges[iter_15_1] then
			return iter_15_1
		end
	end
end

function var_0_3.equipBadge(arg_16_0, arg_16_1)
	if not require("achievements").unlocked[arg_16_0] then
		return nil, "locked"
	end

	if var_0_3.slotOf(arg_16_0) then
		return nil, "in"
	end

	local var_16_0 = var_0_3.slotFor(arg_16_0)

	if not var_16_0 then
		return nil, "full"
	end

	local var_16_1 = var_0_3.badges[var_16_0]

	if var_16_1 then
		var_0_8(var_16_1, false)
	end

	var_0_3.badges[var_16_0] = arg_16_0

	var_0_8(arg_16_0, true)
	var_0_11()
	var_0_3.save()

	local var_16_2 = var_0_3.rewardOf[arg_16_0]

	if var_16_2 and not arg_16_1 then
		require("mrshrimp").noticeDeco(var_0_5[var_16_2] and var_16_2 or "color")
	end

	return var_16_0, var_16_1
end

function var_0_3.unequipSlot(arg_17_0)
	local var_17_0 = var_0_3.badges[arg_17_0]

	if not var_17_0 then
		return nil
	end

	var_0_3.badges[arg_17_0] = nil

	var_0_8(var_17_0, false)
	var_0_11()
	var_0_3.save()

	return var_17_0
end

function var_0_3.badgeCount()
	local var_18_0 = 0

	for iter_18_0 = 1, var_0_3.SLOTS do
		if var_0_3.badges[iter_18_0] then
			var_18_0 = var_18_0 + 1
		end
	end

	return var_18_0
end

function var_0_3.resetRun()
	var_0_3.owned = {
		harbor = true
	}
	var_0_3.selected = "harbor"
	var_0_3.lights = false
	var_0_3.hung = {}
	var_0_3.noticed = {}

	var_0_9()
	var_0_3.save()
end

function var_0_3.tableColor()
	return var_0_3.byId[var_0_3.tableId()].color
end

local var_0_13 = 0.22
local var_0_14 = {
	0,
	0,
	0
}

function var_0_3.edgeColor()
	local var_21_0 = var_0_3.tableColor()

	var_0_14[1], var_0_14[2], var_0_14[3] = var_21_0[1] * var_0_13, var_21_0[2] * var_0_13, var_21_0[3] * var_0_13

	return var_0_14
end

function var_0_3.buy(arg_22_0)
	local var_22_0 = var_0_3.byId[arg_22_0]

	if not var_22_0 then
		return "poor"
	end

	if var_0_3.owned[arg_22_0] then
		return "owned"
	end

	if not var_0_0.canAfford(var_22_0.cost) then
		return "poor"
	end

	var_0_0.spend(var_22_0.cost)

	var_0_3.owned[arg_22_0] = true
	var_0_3.selected = arg_22_0

	var_0_3.save()

	return "ok"
end

function var_0_3.grant(arg_23_0)
	if var_0_5[arg_23_0] then
		var_0_3.owned[arg_23_0] = true

		if arg_23_0 == "lights" then
			var_0_3.lights = true
		else
			var_0_3.hung[arg_23_0] = true
		end

		var_0_3.save()

		return true
	end

	if not var_0_3.byId[arg_23_0] then
		return false
	end

	var_0_3.owned[arg_23_0] = true
	var_0_3.selected = arg_23_0

	var_0_3.save()

	return true
end

function var_0_3.firstUse(arg_24_0)
	if var_0_3.noticed[arg_24_0] then
		return false
	end

	var_0_3.noticed[arg_24_0] = true

	var_0_3.save()

	return true
end

function var_0_3.isHung(arg_25_0)
	return var_0_3.hung[arg_25_0] == true
end

function var_0_3.select(arg_26_0)
	if not var_0_3.isOwned(arg_26_0) or var_0_3.selected == arg_26_0 then
		return false
	end

	var_0_3.selected = arg_26_0

	var_0_3.save()

	return true
end

return var_0_3
