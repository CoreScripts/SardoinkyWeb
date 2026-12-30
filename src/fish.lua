local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("decal")
local var_0_3 = require("signatures")
local var_0_4 = require("stickers")
local var_0_5 = require("timers")
local var_0_6 = {
	rarities = {
		common = {
			name = "COMMON",
			color = {
				0.74,
				0.8,
				0.84
			}
		},
		uncommon = {
			name = "UNCOMMON",
			color = {
				0.5,
				0.84,
				0.62
			}
		},
		rare = {
			name = "RARE",
			color = {
				0.36,
				0.74,
				0.96
			},
			gradient = {
				{
					0.62,
					0.94,
					1
				},
				{
					0.2,
					0.48,
					0.92
				}
			}
		},
		epic = {
			name = "EPIC",
			color = {
				0.92,
				0.5,
				0.86
			},
			gradient = {
				{
					1,
					0.66,
					1
				},
				{
					0.56,
					0.26,
					0.92
				}
			}
		},
		legendary = {
			name = "LEGENDARY",
			color = {
				1,
				0.82,
				0.36
			},
			gradient = {
				{
					1,
					0.96,
					0.62
				},
				{
					1,
					0.5,
					0.16
				}
			}
		},
		exclusive = {
			name = "EXCLUSIVE",
			color = {
				0.72,
				0.62,
				1
			},
			gradient = {
				{
					0.55,
					0.95,
					0.92
				},
				{
					0.95,
					0.52,
					0.88
				}
			}
		},
		eldritch = {
			name = "ELDRITCH",
			color = {
				0.94,
				0.23,
				0.2
			},
			gradient = {
				{
					1,
					0.45,
					0.3
				},
				{
					0.62,
					0.05,
					0.1
				}
			}
		}
	}
}
local var_0_7 = {}

for iter_0_0, iter_0_1 in pairs(var_0_6.rarities) do
	iter_0_1.id = iter_0_0
	var_0_7[#var_0_7 + 1] = iter_0_1
end

require("i18n").bindList(var_0_7, "rarity", {
	"name"
})

var_0_6.looks = {
	spaced = {
		color = {
			0.72,
			0.62,
			1
		},
		gradient = {
			{
				0.55,
				0.95,
				0.92
			},
			{
				0.95,
				0.52,
				0.88
			}
		}
	}
}

local var_0_8 = {}

function var_0_6.rarityLook(arg_1_0)
	local var_1_0 = var_0_6.rarities[arg_1_0 and arg_1_0.rarity] or var_0_6.rarities.common
	local var_1_1 = arg_1_0 and arg_1_0.look and var_0_6.looks[arg_1_0.look]

	if not var_1_1 then
		return var_1_0
	end

	local var_1_2 = var_0_8[var_1_1]

	if not var_1_2 then
		var_1_2 = {}
		var_0_8[var_1_1] = var_1_2
	end

	local var_1_3 = var_1_2[var_1_0]

	if not var_1_3 then
		var_1_3 = setmetatable({
			color = var_1_1.color,
			gradient = var_1_1.gradient
		}, {
			__index = var_1_0
		})
		var_1_2[var_1_0] = var_1_3
	end

	return var_1_3
end

var_0_6.affixes = {
	{
		name = "BURNED",
		id = "burned",
		chance = 0.02,
		valueMult = 0.75,
		prep = true,
		color = {
			0.22,
			0.19,
			0.19
		}
	},
	{
		name = "SALTED",
		id = "salted",
		chance = 0.025,
		valueMult = 1.35,
		prep = true,
		color = {
			0.97,
			0.98,
			1
		}
	},
	{
		name = "SMOKED",
		id = "smoked",
		chance = 0.015,
		valueMult = 1.3,
		prep = true,
		color = {
			0.62,
			0.66,
			0.7
		}
	},
	{
		name = "IN OLIVE OIL",
		id = "in_olive_oil",
		chance = 0.003,
		valueMult = 1.75,
		prep = true,
		color = {
			0.56,
			0.7,
			0.22
		}
	},
	{
		name = "COCKTAIL",
		id = "cocktail",
		chance = 0,
		valueMult = 1.5,
		prep = true,
		color = {
			0.96,
			0.52,
			0.42
		}
	},
	{
		name = "PICKLED",
		id = "pickled",
		chance = 0,
		valueMult = 1.6,
		prep = true,
		color = {
			0.8,
			0.84,
			0.36
		}
	},
	{
		name = "RAINBOW",
		id = "rainbow",
		chance = 0.001,
		valueMult = 10,
		color = {
			1,
			0.58,
			0.3
		}
	},
	{
		name = "POLYCHROME",
		id = "polychrome",
		chance = 0.001,
		valueMult = 1.6,
		color = {
			1,
			0.45,
			0.85
		}
	},
	{
		name = "FOILED",
		id = "foiled",
		chance = 0.005,
		valueMult = 1.4,
		color = {
			0.3,
			0.92,
			0.92
		}
	},
	{
		name = "SHINY",
		id = "shiny",
		chance = 0.02,
		valueMult = 1.25,
		color = {
			0.86,
			0.5,
			1
		}
	},
	{
		name = "GOLDEN",
		id = "golden",
		chance = 0.02,
		valueMult = 1.25,
		color = {
			1,
			0.8,
			0.3
		}
	},
	{
		name = "PEARLESCENT",
		id = "pearlescent",
		chance = 0,
		valueMult = 1.5,
		color = {
			0.96,
			0.86,
			0.92
		}
	},
	{
		name = "CURSED",
		id = "cursed",
		chance = 0,
		valueMult = 1,
		color = {
			0.45,
			0.18,
			0.62
		}
	}
}
var_0_6.affixById = {}

for iter_0_2, iter_0_3 in ipairs(var_0_6.affixes) do
	var_0_6.affixById[iter_0_3.id] = iter_0_3
end

function var_0_6.affixIdOf(arg_2_0)
	if not arg_2_0 then
		return nil
	end

	if var_0_6.affixById[arg_2_0] then
		return arg_2_0
	end

	return require("legacyids").affix[arg_2_0]
end

function var_0_6.affixMult(arg_3_0)
	return require("upgrades").affixMult(arg_3_0)
end

var_0_6.REVEAL_INITIAL_DELAY = 0.2
var_0_6.REVEAL_STAGGER = 0.22
var_0_6.REVEAL_DUR = 0.15
var_0_6.REVEAL_POP_WAIT = 0.35

function var_0_6.beatDelay(arg_4_0)
	return var_0_6.REVEAL_INITIAL_DELAY + (arg_4_0 - 1) * var_0_6.REVEAL_STAGGER
end

var_0_6.types = {
	{
		name = "ANCHOVY",
		id = "anchovy",
		value = 20,
		size = 0.95,
		sprite = "anchovy",
		desc = "Very salty little guy",
		rarity = "common",
		tag = {
			465,
			83
		}
	},
	{
		name = "SARDINE",
		id = "sardine",
		value = 8,
		size = 0.7,
		sprite = "sardine",
		desc = "The classic. You know this one",
		rarity = "common",
		tag = {
			463,
			61
		}
	},
	{
		name = "RED SARDINE",
		id = "red_sardine",
		sprite = "redsardine",
		rarity = "common",
		variantOf = "sardine",
		size = 0.7,
		value = 10,
		desc = "Embarrassed about something",
		tag = {
			463,
			61
		}
	},
	{
		name = "GREEN SARDINE",
		id = "green_sardine",
		sprite = "greensardine",
		rarity = "common",
		variantOf = "sardine",
		size = 0.7,
		value = 10,
		desc = "Seasick fish",
		tag = {
			463,
			61
		}
	},
	{
		name = "PURPLE SARDINE",
		id = "purple_sardine",
		sprite = "purplesardine",
		rarity = "common",
		variantOf = "sardine",
		size = 0.7,
		value = 11,
		desc = "Bruised? Or is it meant to look like that",
		tag = {
			463,
			61
		}
	},
	{
		name = "BRISLING",
		id = "brisling",
		value = 60,
		size = 0.5,
		sprite = "brisling",
		desc = "Two calories",
		rarity = "common",
		tag = {
			265,
			55
		}
	},
	{
		name = "TROUT",
		id = "trout",
		value = 75,
		size = 1.15,
		sprite = "trout",
		desc = "Freshwater fish. Lost?",
		rarity = "common",
		tag = {
			311,
			94
		}
	},
	{
		name = "FISH LORD",
		id = "fish_lord",
		value = 150,
		size = 1.15,
		sprite = "lordfish",
		desc = "Tried to save his friends",
		rarity = "rare",
		tag = {
			560,
			125
		}
	},
	{
		name = "GARFISH",
		id = "garfish",
		value = 200,
		size = 0.6,
		sprite = "garfish",
		desc = "Has green bones. Look it up",
		rarity = "uncommon",
		tag = {
			306,
			47
		}
	},
	{
		name = "CARP",
		id = "carp",
		value = 70,
		size = 1.45,
		sprite = "carp",
		desc = "Pond fish. Lots of bones",
		rarity = "common",
		tag = {
			440,
			156
		}
	},
	{
		name = "SALMON",
		id = "salmon",
		value = 2500,
		size = 1.16,
		sprite = "salmon",
		desc = "Swam all the way upriver just to end up here",
		rarity = "rare",
		tag = {
			416,
			68
		}
	},
	{
		name = "COD",
		id = "cod",
		value = 800,
		size = 1.15,
		sprite = "cod",
		desc = "Wars were fought over this fish",
		rarity = "rare",
		tag = {
			450,
			99
		}
	},
	{
		name = "EEL",
		id = "eel",
		value = 25000,
		size = 1.71,
		sprite = "eel",
		desc = "Wet noodle fish",
		rarity = "uncommon",
		tag = {
			338,
			130
		}
	},
	{
		name = "GOLDFISH",
		id = "goldfish",
		value = 1000,
		size = 0.94,
		sprite = "goldfish",
		desc = "Won at a fair",
		rarity = "uncommon",
		tag = {
			313,
			124
		}
	},
	{
		name = "SNAPPER",
		id = "snapper",
		value = 3800,
		size = 1.1,
		sprite = "snapper",
		desc = "Red and bitey",
		rarity = "rare",
		tag = {
			349,
			80
		}
	},
	{
		name = "TENTACLE",
		id = "tentacle",
		value = 9800,
		size = 1.4,
		sprite = "tentacle",
		desc = "Where's the rest of it",
		rarity = "epic",
		tag = {
			395,
			94
		}
	},
	{
		name = "WORM",
		id = "worm",
		sprite = "worm",
		rarity = "common",
		size = 0.465,
		value = 15000,
		bendy = false,
		desc = "Not a fish, but it's in the tin anyway",
		tag = {
			261,
			37
		}
	},
	{
		name = "CURLY WORM",
		id = "curly_worm",
		sprite = "worm2",
		rarity = "common",
		size = 0.8,
		value = 60000,
		bendy = false,
		desc = "It's curly. That's it",
		tag = {
			128,
			136
		}
	},
	{
		name = "WOM",
		id = "wom",
		sprite = "wormwom",
		rarity = "rare",
		size = 0.28,
		value = 4000,
		bendy = false,
		desc = "Just a lil wom doing wom things <3",
		tag = {
			74,
			25
		}
	},
	{
		name = "SQUARY WORM",
		id = "squary_worm",
		sprite = "wormsquary",
		rarity = "uncommon",
		size = 0.8,
		value = 120000,
		bendy = false,
		desc = "Square worm. Don't ask",
		tag = {
			176,
			130
		}
	},
	{
		name = "BLUE WORM",
		id = "blue_worm",
		sprite = "blueworm",
		rarity = "uncommon",
		size = 0.73,
		value = 150000,
		bendy = false,
		desc = "Very blue worm",
		tag = {
			213,
			91
		}
	},
	{
		name = "STURGEON",
		id = "sturgeon",
		value = 3400000,
		size = 1.18,
		sprite = "sturgeon",
		desc = "Caviar's mom",
		rarity = "epic",
		tag = {
			408,
			76
		}
	},
	{
		name = "CENSORED SARDINE",
		look = "spaced",
		id = "censored_sardine",
		sprite = "censoredsardine",
		rarity = "exclusive",
		size = 1.3,
		value = 8000000,
		desc = "Too graphic for the label",
		tag = {
			498,
			160
		}
	},
	{
		name = "INVISIBLE SARDINE",
		id = "invisible_sardine",
		value = 300000,
		size = 0.7,
		sprite = "invisiblesardine",
		desc = "You'll have to take our word for it",
		rarity = "uncommon",
		tag = {
			463,
			61
		}
	},
	{
		name = "SHARK FIN",
		id = "shark_fin",
		sprite = "sharkfin",
		rarity = "legendary",
		size = 2.8,
		value = 1600000,
		bendy = false,
		desc = "Just the fin",
		tag = {
			344,
			172
		}
	},
	{
		name = "SHARK TOOTH",
		id = "shark_tooth",
		sprite = "sharktooth",
		rarity = "rare",
		size = 1.1,
		value = 60000,
		bendy = false,
		desc = "Sharks drop thousands of these",
		tag = {
			58,
			60
		}
	},
	{
		name = "CAPELIN",
		id = "capelin",
		value = 15,
		size = 0.7,
		sprite = "capelin",
		desc = "There's like a million of these",
		rarity = "common",
		tag = {
			439,
			78
		}
	},
	{
		name = "WHITE ANCHOVY",
		id = "white_anchovy",
		value = 25,
		size = 0.8,
		sprite = "whiteanchovy",
		desc = "Anchovy in vinegar. Less salty",
		rarity = "common",
		tag = {
			465,
			83
		}
	},
	{
		name = "PIRANHA",
		id = "piranha",
		value = 590000,
		size = 1.74,
		sprite = "piranha",
		desc = "Massive anger issues",
		rarity = "epic",
		tag = {
			303,
			120
		}
	},
	{
		name = "ANGELFISH",
		id = "angelfish",
		value = 7500,
		size = 1.8,
		sprite = "angelfish",
		desc = "Too pretty for a can",
		rarity = "rare",
		tag = {
			290,
			152
		}
	},
	{
		name = "MOON JELLY",
		id = "moon_jelly",
		sprite = "moonjelly",
		rarity = "common",
		size = 1.9,
		value = 1000000,
		bendy = false,
		desc = "Mostly water",
		tag = {
			389,
			160
		}
	},
	{
		name = "SEA NETTLE",
		id = "sea_nettle",
		sprite = "seanettle",
		rarity = "common",
		size = 1.9,
		value = 4600000,
		bendy = false,
		desc = "Don't touch. It stings",
		tag = {
			396,
			154
		}
	},
	{
		name = "BOX JELLY",
		id = "box_jelly",
		sprite = "boxjelly",
		rarity = "rare",
		size = 1.9,
		value = 15000000,
		bendy = false,
		desc = "Nearly invisible and extremely venomous",
		tag = {
			391,
			171
		}
	},
	{
		name = "TILAPIA",
		id = "tilapia",
		sprite = "tilapia",
		rarity = "common",
		size = 0.95,
		value = 4900000,
		bendy = false,
		desc = "Tastes like nothing",
		tag = {
			34,
			103
		}
	},
	{
		name = "PERCH",
		id = "perch",
		sprite = "perch",
		rarity = "common",
		size = 1,
		value = 12000000,
		bendy = false,
		desc = "Lake fish. Kinda stripey",
		tag = {
			38,
			102
		}
	},
	{
		name = "BROOK TROUT",
		id = "brook_trout",
		sprite = "brooktrout",
		rarity = "common",
		size = 1.1,
		value = 24000000,
		bendy = false,
		desc = "Trout, but from a brook",
		tag = {
			25,
			106
		}
	},
	{
		name = "TRIPLETAIL",
		id = "tripletail",
		sprite = "tripletail",
		rarity = "epic",
		size = 1.2,
		value = 91000000,
		bendy = false,
		desc = "Pretends to be a floating leaf",
		tag = {
			24,
			84
		}
	},
	{
		name = "HERRING",
		id = "herring",
		value = 380000000,
		size = 1.05,
		sprite = "herring",
		desc = "Every country pickles these differently",
		rarity = "uncommon",
		tag = {
			442,
			64
		}
	},
	{
		name = "AROWANA",
		id = "arowana",
		value = 630000000,
		size = 1.24,
		sprite = "arowana",
		desc = "Rich people keep these as pets",
		rarity = "uncommon",
		tag = {
			435,
			86
		}
	},
	{
		name = "KING MACKEREL",
		id = "king_mackerel",
		value = 2200000000,
		size = 1.15,
		sprite = "kingmackerel",
		desc = "The big mackerel",
		rarity = "rare",
		tag = {
			398,
			107
		}
	},
	{
		name = "NO TEXTURE FISH",
		look = "spaced",
		id = "no_texture",
		sprite = "missingtexture",
		rarity = "exclusive",
		size = 1.05,
		value = 650000000,
		pinnedTexture = true,
		desc = "You probably need to download something",
		tag = {
			456,
			82
		}
	},
	{
		name = "JOHN",
		id = "john",
		talkSprite = "johnTalk",
		noTag = true,
		sprite = "john",
		rarity = "exclusive",
		size = 0.95,
		value = 0,
		facing = -1,
		plain = true,
		onceIn = "tt_reserve",
		desc = "Wants to see his family again",
		mouth = {
			44,
			86
		}
	},
	{
		name = "BARRY",
		id = "barry",
		talkSprite = "barryTalk",
		noTag = true,
		sprite = "barry",
		rarity = "exclusive",
		size = 0.95,
		value = 0,
		facing = -1,
		plain = true,
		onceIn = "fastfood",
		desc = "Hopes you won't sell him",
		mouth = {
			48,
			90
		}
	},
	{
		name = "CRAB LEG",
		id = "crab_leg",
		sprite = "crableg",
		rarity = "common",
		size = 1.3,
		value = 50000000,
		bendy = false,
		desc = "Not even a whole crab",
		tag = {
			275,
			175
		}
	},
	{
		name = "CRAB CLAW",
		id = "crab_claw",
		sprite = "crabclaw",
		rarity = "common",
		size = 1.4,
		value = 630000000,
		bendy = false,
		desc = "Pinch pinch",
		tag = {
			465,
			140
		}
	},
	{
		name = "CRAB SHELL",
		id = "crab_shell",
		sprite = "crabshell",
		rarity = "common",
		size = 2.1,
		value = 390000000,
		bendy = false,
		desc = "The whole back of a crab. Pricey",
		tag = {
			444,
			164
		}
	},
	{
		name = "BISCUIT STAR",
		id = "biscuit_star",
		sprite = "biscuit_star",
		rarity = "common",
		size = 1.51,
		value = 11000000000,
		bendy = false,
		desc = "Looks baked. Is not",
		tag = {
			264,
			138
		}
	},
	{
		name = "BAT STAR",
		id = "bat_star",
		sprite = "bat_star",
		rarity = "common",
		size = 1.58,
		value = 16000000000,
		bendy = false,
		desc = "Starfish with webbed hands",
		tag = {
			262,
			132
		}
	},
	{
		name = "CUSHION STAR",
		id = "cushion_star",
		sprite = "cushion_star",
		rarity = "common",
		size = 1.74,
		value = 27000000000,
		bendy = false,
		desc = "Chubby starfish",
		tag = {
			263,
			131
		}
	},
	{
		name = "BLOOD STAR",
		id = "blood_star",
		sprite = "blood_star",
		rarity = "common",
		size = 1.74,
		value = 43000000000,
		bendy = false,
		desc = "Very red starfish",
		tag = {
			262,
			141
		}
	},
	{
		name = "SUNFLOWER STAR",
		id = "sunflower_star",
		sprite = "sunflower_star",
		rarity = "common",
		size = 2.4,
		value = 100000000000,
		bendy = false,
		desc = "Has like 20 arms",
		tag = {
			257,
			162
		}
	},
	{
		name = "COCKLE",
		id = "cockle",
		sprite = "cockle",
		rarity = "common",
		size = 1.49,
		value = 13000000000,
		bendy = false,
		desc = "Small clam. Might have sand in it",
		tag = {
			270,
			162
		}
	},
	{
		name = "SCALLOP",
		id = "scallop",
		sprite = "scallop",
		rarity = "common",
		size = 1.98,
		value = 95000000000,
		bendy = false,
		desc = "Swims by clapping its shell. Real",
		tag = {
			271,
			174
		}
	},
	{
		name = "SAND DOLLAR",
		id = "sand_dollar",
		sprite = "sand_dollar",
		rarity = "common",
		size = 1,
		value = 230000000000,
		bendy = false,
		desc = "Fish money",
		tag = {
			288,
			157
		}
	},
	{
		name = "NAUTILUS",
		id = "nautilus",
		sprite = "nautilus",
		rarity = "common",
		size = 1.15,
		value = 3000000000000,
		bendy = false,
		desc = "Fancy spiral shell",
		tag = {
			225,
			121
		}
	},
	{
		name = "JUMBO SHRIMP",
		id = "jumbo_shrimp",
		sprite = "jumbo_shrimp",
		rarity = "common",
		size = 0.97,
		value = 2,
		bendy = false,
		desc = "Jumbo. Shrimp. Pick one",
		tag = {
			96,
			138
		}
	},
	{
		name = "PISTOL SHRIMP",
		id = "pistol_shrimp",
		value = 1600000000000,
		size = 0.62,
		sprite = "pistol_shrimp",
		desc = "Snaps a claw so hard the water boils",
		rarity = "common",
		tag = {
			435,
			103
		}
	},
	{
		name = "CAR SHRIMP",
		id = "car_shrimp",
		sprite = "car_shrimp",
		rarity = "common",
		size = 1,
		value = 24000000000000,
		bendy = false,
		desc = "Not a shrimp. Don't tell it",
		tag = {
			142,
			172
		}
	},
	{
		name = "HATCHETFISH",
		id = "hatchetfish",
		value = 9000000000000,
		size = 0.84,
		sprite = "hatchetfish",
		desc = "Very thin. Very shiny",
		rarity = "common",
		tag = {
			255,
			96
		}
	},
	{
		name = "VIPERFISH",
		id = "viperfish",
		value = 16000000000000,
		size = 0.81,
		sprite = "viperfish",
		desc = "Its teeth don't fit in its mouth",
		rarity = "common",
		tag = {
			438,
			103
		}
	},
	{
		name = "LANTERNFISH",
		id = "lanternfish",
		value = 30000000000000,
		size = 0.81,
		sprite = "lanternfish",
		desc = "Has lights on it",
		rarity = "common",
		tag = {
			310,
			78
		}
	},
	{
		name = "ANGLERFISH",
		id = "anglerfish",
		value = 150000000000000,
		size = 2.1,
		sprite = "anglerfish",
		desc = "Don't follow the light",
		rarity = "common",
		tag = {
			585,
			223
		}
	},
	{
		name = "SEB THE SAD SARDINE",
		look = "spaced",
		id = "art_sardine_1",
		sprite = "seb",
		artist = "Sad Sardine Club",
		desc = "Nobody asks how he's doing",
		rarity = "exclusive",
		size = 1.7,
		value = 65000000000000,
		artRole = "prints_stickers",
		tag = {
			915,
			265
		}
	},
	{
		name = "OCHOY'S SALMON",
		look = "spaced",
		id = "art_sardine_2",
		sprite = "ochoysalmon",
		artist = "Ochoy",
		desc = "Swam upstream all the way into a sardine can",
		rarity = "exclusive",
		size = 0.93,
		value = 65000000000000,
		artRole = "illustrator_concept",
		tag = {
			255,
			38
		}
	},
	{
		name = "GOOGLY SARDINE",
		look = "spaced",
		id = "googly_sardine",
		sprite = "googly_sardine",
		artist = "klauklau.art",
		rarity = "exclusive",
		desc = "Hello? I'm over here",
		size = 1.45,
		value = 65000000000000,
		artRole = "artist",
		tag = {
			950,
			285
		},
		googly = {
			{
				y = 263,
				x = 150,
				r = 26
			},
			{
				y = 276,
				x = 223,
				r = 44
			}
		}
	},
	{
		name = "THE SALMON",
		id = "the_salmon",
		artist = "Seasharpy",
		noTag = true,
		sprite = "the_salmon",
		look = "spaced",
		rarity = "exclusive",
		size = 2.3,
		value = 65000000000000,
		artFrom = "THE SALMON",
		desc = "Very fast and bendy"
	},
	{
		name = "LIFELIKE SARDINE",
		look = "spaced",
		id = "lifelike_sardine",
		sprite = "lifelike_sardine",
		artist = "joon1bug",
		desc = "Sat very still for this",
		rarity = "exclusive",
		size = 1.25,
		value = 65000000000000,
		artRole = "prints_keychains",
		tag = {
			1275,
			234
		}
	},
	{
		name = "GROUPER",
		id = "grouper",
		value = 5.3e+23,
		size = 1.59,
		sprite = "grouper",
		desc = "Big mouth. Swallows stuff whole",
		rarity = "common",
		tag = {
			359,
			89
		}
	},
	{
		name = "FLOUNDER",
		id = "flounder",
		value = 53000000000000,
		size = 1.4,
		sprite = "flounder",
		desc = "Both eyes on one side. Weird",
		rarity = "common",
		tag = {
			446,
			162
		}
	},
	{
		name = "STINGRAY",
		id = "stingray",
		value = 120000000000000,
		size = 1.8,
		sprite = "stingray",
		desc = "Handle by the other end",
		rarity = "common",
		tag = {
			121,
			160
		}
	},
	{
		name = "EAGLE RAY",
		id = "eagle_ray",
		value = 350000000000000,
		size = 2.79,
		sprite = "eagle_ray",
		desc = "Flaps around like a bird",
		rarity = "common",
		tag = {
			218,
			155
		}
	},
	{
		name = "MANTA RAY",
		id = "manta_ray",
		value = 5.4e+15,
		size = 2.93,
		sprite = "manta_ray",
		desc = "A cape with a fish attached",
		rarity = "common",
		tag = {
			197,
			160
		}
	},
	{
		name = "KITE",
		look = "spaced",
		id = "kite",
		sprite = "kite",
		rarity = "exclusive",
		size = 1.14,
		value = 600000000000000,
		desc = "That's a kite...",
		tag = {
			403,
			122
		}
	},
	{
		name = "SHEEPSHEAD",
		id = "sheepshead",
		value = 2.4e+15,
		size = 1.18,
		sprite = "sheepshead",
		desc = "Has human teeth. Look it up. Actually don't",
		rarity = "common",
		tag = {
			367,
			90
		}
	},
	{
		name = "WOLFFISH",
		id = "wolffish",
		value = 5.6e+15,
		size = 0.94,
		sprite = "wolffish",
		desc = "Would bite you",
		rarity = "common",
		tag = {
			479,
			79
		}
	},
	{
		name = "MONKFISH",
		id = "monkfish",
		value = 2e+16,
		size = 1.48,
		sprite = "monkfish",
		desc = "Mostly mouth",
		rarity = "common",
		tag = {
			379,
			102
		}
	},
	{
		name = "BLOBFISH",
		id = "blobfish",
		value = 1.7e+17,
		size = 2.02,
		sprite = "blobfish",
		desc = "Voted the ugliest animal alive",
		rarity = "common",
		tag = {
			495,
			172
		}
	},
	{
		reflect = "mirrorglass",
		id = "mirror",
		overlay = "mirrorframe",
		name = "MIRROR",
		sprite = "mirror",
		look = "spaced",
		rarity = "exclusive",
		size = 0.75,
		value = 7.3e+16,
		bendy = false,
		desc = "Oh...",
		tag = {
			360,
			262
		}
	},
	{
		name = "PIPEFISH",
		id = "pipefish",
		sprite = "pipefish",
		rarity = "common",
		size = 0.42,
		value = 3.4e+28,
		bendy = false,
		desc = "Basically a straight seahorse",
		tag = {
			453,
			92
		}
	},
	{
		name = "LEAFY DRAGON",
		id = "leafy_dragon",
		sprite = "leafy_dragon",
		rarity = "common",
		size = 1.84,
		value = 1.8e+28,
		bendy = false,
		desc = "Looks like seaweed",
		tag = {
			203,
			125
		}
	},
	{
		name = "AMBERJACK",
		id = "amberjack",
		value = 7.8e+16,
		size = 1.1,
		sprite = "amberjack",
		desc = "Strong fish. Hard to reel in",
		rarity = "common",
		tag = {
			408,
			85
		}
	},
	{
		name = "YELLOWTAIL",
		id = "yellowtail",
		value = 1e+17,
		size = 1.05,
		sprite = "yellowtail",
		desc = "The tail's yellow. That's the whole name",
		rarity = "common",
		tag = {
			296,
			84
		}
	},
	{
		name = "MAHI-MAHI",
		id = "mahi_mahi",
		value = 1.4e+17,
		size = 1.12,
		sprite = "mahi_mahi",
		desc = "So good they named it twice",
		rarity = "common",
		tag = {
			321,
			82
		}
	},
	{
		name = "WAHOO",
		id = "wahoo",
		value = 4.5e+17,
		size = 1.02,
		sprite = "wahoo",
		desc = "Named after the noise you make when you land one",
		rarity = "common",
		tag = {
			715,
			115
		}
	},
	{
		name = "CUTTLEFISH",
		id = "cuttlefish",
		value = 7e+17,
		size = 1.13,
		sprite = "cuttlefish",
		desc = "I'm really sorry. This one was hard to draw",
		rarity = "common",
		tag = {
			404,
			80
		}
	},
	{
		name = "SQUID",
		id = "squid",
		value = 8.3e+17,
		size = 0.81,
		sprite = "squid",
		desc = "Ten arms, no plan",
		rarity = "common",
		tag = {
			478,
			80
		}
	},
	{
		name = "BLUE SQUID",
		id = "blue_squid",
		sprite = "bluesquid",
		rarity = "common",
		variantOf = "squid",
		size = 0.81,
		value = 8.3e+17,
		desc = "Same squid, different colour",
		tag = {
			478,
			80
		}
	},
	{
		name = "DUMBO OCTOPUS",
		id = "dumbo_octopus",
		value = 1.1e+18,
		size = 1.1,
		sprite = "dumbo_octopus",
		desc = "Little fella",
		rarity = "common",
		tag = {
			345,
			150
		}
	},
	{
		name = "GIANT SQUID",
		id = "giant_squid",
		value = 3e+18,
		size = 1.3,
		sprite = "giant_squid",
		desc = "Eyes the size of dinner plates",
		rarity = "common",
		tag = {
			497,
			80
		}
	},
	{
		name = "BOXFISH",
		id = "boxfish",
		sprite = "boxfish",
		rarity = "common",
		size = 0.96,
		value = 1.8e+17,
		bendy = false,
		desc = "Yes, they really look like that",
		tag = {
			306,
			109
		}
	},
	{
		name = "COWFISH",
		id = "cowfish",
		sprite = "cowfish",
		rarity = "common",
		size = 1.1,
		value = 6.2e+17,
		bendy = false,
		desc = "Fish with horns. Moo",
		tag = {
			279,
			96
		}
	},
	{
		puffSprite = "pufferfish",
		id = "pufferfish",
		name = "PUFFERFISH",
		desc = "Inflates under stress. Relatable",
		sprite = "pufferfishchill",
		rarity = "common",
		size = 0.95,
		value = 2,
		bendy = false,
		puff = 2,
		tag = {
			245,
			148
		}
	},
	{
		name = "OCEAN SUNFISH",
		id = "ocean_sunfish",
		sprite = "ocean_sunfish",
		rarity = "common",
		size = 3.09,
		value = 3.6e+19,
		bendy = false,
		desc = "What is this",
		tag = {
			244,
			160
		}
	},
	{
		name = "LING",
		id = "ling",
		value = 2.3e+19,
		size = 0.97,
		sprite = "ling",
		desc = "Long fish",
		rarity = "common",
		tag = {
			477,
			86
		}
	},
	{
		name = "POLLOCK",
		id = "pollock",
		value = 3.6e+19,
		size = 0.98,
		sprite = "pollock",
		desc = "Not the painter",
		rarity = "common",
		tag = {
			440,
			86
		}
	},
	{
		name = "GURNARD",
		id = "gurnard",
		value = 6.5e+19,
		size = 1.07,
		sprite = "gurnard",
		desc = "A very nice butterfly",
		rarity = "common",
		tag = {
			394,
			73
		}
	},
	{
		name = "LUMPFISH",
		id = "lumpfish",
		value = 3.6e+20,
		size = 1.8,
		sprite = "lumpfish",
		desc = "Lump with fins",
		rarity = "common",
		tag = {
			267,
			110
		}
	},
	{
		name = "DOGFISH",
		id = "dogfish",
		value = 4e+20,
		size = 0.75,
		sprite = "dogfish",
		desc = "A shark, just a small and grumpy one",
		rarity = "common",
		tag = {
			413,
			79
		}
	},
	{
		name = "HAMMERHEAD",
		id = "hammerhead",
		value = 5.4e+20,
		size = 1.9,
		sprite = "hammerhead",
		desc = "Head shaped like a hammer. Why",
		rarity = "common",
		tag = {
			268,
			117
		}
	},
	{
		name = "MAKO",
		id = "mako",
		value = 7.5e+20,
		size = 1.31,
		sprite = "mako",
		desc = "Fastest shark there is",
		rarity = "common",
		tag = {
			394,
			85
		}
	},
	{
		name = "GREAT WHITE",
		id = "great_white",
		value = 2.4e+21,
		size = 1.52,
		sprite = "great_white",
		desc = "Pure fish aura",
		rarity = "common",
		tag = {
			384,
			100
		}
	},
	{
		name = "FIH",
		look = "spaced",
		id = "fih",
		sprite = "fih",
		rarity = "exclusive",
		size = 1.2,
		value = 4.2e+20,
		desc = "Meow",
		tag = {
			350,
			88
		}
	},
	{
		name = "CARROT",
		id = "carrot",
		value = 2,
		size = 0.45,
		sprite = "carrot",
		desc = "Somebody's idea of a vegetarian shark",
		rarity = "common",
		tag = {
			455,
			70
		}
	},
	{
		name = "BONITO",
		id = "bonito",
		value = 7.5e+20,
		size = 1.02,
		sprite = "bonito",
		desc = "Its name means pretty in Spanish",
		rarity = "common",
		tag = {
			409,
			80
		}
	},
	{
		name = "SKIPJACK",
		id = "skipjack",
		value = 1.4e+21,
		size = 1.05,
		sprite = "skipjack",
		desc = "Tuna, but small",
		rarity = "common",
		tag = {
			370,
			80
		}
	},
	{
		name = "BARRACUDA",
		id = "barracuda",
		value = 2.4e+22,
		size = 1.01,
		sprite = "barracuda",
		desc = "Famous for its teeth",
		rarity = "common",
		tag = {
			456,
			80
		}
	},
	{
		name = "SPEARFISH",
		id = "spearfish",
		value = 3.7e+22,
		size = 1.01,
		sprite = "spearfish",
		desc = "Points at everything. Rude",
		rarity = "common",
		tag = {
			471,
			80
		}
	},
	{
		name = "SAILFISH",
		id = "sailfish",
		value = 4.4e+22,
		size = 1.4,
		sprite = "sailfish",
		desc = "Nice haircut",
		rarity = "common",
		tag = {
			417,
			98
		}
	},
	{
		name = "BLACK MARLIN",
		id = "black_marlin",
		value = 5.5e+22,
		size = 1.15,
		sprite = "black_marlin",
		desc = "Takes hours to reel in",
		rarity = "common",
		tag = {
			411,
			73
		}
	},
	{
		name = "BLUE MARLIN",
		id = "blue_marlin",
		value = 1.2e+23,
		size = 1.4,
		sprite = "bluemarlin",
		desc = "The one the old man couldn't bring home",
		rarity = "common",
		tag = {
			418,
			80
		}
	},
	{
		name = "PICKLEFISH",
		id = "picklefish",
		value = 4.2e+22,
		size = 0.9,
		sprite = "picklefish",
		desc = "Pretty sure that's just a pickle",
		rarity = "common",
		tag = {
			495,
			84
		}
	},
	{
		name = "TOADFISH",
		id = "toadfish",
		value = 1.3e+23,
		size = 0.86,
		sprite = "toadfish",
		desc = "Kiss it. Could be a prince",
		rarity = "common",
		tag = {
			431,
			87
		}
	},
	{
		name = "GOATFISH",
		id = "goatfish",
		value = 1.6e+23,
		size = 0.79,
		sprite = "goatfish",
		desc = "The GOAT",
		rarity = "common",
		tag = {
			423,
			89
		}
	},
	{
		name = "SQUIRRELFISH",
		id = "squirrelfish",
		value = 2e+23,
		size = 1.04,
		sprite = "squirrelfish",
		desc = "Cute",
		rarity = "common",
		tag = {
			306,
			74
		}
	},
	{
		name = "UNICORNFISH",
		id = "unicornfish",
		value = 4.5e+23,
		size = 1.26,
		sprite = "unicornfish",
		desc = "I thought these were made up",
		rarity = "common",
		tag = {
			262,
			81
		}
	},
	{
		name = "HAGFISH",
		id = "hagfish",
		value = 8.2e+23,
		size = 0.78,
		sprite = "hagfish",
		desc = "Makes slime. So much slime",
		rarity = "common",
		tag = {
			459,
			75
		}
	},
	{
		name = "LAMPREY",
		id = "lamprey",
		value = 9.5e+23,
		size = 0.84,
		sprite = "lamprey",
		desc = "Nightmare mouth",
		rarity = "common",
		tag = {
			441,
			60
		}
	},
	{
		name = "LUNGFISH",
		id = "lungfish",
		value = 1.1e+24,
		size = 1.24,
		sprite = "lungfish",
		desc = "Fish with lungs",
		rarity = "common",
		tag = {
			389,
			38
		}
	},
	{
		name = "COELACANTH",
		id = "coelacanth",
		value = 3e+24,
		size = 1.55,
		sprite = "coelacanth",
		desc = "Was supposed to be extinct",
		rarity = "common",
		tag = {
			330,
			93
		}
	},
	{
		frameStep = 0.09,
		desc = "Still buffering",
		sprite = "glitchingfish1",
		size = 1,
		loopSteady = true,
		loopInCan = 1,
		loopVol = 0.2,
		loopSound = "glitchStatic",
		name = "GLITCHING FISH",
		id = "glitching_fish",
		rarity = "common",
		value = 8.9e+23,
		bendy = false,
		frames = {
			"glitchingfish1",
			"glitchingfish2",
			"glitchingfish3"
		},
		frameWeights = {
			5,
			3,
			2
		},
		tag = {
			430,
			80
		},
		framePitch = {
			1,
			0.7,
			1.4
		},
		frameVol = {
			1,
			1.15,
			1.25
		}
	},
	{
		name = "ARAPAIMA",
		id = "arapaima",
		value = 3e+23,
		size = 1.17,
		sprite = "arapaima",
		desc = "Huge Amazon fish",
		rarity = "common",
		tag = {
			477,
			81
		}
	},
	{
		name = "GIANT TREVALLY",
		id = "giant_trevally",
		value = 7.5e+23,
		size = 1.78,
		sprite = "giant_trevally",
		desc = "Hunts birds. Yes, birds",
		rarity = "common",
		tag = {
			307,
			117
		}
	},
	{
		name = "BASKING SHARK",
		id = "basking_shark",
		value = 1.1e+24,
		size = 1.83,
		sprite = "basking_shark",
		desc = "Swims around with its mouth open",
		rarity = "common",
		tag = {
			795,
			248
		}
	},
	{
		name = "WHALE SHARK",
		id = "whale_shark",
		value = 2e+25,
		size = 2.7,
		sprite = "whale_shark",
		desc = "Big gentle polka dot",
		rarity = "common",
		tag = {
			792,
			149
		}
	},
	{
		name = "PONYFISH",
		id = "ponyfish",
		value = 3.2e+25,
		size = 0.86,
		sprite = "ponyfish",
		desc = "Glows a little when it's nervous",
		rarity = "common",
		tag = {
			262,
			89
		}
	},
	{
		name = "PINECONE FISH",
		id = "pinecone_fish",
		sprite = "pinecone_fish",
		rarity = "common",
		size = 1.1,
		value = 3.9e+25,
		bendy = false,
		desc = "Looks like a pinecone",
		tag = {
			312,
			90
		}
	},
	{
		name = "COOKIECUTTER",
		id = "cookiecutter",
		value = 5.1e+25,
		size = 0.73,
		sprite = "cookiecutter",
		desc = "Takes round bites out of whales",
		rarity = "common",
		tag = {
			429,
			84
		}
	},
	{
		name = "DRAGONFISH",
		id = "dragonfish",
		value = 1.2e+26,
		size = 0.7,
		sprite = "dragonfish",
		desc = "Hunts in the dark with a red light",
		rarity = "common",
		tag = {
			600,
			60
		}
	},
	{
		name = "ICEFISH",
		id = "icefish",
		value = 7.6e+26,
		size = 0.84,
		sprite = "icefish",
		desc = "Has see-through blood",
		rarity = "common",
		tag = {
			460,
			92
		}
	},
	{
		name = "FROZEN SARDINE",
		id = "frozen_sardine",
		sprite = "frozensardine",
		rarity = "common",
		size = 0.8,
		value = 1e+27,
		bendy = false,
		desc = "Poor guy",
		tag = {
			455,
			62
		}
	},
	{
		name = "TOOTHFISH",
		id = "toothfish",
		value = 3e+27,
		size = 1.06,
		sprite = "toothfish",
		desc = "On menus it's called sea bass",
		rarity = "common",
		tag = {
			458,
			85
		}
	},
	{
		name = "CARL",
		id = "ice_scream",
		squirm = 0.8,
		desc = "You better not touch Carl",
		sprite = "carlchill",
		rarity = "common",
		size = 1.05,
		value = 9e+26,
		loopOnset = "iceScreamStart",
		heldSprite = "carlnotchill",
		loopSound = "iceScream",
		tag = {
			420,
			76
		}
	},
	{
		name = "FROGFISH",
		id = "frogfish",
		value = 2.1e+27,
		size = 1.68,
		sprite = "frogfish",
		desc = "A fish that goes fishing",
		rarity = "common",
		tag = {
			259,
			186
		}
	},
	{
		name = "HANDFISH",
		id = "handfish",
		value = 4e+27,
		size = 0.92,
		sprite = "handfish",
		desc = "Walks on its hands",
		rarity = "common",
		tag = {
			306,
			88
		}
	},
	{
		name = "PADDLEFISH",
		id = "paddlefish",
		value = 5.7e+27,
		size = 0.85,
		sprite = "paddlefish",
		desc = "Nose shaped like a paddle",
		rarity = "common",
		tag = {
			605,
			72
		}
	},
	{
		name = "SCULPIN",
		id = "sculpin",
		value = 2.2e+28,
		size = 0.78,
		sprite = "sculpin",
		desc = "Mostly head",
		rarity = "common",
		tag = {
			415,
			81
		}
	},
	{
		name = "GOBY",
		id = "goby",
		value = 2.8e+28,
		size = 1,
		sprite = "goby",
		desc = "Goby",
		rarity = "common",
		tag = {
			490,
			82
		}
	},
	{
		name = "SEA HARE",
		id = "sea_hare",
		value = 4.4e+28,
		size = 1.79,
		sprite = "sea_hare",
		desc = "A slug with bunny ears",
		rarity = "common",
		tag = {
			281,
			184
		}
	},
	{
		name = "SEA PIG",
		id = "sea_pig",
		value = 1.2e+29,
		size = 1.45,
		sprite = "sea_pig",
		desc = "Pink chubby thing with legs",
		rarity = "common",
		tag = {
			296,
			104
		}
	},
	{
		name = "FRY",
		id = "fry",
		value = 6e+19,
		size = 1,
		sprite = "fry",
		desc = "Small fry. Comes with ketchup",
		rarity = "common",
		tag = {
			250,
			50
		}
	},
	{
		name = "SEA URCHIN",
		id = "sea_urchin",
		sprite = "sea_urchin",
		sticky = 0.7,
		rarity = "common",
		size = 1.6,
		value = 2400000000000,
		bendy = false,
		desc = "Spiky ball. Ouch",
		tag = {
			305,
			178
		}
	},
	{
		name = "BONEFISH",
		id = "bonefish",
		value = 2.4e+29,
		size = 0.92,
		sprite = "bonefish",
		desc = "Anglers call it the grey ghost",
		rarity = "common",
		tag = {
			374,
			81
		}
	},
	{
		name = "FISH BONE",
		id = "fishbone",
		sprite = "fishbone",
		rarity = "common",
		size = 0.92,
		value = 3e+27,
		bendy = false,
		desc = "Somebody got here first",
		tag = {
			374,
			81
		}
	},
	{
		name = "SNOOK",
		id = "snook",
		value = 2.5e+29,
		size = 0.87,
		sprite = "snook",
		desc = "Has a racing stripe",
		rarity = "common",
		tag = {
			435,
			85
		}
	},
	{
		name = "PERMIT",
		id = "permit",
		value = 4.5e+29,
		size = 2.24,
		sprite = "permit",
		desc = "You need one to catch one, apparently",
		rarity = "common",
		tag = {
			430,
			230
		}
	},
	{
		name = "TARPON",
		id = "tarpon",
		value = 2.7e+29,
		size = 1.49,
		sprite = "tarpon",
		desc = "Jumps out of the water a lot",
		rarity = "common",
		tag = {
			329,
			82
		}
	},
	{
		name = "STARGAZER",
		id = "stargazer",
		value = 8e+29,
		size = 0.98,
		sprite = "stargazer",
		desc = "Hides in the sand and looks up",
		rarity = "common",
		tag = {
			420,
			72
		}
	},
	{
		name = "RATFISH",
		id = "ratfish",
		value = 8.6e+29,
		size = 0.92,
		sprite = "ratfish",
		desc = "Looks like a rat. Kinda cute though",
		rarity = "common",
		tag = {
			253,
			89
		}
	},
	{
		name = "GHOST SHARK",
		id = "ghost_shark",
		value = 9.7e+29,
		size = 0.92,
		sprite = "ghost_shark",
		desc = "Not actually a shark",
		rarity = "common",
		tag = {
			303,
			93
		}
	},
	{
		name = "MOONFISH",
		id = "moonfish",
		value = 3e+30,
		size = 2.48,
		sprite = "moonfish",
		desc = "Warm-blooded fish. That's allowed?",
		rarity = "common",
		tag = {
			253,
			193
		}
	},
	{
		name = "BRISTLEMOUTH",
		id = "bristlemouth",
		value = 3.9e+30,
		size = 0.52,
		sprite = "bristlemouth",
		desc = "Most common fish on the planet, apparently",
		rarity = "common",
		tag = {
			455,
			80
		}
	},
	{
		name = "TRIPOD FISH",
		id = "tripod_fish",
		value = 6.3e+30,
		size = 1.28,
		sprite = "tripod_fish",
		desc = "Stands on its fins like a tripod",
		rarity = "common",
		tag = {
			374,
			75
		}
	},
	{
		name = "COFFINFISH",
		id = "coffinfish",
		sprite = "coffinfish",
		rarity = "common",
		size = 1.95,
		value = 6e+31,
		bendy = false,
		desc = "Spooky name, chill fish",
		tag = {
			255,
			175
		}
	},
	{
		name = "FISHN'T",
		id = "fishnt",
		sprite = "fishnt",
		rarity = "common",
		size = 0.75,
		value = 3.5e+30,
		noStickers = true,
		bendy = false,
		desc = "You see the fish too, right?",
		tag = {
			216,
			39
		}
	},
	{
		name = "STICK",
		id = "stick",
		sprite = "stick",
		rarity = "common",
		size = 1,
		value = 1000,
		bendy = false,
		desc = "Fish stick",
		tag = {
			240,
			52
		}
	}
}
var_0_6.byId = {}

for iter_0_4, iter_0_5 in ipairs(var_0_6.types) do
	var_0_6.byId[iter_0_5.id] = iter_0_5

	if iter_0_5.bendy == nil then
		iter_0_5.bendy = true
	end
end

require("i18n").bindList(var_0_6.types, "species", {
	"name",
	"desc"
})
require("i18n").bindList(var_0_6.affixes, "affix", {
	"name"
})

function var_0_6.idOf(arg_5_0)
	if not arg_5_0 then
		return nil
	end

	if var_0_6.byId[arg_5_0] then
		return arg_5_0
	end

	local var_5_0 = require("legacyids").species
	local var_5_1 = var_5_0[arg_5_0]

	for iter_5_0 = 1, 4 do
		if not var_5_1 or var_0_6.byId[var_5_1] or not var_5_0[var_5_1] then
			break
		end

		var_5_1 = var_5_0[var_5_1]
	end

	return var_5_1
end

var_0_6.SLOT_W = 56
var_0_6.SLOT_H = 160
var_0_6.SLOT_SIZE = 50
var_0_6.HORIZONTAL_SCALE = 2.0833333333333335
var_0_6.SPRITE_W = 560
var_0_6.SPRITE_H = 160
var_0_6.CAN_W = 730
var_0_6.CAN_H = 320
var_0_6.FIT_RELEASE = 0.28

local function var_0_9(arg_6_0)
	if arg_6_0 then
		return arg_6_0:random()
	end

	return love.math.random()
end

function var_0_6.caseAffixes(arg_7_0)
	local var_7_0 = {}
	local var_7_1 = {}

	local function var_7_2(arg_8_0, arg_8_1)
		local var_8_0 = arg_8_0.prep and var_7_0 or var_7_1

		var_8_0[#var_8_0 + 1] = {
			ref = arg_8_0,
			chance = arg_8_1
		}
	end

	local var_7_3 = arg_7_0 and arg_7_0.affixPool

	if var_7_3 then
		for iter_7_0, iter_7_1 in ipairs(var_7_3) do
			local var_7_4 = var_0_6.affixById[iter_7_1.id]

			if var_7_4 then
				var_7_2(var_7_4, iter_7_1.chance or var_7_4.chance)
			end
		end
	else
		for iter_7_2, iter_7_3 in ipairs(var_0_6.affixes) do
			if (iter_7_3.chance or 0) > 0 then
				var_7_2(iter_7_3, iter_7_3.chance)
			end
		end
	end

	local var_7_5 = require("badgebuffs").points("rainbow")

	if var_7_5 > 0 and var_0_6.affixById.rainbow then
		local var_7_6 = false

		for iter_7_4, iter_7_5 in ipairs(var_7_1) do
			if iter_7_5.ref.id == "rainbow" then
				iter_7_5.chance = iter_7_5.chance + var_7_5
				var_7_6 = true
			end
		end

		if not var_7_6 then
			var_7_2(var_0_6.affixById.rainbow, var_7_5)
		end
	end

	for iter_7_6, iter_7_7 in ipairs(var_7_1) do
		var_7_0[#var_7_0 + 1] = iter_7_7
	end

	return var_7_0
end

function var_0_6.rollAffixes(arg_9_0, arg_9_1)
	local var_9_0 = {}

	for iter_9_0, iter_9_1 in ipairs(var_0_6.caseAffixes(arg_9_1)) do
		if var_0_9(arg_9_0) < iter_9_1.chance then
			table.insert(var_9_0, iter_9_1.ref)
		end
	end

	return var_0_6.indexAffixes(var_9_0)
end

function var_0_6.indexAffixes(arg_10_0)
	if not arg_10_0 then
		return arg_10_0
	end

	for iter_10_0, iter_10_1 in ipairs(arg_10_0) do
		arg_10_0[iter_10_1.id] = iter_10_1
	end

	return arg_10_0
end

local var_0_10 = {}

function var_0_6.pick(arg_11_0)
	local var_11_0 = arg_11_0 and var_0_0.weightedPick(arg_11_0)

	if not var_11_0 then
		return var_0_6.types[1]
	end

	local var_11_1 = var_0_6.byId[var_11_0.species]

	if not var_11_1 then
		if not var_0_10[var_11_0.species] then
			var_0_10[var_11_0.species] = true

			print(("[fish.pick] unknown species %q in a case fishPool — no such entry in fish.types; falling back to %s. Fix the case reference."):format(tostring(var_11_0.species), var_0_6.types[1].id))
		end

		return var_0_6.types[1]
	end

	return var_11_1
end

local function var_0_11(arg_12_0)
	if arg_12_0 and var_0_1.images[arg_12_0] then
		return var_0_1.images[arg_12_0]
	end

	return var_0_1.images.anchovy
end

local var_0_12 = {}

function var_0_6.frameIndex(arg_13_0, arg_13_1)
	local var_13_0 = arg_13_0.frames
	local var_13_1 = math.floor(love.timer.getTime() / (arg_13_0.frameStep or 0.09)) % 100000
	local var_13_2 = var_0_0.hash01(var_13_1, (arg_13_1 or 0) % 997 + 3)
	local var_13_3 = arg_13_0.frameWeights

	if not var_13_3 then
		return math.min(#var_13_0, math.floor(var_13_2 * #var_13_0) + 1)
	end

	local var_13_4 = 0

	for iter_13_0 = 1, #var_13_0 do
		var_13_4 = var_13_4 + (var_13_3[iter_13_0] or 0)
	end

	local var_13_5 = var_13_2 * var_13_4

	for iter_13_1 = 1, #var_13_0 do
		var_13_5 = var_13_5 - (var_13_3[iter_13_1] or 0)

		if var_13_5 < 0 then
			return iter_13_1
		end
	end

	return #var_13_0
end

function var_0_6.frameKey(arg_14_0, arg_14_1)
	return arg_14_0.frames[var_0_6.frameIndex(arg_14_0, arg_14_1)]
end

local function var_0_13(arg_15_0)
	local var_15_0 = arg_15_0.type
	local var_15_1 = var_15_0 and (arg_15_0.puffArt and var_15_0.puffSprite or arg_15_0.heldArt and var_15_0.heldSprite or arg_15_0.talkArt and var_15_0.talkSprite or var_15_0.frames and var_0_6.frameKey(var_15_0, arg_15_0.seed) or var_15_0.sprite)
	local var_15_2 = var_15_1 and var_0_12[var_15_1]

	if var_15_2 then
		var_15_1 = var_15_2[(arg_15_0.seed or 0) % #var_15_2 + 1]
	end

	return var_0_11(var_15_1)
end

local function var_0_14(arg_16_0)
	local var_16_0 = arg_16_0.type and arg_16_0.type.overlay

	if not var_16_0 then
		return nil
	end

	return var_0_1.images[var_16_0]
end

function var_0_6.spriteForId(arg_17_0)
	local var_17_0 = var_0_6.byId[arg_17_0]
	local var_17_1 = var_17_0 and var_17_0.googly and require("googly").restArt(var_17_0)

	if var_17_1 then
		return var_17_1
	end

	return var_0_11(var_17_0 and (var_17_0.frames and var_0_6.frameKey(var_17_0, 0) or var_17_0.sprite))
end

function var_0_6.wellFit(arg_18_0, arg_18_1)
	local var_18_0 = require("tin")
	local var_18_1 = arg_18_1 and arg_18_1.wellInsetX or var_18_0.WELL_INSET_X
	local var_18_2 = arg_18_1 and arg_18_1.wellInsetY or var_18_0.WELL_INSET_Y
	local var_18_3 = var_0_6.CAN_W * (1 - 2 * var_18_1)
	local var_18_4 = var_0_6.CAN_H * (1 - 2 * var_18_2)
	local var_18_5 = arg_18_0 and arg_18_0.sprite
	local var_18_6 = arg_18_0 and arg_18_0.frames or var_18_5 and var_0_12[var_18_5] or {
		var_18_5 or "anchovy"
	}
	local var_18_7 = 0
	local var_18_8 = 0

	for iter_18_0, iter_18_1 in ipairs(var_18_6) do
		local var_18_9 = var_0_11(iter_18_1)
		local var_18_10 = var_0_1.spriteBounds[var_18_9]

		if var_18_10 then
			local var_18_11 = var_18_9:getWidth() / 2
			local var_18_12 = var_18_9:getHeight() / 2
			local var_18_13 = var_0_6.SPRITE_H / var_18_9:getHeight()

			var_18_7 = math.max(var_18_7, 2 * math.max(var_18_11 - var_18_10.x, var_18_10.x + var_18_10.w - var_18_11) * var_18_13)
			var_18_8 = math.max(var_18_8, 2 * math.max(var_18_12 - var_18_10.y, var_18_10.y + var_18_10.h - var_18_12) * var_18_13)
		else
			var_18_7, var_18_8 = var_0_6.SPRITE_W, var_0_6.SPRITE_H

			break
		end
	end

	local var_18_14 = arg_18_0 and arg_18_0.size or 1

	return math.min(1, var_18_3 / (var_18_7 * var_18_14), var_18_4 / (var_18_8 * var_18_14))
end

local var_0_15

local function var_0_16()
	if not var_0_15 then
		var_0_15 = love.graphics.newShader("assets/shaders/outline.glsl")
	end

	return var_0_15
end

var_0_6.outlineShader = var_0_16

local function var_0_17(arg_20_0, arg_20_1)
	local var_20_0 = love.graphics.newShader(arg_20_0)
	local var_20_1 = {}

	for iter_20_0, iter_20_1 in ipairs(arg_20_1) do
		var_20_1[iter_20_1] = var_20_0:hasUniform(iter_20_1)
	end

	return {
		shader = var_20_0,
		has = var_20_1
	}
end

local var_0_18 = {
	"time",
	"pointer",
	"hoverT",
	"spriteAspect",
	"shape",
	"pattern",
	"revealBurst",
	"spriteSize"
}
local var_0_19 = {
	pickled = "pickled",
	cocktail = "cocktail",
	golden = "golden",
	polychrome = "polychrome",
	rainbow = "rainbow",
	burned = "burned",
	shiny = "shiny",
	pearlescent = "pearlescent",
	foiled = "foil_holo",
	in_olive_oil = "oliveoil",
	smoked = "smoked",
	salted = "salted"
}
local var_0_20 = {}

local function var_0_21(arg_21_0)
	local var_21_0 = var_0_20[arg_21_0]

	if not var_21_0 then
		var_21_0 = var_0_17("assets/shaders/" .. var_0_19[arg_21_0] .. ".glsl", var_0_18)
		var_0_20[arg_21_0] = var_21_0
	end

	return var_21_0
end

var_0_6.shaderWarmers = {
	var_0_16
}

for iter_0_6 in pairs(var_0_19) do
	var_0_6.shaderWarmers[#var_0_6.shaderWarmers + 1] = function()
		return var_0_21(iter_0_6)
	end
end

local var_0_22 = {
	0,
	0
}

local function var_0_23(arg_23_0, arg_23_1)
	local var_23_0 = arg_23_0.shader
	local var_23_1 = arg_23_0.has

	if var_23_1.time then
		var_23_0:send("time", love.timer.getTime() % 3600)
	end

	if var_23_1.pointer then
		var_23_0:send("pointer", arg_23_1.pointer)
	end

	if var_23_1.hoverT then
		var_23_0:send("hoverT", arg_23_1.hoverT)
	end

	if var_23_1.spriteAspect then
		var_23_0:send("spriteAspect", arg_23_1.sprite:getWidth() / arg_23_1.sprite:getHeight())
	end

	if var_23_1.spriteSize then
		var_0_22[1], var_0_22[2] = arg_23_1.sprite:getWidth(), arg_23_1.sprite:getHeight()

		var_23_0:send("spriteSize", var_0_22)
	end

	if var_23_1.shape then
		var_23_0:send("shape", arg_23_1.seed % 2)
	end

	if var_23_1.pattern then
		var_23_0:send("pattern", arg_23_1.seed % 1000)
	end

	if var_23_1.revealBurst then
		var_23_0:send("revealBurst", arg_23_1.revealBurst)
	end

	return var_23_0
end

local var_0_24 = {}
local var_0_25 = {
	0.5,
	0.5
}
local var_0_26 = {
	pearlescent = true,
	polychrome = true,
	foiled = true,
	golden = true,
	shiny = true,
	rainbow = true
}

function var_0_6.beginTreatmentShader(arg_24_0, arg_24_1, arg_24_2)
	if not var_0_26[arg_24_0] then
		return false
	end

	local var_24_0 = var_0_21(arg_24_0)
	local var_24_1 = var_0_24

	var_24_1.pointer, var_24_1.hoverT, var_24_1.sprite, var_24_1.seed, var_24_1.revealBurst = var_0_25, 0, arg_24_1, arg_24_2 or 0, 0

	love.graphics.setShader(var_0_23(var_24_0, var_24_1))

	var_24_1.sprite = nil

	return true
end

local function var_0_27(arg_25_0)
	return arg_25_0.facing == 1 and math.pi or 0
end

local function var_0_28(arg_26_0)
	local var_26_0 = arg_26_0.flipSign or 1

	if arg_26_0.flipping then
		var_26_0 = var_26_0 * math.cos(arg_26_0.flipT * math.pi)
	end

	return var_26_0
end

local function var_0_29(arg_27_0)
	local var_27_0 = arg_27_0.fitScale or 1

	if var_27_0 >= 1 then
		return 1
	end

	local var_27_1 = var_0_6.FIT_RELEASE or 0

	if not arg_27_0.openedAt or var_27_1 <= 0 then
		return var_27_0
	end

	local var_27_2 = var_0_0.clamp((love.timer.getTime() - arg_27_0.openedAt) / var_27_1, 0, 1)

	return var_27_0 + (1 - var_27_0) * (1 - (1 - var_27_2)^3)
end

local function var_0_30(arg_28_0)
	return arg_28_0.type and arg_28_0.type.size or 1
end

local function var_0_31(arg_29_0, arg_29_1)
	local var_29_0 = (arg_29_0.facing == 1 and -1 or 1) * var_0_6.HORIZONTAL_SCALE * var_0_29(arg_29_0) * var_0_30(arg_29_0)

	return var_29_0, var_29_0 * var_0_28(arg_29_0), (not arg_29_0.dropping and arg_29_1 or 0) * (1 - (arg_29_0.holdT or 0))
end

function var_0_6.bentMesh(arg_30_0, arg_30_1, arg_30_2, arg_30_3, arg_30_4, arg_30_5, arg_30_6, arg_30_7, arg_30_8)
	if not arg_30_0 or not arg_30_0.type or not arg_30_0.type.bendy then
		return nil
	end

	local var_30_0, var_30_1, var_30_2 = var_0_31(arg_30_0, arg_30_5)

	return require("fishbend").mesh(arg_30_0, arg_30_1, arg_30_2, arg_30_3, arg_30_4, var_0_1.spriteBounds[var_0_13(arg_30_0)], var_30_0, var_30_1, var_30_2, arg_30_6, arg_30_7, arg_30_8)
end

function var_0_6.bodyPoint(arg_31_0, arg_31_1, arg_31_2, arg_31_3, arg_31_4, arg_31_5, arg_31_6, arg_31_7)
	if arg_31_0.type and arg_31_0.type.bendy then
		local var_31_0, var_31_1, var_31_2 = var_0_31(arg_31_0, arg_31_3)
		local var_31_3, var_31_4 = require("fishbend").artPoint(arg_31_0, arg_31_1, arg_31_2, arg_31_1:getWidth() / 2, arg_31_1:getHeight() / 2, var_0_1.spriteBounds[var_0_13(arg_31_0)], var_31_0, var_31_1, var_31_2, arg_31_4, arg_31_5, arg_31_6, arg_31_7)

		if var_31_3 then
			return var_31_3, var_31_4
		end
	end

	if arg_31_3 and arg_31_3 > 0.001 then
		return var_0_2.perspPoint(arg_31_1, arg_31_2, arg_31_4 or 0, arg_31_5 or 0, arg_31_3, arg_31_6, arg_31_7)
	end

	return arg_31_6, arg_31_7
end

local var_0_32 = {
	{},
	{}
}
local var_0_33 = {
	stencil = true
}

local function var_0_34(arg_32_0, arg_32_1, arg_32_2, arg_32_3)
	arg_32_2 = arg_32_2 or #arg_32_1 - 1

	local var_32_0 = arg_32_0:getWidth()
	local var_32_1 = arg_32_0:getHeight()
	local var_32_2 = var_32_0 * 65536 + var_32_1
	local var_32_3 = var_0_32[arg_32_3 or 1]
	local var_32_4 = var_32_3[var_32_2]

	if not var_32_4 then
		var_32_4 = {
			love.graphics.newCanvas(var_32_0, var_32_1),
			love.graphics.newCanvas(var_32_0, var_32_1)
		}
		var_32_3[var_32_2] = var_32_4
	end

	local var_32_5 = var_32_4[1]
	local var_32_6 = var_32_4[2]
	local var_32_7, var_32_8 = arg_32_0:getFilter()

	var_32_5:setFilter(var_32_7, var_32_8)
	var_32_6:setFilter(var_32_7, var_32_8)

	local var_32_9 = love.graphics.getCanvas()
	local var_32_10, var_32_11, var_32_12, var_32_13 = love.graphics.getColor()

	love.graphics.push()
	love.graphics.origin()
	love.graphics.setColor(1, 1, 1, 1)

	local var_32_14 = arg_32_0
	local var_32_15 = var_32_5

	for iter_32_0 = 1, arg_32_2 do
		love.graphics.setCanvas(var_32_15)
		love.graphics.clear(0, 0, 0, 0)
		love.graphics.setShader(arg_32_1[iter_32_0])
		love.graphics.draw(var_32_14, 0, 0)

		var_32_14 = var_32_15
		var_32_15 = var_32_15 == var_32_5 and var_32_6 or var_32_5
	end

	love.graphics.setShader()

	if var_32_9 then
		var_0_33[1] = var_32_9

		love.graphics.setCanvas(var_0_33)

		var_0_33[1] = nil
	else
		love.graphics.setCanvas()
	end

	love.graphics.pop()
	love.graphics.setColor(var_32_10, var_32_11, var_32_12, var_32_13)

	return var_32_14
end

local var_0_35 = 20
local var_0_36 = {
	1,
	0,
	0.8627450980392157
}
local var_0_37 = {
	0,
	0,
	0
}
local var_0_38 = {}
local var_0_39 = {}

local function var_0_40(arg_33_0, arg_33_1)
	var_0_38.fillShader = var_0_38.fillShader or love.graphics.newShader("assets/shaders/silhouette_fill.glsl")

	local var_33_0 = love.graphics.newCanvas(arg_33_0:getWidth(), arg_33_0:getHeight())

	var_33_0:setFilter(arg_33_0:getFilter())

	local var_33_1 = love.graphics.getCanvas()
	local var_33_2 = love.graphics.getShader()
	local var_33_3, var_33_4 = love.graphics.getBlendMode()
	local var_33_5, var_33_6, var_33_7, var_33_8 = love.graphics.getColor()

	love.graphics.push()
	love.graphics.origin()
	love.graphics.setCanvas(var_33_0)
	love.graphics.clear(0, 0, 0, 0)
	love.graphics.setBlendMode("replace")
	var_0_38.fillShader:send("fill", arg_33_1)
	love.graphics.setShader(var_0_38.fillShader)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(arg_33_0, 0, 0)
	love.graphics.setShader(var_33_2)
	love.graphics.setBlendMode(var_33_3, var_33_4)

	if var_33_1 then
		var_0_33[1] = var_33_1

		love.graphics.setCanvas(var_0_33)

		var_0_33[1] = nil
	else
		love.graphics.setCanvas()
	end

	love.graphics.pop()
	love.graphics.setColor(var_33_5, var_33_6, var_33_7, var_33_8)

	return var_33_0
end

local var_0_41 = {}
local var_0_42 = {
	0,
	0
}

local function var_0_43(arg_34_0, arg_34_1, arg_34_2)
	local var_34_0 = arg_34_2

	if type(var_34_0) ~= "table" then
		var_0_41[1] = arg_34_2
		var_34_0 = var_0_41
	end

	local var_34_1, var_34_2, var_34_3, var_34_4 = love.graphics.getScissor()

	love.graphics.setScissor()

	local var_34_5 = var_0_39[arg_34_1]

	if not var_34_5 then
		var_34_5 = {
			var_0_40(arg_34_1, var_0_36),
			var_0_40(arg_34_1, var_0_37)
		}
		var_0_39[arg_34_1] = var_34_5
	end

	local var_34_6 = var_34_5[1]
	local var_34_7 = var_34_5[2]

	if #var_34_0 > 0 then
		var_34_6 = var_0_34(var_34_6, var_34_0, #var_34_0, 1)
		var_34_7 = var_0_34(var_34_7, var_34_0, #var_34_0, 2)
	end

	if var_34_1 then
		love.graphics.setScissor(var_34_1, var_34_2, var_34_3, var_34_4)
	end

	var_0_41[1] = nil
	var_0_38.shader = var_0_38.shader or love.graphics.newShader("assets/shaders/pinned_checker.glsl")

	local var_34_8 = var_0_38.shader
	local var_34_9 = require("viewport")
	local var_34_10, var_34_11 = var_34_9.contentRect()

	var_0_42[1], var_0_42[2] = var_34_10, var_34_11

	var_34_8:send("cell", var_0_35 * (var_0_6.SLOT_SIZE * 0.96 / arg_34_1:getHeight()) * var_0_6.HORIZONTAL_SCALE * var_0_30(arg_34_0) * var_34_9.scale())
	var_34_8:send("origin", var_0_42)
	var_34_8:send("black", var_34_7)

	return var_34_6, var_34_8
end

function var_0_6.drawArt(arg_35_0, arg_35_1, arg_35_2, arg_35_3, arg_35_4, arg_35_5, arg_35_6)
	local var_35_0 = arg_35_6 or var_0_13(arg_35_0)
	local var_35_1 = arg_35_1 * 0.96 / var_35_0:getHeight()
	local var_35_2 = var_35_0:getWidth() / 2
	local var_35_3 = var_35_0:getHeight() / 2

	if not arg_35_6 and arg_35_0.type and arg_35_0.type.pinnedTexture then
		var_35_0, arg_35_2 = var_0_43(arg_35_0, var_35_0, arg_35_2)
	elseif type(arg_35_2) == "table" then
		if #arg_35_2 > 1 then
			var_35_0 = var_0_34(var_35_0, arg_35_2)
		end

		arg_35_2 = arg_35_2[#arg_35_2]
	end

	if arg_35_2 then
		love.graphics.setShader(arg_35_2)
	end

	love.graphics.setColor(1, 1, 1, 1)

	local var_35_4 = var_0_6.bentMesh(arg_35_0, var_35_0, var_35_1, var_35_2, var_35_3, arg_35_3, arg_35_4, arg_35_5)

	if var_35_4 then
		love.graphics.draw(var_35_4)
	elseif arg_35_3 and arg_35_3 > 0.001 then
		local var_35_5 = var_0_2.getPerspMesh()

		var_0_2.setPerspVertices(var_35_5, var_35_0, var_35_1, arg_35_4 or 0, arg_35_5 or 0, arg_35_3)
		love.graphics.draw(var_35_5)
	else
		love.graphics.draw(var_35_0, 0, 0, 0, var_35_1, var_35_1, var_35_2, var_35_3)
	end

	local var_35_6 = not arg_35_6 and arg_35_0.type and arg_35_0.type.mouth

	if var_35_6 then
		arg_35_0.mouthGX, arg_35_0.mouthGY = love.graphics.transformPoint((var_35_6[1] - var_35_2) * var_35_1, (var_35_6[2] - var_35_3) * var_35_1)
		arg_35_0.bodyGX, arg_35_0.bodyGY = love.graphics.transformPoint(0, 0)
	end

	if arg_35_2 then
		love.graphics.setShader()
	end
end

var_0_6.REFLECT = {
	TINT = {
		0.8,
		0.9,
		1,
		0.55
	}
}

function var_0_6.drawReflection(arg_36_0, arg_36_1, arg_36_2, arg_36_3, arg_36_4)
	local var_36_0 = require("input")

	if var_0_6.REFLECT.off or var_36_0.mode() ~= "mouse" or love.graphics.getStencilTest() ~= "always" then
		return
	end

	local var_36_1 = var_0_1.cursorArt and var_0_1.cursorArt[var_36_0.cursorKind()]
	local var_36_2 = var_0_1.images[arg_36_0.type.reflect]

	if not var_36_1 or not var_36_2 then
		return
	end

	local var_36_3, var_36_4 = love.mouse.getPosition()
	local var_36_5, var_36_6 = love.graphics.inverseTransformPoint(var_36_3, var_36_4)
	local var_36_7, var_36_8 = love.graphics.transformPoint(-var_36_5, var_36_6)
	local var_36_9 = var_0_6.REFLECT

	var_36_9.mask = var_36_9.mask or love.graphics.newShader("assets/shaders/alpha_mask.glsl")

	love.graphics.stencil(function()
		var_0_6.drawArt(arg_36_0, arg_36_1, var_36_9.mask, arg_36_2, arg_36_3, arg_36_4, var_36_2)
	end, "replace", 1)
	love.graphics.setStencilTest("greater", 0)
	love.graphics.push()
	love.graphics.origin()
	love.graphics.setColor(var_36_9.TINT[1], var_36_9.TINT[2], var_36_9.TINT[3], var_36_9.TINT[4])
	love.graphics.draw(var_36_1[1], var_36_7, var_36_8, 0, -1, 1, var_36_1[2], var_36_1[3])
	love.graphics.pop()
	love.graphics.setStencilTest()
	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_6.drawShadow(arg_38_0, arg_38_1, arg_38_2, arg_38_3, arg_38_4)
	local var_38_0 = var_0_13(arg_38_0)
	local var_38_1 = var_0_6.SLOT_SIZE * 0.96 / var_38_0:getHeight()
	local var_38_2 = arg_38_0.holdT or 0
	local var_38_3 = -arg_38_2 * arg_38_4 * 16 + var_38_2 * 6
	local var_38_4 = 12 * arg_38_4 - arg_38_3 * arg_38_4 * 8 + var_38_2 * 14
	local var_38_5 = var_0_6.HORIZONTAL_SCALE * var_0_29(arg_38_0) * var_0_30(arg_38_0)

	love.graphics.push()
	love.graphics.translate(var_38_3, var_38_4)
	love.graphics.rotate(arg_38_0.dragRot or 0)
	var_0_6.applyPuff(arg_38_0)
	love.graphics.scale(arg_38_1, arg_38_1)
	love.graphics.rotate(var_0_27(arg_38_0))
	love.graphics.scale(var_38_5, var_38_5)
	love.graphics.scale(1, var_0_28(arg_38_0))
	love.graphics.setShader(var_0_16())
	love.graphics.setColor(0, 0, 0, 0.42 * (0.55 + arg_38_4 * 0.45))

	local var_38_6 = var_0_6.bentMesh(arg_38_0, var_38_0, var_38_1, var_38_0:getWidth() / 2, var_38_0:getHeight() / 2)

	if var_38_6 then
		love.graphics.draw(var_38_6)
	else
		love.graphics.draw(var_38_0, 0, 0, 0, var_38_1, var_38_1, var_38_0:getWidth() / 2, var_38_0:getHeight() / 2)
	end

	love.graphics.setShader()
	love.graphics.pop()
end

function var_0_6.drawFaceDown(arg_39_0, arg_39_1, arg_39_2, arg_39_3, arg_39_4)
	local var_39_0 = arg_39_1 or var_0_6.SLOT_SIZE
	local var_39_1 = var_0_13(arg_39_0)
	local var_39_2 = var_39_0 * 0.96 / var_39_1:getHeight()
	local var_39_3 = var_39_1:getWidth() / 2
	local var_39_4 = var_39_1:getHeight() / 2

	love.graphics.setColor(0.05, 0.07, 0.1, 1)

	if arg_39_2 and arg_39_2 > 0.001 then
		local var_39_5 = var_0_2.getPerspMesh()

		var_0_2.setPerspVertices(var_39_5, var_39_1, var_39_2, arg_39_3 or 0, arg_39_4 or 0, arg_39_2)
		love.graphics.draw(var_39_5)
	else
		love.graphics.draw(var_39_1, 0, 0, 0, var_39_2, var_39_2, var_39_3, var_39_4)
	end

	love.graphics.setColor(1, 1, 1, 1)
end

local var_0_44 = {}
local var_0_45 = {}
local var_0_46 = {
	0.5,
	0.5
}

local function var_0_47(arg_40_0, arg_40_1, arg_40_2)
	local var_40_0 = var_0_24

	var_0_46[1], var_0_46[2] = arg_40_0.tiltPointerX or 0.5, arg_40_0.tiltPointerY or 0.5
	var_40_0.pointer, var_40_0.hoverT, var_40_0.sprite, var_40_0.seed, var_40_0.revealBurst = var_0_46, arg_40_0.tiltT or 0, arg_40_1, arg_40_0.seed or 0, arg_40_2

	return var_40_0
end

local function var_0_48(arg_41_0, arg_41_1, arg_41_2, arg_41_3)
	return arg_41_0[arg_41_1] ~= nil and arg_41_0[arg_41_1] ~= false and (not arg_41_2 or var_0_6.affixRevealed(arg_41_2, arg_41_1, arg_41_3))
end

local var_0_49 = {
	"polychrome",
	"rainbow",
	"foiled"
}
local var_0_50 = {
	"pearlescent",
	"golden",
	"shiny"
}

local function var_0_51(arg_42_0, arg_42_1, arg_42_2, arg_42_3, arg_42_4)
	for iter_42_0, iter_42_1 in ipairs(arg_42_1) do
		if iter_42_1.prep and var_0_19[iter_42_1.id] and var_0_48(arg_42_2, iter_42_1.id, arg_42_3, arg_42_4) then
			arg_42_0[#arg_42_0 + 1] = var_0_21(iter_42_1.id)
		end
	end

	for iter_42_2, iter_42_3 in ipairs(var_0_49) do
		if var_0_48(arg_42_2, iter_42_3, arg_42_3, arg_42_4) then
			arg_42_0[#arg_42_0 + 1] = var_0_21(iter_42_3)
		end
	end

	if not arg_42_2.polychrome and not arg_42_2.rainbow and not arg_42_2.foiled then
		for iter_42_4, iter_42_5 in ipairs(var_0_50) do
			if var_0_48(arg_42_2, iter_42_5, arg_42_3, arg_42_4) then
				arg_42_0[#arg_42_0 + 1] = var_0_21(iter_42_5)

				break
			end
		end
	end
end

local function var_0_52(arg_43_0, arg_43_1, arg_43_2, arg_43_3, arg_43_4)
	local var_43_0 = var_0_6.SLOT_SIZE
	local var_43_1 = var_0_5.now()
	local var_43_2 = 0

	if arg_43_0.revealAnchor then
		var_43_2 = math.max(0, 1 - (var_43_1 - arg_43_0.revealAnchor) / 0.8)
	end

	local var_43_3
	local var_43_4 = var_0_44

	for iter_43_0 = #var_43_4, 1, -1 do
		var_43_4[iter_43_0] = nil
	end

	if arg_43_0.isTicket then
		var_43_4[#var_43_4 + 1] = var_0_21("rainbow")
	end

	if arg_43_0.affixes then
		var_0_51(var_43_4, arg_43_0.affixes, arg_43_0.affixes, arg_43_0, var_43_1)
	end

	if #var_43_4 > 0 then
		local var_43_5 = var_0_47(arg_43_0, var_0_13(arg_43_0), var_43_2)
		local var_43_6 = var_0_45

		for iter_43_1 = #var_43_6, 1, -1 do
			var_43_6[iter_43_1] = nil
		end

		for iter_43_2 = 1, #var_43_4 do
			var_43_6[iter_43_2] = var_0_23(var_43_4[iter_43_2], var_43_5)
		end

		var_43_3 = #var_43_6 == 1 and var_43_6[1] or var_43_6
	end

	var_0_6.drawArt(arg_43_0, var_43_0, var_43_3, arg_43_2, arg_43_3, arg_43_4)

	if arg_43_0.type and arg_43_0.type.googly then
		require("googly").drawLive(arg_43_0, var_0_13(arg_43_0), var_43_0, arg_43_2, arg_43_3, arg_43_4)
	end

	if arg_43_0.type and arg_43_0.type.reflect then
		var_0_6.drawReflection(arg_43_0, var_43_0, arg_43_2, arg_43_3, arg_43_4)
	end

	local var_43_7 = var_0_14(arg_43_0)

	if var_43_7 then
		local var_43_8 = var_0_23(var_0_21("shiny"), var_0_47(arg_43_0, var_43_7, var_43_2))

		var_0_6.drawArt(arg_43_0, var_43_0, var_43_8, arg_43_2, arg_43_3, arg_43_4, var_43_7)
	end

	var_0_24.sprite = nil

	if arg_43_1 and not arg_43_0.isTicket then
		local var_43_9 = var_0_13(arg_43_0)
		local var_43_10 = var_0_27(arg_43_0)

		var_0_4.drawOverlay(arg_43_0, var_43_9, var_43_10, var_43_0, arg_43_2, arg_43_3, arg_43_4)

		if arg_43_0.signature then
			var_0_3.drawOverlay(arg_43_0, var_43_9, var_43_10, var_43_0, arg_43_2, arg_43_3, arg_43_4)
		end
	end
end

function var_0_6.drawTreatedArt(arg_44_0, arg_44_1, arg_44_2, arg_44_3, arg_44_4, arg_44_5, arg_44_6, arg_44_7, arg_44_8, arg_44_9)
	local var_44_0, var_44_1 = var_0_6.treatedSource(arg_44_0, arg_44_1, arg_44_2)

	if var_44_1 then
		love.graphics.setShader(var_44_1)
	end

	love.graphics.draw(var_44_0, arg_44_3, arg_44_4, arg_44_5, arg_44_6, arg_44_7, arg_44_8, arg_44_9)

	if var_44_1 then
		love.graphics.setShader()
	end
end

function var_0_6.treatedSource(arg_45_0, arg_45_1, arg_45_2, arg_45_3, arg_45_4)
	local var_45_0 = var_0_44

	for iter_45_0 = #var_45_0, 1, -1 do
		var_45_0[iter_45_0] = nil
	end

	if arg_45_1 then
		var_0_51(var_45_0, var_0_6.affixes, arg_45_1)
	end

	if #var_45_0 == 0 then
		return arg_45_0, nil
	end

	local var_45_1 = var_0_24

	var_45_1.pointer, var_45_1.hoverT, var_45_1.sprite, var_45_1.seed, var_45_1.revealBurst = arg_45_3 or var_0_25, arg_45_4 or 0, arg_45_0, arg_45_2 or 0, 0

	local var_45_2 = var_0_45

	for iter_45_1 = #var_45_2, 1, -1 do
		var_45_2[iter_45_1] = nil
	end

	for iter_45_2 = 1, #var_45_0 do
		var_45_2[iter_45_2] = var_0_23(var_45_0[iter_45_2], var_45_1)
	end

	var_0_24.sprite = nil

	local var_45_3 = arg_45_0

	if #var_45_2 > 1 then
		local var_45_4, var_45_5, var_45_6, var_45_7 = love.graphics.getScissor()

		love.graphics.setScissor()

		var_45_3 = var_0_34(arg_45_0, var_45_2)

		if var_45_4 then
			love.graphics.setScissor(var_45_4, var_45_5, var_45_6, var_45_7)
		end
	end

	return var_45_3, var_45_2[#var_45_2]
end

local function var_0_53(arg_46_0)
	local var_46_0 = math.sin(arg_46_0 * 12.9898) * 43758.5453

	return var_46_0 - math.floor(var_46_0)
end

local var_0_54 = {
	1,
	0.66,
	0.16
}
local var_0_55 = 0.92
local var_0_56 = 0.45

local function var_0_57(arg_47_0, arg_47_1, arg_47_2)
	local var_47_0 = var_0_13(arg_47_0)
	local var_47_1 = var_47_0:getWidth()
	local var_47_2 = var_47_0:getHeight()
	local var_47_3 = var_0_6.SLOT_SIZE * 0.96 / var_47_2
	local var_47_4 = var_47_3 * var_0_6.HORIZONTAL_SCALE * var_0_29(arg_47_0) * var_0_30(arg_47_0)
	local var_47_5 = (arg_47_1 - var_47_1 / 2) * var_47_4
	local var_47_6 = (arg_47_2 - var_47_2 / 2) * var_47_4 * var_0_28(arg_47_0)

	if arg_47_0.facing == 1 then
		var_47_5, var_47_6 = -var_47_5, -var_47_6
	end

	if arg_47_0.type and arg_47_0.type.bendy then
		local var_47_7 = (arg_47_0.facing == 1 and -1 or 1) * var_47_4 / var_47_3

		var_47_5, var_47_6 = require("fishbend").point(arg_47_0, var_47_5, var_47_6, var_47_0, var_47_3, var_47_1 / 2, var_47_2 / 2, var_47_7, var_47_7 * var_0_28(arg_47_0))
	end

	return var_47_5, var_47_6
end

local function var_0_58(arg_48_0)
	local var_48_0 = arg_48_0.type and arg_48_0.type.tag

	if var_48_0 then
		return var_0_57(arg_48_0, var_48_0.x or var_48_0[1], var_48_0.y or var_48_0[2])
	end

	local var_48_1 = var_0_13(arg_48_0)
	local var_48_2 = var_0_1.spriteBounds[var_48_1] or {
		y = 0,
		x = 0,
		w = var_48_1:getWidth(),
		h = var_48_1:getHeight()
	}

	return var_0_57(arg_48_0, var_48_2.x + var_48_2.w * var_0_55, var_48_2.y + var_48_2.h * var_0_56)
end

local var_0_59 = 100
local var_0_60 = 215

function var_0_6.sharkMouth(arg_49_0)
	local var_49_0, var_49_1 = var_0_57(arg_49_0, var_0_59, var_0_60)
	local var_49_2 = arg_49_0.dragRot or 0
	local var_49_3 = math.cos(var_49_2)
	local var_49_4 = math.sin(var_49_2)
	local var_49_5 = arg_49_0.facing == 1 and 1 or -1

	return arg_49_0.x + (arg_49_0.dragDX or 0) + var_49_0 * var_49_3 - var_49_1 * var_49_4, arg_49_0.y + (arg_49_0.dragDY or 0) + var_49_0 * var_49_4 + var_49_1 * var_49_3, var_49_5 * var_49_3, var_49_5 * var_49_4
end

local var_0_61 = 6

function var_0_6.artHit(arg_50_0, arg_50_1, arg_50_2)
	if arg_50_0.isEmpty then
		return false
	end

	local var_50_0 = var_0_13(arg_50_0)
	local var_50_1 = var_0_1.spriteBounds[var_50_0]
	local var_50_2 = var_50_1 and var_50_1.mask

	if not var_50_2 then
		return false
	end

	local var_50_3 = var_0_28(arg_50_0)

	if math.abs(var_50_3) < 0.2 then
		return false
	end

	local var_50_4 = var_50_0:getWidth()
	local var_50_5 = var_50_0:getHeight()
	local var_50_6 = var_0_6.SLOT_SIZE * 0.96 / var_50_5 * var_0_6.HORIZONTAL_SCALE * var_0_29(arg_50_0) * var_0_30(arg_50_0)

	if arg_50_0.facing == 1 then
		arg_50_1, arg_50_2 = -arg_50_1, -arg_50_2
	end

	local var_50_7 = arg_50_1 / var_50_6 + var_50_4 / 2
	local var_50_8 = arg_50_2 / (var_50_6 * var_50_3) + var_50_5 / 2
	local var_50_9 = math.ceil(var_0_61 / var_50_6 / var_50_2.cell)
	local var_50_10 = math.floor(var_50_7 / var_50_2.cell)
	local var_50_11 = math.floor(var_50_8 / var_50_2.cell)

	for iter_50_0 = math.max(0, var_50_11 - var_50_9), math.min(var_50_2.h - 1, var_50_11 + var_50_9) do
		for iter_50_1 = math.max(0, var_50_10 - var_50_9), math.min(var_50_2.w - 1, var_50_10 + var_50_9) do
			if var_50_2.bits:byte(iter_50_0 * var_50_2.w + iter_50_1 + 1) == 1 then
				return true
			end
		end
	end

	return false
end

function var_0_6.artLocal(arg_51_0, arg_51_1, arg_51_2)
	local var_51_0 = var_0_13(arg_51_0)
	local var_51_1 = var_0_6.SLOT_SIZE * 0.96 / var_51_0:getHeight() * var_0_6.HORIZONTAL_SCALE * var_0_29(arg_51_0) * var_0_30(arg_51_0)
	local var_51_2 = (arg_51_1 - var_51_0:getWidth() / 2) * var_51_1
	local var_51_3 = (arg_51_2 - var_51_0:getHeight() / 2) * var_51_1

	if arg_51_0.facing == 1 then
		return -var_51_2, -var_51_3
	end

	return var_51_2, var_51_3
end

function var_0_6.artHalf(arg_52_0)
	local var_52_0 = var_0_13(arg_52_0)
	local var_52_1 = var_52_0:getWidth()
	local var_52_2 = var_52_0:getHeight()
	local var_52_3 = var_0_1.spriteBounds[var_52_0] or {
		y = 0,
		x = 0,
		w = var_52_1,
		h = var_52_2
	}
	local var_52_4 = var_0_6.SLOT_SIZE * 0.96 / var_52_2 * var_0_6.HORIZONTAL_SCALE * var_0_29(arg_52_0) * var_0_30(arg_52_0)
	local var_52_5 = var_52_1 / 2
	local var_52_6 = var_52_2 / 2

	return math.max(var_52_5 - var_52_3.x, var_52_3.x + var_52_3.w - var_52_5) * var_52_4, math.max(var_52_6 - var_52_3.y, var_52_3.y + var_52_3.h - var_52_6) * var_52_4
end

function var_0_6.stepFlip(arg_53_0, arg_53_1)
	if not arg_53_0.flipping then
		return false
	end

	arg_53_0.flipT = arg_53_0.flipT + arg_53_1 * 3.5

	local var_53_0 = false

	if arg_53_0.flipT >= 0.5 and not arg_53_0.midSwap then
		arg_53_0.midSwap, var_53_0 = true, true

		var_0_1.playSfx(var_0_1.sounds.fishPlop, true, 0.15)

		arg_53_0.showHalo = not arg_53_0.showHalo
	end

	if arg_53_0.flipT >= 1 then
		arg_53_0.flipT, arg_53_0.flipping, arg_53_0.midSwap = 1, false
		arg_53_0.flipSign = -(arg_53_0.flipSign or 1)
	end

	return var_53_0
end

local var_0_62 = {
	OUT_D = 6.5,
	OUT_K = 140,
	IN_D = 12,
	IN_K = 360,
	MIN = 0.82,
	CHILL_AT = 0.3,
	STRETCH = 0.022,
	MAX_STRETCH = 0.2
}

function var_0_6.stepPuff(arg_54_0, arg_54_1, arg_54_2)
	if arg_54_0.type and arg_54_0.type.heldSprite then
		arg_54_0.heldArt = arg_54_2 and true or nil
	end

	if not arg_54_0.type or not arg_54_0.type.puff then
		return
	end

	arg_54_2 = arg_54_2 and true or false

	if arg_54_2 ~= (arg_54_0.puffHeld or false) then
		arg_54_0.puffHeld = arg_54_2

		if arg_54_2 then
			var_0_1.playVoice(var_0_1.sounds.sweetSpot, var_0_0.rand(0.7, 0.8), 0.7)
		else
			var_0_1.playVoice(var_0_1.sounds.megaWhoosh, var_0_0.rand(2.3, 2.6), 0.22)
		end
	end

	local var_54_0 = arg_54_0.puffS or 0
	local var_54_1 = arg_54_0.puffV or 0

	if arg_54_2 then
		arg_54_0.puffArt = true
	elseif var_54_0 < var_0_62.CHILL_AT then
		arg_54_0.puffArt = nil
	end

	if not arg_54_2 and var_54_0 == 0 and var_54_1 == 0 then
		return
	end

	local var_54_2 = var_0_62.OUT_K
	local var_54_3 = var_0_62.OUT_D

	if arg_54_2 then
		var_54_2, var_54_3 = var_0_62.IN_K, var_0_62.IN_D
	end

	local var_54_4 = var_54_1 + ((arg_54_2 and 1 or 0) - var_54_0) * var_54_2 * arg_54_1 - var_54_1 * var_54_3 * arg_54_1
	local var_54_5 = var_54_0 + var_54_4 * arg_54_1

	if not arg_54_2 and math.abs(var_54_5) < 0.002 and math.abs(var_54_4) < 0.02 then
		var_54_5, var_54_4 = 0, 0
	end

	arg_54_0.puffS, arg_54_0.puffV = var_54_5, var_54_4
end

local function var_0_63(arg_55_0)
	local var_55_0 = arg_55_0.puffS

	if not var_55_0 or var_55_0 == 0 then
		return nil
	end

	local var_55_1 = math.max(var_0_62.MIN, 1 + (arg_55_0.type.puff - 1) * var_55_0)
	local var_55_2 = var_0_0.clamp((arg_55_0.puffV or 0) * var_0_62.STRETCH, -var_0_62.MAX_STRETCH, var_0_62.MAX_STRETCH)

	return var_55_1 * (1 - var_55_2), var_55_1 * (1 + var_55_2)
end

function var_0_6.applyPuff(arg_56_0)
	local var_56_0, var_56_1 = var_0_63(arg_56_0)

	if not var_56_0 then
		return
	end

	local var_56_2 = arg_56_0.grabLX or 0
	local var_56_3 = arg_56_0.grabLY or 0

	love.graphics.translate(var_56_2, var_56_3)
	love.graphics.scale(var_56_0, var_56_1)
	love.graphics.translate(-var_56_2, -var_56_3)
end

function var_0_6.drawSlot(arg_57_0)
	if arg_57_0.isEmpty then
		return
	end

	local var_57_0 = arg_57_0.atSlotTime or 0
	local var_57_1 = 1 - (1 - var_0_0.clamp(var_57_0 / 0.22, 0, 1))^3
	local var_57_2 = arg_57_0.tiltT or 0
	local var_57_3 = ((arg_57_0.tiltPointerX or 0.5) - 0.5) * 2
	local var_57_4 = ((arg_57_0.tiltPointerY or 0.5) - 0.5) * 2

	love.graphics.push()
	love.graphics.translate(arg_57_0.x + (arg_57_0.dragDX or 0), arg_57_0.y + (arg_57_0.dragDY or 0))

	local var_57_5 = arg_57_0.shiver

	if var_57_5 then
		love.graphics.translate(var_57_5[1], var_57_5[2])
		love.graphics.rotate(var_57_5[3])
	end

	if var_57_2 > 0.001 then
		var_0_6.drawShadow(arg_57_0, var_57_1, var_57_3, var_57_4, var_57_2)
	end

	if arg_57_0.dragRot then
		love.graphics.rotate(arg_57_0.dragRot)
	end

	var_0_6.applyPuff(arg_57_0)

	if var_57_2 > 0.001 or (arg_57_0.holdT or 0) > 0 then
		local var_57_6 = 1 + var_57_2 * 0.08 + (arg_57_0.holdT or 0) * 0.06

		love.graphics.scale(var_57_6, var_57_6)
	end

	love.graphics.scale(var_57_1, var_57_1)

	local var_57_7 = arg_57_0.recoil or 0

	if var_57_7 > 0.001 then
		love.graphics.rotate((arg_57_0.recoilAngle or 0) * var_57_7)

		local var_57_8 = 1 - var_57_7 * 0.11

		love.graphics.scale(var_57_8, var_57_8)
	end

	local var_57_9 = var_0_28(arg_57_0)
	local var_57_10 = var_0_27(arg_57_0)
	local var_57_11 = var_0_6.HORIZONTAL_SCALE * var_0_29(arg_57_0) * var_0_30(arg_57_0)

	love.graphics.push()
	love.graphics.rotate(var_57_10)
	love.graphics.scale(var_57_11, var_57_11)
	love.graphics.scale(1, var_57_9)

	local var_57_12 = 0
	local var_57_13 = 0

	if var_57_2 > 0.001 then
		local var_57_14 = -var_57_10 - (arg_57_0.dragRot or 0)
		local var_57_15 = math.cos(var_57_14)
		local var_57_16 = math.sin(var_57_14)

		var_57_12 = var_57_3 * var_57_15 - var_57_4 * var_57_16
		var_57_13 = var_57_3 * var_57_16 + var_57_4 * var_57_15
	end

	if arg_57_0.faceDown then
		var_0_6.drawFaceDown(arg_57_0, nil, var_57_2, var_57_12, var_57_13)
	else
		var_0_52(arg_57_0, arg_57_0.showHalo, var_57_2, var_57_12, var_57_13)
	end

	love.graphics.pop()

	local var_57_17 = arg_57_0.affixes

	if var_57_17 and (var_57_17.golden or var_57_17.shiny or var_57_17.pearlescent) and not arg_57_0.faceDown then
		local var_57_18 = var_57_17.golden and var_0_54 or nil
		local var_57_19 = var_0_6.SLOT_SIZE * var_0_6.HORIZONTAL_SCALE * 0.5
		local var_57_20 = love.timer.getTime()
		local var_57_21 = (arg_57_0.seed or 0) % 100000

		for iter_57_0 = 1, 6 do
			local var_57_22 = var_0_53(var_57_21 * 0.017 + iter_57_0 * 12.9898) * 6.28318
			local var_57_23 = 0.58 + 0.34 * var_0_53(var_57_21 * 0.031 + iter_57_0 * 31.7)
			local var_57_24 = 0.5 + 0.5 * math.sin(var_57_20 * 3.4 + var_0_53(var_57_21 * 0.047 + iter_57_0 * 57.1) * 6.28318)

			var_0_0.sparkle(math.cos(var_57_22) * var_57_19 * var_57_23, math.sin(var_57_22) * var_57_19 * var_57_23, 2 + var_57_24 * 4, (0.25 + var_57_24 * 0.6) * var_57_1, var_57_18)
		end
	end

	if arg_57_0.priceTag and not arg_57_0.faceDown then
		local var_57_25, var_57_26 = var_0_58(arg_57_0)

		require("pricetag").drawOnFish(arg_57_0, var_57_2, var_57_3, var_57_4, var_57_25, var_57_26)
	end

	love.graphics.pop()
end

local var_0_64

local function var_0_65()
	var_0_64 = var_0_64 or require("upgrades")

	return var_0_64
end

local function var_0_66(arg_59_0, arg_59_1)
	local var_59_0 = arg_59_0.vBase
	local var_59_1 = arg_59_0.affixes or {}

	for iter_59_0 = 1, math.min(arg_59_1.affixes or 0, #var_59_1) do
		var_59_0 = math.floor(var_59_0 * var_0_6.affixMult(var_59_1[iter_59_0]) + 0.5)
	end

	if arg_59_0.signature and arg_59_1.signature then
		var_59_0 = var_59_0 + arg_59_0.signature.value
	end

	return var_59_0
end

function var_0_6.runningValue(arg_60_0, arg_60_1)
	if not arg_60_0.vBase then
		return arg_60_0.value or 0
	end

	local var_60_0 = var_0_66(arg_60_0, arg_60_1)
	local var_60_1 = arg_60_0.stickers or {}
	local var_60_2 = var_60_0

	for iter_60_0 = 1, math.min(arg_60_1.stickers or 0, #var_60_1) do
		var_60_0 = var_60_0 + var_0_4.worth(var_60_1[iter_60_0], var_60_2)
	end

	local var_60_3 = var_0_0.roundValue(var_60_0)

	if arg_60_0.doubleRoll == "hit" then
		var_60_3 = var_0_0.roundValue(var_60_3 * var_0_65().JACKPOT_MULT)
	end

	if arg_60_0.doubleRoll == "lost" then
		var_60_3 = 0
	end

	return var_60_3
end

function var_0_6.stickerWorth(arg_61_0, arg_61_1)
	if not arg_61_0.vBase then
		return 0
	end

	return var_0_4.worth(arg_61_1, var_0_66(arg_61_0, {
		signature = true,
		affixes = arg_61_0.affixes and #arg_61_0.affixes or 0
	}))
end

function var_0_6.fullValue(arg_62_0)
	return var_0_6.runningValue(arg_62_0, {
		signature = true,
		affixes = arg_62_0.affixes and #arg_62_0.affixes or 0,
		stickers = arg_62_0.stickers and #arg_62_0.stickers or 0
	})
end

local var_0_67 = {}

function var_0_6.revealedValue(arg_63_0, arg_63_1)
	local var_63_0 = var_0_67

	var_63_0.affixes, var_63_0.stickers, var_63_0.signature = 0, 0, false

	if arg_63_0.revealStaging and not arg_63_0.revealAnchor then
		return var_0_6.runningValue(arg_63_0, var_63_0)
	end

	if not arg_63_0.revealAnchor or not arg_63_0.reveals then
		return var_0_6.fullValue(arg_63_0)
	end

	for iter_63_0, iter_63_1 in ipairs(arg_63_0.reveals) do
		if arg_63_1 < arg_63_0.revealAnchor + var_0_6.beatDelay(iter_63_0) then
			break
		end

		if iter_63_1.kind == "affix" then
			var_63_0.affixes = var_63_0.affixes + 1
		elseif iter_63_1.kind == "sticker_name" then
			var_63_0.stickers = var_63_0.stickers + 1
		elseif iter_63_1.kind == "signer_name" then
			var_63_0.signature = true
		end
	end

	return var_0_6.runningValue(arg_63_0, var_63_0)
end

function var_0_6.isDoubled(arg_64_0, arg_64_1)
	if arg_64_0.doubled then
		return true
	end

	if not arg_64_0.vBase or arg_64_0.vBase <= 0 or arg_64_0.isEmpty or arg_64_0.isTicket then
		return false
	end

	arg_64_0.doubled = var_0_6.revealedValue(arg_64_0, arg_64_1) >= arg_64_0.vBase * 2 or nil

	return arg_64_0.doubled == true
end

function var_0_6.revealsDone(arg_65_0, arg_65_1)
	if not arg_65_0.reveals or #arg_65_0.reveals == 0 then
		return true
	end

	if not arg_65_0.revealAnchor then
		return false
	end

	return arg_65_1 >= arg_65_0.revealAnchor + var_0_6.REVEAL_INITIAL_DELAY + (#arg_65_0.reveals - 1) * var_0_6.REVEAL_STAGGER + var_0_6.REVEAL_DUR
end

local function var_0_68(arg_66_0, arg_66_1, arg_66_2)
	if not arg_66_0.revealAnchor then
		return not arg_66_0.revealStaging
	end

	return true
end

function var_0_6.affixRevealed(arg_67_0, arg_67_1, arg_67_2)
	if not arg_67_0.affixes then
		return false
	end

	arg_67_2 = arg_67_2 or var_0_5.now()

	for iter_67_0, iter_67_1 in ipairs(arg_67_0.affixes) do
		if iter_67_1.id == arg_67_1 then
			return var_0_68(arg_67_0, iter_67_0 - 1, arg_67_2)
		end
	end

	return false
end

return var_0_6
