local var_0_0 = require("util")
local var_0_1 = require("state")
local var_0_2 = require("kvfile")
local var_0_3 = require("slots")
local var_0_4 = require("i18n")
local var_0_5 = var_0_4.t
local var_0_6 = {}

local function var_0_7()
	return var_0_3.path("upgrades.txt")
end

local var_0_8 = 90
local var_0_9 = 0.1
local var_0_10 = 0.4
local var_0_11 = 1.3
local var_0_12 = 0.01
local var_0_13 = 2
local var_0_14 = 0.5
local var_0_15 = {
	0.02,
	0.03,
	0.04,
	0.05,
	[0] = var_0_12
}
local var_0_16 = {
	tl = 12,
	br = 12
}
local var_0_17 = {
	[0] = 1,
	1.4,
	1.9,
	2.6
}
local var_0_18 = {
	[0] = 1,
	2,
	3,
	5,
	7,
	10
}
local var_0_19 = {
	[0] = 6,
	7,
	8,
	10,
	12
}
local var_0_20 = {
	[0] = 0.1,
	0.14,
	0.18,
	0.22,
	0.25
}
local var_0_21 = {
	[0] = 3,
	3.5,
	4,
	5,
	6
}
local var_0_22 = {
	[0] = 1,
	0.92,
	0.85,
	0.79,
	0.73,
	0.68,
	0.63,
	0.58,
	0.53,
	0.46,
	0.4
}
local var_0_23 = {
	[0] = 1,
	0.8695652173913044,
	0.7692307692307692,
	0.6666666666666666,
	0.5714285714285714,
	0.5,
	0.4,
	0.3333333333333333,
	0.25
}
local var_0_24 = {
	[0] = 1,
	4,
	7,
	10,
	13,
	16,
	20
}
local var_0_25 = {
	[0] = 1,
	2,
	4,
	6,
	8,
	10
}
local var_0_26 = {
	[0] = 0,
	0.05,
	0.1,
	0.15
}
local var_0_27 = {
	150,
	600,
	3000,
	75000,
	1000000,
	15000000,
	200000000,
	3000000000,
	50000000000,
	400000000000,
	10000000000000,
	750000000000000,
	3e+16,
	3e+17,
	4e+18,
	6e+19,
	1e+21,
	1e+22,
	5e+23,
	1.25e+25,
	1e+26,
	1.5e+27,
	2e+29
}
local var_0_28 = {
	[0] = 1,
	1.05,
	1.1,
	1.15,
	1.2,
	1.25,
	1.25,
	1.25,
	1.25,
	1.25,
	1.25,
	1.2813,
	1.3125,
	1.3438,
	1.375,
	1.4063,
	1.4375,
	1.4688,
	1.5,
	1.5313,
	1.5625,
	1.5625,
	1.5625,
	1.5625
}
local var_0_29 = {
	[0] = 1,
	1.04,
	1.08,
	1.12,
	1.16,
	1.2,
	1.22,
	1.24,
	1.26,
	1.28,
	1.31,
	1.42,
	1.53,
	1.69,
	2.02,
	2.38,
	2.86,
	3.45,
	3.87,
	4.89,
	5.79,
	7.2,
	8.61,
	10
}
local var_0_30 = 22
local var_0_31 = 4
local var_0_32 = #var_0_27
local var_0_33 = {
	[0] = 0,
	5,
	10,
	15,
	20,
	25,
	30,
	35,
	40,
	45,
	55,
	65,
	75,
	85,
	95,
	105,
	115,
	125,
	135,
	145,
	155,
	165,
	175,
	185
}
local var_0_34 = {}

for iter_0_0 = 0, var_0_32 do
	var_0_34[iter_0_0] = {
		show = var_0_33[iter_0_0],
		luck = var_0_28[iter_0_0],
		fill = var_0_29[iter_0_0],
		jack = var_0_30 <= iter_0_0
	}
end

local var_0_35 = 4
local var_0_36 = {
	2,
	3,
	5
}
local var_0_37 = {
	deep_lure = 10,
	deep_sonar = 10,
	inst_qc = 10,
	deep_abyss = 1
}
local var_0_38 = {
	1,
	3,
	5,
	7,
	10,
	13,
	16,
	19,
	21,
	24,
	26,
	28,
	30,
	31
}
local var_0_39 = {
	[0] = 1.5,
	2.5,
	3.5,
	5,
	7
}
local var_0_40 = {
	[0] = 180,
	160,
	140,
	120,
	105,
	90,
	75
}
local var_0_41 = {
	[0] = 1,
	1.2,
	1.4,
	1.6,
	1.8,
	2,
	2.3,
	2.6,
	2.9,
	3.2,
	3.6
}
local var_0_42 = {
	[0] = 1.35,
	1.45,
	1.55,
	1.65
}
local var_0_43 = {
	[0] = 1.3,
	1.38,
	1.46,
	1.54,
	1.62,
	1.7
}
local var_0_44 = {
	[0] = 1.75,
	1.8,
	1.85,
	1.95
}
local var_0_45 = {
	[0] = 0,
	0.05,
	0.1,
	0.15
}
local var_0_46 = 1.25
local var_0_47 = 0.03
local var_0_48 = {
	[0] = 1,
	2,
	3,
	4,
	5,
	6
}

local function var_0_49()
	return math.floor((1 - (1 - var_0_47)^var_0_48[0]) * 100 + 0.5)
end

local var_0_50 = {
	[0] = 1,
	1.2,
	1.4,
	1.6,
	1.8,
	2
}
local var_0_51 = 1.5

local function var_0_52()
	return var_0_6.isOwned("grip_loyalty")
end

local var_0_53 = {
	{
		name = "NAME TAG",
		id = "root",
		gy = 0,
		gx = 0,
		parent = "origin",
		arm = "root",
		icon = "nametag",
		short = "TAG",
		kind = "gate",
		desc = "Free. Welcome to the company. Unlocks the skill tree",
		costs = {
			0
		}
	},
	{
		rungs = 3,
		id = "grip_strain",
		gy = 1.35,
		name = "STRAIN",
		arm = "grip",
		icon = "strain",
		gx = 1.35,
		parent = "root",
		kind = "strain",
		lv = {
			2,
			9
		},
		effect = var_0_17,
		fmt = function(arg_4_0)
			return var_0_5("node.grip_strain.fmt", math.floor((arg_4_0 - 1) * 100 + 0.5))
		end
	},
	{
		name = "CAN OPENER",
		id = "grip_buyopener",
		gy = 0,
		gx = 1.5,
		parent = "root",
		arm = "grip",
		icon = "opener",
		short = "OPNR",
		kind = "buyopener",
		desc = "Drop a closed can in and it opens itself",
		lv = {
			5
		},
		costs = {
			2000
		}
	},
	{
		name = "CAN LEVELS",
		id = "grip_canlevels",
		gy = 0,
		gx = -1.5,
		parent = "root",
		arm = "grip",
		icon = "canlvl",
		short = "LVLS",
		kind = "canlevels",
		desc = "Cans level up as you open them. Each level makes its fish worth {+#1#%} more",
		descArgs = function()
			return math.floor(require("caselevels").VALUE_STEP * 100 + 0.5)
		end,
		lv = {
			2
		},
		costs = {
			75
		}
	},
	{
		name = "MUSCLE MEMORY",
		id = "grip_memory",
		gy = 0,
		gx = -2.85,
		parent = "grip_canlevels",
		arm = "grip",
		icon = "musclememory",
		short = "MMRY",
		kind = "memory",
		desc = "Every can level makes that can open with {#1#%} fewer clicks",
		descArgs = function()
			return math.floor(require("caselevels").CLICK_STEP * 100 + 0.5)
		end,
		lv = {
			3
		},
		costs = {
			2500
		}
	},
	{
		name = "BINGO!",
		id = "grip_connoisseur",
		gy = 0,
		gx = -4.2,
		parent = "grip_memory",
		arm = "grip",
		icon = "bingo",
		short = "BNGO",
		kind = "connoisseur",
		desc = "In a can with its SET complete you have {#1#%} more luck for every can level",
		descArgs = function()
			return math.floor(require("caselevels").SET_LUCK * 100 + 0.5)
		end,
		lv = {
			5
		},
		costs = {
			750
		}
	},
	{
		rungs = 3,
		id = "grip_setdiscount",
		gy = -1.35,
		name = "STAFF DISCOUNT",
		parent = "grip_memory",
		arm = "grip",
		icon = "discount",
		gx = -4.2,
		kind = "setdiscount",
		short = "DSCT",
		lv = {
			6,
			18
		},
		effect = var_0_26,
		fmt = function(arg_8_0)
			return var_0_5("node.grip_setdiscount.fmt", math.floor(arg_8_0 * 100 + 0.5))
		end
	},
	{
		name = "LOYALTY CARD",
		id = "grip_loyalty",
		gy = 0,
		gx = -5.55,
		parent = "grip_connoisseur",
		short = "LOYL",
		arm = "grip",
		icon = "loyaltycard",
		kind = "loyalty",
		desc = "Cans with their SET complete have a {#1#%} chance to hold a {voucher:VOUCHER}",
		descArgs = function()
			return math.floor(require("prestige").VOUCHER_CHANCE * 100 + 0.5)
		end,
		lv = {
			22
		}
	},
	{
		name = "THE MUSSEL",
		id = "vch_mussel",
		gy = -4.05,
		gx = -1.35,
		currency = "voucher",
		arm = "voucher",
		icon = "mussel",
		kind = "mussel",
		parent = "origin",
		short = "MUSL",
		desc = "Predicts your future",
		costs = {
			1
		},
		waitFor = var_0_52,
		owns = function()
			return var_0_6.hasMussel()
		end,
		grant = function()
			require("mussel").grant()
		end
	},
	{
		name = "PICTURE FRAME",
		id = "vch_frame",
		gy = -1.35,
		gx = 6.9,
		currency = "voucher",
		arm = "voucher",
		icon = "fishframe",
		kind = "fishframe",
		parent = "origin",
		short = "FRME",
		desc = "Drop a fish in to keep it instead of selling it",
		costs = {
			3
		},
		waitFor = var_0_52,
		owns = function()
			return require("fishframe").owned()
		end,
		grant = function()
			require("fishframe").grant()
		end
	},
	{
		name = "TIER LIST",
		id = "vch_tierlist",
		gy = -1.35,
		gx = -6.9,
		currency = "voucher",
		arm = "voucher",
		icon = "tierlist",
		kind = "tierlist",
		parent = "origin",
		short = "TIER",
		desc = "Rank every fish from S to F, vote, and see what everyone else thinks",
		costs = {
			5
		},
		waitFor = var_0_52,
		owns = function()
			return require("tierlist").owned()
		end,
		grant = function()
			require("tierlist").grant()
		end
	},
	{
		name = "LID PULLER",
		id = "grip_lidpuller",
		parent2 = "grip_strain",
		gx = 2.85,
		parent = "grip_buyopener",
		short = "LID",
		arm = "grip",
		icon = "lidpuller",
		gy = 1.35,
		kind = "lidpuller",
		desc = "Cans from the opener land with the lid already off",
		lv = {
			12
		}
	},
	{
		rungs = 6,
		id = "grip_hopper",
		gy = 0,
		name = "HOPPER",
		parent = "grip_buyopener",
		arm = "grip",
		icon = "hopper",
		gx = 2.85,
		kind = "hopper",
		short = "HPR",
		lv = {
			6,
			40
		},
		effect = var_0_24,
		fmt = function(arg_16_0)
			return var_0_5("node.grip_hopper.fmt", arg_16_0)
		end
	},
	{
		name = "GEORGE",
		id = "grip_tentacle",
		parent2 = "grip_hopper",
		gx = 4.2,
		parent = "grip_lidpuller",
		short = "GRGE",
		arm = "grip",
		icon = "george",
		gy = 1.35,
		kind = "tentacle",
		parent2Rung = 3,
		desc = "George sells the can opener's cans for you",
		lv = {
			16
		}
	},
	{
		rungs = 10,
		id = "grip_tentaclespeed",
		gy = 2.7,
		name = "SLICK",
		parent = "grip_tentacle",
		arm = "grip",
		icon = "slick",
		gx = 4.2,
		kind = "tentaclespeed",
		short = "SLCK",
		lv = {
			18,
			50
		},
		effect = var_0_41,
		fmt = function(arg_17_0)
			return var_0_5("node.grip_tentaclespeed.fmt", math.floor((arg_17_0 - 1) * 100 + 0.5))
		end
	},
	{
		rungs = 10,
		id = "grip_sharpener",
		gy = -1.35,
		name = "SHARPENER",
		parent = "grip_buyopener",
		arm = "grip",
		icon = "sharpener",
		gx = 2.85,
		kind = "sharpener",
		short = "SHRP",
		lv = {
			8,
			44
		},
		effect = var_0_22,
		fmt = function(arg_18_0)
			return var_0_5("node.grip_sharpener.fmt", math.floor((1 / arg_18_0 - 1) * 100 + 0.5))
		end
	},
	{
		name = "BARNACLE SCRAPER",
		id = "grip_scraper",
		gy = -1.35,
		gx = 4.2,
		arm = "grip",
		icon = "scraper",
		parent = "grip_sharpener",
		kind = "scraper",
		short = "SCRP",
		parentRung = 1,
		desc = "The can opener takes cans crusted with barnacles and knocks them off",
		lv = {
			18
		},
		costs = {
			2000000000
		},
		waitFor = function()
			local var_19_0 = require("state")

			return var_19_0.scraperShown or var_19_0.crustShown and require("mrshrimp").isGone()
		end
	},
	{
		name = "HAND MAGNET",
		id = "grip_magnet",
		gy = 0,
		parentRung = 2,
		rungs = 5,
		arm = "grip",
		icon = "magnet",
		parent = "grip_hopper",
		kind = "magnet",
		gx = 4.2,
		short = "MGNT",
		lv = {
			10,
			36
		},
		effect = var_0_25,
		fmt = function(arg_20_0)
			return var_0_5("node.grip_magnet.fmt", arg_20_0)
		end
	},
	{
		name = "CAN PRINTER",
		id = "grip_printer",
		gy = 0,
		gx = 5.55,
		parent = "grip_magnet",
		arm = "grip",
		icon = "printer",
		short = "PRNT",
		kind = "printer",
		parentRung = 1,
		desc = "Put a closed can in the can printer and it keeps printing copies of it",
		lv = {
			24
		}
	},
	{
		rungs = 8,
		id = "grip_printspeed",
		gy = 0,
		name = "REDLINE",
		parent = "grip_printer",
		arm = "grip",
		icon = "overclock",
		gx = 6.9,
		kind = "printspeed",
		short = "RDLN",
		lv = {
			26,
			55
		},
		effect = var_0_23,
		fmt = function(arg_21_0)
			return var_0_5("node.grip_printspeed.fmt", math.floor((1 / arg_21_0 - 1) * 100 + 0.5))
		end
	},
	{
		name = "OVERHEAT",
		id = "grip_printturbo",
		gy = 0,
		gx = 8.25,
		parent = "grip_printspeed",
		short = "OVHT",
		arm = "grip",
		icon = "overheat",
		kind = "printturbo",
		desc = "The can printer prints and cools down twice as fast",
		lv = {
			58
		}
	},
	{
		name = "PERFECT COPY",
		id = "grip_perfectcopy",
		gy = -1.35,
		gx = 5.55,
		parent = "grip_printer",
		short = "PRFC",
		arm = "grip",
		icon = "perfectcopy",
		kind = "perfectcopy",
		desc = "The can printer's copies come out just like the closed can you put in, gilding and all",
		lv = {
			32
		}
	},
	{
		rungs = 5,
		id = "inst_snap",
		gy = -1.35,
		name = "STRONG FINGERS",
		parent = "root",
		arm = "inst",
		icon = "powertap",
		gx = 0,
		kind = "snap",
		short = "FNGR",
		lv = {
			2,
			26
		},
		effect = var_0_18,
		fmt = function(arg_22_0)
			return var_0_5("node.inst_snap.fmt", arg_22_0)
		end
	},
	{
		name = "DEATH GRIP",
		id = "inst_hold",
		gy = -1.35,
		gx = 1.35,
		parent = "inst_snap",
		short = "HOLD",
		arm = "inst",
		icon = "deathgrip",
		kind = "holdtap",
		desc = "Hold the click on a can's seal and it keeps tapping",
		lv = {
			28
		}
	},
	{
		rungs = 4,
		id = "inst_holdspeed",
		gy = -2.7,
		name = "TWITCHY FINGERS",
		parent = "inst_hold",
		arm = "inst",
		icon = "fastfinger",
		gx = 1.35,
		kind = "holdspeed",
		short = "TWCH",
		lv = {
			31,
			50
		},
		effect = var_0_19,
		fmt = function(arg_23_0)
			return var_0_5("node.inst_holdspeed.fmt", ("%g"):format(arg_23_0))
		end
	},
	{
		name = "CRITICAL TAP",
		id = "inst_crit",
		gy = -2.7,
		gx = 2.7,
		parent = "inst_hold",
		short = "CRIT",
		arm = "inst",
		icon = "crit",
		kind = "crit",
		descArgs = function()
			return math.floor(var_0_20[0] * 100 + 0.5), ("%g"):format(var_0_21[0])
		end,
		lv = {
			30
		}
	},
	{
		rungs = 4,
		id = "inst_critchance",
		gy = -4.05,
		name = "SWEET SPOT",
		parent = "inst_crit",
		arm = "inst",
		icon = "sweetspot",
		gx = 2.7,
		kind = "critchance",
		short = "SWT",
		lv = {
			32,
			52
		},
		effect = var_0_20,
		fmt = function(arg_25_0)
			return var_0_5("node.inst_critchance.fmt", math.floor(arg_25_0 * 100 + 0.5))
		end
	},
	{
		rungs = 4,
		id = "inst_critmult",
		gy = -2.7,
		name = "HEAVY HANDS",
		parent = "inst_crit",
		arm = "inst",
		icon = "heavyhands",
		gx = 4.05,
		kind = "critmult",
		short = "HVY",
		lv = {
			34,
			55
		},
		effect = var_0_21,
		fmt = function(arg_26_0)
			return var_0_5("node.inst_critmult.fmt", ("%g"):format(arg_26_0))
		end
	},
	{
		id = "inst_luck",
		gy = -1.35,
		name = "LUCK",
		arm = "inst",
		icon = "luck",
		gx = -1.35,
		kind = "luck",
		parent = "root",
		costs = var_0_27,
		rungs = var_0_32,
		effect = var_0_34,
		fmt = function(arg_27_0)
			return var_0_5("node.inst_luck.fmt", arg_27_0.show)
		end
	},
	{
		name = "DOUBLE",
		id = "inst_jackpot",
		gy = -2.7,
		gx = 0,
		arm = "inst",
		icon = "jackpot",
		kind = "jackpot",
		parent = "inst_luck",
		short = "DBL",
		parentRung = 4,
		descArgs = function()
			return math.floor(var_0_12 * 100 + 0.5)
		end,
		lv = {
			33
		},
		costs = {
			250000000000000
		},
		chamfer = var_0_16
	},
	{
		rungs = 4,
		id = "inst_jackpotodds",
		gy = -4.05,
		name = "HORSESHOE",
		parent = "inst_jackpot",
		arm = "inst",
		icon = "horseshoe",
		kind = "jackpotodds",
		gx = 0,
		short = "SHOE",
		lv = {
			37,
			54
		},
		effect = var_0_15,
		fmt = function(arg_29_0)
			return var_0_5("node.inst_jackpotodds.fmt", math.floor(arg_29_0 * 100 + 0.5))
		end,
		chamfer = var_0_16
	},
	{
		name = "GOLDEN LUCK",
		id = "inst_pity",
		gy = -2.7,
		gx = -1.35,
		parent = "inst_luck",
		arm = "inst",
		icon = "goldenluck",
		short = "GOLD",
		kind = "pity",
		parentRung = 6,
		desc = "After an empty can, the next of its kind is {half as likely} to be empty",
		lv = {
			20
		}
	},
	{
		name = "GILDED SHELF",
		id = "inst_gild",
		gy = -1.35,
		gx = -2.7,
		arm = "inst",
		icon = "gildedshelf",
		parent = "inst_luck",
		short = "GILD",
		kind = "gild",
		parentRung = 1,
		desc = "{5%} of the cans you buy come {gilded:GILDED}",
		lv = {
			21
		},
		chamfer = var_0_16
	},
	{
		name = "STICKER BOOK",
		id = "stk_book",
		gy = -2.7,
		gx = -2.7,
		parent = "inst_luck",
		arm = "stick",
		icon = "stickerbook",
		short = "TAG",
		kind = "stickerbook",
		parentRung = 2,
		descArgs = var_0_49,
		lv = {
			9
		}
	},
	{
		name = "GLUE",
		id = "stk_glue",
		gy = -3.55,
		rungs = 5,
		parent = "stk_book",
		arm = "stick",
		icon = "glue",
		gx = -3.85,
		kind = "glue",
		short = "GLUE",
		lv = {
			12,
			34
		},
		effect = var_0_50,
		fmt = function(arg_30_0)
			return var_0_5("node.stk_glue.fmt", ("%g"):format(arg_30_0))
		end
	},
	{
		name = "STICKER PACK",
		id = "stk_pack",
		gy = -3.55,
		gx = -5.2,
		parent = "stk_glue",
		arm = "stick",
		icon = "stickerpack",
		short = "PACK",
		kind = "stickerpack",
		parentRung = 1,
		desc = "Five new stickers",
		lv = {
			24
		}
	},
	{
		rungs = 5,
		id = "stk_slots",
		gy = -4.05,
		name = "STICKY SCALES",
		parent = "stk_book",
		arm = "stick",
		icon = "scale",
		gx = -2.7,
		kind = "stickerslots",
		short = "STKY",
		lv = {
			12,
			40
		},
		effect = var_0_48,
		fmt = function(arg_31_0)
			return var_0_5("node.stk_slots.fmt", arg_31_0)
		end
	},
	{
		name = "COLLECTOR'S ALBUM",
		id = "stk_album",
		gy = -4.9,
		gx = -3.85,
		parent = "stk_glue",
		arm = "stick",
		icon = "album",
		short = "ALBM",
		kind = "album",
		descArgs = function()
			return ("%g"):format(var_0_51)
		end,
		lv = {
			36
		},
		chamfer = var_0_16
	},
	{
		name = "AUTO TAPPER",
		id = "auto_tapper",
		gy = 1.35,
		gx = 0,
		parent = "root",
		short = "AUTO",
		arm = "auto",
		icon = "autotapper",
		kind = "autotap",
		desc = "Taps unopened cans on its own",
		lv = {
			6
		}
	},
	{
		rungs = 4,
		id = "auto_speed",
		gy = 2.7,
		name = "OVERCLOCK",
		parent = "auto_tapper",
		arm = "auto",
		icon = "overclock",
		gx = 0,
		kind = "autospeed",
		short = "OVRC",
		lv = {
			11,
			38
		},
		effect = var_0_39,
		fmt = function(arg_33_0)
			return var_0_5("node.auto_speed.fmt", ("%g"):format(arg_33_0))
		end
	},
	{
		name = "MEGALODON",
		id = "auto_shark",
		gy = 2.7,
		gx = -1.35,
		parent = "auto_tapper",
		arm = "auto",
		icon = "shark",
		short = "MEGA",
		kind = "shark",
		desc = "A button that sends a megalodon to bite the open can wide open",
		lv = {
			20
		},
		costs = {
			1000000000
		}
	},
	{
		rungs = 6,
		id = "auto_sharkcd",
		gy = 4.05,
		name = "HUNGRY MEGALODON",
		parent = "auto_shark",
		arm = "auto",
		icon = "hungryshark",
		gx = -1.35,
		kind = "sharkcd",
		short = "HNGR",
		lv = {
			23,
			52
		},
		effect = var_0_40,
		fmt = function(arg_34_0)
			return var_0_5("node.auto_sharkcd.fmt", arg_34_0)
		end
	},
	{
		rungs = 3,
		id = "pan_salt",
		gy = 1.35,
		name = "SALT CELLAR",
		parent = "root",
		arm = "pantry",
		icon = "salt",
		gx = -2.7,
		kind = "affixboost",
		short = "SALT",
		lv = {
			15,
			36
		},
		effect = var_0_42,
		fmt = function(arg_35_0)
			return var_0_5("node.pan_salt.fmt", ("%.2f"):format(arg_35_0))
		end
	},
	{
		name = "SMOKEHOUSE",
		id = "pan_smoke",
		gy = 1.35,
		parentRung = 1,
		rungs = 5,
		arm = "pantry",
		icon = "smoke",
		parent = "pan_salt",
		kind = "affixboost",
		gx = -4.05,
		short = "SMKE",
		lv = {
			17,
			38
		},
		effect = var_0_43,
		fmt = function(arg_36_0)
			return var_0_5("node.pan_smoke.fmt", ("%.2f"):format(arg_36_0))
		end
	},
	{
		name = "OLIVE PRESS",
		id = "pan_olive",
		gy = 2.7,
		parentRung = 2,
		rungs = 3,
		arm = "pantry",
		icon = "olives",
		parent = "pan_salt",
		kind = "affixboost",
		gx = -4.05,
		short = "OLVE",
		lv = {
			25,
			52
		},
		effect = var_0_44,
		fmt = function(arg_37_0)
			return var_0_5("node.pan_olive.fmt", ("%.2f"):format(arg_37_0))
		end
	},
	{
		name = "POLISH",
		id = "pan_polish",
		gy = 1.35,
		parentRung = 2,
		rungs = 3,
		arm = "pantry",
		icon = "polish",
		parent = "pan_smoke",
		kind = "affixboost",
		gx = -5.4,
		short = "PLSH",
		lv = {
			27,
			55
		},
		effect = var_0_45,
		fmt = function(arg_38_0)
			return var_0_5("node.pan_polish.fmt", ("%.2f"):format(1.25 + arg_38_0), ("%.2f"):format(1.5 + arg_38_0))
		end
	},
	{
		name = "CHAR GRILL",
		id = "pan_char",
		gy = 2.7,
		gx = -5.4,
		parent = "pan_smoke",
		arm = "pantry",
		icon = "grill",
		short = "CHAR",
		kind = "affixboost",
		descArgs = function()
			return ("%.2f"):format(var_0_46)
		end,
		lv = {
			40
		},
		chamfer = var_0_16
	},
	{
		name = "NICE PICKLES",
		id = "pan_pickles",
		gy = 2.7,
		gx = -2.7,
		parent = "pan_salt",
		arm = "pantry",
		icon = "pickles",
		short = "PCKL",
		kind = "pickles",
		parentRung = 1,
		descArgs = function()
			local var_40_0 = require("pickles")

			return math.floor(var_40_0.CHANCE * 100 + 0.5), math.floor(var_40_0.LUCK * 100 + 0.5)
		end,
		lv = {
			16
		}
	}
}
local var_0_54 = {}

local function var_0_55(arg_41_0)
	if arg_41_0.parent == "origin" then
		return 0
	end

	return arg_41_0.parentRung or var_0_54[arg_41_0.parent] or 1
end

local var_0_56 = {}

local function var_0_57(arg_42_0)
	if arg_42_0 <= 0 then
		return 0
	end

	return var_0_1.levelCurve(arg_42_0)
end

local function var_0_58(arg_43_0)
	return (var_0_9 + var_0_10 * 0.7^math.max(0, arg_43_0 - 2)) * var_0_57(arg_43_0)
end

local var_0_59 = {
	1,
	1.25,
	1.5,
	2,
	2.5,
	3,
	4,
	5,
	6,
	7.5,
	10
}

local function var_0_60(arg_44_0)
	if arg_44_0 < 20 then
		return math.max(1, math.floor(arg_44_0 + 0.5))
	end

	if arg_44_0 < 100 then
		return math.floor(arg_44_0 / 5 + 0.5) * 5
	end

	local var_44_0 = 10^math.floor(math.log10(arg_44_0))
	local var_44_1 = arg_44_0
	local var_44_2 = math.huge

	for iter_44_0, iter_44_1 in ipairs(var_0_59) do
		local var_44_3 = math.abs(math.log(arg_44_0 / (iter_44_1 * var_44_0)))

		if var_44_3 < var_44_2 then
			var_44_1, var_44_2 = iter_44_1 * var_44_0, var_44_3
		end
	end

	return var_44_1
end

local function var_0_61(arg_45_0, arg_45_1)
	local var_45_0 = arg_45_0.lv[1]
	local var_45_1 = arg_45_0.lv[2] or arg_45_0.lv[1]
	local var_45_2 = {}

	for iter_45_0 = 1, arg_45_1 do
		local var_45_3 = arg_45_1 > 1 and ((iter_45_0 - 1) / (arg_45_1 - 1))^var_0_11 or 0

		var_45_2[iter_45_0] = math.floor(var_45_0 + (var_45_1 - var_45_0) * var_45_3 + 0.5)
	end

	return var_45_2
end

local function var_0_62(arg_46_0)
	if arg_46_0 <= 0 then
		return 0
	end

	local var_46_0 = 1

	while var_0_58(var_46_0) < arg_46_0 * 0.95 and var_46_0 < 200 do
		var_46_0 = var_46_0 + 1
	end

	return var_46_0
end

local function var_0_63(arg_47_0, arg_47_1)
	if arg_47_0.currency == "voucher" and not arg_47_0.lv then
		local var_47_0 = {}

		for iter_47_0 = 1, arg_47_1 do
			var_47_0[iter_47_0] = 0
		end

		return var_47_0, arg_47_0.costs
	end

	if arg_47_0.lv then
		local var_47_1 = var_0_61(arg_47_0, arg_47_1)
		local var_47_2 = {}

		for iter_47_1 = 1, arg_47_1 do
			var_47_2[iter_47_1] = arg_47_0.costs and arg_47_0.costs[iter_47_1] or var_0_60(var_0_58(var_47_1[iter_47_1]))
		end

		return var_47_1, var_47_2
	end

	local var_47_3 = {}

	for iter_47_2 = 1, arg_47_1 do
		var_47_3[iter_47_2] = var_0_62(arg_47_0.costs[iter_47_2] or 0)
	end

	return var_47_3, arg_47_0.costs
end

local function var_0_64(arg_48_0, arg_48_1)
	local function var_48_0(arg_49_0, ...)
		error(("upgrades spec %q: " .. arg_49_0):format(arg_48_0.id, ...), 0)
	end

	if arg_48_0.lv then
		if arg_48_0.lv[2] and arg_48_0.lv[2] < arg_48_0.lv[1] then
			var_48_0("lv runs backwards")
		end
	elseif not arg_48_0.costs then
		var_48_0("needs lv (or hand-set costs)")
	elseif arg_48_1 > #arg_48_0.costs then
		var_48_0("%d rungs but only %d costs", arg_48_1, #arg_48_0.costs)
	end

	if arg_48_0.effect and arg_48_0.effect[arg_48_1] == nil then
		var_48_0("%d rungs but its effect table stops short", arg_48_1)
	end

	if arg_48_0.parent ~= "origin" and not var_0_54[arg_48_0.parent] then
		var_48_0("parent %q is unknown — typo, or listed after this spec?", arg_48_0.parent)
	end

	if arg_48_0.parentRung and arg_48_0.parentRung > var_0_54[arg_48_0.parent] then
		var_48_0("opens at rung %d of %q, which has %d", arg_48_0.parentRung, arg_48_0.parent, var_0_54[arg_48_0.parent])
	end

	if arg_48_0.parent2 and not var_0_54[arg_48_0.parent2] then
		var_48_0("parent2 %q is unknown — typo, or listed after this spec?", arg_48_0.parent2)
	end

	if arg_48_0.parent2Rung and arg_48_0.parent2Rung > var_0_54[arg_48_0.parent2] then
		var_48_0("opens at rung %d of %q, which has %d", arg_48_0.parent2Rung, arg_48_0.parent2, var_0_54[arg_48_0.parent2])
	end

	if var_0_54[arg_48_0.id] then
		var_48_0("duplicate spec id")
	end
end

var_0_6.nodes = {}

for iter_0_1, iter_0_2 in ipairs(var_0_53) do
	local var_0_65 = iter_0_2.rungs or 1

	var_0_64(iter_0_2, var_0_65)

	local var_0_66 = var_0_55(iter_0_2)

	var_0_54[iter_0_2.id] = var_0_65

	local var_0_67, var_0_68 = var_0_63(iter_0_2, var_0_65)

	var_0_56[iter_0_2.id] = var_0_67

	if not iter_0_2.notInDemo then
		for iter_0_3, iter_0_4 in ipairs({
			{
				iter_0_2.parent,
				var_0_66
			},
			{
				iter_0_2.parent2,
				iter_0_2.parent2Rung or var_0_54[iter_0_2.parent2 or ""]
			}
		}) do
			local var_0_69 = iter_0_4[1] and var_0_56[iter_0_4[1]]

			if var_0_69 and iter_0_4[2] and iter_0_4[2] > 0 and var_0_67[1] < var_0_69[iter_0_4[2]] then
				error(("upgrades spec %q: opens at L%d, before %q's rung %d (L%d)"):format(iter_0_2.id, var_0_67[1], iter_0_4[1], iter_0_4[2], var_0_69[iter_0_4[2]]), 0)
			end
		end
	end

	table.insert(var_0_6.nodes, {
		id = iter_0_2.id,
		name = iter_0_2.name,
		short = iter_0_2.short,
		desc = iter_0_2.desc,
		arm = iter_0_2.arm,
		kind = iter_0_2.kind,
		icon = iter_0_2.icon,
		rungs = var_0_65,
		ladder = var_0_65 > 1 or nil,
		costs = var_0_68,
		levels = var_0_67,
		effect = iter_0_2.effect,
		fmt = iter_0_2.fmt,
		descArgs = iter_0_2.descArgs,
		parent = iter_0_2.parent,
		parentNeed = var_0_66,
		parent2 = iter_0_2.parent2,
		parent2Need = iter_0_2.parent2 and (iter_0_2.parent2Rung or var_0_54[iter_0_2.parent2]) or nil,
		waitFor = iter_0_2.waitFor,
		currency = iter_0_2.currency,
		owns = iter_0_2.owns,
		grant = iter_0_2.grant,
		chamfer = iter_0_2.chamfer,
		notInDemo = iter_0_2.notInDemo,
		gx = iter_0_2.gx,
		gy = iter_0_2.gy,
		wx = iter_0_2.gx * var_0_8,
		wy = iter_0_2.gy * var_0_8
	})
end

var_0_6.byId = {}

for iter_0_5, iter_0_6 in ipairs(var_0_6.nodes) do
	var_0_6.byId[iter_0_6.id] = iter_0_6
end

local var_0_70 = {}

for iter_0_7, iter_0_8 in ipairs(var_0_6.nodes) do
	if not iter_0_8.notInDemo then
		var_0_70[#var_0_70 + 1] = iter_0_8
	end
end

var_0_4.bindList(var_0_70, "node", {
	"name",
	"short",
	"desc"
})
var_0_4.onChange(function()
	for iter_50_0, iter_50_1 in ipairs(var_0_6.nodes) do
		if iter_50_1.notInDemo then
			iter_50_1.name = var_0_5("tree.not_in_demo")
		end
	end

	for iter_50_2, iter_50_3 in ipairs(var_0_70) do
		if iter_50_3.descArgs then
			iter_50_3.desc = var_0_5("node." .. iter_50_3.id .. ".desc", iter_50_3.descArgs())
		end
	end
end)

local var_0_71 = {
	minY = 0,
	maxX = 0,
	minX = 0,
	maxY = 0
}

for iter_0_9, iter_0_10 in ipairs(var_0_6.nodes) do
	if iter_0_9 == 1 then
		var_0_71.minX, var_0_71.maxX = iter_0_10.wx, iter_0_10.wx
		var_0_71.minY, var_0_71.maxY = iter_0_10.wy, iter_0_10.wy
	else
		var_0_71.minX = math.min(var_0_71.minX, iter_0_10.wx)
		var_0_71.maxX = math.max(var_0_71.maxX, iter_0_10.wx)
		var_0_71.minY = math.min(var_0_71.minY, iter_0_10.wy)
		var_0_71.maxY = math.max(var_0_71.maxY, iter_0_10.wy)
	end
end

var_0_6.WORLD = var_0_71
var_0_6.levels = {}

local var_0_72 = {}

for iter_0_11, iter_0_12 in ipairs(var_0_6.nodes) do
	var_0_72[iter_0_12.id] = iter_0_12.owns
end

local function var_0_73(arg_51_0)
	local var_51_0 = var_0_72[arg_51_0]

	if var_51_0 then
		return var_51_0() and 1 or 0
	end

	return var_0_6.levels[arg_51_0] or 0
end

var_0_6.rungs = var_0_73

function var_0_6.isOwned(arg_52_0)
	if arg_52_0 == "origin" then
		return true
	end

	return var_0_73(arg_52_0) >= 1
end

function var_0_6.isMaxed(arg_53_0)
	return arg_53_0 ~= nil and var_0_73(arg_53_0.id) >= arg_53_0.rungs
end

function var_0_6.nextCost(arg_54_0)
	if var_0_6.isMaxed(arg_54_0) then
		return nil
	end

	local var_54_0 = arg_54_0.costs[var_0_73(arg_54_0.id) + 1]

	if var_54_0 and var_54_0 > 0 and not arg_54_0.currency then
		var_54_0 = math.max(1, var_0_0.roundValue(var_54_0 * require("badgebuffs").less("upgrades")))
	end

	return var_54_0
end

function var_0_6.nextLevel(arg_55_0)
	if var_0_6.isMaxed(arg_55_0) then
		return nil
	end

	return arg_55_0.levels[var_0_73(arg_55_0.id) + 1]
end

function var_0_6.levelOk(arg_56_0)
	if var_0_73(arg_56_0.id) >= 1 then
		return true
	end

	local var_56_0 = var_0_6.nextLevel(arg_56_0)

	return var_56_0 == nil or var_56_0 <= var_0_1.level()
end

function var_0_6.effectPair(arg_57_0)
	if not arg_57_0 or not arg_57_0.effect then
		return nil
	end

	local var_57_0 = var_0_73(arg_57_0.id)

	return arg_57_0.effect[var_57_0], arg_57_0.effect[math.min(var_57_0 + 1, arg_57_0.rungs)]
end

local function var_0_74(arg_58_0)
	if arg_58_0.waitFor and not arg_58_0.waitFor() then
		return false
	end

	if arg_58_0.parent == "origin" then
		return true
	end

	if arg_58_0.parent2 and var_0_73(arg_58_0.parent2) < arg_58_0.parent2Need then
		return false
	end

	return var_0_73(arg_58_0.parent) >= arg_58_0.parentNeed
end

var_0_6.parentMet = var_0_74

function var_0_6.isPearlPriced(arg_59_0)
	return arg_59_0 ~= nil and arg_59_0.currency == "pearl"
end

function var_0_6.isVoucherPriced(arg_60_0)
	return arg_60_0 ~= nil and arg_60_0.currency == "voucher"
end

function var_0_6.affordable(arg_61_0, arg_61_1)
	arg_61_1 = arg_61_1 or var_0_6.nextCost(arg_61_0)

	if not arg_61_1 then
		return true
	end

	if var_0_6.isVoucherPriced(arg_61_0) then
		return arg_61_1 <= (var_0_1.tickets or 0)
	end

	if var_0_6.isPearlPriced(arg_61_0) then
		return var_0_1.canAffordPearls(arg_61_1)
	end

	return var_0_1.canAfford(arg_61_1)
end

function var_0_6.priceLabel(arg_62_0, arg_62_1)
	arg_62_1 = arg_62_1 or var_0_6.nextCost(arg_62_0)

	if not arg_62_1 then
		return ""
	end

	if var_0_6.isVoucherPriced(arg_62_0) then
		return var_0_5(arg_62_1 == 1 and "wheel.price_one" or "wheel.price", arg_62_1)
	end

	if var_0_6.isPearlPriced(arg_62_0) then
		return var_0_5(arg_62_1 == 1 and "tree.pearls_one" or "tree.pearls_other", arg_62_1)
	end

	return var_0_0.money(arg_62_1) .. "¢"
end

function var_0_6.canBuy(arg_63_0)
	local var_63_0 = var_0_6.byId[arg_63_0]

	if not var_63_0 or var_63_0.notInDemo then
		return false
	end

	if var_0_6.isMaxed(var_63_0) then
		return false
	end

	if not var_0_74(var_63_0) then
		return false
	end

	if not var_0_6.levelOk(var_63_0) then
		return false
	end

	if var_0_6.isVoucherPriced(var_63_0) and require("net").started then
		return false
	end

	return var_0_6.affordable(var_63_0)
end

local function var_0_75(arg_64_0)
	local var_64_0 = var_0_6.byId[arg_64_0]

	if not var_64_0 or var_64_0.notInDemo then
		return
	end

	if var_64_0.owns then
		return
	end

	if arg_64_0 == "grip_canlevels" and not var_0_6.isOwned(arg_64_0) then
		require("caselevels").startCounting()
	end

	var_0_6.levels[arg_64_0] = math.min((var_0_6.levels[arg_64_0] or 0) + 1, var_64_0.rungs)

	var_0_6.save()
end

function var_0_6.buy(arg_65_0)
	if not var_0_6.canBuy(arg_65_0) then
		return false
	end

	local var_65_0 = var_0_6.byId[arg_65_0]
	local var_65_1 = var_0_6.nextCost(var_65_0)

	if var_0_6.isVoucherPriced(var_65_0) then
		for iter_65_0 = 1, var_65_1 do
			var_0_1.spendTicket()
		end

		var_65_0.grant()
		require("achievements").emit({
			type = "fair_bought"
		})
		require("shrimpchat").onUpgrade(arg_65_0)

		return true
	end

	if var_0_6.isPearlPriced(var_65_0) then
		if not var_0_1.spendPearls(var_65_1) then
			return false
		end
	else
		var_0_1.spend(var_65_1)
	end

	var_0_75(arg_65_0)
	require("coop").onUpgrade(arg_65_0)
	require("shrimpchat").onUpgrade(arg_65_0)

	return true
end

function var_0_6.peelMult()
	return var_0_17[var_0_73("grip_strain")] * require("badgebuffs").more("peel")
end

function var_0_6.openerSpeedMult()
	return var_0_22[var_0_73("grip_sharpener")] * require("badgebuffs").less("opener")
end

function var_0_6.openerCapacity()
	return var_0_24[var_0_73("grip_hopper")]
end

function var_0_6.magnetTrainSize()
	return var_0_25[var_0_73("grip_magnet")]
end

function var_0_6.tapStrength()
	return var_0_18[var_0_73("inst_snap")] * require("badgebuffs").more("tap")
end

function var_0_6.hasHoldTap()
	return var_0_6.isOwned("inst_hold")
end

function var_0_6.holdRate()
	return var_0_19[var_0_73("inst_holdspeed")] * require("badgebuffs").more("hold")
end

function var_0_6.critChance()
	if not var_0_6.isOwned("inst_crit") then
		return 0
	end

	return var_0_20[var_0_73("inst_critchance")]
end

function var_0_6.critMult()
	return var_0_21[var_0_73("inst_critmult")]
end

function var_0_6.luckOddsMult()
	return var_0_28[var_0_73("inst_luck")] * require("badgebuffs").luckOdds() * require("pickles").luckOdds()
end

function var_0_6.fillMult()
	return var_0_29[var_0_73("inst_luck")] * require("badgebuffs").luckFill() * require("pickles").luckFill()
end

function var_0_6.deepJackpotMult()
	return var_0_73("inst_luck") >= var_0_30 and var_0_31 or 1
end

local var_0_76 = 0.05

function var_0_6.gildChance()
	return (var_0_6.isOwned("inst_gild") and var_0_76 or 0) + require("badgebuffs").points("gild")
end

function var_0_6.hasJackpot()
	return var_0_6.isOwned("inst_jackpot")
end

function var_0_6.jackpotChance()
	return var_0_15[var_0_73("inst_jackpotodds")] + require("badgebuffs").points("double")
end

var_0_6.JACKPOT_MULT = var_0_13
var_0_6.DOUBLE_FLIP_ODDS = var_0_14

function var_0_6.autoTapRate()
	if not var_0_6.isOwned("auto_tapper") then
		return 0
	end

	return var_0_39[var_0_73("auto_speed")] * require("badgebuffs").more("auto")
end

function var_0_6.hasShark()
	return var_0_6.isOwned("auto_shark")
end

function var_0_6.sharkCooldown()
	return var_0_40[var_0_73("auto_sharkcd")] * require("badgebuffs").less("shark")
end

function var_0_6.hasOpener()
	return var_0_6.isOwned("grip_buyopener")
end

function var_0_6.hasCanLevels()
	return var_0_6.isOwned("grip_canlevels")
end

function var_0_6.hasMuscleMemory()
	return var_0_6.isOwned("grip_memory")
end

function var_0_6.hasConnoisseur()
	return var_0_6.isOwned("grip_connoisseur")
end

function var_0_6.setDiscount()
	return var_0_26[var_0_73("grip_setdiscount")]
end

function var_0_6.hasLoyaltyCard()
	return var_0_6.isOwned("grip_loyalty")
end

local var_0_77 = 0.5

function var_0_6.pityDecay()
	return var_0_6.isOwned("inst_pity") and var_0_77 or 1
end

function var_0_6.hasMussel()
	return require("state").musselOwned == true
end

function var_0_6.hasScraper()
	return var_0_6.isOwned("grip_scraper")
end

function var_0_6.hasLidPuller()
	return var_0_6.isOwned("grip_lidpuller")
end

function var_0_6.hasPrinter()
	return var_0_6.isOwned("grip_printer") and not require("net").started
end

function var_0_6.printCooldownMult()
	return var_0_23[var_0_73("grip_printspeed")]
end

function var_0_6.printSpeedMult()
	return var_0_6.isOwned("grip_printturbo") and 2 or 1
end

function var_0_6.hasPerfectCopy()
	return var_0_6.isOwned("grip_perfectcopy")
end

function var_0_6.hasTentacle()
	return var_0_6.isOwned("grip_tentacle")
end

function var_0_6.tentacleSpeed()
	return var_0_41[var_0_73("grip_tentaclespeed")] * require("badgebuffs").more("george")
end

function var_0_6.affixMult(arg_100_0)
	local var_100_0 = arg_100_0.valueMult
	local var_100_1 = arg_100_0.id

	if var_100_1 == "salted" then
		return var_100_0 + (var_0_42[var_0_73("pan_salt")] - var_0_42[0])
	elseif var_100_1 == "smoked" then
		return var_100_0 + (var_0_43[var_0_73("pan_smoke")] - var_0_43[0])
	elseif var_100_1 == "in_olive_oil" then
		return var_100_0 + (var_0_44[var_0_73("pan_olive")] - var_0_44[0])
	elseif var_100_1 == "shiny" or var_100_1 == "golden" or var_100_1 == "pearlescent" then
		return var_100_0 + var_0_45[var_0_73("pan_polish")]
	elseif var_100_1 == "burned" and var_0_6.isOwned("pan_char") then
		return var_100_0 + (var_0_46 - 0.75)
	end

	return var_100_0
end

function var_0_6.stickerBaseChance()
	return var_0_6.isOwned("stk_book") and var_0_47 or 0
end

function var_0_6.stickerChanceMult()
	return var_0_50[var_0_73("stk_glue")] * require("badgebuffs").more("sticker_chance")
end

function var_0_6.hasStickerPack()
	return var_0_6.isOwned("stk_pack")
end

function var_0_6.stickerSlots()
	return var_0_48[var_0_73("stk_slots")]
end

function var_0_6.stickerPayMult()
	return (var_0_6.isOwned("stk_album") and var_0_51 or 1) * require("badgebuffs").more("sticker_pay")
end

function var_0_6.affixKey()
	return var_0_73("pan_salt") + 10 * var_0_73("pan_smoke") + 100 * var_0_73("pan_olive") + 1000 * var_0_73("pan_polish") + 10000 * var_0_73("pan_char") + 100000 * require("badgebuffs").pct("rainbow")
end

function var_0_6.load()
	local var_107_0 = {}

	var_0_6.legacyMussel = false

	local function var_107_1(arg_108_0, arg_108_1)
		local var_108_0 = var_0_6.byId[arg_108_0]

		if not var_108_0 or var_108_0.notInDemo or var_108_0.owns or arg_108_1 < 1 then
			return
		end

		var_107_0[arg_108_0] = math.min(math.max(var_107_0[arg_108_0] or 0, arg_108_1), var_108_0.rungs)
	end

	local var_107_2 = {}
	local var_107_3
	local var_107_4 = 0
	local var_107_5 = false
	local var_107_6 = false

	for iter_107_0, iter_107_1 in var_0_2.pairs(var_0_7()) do
		if iter_107_0 == "ladder.inst_luck" then
			var_107_3 = tonumber(iter_107_1)
		end

		if iter_107_0 == "migrated.canlevels" then
			var_107_5 = true
		end

		if iter_107_0 == "migrated.stickerslots" then
			var_107_6 = true
		end

		local var_107_7 = iter_107_0:match("^level%.(.+)$")

		if var_107_7 and var_0_37[var_107_7] and tonumber(iter_107_1) then
			var_107_4 = var_107_4 + math.max(0, math.min(math.floor(tonumber(iter_107_1)), var_0_37[var_107_7]))
		end

		local var_107_8 = iter_107_0:match("^seen%.(.+)$")

		if var_107_8 and var_0_6.byId[var_107_8] then
			local var_107_9 = math.floor(var_0_0.finite(iter_107_1, 0))

			if var_107_9 >= 1 then
				var_107_2[var_107_8] = var_107_9
			end
		end

		local var_107_10 = iter_107_0:match("^level%.(.+)$")
		local var_107_11 = tonumber(iter_107_1)

		if var_107_10 == "deco_mussel" and var_107_11 and var_107_11 >= 1 then
			var_0_6.legacyMussel = true
		end

		if var_107_10 and var_107_11 and var_107_11 >= 1 then
			if var_0_6.byId[var_107_10] then
				var_107_1(var_107_10, math.floor(var_107_11))
			else
				local var_107_12, var_107_13 = var_107_10:match("^(.+)_(%d+)$")

				if var_107_12 then
					var_107_1(var_107_12, tonumber(var_107_13))
				end
			end
		end
	end

	if var_107_3 ~= var_0_32 then
		if var_107_0.inst_luck and not var_107_3 then
			var_107_0.inst_luck = var_0_36[var_107_0.inst_luck] or var_107_0.inst_luck
		elseif var_107_0.inst_luck and var_107_3 == 19 and var_107_0.inst_luck > 5 then
			var_107_0.inst_luck = var_107_0.inst_luck + var_0_35
		end

		if var_107_4 > 0 then
			local var_107_14 = #var_0_38

			for iter_107_2, iter_107_3 in ipairs(var_0_38) do
				if var_107_4 <= iter_107_3 then
					var_107_14 = iter_107_2

					break
				end
			end

			var_107_0.inst_luck = math.max(var_107_0.inst_luck or 0, 5 + var_0_35 + var_107_14)
		end
	end

	if not var_107_0.grip_canlevels and not var_107_5 then
		for iter_107_4 in pairs(var_107_0) do
			if iter_107_4 ~= "root" then
				var_107_0.grip_canlevels = 1

				break
			end
		end
	end

	if var_107_0.stk_book and not var_107_6 then
		var_107_0.stk_slots = math.max(var_107_0.stk_slots or 0, var_107_0.stk_pack and 5 or 2)
	end

	var_0_6.levels = var_107_0
	var_0_6.seen, var_0_6.seenDirty = var_107_2, false
end

var_0_6.seen = {}
var_0_6.seenDirty = false

function var_0_6.isFresh(arg_109_0)
	if not arg_109_0 or arg_109_0.notInDemo or var_0_6.isMaxed(arg_109_0) then
		return false
	end

	if not var_0_74(arg_109_0) or not var_0_6.levelOk(arg_109_0) then
		return false
	end

	return (var_0_6.seen[arg_109_0.id] or 0) < var_0_73(arg_109_0.id) + 1
end

function var_0_6.anyFresh()
	for iter_110_0, iter_110_1 in ipairs(var_0_6.nodes) do
		if var_0_6.isFresh(iter_110_1) then
			return true
		end
	end

	return false
end

function var_0_6.markSeen(arg_111_0)
	if not var_0_6.isFresh(arg_111_0) then
		return
	end

	var_0_6.seen[arg_111_0.id] = var_0_73(arg_111_0.id) + 1
	var_0_6.seenDirty = true
end

function var_0_6.saveSeen()
	if var_0_6.seenDirty then
		var_0_6.save()
	end
end

function var_0_6.save()
	local var_113_0 = {}

	for iter_113_0, iter_113_1 in pairs(var_0_6.levels) do
		if iter_113_1 and iter_113_1 >= 1 then
			var_113_0["level." .. iter_113_0] = iter_113_1
		end
	end

	for iter_113_2, iter_113_3 in pairs(var_0_6.seen) do
		if var_0_6.byId[iter_113_2] and iter_113_3 >= 1 then
			var_113_0["seen." .. iter_113_2] = iter_113_3
		end
	end

	var_113_0["ladder.inst_luck"] = var_0_32
	var_113_0["migrated.canlevels"] = 1
	var_113_0["migrated.stickerslots"] = 1
	var_0_6.seenDirty = false

	var_0_2.dump(var_0_7(), var_113_0)
	require("save").flush()
end

function var_0_6.coopGrant(arg_114_0)
	var_0_75(arg_114_0)
end

function var_0_6.reset()
	var_0_6.levels = {}
	var_0_6.seen, var_0_6.seenDirty = {}, false

	love.filesystem.remove(var_0_7())
end

return var_0_6
