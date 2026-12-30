local var_0_0 = require("resources")
local var_0_1 = {}

var_0_1.CLICK_SCALE = 2.5
var_0_1.LATE_SEAL = {
	TOP = 4,
	TO = 7.5e+29,
	FROM = 500000000
}

local function var_0_2(arg_1_0, arg_1_1)
	local var_1_0 = var_0_1.LATE_SEAL

	if not arg_1_0 or not arg_1_1 or arg_1_1 <= var_1_0.FROM then
		return arg_1_0
	end

	local var_1_1 = math.min(1, math.log(arg_1_1 / var_1_0.FROM) / math.log(var_1_0.TO / var_1_0.FROM))

	return math.floor(arg_1_0 * var_1_0.TOP^var_1_1 / 5 + 0.5) * 5
end

var_0_1.PEEL_SCALE = 1.75

function var_0_1.resistanceFor(arg_2_0)
	return (arg_2_0 and arg_2_0.dragResistance or 1) * var_0_1.PEEL_SCALE
end

function var_0_1.clicksFor(arg_3_0, arg_3_1)
	local var_3_0 = (arg_3_0 and arg_3_0.clicksToPrime or arg_3_1 or 10) * var_0_1.CLICK_SCALE

	if arg_3_0 and arg_3_0.id and not arg_3_0.upgradeScaled and require("upgrades").hasMuscleMemory() then
		var_3_0 = var_3_0 * require("caselevels").clickMult(arg_3_0.id)
	end

	local var_3_1 = var_3_0 * require("badgebuffs").less("seal")

	return math.max(1, math.floor(var_3_1 + 0.5))
end

function var_0_1.priceFor(arg_4_0)
	local var_4_0 = require("upgrades").setDiscount()

	if var_4_0 <= 0 or not arg_4_0.id or arg_4_0.noSet then
		return arg_4_0.cost
	end

	if not select(3, require("logbook").setProgress(arg_4_0)) then
		return arg_4_0.cost
	end

	return require("util").roundValue(arg_4_0.cost * (1 - var_4_0))
end

function var_0_1.canBuy(arg_5_0, arg_5_1)
	local var_5_0 = require("state")

	if arg_5_0.voucherCost then
		return (var_5_0.tickets or 0) >= arg_5_0.voucherCost * (arg_5_1 or 1)
	end

	return var_5_0.canAfford(var_0_1.priceFor(arg_5_0) * (arg_5_1 or 1))
end

function var_0_1.pay(arg_6_0)
	local var_6_0 = require("state")

	if arg_6_0.voucherCost then
		for iter_6_0 = 1, arg_6_0.voucherCost do
			var_6_0.spendTicket()
		end
	else
		var_6_0.spend(var_0_1.priceFor(arg_6_0))
	end
end

var_0_1.bycatch = {
	emptyChance = 0,
	id = "bycatch",
	dragResistance = 1,
	signatureChance = 0,
	clicksToPrime = 10,
	name = "BYCATCH",
	cost = 5,
	coverShape = "disc",
	lidInsetY = 0.009375,
	wellInsetY = 0.053125,
	wellInsetX = 0.3082191780821918,
	description = "Just normal cheap fish",
	unlockLevel = 0,
	coverImage = var_0_0.images.caseCovers.scraps,
	bodyImage = var_0_0.images.caseBodies.scraps,
	backImage = var_0_0.images.caseBacks.scraps,
	seamColor = {
		0.86,
		0.3,
		0.28
	},
	barColor = {
		0.51,
		0.6,
		0.72
	},
	affixPool = {},
	fishPool = {
		{
			species = "sardine",
			weight = 30
		},
		{
			species = "green_sardine",
			weight = 20
		},
		{
			species = "purple_sardine",
			weight = 20
		},
		{
			species = "capelin",
			weight = 30
		}
	}
}
var_0_1.debt = {
	emptyChance = 0,
	id = "debt",
	notForSale = true,
	collectibleHidden = true,
	dragResistance = 2.4,
	signatureChance = 0,
	upgradeScaled = true,
	clicksToPrime = 40,
	name = "ON THE HOUSE",
	cost = 5,
	coverShape = "disc",
	lidInsetY = 0.009375,
	wellInsetY = 0.053125,
	wellInsetX = 0.3082191780821918,
	description = "Free, but please stop losing money",
	unlockLevel = 0,
	coverImage = var_0_0.images.caseCovers.debt,
	bodyImage = var_0_0.images.caseBodies.scraps,
	backImage = var_0_0.images.caseBacks.scraps,
	seamColor = {
		0.86,
		0.3,
		0.28
	},
	barColor = {
		0.62,
		0.26,
		0.2
	},
	affixPool = {},
	fishPool = {
		{
			species = "sardine",
			weight = 70
		},
		{
			species = "capelin",
			weight = 30
		}
	}
}

function var_0_1.refreshDebtPool()
	local var_7_0 = require("caselevels")
	local var_7_1 = var_0_1.bycatch.cost

	for iter_7_0, iter_7_1 in ipairs(var_0_1.byMagazine) do
		for iter_7_2, iter_7_3 in ipairs(iter_7_1) do
			if var_7_1 < iter_7_3.cost and var_7_0.opened(iter_7_3.id) > 0 then
				var_7_1 = iter_7_3.cost
			end
		end
	end

	local var_7_2 = require("magazines")
	local var_7_3 = {}
	local var_7_4 = {}

	for iter_7_4, iter_7_5 in ipairs(var_0_1.byMagazine) do
		for iter_7_6, iter_7_7 in ipairs(iter_7_5) do
			for iter_7_8, iter_7_9 in ipairs(iter_7_7.fishPool or {}) do
				var_7_4[iter_7_9.species] = true

				if iter_7_4 == 1 or var_7_2.isOwned(iter_7_4) then
					var_7_3[iter_7_9.species] = true
				end
			end
		end
	end

	local var_7_5 = {}

	for iter_7_10, iter_7_11 in ipairs(require("fish").types) do
		if not iter_7_11.variantOf and not iter_7_11.secret and (var_7_3[iter_7_11.id] or not var_7_4[iter_7_11.id]) then
			var_7_5[#var_7_5 + 1] = iter_7_11
		end
	end

	table.sort(var_7_5, function(arg_8_0, arg_8_1)
		return arg_8_0.value < arg_8_1.value
	end)

	local var_7_6 = #var_7_5

	for iter_7_12, iter_7_13 in ipairs(var_7_5) do
		if var_7_1 <= iter_7_13.value then
			var_7_6 = iter_7_12

			break
		end
	end

	local var_7_7 = {
		{
			weight = 70,
			species = var_7_5[var_7_6].id
		}
	}
	local var_7_8 = {
		20,
		10
	}

	for iter_7_14 = 1, #var_7_8 do
		local var_7_9 = var_7_5[var_7_6 + iter_7_14]

		if var_7_9 then
			var_7_7[#var_7_7 + 1] = {
				species = var_7_9.id,
				weight = var_7_8[iter_7_14]
			}
		end
	end

	var_0_1.debt.fishPool = var_7_7

	var_0_1.invalidateDerived(var_0_1.debt)

	var_0_1.debt._dropRarity = nil
end

var_0_1.originals = {
	name = "ORIGINALS",
	id = "originals",
	dragResistance = 1.6,
	emptyChance = 0,
	signatureChance = 0,
	cost = 20,
	description = "The classic. Your grandpa opened these",
	clicksToPrime = 14,
	unlockLevel = 0,
	affixPool = {},
	coverImage = var_0_0.images.caseCovers.originals,
	seamColor = {
		0.36,
		0.53,
		0.69
	},
	barColor = {
		0.38,
		0.56,
		0.7
	},
	fishPool = {
		{
			species = "red_sardine",
			weight = 16
		},
		{
			species = "anchovy",
			weight = 63
		},
		{
			species = "trout",
			weight = 19
		},
		{
			species = "fish_lord",
			weight = 2
		}
	}
}
var_0_1.verygoodfish = {
	emptyChance = 0,
	id = "verygoodfish",
	dragResistance = 2.4,
	signatureChance = 0,
	clicksToPrime = 20,
	name = "VERY GOOD FISH",
	cost = 100,
	coverShape = "disc",
	lidInsetY = 0.009375,
	wellInsetY = 0.053125,
	wellInsetX = 0.3082191780821918,
	description = "It says VERY GOOD... must be true",
	unlockLevel = 0,
	coverImage = var_0_0.images.caseCovers.verygoodfish,
	bodyImage = var_0_0.images.caseBodies.scraps,
	backImage = var_0_0.images.caseBacks.scraps,
	seamColor = {
		0.3,
		0.36,
		0.52
	},
	barColor = {
		0.39,
		0.53,
		0.8
	},
	affixPool = {
		{
			id = "shiny"
		}
	},
	fishPool = {
		{
			species = "white_anchovy",
			weight = 44
		},
		{
			species = "brisling",
			weight = 26
		},
		{
			species = "garfish",
			weight = 22
		},
		{
			species = "cod",
			weight = 8
		}
	}
}
var_0_1.goldies = {
	emptyChance = 0.15,
	cost = 1000,
	id = "goldies",
	dragResistance = 2.4,
	signatureChance = 0,
	clicksToPrime = 30,
	name = "GOLDIES",
	clickSound = "stirClick",
	stickerChance = 0.0675,
	description = "Everything in here is gold. Including the price",
	unlockLevel = 0,
	coverImage = var_0_0.images.caseCovers.goldies,
	bodyImage = var_0_0.images.caseBodies.goldies,
	tabImage = var_0_0.images.caseTabs.goldies,
	seamColor = {
		0.98,
		0.8,
		0.2
	},
	barColor = {
		1,
		0.84,
		0.3
	},
	affixPool = {
		{
			chance = 0.5,
			id = "golden"
		}
	},
	signaturePool = {
		{
			weight = 4,
			id = "capt_ahab"
		},
		{
			weight = 4,
			id = "nessie"
		},
		{
			weight = 4,
			id = "moby_dick"
		},
		{
			weight = 3,
			id = "triton"
		},
		{
			weight = 3,
			id = "sarduun"
		},
		{
			weight = 3,
			id = "leviathan"
		}
	},
	stickerPool = {
		{
			weight = 1,
			id = "star"
		}
	},
	fishPool = {
		{
			species = "goldfish",
			weight = 71
		},
		{
			species = "salmon",
			weight = 20
		},
		{
			species = "angelfish",
			weight = 9
		}
	}
}
var_0_1.smugglers = {
	emptyChance = 0.3,
	cost = 10000,
	dragResistance = 2.4,
	signatureChance = 0,
	clicksToPrime = 46,
	name = "FRESH TENTACLES",
	id = "smugglers",
	clickSound = "suckClick",
	openType = "rollkey",
	lidInsetY = 0.071875,
	wellInsetY = 0.071875,
	wellInsetX = 0.19863013698630136,
	description = "It's just tentacles. It's always just tentacles",
	unlockLevel = 0,
	coverImage = var_0_0.images.caseCovers.freshtentacles,
	bodyImage = var_0_0.images.caseBodies.smugglers,
	backImage = var_0_0.images.caseBacks.smugglers,
	seamColor = {
		0.72,
		0.2,
		0.18
	},
	barColor = {
		0.72,
		0.2,
		0.19
	},
	affixPool = {
		{
			chance = 0.3,
			id = "salted"
		},
		{
			chance = 0.3,
			id = "smoked"
		},
		{
			chance = 0.4,
			id = "in_olive_oil"
		},
		{
			chance = 0.2,
			id = "foiled"
		},
		{
			chance = 0.15,
			id = "polychrome"
		}
	},
	signaturePool = {
		{
			weight = 2,
			id = "davy_jones"
		},
		{
			weight = 2,
			id = "the_kraken"
		},
		{
			weight = 1,
			id = "neptune"
		},
		{
			weight = 0.5,
			id = "poseidon"
		}
	},
	fishPool = {
		{
			species = "tentacle",
			weight = 1
		}
	}
}
var_0_1.list = {
	var_0_1.bycatch
}
var_0_1.bosun = {
	var_0_1.originals,
	var_0_1.verygoodfish
}
var_0_1.collectible = {
	var_0_1.debt
}
var_0_1.ad_bucket = {
	emptyChance = 0.1,
	id = "ad_bucket",
	dragResistance = 1.2,
	clicksToPrime = 36,
	name = "BAIT BUCKET",
	cost = 30000,
	clickSound = "bucketClick",
	coverShape = "disc",
	lidInsetY = 0.009375,
	wellInsetY = 0.053125,
	wellInsetX = 0.3082191780821918,
	description = "Worms. Just worms. We checked twice",
	unlockLevel = 0,
	coverImage = var_0_0.images.caseCovers.baitbucket,
	bodyImage = var_0_0.images.caseBodies.scraps,
	backImage = var_0_0.images.caseBacks.scraps,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.51,
		0.47,
		0.45
	},
	barColor = {
		0.53,
		0.49,
		0.46
	},
	affixPool = {
		{
			chance = 0.025,
			id = "rainbow"
		},
		{
			chance = 0.05,
			id = "foiled"
		},
		{
			chance = 0.1,
			id = "golden"
		}
	},
	fishPool = {
		{
			tier = "rare",
			species = "wom",
			weight = 14
		},
		{
			species = "worm",
			weight = 50
		},
		{
			species = "curly_worm",
			weight = 30
		},
		{
			species = "squary_worm",
			weight = 4
		},
		{
			species = "blue_worm",
			weight = 2
		}
	}
}
var_0_1.saltycatch = {
	emptyChance = 0.25,
	cost = 100000,
	id = "saltycatch",
	dragResistance = 2.2,
	signatureChance = 0,
	clicksToPrime = 28,
	name = "WILD CATCH",
	clickSound = "twigClick",
	rarityCap = "legendary",
	description = "Whatever the net brought up",
	unlockLevel = 0,
	coverImage = var_0_0.images.caseCovers.wildcatch,
	bodyImage = var_0_0.images.caseBodies.saltycatch,
	backImage = var_0_0.images.caseBacks.saltycatch,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.66,
		0.24,
		0.24
	},
	barColor = {
		1,
		0.62,
		0.55
	},
	affixPool = {
		{
			chance = 0.3,
			id = "salted"
		},
		{
			id = "shiny"
		}
	},
	fishPool = {
		{
			species = "eel",
			weight = 65
		},
		{
			tier = "common",
			species = "stick",
			weight = 4
		},
		{
			species = "shark_tooth",
			weight = 12
		},
		{
			species = "piranha",
			weight = 12
		},
		{
			species = "shark_fin",
			weight = 3
		}
	}
}
var_0_1.mystery = {
	emptyChance = 0.15,
	id = "mystery",
	dragResistance = 2.4,
	description = "Gambling without knowing the odds is the best",
	stickerChance = 0.04,
	signatureChance = 0,
	clicksToPrime = 30,
	name = "MYSTERY BOX",
	cost = 500000,
	clickSound = "mysteryClick",
	mystery = true,
	lidInsetY = 0.071875,
	wellInsetY = 0.071875,
	wellInsetX = 0.19863013698630136,
	unlockLevel = 0,
	coverImage = var_0_0.images.caseCovers.mystery,
	bodyImage = var_0_0.images.caseBodies.mystery,
	backImage = var_0_0.images.caseBacks.mystery,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.52,
		0.36,
		0.66
	},
	barColor = {
		0.68,
		0.32,
		0.81
	},
	affixPool = {
		{
			chance = 0.0683,
			id = "salted"
		},
		{
			chance = 0.0683,
			id = "in_olive_oil"
		},
		{
			id = "foiled"
		}
	},
	stickerPool = {
		{
			weight = 1,
			id = "a_plus"
		}
	},
	fishPool = {
		{
			species = "anchovy",
			weight = 26
		},
		{
			species = "carp",
			weight = 26
		},
		{
			species = "invisible_sardine",
			weight = 16
		},
		{
			species = "sturgeon",
			weight = 13
		},
		{
			species = "censored_sardine",
			weight = 1
		}
	}
}
var_0_1.bitfish = {
	emptyChance = 0.1,
	id = "bitfish",
	dragResistance = 1.6,
	clicksToPrime = 60,
	name = "A BIT FISH",
	cost = 12500000,
	clickSound = "pixelClick",
	lidInsetY = 0.075,
	wellInsetY = 0.075,
	wellInsetX = 0.2,
	description = "Retro fish",
	unlockLevel = 0,
	coverImage = var_0_0.images.caseCovers.bitfish,
	bodyImage = var_0_0.images.caseBodies.bitfish,
	backImage = var_0_0.images.caseBacks.bitfish,
	tabImage = var_0_0.images.caseTabs.bitfish,
	seamColor = {
		0.86,
		0.32,
		0.32
	},
	barColor = {
		0.92,
		0.32,
		0.32
	},
	affixPool = {
		{
			chance = 0.05,
			id = "polychrome"
		}
	},
	fishPool = {
		{
			species = "tilapia",
			weight = 40
		},
		{
			species = "perch",
			weight = 28
		},
		{
			species = "brook_trout",
			weight = 26
		},
		{
			species = "tripletail",
			weight = 6
		}
	}
}
var_0_1.tt_reserve = {
	emptyChance = 0.1467,
	cost = 500000000,
	dragResistance = 2.4,
	clicksToPrime = 100,
	name = "RESERVE STOCK",
	id = "tt_reserve",
	clickSound = "boxClick",
	lidShape = "reserve",
	lidInsetY = 0.19375,
	wellInsetY = 0.19375,
	wellInsetX = 0.045205479452054796,
	description = "The good stuff from the back",
	unlockLevel = 0,
	coverImage = var_0_0.images.caseCovers.reservestock,
	bodyImage = var_0_0.images.caseBodies.reservestock,
	backImage = var_0_0.images.caseBacks.reservestock,
	seamColor = {
		0.89,
		0.33,
		0.28
	},
	barColor = {
		0.87,
		0.3,
		0.3
	},
	affixPool = {
		{
			chance = 0.04,
			id = "burned"
		},
		{
			chance = 0.1,
			id = "smoked"
		}
	},
	fishPool = {
		{
			species = "herring",
			weight = 60
		},
		{
			species = "arowana",
			weight = 25
		},
		{
			species = "no_texture",
			weight = 5
		},
		{
			species = "king_mackerel",
			weight = 11
		}
	}
}
var_0_1.tunalocker = {
	emptyChance = 0.12,
	id = "tunalocker",
	dragResistance = 1.8,
	burst = "bubbles",
	clicksToPrime = 40,
	name = "JELLYS",
	cost = 2500000,
	clickSound = "bloopClick",
	coverShape = "disc",
	lidInsetY = 0.009375,
	wellInsetY = 0.053125,
	wellInsetX = 0.3082191780821918,
	description = "Just squishy jelly. Probably",
	unlockLevel = 0,
	coverImage = var_0_0.images.caseCovers.jellys,
	bodyImage = var_0_0.images.caseBodies.scraps,
	backImage = var_0_0.images.caseBacks.scraps,
	seamColor = {
		0.66,
		0.56,
		0.88
	},
	barColor = {
		0.49,
		0.77,
		0.95
	},
	affixPool = {
		{
			chance = 0.06,
			id = "in_olive_oil"
		}
	},
	fishPool = {
		{
			species = "moon_jelly",
			weight = 58
		},
		{
			species = "sea_nettle",
			weight = 34
		},
		{
			species = "box_jelly",
			weight = 8
		}
	}
}
var_0_1.ds_twilight = {
	emptyChance = 0.2,
	id = "ds_twilight",
	dragResistance = 2.4,
	clicksToPrime = 100,
	name = "CRAB POT",
	cost = 60000000,
	clickSound = "clackClick",
	coverShape = "square",
	lidInsetY = 0.015625,
	wellInsetY = 0.015625,
	wellInsetX = 0.2876712328767123,
	description = "Crabs, straight from the pot",
	unlockLevel = 0,
	coverImage = var_0_0.images.caseCovers.crab,
	bodyImage = var_0_0.images.caseBodies.crab,
	backImage = var_0_0.images.caseBacks.square,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.82,
		0.29,
		0.29
	},
	barColor = {
		0.93,
		0.4,
		0.18
	},
	affixPool = {
		{
			chance = 0.05,
			id = "foiled"
		}
	},
	fishPool = {
		{
			species = "crab_leg",
			weight = 90
		},
		{
			species = "crab_shell",
			weight = 7
		},
		{
			species = "crab_claw",
			weight = 3
		}
	}
}

local function var_0_3(arg_9_0)
	arg_9_0.unlockLevel = arg_9_0.unlockLevel or 0
	arg_9_0.placeholderArt = not arg_9_0.coverImage
	arg_9_0.coverImage = arg_9_0.coverImage or var_0_0.images.caseCovers.scraps

	if not arg_9_0.bodyImage then
		arg_9_0.bodyImage = var_0_0.images.caseBodies.scraps
		arg_9_0.backImage = var_0_0.images.caseBacks.scraps
		arg_9_0.wellInsetX, arg_9_0.wellInsetY, arg_9_0.lidInsetY = 0.3082191780821918, 0.053125, 0.009375
		arg_9_0.coverShape = "disc"
		arg_9_0.lidShape = "disc"
	end

	arg_9_0.emptySoft = arg_9_0.emptySoft or 0.97

	if not arg_9_0.sarduun then
		arg_9_0.clicksToPrime = var_0_2(arg_9_0.clicksToPrime, arg_9_0.cost)
	end

	arg_9_0.tierByFish = true

	return arg_9_0
end

var_0_1.starboard = var_0_3({
	name = "STARBOARD",
	clickSound = "twinkleClick",
	dragResistance = 2.4,
	cost = 10000000000,
	id = "starboard",
	emptyChance = 0.3,
	description = "Starfish. Lots of starfish",
	clicksToPrime = 100,
	coverImage = var_0_0.images.caseCovers.starboard,
	seamColor = {
		0.95,
		0.55,
		0.35
	},
	barColor = {
		0.98,
		0.62,
		0.36
	},
	affixPool = {
		{
			chance = 0.06,
			id = "golden"
		}
	},
	fishPool = {
		{
			species = "biscuit_star",
			weight = 4000
		},
		{
			species = "bat_star",
			weight = 3000
		},
		{
			species = "cushion_star",
			weight = 1700
		},
		{
			species = "blood_star",
			weight = 1100
		},
		{
			species = "sunflower_star",
			weight = 30
		}
	}
})
var_0_1.shellgame = var_0_3({
	emptyChance = 0.3,
	id = "shellgame",
	dragResistance = 2.4,
	clicksToPrime = 100,
	name = "SHELL OUT",
	cost = 75000000000,
	clickSound = "shellClick",
	lidShape = "panel",
	lidInsetY = 0.046875,
	wellInsetY = 0.046875,
	wellInsetX = 0.18356164383561643,
	description = "Worth every penny you shell out",
	coverImage = var_0_0.images.caseCovers.shellout,
	bodyImage = var_0_0.images.caseBodies.uglysardines,
	backImage = var_0_0.images.caseBacks.primepulls,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.62,
		0.14,
		0.24
	},
	barColor = {
		0.97,
		0.72,
		0.8
	},
	affixPool = {
		{
			chance = 0.08,
			id = "pearlescent"
		}
	},
	fishPool = {
		{
			species = "cockle",
			weight = 330
		},
		{
			species = "scallop",
			weight = 330
		},
		{
			species = "sand_dollar",
			weight = 330
		},
		{
			species = "nautilus",
			weight = 10
		}
	}
})
var_0_1.prawnshop = var_0_3({
	emptyChance = 0.4,
	id = "prawnshop",
	dragResistance = 2.4,
	clicksToPrime = 100,
	name = "SHRIIIMPS",
	cost = 750000000000,
	coverShape = "square",
	lidShape = "square",
	lidInsetY = 0.015625,
	wellInsetY = 0.015625,
	wellInsetX = 0.2876712328767123,
	description = "So many shrimp",
	coverImage = var_0_0.images.caseCovers.shriiimps,
	bodyImage = var_0_0.images.caseBodies.crab,
	backImage = var_0_0.images.caseBacks.square,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.78,
		0.3,
		0.18
	},
	barColor = {
		0.99,
		0.8,
		0.55
	},
	affixPool = {
		{
			chance = 0.04,
			id = "salted"
		},
		{
			chance = 0.021,
			id = "cocktail"
		}
	},
	fishPool = {
		{
			species = "jumbo_shrimp",
			weight = 750
		},
		{
			species = "pistol_shrimp",
			weight = 200
		},
		{
			species = "sea_urchin",
			weight = 150
		},
		{
			species = "car_shrimp",
			weight = 50
		}
	}
})
var_0_1.midnight = var_0_3({
	emptyChance = 0.4,
	id = "midnight",
	dragResistance = 2.4,
	clicksToPrime = 100,
	name = "GLOOMY SARDINES",
	cost = 10000000000000,
	clickSound = "murkClick",
	lidShape = "panel",
	lidInsetY = 0.046875,
	wellInsetY = 0.046875,
	wellInsetX = 0.18356164383561643,
	description = "Sad little sardines",
	coverImage = var_0_0.images.caseCovers.gloomysardines,
	bodyImage = var_0_0.images.caseBodies.uglysardines,
	backImage = var_0_0.images.caseBacks.primepulls,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.08,
		0.13,
		0.3
	},
	barColor = {
		0.5,
		0.85,
		0.88
	},
	affixPool = {
		{
			chance = 0.06,
			id = "foiled"
		}
	},
	fishPool = {
		{
			species = "hatchetfish",
			weight = 500
		},
		{
			species = "viperfish",
			weight = 300
		},
		{
			species = "lanternfish",
			weight = 150
		},
		{
			species = "anglerfish",
			weight = 50
		}
	}
})
var_0_1.flatout = var_0_3({
	emptyChance = 0.5,
	id = "flatout",
	dragResistance = 2.4,
	clicksToPrime = 100,
	name = "FLAT PACK",
	cost = 250000000000000,
	clickSound = "ratchetClick",
	lidShape = "panel",
	openType = "rollkey",
	lidInsetY = 0.071875,
	wellInsetY = 0.071875,
	wellInsetX = 0.19863013698630136,
	description = "Flat fish, pressed flatter for your convenience",
	coverImage = var_0_0.images.caseCovers.flatpack,
	bodyImage = var_0_0.images.caseBodies.smugglers,
	backImage = var_0_0.images.caseBacks.smugglers,
	seamColor = {
		0.12,
		0.22,
		0.36
	},
	barColor = {
		0.95,
		0.3,
		0.28
	},
	affixPool = {
		{
			chance = 0.07,
			id = "pickled"
		},
		{
			chance = 0.005,
			id = "rainbow"
		}
	},
	fishPool = {
		{
			species = "flounder",
			weight = 520
		},
		{
			tier = "common",
			species = "stingray",
			weight = 200
		},
		{
			tier = "common",
			species = "eagle_ray",
			weight = 130
		},
		{
			tier = "common",
			species = "kite",
			weight = 70
		},
		{
			species = "manta_ray",
			weight = 80
		}
	}
})
var_0_1.inkwell = var_0_3({
	emptyChance = 0.58,
	id = "inkwell",
	dragResistance = 2.4,
	clicksToPrime = 100,
	name = "CALAMARI",
	cost = 3e+17,
	clickSound = "squirtClick",
	lidShape = "panel",
	lidInsetY = 0.046875,
	wellInsetY = 0.046875,
	wellInsetX = 0.18356164383561643,
	description = "Mind the ink",
	coverImage = var_0_0.images.caseCovers.calamari,
	bodyImage = var_0_0.images.caseBodies.uglysardines,
	backImage = var_0_0.images.caseBacks.primepulls,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.52,
		0.06,
		0.14
	},
	barColor = {
		0.95,
		0.24,
		0.34
	},
	affixPool = {
		{
			chance = 0.06,
			id = "in_olive_oil"
		}
	},
	fishPool = {
		{
			species = "cuttlefish",
			weight = 450
		},
		{
			species = "squid",
			weight = 400
		},
		{
			species = "blue_squid",
			weight = 50
		},
		{
			species = "dumbo_octopus",
			weight = 99
		},
		{
			species = "giant_squid",
			weight = 5
		}
	}
})
var_0_1.bigbite = var_0_3({
	emptyChance = 0.78,
	cost = 1e+20,
	dragResistance = 2.4,
	id = "bigbite",
	clicksToPrime = 100,
	name = "CATCH OF THE DAY",
	clickSound = "biteClick",
	lidShape = "wide",
	description = "Count your fingers after",
	coverImage = var_0_0.images.caseCovers.catchoftheday,
	bodyImage = var_0_0.images.caseBodies.catchoftheday,
	backImage = var_0_0.images.canBack,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.1,
		0.26,
		0.12
	},
	barColor = {
		0.38,
		0.56,
		0.36
	},
	affixPool = {
		{
			chance = 0.04,
			id = "burned"
		},
		{
			chance = 0.08,
			id = "shiny"
		},
		{
			chance = 0.05,
			id = "smoked"
		}
	},
	fishPool = {
		{
			species = "dogfish",
			weight = 700
		},
		{
			species = "carrot",
			weight = 100
		},
		{
			species = "hammerhead",
			weight = 150
		},
		{
			species = "mako",
			weight = 40
		},
		{
			species = "great_white",
			weight = 10
		},
		{
			species = "fih",
			weight = 10
		}
	}
})
var_0_1.billfold = var_0_3({
	emptyChance = 0.78,
	id = "billfold",
	dragResistance = 2.4,
	clicksToPrime = 100,
	name = "ROYAL LANCERS",
	cost = 1e+22,
	clickSound = "tinkClick",
	lidShape = "panel",
	lidInsetY = 0.046875,
	wellInsetY = 0.046875,
	wellInsetX = 0.18356164383561643,
	description = "The fish with the bill",
	coverImage = var_0_0.images.caseCovers.royallancers,
	bodyImage = var_0_0.images.caseBodies.uglysardines,
	backImage = var_0_0.images.caseBacks.primepulls,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.25,
		0.4,
		0.8
	},
	barColor = {
		0.2,
		0.48,
		0.86
	},
	affixPool = {
		{
			chance = 0.06,
			id = "golden"
		},
		{
			chance = 0.04,
			id = "pearlescent"
		}
	},
	fishPool = {
		{
			species = "spearfish",
			weight = 700
		},
		{
			species = "sailfish",
			weight = 200
		},
		{
			species = "picklefish",
			weight = 50
		},
		{
			species = "black_marlin",
			weight = 80
		},
		{
			species = "blue_marlin",
			weight = 20
		}
	}
})
var_0_1.oldtimers = var_0_3({
	emptyChance = 0.81,
	cost = 2e+23,
	dragResistance = 2.4,
	oldFilm = true,
	id = "oldtimers",
	clicksToPrime = 100,
	name = "OLD TIMERS",
	clickSound = "ratchetClick",
	lidShape = "wide",
	description = "Really, really old fish",
	coverImage = var_0_0.images.caseCovers.oldtimers,
	bodyImage = var_0_0.images.caseBodies.oldtimers,
	backImage = var_0_0.images.canBack,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.62,
		0.52,
		0.36
	},
	barColor = {
		0.7,
		0.6,
		0.42
	},
	affixPool = {
		{
			chance = 0.05,
			id = "pickled"
		},
		{
			chance = 0.04,
			id = "polychrome"
		}
	},
	fishPool = {
		{
			species = "hagfish",
			weight = 600
		},
		{
			species = "lamprey",
			weight = 300
		},
		{
			species = "lungfish",
			weight = 98
		},
		{
			species = "glitching_fish",
			weight = 40
		},
		{
			species = "coelacanth",
			weight = 2
		}
	}
})
var_0_1.still_life = var_0_3({
	emptyChance = 0.4,
	cost = 40000000000000,
	dragResistance = 2.4,
	id = "still_life",
	clicksToPrime = 100,
	handMade = true,
	name = "SARTINES",
	clickSound = "stirClick",
	lidShape = "wide",
	description = "Sardines drawn by five different artists",
	coverImage = var_0_0.images.caseCovers.sartines,
	bodyImage = var_0_0.images.caseBodies.sartines,
	backImage = var_0_0.images.canBack,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.48,
		0.45,
		0.72
	},
	barColor = {
		0.66,
		0.64,
		0.86
	},
	affixPool = {
		{
			chance = 0.3,
			id = "in_olive_oil"
		},
		{
			chance = 0.15,
			id = "golden"
		},
		{
			chance = 0.08,
			id = "foiled"
		},
		{
			chance = 0.06,
			id = "pearlescent"
		}
	},
	fishPool = {
		{
			tier = "rare",
			species = "art_sardine_1",
			weight = 200
		},
		{
			tier = "rare",
			species = "art_sardine_2",
			weight = 200
		},
		{
			tier = "rare",
			species = "googly_sardine",
			weight = 200
		},
		{
			tier = "rare",
			species = "the_salmon",
			weight = 200
		},
		{
			tier = "rare",
			species = "lifelike_sardine",
			weight = 200
		}
	}
})
var_0_1.uglymugs = var_0_3({
	emptyChance = 0.5,
	id = "uglymugs",
	dragResistance = 2.4,
	clicksToPrime = 100,
	name = "UGLY SARDINES",
	cost = 1e+16,
	clickSound = "honkClick",
	lidShape = "panel",
	lidInsetY = 0.046875,
	wellInsetY = 0.046875,
	wellInsetX = 0.18356164383561643,
	description = "Faces only a mother could love",
	coverImage = var_0_0.images.caseCovers.uglysardines,
	bodyImage = var_0_0.images.caseBodies.uglysardines,
	backImage = var_0_0.images.caseBacks.primepulls,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.15,
		0.4,
		0.52
	},
	barColor = {
		0.2,
		0.51,
		0.62
	},
	affixPool = {
		{
			chance = 0.05,
			id = "pickled"
		}
	},
	fishPool = {
		{
			species = "sheepshead",
			weight = 440
		},
		{
			species = "wolffish",
			weight = 300
		},
		{
			species = "monkfish",
			weight = 140
		},
		{
			species = "mirror",
			weight = 20
		},
		{
			species = "blobfish",
			weight = 100
		}
	}
})
var_0_1.trophywall = var_0_3({
	name = "CHAMPIONS",
	lidShape = "wide",
	dragResistance = 2.4,
	cost = 5e+16,
	emptyChance = 0.5,
	description = "Trophy fish",
	clicksToPrime = 100,
	id = "trophywall",
	coverImage = var_0_0.images.caseCovers.champions,
	bodyImage = var_0_0.images.caseBodies.champions,
	backImage = var_0_0.images.canBack,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.62,
		0.24,
		0.3
	},
	barColor = {
		0.82,
		0.38,
		0.44
	},
	affixPool = {
		{
			chance = 0.4,
			id = "golden"
		}
	},
	fishPool = {
		{
			species = "amberjack",
			weight = 550
		},
		{
			species = "yellowtail",
			weight = 250
		},
		{
			species = "mahi_mahi",
			weight = 150
		},
		{
			species = "wahoo",
			weight = 50
		}
	}
})
var_0_1.puffedup = var_0_3({
	emptyChance = 0.58,
	id = "puffedup",
	dragResistance = 2.4,
	clicksToPrime = 100,
	name = "PUFFDINES",
	cost = 7.5e+17,
	clickSound = "puffClick",
	coverShape = "square",
	lidShape = "square",
	lidInsetY = 0.015625,
	wellInsetY = 0.015625,
	wellInsetX = 0.2876712328767123,
	description = "Handle with care. Or don't",
	coverImage = var_0_0.images.caseCovers.puffdines,
	bodyImage = var_0_0.images.caseBodies.crab,
	backImage = var_0_0.images.caseBacks.square,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.8,
		0.36,
		0.18
	},
	barColor = {
		0.86,
		0.26,
		0.26
	},
	affixPool = {
		{
			chance = 0.05,
			id = "polychrome"
		}
	},
	fishPool = {
		{
			species = "pufferfish",
			weight = 300
		},
		{
			species = "boxfish",
			weight = 400
		},
		{
			species = "cowfish",
			weight = 250
		},
		{
			species = "ocean_sunfish",
			weight = 50
		}
	}
})
var_0_1.coldcuts = var_0_3({
	emptyChance = 0.58,
	id = "coldcuts",
	dragResistance = 2.4,
	clicksToPrime = 100,
	name = "NORTHERN SARDINES",
	cost = 1.5e+19,
	clickSound = "iceClick",
	lidShape = "panel",
	lidInsetY = 0.046875,
	wellInsetY = 0.046875,
	wellInsetX = 0.18356164383561643,
	description = "From the cold end of the counter",
	coverImage = var_0_0.images.caseCovers.northernsardines,
	bodyImage = var_0_0.images.caseBodies.uglysardines,
	backImage = var_0_0.images.caseBacks.primepulls,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.1,
		0.27,
		0.38
	},
	barColor = {
		0.32,
		0.58,
		0.74
	},
	affixPool = {
		{
			chance = 0.06,
			id = "salted"
		}
	},
	fishPool = {
		{
			species = "ling",
			weight = 600
		},
		{
			species = "pollock",
			weight = 250
		},
		{
			species = "gurnard",
			weight = 120
		},
		{
			species = "lumpfish",
			weight = 30
		}
	}
})
var_0_1.fastfood = var_0_3({
	emptyChance = 0.78,
	id = "fastfood",
	dragResistance = 2.4,
	clicksToPrime = 100,
	name = "MERCURY",
	cost = 6e+20,
	clickSound = "zipClick",
	lidShape = "panel",
	lidInsetY = 0.046875,
	wellInsetY = 0.046875,
	wellInsetX = 0.18356164383561643,
	description = "The fast ones",
	coverImage = var_0_0.images.caseCovers.mercury,
	bodyImage = var_0_0.images.caseBodies.uglysardines,
	backImage = var_0_0.images.caseBacks.primepulls,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.9,
		0.3,
		0.25
	},
	barColor = {
		0.98,
		0.8,
		0.2
	},
	affixPool = {
		{
			chance = 0.05,
			id = "foiled"
		}
	},
	fishPool = {
		{
			species = "bonito",
			weight = 500
		},
		{
			species = "skipjack",
			weight = 400
		},
		{
			species = "fry",
			weight = 300
		},
		{
			species = "barracuda",
			weight = 100
		}
	}
})
var_0_1.pettingzoo = var_0_3({
	emptyChance = 0.78,
	id = "pettingzoo",
	dragResistance = 2.4,
	burst = "brislings",
	clicksToPrime = 100,
	name = "CASTAWAYS",
	cost = 4e+22,
	clickSound = "knockClick",
	lidShape = "panel",
	lidInsetY = 0.046875,
	wellInsetY = 0.046875,
	wellInsetX = 0.18356164383561643,
	description = "Washed up on the beach",
	coverImage = var_0_0.images.caseCovers.castaways,
	bodyImage = var_0_0.images.caseBodies.uglysardines,
	backImage = var_0_0.images.caseBacks.primepulls,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.17,
		0.52,
		0.75
	},
	barColor = {
		0.96,
		0.82,
		0.48
	},
	affixPool = {
		{
			chance = 0.06,
			id = "salted"
		},
		{
			chance = 0.04,
			id = "cocktail"
		},
		{
			chance = 0.05,
			id = "pearlescent"
		}
	},
	fishPool = {
		{
			species = "toadfish",
			weight = 400
		},
		{
			species = "goatfish",
			weight = 300
		},
		{
			species = "squirrelfish",
			weight = 200
		},
		{
			species = "unicornfish",
			weight = 100
		},
		{
			species = "sea_urchin",
			weight = 150
		}
	}
})
var_0_1.giants = var_0_3({
	emptyChance = 0.7,
	dragResistance = 2.4,
	id = "giants",
	description = "Big fish that won't eat you",
	clicksToPrime = 100,
	name = "JUMBO SARDINES",
	cost = 7.5e+23,
	clickSound = "thudClick",
	lidShape = "reserve",
	lidInsetY = 0.19375,
	wellInsetY = 0.19375,
	wellInsetX = 0.045205479452054796,
	coverImage = var_0_0.images.caseCovers.jumbosardines,
	bodyImage = var_0_0.images.caseBodies.reservestock,
	backImage = var_0_0.images.caseBacks.reservestock,
	seamColor = {
		0.35,
		0.45,
		0.7
	},
	barColor = {
		0.45,
		0.55,
		0.8
	},
	affixPool = {
		{
			chance = 0.04,
			id = "burned"
		},
		{
			chance = 0.06,
			id = "smoked"
		},
		{
			chance = 0.05,
			id = "shiny"
		}
	},
	fishPool = {
		{
			species = "arapaima",
			weight = 300
		},
		{
			species = "grouper",
			weight = 250
		},
		{
			species = "giant_trevally",
			weight = 200
		},
		{
			species = "basking_shark",
			weight = 150
		},
		{
			species = "whale_shark",
			weight = 100
		}
	}
})
var_0_1.glowstick = var_0_3({
	emptyChance = 0.81,
	dragResistance = 2.4,
	cost = 1e+25,
	id = "glowstick",
	clicksToPrime = 100,
	name = "GLOWDINES",
	glowy = true,
	clickSound = "glowClick",
	lidShape = "panel",
	lidInsetY = 0.046875,
	wellInsetY = 0.046875,
	wellInsetX = 0.18356164383561643,
	description = "Glows in the dark",
	coverImage = var_0_0.images.caseCovers.glowdines,
	bodyImage = var_0_0.images.caseBodies.uglysardines,
	backImage = var_0_0.images.caseBacks.primepulls,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.4,
		0.95,
		0.7
	},
	barColor = {
		0.3,
		0.85,
		0.95
	},
	affixPool = {
		{
			chance = 0.2,
			id = "golden"
		},
		{
			chance = 0.2,
			id = "shiny"
		},
		{
			chance = 0.1,
			id = "foiled"
		}
	},
	fishPool = {
		{
			species = "ponyfish",
			weight = 500
		},
		{
			species = "pinecone_fish",
			weight = 300
		},
		{
			species = "cookiecutter",
			weight = 150
		},
		{
			species = "dragonfish",
			weight = 50
		}
	}
})
var_0_1.frozenaisle = var_0_3({
	emptyChance = 0.84,
	id = "frozenaisle",
	frosty = true,
	dragResistance = 2.4,
	burst = "snow",
	clicksToPrime = 100,
	name = "GLACIER SARDINES",
	cost = 2e+26,
	clickSound = "frostClick",
	lidShape = "panel",
	lidInsetY = 0.046875,
	wellInsetY = 0.046875,
	wellInsetX = 0.18356164383561643,
	description = "Keep frozen. Do not refreeze",
	coverImage = var_0_0.images.caseCovers.glaciersardines,
	bodyImage = var_0_0.images.caseBodies.uglysardines,
	backImage = var_0_0.images.caseBacks.primepulls,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.6,
		0.85,
		0.95
	},
	barColor = {
		0.8,
		0.92,
		0.98
	},
	affixPool = {
		{
			chance = 0.4,
			id = "salted"
		}
	},
	fishPool = {
		{
			species = "icefish",
			weight = 950
		},
		{
			species = "frozen_sardine",
			weight = 300
		},
		{
			species = "ice_scream",
			weight = 150
		},
		{
			species = "toothfish",
			weight = 50
		}
	}
})
var_0_1.oddballs = var_0_3({
	name = "WEIRD SARDINES",
	lidShape = "wide",
	dragResistance = 2.4,
	cost = 7.5e+26,
	emptyChance = 0.84,
	description = "Something went wrong with these",
	clicksToPrime = 100,
	id = "oddballs",
	coverImage = var_0_0.images.caseCovers.weirdsardines,
	bodyImage = var_0_0.images.caseBodies.sartines,
	backImage = var_0_0.images.canBack,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.85,
		0.45,
		0.65
	},
	barColor = {
		0.92,
		0.58,
		0.75
	},
	affixPool = {
		{
			chance = 0.05,
			id = "pickled"
		},
		{
			chance = 0.04,
			id = "pearlescent"
		}
	},
	fishPool = {
		{
			species = "frogfish",
			weight = 414
		},
		{
			species = "handfish",
			weight = 172
		},
		{
			species = "paddlefish",
			weight = 71
		},
		{
			species = "leafy_dragon",
			weight = 30
		}
	}
})
var_0_1.tidepool = var_0_3({
	emptyChance = 0.75,
	id = "tidepool",
	dragResistance = 2.4,
	clicksToPrime = 100,
	name = "MINI CRITTERS",
	cost = 1e+28,
	clickSound = "dripClick",
	coverShape = "square",
	lidShape = "square",
	lidInsetY = 0.015625,
	wellInsetY = 0.015625,
	wellInsetX = 0.2876712328767123,
	description = "Stuff from the rock pools",
	coverImage = var_0_0.images.caseCovers.minicritters,
	bodyImage = var_0_0.images.caseBodies.crab,
	backImage = var_0_0.images.caseBacks.square,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.35,
		0.7,
		0.75
	},
	barColor = {
		0.45,
		0.8,
		0.82
	},
	affixPool = {
		{
			chance = 0.06,
			id = "shiny"
		}
	},
	fishPool = {
		{
			species = "sculpin",
			weight = 300
		},
		{
			species = "goby",
			weight = 250
		},
		{
			species = "pipefish",
			weight = 200
		},
		{
			species = "sea_hare",
			weight = 150
		},
		{
			species = "sea_pig",
			weight = 100
		}
	}
})
var_0_1.flatsclub = var_0_3({
	emptyChance = 0.87,
	id = "flatsclub",
	dragResistance = 2.4,
	burst = "bones",
	clicksToPrime = 100,
	name = "BONE FISH",
	cost = 3e+28,
	clickSound = "pockClick",
	lidShape = "panel",
	lidInsetY = 0.046875,
	wellInsetY = 0.046875,
	wellInsetX = 0.18356164383561643,
	description = "Very sad. Comes with a cocktail",
	coverImage = var_0_0.images.caseCovers.bonefish,
	bodyImage = var_0_0.images.caseBodies.uglysardines,
	backImage = var_0_0.images.caseBacks.primepulls,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.38,
		0.38,
		0.4
	},
	barColor = {
		0.95,
		0.9,
		0.8
	},
	affixPool = {
		{
			chance = 0.06,
			id = "golden"
		}
	},
	fishPool = {
		{
			species = "bonefish",
			weight = 400
		},
		{
			species = "fishbone",
			weight = 330
		},
		{
			species = "snook",
			weight = 160
		},
		{
			species = "tarpon",
			weight = 100
		},
		{
			species = "permit",
			weight = 10
		}
	}
})
var_0_1.nightshift = var_0_3({
	emptyChance = 0.87,
	slowMo = 0.4,
	dragResistance = 2.4,
	space = true,
	id = "nightshift",
	description = "Clocked in after dark",
	clicksToPrime = 100,
	name = "MOONLIGHTERS",
	cost = 2e+29,
	clickSound = "punchClick",
	lidShape = "wide",
	coverImage = var_0_0.images.caseCovers.moonlighters,
	bodyImage = var_0_0.images.caseBodies.sartines,
	backImage = var_0_0.images.canBack,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.05,
		0.38,
		0.65
	},
	barColor = {
		0.15,
		0.55,
		0.88
	},
	affixPool = {
		{
			chance = 0.05,
			id = "polychrome"
		},
		{
			chance = 0.04,
			id = "foiled"
		}
	},
	fishPool = {
		{
			species = "stargazer",
			weight = 400
		},
		{
			species = "ratfish",
			weight = 300
		},
		{
			species = "ghost_shark",
			weight = 200
		},
		{
			species = "moonfish",
			weight = 100
		}
	}
})
var_0_1.lightsout = var_0_3({
	emptyChance = 0.903,
	lidShape = "panel",
	id = "lightsout",
	dragResistance = 2.4,
	burst = "bubbles",
	clicksToPrime = 100,
	name = "DEEPDINES",
	cost = 7.5e+29,
	clickSound = "knockClick",
	dim = true,
	lidInsetY = 0.046875,
	wellInsetY = 0.046875,
	wellInsetX = 0.18356164383561643,
	description = "Mostly water",
	coverImage = var_0_0.images.caseCovers.deepdines,
	bodyImage = var_0_0.images.caseBodies.uglysardines,
	backImage = var_0_0.images.caseBacks.primepulls,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.09,
		0.28,
		0.47
	},
	barColor = {
		0.27,
		0.53,
		0.85
	},
	affixPool = {
		{
			chance = 0.06,
			id = "pearlescent"
		},
		{
			chance = 0.04,
			id = "pickled"
		},
		{
			chance = 0.03,
			id = "foiled"
		}
	},
	fishPool = {
		{
			species = "bristlemouth",
			weight = 600
		},
		{
			species = "tripod_fish",
			weight = 200
		},
		{
			species = "fishnt",
			weight = 50
		},
		{
			species = "coffinfish",
			weight = 1
		}
	}
})
var_0_1.trench = var_0_3({
	emptyChance = 0,
	id = "trench",
	sarduun = true,
	noSet = true,
	dragResistance = 6.5,
	noIntro = true,
	noMultipliers = true,
	noMachines = true,
	clicksToPrime = 2000,
	name = "???",
	cost = 1e+32,
	clickSound = "trenchClick",
	dim = true,
	lidInsetY = 0.0625,
	wellInsetY = 0.0625,
	wellInsetX = 0.19452054794520549,
	description = "The bottom of the bottom",
	coverImage = var_0_0.images.caseCovers.sarduun,
	bodyImage = var_0_0.images.caseBodies.primepulls,
	backImage = var_0_0.images.caseBacks.primepulls,
	tabImage = var_0_0.images.caseTabs.saltycatch,
	seamColor = {
		0.1,
		0.36,
		0.32
	},
	barColor = {
		0.18,
		0.1,
		0.28
	},
	fishPool = {}
})
var_0_1.fairCans = {}

local function var_0_4(arg_10_0)
	arg_10_0.clicksToPrime = 100
	arg_10_0.dragResistance = 2.4
	arg_10_0.signatureChance = 0
	arg_10_0.affixPool = arg_10_0.affixPool or {}
	arg_10_0.emptyChance = 0
	arg_10_0.noSet = true

	return var_0_3(arg_10_0)
end

var_0_1.supporter = var_0_4({
	name = "SUPPORTER",
	cost = 150000000000,
	id = "supporter",
	description = "Cool fish for cool people",
	seamColor = {
		0.36,
		0.53,
		0.69
	},
	barColor = {
		0.38,
		0.56,
		0.7
	},
	fishPool = {
		{
			species = "sardine",
			weight = 400
		},
		{
			species = "green_sardine",
			weight = 300
		},
		{
			species = "red_sardine",
			weight = 200
		},
		{
			species = "purple_sardine",
			weight = 100
		}
	}
})
var_0_1.bigfan = var_0_4({
	name = "BIG FAN",
	cost = 400000000000,
	id = "bigfan",
	description = "We're big fans of you too",
	seamColor = {
		0.86,
		0.42,
		0.52
	},
	barColor = {
		0.92,
		0.55,
		0.62
	},
	fishPool = {
		{
			species = "capelin",
			weight = 400
		},
		{
			species = "anchovy",
			weight = 300
		},
		{
			species = "white_anchovy",
			weight = 200
		},
		{
			species = "brisling",
			weight = 100
		}
	}
})
var_0_1.supporterCans = {
	var_0_1.supporter,
	var_0_1.bigfan
}
var_0_1.byMagazine = {
	var_0_1.list,
	var_0_1.bosun,
	{
		var_0_1.goldies,
		var_0_1.smugglers,
		var_0_1.ad_bucket,
		var_0_1.saltycatch
	},
	{
		var_0_1.ds_twilight,
		var_0_1.mystery,
		var_0_1.bitfish,
		var_0_1.tunalocker
	},
	{
		var_0_1.tt_reserve,
		var_0_1.starboard,
		var_0_1.shellgame
	},
	{
		var_0_1.prawnshop,
		var_0_1.midnight,
		var_0_1.still_life
	},
	{
		var_0_1.flatout,
		var_0_1.uglymugs,
		var_0_1.trophywall
	},
	{
		var_0_1.inkwell,
		var_0_1.puffedup,
		var_0_1.coldcuts
	},
	{
		var_0_1.bigbite,
		var_0_1.fastfood,
		var_0_1.billfold,
		var_0_1.pettingzoo
	},
	{
		var_0_1.oldtimers,
		var_0_1.giants,
		var_0_1.glowstick
	},
	{
		var_0_1.frozenaisle,
		var_0_1.oddballs,
		var_0_1.tidepool
	},
	{
		var_0_1.flatsclub,
		var_0_1.nightshift,
		var_0_1.lightsout
	},
	{
		var_0_1.trench
	}
}
var_0_1.magazineCols = {}

function var_0_1.soldOut(arg_11_0)
	if arg_11_0 == nil or arg_11_0.sarduun ~= true then
		return false
	end

	local var_11_0 = require("state")

	return var_11_0.trenchBought == true or var_11_0.endingShown == true
end

var_0_1.RARITY_BANDS = {
	{
		min = 0.26,
		tier = "common"
	},
	{
		min = 0.15,
		tier = "uncommon"
	},
	{
		min = 0.07,
		tier = "rare"
	},
	{
		min = 0.03,
		tier = "epic"
	},
	{
		min = 0,
		tier = "legendary"
	}
}
var_0_1.RARITY_RANK = {
	legendary = 5,
	exclusive = 7,
	common = 1,
	uncommon = 2,
	eldritch = 6,
	rare = 3,
	epic = 4
}
var_0_1.RARITY_BY_RANK = {
	"common",
	"uncommon",
	"rare",
	"epic",
	"legendary",
	"eldritch",
	"exclusive"
}
var_0_1.magazineRarityCap = {
	"rare",
	"rare",
	"epic",
	"legendary",
	"legendary",
	"legendary",
	"legendary",
	"legendary",
	"legendary",
	"legendary",
	"legendary",
	"legendary",
	"legendary"
}
var_0_1.magazineOf = {}

for iter_0_0, iter_0_1 in ipairs(var_0_1.byMagazine) do
	for iter_0_2, iter_0_3 in ipairs(iter_0_1) do
		var_0_1.magazineOf[iter_0_3.id] = iter_0_0
	end
end

function var_0_1.withCaseRarity(arg_12_0, arg_12_1)
	local var_12_0 = arg_12_1 and var_0_1.dropRarity(arg_12_1, arg_12_0.id) or nil

	if not var_12_0 or var_12_0 == arg_12_0.rarity then
		return arg_12_0
	end

	local var_12_1 = {}

	for iter_12_0, iter_12_1 in pairs(arg_12_0) do
		var_12_1[iter_12_0] = iter_12_1
	end

	var_12_1.rarity = var_12_0

	return var_12_1
end

function var_0_1.invalidateDerived(arg_13_0)
	for iter_13_0 in pairs(arg_13_0) do
		if type(iter_13_0) == "string" and iter_13_0:sub(1, 1) == "_" then
			arg_13_0[iter_13_0] = nil
		end
	end
end

function var_0_1.dropRarity(arg_14_0, arg_14_1)
	if not arg_14_0 then
		return nil
	end

	local var_14_0 = arg_14_0._dropRarity

	if not var_14_0 then
		var_14_0 = {}

		local var_14_1 = require("fish").byId
		local var_14_2 = arg_14_0.fishPool or {}
		local var_14_3 = 0

		for iter_14_0, iter_14_1 in ipairs(var_14_2) do
			var_14_3 = var_14_3 + (iter_14_1.weight or 0)
		end

		local var_14_4 = arg_14_0.rarityCap or var_0_1.magazineRarityCap[var_0_1.magazineOf[arg_14_0.id] or 1]
		local var_14_5 = var_0_1.RARITY_RANK[var_14_4] or 5
		local var_14_6 = arg_14_0.tierByFish and 1 or 1 - (arg_14_0.emptyChance or 0)
		local var_14_7 = {}

		for iter_14_2, iter_14_3 in ipairs(var_14_2) do
			local var_14_8 = var_14_3 > 0 and (iter_14_3.weight or 0) / var_14_3 * var_14_6 or 0
			local var_14_9 = 5

			for iter_14_4, iter_14_5 in ipairs(var_0_1.RARITY_BANDS) do
				if var_14_8 >= iter_14_5.min then
					var_14_9 = var_0_1.RARITY_RANK[iter_14_5.tier]

					break
				end
			end

			if var_14_5 < var_14_9 then
				var_14_9 = var_14_5
			end

			local var_14_10 = var_14_1[iter_14_3.species]

			var_14_7[#var_14_7 + 1] = {
				species = iter_14_3.species,
				rank = var_14_9,
				value = var_14_10 and var_14_10.value or 0,
				pin = iter_14_3.tier
			}
		end

		table.sort(var_14_7, function(arg_15_0, arg_15_1)
			return arg_15_0.value > arg_15_1.value
		end)

		local var_14_11 = 5
		local var_14_12 = {}

		for iter_14_6, iter_14_7 in ipairs(var_14_7) do
			if iter_14_7.pin and var_0_1.RARITY_RANK[iter_14_7.pin] then
				var_14_0[iter_14_7.species] = iter_14_7.pin
			else
				if var_14_11 < iter_14_7.rank then
					iter_14_7.rank = var_14_11
				end

				var_14_11 = iter_14_7.rank
				var_14_0[iter_14_7.species] = var_0_1.RARITY_BY_RANK[iter_14_7.rank]
			end

			var_14_12[iter_14_7.species] = var_0_1.RARITY_RANK[var_14_0[iter_14_7.species]]

			local var_14_13 = var_14_1[iter_14_7.species]

			if var_14_13 and var_14_13.look == "spaced" then
				var_14_0[iter_14_7.species] = "exclusive"
			end
		end

		arg_14_0._dropRarity = var_14_0
		arg_14_0._oddsRank = var_14_12
	end

	return var_14_0[arg_14_1]
end

function var_0_1.oddsRank(arg_16_0, arg_16_1)
	if not arg_16_0 or not var_0_1.dropRarity(arg_16_0, arg_16_1) then
		return nil
	end

	return arg_16_0._oddsRank[arg_16_1]
end

local function var_0_5(arg_17_0, arg_17_1, arg_17_2, arg_17_3)
	if not arg_17_0 or not arg_17_1 or arg_17_2 == 1 then
		return arg_17_1
	end

	local var_17_0 = {}

	for iter_17_0, iter_17_1 in ipairs(arg_17_1) do
		local var_17_1 = iter_17_1.tier and 1 or var_0_1.oddsRank(arg_17_0, iter_17_1.species) or 1
		local var_17_2 = {}

		for iter_17_2, iter_17_3 in pairs(iter_17_1) do
			var_17_2[iter_17_2] = iter_17_3
		end

		var_17_2.weight = (iter_17_1.weight or 0) * arg_17_2^(var_17_1 - 1)

		if var_17_1 > 1 then
			var_17_2[arg_17_3] = true
		end

		var_17_0[iter_17_0] = var_17_2
	end

	return var_17_0
end

function var_0_1.luckFor(arg_18_0)
	return require("upgrades").luckOddsMult() * require("caselevels").setLuckMult(arg_18_0 and arg_18_0.id)
end

var_0_1.PRINTED_CAP = "legendary"

function var_0_1.printedPool(arg_19_0, arg_19_1)
	if not arg_19_1 then
		return arg_19_1
	end

	local var_19_0 = var_0_1.RARITY_RANK[var_0_1.PRINTED_CAP]
	local var_19_1 = {}

	for iter_19_0, iter_19_1 in ipairs(arg_19_1) do
		if var_19_0 > (var_0_1.RARITY_RANK[var_0_1.dropRarity(arg_19_0, iter_19_1.species)] or 1) then
			var_19_1[#var_19_1 + 1] = iter_19_1
		end
	end

	return #var_19_1 > 0 and var_19_1 or arg_19_1
end

function var_0_1.luckyPool(arg_20_0, arg_20_1, arg_20_2)
	local var_20_0 = require("upgrades").deepJackpotMult()

	if var_20_0 ~= 1 and arg_20_0 and arg_20_0.tierByFish then
		arg_20_1 = arg_20_1 and require("gilding").bendPool(arg_20_1, var_20_0)
	end

	return var_0_5(arg_20_0, arg_20_1, arg_20_2, "luckBent")
end

local var_0_6 = 0.45
local var_0_7 = 0.02
local var_0_8 = 0.1

function var_0_1.emptyRate(arg_21_0)
	local var_21_0 = arg_21_0 and arg_21_0.emptyChance or 0

	if var_21_0 <= 0 then
		return 0
	end

	local var_21_1 = 1 - (1 - var_21_0) * require("upgrades").fillMult()

	return math.max(var_21_0 * var_0_8, math.min(1, var_21_1))
end

function var_0_1.emptyStreakCap(arg_22_0)
	local var_22_0 = var_0_1.emptyRate(arg_22_0)

	if var_22_0 <= 0 or var_22_0 >= 1 then
		return math.huge
	end

	return math.max(2, math.ceil(math.log(var_0_7) / math.log(var_22_0)))
end

function var_0_1.emptyChanceFor(arg_23_0, arg_23_1)
	local var_23_0 = var_0_1.emptyRate(arg_23_0)

	if var_23_0 <= 0 then
		return 0
	end

	arg_23_1 = math.max(0, arg_23_1 or 0)

	if arg_23_1 >= var_0_1.emptyStreakCap(arg_23_0) then
		return 0
	end

	local var_23_1 = math.min(arg_23_0.emptySoft or var_0_6, require("upgrades").pityDecay())

	return math.min(1, var_23_0 * var_23_1^arg_23_1)
end

function var_0_1.firstOpenPool(arg_24_0, arg_24_1)
	local var_24_0 = arg_24_0 and arg_24_0.fishPool

	if not var_24_0 or not arg_24_1 or not (#var_24_0 > 1) then
		return arg_24_1
	end

	if require("caselevels").opened(arg_24_0.id) > 0 then
		return arg_24_1
	end

	local var_24_1 = require("fish")

	local function var_24_2(arg_25_0)
		local var_25_0 = var_24_1.byId[arg_25_0]

		return var_25_0 and var_25_0.variantOf or arg_25_0
	end

	local var_24_3 = {}
	local var_24_4 = {}
	local var_24_5 = {}

	for iter_24_0, iter_24_1 in ipairs(var_24_0) do
		local var_24_6 = var_24_2(iter_24_1.species)
		local var_24_7 = var_24_1.byId[iter_24_1.species]

		if not var_24_3[var_24_6] then
			var_24_5[#var_24_5 + 1] = var_24_6
		end

		var_24_3[var_24_6] = (var_24_3[var_24_6] or 0) + (iter_24_1.weight or 0)
		var_24_4[var_24_6] = math.max(var_24_4[var_24_6] or 0, var_24_7 and var_24_7.value or 0)
	end

	if #var_24_5 < 2 then
		return arg_24_1
	end

	local var_24_8

	for iter_24_2, iter_24_3 in ipairs(var_24_5) do
		if not var_24_8 or var_24_3[iter_24_3] < var_24_3[var_24_8] or var_24_3[iter_24_3] == var_24_3[var_24_8] and var_24_4[iter_24_3] > var_24_4[var_24_8] then
			var_24_8 = iter_24_3
		end
	end

	local var_24_9 = {}

	for iter_24_4, iter_24_5 in ipairs(arg_24_1) do
		if var_24_2(iter_24_5.species) ~= var_24_8 then
			var_24_9[#var_24_9 + 1] = iter_24_5
		end
	end

	return #var_24_9 > 0 and var_24_9 or arg_24_1
end

function var_0_1.applyCanonicalRarities()
	local var_26_0 = require("fish")
	local var_26_1 = {}

	local function var_26_2(arg_27_0)
		for iter_27_0, iter_27_1 in ipairs(arg_27_0) do
			for iter_27_2, iter_27_3 in ipairs(iter_27_1.fishPool or {}) do
				local var_27_0 = var_0_1.RARITY_RANK[var_0_1.dropRarity(iter_27_1, iter_27_3.species)] or 1

				if var_27_0 > (var_26_1[iter_27_3.species] or 0) then
					var_26_1[iter_27_3.species] = var_27_0
				end
			end
		end
	end

	for iter_26_0, iter_26_1 in ipairs(var_0_1.byMagazine) do
		var_26_2(iter_26_1)
	end

	var_26_2(var_0_1.collectible)
	var_26_2(var_0_1.fairCans)

	for iter_26_2, iter_26_3 in ipairs(var_26_0.types) do
		local var_26_3 = var_26_1[iter_26_3.id]

		if var_26_3 then
			iter_26_3.rarity = var_0_1.RARITY_BY_RANK[var_26_3]
		end
	end
end

var_0_1.byId = {}

for iter_0_4, iter_0_5 in ipairs(var_0_1.byMagazine) do
	for iter_0_6, iter_0_7 in ipairs(iter_0_5) do
		if iter_0_7.id then
			var_0_1.byId[iter_0_7.id] = iter_0_7
		end
	end
end

for iter_0_8, iter_0_9 in ipairs(var_0_1.collectible) do
	if iter_0_9.id then
		var_0_1.byId[iter_0_9.id] = iter_0_9
	end
end

for iter_0_10, iter_0_11 in ipairs(var_0_1.fairCans) do
	var_0_1.byId[iter_0_11.id] = iter_0_11
end

for iter_0_12, iter_0_13 in ipairs(var_0_1.supporterCans) do
	var_0_1.byId[iter_0_13.id] = iter_0_13
end

local var_0_9 = {}

for iter_0_14, iter_0_15 in pairs(var_0_1.byId) do
	var_0_9[#var_0_9 + 1] = iter_0_15
end

table.sort(var_0_9, function(arg_28_0, arg_28_1)
	return arg_28_0.id < arg_28_1.id
end)
require("i18n").bindList(var_0_9, "can", {
	"name",
	"description"
})
require("i18n").onChange(function()
	for iter_29_0, iter_29_1 in ipairs(var_0_9) do
		var_0_1.invalidateDerived(iter_29_1)
	end
end)

return var_0_1
