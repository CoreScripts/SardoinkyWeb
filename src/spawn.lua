local var_0_0 = require("fish")
local var_0_1 = require("cases")
local var_0_2 = require("signatures")
local var_0_3 = require("stickers")
local var_0_4 = {}

local function var_0_5(arg_1_0)
	arg_1_0 = arg_1_0 or {}

	return arg_1_0.ticket or arg_1_0.affixes or arg_1_0.signature or arg_1_0.stickers or arg_1_0.prestige or arg_1_0.jackpot or arg_1_0.species
end

var_0_4.isForcedPull = var_0_5

local function var_0_6(arg_2_0, arg_2_1)
	for iter_2_0, iter_2_1 in pairs(arg_2_1) do
		arg_2_0[iter_2_0] = iter_2_1
	end

	return arg_2_0
end

local function var_0_7(arg_3_0)
	local var_3_0 = {}

	for iter_3_0, iter_3_1 in ipairs(arg_3_0) do
		var_3_0[#var_3_0 + 1] = iter_3_1
	end

	return var_3_0
end

local function var_0_8()
	return love.math.random() < 0.5 and -1 or 1
end

local function var_0_9(arg_5_0, arg_5_1, arg_5_2)
	local var_5_0 = var_0_0.SLOT_SIZE * 0.96 * var_0_0.HORIZONTAL_SCALE
	local var_5_1 = arg_5_2.h * 0.875
	local var_5_2 = 0

	if arg_5_1 > 1 then
		var_5_2 = math.min((var_5_1 - var_5_0) / (arg_5_1 - 1), var_5_0 * 0.4)
	end

	local var_5_3 = -((arg_5_1 - 1) * var_5_2 + var_5_0) / 2 + var_5_0 / 2

	return arg_5_2.x, arg_5_2.y + var_5_3 + arg_5_0 * var_5_2
end

local function var_0_10(arg_6_0, arg_6_1, arg_6_2, arg_6_3)
	return {
		mode = "atSlot",
		faceDown = true,
		flipped = false,
		flipping = false,
		flipSign = 1,
		flipT = 0,
		atSlotTime = 0,
		facing = 1,
		x = arg_6_0,
		y = arg_6_1,
		slotX = arg_6_0,
		slotY = arg_6_1,
		slotIdx = arg_6_2,
		seed = arg_6_3
	}
end

local function var_0_11(arg_7_0, arg_7_1)
	arg_7_0.value, arg_7_0.stickers = 0, {}

	return var_0_6(arg_7_0, arg_7_1)
end

local function var_0_12(arg_8_0)
	return var_0_11(arg_8_0, {
		isEmpty = true,
		faceDown = false,
		flipped = true,
		flipT = 1,
		type = {
			id = "empty",
			value = 0,
			rarity = "common",
			name = require("i18n").t("sentinel.empty")
		},
		affixes = {},
		reveals = {}
	})
end

local function var_0_13(arg_9_0)
	local var_9_0 = var_0_12(arg_9_0)

	var_9_0.type = {
		id = "sarduun",
		value = 0,
		rarity = "common",
		name = require("i18n").t("sentinel.sarduun")
	}
	var_9_0.isSarduun = true

	return var_9_0
end

local function var_0_14(arg_10_0, arg_10_1)
	local var_10_0 = require("pickles").species()

	return var_0_11(arg_10_0, {
		isPickle = true,
		type = var_10_0,
		facing = var_0_8(),
		fitScale = var_0_0.wellFit(var_10_0, arg_10_1)
	})
end

local function var_0_15(arg_11_0, arg_11_1)
	local var_11_0 = require("prestige").ticket

	return var_0_11(arg_11_0, {
		isTicket = true,
		type = var_11_0,
		facing = var_0_8(),
		fitScale = var_0_0.wellFit(var_11_0, arg_11_1)
	})
end

local function var_0_16(arg_12_0, arg_12_1, arg_12_2)
	if arg_12_1.ticket then
		return arg_12_1.ticket ~= "none"
	end

	return not arg_12_2 and require("prestige").rollVoucher(arg_12_0)
end

local function var_0_17(arg_13_0)
	local var_13_0 = var_0_1.emptyChanceFor(arg_13_0, require("caselevels").empStreak(arg_13_0 and arg_13_0.id))

	return var_13_0 > 0 and var_13_0 > love.math.random()
end

local function var_0_18(arg_14_0, arg_14_1, arg_14_2)
	if arg_14_1.species then
		return arg_14_1.species
	end

	local var_14_0 = arg_14_0 and arg_14_0.fishPool

	if arg_14_1.premium and var_14_0 then
		local var_14_1 = require("gilding")

		var_14_0 = var_14_1.bendPool(var_14_0, var_14_1.PREMIUM_JACKPOT_MULT)
	end

	local var_14_2 = var_0_1.luckyPool(arg_14_0, var_14_0, var_0_1.luckFor(arg_14_0))

	if arg_14_1.printed and not arg_14_2 then
		var_14_2 = var_0_1.printedPool(arg_14_0, var_14_2)
	end

	if not arg_14_1.premium and not arg_14_2 then
		var_14_2 = var_0_1.firstOpenPool(arg_14_0, var_14_2)
	end

	return var_0_0.pick(var_14_2)
end

local function var_0_19(arg_15_0, arg_15_1, arg_15_2)
	if arg_15_1.affixes == "none" or arg_15_2 then
		return {}
	end

	if arg_15_1.affixes then
		return var_0_7(arg_15_1.affixes)
	end

	return var_0_0.rollAffixes(nil, arg_15_0)
end

local function var_0_20(arg_16_0, arg_16_1, arg_16_2)
	if arg_16_1.signature == "none" or arg_16_2 then
		return nil
	end

	if arg_16_1.signature then
		return arg_16_1.signature
	end

	return var_0_2.roll(arg_16_0 and arg_16_0.signatureChance, arg_16_0 and arg_16_0.signaturePool)
end

local function var_0_21(arg_17_0, arg_17_1, arg_17_2, arg_17_3)
	if arg_17_1.stickers == "none" or arg_17_3 or arg_17_2.noStickers then
		return {}
	end

	if arg_17_1.stickers then
		return var_0_7(arg_17_1.stickers)
	end

	return var_0_3.roll(var_0_3.caseChance(arg_17_0), var_0_3.casePool(arg_17_0), var_0_3.slots())
end

local function var_0_22(arg_18_0, arg_18_1, arg_18_2)
	local var_18_0 = require("caselevels").scaleBase(arg_18_0 and arg_18_0.id, arg_18_2.value)

	if arg_18_1.printed then
		var_18_0 = require("util").roundValue(var_18_0 * require("printer").COPY_VALUE)
	end

	return var_18_0
end

local function var_0_23(arg_19_0, arg_19_1, arg_19_2, arg_19_3)
	local var_19_0 = var_0_18(arg_19_1, arg_19_2, arg_19_3)
	local var_19_1 = var_19_0.plain == true
	local var_19_2 = var_0_19(arg_19_1, arg_19_2, var_19_1)

	var_0_0.indexAffixes(var_19_2)

	local var_19_3 = var_0_20(arg_19_1, arg_19_2, var_19_1)
	local var_19_4 = var_0_21(arg_19_1, arg_19_2, var_19_0, var_19_1)
	local var_19_5 = var_0_22(arg_19_1, arg_19_2, var_19_0)
	local var_19_6 = var_0_1.withCaseRarity(var_19_0, arg_19_1)
	local var_19_7 = var_0_6(arg_19_0, {
		type = var_19_6,
		affixes = var_19_2,
		signature = var_19_3,
		stickers = var_19_4,
		vBase = var_19_5,
		doubleForced = arg_19_2.jackpot and not var_19_1 and true or nil,
		isPrestige = arg_19_2.prestige and true or nil,
		facing = var_19_6.facing or var_0_8(),
		fitScale = var_0_0.wellFit(var_19_6, arg_19_1)
	})

	var_19_7.value = var_0_0.fullValue(var_19_7)

	return var_19_7
end

local function var_0_24(arg_20_0, arg_20_1, arg_20_2, arg_20_3, arg_20_4)
	local var_20_0 = var_0_10(arg_20_3, arg_20_4, arg_20_2, love.math.random(0, 999999999))

	if arg_20_0 and arg_20_0.sarduun and not arg_20_1.species then
		return var_0_13(var_20_0)
	end

	local var_20_1 = var_0_5(arg_20_1)

	if arg_20_1.ticket == "pickle" or not var_20_1 and require("pickles").rolls() then
		return var_0_14(var_20_0, arg_20_0)
	end

	if var_0_16(arg_20_0, arg_20_1, var_20_1) then
		return var_0_15(var_20_0, arg_20_0)
	end

	if not var_20_1 and var_0_17(arg_20_0) then
		return var_0_12(var_20_0)
	end

	return var_0_23(var_20_0, arg_20_0, arg_20_1, var_20_1)
end

local function var_0_25(arg_21_0, arg_21_1, arg_21_2)
	if not arg_21_0 or not arg_21_0.id or var_0_5(arg_21_1) then
		return
	end

	local var_21_0 = false

	for iter_21_0, iter_21_1 in ipairs(arg_21_2) do
		if iter_21_1.isPickle or iter_21_1.isTicket then
			return
		end

		if iter_21_1.isEmpty then
			var_21_0 = true
		end
	end

	require("caselevels").noteCan(arg_21_0.id, var_21_0)
end

function var_0_4.rollCan(arg_22_0, arg_22_1, arg_22_2, arg_22_3)
	if arg_22_0 == var_0_1.debt then
		var_0_1.refreshDebtPool()
	end

	arg_22_1 = arg_22_1 or {}
	arg_22_3 = arg_22_3 or 1

	local var_22_0 = require("pickles")
	local var_22_1 = not var_0_5(arg_22_1) and not arg_22_1.machine and (not arg_22_0 or not arg_22_0.sarduun) and var_22_0.free() > 0

	var_22_0.rolling = var_22_1

	local var_22_2 = {}

	for iter_22_0 = 0, arg_22_3 - 1 do
		local var_22_3, var_22_4 = var_0_9(iter_22_0, arg_22_3, arg_22_2)

		var_22_2[#var_22_2 + 1] = var_0_24(arg_22_0, arg_22_1, iter_22_0, var_22_3, var_22_4)
	end

	var_22_0.rolling = nil

	var_0_25(arg_22_0, arg_22_1, var_22_2)

	if var_22_1 and var_22_2[1] and not var_22_2[1].isPickle then
		for iter_22_1, iter_22_2 in ipairs(var_22_2) do
			iter_22_2.pickleLuck = true
		end
	end

	return var_22_2
end

return var_0_4
