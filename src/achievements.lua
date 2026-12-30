local var_0_0 = require("kvfile")
local var_0_1 = {}
local var_0_2 = "achievements.txt"

var_0_1.stats = {
	lockerOpened = 0,
	ticketsUsed = 0,
	ticketsPulled = 0,
	totalEarned = 0,
	fishRevealed = 0,
	handOpened = 0,
	tinsOpened = 0
}

local function var_0_3()
	return require("logbook")
end

local function var_0_4()
	return var_0_3().count()
end

local function var_0_5()
	return var_0_3().setsDone()
end

local function var_0_6(arg_4_0)
	local var_4_0, var_4_1 = var_0_4()
	local var_4_2 = math.max(1, math.ceil(var_4_1 * arg_4_0))

	return var_4_1 > 0 and var_4_2 <= var_4_0, math.min(var_4_0, var_4_2), var_4_2
end

local var_0_7 = {
	coelacanth = true,
	giant_squid = true,
	coffinfish = true
}

local function var_0_8(arg_5_0, arg_5_1, arg_5_2, arg_5_3)
	return {
		id = arg_5_0,
		name = arg_5_1,
		desc = arg_5_3,
		check = function(arg_6_0)
			return arg_6_0.totalEarned >= arg_5_2
		end,
		progress = function(arg_7_0)
			return math.min(arg_7_0.totalEarned, arg_5_2), arg_5_2
		end
	}
end

var_0_1.unlocked = {}
var_0_1.TOAST = false
var_0_1.defs = {
	{
		name = "FIRST CRACK",
		id = "first_crack",
		desc = "Pop your first can.",
		check = function(arg_8_0)
			return arg_8_0.tinsOpened >= 1
		end
	},
	{
		name = "MAKING BANK",
		id = "making_bank",
		desc = "Open 100 cans.",
		check = function(arg_9_0)
			return arg_9_0.tinsOpened >= 100
		end,
		progress = function(arg_10_0)
			return math.min(arg_10_0.tinsOpened, 100), 100
		end
	},
	{
		name = "WORKAHOLIC",
		id = "workaholic",
		desc = "Open 1,000 cans.",
		check = function(arg_11_0)
			return arg_11_0.tinsOpened >= 1000
		end,
		progress = function(arg_12_0)
			return math.min(arg_12_0.tinsOpened, 1000), 1000
		end
	},
	{
		name = "EMPLOYEE OF THE MONTH",
		id = "employee_month",
		desc = "Open 2,000 cans by hand.",
		check = function(arg_13_0)
			return arg_13_0.handOpened >= 2000
		end,
		progress = function(arg_14_0)
			return math.min(arg_14_0.handOpened, 2000), 2000
		end
	},
	var_0_8("earned_million", "SMALL FRY", 1000000, "Earn a million ¢ (1M) in total."),
	var_0_8("cannery_baron", "CANNERY BARON", 1000000000, "Earn a billion ¢ (1B) in total."),
	var_0_8("earned_trillion", "BIG FISH", 1000000000000, "Earn a trillion ¢ (1T) in total."),
	var_0_8("earned_quadrillion", "FOUR OF A KIND", 1e+15, "Earn a quadrillion ¢ (1Qa) in total."),
	var_0_8("earned_quintillion", "HIGH FIVE", 1e+18, "Earn a quintillion ¢ (1Qi) in total."),
	var_0_8("earned_sextillion", "SIXTH SENSE", 1e+21, "Earn a sextillion ¢ (1Sx) in total."),
	var_0_8("earned_septillion", "SEVEN SEAS", 1e+24, "Earn a septillion ¢ (1Sp) in total."),
	var_0_8("earned_octillion", "EIGHT ARMS", 1e+27, "Earn an octillion ¢ (1Oc) in total."),
	var_0_8("earned_nonillion", "CLOUD NINE", 1e+30, "Earn a nonillion ¢ (1No) in total."),
	{
		name = "MINT CONDITION",
		id = "mint_condition",
		desc = "Pull a PEARLESCENT SAND DOLLAR.",
		check = function(arg_15_0, arg_15_1)
			return arg_15_1 and arg_15_1.type == "fish_revealed" and arg_15_1.fish and arg_15_1.fish.type and arg_15_1.fish.type.id == "sand_dollar" and arg_15_1.fish.affixes and arg_15_1.fish.affixes.pearlescent ~= nil
		end
	},
	{
		name = "NICE PULL",
		id = "first_epic",
		desc = "Pull an EPIC fish.",
		check = function(arg_16_0, arg_16_1)
			return arg_16_1 and arg_16_1.type == "fish_revealed" and arg_16_1.fish and arg_16_1.fish.type and arg_16_1.fish.type.rarity == "epic"
		end
	},
	{
		name = "ONE FOR THE WALL",
		id = "first_legendary",
		desc = "Pull a LEGENDARY fish.",
		check = function(arg_17_0, arg_17_1)
			return arg_17_1 and arg_17_1.type == "fish_revealed" and arg_17_1.fish and arg_17_1.fish.type and arg_17_1.fish.type.rarity == "legendary"
		end
	},
	{
		name = "PERSONAL SPACE",
		id = "shrimp_annoyed",
		desc = "Annoy MR SHRIMP.",
		check = function(arg_18_0, arg_18_1)
			return arg_18_1 and arg_18_1.type == "shrimp_annoyed"
		end
	},
	{
		name = "OVERKILL",
		id = "overkill",
		desc = "Let the MEGALODON open a can with a FRY in it.",
		check = function(arg_19_0, arg_19_1)
			return arg_19_1 and arg_19_1.type == "shark_bite" and arg_19_1.species == "fry"
		end
	},
	{
		name = "GOLDEN VOUCHER",
		id = "golden_ticket",
		desc = "Buy something in THE BREAK ROOM.",
		check = function(arg_20_0, arg_20_1)
			if arg_20_1 and arg_20_1.type == "fair_bought" then
				return true
			end

			local var_20_0 = require("state")

			if require("coop").isGuest() then
				return false
			end

			return var_20_0.frameOwned == true or require("tierlist").owned() == true or var_20_0.musselOwned == true and not require("upgrades").legacyMussel
		end
	},
	{
		name = "FULL TIN",
		id = "full_tin",
		desc = "Log every fish in one can.",
		check = function(arg_21_0, arg_21_1)
			return arg_21_1 and arg_21_1.type == "set_complete" or var_0_5() >= 1
		end
	},
	{
		name = "CERTIFIED FISHMONGER",
		id = "logbook_all",
		desc = "Log every fish the cans can hold.",
		check = function()
			return (var_0_6(1))
		end,
		progress = function()
			return select(2, var_0_6(1))
		end
	},
	{
		name = "FULL ALBUM",
		id = "sticker_album",
		desc = "Collect every sticker.",
		check = function()
			local var_24_0, var_24_1 = require("stickerbook").found()

			return var_24_1 > 0 and var_24_1 <= var_24_0
		end,
		progress = function()
			local var_25_0, var_25_1 = require("stickerbook").found()

			return math.min(var_25_0, var_25_1), math.max(var_25_1, 1)
		end
	},
	{
		name = "DEEP CUT",
		id = "deep_cut",
		desc = "Land a GIANT SQUID, a COELACANTH or a COFFINFISH.",
		check = function(arg_26_0, arg_26_1)
			if not arg_26_1 then
				return false
			end

			if arg_26_1.type == "species_logged" then
				return var_0_7[arg_26_1.id] == true
			end

			return arg_26_1.type == "fish_revealed" and arg_26_1.fish and arg_26_1.fish.type and var_0_7[arg_26_1.fish.type.id] == true
		end
	},
	{
		secret = true,
		id = "over_the_rainbow",
		name = "OVER THE RAINBOW",
		desc = "Reveal a RAINBOW fish.",
		check = function(arg_27_0, arg_27_1)
			return arg_27_1 and arg_27_1.type == "fish_revealed" and arg_27_1.fish and arg_27_1.fish.affixes and arg_27_1.fish.affixes.rainbow ~= nil
		end
	},
	{
		secret = true,
		id = "gummy_worm",
		name = "GUMMY WORM",
		desc = "Pull a RAINBOW BLUE WORM.",
		check = function(arg_28_0, arg_28_1)
			return arg_28_1 and arg_28_1.type == "fish_revealed" and arg_28_1.fish and arg_28_1.fish.type and arg_28_1.fish.type.id == "blue_worm" and arg_28_1.fish.affixes and arg_28_1.fish.affixes.rainbow ~= nil
		end
	},
	{
		secret = true,
		id = "sarduun_whole",
		name = "HE WAKES",
		desc = "Break the pearl.",
		check = function(arg_29_0, arg_29_1)
			return arg_29_1 and arg_29_1.type == "sarduun_whole"
		end
	},
	{
		secret = true,
		id = "pearl_sold",
		name = "GOLDEN HANDSHAKE",
		desc = "Sell the pearl.",
		check = function(arg_30_0, arg_30_1)
			return arg_30_1 and arg_30_1.type == "pearl_sold"
		end
	}
}
var_0_1.held = {
	{
		name = "UNBOXED",
		id = "unboxed",
		desc = "Open THE LOCKER.",
		check = function(arg_31_0)
			return arg_31_0.lockerOpened >= 1
		end
	},
	{
		name = "OFF THE BOAT",
		id = "fresh_catch",
		desc = "Unbox a fish in FRESH CATCH condition.",
		check = function(arg_32_0, arg_32_1)
			return arg_32_1 and arg_32_1.type == "exclusive_unboxed" and arg_32_1.grade == "fresh"
		end
	},
	{
		name = "FULL SERIES",
		id = "full_series",
		desc = "Own every fish of SERIES 1.",
		check = function()
			local var_33_0 = require("locker")
			local var_33_1 = var_33_0.caseOf(var_33_0.DEFAULT_CAN).fishPool

			return var_33_0.ownedIn(var_33_1) >= #var_33_1
		end,
		progress = function()
			local var_34_0 = require("locker")
			local var_34_1 = var_34_0.caseOf(var_34_0.DEFAULT_CAN).fishPool

			return var_34_0.ownedIn(var_34_1), #var_34_1
		end
	},
	{
		secret = true,
		id = "prestige_hit",
		name = "PRESTIGE HIT",
		desc = "Unbox a LEGENDARY from THE LOCKER.",
		check = function(arg_35_0, arg_35_1)
			if not arg_35_1 then
				return false
			end

			if arg_35_1.type == "exclusive_unboxed" then
				return arg_35_1.tier == "legendary"
			end

			return arg_35_1.type == "ticket_used" and (arg_35_1.amount or 0) >= 500
		end
	}
}

for iter_0_0, iter_0_1 in ipairs(var_0_1.defs) do
	iter_0_1._declOrder = iter_0_0
end

table.sort(var_0_1.defs, function(arg_36_0, arg_36_1)
	local var_36_0 = arg_36_0.secret and 1 or 0
	local var_36_1 = arg_36_1.secret and 1 or 0

	if var_36_0 ~= var_36_1 then
		return var_36_0 < var_36_1
	end

	return arg_36_0._declOrder < arg_36_1._declOrder
end)
require("i18n").bindList(var_0_1.defs, "achievement", {
	"name",
	"desc"
})

function var_0_1.onUnlock(arg_37_0, arg_37_1)
	return
end

local var_0_9 = 1
local var_0_10 = false
local var_0_11 = -math.huge

local function var_0_12(arg_38_0)
	if not arg_38_0 then
		return
	end

	if arg_38_0.type == "tin_opened" then
		var_0_1.stats.tinsOpened = var_0_1.stats.tinsOpened + 1

		if arg_38_0.byHand then
			var_0_1.stats.handOpened = var_0_1.stats.handOpened + 1
		end
	elseif arg_38_0.type == "fish_revealed" then
		var_0_1.stats.fishRevealed = var_0_1.stats.fishRevealed + 1
	elseif arg_38_0.type == "cash_earned" then
		var_0_1.stats.totalEarned = var_0_1.stats.totalEarned + (arg_38_0.amount or 0)
	elseif arg_38_0.type == "ticket_pulled" then
		var_0_1.stats.ticketsPulled = var_0_1.stats.ticketsPulled + 1
	elseif arg_38_0.type == "ticket_used" then
		var_0_1.stats.ticketsUsed = var_0_1.stats.ticketsUsed + 1
	elseif arg_38_0.type == "exclusive_unboxed" then
		var_0_1.stats.lockerOpened = var_0_1.stats.lockerOpened + 1
	end
end

function var_0_1.emit(arg_39_0)
	var_0_12(arg_39_0)

	local var_39_0 = false

	for iter_39_0, iter_39_1 in ipairs(var_0_1.defs) do
		if not var_0_1.unlocked[iter_39_1.id] and iter_39_1.check(var_0_1.stats, arg_39_0) then
			var_0_1.unlocked[iter_39_1.id] = os.time()
			var_39_0 = true

			if var_0_1.onUnlock then
				var_0_1.onUnlock(iter_39_1.id, iter_39_1)
			end
		end
	end

	if var_39_0 then
		var_0_1.save()
	else
		var_0_10 = true
	end

	return var_39_0
end

function var_0_1.update()
	if var_0_10 and love.timer.getTime() - var_0_11 >= var_0_9 then
		var_0_1.save()
	end
end

function var_0_1.flush()
	if var_0_10 then
		var_0_1.save()
	end
end

function var_0_1.progressFor(arg_42_0)
	if not arg_42_0.progress then
		return nil, nil
	end

	return arg_42_0.progress(var_0_1.stats)
end

function var_0_1.totals()
	local var_43_0 = 0
	local var_43_1 = #var_0_1.defs

	for iter_43_0, iter_43_1 in ipairs(var_0_1.defs) do
		if var_0_1.unlocked[iter_43_1.id] then
			var_43_0 = var_43_0 + 1
		end
	end

	return var_43_0, var_43_1
end

var_0_1.RENAMED = {
	cannery_row = "making_bank",
	bigger_boat = "overkill",
	canned_heat = "workaholic"
}

function var_0_1.load()
	local var_44_0 = require("util").finite

	for iter_44_0, iter_44_1 in var_0_0.pairs(var_0_2) do
		local var_44_1 = iter_44_0:match("^stat%.(.+)$")
		local var_44_2 = iter_44_0:match("^unlocked%.(.+)$")

		if var_44_1 and var_0_1.stats[var_44_1] ~= nil then
			var_0_1.stats[var_44_1] = var_44_0(iter_44_1, var_0_1.stats[var_44_1])
		elseif var_44_2 then
			var_44_2 = var_0_1.RENAMED[var_44_2] or var_44_2
			var_0_1.unlocked[var_44_2] = var_44_0(iter_44_1, os.time())
		end
	end
end

function var_0_1.save()
	var_0_10, var_0_11 = false, love.timer.getTime()

	local var_45_0 = {}

	for iter_45_0, iter_45_1 in pairs(var_0_1.stats) do
		var_45_0["stat." .. iter_45_0] = iter_45_1
	end

	for iter_45_2, iter_45_3 in pairs(var_0_1.unlocked) do
		var_45_0["unlocked." .. iter_45_2] = iter_45_3
	end

	var_0_0.dump(var_0_2, var_45_0)
end

return var_0_1
