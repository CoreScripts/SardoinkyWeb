local var_0_0 = require("resources")
local var_0_1 = require("util")
local var_0_2 = require("typewriter")
local var_0_3 = require("tentacle")
local var_0_4 = require("i18n").t
local var_0_5 = {}
local var_0_6 = {
	black = 8.8,
	eye = 11,
	talk = 0.9,
	heart = 9.8
}
local var_0_7 = {
	{
		0.4,
		"slime",
		vol = 0.6,
		pitch = 0.85
	},
	{
		1.6,
		"woodBoard",
		vol = 0.9,
		pitch = 0.85
	},
	{
		2.1,
		"slime",
		vol = 0.5,
		pitch = 1
	},
	{
		2.6,
		"knifeSharpA",
		vol = 0.8,
		pitch = 0.9
	},
	{
		3.7,
		"knifeSharpC",
		vol = 0.85,
		pitch = 0.85
	},
	{
		4.78,
		"boardChop",
		vol = 1,
		pitch = 0.85
	},
	{
		5.9,
		"tearingSkin",
		vol = 0.8,
		pitch = 0.9
	},
	{
		7,
		"boardScrape",
		vol = 0.7,
		pitch = 0.9
	},
	{
		7.3,
		"canContents",
		vol = 0.6,
		pitch = 0.9
	},
	{
		9,
		"slime",
		vol = 0.65,
		pitch = 0.75
	},
	{
		9.6,
		"sloppyCut",
		vol = 0.8,
		pitch = 0.8
	},
	{
		10.6,
		"canLid",
		vol = 1,
		pitch = 0.9
	},
	{
		11.1,
		"tinSeat",
		vol = 0.9,
		pitch = 0.75
	},
	{
		14.2,
		"prime",
		gap = 0.19,
		n = 10
	},
	{
		16.6,
		"peel",
		ease = 1.6,
		dur = 1.3
	},
	rest = 0
}
local var_0_8 = {
	canned = var_0_7,
	eaten = {
		{
			0.5,
			"monsterRoar",
			vol = 1,
			pitch = 1
		},
		{
			0.5,
			"subDrop",
			vol = 0.7,
			pitch = 0.9
		},
		{
			2.7,
			"shrimp",
			pitch = 1.4,
			n = 9
		},
		{
			3.4,
			"tearingSkin",
			vol = 1,
			pitch = 0.85
		},
		{
			4.7,
			"monsterRoar",
			vol = 1,
			pitch = 0.82
		},
		rest = 3
	}
}

var_0_5.QUAKE = {
	EASE = 1.5,
	k = 0,
	acc = 0,
	on = false,
	VOICE = 0.2,
	LIGHT = 0.22,
	RUMBLE = 0.25,
	LAST_HOLD = 0.9,
	LOUD = 0.6,
	FISH = 0.12,
	BOOM = 0.45,
	G = 1300,
	SHAKE = {
		0.6,
		14
	},
	RATE = {
		1,
		24
	},
	ROCK = {
		16,
		52
	},
	FISH_W = {
		120,
		190
	},
	WARM = {
		1,
		0.88,
		0.7
	},
	RED = {
		1,
		0.16,
		0.12
	},
	FONT = {
		"small",
		"small",
		"med",
		"med",
		"med",
		"med",
		"header"
	},
	fall = {},
	ink = {
		1,
		1,
		1
	}
}

local var_0_9 = 0.085
local var_0_10 = 0.3
local var_0_11 = "assets/sprites/ui/sarduun_tentacle.png"
local var_0_12 = {
	{
		delay = 0.6,
		thick = 1,
		ph = 0,
		pts = {
			{
				-0.3,
				0.66
			},
			{
				-0.04,
				0.79
			},
			{
				0.03,
				0.87
			},
			{
				0.09,
				0.935
			},
			{
				0.16,
				0.95
			},
			{
				0.22,
				0.985
			},
			{
				0.27,
				1.04
			},
			{
				0.3,
				1.12
			}
		}
	},
	{
		delay = 2.2,
		thick = 0.9,
		ph = 1.3,
		pts = {
			{
				1.25,
				0.26
			},
			{
				1.02,
				0.14
			},
			{
				0.96,
				0.095
			},
			{
				0.9,
				0.065
			},
			{
				0.82,
				0.055
			},
			{
				0.7,
				0.045
			},
			{
				0.62,
				0.025
			},
			{
				0.57,
				-0.02
			},
			{
				0.53,
				-0.1
			}
		}
	},
	{
		delay = 3.8,
		thick = 1.1,
		ph = 2.1,
		pts = {
			{
				0.32,
				-0.32
			},
			{
				0.24,
				-0.02
			},
			{
				0.18,
				0.08
			},
			{
				0.155,
				0.17
			},
			{
				0.135,
				0.25
			},
			{
				0.095,
				0.31
			},
			{
				0.04,
				0.36
			},
			{
				-0.02,
				0.42
			},
			{
				-0.09,
				0.5
			}
		}
	},
	{
		delay = 5.4,
		thick = 1,
		ph = 3.4,
		pts = {
			{
				0.7,
				1.36
			},
			{
				0.75,
				1.05
			},
			{
				0.78,
				0.94
			},
			{
				0.83,
				0.895
			},
			{
				0.89,
				0.85
			},
			{
				0.94,
				0.74
			},
			{
				0.975,
				0.6
			},
			{
				1.01,
				0.47
			},
			{
				1.06,
				0.36
			}
		}
	}
}
local var_0_13 = {
	0.5,
	0.47
}
local var_0_14 = 2.4
local var_0_15 = 0.5
local var_0_16 = 1
local var_0_17 = 200
local var_0_18 = 14
local var_0_19 = 8
local var_0_20 = 300
local var_0_21 = 210
local var_0_22 = 0.4
local var_0_23 = 330
local var_0_24 = 96
local var_0_25 = 112
local var_0_26 = 210
local var_0_27 = 80
local var_0_28 = {
	-0,
	-0.37
}
local var_0_29 = 760
local var_0_30 = 0.3
local var_0_31 = 0.28
local var_0_32 = {
	3,
	7
}
local var_0_33 = 0.1
local var_0_34 = 0.2
local var_0_35 = 40
local var_0_36 = 420
local var_0_37 = 6
local var_0_38 = 1.15
local var_0_39 = 0.7
local var_0_40 = 280
local var_0_41 = {
	reach = 24,
	ease = 3
}
local var_0_42 = 0.8
local var_0_43 = 12
local var_0_44 = 0.65
local var_0_45 = {
	0.45,
	1,
	0.86
}
local var_0_46 = 1.2
local var_0_47 = 12
local var_0_48 = 24
local var_0_49 = 9
local var_0_50 = 4
local var_0_51 = 0.08
local var_0_52 = 0.35
local var_0_53 = {
	0.08,
	0.85
}
local var_0_54 = {
	0.8,
	1
}
local var_0_55 = 2.5
local var_0_56 = {
	ROT_K = 90,
	dark = 1.6,
	FALL_G = 5000,
	MAX_THROW = 2500,
	AIR_DAMP = 0.4,
	FLOAT_LIFE = 2.6,
	HOME = 14,
	CLICK_T = 0.3,
	CLICK_PX = 6,
	ROT_D = 5,
	PAD_THROW = {
		420,
		-700
	},
	GOLD = {
		1,
		0.86,
		0.3
	}
}
local var_0_57 = 16
local var_0_58 = 1.3
local var_0_59 = 900
local var_0_60 = 0.7
local var_0_61 = 0.8
local var_0_62 = {
	"sarduun.line1",
	"sarduun.line2",
	"sarduun.line3",
	"sarduun.line4",
	{
		line = "sarduun.ask",
		choices = {
			{
				"sarduun.re_a",
				"sarduun.ans_a"
			},
			{
				"sarduun.re_b",
				"sarduun.ans_b"
			}
		}
	},
	"sarduun.line5",
	{
		quake = true,
		line = "sarduun.rage1"
	},
	"sarduun.rage2",
	"sarduun.rage3",
	"sarduun.rage4",
	"sarduun.rage5",
	"sarduun.rage6",
	"sarduun.rage7"
}
local var_0_63 = 230
local var_0_64 = 10
local var_0_65 = 6
local var_0_66 = 40
local var_0_67 = {
	ellipsisDot = 0.3,
	pauseMark = 0.45,
	ellipsisEnd = 0.7,
	speed = 30
}
local var_0_68 = 0.18
local var_0_69 = 170
local var_0_70 = 8
local var_0_71 = 12
local var_0_72 = 6
local var_0_73 = 0.2
local var_0_74 = 0.07
local var_0_75 = 40
local var_0_76 = 0.4
local var_0_77 = 0.34
local var_0_78 = 0.5
local var_0_79 = 0.04
local var_0_80 = 3
local var_0_81 = 0.32
local var_0_82 = 0.26
local var_0_83 = false
local var_0_84 = false
local var_0_85 = 0
local var_0_86 = 0
local var_0_87 = false
local var_0_88 = 0
local var_0_89 = 0
local var_0_90
local var_0_91 = {}
local var_0_92
local var_0_93
local var_0_94
local var_0_95
local var_0_96
local var_0_97
local var_0_98 = false
local var_0_99 = 0
local var_0_100 = {}
local var_0_101 = 0
local var_0_102 = false
local var_0_103 = false
local var_0_104 = 0
local var_0_105 = {}
local var_0_106 = 0
local var_0_107 = 0
local var_0_108 = {}
local var_0_109 = {}

for iter_0_0 = 1, #var_0_12 do
	var_0_108[iter_0_0], var_0_109[iter_0_0] = 0, var_0_3.newPath()
end

local var_0_110
local var_0_111
local var_0_112
local var_0_113
local var_0_114
local var_0_115
local var_0_116
local var_0_117
local var_0_118 = {}
local var_0_119 = {}
local var_0_120 = false
local var_0_121
local var_0_122
local var_0_123 = false
local var_0_124 = false

function var_0_5.reset()
	local var_1_0 = var_0_83

	var_0_124 = false

	var_0_0.sounds.heartbeat:stop()

	var_0_83, var_0_84, var_0_85, var_0_101, var_0_102 = false, false, 0, 0, false
	var_0_86, var_0_87, var_0_88, var_0_89, var_0_90, var_0_91 = 0, false, 0, 0, nil, {}
	var_0_95, var_0_96, var_0_97 = nil

	if var_0_98 then
		var_0_0.sounds.caveRumble:stop()
	end

	var_0_98, var_0_99 = false, 0

	var_0_56.dragOff()

	var_0_100 = {}

	require("shrimpending").reset()

	local var_1_1 = var_0_5.SMOKE

	var_1_1.lastX, var_1_1.flowX, var_1_1.flowY, var_1_1.flowVX, var_1_1.flowVY, var_1_1.stir = nil, 0, 0, 0, 0, 0
	var_0_103, var_0_104, var_0_105 = false, 0, {}
	var_0_41.x, var_0_41.y = nil
	var_0_106, var_0_107 = 0, 0

	for iter_1_0 = 1, #var_0_12 do
		var_0_108[iter_1_0] = 0
	end

	var_0_110, var_0_111, var_0_113, var_0_114 = nil, nil, nil, 0

	var_0_112:open("")

	var_0_112.font, var_0_112.width = "small", var_0_67.width
	var_0_115, var_0_116, var_0_117, var_0_119 = nil, nil, nil, {}
	var_0_118 = {}

	local var_1_2 = var_0_123

	var_0_120, var_0_123 = false, false
	var_0_121, var_0_122 = nil
	var_0_5.QUAKE.from, var_0_5.QUAKE.k, var_0_5.QUAKE.on, var_0_5.QUAKE.fall = nil, 0, false, {}

	require("camera").holdBars(false)

	if var_1_0 and not var_1_2 then
		local var_1_3 = var_0_0.music and var_0_0.music.bgm

		if var_1_3 then
			var_1_3:setVolume((require("prefs").get("musicVolume") or 1) * var_0_0.musicFade())
			var_1_3:play()
		end
	end
end

function var_0_5.suspend()
	var_0_0.sounds.heartbeat:stop()

	var_0_102 = false

	if var_0_98 then
		var_0_0.sounds.caveRumble:stop()
	end

	var_0_98, var_0_99 = false, 0

	var_0_56.dragOff()
	require("shrimpending").suspend()

	var_0_100.held, var_0_100.pinX = nil
	var_0_124 = var_0_83
end

function var_0_5.finished()
	return var_0_123
end

function var_0_5.soldFor()
	return var_0_100.price or 0
end

function var_0_5.showing()
	return var_0_83
end

function var_0_5.held()
	return var_0_100.held == true
end

var_0_5.CRACK = {
	GLOW_A = 0.35,
	FRAMES = 4,
	COLS = 4
}

function var_0_5.swingBody()
	if var_0_100.held and var_0_100.pinX and var_0_94 then
		return var_0_100, var_0_94
	end

	return nil
end

var_0_5.SMOKE = {
	FLOW_DAMP = 5,
	turn = 0,
	stir = 0,
	seed = 0,
	clock = 0,
	flowVY = 0,
	flowVX = 0,
	flowY = 0,
	flowX = 0,
	STIR_SPEED = 3,
	STIR_DECAY = 1.2,
	STIR_AT = 1400,
	SPIN_FOLLOW = 2.5,
	speed = 1,
	FLOW_SPRING = 38,
	FLOW_MAX = 0.55,
	FLOW_K = 0.0006,
	murk = 0.42,
	wisp = {
		0.98,
		0.62,
		0.66
	}
}

function var_0_5.SMOKE.step(arg_8_0, arg_8_1, arg_8_2, arg_8_3, arg_8_4)
	local var_8_0 = 0
	local var_8_1 = 0

	if arg_8_0.lastX and arg_8_1 > 0 then
		var_8_0, var_8_1 = (arg_8_2 - arg_8_0.lastX) / arg_8_1, (arg_8_3 - arg_8_0.lastY) / arg_8_1
	end

	arg_8_0.lastX, arg_8_0.lastY = arg_8_2, arg_8_3

	local var_8_2 = math.cos(-arg_8_4)
	local var_8_3 = math.sin(-arg_8_4)
	local var_8_4 = -(var_8_0 * var_8_2 - var_8_1 * var_8_3) * arg_8_0.FLOW_K
	local var_8_5 = -(var_8_0 * var_8_3 + var_8_1 * var_8_2) * arg_8_0.FLOW_K
	local var_8_6 = math.sqrt(var_8_4 * var_8_4 + var_8_5 * var_8_5)

	if var_8_6 > arg_8_0.FLOW_MAX then
		var_8_4, var_8_5 = var_8_4 / var_8_6 * arg_8_0.FLOW_MAX, var_8_5 / var_8_6 * arg_8_0.FLOW_MAX
	end

	arg_8_0.flowVX = arg_8_0.flowVX + ((var_8_4 - arg_8_0.flowX) * arg_8_0.FLOW_SPRING - arg_8_0.flowVX * arg_8_0.FLOW_DAMP) * arg_8_1
	arg_8_0.flowVY = arg_8_0.flowVY + ((var_8_5 - arg_8_0.flowY) * arg_8_0.FLOW_SPRING - arg_8_0.flowVY * arg_8_0.FLOW_DAMP) * arg_8_1
	arg_8_0.flowX, arg_8_0.flowY = arg_8_0.flowX + arg_8_0.flowVX * arg_8_1, arg_8_0.flowY + arg_8_0.flowVY * arg_8_1
	arg_8_0.turn = arg_8_0.turn + (arg_8_4 - arg_8_0.turn) * math.min(1, arg_8_1 * arg_8_0.SPIN_FOLLOW)

	local var_8_7 = math.sqrt(var_8_0 * var_8_0 + var_8_1 * var_8_1)

	arg_8_0.stir = math.max(arg_8_0.stir * math.exp(-arg_8_1 * arg_8_0.STIR_DECAY), math.min(1, var_8_7 / arg_8_0.STIR_AT))
	arg_8_0.clock = arg_8_0.clock + arg_8_1 * arg_8_0.speed * (1 + arg_8_0.stir * arg_8_0.STIR_SPEED)
end

local function var_0_125()
	var_0_91 = {}

	if not var_0_92 then
		return
	end

	for iter_9_0 = 1, var_0_57 do
		local var_9_0 = iter_9_0 / var_0_57 * math.pi * 2 + love.math.random() * 0.4
		local var_9_1 = 260 + love.math.random() * 340
		local var_9_2 = var_0_94 * (0.18 + love.math.random() * 0.2)
		local var_9_3 = {}

		for iter_9_1 = 1, 3 do
			local var_9_4 = iter_9_1 / 3 * math.pi * 2 + love.math.random() * 0.9

			var_9_3[#var_9_3 + 1], var_9_3[#var_9_3 + 2] = math.cos(var_9_4) * var_9_2, math.sin(var_9_4) * var_9_2
		end

		var_0_91[iter_9_0] = {
			x = var_0_92 + math.cos(var_9_0) * var_0_94 * 0.5,
			y = var_0_93 + math.sin(var_9_0) * var_0_94 * 0.5,
			vx = math.cos(var_9_0) * var_9_1,
			vy = math.sin(var_9_0) * var_9_1 - 220,
			rot = love.math.random() * 6.28,
			vr = (love.math.random() - 0.5) * 14,
			pts = var_9_3,
			shade = 0.55 + love.math.random() * 0.45,
			life = var_0_58
		}
	end
end

local function var_0_126()
	return math.min(1, var_0_86 / (var_0_43 - 1))
end

local function var_0_127()
	if var_0_87 or var_0_100.falling or var_0_100.soldT then
		return
	end

	var_0_86 = var_0_86 + 1

	local var_11_0 = var_0_0.sounds

	if var_0_86 >= var_0_43 then
		var_0_87, var_0_90 = true, 0

		require("achievements").emit({
			type = "sarduun_whole"
		})

		var_0_88, var_0_89 = var_0_48, 0

		var_0_0.playVoice(var_11_0.pearlBreak, 0.7, 1)
		var_0_0.playVoice(var_11_0.pearlKnock, 0.5, 0.9)
		var_0_0.playVoice(var_11_0.subDrop, 1, 1)
		var_0_125()
	else
		local var_11_1 = var_0_126()

		var_0_88, var_0_89 = var_0_46 + (var_0_47 - var_0_46) * var_11_1 * var_11_1, 0

		var_0_0.playVoice(var_11_0.pearlKnock, 0.8 - var_11_1 * 0.2, 0.5 + var_11_1 * 0.4)
		var_0_0.playVoice(var_11_0.pearlCrack, 0.95 - var_11_1 * 0.25, 0.4 + var_11_1 * 0.5)

		if var_11_1 >= var_0_52 then
			var_0_0.playVoice(var_11_0.stoneGrind, 0.55 + love.math.random() * 0.15, 0.25 + var_11_1 * 0.4)
		end
	end
end

local function var_0_128(arg_12_0)
	local var_12_0 = var_0_0.sounds.caveRumble

	if not var_12_0 then
		return
	end

	local var_12_1 = var_0_126()
	local var_12_2

	if var_0_100.soldT and var_0_100.soldT >= var_0_56.dark then
		if var_0_98 then
			var_12_0:stop()
		end

		var_0_98, var_0_99 = false, 0

		return
	end

	if var_0_87 then
		var_12_2 = var_0_53[2]

		if var_0_85 >= var_0_6.black and not var_0_5.QUAKE.on then
			if var_0_98 then
				var_12_0:stop()
			end

			var_0_98, var_0_99 = false, 0

			return
		end

		if var_0_5.QUAKE.on then
			var_12_2 = var_12_2 * (var_0_5.QUAKE.RUMBLE + (1 - var_0_5.QUAKE.RUMBLE) * var_0_5.QUAKE.k)
		end
	else
		var_12_2 = var_0_53[1] + (var_0_53[2] - var_0_53[1]) * var_12_1
	end

	var_0_99 = var_0_99 + (var_12_2 - var_0_99) * math.min(1, arg_12_0 * var_0_55)

	if var_0_87 and var_12_2 <= 0 and var_0_99 < 0.003 then
		if var_0_98 then
			var_12_0:stop()
		end

		var_0_98 = false

		return
	end

	if not var_0_98 then
		var_0_98 = true

		var_0_0.playSfx(var_12_0, false, 0)
	end

	var_12_0:setPitch(var_0_54[1] + (var_0_54[2] - var_0_54[1]) * var_12_1)
	var_12_0:setVolume(var_0_0.sfxMuted and 0 or (require("prefs").get("sfxVolume") or 1) * var_0_99)
end

local function var_0_129(arg_13_0, arg_13_1)
	if var_0_87 or var_0_100.falling or var_0_100.soldT or not var_0_97 then
		return false
	end

	local var_13_0 = arg_13_0 - var_0_95
	local var_13_1 = arg_13_1 - var_0_96

	return var_13_0 * var_13_0 + var_13_1 * var_13_1 <= (var_0_97 * 1.05)^2
end

function var_0_5.quake()
	if not var_0_83 then
		return 0, 0
	end

	local var_14_0 = var_0_88 * math.exp(-var_0_89 * var_0_49)

	if not var_0_87 and not var_0_100.soldT then
		var_14_0 = var_14_0 + var_0_50 * var_0_126()^2
	end

	if var_14_0 < 0.05 then
		return 0, 0
	end

	local var_14_1 = love.timer.getTime()

	return math.sin(var_14_1 * 53) * var_14_0, math.sin(var_14_1 * 67 + 1.3) * var_14_0
end

function var_0_5.drawPearl(arg_15_0, arg_15_1, arg_15_2, arg_15_3, arg_15_4, arg_15_5)
	local var_15_0 = math.min(love.timer.getDelta(), 0.1)
	local var_15_1 = arg_15_2 * var_0_44 / 2

	var_0_100.restX, var_0_100.restY, var_0_100.zx, var_0_100.zy = arg_15_0, arg_15_1, arg_15_3, arg_15_4
	arg_15_0, arg_15_1, var_0_100.zoom = arg_15_0 + (var_0_100.dx or 0), arg_15_1 + (var_0_100.dy or 0), arg_15_5
	var_0_92, var_0_93, var_0_94 = arg_15_0, arg_15_1, var_15_1
	var_0_95, var_0_96, var_0_97 = arg_15_3 + (arg_15_0 - arg_15_3) * arg_15_5, arg_15_4 + (arg_15_1 - arg_15_4) * arg_15_5, var_15_1 * arg_15_5

	if not var_0_87 and not var_0_100.soldT then
		local var_15_2 = var_0_0.images.sarduunPearlBack
		local var_15_3 = var_0_0.images.sarduunPearlFront
		local var_15_4 = love.timer.getTime()
		local var_15_5 = var_0_5.SMOKE

		if var_15_5.shader == nil then
			local var_15_6, var_15_7 = pcall(love.graphics.newShader, "assets/shaders/pearlsmoke.glsl")

			var_15_5.shader = var_15_6 and var_15_7 or false
			var_15_5.seed = love.math.random() * 50
		end

		local var_15_8 = var_0_86 > 0 and math.exp(-var_0_89 * 14) or 0
		local var_15_9 = var_0_51 * var_15_8 * math.cos(var_0_89 * 38)
		local var_15_10 = var_0_50 * 0.5 * var_0_126()^2
		local var_15_11 = math.sin(var_15_4 * 71) * var_15_10
		local var_15_12 = math.sin(var_15_4 * 59 + 2) * var_15_10
		local var_15_13 = var_0_100.rot or 0

		var_15_5.step(var_15_5, var_15_0, arg_15_0, arg_15_1, var_15_13)
		love.graphics.push()
		love.graphics.translate(arg_15_0 + var_15_11, arg_15_1 + var_15_12)
		love.graphics.rotate(var_15_13 + var_15_8 * 0.06 * math.sin(var_0_89 * 30))
		love.graphics.scale(1 + var_15_9, 1 - var_15_9)
		love.graphics.setColor(1, 1, 1, 1)

		if var_15_5.shader then
			var_15_5.shader:send("time", var_15_5.clock)
			var_15_5.shader:send("seed", var_15_5.seed)
			var_15_5.shader:send("flow", {
				var_15_5.flowX,
				var_15_5.flowY
			})
			var_15_5.shader:send("spin", var_15_5.turn - var_15_13)
			var_15_5.shader:send("stir", var_15_5.stir)
			var_15_5.shader:send("wisp", var_15_5.wisp)
			var_15_5.shader:send("murk", var_15_5.murk)
			love.graphics.setShader(var_15_5.shader)
		end

		love.graphics.draw(var_15_2, 0, 0, 0, var_15_1 * 2 / var_15_2:getWidth(), var_15_1 * 2 / var_15_2:getHeight(), var_15_2:getWidth() / 2, var_15_2:getHeight() / 2)
		love.graphics.setShader()
		love.graphics.draw(var_15_3, 0, 0, 0, var_15_1 * 2 / var_15_3:getWidth(), var_15_1 * 2 / var_15_3:getHeight(), var_15_3:getWidth() / 2, var_15_3:getHeight() / 2)

		if var_0_86 > 0 then
			local var_15_14 = var_0_5.CRACK
			local var_15_15 = var_0_0.images.sarduunPearlCracks
			local var_15_16 = var_15_15:getWidth() / var_15_14.COLS

			if not var_15_14.quads then
				var_15_14.quads = {}

				for iter_15_0 = 0, var_15_14.FRAMES - 1 do
					var_15_14.quads[iter_15_0 + 1] = love.graphics.newQuad(iter_15_0 % var_15_14.COLS * var_15_16, math.floor(iter_15_0 / var_15_14.COLS) * var_15_16, var_15_16, var_15_16, var_15_15:getDimensions())
				end
			end

			local var_15_17 = var_15_14.quads[math.max(1, math.ceil(var_0_126() * var_15_14.FRAMES))]
			local var_15_18 = var_15_1 * 2 / var_15_16

			love.graphics.draw(var_15_15, var_15_17, 0, 0, 0, var_15_18, var_15_18, var_15_16 / 2, var_15_16 / 2)
			love.graphics.setBlendMode("add")

			local var_15_19 = var_0_45

			love.graphics.setColor(var_15_19[1], var_15_19[2], var_15_19[3], var_15_14.GLOW_A * (0.5 + 0.5 * math.sin(var_15_4 * 6)))
			love.graphics.draw(var_15_15, var_15_17, 0, 0, 0, var_15_18, var_15_18, var_15_16 / 2, var_15_16 / 2)
			love.graphics.setBlendMode("alpha")
		end

		love.graphics.setColor(1, 1, 1, 1)
		love.graphics.pop()
	end

	for iter_15_1 = #var_0_91, 1, -1 do
		local var_15_20 = var_0_91[iter_15_1]

		var_15_20.life = var_15_20.life - var_15_0

		if var_15_20.life <= 0 then
			table.remove(var_0_91, iter_15_1)
		else
			var_15_20.vy = var_15_20.vy + var_0_59 * var_15_0
			var_15_20.x, var_15_20.y, var_15_20.rot = var_15_20.x + var_15_20.vx * var_15_0, var_15_20.y + var_15_20.vy * var_15_0, var_15_20.rot + var_15_20.vr * var_15_0

			love.graphics.push()
			love.graphics.translate(var_15_20.x, var_15_20.y)
			love.graphics.rotate(var_15_20.rot)
			love.graphics.setColor(0.78 * var_15_20.shade, 0.1 * var_15_20.shade, 0.16 * var_15_20.shade, math.min(1, var_15_20.life / 0.4))
			love.graphics.polygon("fill", var_15_20.pts)
			love.graphics.pop()
		end
	end

	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_56.tick(arg_16_0, arg_16_1, arg_16_2, arg_16_3)
	local var_16_0 = var_0_100

	if var_16_0.soldT then
		var_16_0.soldT = var_16_0.soldT + arg_16_0

		return
	end

	if var_16_0.held and arg_16_1 then
		var_16_0.heldT = var_16_0.heldT + arg_16_0

		if not var_16_0.moved and (math.abs(arg_16_1 - var_16_0.pressX) + math.abs(arg_16_2 - var_16_0.pressY) > var_0_56.CLICK_PX or var_16_0.heldT > var_0_56.CLICK_T) then
			var_16_0.moved = true
		end

		if var_16_0.moved and not var_16_0.pinX and var_16_0.restX then
			local var_16_1 = var_16_0.zoom or 1
			local var_16_2 = var_16_0.zx or 0
			local var_16_3 = var_16_0.zy or 0
			local var_16_4 = var_16_2 + (arg_16_1 - var_16_2) / var_16_1
			local var_16_5 = var_16_3 + (arg_16_2 - var_16_3) / var_16_1
			local var_16_6 = var_16_0.rot or 0
			local var_16_7 = math.cos(-var_16_6)
			local var_16_8 = math.sin(-var_16_6)
			local var_16_9 = var_16_4 - (var_16_0.restX + var_16_0.dx)
			local var_16_10 = var_16_5 - (var_16_0.restY + var_16_0.dy)

			var_16_0.x, var_16_0.y = var_16_0.restX, var_16_0.restY
			var_16_0.grabLX, var_16_0.grabLY = var_16_9 * var_16_7 - var_16_10 * var_16_8, var_16_9 * var_16_8 + var_16_10 * var_16_7
			var_16_0.pinX, var_16_0.pinY, var_16_0.pinVX, var_16_0.pinVY = var_16_4, var_16_5, 0, 0
			var_16_0.dragRot, var_16_0.spinV = var_16_6, var_16_0.spinV or 0
			var_16_0.dragDX, var_16_0.dragDY = var_16_0.dx, var_16_0.dy
		end

		if var_16_0.pinX then
			var_16_0.dx, var_16_0.dy, var_16_0.rot = var_16_0.dragDX, var_16_0.dragDY, var_16_0.dragRot
		end
	elseif var_16_0.falling then
		var_16_0.vy = var_16_0.vy + var_0_56.FALL_G * arg_16_0
		var_16_0.dx, var_16_0.dy = var_16_0.dx + var_16_0.vx * arg_16_0, var_16_0.dy + var_16_0.vy * arg_16_0
		var_16_0.spinV = (var_16_0.spinV or 0) * (1 - var_0_56.AIR_DAMP * arg_16_0)
		var_16_0.rot = (var_16_0.rot or 0) + var_16_0.spinV * arg_16_0
		var_16_0.fallT = (var_16_0.fallT or 0) + arg_16_0

		if var_0_96 and arg_16_3 < var_0_96 - var_0_97 or var_16_0.fallT > 3 then
			var_16_0.falling, var_16_0.soldT = false, 0
			var_16_0.price = require("cases").lightsout.cost

			require("achievements").emit({
				type = "pearl_sold"
			})
			var_0_0.playSfx(var_0_0.sounds.sell, true)
		end
	elseif var_16_0.dx then
		local var_16_11 = math.min(1, arg_16_0 * var_0_56.HOME)

		var_16_0.dx, var_16_0.dy = var_16_0.dx * (1 - var_16_11), var_16_0.dy * (1 - var_16_11)

		if var_16_0.rot then
			local var_16_12 = (var_16_0.rot + math.pi) % (2 * math.pi) - math.pi

			var_16_0.spinV = (var_16_0.spinV or 0) + (-var_0_56.ROT_K * var_16_12 - var_0_56.ROT_D * (var_16_0.spinV or 0)) * arg_16_0
			var_16_0.rot = var_16_12 + var_16_0.spinV * arg_16_0
		end
	end
end

local function var_0_130(arg_17_0, arg_17_1, arg_17_2)
	local var_17_0 = arg_17_0.pts
	local var_17_1 = math.floor(#var_17_0 / 2) + 1
	local var_17_2 = var_17_0[var_17_1][1] * arg_17_1
	local var_17_3 = var_17_0[var_17_1][2] * arg_17_2
	local var_17_4 = (var_17_0[var_17_1 + 1][1] - var_17_0[var_17_1 - 1][1]) * arg_17_1
	local var_17_5 = (var_17_0[var_17_1 + 1][2] - var_17_0[var_17_1 - 1][2]) * arg_17_2
	local var_17_6 = var_0_13[1] * arg_17_1 - var_17_2
	local var_17_7 = var_0_13[2] * arg_17_2 - var_17_3

	return -var_17_5 * var_17_6 + var_17_4 * var_17_7 > 0 and -1 or 1
end

local function var_0_131(arg_18_0, arg_18_1)
	for iter_18_0, iter_18_1 in ipairs(var_0_12) do
		local var_18_0 = var_0_1.clamp((var_0_85 - iter_18_1.delay) / var_0_14, 0, 1)

		if var_18_0 > 0 and var_0_108[iter_18_0] == 0 then
			local var_18_1 = var_0_0.sounds.tentacleSlimes

			if var_18_1 and #var_18_1 > 0 then
				var_0_0.playSfx(var_18_1[love.math.random(#var_18_1)], true, 0.5)
			end
		end

		var_0_108[iter_18_0] = var_0_1.easeOutCubic(var_18_0)

		local var_18_2 = var_0_108[iter_18_0]

		if var_18_2 > 0 then
			local var_18_3 = iter_18_1.pts
			local var_18_4 = var_0_109[iter_18_0]
			local var_18_5 = #var_18_3 - 1

			var_18_4.n = 0

			for iter_18_2 = 1, var_18_5 do
				local var_18_6 = var_18_3[math.max(1, iter_18_2 - 1)]
				local var_18_7 = var_18_3[iter_18_2]
				local var_18_8 = var_18_3[iter_18_2 + 1]
				local var_18_9 = var_18_3[math.min(#var_18_3, iter_18_2 + 2)]

				for iter_18_3 = iter_18_2 == 1 and 0 or 1, var_0_19 do
					local var_18_10 = iter_18_3 / var_0_19
					local var_18_11 = var_18_10 * var_18_10
					local var_18_12 = var_18_10 * var_18_10 * var_18_10
					local var_18_13 = 0.5 * (2 * var_18_7[1] + (-var_18_6[1] + var_18_8[1]) * var_18_10 + (2 * var_18_6[1] - 5 * var_18_7[1] + 4 * var_18_8[1] - var_18_9[1]) * var_18_11 + (-var_18_6[1] + 3 * var_18_7[1] - 3 * var_18_8[1] + var_18_9[1]) * var_18_12) * arg_18_0
					local var_18_14 = 0.5 * (2 * var_18_7[2] + (-var_18_6[2] + var_18_8[2]) * var_18_10 + (2 * var_18_6[2] - 5 * var_18_7[2] + 4 * var_18_8[2] - var_18_9[2]) * var_18_11 + (-var_18_6[2] + 3 * var_18_7[2] - 3 * var_18_8[2] + var_18_9[2]) * var_18_12) * arg_18_1
					local var_18_15 = 0.5 * (-var_18_6[1] + var_18_8[1] + 2 * (2 * var_18_6[1] - 5 * var_18_7[1] + 4 * var_18_8[1] - var_18_9[1]) * var_18_10 + 3 * (-var_18_6[1] + 3 * var_18_7[1] - 3 * var_18_8[1] + var_18_9[1]) * var_18_11) * arg_18_0
					local var_18_16 = 0.5 * (-var_18_6[2] + var_18_8[2] + 2 * (2 * var_18_6[2] - 5 * var_18_7[2] + 4 * var_18_8[2] - var_18_9[2]) * var_18_10 + 3 * (-var_18_6[2] + 3 * var_18_7[2] - 3 * var_18_8[2] + var_18_9[2]) * var_18_11) * arg_18_1
					local var_18_17 = math.max(1e-06, math.sqrt(var_18_15 * var_18_15 + var_18_16 * var_18_16))
					local var_18_18 = (iter_18_2 - 1 + var_18_10) / var_18_5
					local var_18_19 = math.sin(var_0_101 * 2.3 + iter_18_1.ph + var_18_18 * 5) * var_0_18 * var_18_18

					var_0_3.pathPoint(var_18_4, var_18_13 - var_18_16 / var_18_17 * var_18_19, var_18_14 + var_18_15 / var_18_17 * var_18_19)
				end
			end

			var_0_3.drawArm(var_0_11, var_18_4, var_18_2 * var_0_3.pathLength(var_18_4), var_0_130(iter_18_1, arg_18_0, arg_18_1), var_0_15, var_0_16 * iter_18_1.thick, var_0_17)
		end
	end
end

local function var_0_132(arg_19_0)
	if not var_0_103 then
		return 1
	end

	local var_19_0 = var_0_105

	var_19_0.at = var_19_0.at or var_0_101 + var_0_32[1]

	if not var_19_0.t and var_0_101 >= var_19_0.at then
		var_19_0.t = 0
	end

	if not var_19_0.t then
		return 0
	end

	var_19_0.t = var_19_0.t + arg_19_0

	if var_19_0.t < var_0_33 then
		return var_19_0.t / var_0_33
	end

	local var_19_1 = (var_19_0.t - var_0_33) / var_0_34

	if var_19_1 >= 1 then
		var_19_0.t = nil
		var_19_0.at = var_0_101 + var_0_1.rand(var_0_32[1], var_0_32[2])

		return 0
	end

	return 1 - var_19_1
end

local var_0_133 = {}
local var_0_134 = 24

local function var_0_135(arg_20_0, arg_20_1, arg_20_2, arg_20_3)
	local var_20_0 = 0

	for iter_20_0 = 0, var_0_134 do
		local var_20_1 = iter_20_0 / var_0_134 * 2 - 1

		var_0_133[var_20_0 + 1], var_0_133[var_20_0 + 2] = arg_20_0 + var_20_1 * arg_20_2 / 2, arg_20_1 - arg_20_3 / 2 * (1 - var_20_1 * var_20_1)^0.75
		var_20_0 = var_20_0 + 2
	end

	for iter_20_1 = var_0_134 - 1, 1, -1 do
		local var_20_2 = iter_20_1 / var_0_134 * 2 - 1

		var_0_133[var_20_0 + 1], var_0_133[var_20_0 + 2] = arg_20_0 + var_20_2 * arg_20_2 / 2, arg_20_1 + arg_20_3 / 2 * (1 - var_20_2 * var_20_2)^0.75
		var_20_0 = var_20_0 + 2
	end

	for iter_20_2 = #var_0_133, var_20_0 + 1, -1 do
		var_0_133[iter_20_2] = nil
	end

	return var_0_133
end

local var_0_136 = {
	h = 0
}

local function var_0_137()
	if var_0_136.h > 0.5 then
		love.graphics.polygon("fill", var_0_135(0, 0, var_0_20, var_0_136.h))
	end
end

local function var_0_138(arg_22_0, arg_22_1, arg_22_2, arg_22_3, arg_22_4, arg_22_5, arg_22_6)
	love.graphics.setColor(1, 1, 1, arg_22_6)
	love.graphics.draw(arg_22_0, arg_22_1, arg_22_2, arg_22_5 or 0, arg_22_3 / arg_22_0:getWidth(), arg_22_4 / arg_22_0:getHeight(), arg_22_0:getWidth() / 2, arg_22_0:getHeight() / 2)
end

local function var_0_139(arg_23_0, arg_23_1, arg_23_2, arg_23_3, arg_23_4, arg_23_5, arg_23_6, arg_23_7)
	local var_23_0 = var_0_0.images
	local var_23_1 = var_23_0.sarduunSkin
	local var_23_2 = var_23_1[1]:getWidth()
	local var_23_3 = var_23_1[1]:getHeight()
	local var_23_4 = (math.max(arg_23_3, arg_23_1 - arg_23_3) + var_0_41.reach * 0.6) / (var_23_3 / 2)
	local var_23_5 = math.max(1, (math.max(arg_23_2, arg_23_0 - arg_23_2) + var_0_41.reach) / (var_23_2 / 2) / var_23_4)
	local var_23_6 = var_23_5 * (1 + 0.01 * math.sin(var_0_101 * 1.4))
	local var_23_7 = var_0_21 * (1 - var_0_132(arg_23_6))
	local var_23_8 = var_0_41
	local var_23_9 = 0
	local var_23_10 = 0

	if arg_23_4 and arg_23_5 then
		var_23_9 = -var_0_1.clamp((arg_23_4 / arg_23_0 - 0.5) * 2, -1, 1) * var_23_8.reach
		var_23_10 = -var_0_1.clamp((arg_23_5 / arg_23_1 - 0.5) * 2, -1, 1) * var_23_8.reach * 0.6
	end

	local var_23_11 = math.min(1, arg_23_6 * var_23_8.ease)

	if not var_23_8.x then
		var_23_11 = 1
	end

	var_23_8.x, var_23_8.y = (var_23_8.x or 0) + (var_23_9 - (var_23_8.x or 0)) * var_23_11, (var_23_8.y or 0) + (var_23_10 - (var_23_8.y or 0)) * var_23_11
	arg_23_2, arg_23_3 = arg_23_2 + var_23_8.x, arg_23_3 + var_23_8.y

	local var_23_12 = 0
	local var_23_13 = 0
	local var_23_14 = 1

	if var_0_103 and arg_23_4 and arg_23_5 then
		local var_23_15 = (arg_23_4 - arg_23_2) / var_23_6
		local var_23_16 = (arg_23_5 - arg_23_3) / var_23_6
		local var_23_17 = math.sqrt(var_23_15 * var_23_15 + var_23_16 * var_23_16)

		if var_23_17 > 0.5 then
			local var_23_18 = math.min(var_23_17 / var_0_36, 1) * var_0_35

			var_23_12, var_23_13 = var_23_15 / var_23_17 * var_23_18, var_23_16 / var_23_17 * var_23_18
		end

		var_23_14 = var_0_1.clamp(var_23_17 / var_0_40, 0, 1)
	end

	local var_23_19 = math.min(1, arg_23_6 * var_0_37)

	var_0_106, var_0_107 = var_0_106 + (var_23_12 - var_0_106) * var_23_19, var_0_107 + (var_23_13 - var_0_107) * var_23_19

	love.graphics.push()
	love.graphics.translate(arg_23_2, arg_23_3)
	love.graphics.scale(var_23_6, var_23_6)

	var_0_136.h = var_23_7

	love.graphics.stencil(var_0_137, "replace", 1)

	local var_23_20 = var_0_39 + (1 - var_0_39) * var_23_14

	love.graphics.setStencilTest("equal", 1)
	var_0_138(var_23_0.sarduunIris, var_0_106, var_0_107 * 0.6, var_0_23, var_0_23, 0, arg_23_7)
	var_0_138(var_23_0.sarduunPupil, var_0_106 * var_0_38, var_0_107 * 0.6 * var_0_38, var_0_24 * var_23_20, var_0_25 * var_23_20, 0, arg_23_7)
	var_0_138(var_23_0.sarduunGlint, var_0_28[1] * var_0_20, var_0_28[2] * var_0_21, var_0_26, var_0_27, 0, arg_23_7 * 0.55)
	love.graphics.setStencilTest("equal", 0)

	local var_23_21 = arg_23_7 * var_0_31

	love.graphics.setColor(var_23_21, var_23_21, var_23_21, 1)

	for iter_23_0, iter_23_1 in ipairs(var_23_1) do
		love.graphics.draw(iter_23_1, 0, 0, 0, var_23_4, var_23_4, var_23_2 / 2, var_23_3 / 2)
	end

	love.graphics.setStencilTest()
	love.graphics.setBlendMode("add")
	var_0_138(var_23_0.sarduunGlow, 0, 0, var_0_29, var_0_29 * 0.62, 0, var_0_30 * arg_23_7 * (var_23_7 / var_0_21))
	love.graphics.setBlendMode("alpha")
	love.graphics.pop()
	var_0_138(var_23_0.sarduunVignette, arg_23_0 / 2, arg_23_1 / 2, arg_23_0 + 4, arg_23_1 + 4, 0, 1)

	return var_23_5
end

local function var_0_140()
	return var_0_62[var_0_110]
end

local function var_0_141(arg_25_0)
	var_0_111, var_0_113, var_0_114 = arg_25_0, nil, 0

	var_0_112:open(function()
		return var_0_4(var_0_111)
	end)

	var_0_115, var_0_116, var_0_117 = nil
end

local function var_0_142()
	local var_27_0 = var_0_140()

	return type(var_27_0) == "table" and var_0_111 == var_27_0.line and var_27_0.choices or nil
end

local function var_0_143()
	var_0_110 = (var_0_110 or 0) + 1

	local var_28_0 = var_0_140()

	if not var_28_0 then
		var_0_111, var_0_120 = nil, true

		return
	end

	var_0_141(type(var_28_0) == "table" and var_28_0.line or var_28_0)

	local var_28_1 = var_0_5.QUAKE

	if type(var_28_0) == "table" and var_28_0.quake then
		var_28_1.from = var_0_110
	end

	if var_28_1.from then
		local var_28_2 = var_0_0.fonts

		var_0_112.font = var_28_1.FONT[math.min(var_0_110 - var_28_1.from + 1, #var_28_1.FONT)]
		var_0_112.width = var_0_67.width * var_28_2[var_0_112.font]:getHeight() / var_28_2.small:getHeight()
	end
end

local function var_0_144()
	if not var_0_111 or var_0_120 then
		return
	end

	if not var_0_113 then
		var_0_112:finish()

		var_0_113 = 0
	elseif var_0_116 then
		return
	elseif var_0_142() then
		local var_29_0 = var_0_115 or 1

		var_0_116, var_0_117, var_0_115 = var_29_0, 0, var_29_0

		var_0_0.playSfx(var_0_0.voice(var_0_0.sounds.typeBlip), false, 0.35)
	elseif #var_0_118 > 0 then
		var_0_141(table.remove(var_0_118, 1))
	else
		var_0_143()
	end
end

local function var_0_145(arg_30_0)
	local var_30_0 = var_0_5.QUAKE

	for iter_30_0, iter_30_1 in ipairs({
		{
			1,
			var_0_81
		},
		{
			var_0_78,
			var_0_82
		}
	}) do
		var_0_0.playVoice(var_0_0.sounds.shrimpVoice, arg_30_0 * iter_30_1[1] * (1 - var_30_0.VOICE * var_30_0.k) * (1 + (love.math.random() * 2 - 1) * var_0_79), iter_30_1[2] * (1 + var_30_0.LOUD * var_30_0.k))
	end
end

var_0_67.width = var_0_63 - var_0_64 * 2

function var_0_67.onLetter(arg_31_0, arg_31_1)
	if arg_31_0 % var_0_80 == 0 and arg_31_1.ch ~= " " then
		var_0_145((0.88 + arg_31_1.ch:byte(1) % 9 * 0.035) * var_0_77)
	end
end

var_0_112 = var_0_2.new(var_0_67)

local function var_0_146(arg_32_0)
	if not var_0_111 then
		return
	end

	var_0_114 = math.min(var_0_68, var_0_114 + arg_32_0)

	var_0_112:update(arg_32_0)

	if not var_0_113 then
		if var_0_112.done then
			var_0_113 = 0
		end

		return
	end

	var_0_113 = var_0_113 + arg_32_0

	if var_0_116 then
		var_0_117 = var_0_117 + arg_32_0

		if var_0_117 >= var_0_76 then
			local var_32_0 = var_0_142()[var_0_116][2]

			var_0_118 = {}

			if type(var_32_0) == "table" then
				for iter_32_0 = 2, #var_32_0 do
					var_0_118[#var_0_118 + 1] = var_32_0[iter_32_0]
				end

				var_32_0 = var_32_0[1]
			end

			var_0_141(var_32_0)
		end
	end
end

local function var_0_147(arg_33_0, arg_33_1, arg_33_2, arg_33_3)
	local var_33_0 = arg_33_1 + math.sin(love.timer.getTime() * 6) * arg_33_2 * 0.35

	love.graphics.setColor(1, 1, 1, 0.85 * math.min(1, arg_33_3 / 0.25))
	love.graphics.polygon("fill", arg_33_0 - arg_33_2, var_33_0 - arg_33_2, arg_33_0 + arg_33_2, var_33_0 - arg_33_2, arg_33_0, var_33_0 + arg_33_2 * 0.3)
end

local var_0_148
local var_0_149
local var_0_150

require("i18n").onChange(function()
	var_0_148 = nil
end)

local function var_0_151(arg_35_0, arg_35_1, arg_35_2, arg_35_3)
	local var_35_0 = var_0_142()

	if not var_35_0 or not var_0_113 then
		return
	end

	local var_35_1 = var_0_0.fonts.small

	if var_0_148 ~= var_35_0 or var_0_149 ~= var_35_1 then
		local var_35_2 = var_35_1:getHeight() + 2

		var_0_150, var_0_148, var_0_149 = {}, var_35_0, var_35_1

		for iter_35_0, iter_35_1 in ipairs(var_35_0) do
			local var_35_3 = var_0_4(iter_35_1[1])
			local var_35_4, var_35_5 = var_35_1:getWrap(var_35_3, var_0_69)

			var_0_150[iter_35_0] = {
				text = var_35_3,
				w = var_35_4 + var_0_70 * 2,
				h = #var_35_5 * var_35_2 + var_0_70 * 2
			}
		end
	end

	local var_35_6 = arg_35_0 + arg_35_2 + var_0_65 + var_0_71
	local var_35_7 = arg_35_1

	love.graphics.setFont(var_35_1)

	for iter_35_2, iter_35_3 in ipairs(var_0_150) do
		local var_35_8 = var_0_119[iter_35_2] or {}

		var_35_8.x, var_35_8.y, var_35_8.w, var_35_8.h = var_35_6, var_35_7, iter_35_3.w, iter_35_3.h
		var_0_119[iter_35_2] = var_35_8

		local var_35_9 = var_0_1.clamp((var_0_113 - (iter_35_2 - 1) * var_0_74) / var_0_73, 0, 1)
		local var_35_10 = var_0_1.easeOutCubic(var_35_9)
		local var_35_11 = var_35_9

		if var_0_116 and var_0_116 ~= iter_35_2 then
			var_35_11 = var_35_11 * math.max(0, 1 - var_0_117 / 0.15)
		end

		local var_35_12 = (var_0_116 or var_0_115) == iter_35_2
		local var_35_13 = var_35_6 + (1 - var_35_10) * var_0_75 - (var_35_12 and 6 or 0)

		if var_35_11 > 0 then
			love.graphics.setColor(1, 1, 1, var_35_11)
			love.graphics.polygon("fill", var_35_13, var_35_7 + iter_35_3.h, var_35_13 + iter_35_3.w, var_35_7 + iter_35_3.h, var_35_13 + iter_35_3.w + var_0_65, var_35_7, var_35_13 + var_0_65, var_35_7)

			if var_35_12 then
				love.graphics.setColor(0, 0, 0, var_35_11)
				love.graphics.setLineWidth(2)
				love.graphics.polygon("line", var_35_13 + 2, var_35_7 + iter_35_3.h - 2, var_35_13 + iter_35_3.w - 2, var_35_7 + iter_35_3.h - 2, var_35_13 + iter_35_3.w + var_0_65 - 2, var_35_7 + 2, var_35_13 + var_0_65 + 2, var_35_7 + 2)
				love.graphics.setLineWidth(1)
			end

			love.graphics.setColor(0, 0, 0, var_35_11)
			love.graphics.printf(iter_35_3.text, var_35_13 + var_0_65 / 2 + var_0_70, var_35_7 + var_0_70, var_0_69, "left")
		end

		var_35_7 = var_35_7 + iter_35_3.h + var_0_72
	end
end

local function var_0_152(arg_36_0, arg_36_1)
	if not var_0_111 then
		return
	end

	local var_36_0, var_36_1 = var_0_112:size()
	local var_36_2 = math.max(60, var_36_0 + var_0_64 * 2)
	local var_36_3 = var_0_64 + var_36_1 + var_0_64
	local var_36_4 = math.floor(arg_36_0 - var_36_2 / 2)
	local var_36_5 = arg_36_1 + var_0_66
	local var_36_6 = var_0_1.easeOutBack(var_0_114 / var_0_68)

	love.graphics.push()
	love.graphics.translate(arg_36_0, var_36_5)
	love.graphics.scale(var_36_6, var_36_6)
	love.graphics.translate(-arg_36_0, -var_36_5)
	love.graphics.setColor(0, 0, 0, 1)
	love.graphics.polygon("fill", var_36_4, var_36_5 + var_36_3, var_36_4 + var_36_2, var_36_5 + var_36_3, var_36_4 + var_36_2 + var_0_65, var_36_5, var_36_4 + var_0_65, var_36_5)
	love.graphics.polygon("fill", arg_36_0 - 9, var_36_5 + 1, arg_36_0 + 9, var_36_5 + 1, arg_36_0 + 2, var_36_5 - var_0_66 + 12)
	var_0_112:draw(var_36_4 + var_0_65 / 2 + var_0_64, var_36_5 + var_0_64, 1, var_0_5.QUAKE.from and var_0_5.QUAKE.ink)

	if var_0_113 and not var_0_142() then
		var_0_147(var_36_4 + var_36_2 - 9, var_36_5 + var_36_3 - 6, 4, var_0_113)
	end

	love.graphics.pop()
	var_0_151(var_36_4, var_36_5, var_36_2, var_36_3)
end

local function var_0_153(arg_37_0, arg_37_1)
	if not var_0_142() or not var_0_113 or var_0_116 then
		return nil
	end

	for iter_37_0, iter_37_1 in ipairs(var_0_119) do
		if arg_37_0 >= iter_37_1.x and arg_37_0 <= iter_37_1.x + iter_37_1.w + var_0_65 and arg_37_1 >= iter_37_1.y and arg_37_1 <= iter_37_1.y + iter_37_1.h then
			return iter_37_0
		end
	end
end

function var_0_5.press(arg_38_0, arg_38_1)
	if var_0_100.soldT then
		require("shrimpending").press(arg_38_0, arg_38_1)

		return true
	end

	if not var_0_87 then
		if var_0_129(arg_38_0, arg_38_1) then
			local var_38_0 = var_0_100

			var_38_0.held, var_38_0.moved, var_38_0.pressX, var_38_0.pressY, var_38_0.heldT = true, false, arg_38_0, arg_38_1, 0
			var_38_0.dx, var_38_0.dy, var_38_0.vx, var_38_0.vy = var_38_0.dx or 0, var_38_0.dy or 0, 0, 0
			var_38_0.fromX, var_38_0.fromY = var_38_0.dx, var_38_0.dy
			var_38_0.rot, var_38_0.spinV, var_38_0.pinX = var_38_0.rot or 0, var_38_0.spinV or 0
		end

		return true
	end

	local var_38_1 = var_0_153(arg_38_0, arg_38_1)

	if var_38_1 then
		var_0_115 = var_38_1
	end

	var_0_144()

	return true
end

function var_0_5.hover(arg_39_0, arg_39_1)
	if var_0_100.soldT then
		return require("shrimpending").hover(arg_39_0, arg_39_1)
	end

	if not var_0_87 then
		return var_0_100.held or var_0_129(arg_39_0, arg_39_1)
	end

	local var_39_0 = var_0_153(arg_39_0, arg_39_1)

	if var_39_0 then
		var_0_115 = var_39_0
	end

	return var_39_0 ~= nil
end

function var_0_5.release(arg_40_0)
	local var_40_0 = var_0_100

	if not var_40_0.held then
		return false
	end

	var_40_0.held = false

	if var_40_0.pinX then
		local var_40_1 = math.cos(var_40_0.dragRot)
		local var_40_2 = math.sin(var_40_0.dragRot)
		local var_40_3 = -(var_40_0.grabLX * var_40_1 - var_40_0.grabLY * var_40_2)
		local var_40_4 = -(var_40_0.grabLX * var_40_2 + var_40_0.grabLY * var_40_1)

		var_40_0.vx, var_40_0.vy = var_40_0.pinVX - var_40_0.spinV * var_40_4, var_40_0.pinVY + var_40_0.spinV * var_40_3
		var_40_0.pinX = nil
	end

	if not var_40_0.moved then
		var_0_127()
	elseif not arg_40_0 then
		local var_40_5 = math.sqrt(var_40_0.vx * var_40_0.vx + var_40_0.vy * var_40_0.vy)

		if var_40_5 > var_0_56.MAX_THROW then
			var_40_0.vx, var_40_0.vy = var_40_0.vx / var_40_5 * var_0_56.MAX_THROW, var_40_0.vy / var_40_5 * var_0_56.MAX_THROW
		end

		var_40_0.falling = true

		var_0_0.playSfx(var_0_0.sounds.fishPlop, true, 0.5)
	end

	return true
end

function var_0_56.throw()
	local var_41_0 = var_0_100

	if var_0_87 or var_41_0.held or var_41_0.falling or var_41_0.soldT then
		return
	end

	local var_41_1 = love.math.random() < 0.5 and -1 or 1

	var_41_0.dx, var_41_0.dy = var_41_0.dx or 0, var_41_0.dy or 0
	var_41_0.vx, var_41_0.vy, var_41_0.falling = var_41_1 * var_0_56.PAD_THROW[1], var_0_56.PAD_THROW[2], true
	var_41_0.rot, var_41_0.spinV = var_41_0.rot or 0, var_41_1 * 6

	var_0_0.playSfx(var_0_0.sounds.fishPlop, true, 0.5)
end

local function var_0_154(arg_42_0)
	local var_42_0 = var_0_142()

	if not var_42_0 or not var_0_113 or var_0_116 then
		return
	end

	local var_42_1 = #var_42_0

	var_0_115 = var_0_115 and (var_0_115 - 1 + arg_42_0) % var_42_1 + 1 or arg_42_0 > 0 and 1 or var_42_1
end

function var_0_5.keypressed(arg_43_0)
	if var_0_100.soldT then
		return require("shrimpending").keypressed(arg_43_0)
	end

	if arg_43_0 == "space" then
		if var_0_87 then
			var_0_144()
		else
			var_0_127()
		end
	elseif arg_43_0 == "return" or arg_43_0 == "kpenter" then
		if var_0_87 then
			var_0_144()
		else
			var_0_56.throw()
		end
	elseif arg_43_0 == "up" then
		var_0_154(-1)
	elseif arg_43_0 == "down" then
		var_0_154(1)
	end
end

function var_0_5.gamepadpressed(arg_44_0)
	if var_0_100.soldT then
		return require("shrimpending").gamepadpressed(arg_44_0)
	end

	if arg_44_0 == "a" then
		if var_0_87 then
			var_0_144()
		else
			var_0_127()
		end
	elseif arg_44_0 == "x" then
		if var_0_87 then
			var_0_144()
		else
			var_0_56.throw()
		end
	elseif arg_44_0 == "dpup" then
		var_0_154(-1)
	elseif arg_44_0 == "dpdown" then
		var_0_154(1)
	end
end

local function var_0_155(arg_45_0)
	local var_45_0 = {}

	local function var_45_1(arg_46_0)
		return 1 - arg_46_0 + love.math.random() * arg_46_0 * 2
	end

	for iter_45_0, iter_45_1 in ipairs(arg_45_0) do
		if iter_45_1[2] == "shrimp" then
			for iter_45_2 = 0, iter_45_1.n - 1 do
				var_45_0[#var_45_0 + 1] = {
					kind = "blip",
					t = iter_45_1[1] + iter_45_2 * var_0_9,
					pitch = iter_45_1.pitch * (0.9 + iter_45_2 % 3 * 0.08) * (iter_45_1.muffled and 0.8 or 1),
					vol = var_0_10 * (iter_45_1.muffled and 0.4 or 1)
				}
			end
		elseif iter_45_1[2] == "prime" then
			local var_45_2 = iter_45_1[1]

			for iter_45_3 = 1, iter_45_1.n do
				var_45_0[#var_45_0 + 1] = {
					kind = "dragClick",
					t = var_45_2,
					pitch = var_0_1.lerp(0.9, 1.2, iter_45_3 / iter_45_1.n) * var_45_1(0.04)
				}

				if iter_45_3 == iter_45_1.n then
					var_45_0[#var_45_0 + 1] = {
						kind = "canOpen",
						t = var_45_2,
						pitch = var_45_1(0.1)
					}
				end

				var_45_2 = var_45_2 + iter_45_1.gap * var_45_1(0.2)
			end
		elseif iter_45_1[2] == "peel" then
			var_45_0.drag = {
				from = iter_45_1[1],
				dur = iter_45_1.dur,
				ease = iter_45_1.ease
			}

			for iter_45_4 = 1, 23 do
				var_45_0[#var_45_0 + 1] = {
					kind = "dragClick",
					t = iter_45_1[1] + iter_45_1.dur * (iter_45_4 * 0.04 / 0.95)^(1 / iter_45_1.ease),
					pitch = var_0_1.lerp(0.9, 1.15, iter_45_4 * 0.04) * var_45_1(0.05)
				}
			end

			var_45_0[#var_45_0 + 1] = {
				kind = "canLid",
				t = iter_45_1[1] + iter_45_1.dur,
				pitch = var_45_1(0.1)
			}
		else
			var_45_0[#var_45_0 + 1] = {
				t = iter_45_1[1],
				kind = iter_45_1[2],
				pitch = iter_45_1.pitch,
				vol = iter_45_1.vol
			}
		end
	end

	table.sort(var_45_0, function(arg_47_0, arg_47_1)
		return arg_47_0.t < arg_47_1.t
	end)

	var_45_0.endT = (var_45_0[#var_45_0] and var_45_0[#var_45_0].t or 0) + arg_45_0.rest

	return var_45_0
end

var_0_8.canned = var_0_155(var_0_8.canned)
var_0_8.eaten = var_0_155(var_0_8.eaten)

local function var_0_156(arg_48_0)
	while arg_48_0[var_0_122] and arg_48_0[var_0_122].t <= var_0_121 do
		local var_48_0 = arg_48_0[var_0_122]
		local var_48_1

		if var_48_0.kind == "blip" then
			var_48_1 = var_0_0.sounds.shrimpVoice
		elseif var_48_0.kind == "slime" then
			local var_48_2 = var_0_0.sounds.tentacleSlimes

			var_48_1 = var_48_2 and var_48_2[love.math.random(#var_48_2)]
		else
			var_48_1 = var_0_0.sounds[var_48_0.kind]
		end

		var_0_0.playVoice(var_48_1, var_48_0.pitch or 1, var_48_0.vol or 1)

		var_0_122 = var_0_122 + 1
	end

	local var_48_3 = arg_48_0.drag

	if not var_48_3 then
		return
	end

	local var_48_4 = (var_0_121 - var_48_3.from) / var_48_3.dur

	if var_48_4 < 0 or var_48_4 >= 1 then
		return var_0_56.dragOff()
	end

	local var_48_5 = 0.95 * var_48_4^var_48_3.ease
	local var_48_6 = var_0_0.sounds.dragTick

	var_48_6:setVolume(var_0_0.sfxMuted and 0 or (require("prefs").get("sfxVolume") or 1) * (0.5 + var_48_5 * 0.5))
	var_48_6:setPitch(var_0_1.lerp(0.7, 1.4, var_48_5))

	if not var_0_100.dragOn then
		var_0_100.dragOn = true

		var_48_6:play()
	end
end

function var_0_56.dragOff()
	if var_0_100.dragOn then
		var_0_0.sounds.dragTick:stop()
	end

	var_0_100.dragOn = false
end

function var_0_56.draw(arg_50_0, arg_50_1, arg_50_2, arg_50_3, arg_50_4)
	local var_50_0 = var_0_100

	if var_50_0.soldT >= var_0_56.dark then
		if not var_50_0.out then
			var_50_0.out = true

			var_0_0.playVoice(var_0_0.sounds.tinHandle, 0.55, 1)
		end

		love.graphics.setColor(0, 0, 0, 1)
		love.graphics.rectangle("fill", -50, -50, arg_50_0 + 100, arg_50_1 + 100)

		if not var_0_121 and require("shrimpending").draw(arg_50_0, arg_50_1, arg_50_2, arg_50_3, arg_50_4) then
			var_0_121, var_0_122 = 0, 1
		end

		if var_0_121 then
			var_0_121 = var_0_121 + arg_50_2

			var_0_156(var_0_8.canned)

			if var_0_121 >= var_0_8.canned.endT then
				var_0_123 = true
			end
		end
	end

	local var_50_1 = 1 - var_50_0.soldT / var_0_56.FLOAT_LIFE

	if var_50_1 > 0 then
		local var_50_2 = var_0_56.GOLD

		love.graphics.setFont(var_0_0.fonts.big)
		love.graphics.setColor(var_50_2[1], var_50_2[2], var_50_2[3], math.min(1, var_50_1 * 2))
		love.graphics.printf("+" .. var_0_1.money(var_50_0.price) .. "¢", 0, arg_50_1 * 0.72 - var_50_0.soldT * 40, arg_50_0, "center")
	end

	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_5.QUAKE.tick(arg_51_0, arg_51_1, arg_51_2, arg_51_3)
	local var_51_0 = var_0_5.QUAKE

	if not var_51_0.on then
		var_51_0.on, var_51_0.fall, var_51_0.acc = true, {}, 0

		var_0_0.playVoice(var_0_0.sounds.subDrop, 0.8, var_51_0.BOOM)
	end

	var_51_0.k = var_51_0.k + (arg_51_1 - var_51_0.k) * math.min(1, arg_51_0 * var_51_0.EASE)

	local var_51_1 = var_51_0.k
	local var_51_2 = var_0_1.smoothstep(var_51_1)

	for iter_51_0 = 1, 3 do
		var_51_0.ink[iter_51_0] = 1 + (var_51_0.RED[iter_51_0] - 1) * var_51_2
	end

	var_51_0.acc = var_51_0.acc + arg_51_0 * (var_51_0.RATE[1] + (var_51_0.RATE[2] - var_51_0.RATE[1]) * var_51_1)

	while var_51_0.acc >= 1 do
		var_51_0.acc = var_51_0.acc - 1

		local var_51_3 = love.math.random() < var_51_0.FISH
		local var_51_4 = var_51_3 and var_0_0.images.sardine or var_0_0.images.sarduunRock
		local var_51_5 = var_51_3 and var_0_1.rand(var_51_0.FISH_W[1], var_51_0.FISH_W[2]) or var_0_1.rand(var_51_0.ROCK[1], var_51_0.ROCK[2])
		local var_51_6 = var_51_5 / (var_51_3 and var_51_0.FISH_W[2] or var_51_0.ROCK[2])

		var_51_0.fall[#var_51_0.fall + 1] = {
			img = var_51_4,
			sc = var_51_5 / var_51_4:getWidth(),
			x = love.math.random() * arg_51_2,
			y = -var_51_5,
			vx = var_0_1.rand(-40, 40),
			vy = var_0_1.rand(60, 200) * (0.5 + var_51_6),
			rot = love.math.random() * math.pi * 2,
			vr = var_0_1.rand(-6, 6) * (var_51_3 and 1.5 or 1)
		}
	end

	for iter_51_1 = #var_51_0.fall, 1, -1 do
		local var_51_7 = var_51_0.fall[iter_51_1]

		var_51_7.vy = var_51_7.vy + var_51_0.G * arg_51_0
		var_51_7.x, var_51_7.y, var_51_7.rot = var_51_7.x + var_51_7.vx * arg_51_0, var_51_7.y + var_51_7.vy * arg_51_0, var_51_7.rot + var_51_7.vr * arg_51_0

		if var_51_7.y > arg_51_3 + 120 then
			table.remove(var_51_0.fall, iter_51_1)
		end
	end

	local var_51_8 = var_51_0.SHAKE[1] + (var_51_0.SHAKE[2] - var_51_0.SHAKE[1]) * var_51_1 * var_51_1
	local var_51_9 = love.timer.getTime()

	return math.sin(var_51_9 * 53) * var_51_8, math.sin(var_51_9 * 67 + 1.3) * var_51_8
end

function var_0_5.QUAKE.draw(arg_52_0, arg_52_1, arg_52_2, arg_52_3, arg_52_4)
	local var_52_0 = var_0_5.QUAKE
	local var_52_1 = var_52_0.WARM[1]
	local var_52_2 = var_52_0.WARM[2]
	local var_52_3 = var_52_0.WARM[3]

	for iter_52_0, iter_52_1 in ipairs(var_52_0.fall) do
		local var_52_4 = math.sqrt((iter_52_1.x - arg_52_1)^2 + (iter_52_1.y - arg_52_2)^2)
		local var_52_5 = var_52_0.LIGHT + (1 - var_52_0.LIGHT) * var_0_1.clamp(1 - var_52_4 / (arg_52_0 * 0.6), 0, 1)
		local var_52_6, var_52_7 = iter_52_1.img:getDimensions()

		love.graphics.setColor(var_52_5 * var_52_1, var_52_5 * var_52_2, var_52_5 * var_52_3, 1)
		love.graphics.draw(iter_52_1.img, iter_52_1.x + arg_52_3, iter_52_1.y + arg_52_4, iter_52_1.rot, iter_52_1.sc, iter_52_1.sc, var_52_6 / 2, var_52_7 / 2)
	end

	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_5.draw(arg_53_0, arg_53_1, arg_53_2, arg_53_3, arg_53_4)
	if not arg_53_4 then
		if var_0_83 then
			var_0_5.reset()
		end

		return
	end

	local var_53_0 = math.min(love.timer.getDelta(), 0.1)

	if not var_0_83 or var_0_124 then
		var_0_83, var_0_124 = true, false

		if var_0_0.music and var_0_0.music.bgm then
			var_0_0.music.bgm:pause()
		end
	end

	var_0_89 = var_0_89 + var_53_0

	var_0_128(var_53_0)
	var_0_56.tick(var_53_0, arg_53_2, arg_53_3, arg_53_1)

	if var_0_100.soldT then
		var_0_56.draw(arg_53_0, arg_53_1, var_53_0, arg_53_2, arg_53_3)

		return
	end

	if not var_0_87 then
		return
	end

	if not var_0_84 then
		var_0_84, var_0_85 = true, 0

		require("camera").holdBars(true)
	end

	var_0_85, var_0_101 = var_0_85 + var_53_0, var_0_101 + var_53_0

	if var_0_85 < var_0_6.black then
		var_0_131(arg_53_0, arg_53_1)
	else
		love.graphics.setColor(0, 0, 0, 1)
		love.graphics.rectangle("fill", 0, 0, arg_53_0, arg_53_1)
	end

	if var_0_85 >= var_0_6.heart and not var_0_102 and not var_0_121 then
		var_0_102 = true

		var_0_0.playSfx(var_0_0.sounds.heartbeat, false, var_0_42)
	end

	if var_0_85 >= var_0_6.eye then
		var_0_103 = true

		local var_53_1 = var_0_5.QUAKE
		local var_53_2 = 0
		local var_53_3 = 0

		if var_0_120 then
			if not var_0_121 then
				var_0_121, var_0_122 = 0, 1
				var_53_1.on, var_53_1.fall = false, {}

				var_0_0.sounds.heartbeat:stop()
			end

			var_0_121 = var_0_121 + var_53_0

			var_0_156(var_0_8.eaten)

			if var_0_121 >= var_0_8.eaten.endT then
				var_0_123 = true
			end
		elseif var_53_1.from then
			var_53_2, var_53_3 = var_53_1.tick(var_53_0, (var_0_110 - var_53_1.from + 1) / (#var_0_62 - var_53_1.from + 1), arg_53_0, arg_53_1)
		end

		if var_0_121 then
			love.graphics.setColor(0, 0, 0, 1)
			love.graphics.rectangle("fill", -50, -50, arg_53_0 + 100, arg_53_1 + 100)
		else
			local var_53_4 = arg_53_0 / 2 + var_53_2
			local var_53_5 = arg_53_1 * var_0_22 + var_53_3
			local var_53_6 = var_0_139(arg_53_0, arg_53_1, var_53_4, var_53_5, arg_53_2, arg_53_3, var_53_0, 1)

			var_53_1.draw(arg_53_0, var_53_4, var_53_5, var_53_2, var_53_3)

			var_0_104 = var_0_104 + var_53_0

			if not var_0_110 and var_0_104 >= var_0_6.talk then
				var_0_143()
			end

			var_0_146(var_53_0)

			if var_53_1.from and var_0_110 == #var_0_62 and var_0_113 and var_0_113 >= var_53_1.LAST_HOLD then
				var_0_143()
			end

			var_0_152(var_53_4, var_53_5 + var_0_21 / 2 * var_53_6)
		end
	end

	if var_0_90 and var_0_90 < var_0_60 then
		var_0_90 = var_0_90 + var_53_0

		local var_53_7 = (1 - var_0_1.clamp(var_0_90 / var_0_60, 0, 1))^2 * var_0_61

		love.graphics.setColor(0.88, 1, 0.96, var_53_7)
		love.graphics.rectangle("fill", -50, -50, arg_53_0 + 100, arg_53_1 + 100)
	end

	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_5
