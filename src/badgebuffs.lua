local var_0_0 = {
	STATS = {
		luck = {},
		value = {},
		seal = {},
		peel = {},
		tap = {},
		hold = {
			node = "inst_hold"
		},
		auto = {
			node = "auto_tapper"
		},
		shark = {
			node = "auto_shark"
		},
		opener = {
			node = "grip_buyopener"
		},
		george = {
			node = "grip_tentacle"
		},
		double = {
			node = "inst_jackpot"
		},
		gild = {},
		barnacle = {},
		voucher = {
			node = "grip_loyalty"
		},
		sticker_chance = {
			node = "stk_book"
		},
		sticker_pay = {
			node = "stk_book"
		},
		rainbow = {
			affix = "rainbow"
		},
		upgrades = {}
	},
	BY_BADGE = {
		first_crack = {
			"seal",
			10
		},
		making_bank = {
			"peel",
			25
		},
		workaholic = {
			"tap",
			10
		},
		employee_month = {
			"hold",
			15
		},
		earned_million = {
			"value",
			4
		},
		cannery_baron = {
			"opener",
			15
		},
		earned_trillion = {
			"value",
			6
		},
		earned_quadrillion = {
			"double",
			1
		},
		earned_quintillion = {
			"auto",
			30
		},
		earned_sextillion = {
			"luck",
			5
		},
		earned_septillion = {
			"barnacle",
			40
		},
		earned_octillion = {
			"george",
			30
		},
		earned_nonillion = {
			"value",
			10
		},
		mint_condition = {
			"upgrades",
			5
		},
		first_epic = {
			"luck",
			2
		},
		first_legendary = {
			"luck",
			5
		},
		shrimp_annoyed = {
			"tap",
			15
		},
		overkill = {
			"shark",
			20
		},
		golden_ticket = {
			"voucher",
			40
		},
		full_tin = {
			"value",
			3
		},
		logbook_all = {
			"luck",
			5
		},
		sticker_album = {
			"sticker_pay",
			30
		},
		deep_cut = {
			"double",
			1
		},
		over_the_rainbow = {
			"rainbow",
			1
		},
		gummy_worm = {
			"sticker_chance",
			20
		},
		sarduun_whole = {
			"luck",
			5
		},
		pearl_sold = {
			"opener",
			30,
			look = "golden_opener"
		}
	}
}
local var_0_1 = 0.8

function var_0_0.pct(arg_1_0)
	local var_1_0 = require("deco")
	local var_1_1 = 0

	for iter_1_0 = 1, var_1_0.SLOTS do
		local var_1_2 = var_1_0.badges[iter_1_0]
		local var_1_3 = var_1_2 and var_0_0.BY_BADGE[var_1_2]

		if var_1_3 and var_1_3[1] == arg_1_0 then
			var_1_1 = var_1_1 + var_1_3[2]
		end
	end

	return var_1_1
end

function var_0_0.look(arg_2_0)
	local var_2_0 = require("deco")

	for iter_2_0 = 1, var_2_0.SLOTS do
		local var_2_1 = var_2_0.badges[iter_2_0]
		local var_2_2 = var_2_1 and var_0_0.BY_BADGE[var_2_1]

		if var_2_2 and var_2_2.look == arg_2_0 then
			return true
		end
	end

	return false
end

function var_0_0.more(arg_3_0)
	return 1 + var_0_0.pct(arg_3_0) / 100
end

function var_0_0.less(arg_4_0)
	return math.max(0.1, 1 - var_0_0.pct(arg_4_0) / 100)
end

function var_0_0.points(arg_5_0)
	return var_0_0.pct(arg_5_0) / 100
end

function var_0_0.luckOdds()
	return var_0_0.more("luck")
end

function var_0_0.luckFill()
	return 1 + var_0_0.pct("luck") / 100 * var_0_1
end

function var_0_0.describe(arg_8_0)
	local var_8_0 = var_0_0.BY_BADGE[arg_8_0]

	if not var_8_0 then
		return nil
	end

	local var_8_1 = var_0_0.STATS[var_8_0[1]] or {}
	local var_8_2 = var_8_1.node and require("upgrades").byId[var_8_1.node]
	local var_8_3 = var_8_1.affix and require("fish").affixById[var_8_1.affix]
	local var_8_4 = var_8_2 and var_8_2.name or var_8_3 and var_8_3.name or ""

	return require("i18n").t("achievements_ui.buff_" .. var_8_0[1], var_8_0[2], var_8_4)
end

return var_0_0
