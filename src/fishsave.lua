local var_0_0 = require("fish")
local var_0_1 = require("signatures")
local var_0_2 = require("stickers")
local var_0_3 = require("prestige")
local var_0_4 = "empty"
local var_0_5 = "ticket"
local var_0_6 = "sarduun"

assert(not var_0_0.byId[var_0_6], "fishsave: 'sarduun' is a sentinel id, not a species")

local var_0_7 = "pickle"

assert(not var_0_0.byId[var_0_7], "fishsave: 'pickle' is a sentinel id, not a species")

local var_0_8 = {}

local function var_0_9(arg_1_0)
	if arg_1_0 == var_0_4 or arg_1_0 == var_0_5 or arg_1_0 == var_0_6 or arg_1_0 == var_0_7 then
		return arg_1_0
	end

	return require("legacyids").sentinel[arg_1_0]
end

var_0_8.sentinelOf = var_0_9

local function var_0_10(arg_2_0, arg_2_1)
	if not arg_2_0 or #arg_2_0 == 0 then
		return nil
	end

	local var_2_0 = {}

	for iter_2_0, iter_2_1 in ipairs(arg_2_0) do
		var_2_0[#var_2_0 + 1] = iter_2_1[arg_2_1]
	end

	return table.concat(var_2_0, ",")
end

local function var_0_11(arg_3_0)
	if not arg_3_0 or #arg_3_0 == 0 then
		return nil
	end

	local var_3_0 = {}

	for iter_3_0, iter_3_1 in ipairs(arg_3_0) do
		local var_3_1 = var_0_0.affixById[iter_3_1.id]

		var_3_0[#var_3_0 + 1] = var_3_1 and iter_3_1.valueMult ~= var_3_1.valueMult and iter_3_1.id .. ":" .. iter_3_1.valueMult or iter_3_1.id
	end

	return table.concat(var_3_0, ",")
end

local function var_0_12(arg_4_0)
	local var_4_0 = {}

	if not arg_4_0 then
		return var_4_0
	end

	for iter_4_0 in arg_4_0:gmatch("[^,]+") do
		local var_4_1, var_4_2 = iter_4_0:match("^(.-):(%d+)$")
		local var_4_3 = var_0_0.affixById[var_0_0.affixIdOf(var_4_1 or iter_4_0) or ""]

		if var_4_3 then
			if var_4_2 then
				local var_4_4 = {}

				for iter_4_1, iter_4_2 in pairs(var_4_3) do
					var_4_4[iter_4_1] = iter_4_2
				end

				var_4_4.valueMult = tonumber(var_4_2)
				var_4_3 = var_4_4
			end

			table.insert(var_4_0, var_4_3)
		end
	end

	return var_4_0
end

function var_0_8.toRow(arg_5_0)
	if not arg_5_0 or not arg_5_0.type then
		return nil
	end

	if arg_5_0.isEmpty or arg_5_0.isTicket or arg_5_0.isPickle then
		return {
			value = 0,
			species = arg_5_0.isSarduun and var_0_6 or arg_5_0.isEmpty and var_0_4 or arg_5_0.isPickle and var_0_7 or var_0_5,
			facing = arg_5_0.facing or 1
		}
	end

	return {
		species = arg_5_0.type.id,
		treatments = var_0_11(arg_5_0.affixes),
		signature = arg_5_0.signature and arg_5_0.signature.id or nil,
		stickers = var_0_10(arg_5_0.stickers, "id"),
		value = arg_5_0.value or 0,
		facing = arg_5_0.facing or 1,
		prestige = arg_5_0.isPrestige and true or nil,
		double = arg_5_0.doubleRoll
	}
end

function var_0_8.attach(arg_6_0, arg_6_1)
	local var_6_0 = var_0_8.toRow(arg_6_1)

	if not var_6_0 then
		return
	end

	arg_6_0.opened = true
	arg_6_0.species = var_6_0.species
	arg_6_0.modifier = nil
	arg_6_0.treatments = var_6_0.treatments
	arg_6_0.signature = var_6_0.signature
	arg_6_0.stickers = var_6_0.stickers
	arg_6_0.value = var_6_0.value
	arg_6_0.facing = var_6_0.facing
	arg_6_0.prestige = var_6_0.prestige
	arg_6_0.double = var_6_0.double
end

local function var_0_13(arg_7_0)
	arg_7_0.slotIdx = 0
	arg_7_0.mode = "atSlot"
	arg_7_0.atSlotTime = 1
	arg_7_0.openedAt = love.timer.getTime() - 1
	arg_7_0.faceDown = false
	arg_7_0.flipped = true
	arg_7_0.showHalo = true
	arg_7_0.flipping = false
	arg_7_0.flipT = 1
	arg_7_0.flipSign = 1
	arg_7_0.relX, arg_7_0.relY, arg_7_0.relSlotX, arg_7_0.relSlotY = 0, 0, 0, 0

	return arg_7_0
end

function var_0_8.toFish(arg_8_0, arg_8_1)
	if not arg_8_0.opened or not arg_8_0.species then
		return nil
	end

	local var_8_0 = var_0_9(arg_8_0.species)

	if var_8_0 then
		local var_8_1 = var_8_0 == var_0_5
		local var_8_2 = var_8_0 == var_0_6
		local var_8_3 = var_8_0 == var_0_7
		local var_8_4 = require("i18n").t

		return var_0_13({
			value = 0,
			type = var_8_1 and var_0_3.ticket or var_8_3 and require("pickles").species() or var_8_2 and {
				value = 0,
				rarity = "common",
				id = var_0_6,
				name = var_8_4("sentinel.sarduun")
			} or {
				value = 0,
				rarity = "common",
				id = var_0_4,
				name = var_8_4("sentinel.empty")
			},
			isEmpty = not var_8_1 and not var_8_3 or nil,
			isSarduun = var_8_2 or nil,
			isTicket = var_8_1 or nil,
			isPickle = var_8_3 or nil,
			affixes = {},
			stickers = {},
			reveals = {},
			facing = arg_8_0.facing or 1,
			seed = love.math.random(0, 999999999)
		})
	end

	local var_8_5 = var_0_0.byId[var_0_0.idOf(arg_8_0.species) or ""]

	if not var_8_5 then
		return nil
	end

	local var_8_6 = require("cases").withCaseRarity(var_8_5, arg_8_1)
	local var_8_7 = var_0_12(arg_8_0.treatments)
	local var_8_8 = arg_8_0.modifier and var_0_0.affixById[var_0_0.affixIdOf(arg_8_0.modifier) or ""] or nil

	if var_8_8 then
		table.insert(var_8_7, 1, var_8_8)
	end

	var_0_0.indexAffixes(var_8_7)

	local var_8_9 = arg_8_0.signature and var_0_1.byId[var_0_1.idOf(arg_8_0.signature) or ""] or nil
	local var_8_10 = {}

	if arg_8_0.stickers then
		for iter_8_0 in arg_8_0.stickers:gmatch("[^,]+") do
			local var_8_11 = var_0_2.byId[var_0_2.idOf(iter_8_0) or ""]

			if var_8_11 then
				table.insert(var_8_10, var_8_11)
			end
		end
	end

	local var_8_12 = love.math.random(0, 999999999)

	return var_0_13({
		type = var_8_6,
		affixes = var_8_7,
		signature = var_8_9,
		stickers = var_8_10,
		value = arg_8_0.value or 0,
		seed = var_8_12,
		facing = arg_8_0.facing or 1,
		isPrestige = arg_8_0.prestige or nil,
		doubleRoll = (arg_8_0.double == "hit" or arg_8_0.double == "offer" or arg_8_0.double == "lost") and arg_8_0.double or nil
	})
end

return var_0_8
