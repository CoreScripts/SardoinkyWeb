local var_0_0 = require("kvfile")
local var_0_1 = require("util")
local var_0_2 = {}
local var_0_3 = "locker.txt"
local var_0_4 = 5000
local var_0_5 = 9999

var_0_2.CANS = {
	{
		itemdef = 200,
		id = "can_series1",
		look = "mystery"
	},
	{
		itemdef = 201,
		id = "can_series2",
		look = "midnight"
	},
	{
		itemdef = 202,
		id = "can_series3",
		look = "puffedup"
	}
}
var_0_2.VOUCHER_PRICE = 1
var_0_2.canById = {}

for iter_0_0, iter_0_1 in ipairs(var_0_2.CANS) do
	assert(not var_0_2.canById[iter_0_1.id], "locker: duplicate " .. iter_0_1.id)

	var_0_2.canById[iter_0_1.id] = iter_0_1
end

var_0_2.DEFAULT_CAN = var_0_2.CANS[1].id

function var_0_2.canName(arg_1_0)
	arg_1_0 = type(arg_1_0) == "table" and arg_1_0 or var_0_2.canById[arg_1_0]

	return require("i18n").t("locker." .. (arg_1_0 and arg_1_0.id or var_0_2.DEFAULT_CAN))
end

function var_0_2.caseOf(arg_2_0)
	arg_2_0 = type(arg_2_0) == "table" and arg_2_0 or var_0_2.canById[arg_2_0]

	local var_2_0 = require("cases")

	return arg_2_0 and var_2_0.byId[arg_2_0.look] or var_2_0.byId.mystery
end

local function var_0_6(arg_3_0)
	local var_3_0 = require("cases")

	return var_3_0.luckyPool(arg_3_0, arg_3_0.fishPool, var_3_0.luckFor(arg_3_0))
end

var_0_2.rollPool = var_0_6

local var_0_7 = {}
local var_0_8 = 0
local var_0_9 = {}
local var_0_10 = 0

local function var_0_11()
	var_0_9, var_0_10 = {}, 0

	for iter_4_0, iter_4_1 in ipairs(var_0_7) do
		var_0_9[iter_4_1.species] = (var_0_9[iter_4_1.species] or 0) + 1
		var_0_10 = var_0_10 + iter_4_1.value
	end
end

function var_0_2.items()
	return var_0_7
end

function var_0_2.count()
	return #var_0_7
end

function var_0_2.copies(arg_7_0)
	return var_0_9[arg_7_0] or 0
end

function var_0_2.totalWorth()
	return var_0_10
end

function var_0_2.ownedIn(arg_9_0)
	local var_9_0 = 0

	for iter_9_0, iter_9_1 in ipairs(arg_9_0 or {}) do
		if (var_0_9[iter_9_1.species] or 0) > 0 then
			var_9_0 = var_9_0 + 1
		end
	end

	return var_9_0
end

function var_0_2.typeOf(arg_10_0)
	local var_10_0 = require("fish").byId[arg_10_0.species]

	if not var_10_0 then
		return nil
	end

	return require("cases").withCaseRarity(var_10_0, var_0_2.caseOf(arg_10_0.can))
end

function var_0_2.tierColor(arg_11_0)
	local var_11_0 = require("fish").rarities[arg_11_0]

	return var_11_0 and var_11_0.color or {
		1,
		1,
		1
	}
end

local var_0_12 = {}

function var_0_2.canCount(arg_12_0)
	return var_0_12[arg_12_0] or 0
end

function var_0_2.grantCan(arg_13_0, arg_13_1)
	if not var_0_2.canById[arg_13_0] then
		return false
	end

	var_0_12[arg_13_0] = var_0_1.clamp((var_0_12[arg_13_0] or 0) + (arg_13_1 or 1), 0, var_0_5)

	var_0_2.save()

	return true
end

function var_0_2.markSeen(arg_14_0)
	for iter_14_0, iter_14_1 in ipairs(var_0_7) do
		if iter_14_1.serial == arg_14_0 and iter_14_1.new then
			iter_14_1.new = false

			var_0_2.save()

			return
		end
	end
end

function var_0_2.load()
	var_0_7, var_0_8, var_0_12 = {}, 0, {}

	local var_15_0 = {}
	local var_15_1 = 0
	local var_15_2 = require("fish").byId

	for iter_15_0, iter_15_1 in var_0_0.pairs(var_0_3) do
		local var_15_3 = iter_15_0:match("^can%.([%w_]+)$")
		local var_15_4, var_15_5 = iter_15_0:match("^item%.(%d+)%.(%a+)$")
		local var_15_6 = var_15_4 and tonumber(var_15_4)

		if iter_15_0 == "serial" then
			var_15_1 = math.max(0, math.floor(var_0_1.finite(iter_15_1, 0)))
		elseif var_15_3 then
			if var_0_2.canById[var_15_3] then
				var_0_12[var_15_3] = var_0_1.clamp(math.floor(var_0_1.finite(iter_15_1, 0)), 0, var_0_5)
			end
		elseif var_15_6 and var_15_6 >= 1 and var_15_6 <= var_0_4 then
			local var_15_7 = var_15_0[var_15_6] or {}

			var_15_0[var_15_6] = var_15_7

			if var_15_5 == "species" or var_15_5 == "can" then
				var_15_7[var_15_5] = iter_15_1
			elseif var_15_5 == "serial" or var_15_5 == "value" or var_15_5 == "at" then
				var_15_7[var_15_5] = var_0_1.finite(iter_15_1, nil)
			elseif var_15_5 == "new" then
				var_15_7.new = iter_15_1 == "1"
			end
		end
	end

	local var_15_8 = {}

	for iter_15_2 in pairs(var_15_0) do
		var_15_8[#var_15_8 + 1] = iter_15_2
	end

	table.sort(var_15_8)

	local var_15_9 = 0

	for iter_15_3, iter_15_4 in ipairs(var_15_8) do
		local var_15_10 = var_15_0[iter_15_4]

		if var_15_10.species and var_15_2[var_15_10.species] then
			local var_15_11 = math.max(1, math.floor(var_15_10.serial or 0))

			var_0_7[#var_0_7 + 1] = {
				species = var_15_10.species,
				serial = var_15_11,
				value = math.max(0, var_15_10.value or 0),
				at = math.max(0, math.floor(var_15_10.at or 0)),
				new = var_15_10.new == true,
				can = var_15_10.can and var_0_2.canById[var_15_10.can] and var_15_10.can or var_0_2.DEFAULT_CAN
			}
			var_15_9 = math.max(var_15_9, var_15_11)
		end
	end

	var_0_8 = math.max(var_15_1, var_15_9)

	var_0_11()
end

function var_0_2.save()
	local var_16_0 = {
		serial = string.format("%d", var_0_8)
	}

	for iter_16_0, iter_16_1 in ipairs(var_0_7) do
		local var_16_1 = "item." .. iter_16_0 .. "."

		var_16_0[var_16_1 .. "species"] = iter_16_1.species
		var_16_0[var_16_1 .. "serial"] = string.format("%d", iter_16_1.serial)
		var_16_0[var_16_1 .. "value"] = string.format("%.17g", iter_16_1.value)
		var_16_0[var_16_1 .. "at"] = string.format("%d", iter_16_1.at or 0)
		var_16_0[var_16_1 .. "can"] = iter_16_1.can

		if iter_16_1.new then
			var_16_0[var_16_1 .. "new"] = "1"
		end
	end

	for iter_16_2, iter_16_3 in pairs(var_0_12) do
		if iter_16_3 > 0 then
			var_16_0["can." .. iter_16_2] = string.format("%d", iter_16_3)
		end
	end

	var_0_0.dump(var_0_3, var_16_0)
end

function var_0_2.canOpen(arg_17_0)
	arg_17_0 = arg_17_0 or var_0_2.DEFAULT_CAN

	if require("net").started then
		return false, "locker.coop_closed"
	end

	if not var_0_2.canById[arg_17_0] or var_0_2.canCount(arg_17_0) < 1 then
		return false, "locker.need_can"
	end

	return true
end

function var_0_2.open(arg_18_0)
	arg_18_0 = arg_18_0 or var_0_2.DEFAULT_CAN

	local var_18_0, var_18_1 = var_0_2.canOpen(arg_18_0)

	if not var_18_0 then
		return nil, var_18_1
	end

	local var_18_2 = var_0_2.caseOf(arg_18_0)
	local var_18_3 = require("fish").pick(var_0_6(var_18_2))

	var_0_12[arg_18_0] = var_0_12[arg_18_0] - 1
	var_0_8 = var_0_8 + 1

	local var_18_4 = {
		new = true,
		species = var_18_3.id,
		serial = var_0_8,
		value = require("caselevels").scaleBase(var_18_2.id, var_18_3.value),
		at = os.time(),
		can = arg_18_0
	}

	var_0_7[#var_0_7 + 1] = var_18_4

	var_0_11()
	var_0_2.save()

	local var_18_5 = var_0_2.typeOf(var_18_4)

	require("achievements").emit({
		type = "exclusive_unboxed",
		def = var_18_3.id,
		tier = var_18_5.rarity
	})

	return var_18_4, var_18_5
end

var_0_2.CAN_ART_W, var_0_2.CAN_ART_H = 730, 320

function var_0_2.canArt(arg_19_0)
	local var_19_0 = require("resources").images
	local var_19_1 = var_0_2.caseOf(arg_19_0)
	local var_19_2 = var_19_1 and var_19_1.coverImage or var_19_0.caseCovers and var_19_0.caseCovers.mystery
	local var_19_3 = var_19_1 and var_19_1.bodyImage or var_19_0.caseBodies and var_19_0.caseBodies.mystery
	local var_19_4 = var_19_1 and var_19_1.backImage or var_19_0.caseBacks and var_19_0.caseBacks.mystery

	return var_19_2, var_19_3, var_19_4
end

function var_0_2.drawCan(arg_20_0, arg_20_1, arg_20_2, arg_20_3, arg_20_4)
	local var_20_0, var_20_1, var_20_2 = var_0_2.canArt(arg_20_0)
	local var_20_3 = arg_20_3 / var_0_2.CAN_ART_W
	local var_20_4 = var_0_2.CAN_ART_W / 2
	local var_20_5 = var_0_2.CAN_ART_H / 2

	if arg_20_4 then
		love.graphics.setColor(0, 0, 0, arg_20_4)

		if var_20_2 then
			love.graphics.draw(var_20_2, arg_20_1, arg_20_2, 0, var_20_3, var_20_3, var_20_4, var_20_5)
		end

		love.graphics.setColor(1, 1, 1, 1)

		return
	end

	love.graphics.setColor(1, 1, 1, 1)

	if var_20_2 then
		love.graphics.draw(var_20_2, arg_20_1, arg_20_2, 0, var_20_3, var_20_3, var_20_4, var_20_5)
	end

	love.graphics.setColor(0.82, 0.86, 0.84, 1)

	if var_20_0 then
		love.graphics.draw(var_20_0, arg_20_1, arg_20_2, 0, var_20_3, var_20_3, var_20_4, var_20_5)
	end

	love.graphics.setColor(1, 1, 1, 1)

	if var_20_1 then
		love.graphics.draw(var_20_1, arg_20_1, arg_20_2, 0, var_20_3, var_20_3, var_20_4, var_20_5)
	end
end

local function var_0_13(arg_21_0)
	local var_21_0 = require("fish").spriteForId(arg_21_0) or require("resources").images.anchovy
	local var_21_1 = require("resources").spriteBounds[var_21_0] or {
		y = 0,
		x = 0,
		w = var_21_0:getWidth(),
		h = var_21_0:getHeight()
	}

	return var_21_0, var_21_1
end

function var_0_2.fitScale(arg_22_0, arg_22_1, arg_22_2)
	local var_22_0, var_22_1 = var_0_13(arg_22_0)

	return math.min(arg_22_1 / math.max(1, var_22_1.w), arg_22_2 / math.max(1, var_22_1.h))
end

function var_0_2.drawFish(arg_23_0, arg_23_1, arg_23_2, arg_23_3, arg_23_4)
	local var_23_0, var_23_1 = var_0_13(arg_23_0)

	love.graphics.setColor(1, 1, 1, arg_23_4 or 1)
	love.graphics.draw(var_23_0, arg_23_1, arg_23_2, 0, arg_23_3, arg_23_3, var_23_1.x + var_23_1.w / 2, var_23_1.y + var_23_1.h / 2)
	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_2
