local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("i18n").t
local var_0_3 = require("typewriter")
local var_0_4 = {}
local var_0_5 = "assets/sprites/ui/mrshrimp.png"
local var_0_6 = 210
local var_0_7 = -40
local var_0_8 = 175
local var_0_9 = 250
local var_0_10 = -40
local var_0_11 = 30
local var_0_12 = {
	0.78,
	0.71,
	0.42
}
local var_0_13 = 0.14
local var_0_14 = 0.14
local var_0_15 = {}
local var_0_16 = {
	y = 0,
	x = 0,
	s = 1
}

local function var_0_17()
	love.graphics.setShader(require("decal").alphaMaskShader())
	love.graphics.draw(var_0_16.img, var_0_16.x, var_0_16.y, 0, var_0_16.s, var_0_16.s)
	love.graphics.setShader()
end

local var_0_18 = 556
local var_0_19 = 55
local var_0_20 = 1.6
local var_0_21 = 2
local var_0_22 = 5
local var_0_23 = 7
local var_0_24 = 0.3
local var_0_25 = 0.18
local var_0_26 = {
	at = 20,
	lines = {
		"shrimp.ask_1",
		"shrimp.ask_2",
		"shrimp.ask_3"
	}
}
local var_0_27 = {
	at = 40,
	lines = {
		"shrimp.warn_1",
		"shrimp.warn_2",
		"shrimp.warn_3",
		"shrimp.warn_4"
	}
}
local var_0_28 = {
	at = 60,
	punish = true,
	lines = {
		"shrimp.punish_1",
		"shrimp.punish_2",
		"shrimp.punish_3",
		"shrimp.punish_4"
	}
}
local var_0_29 = {
	var_0_26,
	var_0_27,
	var_0_28
}
local var_0_30 = {
	[0] = {
		"shrimp.intro_1",
		"shrimp.intro_2",
		"shrimp.intro_3",
		"shrimp.intro_4",
		"shrimp.intro_5",
		"shrimp.intro_6"
	}
}
local var_0_31 = 0.3
local var_0_32 = 0.2
local var_0_33 = {
	upgrades = {
		"shrimp.upg_1",
		"shrimp.upg_2",
		"shrimp.upg_3",
		"shrimp.upg_4",
		"shrimp.upg_5"
	},
	lights = {
		"shrimp.deco_lights_1",
		"shrimp.deco_lights_2"
	},
	color = {
		"shrimp.deco_color_1",
		"shrimp.deco_color_2"
	},
	bunting = {
		"shrimp.deco_bunting_1",
		"shrimp.deco_bunting_2"
	},
	disco = {
		"shrimp.deco_disco_1",
		"shrimp.deco_disco_2"
	},
	mussel = {
		"shrimp.deco_mussel_1",
		"shrimp.deco_mussel_2",
		"shrimp.deco_mussel_3"
	},
	voucher = {
		"shrimp.voucher_1",
		"shrimp.voucher_2",
		"shrimp.voucher_3",
		"shrimp.voucher_4",
		"shrimp.voucher_5",
		"shrimp.voucher_6"
	},
	served = {
		"shrimp.served_1",
		"shrimp.served_2"
	},
	confess = {
		"shrimp.confess_1"
	},
	barnacles = {
		"shrimp.barnacles_1",
		"shrimp.barnacles_2",
		"shrimp.barnacles_3"
	},
	barnacles_again = {
		"shrimp.barnacles_again"
	},
	crust = {
		"shrimp.crust_1",
		"shrimp.crust_2",
		"shrimp.crust_3",
		"shrimp.crust_4",
		"shrimp.crust_5",
		"shrimp.crust_6"
	},
	empty = {
		"shrimp.empty_1",
		"shrimp.empty_2",
		"shrimp.empty_3",
		"shrimp.empty_4"
	},
	empty_early = {
		"shrimp.empty_1",
		"shrimp.empty_2",
		"shrimp.empty_3"
	},
	luck = {
		"shrimp.luck_1",
		"shrimp.luck_2",
		"shrimp.luck_3",
		"shrimp.luck_4"
	},
	company = {
		"shrimp.company_1",
		"shrimp.company_2",
		"shrimp.company_3",
		"shrimp.company_4"
	},
	legendary = {
		"shrimp.legend_1",
		"shrimp.legend_2",
		"shrimp.legend_3"
	},
	sartines = {
		"shrimp.sartines_1",
		"shrimp.sartines_2"
	},
	house = {
		"shrimp.house_1",
		"shrimp.house_2",
		"shrimp.house_3"
	},
	house_again_1 = {
		"shrimp.house_again_1"
	},
	house_again_2 = {
		"shrimp.house_again_2"
	},
	house_again_3 = {
		"shrimp.house_again_3"
	},
	rankup = {
		"shrimp.rankup"
	},
	company_rank = {
		"shrimp.company_1",
		"shrimp.company_2",
		"shrimp.company_3",
		"shrimp.company_4",
		"shrimp.newcans_company"
	},
	luckbuy = {
		"shrimp.luckbuy"
	},
	idle_1 = {
		"shrimp.idle1_1",
		"shrimp.idle1_2"
	},
	idle_2 = {
		"shrimp.idle2_1",
		"shrimp.idle2_2"
	},
	idle_punish = {
		"shrimp.idle3_1",
		"shrimp.idle3_2",
		"shrimp.idle3_3"
	},
	idle_again_1 = {
		"shrimp.idle_again_1"
	},
	idle_again_2 = {
		"shrimp.idle_again_2"
	},
	fiddle_1 = {
		"shrimp.fiddle_1"
	},
	fiddle_2 = {
		"shrimp.fiddle_2"
	},
	fiddle_3 = {
		"shrimp.fiddle_3"
	},
	john = {
		"shrimp.john_1"
	},
	barry = {
		"shrimp.barry_1"
	},
	angler = {
		"shrimp.angler_1"
	}
}
local var_0_34 = {
	"shrimp.grumble_1"
}
local var_0_35 = {}
local var_0_36 = {
	["shrimp.intro_2"] = {
		"shrimp.re_intro2_a",
		"shrimp.re_intro2_b"
	},
	["shrimp.intro_5"] = {
		"shrimp.re_intro5_a",
		"shrimp.re_intro5_b"
	},
	["shrimp.ask_3"] = {
		"shrimp.re_ask3_a",
		"shrimp.re_ask3_b"
	},
	["shrimp.warn_4"] = {
		"shrimp.re_warn4_a",
		"shrimp.re_warn4_b"
	},
	["shrimp.punish_3"] = {
		"shrimp.re_punish3_a",
		"shrimp.re_punish3_b"
	},
	["shrimp.served_1"] = {
		"shrimp.re_served1_a",
		"shrimp.re_served1_b"
	},
	["shrimp.upg_5"] = {
		"shrimp.re_upg5_a",
		"shrimp.re_upg5_b"
	},
	["shrimp.crust_6"] = {
		"shrimp.re_upg5_a",
		"shrimp.re_upg5_b"
	},
	["shrimp.voucher_6"] = {
		"shrimp.re_voucher6_a",
		"shrimp.re_voucher6_b"
	},
	["shrimp.confess_1"] = {
		"shrimp.re_confess1_a",
		"shrimp.re_confess1_b"
	},
	["shrimp.deco_mussel_2"] = {
		"shrimp.re_mussel2_a",
		"shrimp.re_mussel2_b"
	},
	["shrimp.john_1"] = {
		"shrimp.re_john1_a"
	},
	["shrimp.barry_1"] = {
		"shrimp.re_barry1_a"
	}
}
local var_0_37 = {
	["shrimp.re_warn4_a"] = "shrimp.ans_warn4_a",
	["shrimp.re_barry1_a"] = "shrimp.ans_barry1_a",
	["shrimp.re_ask3_a"] = "shrimp.ans_ask3_a",
	["shrimp.re_mussel2_b"] = "shrimp.ans_mussel2_b",
	["shrimp.re_mussel2_a"] = "shrimp.ans_mussel2_a",
	["shrimp.re_intro2_b"] = "shrimp.ans_intro2_b",
	["shrimp.re_intro2_a"] = "shrimp.ans_intro2_a",
	["shrimp.re_voucher6_b"] = "shrimp.ans_voucher6_b",
	["shrimp.re_ask3_b"] = "shrimp.ans_ask3_b",
	["shrimp.re_served1_b"] = "shrimp.ans_served1_b",
	["shrimp.re_served1_a"] = "shrimp.ans_served1_a",
	["shrimp.re_punish3_b"] = "shrimp.ans_punish3_b",
	["shrimp.re_punish3_a"] = "shrimp.ans_punish3_a",
	["shrimp.re_warn4_b"] = "shrimp.ans_warn4_b"
}
local var_0_38 = {
	["shrimp.re_upg5_a"] = function()
		require("scenes").switch("upgrades", {
			back = "game"
		})
	end,
	["shrimp.re_voucher6_a"] = function()
		require("scenes").switch("gamble", {
			back = "game"
		})
	end
}
local var_0_39 = 170
local var_0_40 = 8
local var_0_41 = 12
local var_0_42 = 6
local var_0_43 = 0.2
local var_0_44 = 0.07
local var_0_45 = 40
local var_0_46 = 0.4
local var_0_47 = 0.7
local var_0_48 = 0.14
local var_0_49 = 0.05
local var_0_50
local var_0_51 = 0.09
local var_0_52 = 0.04
local var_0_53 = 230
local var_0_54 = 10
local var_0_55 = 6
local var_0_56 = 36
local var_0_57 = 14
local var_0_58 = 16
local var_0_59 = 8
local var_0_60 = 0.18
local var_0_61 = 0.35
local var_0_62 = 0.35
local var_0_63 = 0.16
local var_0_64 = 90
local var_0_65 = 140
local var_0_66
local var_0_67
local var_0_68 = 0
local var_0_69
local var_0_70
local var_0_71
local var_0_72 = {}
local var_0_73
local var_0_74
local var_0_75
local var_0_76
local var_0_77
local var_0_78
local var_0_79
local var_0_80
local var_0_81
local var_0_82
local var_0_83 = 3.2
local var_0_84 = 0
local var_0_85
local var_0_86 = false
local var_0_87 = 0
local var_0_88 = false
local var_0_89 = 0.35
local var_0_90 = 0.6
local var_0_91 = 220
local var_0_92 = var_0_89 + var_0_90

local function var_0_93()
	return var_0_6 / var_0_1.images.mrShrimp:getWidth()
end

local function var_0_94()
	local var_5_0 = require("state")

	return var_5_0.shrimpGone or var_5_0.endingShown
end

local function var_0_95()
	local var_6_0 = require("state")

	return var_6_0.shrimpScared or (var_6_0.shrimpTold or -1) >= 0 or var_0_94()
end

local function var_0_96()
	if var_0_85 and var_0_85 < var_0_92 then
		local var_7_0 = math.max(0, var_0_85 - var_0_89) / var_0_90

		return (1 - var_0_0.easeOutBack(var_7_0)) * var_0_91
	end

	return 0
end

local function var_0_97()
	if var_0_85 and var_0_85 < var_0_89 then
		return var_0_0.easeOutBack(var_0_85 / var_0_89)
	end

	return 1
end

local function var_0_98(arg_9_0)
	return var_0_7, arg_9_0 - var_0_8 + math.sin(love.timer.getTime() * var_0_20) * var_0_21 + var_0_96() + require("idlepeek").cornerDrop()
end

local function var_0_99(arg_10_0)
	return math.exp(-arg_10_0 * 6) * math.cos(arg_10_0 * 24)
end

local function var_0_100()
	local var_11_0 = 0

	if var_0_67 then
		var_11_0 = var_11_0 + var_0_48 * var_0_99(var_0_67)
	end

	if var_0_50 then
		var_11_0 = var_11_0 + var_0_49 * var_0_99(var_0_50)
	end

	return 1 + var_11_0, 1 - var_11_0
end

local function var_0_101()
	return var_0_2(var_0_76[var_0_77])
end

local function var_0_102(arg_13_0)
	var_0_77, var_0_78 = arg_13_0

	var_0_80:open(var_0_101)

	var_0_69, var_0_70, var_0_71, var_0_72 = nil, nil, nil, {}
end

local function var_0_103()
	return var_0_76 and var_0_77 and var_0_36[var_0_76[var_0_77]]
end

local function var_0_104()
	return var_0_78 ~= nil and var_0_103() ~= nil and not var_0_70
end

local function var_0_105()
	var_0_76, var_0_77, var_0_73, var_0_81, var_0_82 = nil
end

local function var_0_106(arg_17_0, arg_17_1)
	var_0_76, var_0_79, var_0_81, var_0_82 = arg_17_0, 0, arg_17_0

	var_0_102(arg_17_1 or 1)
end

local var_0_107 = {
	{
		label = "INTRO",
		lines = var_0_30[0]
	},
	{
		label = "POKE: ASK",
		lines = var_0_26.lines
	},
	{
		label = "POKE: WARN",
		lines = var_0_27.lines
	},
	{
		punish = true,
		label = "WRITE-UP",
		lines = var_0_28.lines
	},
	{
		label = "GRUMBLE",
		lines = var_0_34
	}
}

for iter_0_0, iter_0_1 in ipairs({
	"upgrades",
	"voucher",
	"served",
	"lights",
	"color",
	"bunting",
	"disco",
	"mussel",
	"barnacles",
	"barnacles_again",
	"crust",
	"empty",
	"luck",
	"legendary",
	"company",
	"house",
	"house_again_1",
	"house_again_2",
	"house_again_3",
	"luckbuy",
	"rankup",
	"company_rank",
	"confess",
	"idle_1",
	"idle_2",
	"idle_again_1",
	"idle_again_2",
	"fiddle_1",
	"fiddle_2",
	"fiddle_3",
	"john",
	"barry",
	"sartines",
	"angler"
}) do
	var_0_107[#var_0_107 + 1] = {
		label = iter_0_1:upper():gsub("_", " "),
		lines = var_0_33[iter_0_1]
	}
end

var_0_107[#var_0_107 + 1] = {
	punish = true,
	label = "IDLE WRITE-UP",
	lines = var_0_33.idle_punish
}
var_0_107[#var_0_107 + 1] = {
	aside = true,
	label = "ASIDE (TEST)",
	lines = {
		"shrimp.rankup"
	}
}

function var_0_4.devTalks()
	return var_0_107
end

function var_0_4.devPlay(arg_19_0, arg_19_1)
	local var_19_0 = var_0_107[arg_19_0]

	if not var_19_0 then
		return
	end

	var_0_105()
	var_0_106(var_19_0.lines, arg_19_1)

	var_0_73, var_0_67 = var_19_0.punish, 0
	var_0_82 = var_19_0.aside
end

function var_0_4.devLineText(arg_20_0)
	return (var_0_2(arg_20_0):gsub("{%a+:([^}]*)}", "%1"):gsub("|", ""))
end

local function var_0_108()
	var_0_85 = 0

	var_0_1.playVoice(var_0_1.sounds.sweetSpot, 1.3, 0.5)
end

function var_0_4.slideBack()
	var_0_85 = var_0_89

	var_0_1.playVoice(var_0_1.sounds.sweetSpot, 1.3, 0.35)
end

local function var_0_109()
	return 1 + var_0_63 * var_0_0.smoothstep(var_0_84)
end

function var_0_4.talking()
	return var_0_76 ~= nil and not var_0_82
end

function var_0_4.takeSentence()
	local var_25_0 = var_0_74

	var_0_74 = nil

	return var_25_0
end

var_0_4.away = false

function var_0_4.wantsMusic()
	return var_0_4.talking() or var_0_4.holdsBench() or require("jumpscare").shrimpActive()
end

function var_0_4.isGone()
	return var_0_94()
end

function var_0_4.available()
	return not var_0_94() and var_0_95()
end

local var_0_110

function var_0_4.queueTalk(arg_29_0, arg_29_1)
	if not var_0_33[arg_29_0] or var_0_94() then
		return
	end

	if arg_29_1 then
		var_0_110 = var_0_33[arg_29_0]
	end

	for iter_29_0, iter_29_1 in ipairs(var_0_35) do
		if iter_29_1 == var_0_33[arg_29_0] then
			return
		end
	end

	var_0_35[#var_0_35 + 1] = var_0_33[arg_29_0]
end

local var_0_111 = false

function var_0_4.barnacleRefusal()
	if var_0_4.away or not var_0_4.available() then
		return
	end

	for iter_30_0, iter_30_1 in ipairs(var_0_35) do
		if iter_30_1 == var_0_33.barnacles or iter_30_1 == var_0_33.barnacles_again then
			return
		end
	end

	var_0_4.queueTalk(var_0_111 and "barnacles_again" or "barnacles")

	var_0_111 = true
end

local var_0_112 = 0

function var_0_4.onTheHouse()
	if var_0_4.away or not var_0_4.available() then
		return
	end

	local var_31_0 = require("state")

	if not var_31_0.houseShown then
		var_31_0.houseShown = true

		var_0_4.queueTalk("house", true)

		return
	end

	var_0_112 = var_0_112 % 3 + 1

	var_0_4.queueTalk("house_again_" .. var_0_112, true)
end

function var_0_4.idleTalk(arg_32_0)
	if var_0_94() then
		return
	end

	if arg_32_0 == 1 then
		var_0_4.queueTalk("idle_1")
	elseif arg_32_0 == 2 then
		var_0_4.queueTalk("idle_2")
	elseif not require("state").shrimpPunished and not require("net").started then
		var_0_4.queueTalk("idle_punish")
	else
		var_0_4.queueTalk(arg_32_0 % 2 == 1 and "idle_again_1" or "idle_again_2")
	end
end

local var_0_113 = 240
local var_0_114 = -math.huge

function var_0_4.fiddleTalk()
	if not var_0_4.available() or var_0_4.away or require("net").started then
		return
	end

	local var_33_0 = require("state")
	local var_33_1 = love.timer.getTime()

	if var_33_0.fiddleTold >= 3 or var_33_1 < var_0_114 then
		return
	end

	var_0_114 = var_33_1 + var_0_113
	var_33_0.fiddleTold = var_33_0.fiddleTold + 1

	require("save").markDirty()
	var_0_4.queueTalk("fiddle_" .. var_33_0.fiddleTold)
end

function var_0_4.noticeDeco(arg_34_0)
	if not var_0_33[arg_34_0] or var_0_94() then
		return
	end

	if require("deco").firstUse(arg_34_0) then
		var_0_4.queueTalk(arg_34_0)
	end
end

local function var_0_115(arg_35_0)
	var_0_70, var_0_71, var_0_69 = arg_35_0, 0, arg_35_0

	var_0_1.playVoice(var_0_1.sounds.typeBlip, 1.4, 0.35)
end

local function var_0_116()
	if var_0_77 < #var_0_76 then
		var_0_102(var_0_77 + 1)
	elseif var_0_73 then
		var_0_105()

		var_0_74 = true

		var_0_1.playVoice(var_0_1.sounds.sweetSpot, 0.7, 0.5)
	else
		if var_0_81 == var_0_33.crust or var_0_81 == var_0_33.barnacles or var_0_81 == var_0_33.barnacles_again then
			require("state").scraperShown = true

			require("save").markDirty()
		end

		var_0_105()
	end
end

local function var_0_117()
	if not var_0_78 then
		var_0_80:finish()

		var_0_78 = 0
	elseif var_0_70 then
		return
	elseif var_0_103() then
		var_0_115(var_0_69 or 1)
	else
		var_0_116()
	end
end

function var_0_4.moveChoice(arg_38_0)
	if not var_0_104() then
		return false
	end

	local var_38_0 = #var_0_103()

	var_0_69 = var_0_69 and (var_0_69 - 1 + arg_38_0) % var_38_0 + 1 or arg_38_0 > 0 and 1 or var_38_0

	return true
end

function var_0_4.advance()
	if not var_0_76 or var_0_82 then
		return false
	end

	var_0_117()

	return true
end

local function var_0_118(arg_40_0, arg_40_1, arg_40_2)
	local var_40_0 = var_0_109()

	return var_0_64 + (arg_40_0 - var_0_64) / var_40_0, arg_40_2 - var_0_65 + (arg_40_1 - (arg_40_2 - var_0_65)) / var_40_0
end

local function var_0_119(arg_41_0, arg_41_1, arg_41_2)
	if not var_0_104() then
		return nil
	end

	arg_41_0, arg_41_1 = var_0_118(arg_41_0, arg_41_1, arg_41_2)

	for iter_41_0, iter_41_1 in ipairs(var_0_72) do
		if arg_41_0 >= iter_41_1.x and arg_41_0 <= iter_41_1.x + iter_41_1.w + var_0_55 and arg_41_1 >= iter_41_1.y and arg_41_1 <= iter_41_1.y + iter_41_1.h then
			return iter_41_0
		end
	end
end

local function var_0_120(arg_42_0, arg_42_1, arg_42_2)
	local var_42_0 = var_0_1.images.mrShrimp
	local var_42_1, var_42_2 = var_0_98(arg_42_2)
	local var_42_3 = var_0_93()
	local var_42_4 = math.floor((arg_42_0 - var_42_1) / var_42_3)
	local var_42_5 = math.floor((arg_42_1 - var_42_2) / var_42_3)

	if var_42_4 < 0 or var_42_5 < 0 or var_42_4 >= var_42_0:getWidth() or var_42_5 >= var_42_0:getHeight() then
		return false
	end

	var_0_66 = var_0_66 or love.image.newImageData(var_0_5)

	local var_42_6, var_42_7, var_42_8, var_42_9 = var_0_66:getPixel(var_42_4, var_42_5)

	return var_42_9 > 0.3
end

function var_0_4.hit(arg_43_0, arg_43_1, arg_43_2)
	if not var_0_85 or var_0_85 < var_0_92 then
		return false
	end

	if var_0_4.away or var_0_94() then
		return false
	end

	arg_43_0, arg_43_1 = var_0_118(arg_43_0, arg_43_1, arg_43_2)

	return var_0_120(arg_43_0, arg_43_1, arg_43_2)
end

function var_0_4.press(arg_44_0, arg_44_1, arg_44_2)
	if var_0_104() then
		local var_44_0 = var_0_119(arg_44_0, arg_44_1, arg_44_2)

		if var_44_0 then
			var_0_115(var_44_0)
		end

		return true
	end

	local var_44_1 = var_0_4.hit(arg_44_0, arg_44_1, arg_44_2)

	if var_0_82 then
		if not var_44_1 then
			return false
		end

		var_0_105()
	end

	if not var_44_1 and not var_0_76 then
		return false
	end

	if var_44_1 then
		var_0_67 = 0

		var_0_1.playVoice(var_0_1.sounds.sweetSpot, 1.5 + math.min(var_0_68, 20) * 0.02 + love.math.random() * 0.2, 0.45)
	end

	if var_0_76 then
		var_0_117()
	else
		var_0_68 = var_0_68 + 1

		if var_0_68 == var_0_26.at then
			require("achievements").emit({
				type = "shrimp_annoyed"
			})
		end

		if require("state").shrimpPunished then
			if var_0_68 == var_0_26.at and not var_0_75 then
				var_0_75 = true

				var_0_106(var_0_34)
			end
		else
			for iter_44_0, iter_44_1 in ipairs(var_0_29) do
				if var_0_68 == iter_44_1.at then
					if iter_44_1.punish and require("net").started then
						var_0_106(var_0_34)
					else
						var_0_106(iter_44_1.lines)

						var_0_73 = iter_44_1.punish
					end
				end
			end
		end
	end

	return true
end

function var_0_4.hover(arg_45_0, arg_45_1, arg_45_2)
	local var_45_0 = var_0_119(arg_45_0, arg_45_1, arg_45_2)

	if var_45_0 then
		var_0_69 = var_45_0

		return true
	end

	return var_0_4.hit(arg_45_0, arg_45_1, arg_45_2)
end

local function var_0_121()
	if var_0_94() then
		return nil
	end

	if (require("state").shrimpTold or -1) < 0 then
		return 0
	end
end

function var_0_4.holdsBench()
	if not var_0_95() or var_0_4.away then
		return false
	end

	if var_0_121() ~= nil then
		return true
	end

	if var_0_110 then
		for iter_47_0, iter_47_1 in ipairs(var_0_35) do
			if iter_47_1 == var_0_110 then
				return true
			end
		end

		var_0_110 = nil
	end

	return false
end

function var_0_4.asideShowing()
	return var_0_82 == true
end

function var_0_4.busyWith(arg_49_0)
	local var_49_0 = var_0_33[arg_49_0]

	if not var_49_0 then
		return false
	end

	if var_0_81 == var_49_0 and not var_0_82 then
		return true
	end

	for iter_49_0, iter_49_1 in ipairs(var_0_35) do
		if iter_49_1 == var_49_0 then
			return true
		end
	end

	return false
end

function var_0_4.leaning()
	return var_0_84 > 0
end

local function var_0_122(arg_51_0)
	if var_0_67 then
		var_0_67 = var_0_67 + arg_51_0

		if var_0_67 >= var_0_47 then
			var_0_67 = nil
		end
	end

	if var_0_50 then
		var_0_50 = var_0_50 + arg_51_0

		if var_0_50 >= var_0_47 then
			var_0_50 = nil
		end
	end
end

var_0_80 = var_0_3.new({
	width = var_0_53 - var_0_54 * 2,
	onLetter = function(arg_52_0, arg_52_1, arg_52_2)
		if arg_52_1.ch ~= " " and (arg_52_0 == 1 or arg_52_2[arg_52_0 - 1].ch == " ") then
			var_0_50 = 0
		end

		if arg_52_0 % 2 == 0 and arg_52_1.ch ~= " " then
			local var_52_0 = 0.88 + arg_52_1.ch:byte(1) % 9 * 0.035

			if arg_52_1.fx == "sad" then
				var_52_0 = var_52_0 * 0.82
			elseif var_0_3.EMPH[arg_52_1.fx] then
				var_52_0 = var_52_0 * 0.9
			elseif arg_52_1.fx == "shake" or arg_52_1.fx == "tremble" then
				var_52_0 = var_52_0 * (0.95 + love.math.random() * 0.15)
			end

			var_0_1.playVoice(var_0_1.sounds.shrimpVoice, var_52_0, var_0_25)
		end
	end
})

local function var_0_123(arg_53_0)
	if not var_0_76 then
		return
	end

	var_0_79 = math.min(var_0_60, var_0_79 + arg_53_0)

	var_0_80:update(arg_53_0)

	if not var_0_78 then
		if var_0_80.done then
			var_0_78 = 0
		end
	else
		var_0_78 = var_0_78 + arg_53_0

		if var_0_70 then
			var_0_71 = var_0_71 + arg_53_0

			if var_0_71 >= var_0_46 then
				local var_53_0 = var_0_103()[var_0_70]
				local var_53_1 = var_0_38[var_53_0]

				if var_0_37[var_53_0] then
					local var_53_2 = {}

					for iter_53_0 = 1, var_0_77 do
						var_53_2[iter_53_0] = var_0_76[iter_53_0]
					end

					var_53_2[var_0_77 + 1] = var_0_37[var_53_0]

					for iter_53_1 = var_0_77 + 1, #var_0_76 do
						var_53_2[#var_53_2 + 1] = var_0_76[iter_53_1]
					end

					var_0_76 = var_53_2
				end

				var_0_116()

				if var_53_1 then
					var_53_1()
				end
			end
		end
	end
end

function var_0_4.update(arg_54_0)
	if var_0_85 then
		var_0_85 = math.min(var_0_92, var_0_85 + arg_54_0)
	end

	var_0_122(arg_54_0)

	local var_54_0 = var_0_4.talking()

	var_0_84 = var_0_0.clamp(var_0_84 + (var_54_0 and arg_54_0 or -arg_54_0) / var_0_61, 0, 1)

	if var_0_4.available() and not var_0_4.away then
		local var_54_1 = require("state")

		if var_54_1.crustShown and not var_54_1.scraperShown and var_0_81 ~= var_0_33.crust and not require("upgrades").hasScraper() then
			var_0_4.queueTalk("crust", true)
		end
	end

	if (not var_0_76 or var_0_82) and not var_0_4.away and var_0_85 == var_0_92 and not var_0_88 and not require("idlepeek").busy() then
		local var_54_2 = var_0_121()
		local var_54_3 = not var_54_2 and var_0_35[1]

		var_0_87 = (var_54_2 or var_54_3) and var_0_87 + arg_54_0 or 0

		if var_54_2 and var_0_87 >= var_0_31 then
			var_0_87 = 0

			local var_54_4 = require("state")

			var_54_4.shrimpTold = var_54_2

			require("save").markDirty()

			local var_54_5 = var_0_30[var_54_2]

			if var_54_2 == 0 and not var_54_4.rankupShown and var_54_4.level() < 1 and not require("net").started then
				var_54_5 = {
					unpack(var_54_5)
				}
				var_54_5[#var_54_5 + 1] = "shrimp.intro_newcans"
				var_54_4.rankupShown = true
			end

			var_0_106(var_54_5)

			var_0_67 = 0
		elseif var_54_3 and var_0_87 >= var_0_32 then
			var_0_87, var_0_67 = 0, 0

			table.remove(var_0_35, 1)
			var_0_106(var_54_3)

			var_0_73 = var_54_3 == var_0_33.idle_punish and not require("state").shrimpPunished
		end
	else
		var_0_87 = 0
	end

	var_0_123(arg_54_0)

	if var_0_82 and var_0_78 and var_0_78 >= var_0_83 then
		var_0_105()
	end

	require("shrimpchat").update()
end

function var_0_4.reset()
	var_0_67, var_0_76, var_0_77, var_0_84, var_0_82 = nil, nil, nil, 0
	var_0_73, var_0_74, var_0_75 = nil
	var_0_35 = {}
	var_0_68 = 0
	var_0_4.away = false
end

local function var_0_124(arg_56_0, arg_56_1, arg_56_2, arg_56_3)
	local var_56_0 = arg_56_1 + math.sin(love.timer.getTime() * 6) * arg_56_2 * 0.35

	love.graphics.setColor(1, 1, 1, 0.85 * math.min(1, arg_56_3 / 0.25))
	love.graphics.polygon("fill", arg_56_0 - arg_56_2, var_56_0 - arg_56_2, arg_56_0 + arg_56_2, var_56_0 - arg_56_2, arg_56_0, var_56_0 + arg_56_2 * 0.3)
end

local var_0_125
local var_0_126
local var_0_127
local var_0_128

require("i18n").onChange(function()
	var_0_125 = nil
end)

local function var_0_129(arg_58_0, arg_58_1, arg_58_2, arg_58_3)
	local var_58_0 = var_0_103()

	if not var_58_0 or not var_0_78 then
		return
	end

	local var_58_1 = var_0_1.fonts.small

	if var_0_125 ~= var_58_0 or var_0_126 ~= var_58_1 then
		local var_58_2 = var_58_1:getHeight() + 2

		var_0_127, var_0_128, var_0_125, var_0_126 = {}, 0, var_58_0, var_58_1

		for iter_58_0, iter_58_1 in ipairs(var_58_0) do
			local var_58_3 = var_0_2(iter_58_1)
			local var_58_4, var_58_5 = var_58_1:getWrap(var_58_3, var_0_39)
			local var_58_6 = {
				text = var_58_3,
				w = var_58_4 + var_0_40 * 2,
				h = #var_58_5 * var_58_2 + var_0_40 * 2
			}

			var_0_127[iter_58_0] = var_58_6
			var_0_128 = var_0_128 + var_58_6.h + (iter_58_0 > 1 and var_0_42 or 0)
		end
	end

	local var_58_7 = arg_58_0 + arg_58_2 + var_0_55 + var_0_41
	local var_58_8 = arg_58_1 + arg_58_3 - var_0_128

	love.graphics.setFont(var_58_1)

	for iter_58_2, iter_58_3 in ipairs(var_0_127) do
		local var_58_9 = var_0_72[iter_58_2] or {}

		var_58_9.x, var_58_9.y, var_58_9.w, var_58_9.h = var_58_7, var_58_8, iter_58_3.w, iter_58_3.h
		var_0_72[iter_58_2] = var_58_9

		local var_58_10 = var_0_0.clamp((var_0_78 - (iter_58_2 - 1) * var_0_44) / var_0_43, 0, 1)
		local var_58_11 = var_0_0.easeOutCubic(var_58_10)
		local var_58_12 = var_58_10

		if var_0_70 and var_0_70 ~= iter_58_2 then
			var_58_12 = var_58_12 * math.max(0, 1 - var_0_71 / 0.15)
		end

		local var_58_13 = (var_0_70 or var_0_69) == iter_58_2
		local var_58_14 = var_58_7 + (1 - var_58_11) * var_0_45 - (var_58_13 and 6 or 0)

		if var_58_12 > 0 then
			love.graphics.setColor(1, 1, 1, var_58_12)
			love.graphics.polygon("fill", var_58_14, var_58_8 + iter_58_3.h, var_58_14 + iter_58_3.w, var_58_8 + iter_58_3.h, var_58_14 + iter_58_3.w + var_0_55, var_58_8, var_58_14 + var_0_55, var_58_8)

			if var_58_13 then
				love.graphics.setColor(0, 0, 0, var_58_12)
				love.graphics.setLineWidth(2)
				love.graphics.polygon("line", var_58_14 + 2, var_58_8 + iter_58_3.h - 2, var_58_14 + iter_58_3.w - 2, var_58_8 + iter_58_3.h - 2, var_58_14 + iter_58_3.w + var_0_55 - 2, var_58_8 + 2, var_58_14 + var_0_55 + 2, var_58_8 + 2)
				love.graphics.setLineWidth(1)
			end

			love.graphics.setColor(0, 0, 0, var_58_12)
			love.graphics.printf(iter_58_3.text, var_58_14 + var_0_55 / 2 + var_0_40, var_58_8 + var_0_40, var_0_39, "left")
		end

		var_58_8 = var_58_8 + iter_58_3.h + var_0_42
	end

	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_130(arg_59_0, arg_59_1)
	local var_59_0, var_59_1 = var_0_80:size()
	local var_59_2 = math.max(60, var_59_0 + var_0_54 * 2)
	local var_59_3 = var_0_54 + var_59_1 + var_0_54
	local var_59_4 = arg_59_0 + var_0_56
	local var_59_5 = arg_59_1 - var_0_57 - var_59_3
	local var_59_6 = var_0_0.easeOutBack(var_0_79 / var_0_60)

	love.graphics.push()
	love.graphics.translate(arg_59_0, arg_59_1)
	love.graphics.scale(var_59_6, var_59_6)
	love.graphics.translate(-arg_59_0, -arg_59_1)
	love.graphics.setColor(0, 0, 0, 1)
	love.graphics.polygon("fill", var_59_4, var_59_5 + var_59_3, var_59_4 + var_59_2, var_59_5 + var_59_3, var_59_4 + var_59_2 + var_0_55, var_59_5, var_59_4 + var_0_55, var_59_5)
	love.graphics.polygon("fill", var_59_4 + 6, var_59_5 + var_59_3 - 1, var_59_4 + 24, var_59_5 + var_59_3 - 1, arg_59_0 + var_0_58, arg_59_1 - var_0_59)
	var_0_80:draw(var_59_4 + var_0_55 / 2 + var_0_54, var_59_5 + var_0_54)

	if var_0_78 and not var_0_103() and not var_0_82 then
		var_0_124(var_59_4 + var_59_2 - 9, var_59_5 + var_59_3 - 6, 4, var_0_78)
	end

	love.graphics.pop()
	var_0_129(var_59_4, var_59_5, var_59_2, var_59_3)
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_131(arg_60_0, arg_60_1)
	local var_60_0 = var_0_1.images.mrShrimp
	local var_60_1 = var_0_1.images.mrShrimpBack
	local var_60_2 = var_0_97()

	if var_60_2 > 0 and not arg_60_1 then
		love.graphics.push()
		love.graphics.translate(0, arg_60_0)
		love.graphics.scale(var_60_2, var_60_2)
		love.graphics.translate(0, -arg_60_0)

		local var_60_3 = var_0_9 / var_60_1:getWidth()
		local var_60_4 = var_0_10
		local var_60_5 = arg_60_0 + var_0_11 - var_60_1:getHeight() * var_60_3

		love.graphics.setColor(var_0_12[1], var_0_12[2], var_0_12[3], 1)
		love.graphics.draw(var_60_1, var_60_4, var_60_5, 0, var_60_3, var_60_3)

		var_0_16.img, var_0_16.x, var_0_16.y, var_0_16.s = var_60_1, var_60_4, var_60_5, var_60_3

		love.graphics.stencil(var_0_17, "replace", 1)
		love.graphics.setStencilTest("equal", 1)
		require("patternfill").draw(var_0_1.images.stripePattern, var_0_15, "back", var_60_4, var_60_5, var_60_1:getWidth() * var_60_3, var_60_1:getHeight() * var_60_3, var_0_13, var_0_14, true)
		love.graphics.setStencilTest()
		love.graphics.setColor(1, 1, 1, 1)
		love.graphics.pop()
	end

	if var_0_94() or var_0_4.away and not arg_60_1 then
		return
	end

	if not arg_60_1 and require("idlepeek").hidesCorner() then
		return
	end

	local var_60_6, var_60_7 = var_0_98(arg_60_0)
	local var_60_8 = var_0_93()
	local var_60_9, var_60_10 = var_0_100()
	local var_60_11 = var_60_6 + var_0_6 / 2
	local var_60_12 = arg_60_0

	love.graphics.push()
	love.graphics.translate(var_60_11, var_60_12)
	love.graphics.scale(var_60_9, var_60_10)
	love.graphics.translate(-var_60_11, -var_60_12)
	love.graphics.setColor(0, 0, 0, var_0_24)
	love.graphics.draw(var_60_0, var_60_6 + var_0_22, var_60_7 + var_0_23, 0, var_60_8, var_60_8)
	love.graphics.setColor(1, 1, 1, 1)

	local var_60_13 = var_0_76 and not var_0_78 and var_0_80.wait <= 0
	local var_60_14 = var_60_0

	if var_60_13 and var_0_80.t % (var_0_51 + var_0_52) < var_0_51 then
		var_60_14 = var_0_1.images.mrShrimpTalk
	end

	love.graphics.draw(var_60_14, var_60_6, var_60_7, 0, var_60_8, var_60_8)
	love.graphics.pop()

	if var_0_76 and not var_0_82 then
		var_0_130(var_60_6 + var_0_18 * var_60_8, var_60_7 + var_0_19 * var_60_8)
	end
end

function var_0_4.draw(arg_61_0, arg_61_1)
	var_0_88 = arg_61_1 and true or false

	if not var_0_95() then
		var_0_85, var_0_86 = nil, true

		return
	end

	if not var_0_85 and var_0_94() then
		var_0_85 = var_0_92
	end

	if not var_0_85 then
		if arg_61_1 or require("jumpscare").covering() then
			return
		end

		if var_0_86 then
			var_0_108()
		else
			var_0_85 = var_0_92
		end
	end

	if var_0_84 <= 0 and not arg_61_1 then
		var_0_131(arg_61_0)
	end
end

function var_0_4.overCorner(arg_62_0, arg_62_1, arg_62_2, arg_62_3)
	if not var_0_95() then
		return false
	end

	arg_62_3 = arg_62_3 or 0

	return arg_62_0 <= var_0_10 + var_0_9 + arg_62_3 and arg_62_1 >= arg_62_2 - var_0_8 - arg_62_3
end

function var_0_4.pushZoom(arg_63_0)
	if var_0_84 <= 0 then
		return false
	end

	local var_63_0 = var_0_109()
	local var_63_1 = arg_63_0 - var_0_65

	love.graphics.push()
	love.graphics.translate(var_0_64, var_63_1)
	love.graphics.scale(var_63_0, var_63_0)
	love.graphics.translate(-var_0_64, -var_63_1)

	return true
end

function var_0_4.drawOverlay(arg_64_0, arg_64_1, arg_64_2, arg_64_3)
	if arg_64_3 and var_0_76 then
		var_0_105()
	end

	if var_0_84 > 0 then
		love.graphics.setColor(0, 0, 0, var_0_62 * var_0_0.smoothstep(var_0_84))
		love.graphics.rectangle("fill", -50, -50, arg_64_0 + 100, arg_64_1 + 100)
		var_0_131(arg_64_1)
	end

	if var_0_82 and var_0_76 then
		local var_64_0, var_64_1 = var_0_98(arg_64_1)
		local var_64_2 = var_0_93()

		var_0_130(var_64_0 + var_0_18 * var_64_2, var_64_1 + var_0_19 * var_64_2)
	end

	if arg_64_2 then
		love.graphics.pop()
	end

	love.graphics.setColor(1, 1, 1, 1)
end

local var_0_132 = 3.2

function var_0_4.roomEnter()
	var_0_105()

	var_0_84, var_0_67, var_0_50 = 0
	var_0_85 = var_0_92
end

function var_0_4.roomLeave()
	var_0_105()
end

function var_0_4.roomUpdate(arg_67_0)
	var_0_122(arg_67_0)
	var_0_123(arg_67_0)

	if var_0_76 and var_0_78 and var_0_78 >= var_0_132 then
		var_0_105()
	end
end

function var_0_4.roomDraw(arg_68_0)
	var_0_131(arg_68_0, true)
end

function var_0_4.drawBacking(arg_69_0, arg_69_1, arg_69_2, arg_69_3, arg_69_4, arg_69_5)
	love.graphics.setColor(var_0_12[1], var_0_12[2], var_0_12[3], 1)
	love.graphics.rectangle("fill", arg_69_0, arg_69_1, arg_69_2, arg_69_3)
	require("patternfill").draw(var_0_1.images.stripePattern, var_0_15, "room", arg_69_0, arg_69_1, arg_69_2, arg_69_3, var_0_13, var_0_14, nil, nil, 0, -(arg_69_4 or 0) / var_0_13, -(arg_69_5 or 0) / var_0_13)
	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_4.roomHit(arg_70_0, arg_70_1, arg_70_2)
	return not var_0_94() and var_0_120(arg_70_0, arg_70_1, arg_70_2)
end

function var_0_4.roomSay(arg_71_0)
	var_0_105()
	var_0_106({
		arg_71_0
	})
end

function var_0_4.roomPoke(arg_72_0)
	var_0_67 = 0

	var_0_1.playVoice(var_0_1.sounds.sweetSpot, 1.5 + love.math.random() * 0.2, 0.45)
	var_0_4.roomSay(arg_72_0)
end

return var_0_4
