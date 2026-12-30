local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("resources")
local var_0_3 = require("state")
local var_0_4 = require("button")
local var_0_5 = require("cases")
local var_0_6 = require("tin")
local var_0_7 = require("viewport")
local var_0_8 = require("background")
local var_0_9 = require("keyart")
local var_0_10 = require("i18n").t
local var_0_11 = {}
local var_0_12 = 456
local var_0_13 = 200
local var_0_14 = 0.2

var_0_11.TIN_SCALE = var_0_14

local var_0_15 = 0.13
local var_0_16 = 10
local var_0_17 = 3
local var_0_18 = 16
local var_0_19 = 10
local var_0_20 = 8
local var_0_21 = 16
local var_0_22 = 16
local var_0_23 = 70
local var_0_24 = 0
local var_0_25 = 0
local var_0_26 = 0
local var_0_27 = 0
local var_0_28 = 16
local var_0_29 = 122
local var_0_30 = 56
local var_0_31 = 12
local var_0_32 = 8
local var_0_33 = {
	1,
	5,
	10,
	20
}
local var_0_34 = 1

local function var_0_35()
	return require("upgrades").hasOpener()
end

function var_0_11.buyQty()
	if not var_0_35() then
		return 1
	end

	return var_0_33[var_0_34]
end

function var_0_11.affordable(arg_3_0)
	return var_0_5.canBuy(arg_3_0, var_0_11.qtyFor(arg_3_0))
end

function var_0_11.qtyFor(arg_4_0)
	return arg_4_0 and arg_4_0.sarduun and 1 or var_0_11.buyQty()
end

local var_0_36 = 30
local var_0_37 = 20
local var_0_38 = 4

local function var_0_39(arg_5_0)
	local var_5_0 = #var_0_33 * var_0_36 + (#var_0_33 - 1) * var_0_38

	return var_0_24 + var_0_26 - 14 - var_5_0 + (arg_5_0 - 1) * (var_0_36 + var_0_38), var_0_25 + 6, var_0_36, var_0_37
end

function var_0_11.qtyAt(arg_6_0, arg_6_1)
	if var_0_26 <= 0 or not var_0_35() then
		return nil
	end

	for iter_6_0 = 1, #var_0_33 do
		local var_6_0, var_6_1, var_6_2, var_6_3 = var_0_39(iter_6_0)

		if var_6_0 <= arg_6_0 and arg_6_0 <= var_6_0 + var_6_2 and var_6_1 <= arg_6_1 and arg_6_1 <= var_6_1 + var_6_3 then
			return iter_6_0
		end
	end

	return nil
end

function var_0_11.qtyClick(arg_7_0, arg_7_1)
	local var_7_0 = var_0_11.qtyAt(arg_7_0, arg_7_1)

	if not var_7_0 then
		return false
	end

	var_0_34 = var_7_0

	var_0_2.playSfx(var_0_2.sounds.btnClick, true)

	return true
end

local var_0_40

local function var_0_41()
	local var_8_0 = #var_0_33 * var_0_36 + (#var_0_33 - 1) * var_0_38

	return var_0_24 + var_0_26 - 14 - var_8_0, var_0_25 + 6 + var_0_37 + 6, var_8_0
end

local var_0_42 = 44
local var_0_43 = {
	{
		name = "GEORGE",
		tip = "stall.george_tip",
		key = "georgeOn",
		icon = "george",
		owned = function()
			return require("upgrades").hasTentacle()
		end
	}
}
local var_0_44
local var_0_45 = 0

local function var_0_46(arg_10_0)
	local var_10_0, var_10_1, var_10_2 = var_0_41()

	return var_10_0 + var_10_2 - arg_10_0 * var_0_42 - (arg_10_0 - 1) * var_0_38, var_10_1, var_0_42, var_0_42
end

function var_0_11.armAt(arg_11_0, arg_11_1)
	if var_0_26 <= 0 then
		return nil
	end

	for iter_11_0, iter_11_1 in ipairs(var_0_43) do
		if iter_11_1.owned() then
			local var_11_0, var_11_1, var_11_2, var_11_3 = var_0_46(iter_11_0)

			if var_11_0 <= arg_11_0 and arg_11_0 <= var_11_0 + var_11_2 and var_11_1 <= arg_11_1 and arg_11_1 <= var_11_1 + var_11_3 then
				return iter_11_0
			end
		end
	end

	return nil
end

function var_0_11.feedAnchor()
	if var_0_26 <= 0 then
		return nil
	end

	return var_0_24 + 4, var_0_25 + 6
end

function var_0_11.armClick(arg_13_0, arg_13_1)
	local var_13_0 = var_0_11.armAt(arg_13_0, arg_13_1)

	if not var_13_0 then
		return false
	end

	local var_13_1 = require("prefs")

	var_13_1.set(var_0_43[var_13_0].key, var_13_1.get(var_0_43[var_13_0].key) == false)
	var_0_2.playSfx(var_0_2.sounds.btnClick, true)

	return true
end

local function var_0_47()
	local var_14_0 = require("prefs")

	for iter_14_0, iter_14_1 in ipairs(var_0_43) do
		if iter_14_1.owned() then
			local var_14_1, var_14_2, var_14_3, var_14_4 = var_0_46(iter_14_0)
			local var_14_5 = var_14_0.get(iter_14_1.key) ~= false
			local var_14_6 = var_0_2.images.upgradeIcons[iter_14_1.icon]

			if var_14_6 then
				if var_14_5 then
					love.graphics.setColor(1, 1, 1, 1)
				else
					love.graphics.setColor(0.42, 0.42, 0.48, 0.85)
				end

				love.graphics.draw(var_14_6, var_14_1, var_14_2, 0, var_14_3 / var_14_6:getWidth(), var_14_4 / var_14_6:getHeight())
			end

			if var_14_5 then
				var_0_4.drawMarching(var_14_1, var_14_2, var_14_3, var_14_4)
			else
				math.randomseed(953 + iter_14_0)
				var_0_0.setInk(0.4)
				love.graphics.setLineWidth(1.4)
				var_0_1.sketchRect(var_14_1, var_14_2, var_14_3, var_14_4, 0.35, 1)
				love.graphics.setLineWidth(1.6)
			end

			love.graphics.setColor(1, 1, 1, 1)
		end
	end
end

local function var_0_48()
	local var_15_0 = var_0_44 and var_0_43[var_0_44]

	if var_0_45 <= 0.01 or not var_15_0 or not var_15_0.owned() then
		return
	end

	local var_15_1 = require("prefs").get(var_15_0.key) ~= false
	local var_15_2 = var_15_1 and var_0_10("stall.click_off") or var_0_10("stall.click_on")
	local var_15_3, var_15_4, var_15_5, var_15_6 = var_0_46(var_0_44)

	var_0_4.drawToggleTip(var_0_10(var_15_1 and "stall.arm_on" or "stall.arm_off", var_15_0.name), var_15_1, {
		{
			var_0_10(var_15_0.tip),
			0.8
		},
		{
			var_15_2,
			0.55
		}
	}, var_0_45, 4481, function(arg_16_0, arg_16_1)
		return var_15_3 - 10 - arg_16_0 - (1 - var_0_45) * 6, var_15_4 + var_15_6 / 2 - arg_16_1 / 2
	end)
end

function var_0_11.noteBought(arg_17_0)
	var_0_40 = arg_17_0
end

function var_0_11.padHome()
	return var_0_40
end

local var_0_49 = 0
local var_0_50 = 0
local var_0_51 = 60
local var_0_52
local var_0_53 = 1.7
local var_0_54 = 0.5
local var_0_55 = 0.06
local var_0_56 = 0
local var_0_57 = -1
local var_0_58 = 0
local var_0_59 = 8
local var_0_60 = 9
local var_0_61 = 10
local var_0_62 = 8
local var_0_63
local var_0_64 = 0

local function var_0_65(arg_19_0)
	local var_19_0 = var_0_24 + var_0_26 - var_0_60
	local var_19_1 = var_0_25 + var_0_61
	local var_19_2 = var_0_27 - var_0_61 * 2
	local var_19_3 = math.max(28, var_19_2 * math.min(1, var_19_2 / math.max(1, arg_19_0.contentH)))
	local var_19_4 = var_19_1 + (var_19_2 - var_19_3) * var_0_0.clamp(var_0_49 / math.max(1, arg_19_0.maxScroll), 0, 1)

	return var_19_0, var_19_1, var_19_2, var_19_4, var_19_3
end

local function var_0_66(arg_20_0, arg_20_1)
	local var_20_0, var_20_1, var_20_2, var_20_3, var_20_4 = var_0_65(arg_20_1)
	local var_20_5 = var_0_0.clamp((arg_20_0 - var_0_63 - var_20_1) / math.max(1, var_20_2 - var_20_4), 0, 1)

	var_0_50, var_0_49 = var_20_5 * arg_20_1.maxScroll, var_20_5 * arg_20_1.maxScroll
end

local var_0_67
local var_0_68 = 0
local var_0_69 = false
local var_0_70 = {}
local var_0_71 = {}
local var_0_72 = {}
local var_0_73 = 0.5
local var_0_74 = 0.35

local function var_0_75(arg_21_0, arg_21_1)
	if arg_21_0 < 0 or arg_21_0 >= var_0_74 then
		return 0
	end

	return math.exp(-arg_21_0 / var_0_74 * 6) * math.sin(arg_21_0 * 62) * arg_21_1
end

local var_0_76 = {}
local var_0_77 = {}
local var_0_78 = {}
local var_0_79 = 0.45
local var_0_80 = 1.5
local var_0_81 = -99
local var_0_82 = -99
local var_0_83 = {}
local var_0_84
local var_0_85 = 0.19
local var_0_86 = 0.85
local var_0_87 = 54
local var_0_88 = 0.06

local function var_0_89(arg_22_0)
	local var_22_0 = var_0_83[arg_22_0]

	return var_22_0 ~= nil and var_22_0 > var_0_58
end

local var_0_90 = {}
local var_0_91 = {}
local var_0_92 = 0.35
local var_0_93 = 0.15
local var_0_94 = 0.45
local var_0_95 = 0.3
local var_0_96 = 0.16
local var_0_97 = 0.4
local var_0_98 = {
	PITCH = 0.95,
	AT = 0.45,
	STEP = 0.07,
	VOL = 0.55
}
local var_0_99 = 1.5
local var_0_100 = 4

local function var_0_101(arg_23_0)
	local var_23_0 = var_0_90[arg_23_0]

	if not var_23_0 then
		return nil
	end

	if var_23_0 == math.huge then
		return -1
	end

	return var_0_58 - var_23_0
end

local function var_0_102(arg_24_0, arg_24_1)
	return arg_24_1 + var_0_95 + (arg_24_0.secIdx or 0) * var_0_96
end

local function var_0_103(arg_25_0)
	local var_25_0 = arg_25_0 and arg_25_0.tab and var_0_101(arg_25_0.tab)

	if not var_25_0 then
		return nil
	end

	if var_25_0 < 0 then
		return 0
	end

	local var_25_1 = (var_0_58 - var_0_102(arg_25_0, var_0_58 - var_25_0)) / var_0_97

	if var_25_1 >= 1 then
		return nil
	end

	return math.max(0, var_25_1)
end

local function var_0_104(arg_26_0)
	return var_0_103(arg_26_0) == 0
end

local var_0_105
local var_0_106 = false

function var_0_11.appear()
	var_0_84 = nil
	var_0_90, var_0_91 = {}, {}
	var_0_49, var_0_50 = 0, 0
	var_0_56 = 0
end

local var_0_107, var_0_108, var_0_109 = var_0_9.wallColors()
local var_0_110 = {
	var_0_108[1] * 1.35,
	var_0_108[2] * 1.35,
	var_0_108[3] * 1.35
}
local var_0_111 = {
	1,
	1,
	1
}
local var_0_112 = 0.45

local function var_0_113(arg_28_0)
	local var_28_0 = arg_28_0 % 2147483647

	if var_28_0 <= 0 then
		var_28_0 = var_28_0 + 2147483646
	end

	return function()
		var_28_0 = var_28_0 * 16807 % 2147483647

		return var_28_0 / 2147483647
	end
end

local var_0_114 = 5.5

local function var_0_115(arg_30_0)
	return arg_30_0 == var_0_114
end

local function var_0_116()
	return require("steam").ownsSupporterPack()
end

local var_0_117 = {}

local function var_0_118(arg_32_0)
	local var_32_0 = var_0_117[arg_32_0]

	if not var_32_0 then
		local var_32_1 = var_0_115(arg_32_0) and var_0_5.supporterCans or var_0_5.byMagazine and var_0_5.byMagazine[arg_32_0] or var_0_5.list
		local var_32_2 = {}

		var_32_0 = {}

		for iter_32_0, iter_32_1 in ipairs(var_32_1) do
			var_32_0[iter_32_0] = iter_32_1
			var_32_2[iter_32_1] = iter_32_0
		end

		table.sort(var_32_0, function(arg_33_0, arg_33_1)
			local var_33_0 = arg_33_0.shelfApart and 1 or 0
			local var_33_1 = arg_33_1.shelfApart and 1 or 0

			if var_33_0 ~= var_33_1 then
				return var_33_1 < var_33_0
			end

			if arg_33_0.cost ~= arg_33_1.cost then
				return arg_33_0.cost < arg_33_1.cost
			end

			return var_32_2[arg_33_0] < var_32_2[arg_33_1]
		end)

		var_0_117[arg_32_0] = var_32_0
	end

	return var_32_0
end

local function var_0_119()
	local var_34_0 = require("magazines")
	local var_34_1 = math.min(var_34_0.available(), var_0_5.byMagazine and #var_0_5.byMagazine or 1)
	local var_34_2 = {}

	for iter_34_0 = 1, var_34_1 do
		if iter_34_0 == 1 or var_34_0.isOwned(iter_34_0) then
			var_34_2[#var_34_2 + 1] = iter_34_0
		end
	end

	if var_0_116() then
		local var_34_3 = #var_34_2 + 1

		for iter_34_1, iter_34_2 in ipairs(var_34_2) do
			if iter_34_2 > var_0_114 then
				var_34_3 = iter_34_1

				break
			end
		end

		table.insert(var_34_2, var_34_3, var_0_114)
	end

	return var_34_2
end

local function var_0_120(arg_35_0)
	local var_35_0 = {}
	local var_35_1 = var_0_3.level() > 0

	for iter_35_0, iter_35_1 in ipairs(var_0_118(arg_35_0)) do
		if var_0_3.level() < (iter_35_1.unlockLevel or 0) then
			if var_35_1 then
				var_35_0[#var_35_0 + 1] = iter_35_1
			end

			break
		end

		if not var_0_5.soldOut(iter_35_1) then
			var_35_0[#var_35_0 + 1] = iter_35_1
		end
	end

	return var_35_0
end

local var_0_121
local var_0_122
local var_0_123
local var_0_124
local var_0_125
local var_0_126
local var_0_127
local var_0_128

local function var_0_129()
	local var_36_0 = require("magazines")
	local var_36_1 = var_0_3.level()
	local var_36_2 = 0

	for iter_36_0 = 1, var_36_0.available() do
		if var_36_0.isOwned(iter_36_0) then
			var_36_2 = var_36_2 + 2^(iter_36_0 - 1)
		end
	end

	local var_36_3 = var_0_3.endingShown == true or var_0_3.trenchBought == true
	local var_36_4 = var_0_116()

	if var_0_121 and var_0_125 == var_36_1 and var_0_126 == var_36_2 and var_0_127 == var_36_3 and var_0_128 == var_36_4 then
		return
	end

	local var_36_5 = var_0_119()
	local var_36_6 = var_36_0.offers()

	var_0_121, var_0_124 = {}, {}

	for iter_36_1, iter_36_2 in ipairs(var_36_5) do
		local var_36_7 = #var_0_121 + 1

		for iter_36_3, iter_36_4 in ipairs(var_0_120(iter_36_2)) do
			var_0_121[#var_0_121 + 1] = iter_36_4
		end

		if var_36_7 <= #var_0_121 then
			var_0_124[#var_0_124 + 1] = {
				tab = iter_36_2,
				first = var_36_7,
				last = #var_0_121
			}
		end
	end

	var_0_123 = var_36_6
	var_0_122 = (var_0_122 or 0) + 1
	var_0_125, var_0_126, var_0_127, var_0_128 = var_36_1, var_36_2, var_36_3, var_36_4
end

local function var_0_130()
	var_0_129()

	return var_0_121
end

local function var_0_131(arg_38_0, arg_38_1)
	local var_38_0 = var_0_130()
	local var_38_1 = 0

	for iter_38_0 = arg_38_0.first, arg_38_0.last do
		if var_38_0[iter_38_0].shelfApart then
			var_38_1 = var_38_1 + 1
		else
			break
		end
	end

	local var_38_2 = arg_38_0.last - arg_38_0.first + 1 - var_38_1

	return (var_38_1 > 0 and 1 or 0) + math.ceil(var_38_2 / arg_38_1), var_38_1
end

function var_0_11.caseAt(arg_39_0)
	return var_0_130()[arg_39_0]
end

local function var_0_132()
	return var_0_12 * var_0_14, var_0_13 * var_0_14
end

local function var_0_133()
	local var_41_0, var_41_1 = var_0_132()
	local var_41_2 = var_41_0 * math.cos(var_0_15) + var_41_1 * math.sin(var_0_15)
	local var_41_3 = var_41_0 * math.sin(var_0_15) + var_41_1 * math.cos(var_0_15)

	return var_41_2, var_41_3
end

local function var_0_134(arg_42_0)
	local var_42_0 = 0
	local var_42_1 = arg_42_0.id or ""

	for iter_42_0 = 1, #var_42_1 do
		var_42_0 = (var_42_0 * 31 + var_42_1:byte(iter_42_0)) % 2147483647
	end

	return var_0_113(20260712 + var_42_0)
end

local var_0_135 = 70
local var_0_136 = 30
local var_0_137 = 10
local var_0_138
local var_0_139
local var_0_140
local var_0_141
local var_0_142
local var_0_143
local var_0_144

local function var_0_145()
	local var_43_0 = #var_0_130()
	local var_43_1 = math.floor(var_0_24)
	local var_43_2 = math.floor(var_0_25)
	local var_43_3 = math.floor(var_0_26)
	local var_43_4 = math.floor(var_0_27)

	if var_0_138 and var_0_139 == var_0_122 and var_0_140 == var_43_0 and var_0_141 == var_43_1 and var_0_142 == var_43_2 and var_0_143 == var_43_3 and var_0_144 == var_43_4 then
		return var_0_138
	end

	local var_43_5, var_43_6 = var_0_132()
	local var_43_7, var_43_8 = var_0_133()
	local var_43_9 = var_43_7 + var_0_16
	local var_43_10 = var_43_8 + var_0_17 + var_0_18 + var_0_19
	local var_43_11 = 34
	local var_43_12 = math.max(1, math.floor((var_0_26 - var_0_21 - var_0_22) / var_43_9))
	local var_43_13 = var_0_5.magazineCols or {}

	local function var_43_14(arg_44_0)
		return math.max(1, math.min(var_43_12, var_43_13[arg_44_0] or 6))
	end

	local var_43_15 = var_0_124 or {}
	local var_43_16 = #var_43_15 >= 2
	local var_43_17 = require("magazines")
	local var_43_18 = 1

	for iter_43_0, iter_43_1 in ipairs(var_43_15) do
		if not var_0_115(iter_43_1.tab) and var_43_18 < iter_43_1.tab then
			var_43_18 = iter_43_1.tab
		end
	end

	local var_43_19 = {}
	local var_43_20 = {}

	for iter_43_2, iter_43_3 in ipairs(var_43_15) do
		var_43_20[#var_43_20 + 1] = {
			sec = iter_43_3,
			tab = iter_43_3.tab
		}
	end

	for iter_43_4, iter_43_5 in ipairs(var_0_123 or {}) do
		if iter_43_5 < var_43_18 or var_43_17.isNotInDemo(iter_43_5) then
			var_43_20[#var_43_20 + 1] = {
				offer = iter_43_5,
				tab = iter_43_5
			}
		else
			var_43_19[#var_43_19 + 1] = iter_43_5
		end
	end

	table.sort(var_43_20, function(arg_45_0, arg_45_1)
		return arg_45_0.tab < arg_45_1.tab
	end)

	local var_43_21 = var_43_11

	for iter_43_6, iter_43_7 in ipairs(var_43_20) do
		if iter_43_6 > 1 then
			var_43_21 = var_43_21 + var_0_137
		end

		if iter_43_7.sec then
			local var_43_22 = var_0_131(iter_43_7.sec, var_43_14(iter_43_7.sec.tab))

			var_43_21 = var_43_21 + (var_43_16 and var_0_135 or 0) + var_43_22 * var_43_10 + (var_43_22 - 1) * var_0_20
		else
			var_43_21 = var_43_21 + var_0_23 + var_0_19
		end
	end

	if #var_43_19 > 0 then
		var_43_21 = var_43_21 + 20 + var_0_23
	end

	local var_43_23 = math.max(0, (var_0_27 - var_43_21) / 2)
	local var_43_24 = var_0_130()
	local var_43_25 = {}
	local var_43_26 = {}
	local var_43_27 = {}
	local var_43_28 = {}
	local var_43_29 = var_0_25 + var_43_23 + var_43_11

	for iter_43_8, iter_43_9 in ipairs(var_43_20) do
		if iter_43_8 > 1 then
			var_43_29 = var_43_29 + var_0_137
		end

		if iter_43_9.offer then
			local var_43_30 = var_0_26 - var_0_21 - var_0_22

			var_43_28[#var_43_28 + 1] = {
				x = var_0_24 + var_0_21,
				y = var_43_29,
				w = var_43_30,
				h = var_0_23,
				tab = iter_43_9.offer
			}
			var_43_29 = var_43_29 + var_0_23 + var_0_19
		else
			local var_43_31 = iter_43_9.sec
			local var_43_32 = var_43_29

			if var_43_16 then
				var_43_26[#var_43_26 + 1] = {
					tab = var_43_31.tab,
					y = var_43_29
				}
				var_43_29 = var_43_29 + var_0_135
			end

			local var_43_33 = var_43_29
			local var_43_34 = var_43_14(var_43_31.tab)
			local var_43_35, var_43_36 = var_0_131(var_43_31, var_43_34)

			for iter_43_10 = 0, var_43_35 - 1 do
				local var_43_37
				local var_43_38

				if var_43_36 > 0 and iter_43_10 == 0 then
					var_43_37, var_43_38 = var_43_31.first, var_43_36
				else
					local var_43_39 = iter_43_10 - (var_43_36 > 0 and 1 or 0)

					var_43_37 = var_43_31.first + var_43_36 + var_43_39 * var_43_34
					var_43_38 = math.min(var_43_31.last - var_43_37 + 1, var_43_34)
				end

				local var_43_40 = var_0_24 + (var_0_26 - var_43_38 * var_43_9) / 2
				local var_43_41 = var_43_29 + iter_43_10 * (var_43_10 + var_0_20)

				for iter_43_11 = 0, var_43_38 - 1 do
					local var_43_42 = var_43_37 + iter_43_11
					local var_43_43 = var_0_134(var_43_24[var_43_42])
					local var_43_44 = (var_43_43() * 2 - 1) * 3
					local var_43_45 = (var_43_43() * 2 - 1) * var_0_15
					local var_43_46 = var_43_5 * math.abs(math.sin(var_43_45)) + var_43_6 * math.cos(var_43_45)
					local var_43_47 = var_43_41 + var_43_8 + var_0_17

					var_43_25[var_43_42] = {
						cx = var_43_40 + iter_43_11 * var_43_9 + var_43_9 / 2 + var_43_44,
						cy = var_43_47 - var_0_17 - var_43_46 / 2,
						rot = var_43_45,
						shelfY = var_43_47,
						tab = var_43_31.tab,
						secIdx = var_43_42 - var_43_31.first
					}
				end
			end

			var_43_29 = var_43_29 + var_43_35 * var_43_10 + (var_43_35 - 1) * var_0_20
			var_43_27[#var_43_27 + 1] = {
				tab = var_43_31.tab,
				y0 = var_43_32,
				tinsY = var_43_33,
				y1 = var_43_29
			}
		end
	end

	if #var_43_19 > 0 then
		local var_43_48 = #var_43_19
		local var_43_49 = 12
		local var_43_50 = (var_0_26 - var_0_21 - var_0_22 - (var_43_48 - 1) * var_43_49) / var_43_48
		local var_43_51 = var_0_24 + var_0_21
		local var_43_52 = var_43_29 + 20

		for iter_43_12, iter_43_13 in ipairs(var_43_19) do
			var_43_28[#var_43_28 + 1] = {
				x = var_43_51 + (iter_43_12 - 1) * (var_43_50 + var_43_49),
				y = var_43_52,
				w = var_43_50,
				h = var_0_23,
				tab = iter_43_13
			}
		end

		var_43_29 = var_43_52 + var_0_23 + 34
	else
		var_43_29 = var_43_29 + 24
	end

	local var_43_53 = math.max(var_43_29 - var_0_25, var_0_27)

	var_0_138 = {
		pos = var_43_25,
		headers = var_43_26,
		strips = var_43_28,
		bands = var_43_27,
		contentH = var_43_53,
		maxScroll = math.max(0, var_43_53 - var_0_27)
	}
	var_0_139, var_0_140, var_0_141, var_0_142, var_0_143, var_0_144 = var_0_122, var_43_0, var_43_1, var_43_2, var_43_3, var_43_4

	return var_0_138
end

function var_0_11.feltRect()
	return var_0_24 - var_0_28, var_0_25 - var_0_29, var_0_26 + var_0_28 + var_0_30, var_0_27 + var_0_29 + var_0_31, var_0_32
end

function var_0_11.configure(arg_47_0, arg_47_1, arg_47_2, arg_47_3)
	var_0_24, var_0_25, var_0_26, var_0_27 = arg_47_0, arg_47_1, arg_47_2, arg_47_3
end

local var_0_146

function var_0_11.hit(arg_48_0, arg_48_1)
	if var_0_26 <= 0 then
		return nil
	end

	local var_48_0 = var_0_145()

	if arg_48_0 < var_0_24 or arg_48_0 > var_0_24 + var_0_26 or arg_48_1 < var_0_25 or arg_48_1 > var_0_25 + var_0_27 then
		return nil
	end

	local var_48_1 = var_0_130()
	local var_48_2 = arg_48_1 + var_0_49

	for iter_48_0 = #var_48_1, 1, -1 do
		local var_48_3 = var_48_0.pos[iter_48_0]

		if var_48_3 and not var_0_104(var_48_3) then
			local var_48_4 = var_0_146(var_48_1[iter_48_0], iter_48_0, var_48_3.cx, var_48_3.cy, var_48_3.rot)

			if var_0_6.isOverBody(var_48_4, arg_48_0, var_48_2) then
				return var_0_3.level() >= (var_48_1[iter_48_0].unlockLevel or 0) and iter_48_0 or nil
			end
		end
	end

	return nil
end

function var_0_11.unlockAt(arg_49_0, arg_49_1)
	if var_0_26 <= 0 then
		return nil
	end

	for iter_49_0, iter_49_1 in ipairs(var_0_145().strips or {}) do
		local var_49_0 = iter_49_1.y - var_0_49

		if not var_0_89(iter_49_1.tab) and var_49_0 + iter_49_1.h >= var_0_25 + 4 and var_49_0 <= var_0_25 + var_0_27 - 4 and arg_49_0 >= iter_49_1.x and arg_49_0 <= iter_49_1.x + iter_49_1.w and var_49_0 <= arg_49_1 and arg_49_1 <= var_49_0 + iter_49_1.h then
			return iter_49_1
		end
	end

	return nil
end

function var_0_11.unlockClick(arg_50_0, arg_50_1)
	return var_0_11.unlockAt(arg_50_0, arg_50_1) ~= nil
end

function var_0_11.targets()
	local var_51_0 = var_0_130()
	local var_51_1 = var_0_145()
	local var_51_2 = {}
	local var_51_3 = var_0_132()

	for iter_51_0 = 1, #var_51_0 do
		local var_51_4 = var_51_1.pos[iter_51_0]

		if var_51_4 and not var_0_104(var_51_4) and var_0_3.level() >= (var_51_0[iter_51_0].unlockLevel or 0) then
			var_51_2[#var_51_2 + 1] = {
				group = "stall",
				h = 64,
				side = "left",
				id = var_51_0[iter_51_0],
				x = var_51_4.cx,
				y = var_51_4.cy - var_0_49,
				w = var_51_3
			}
		end
	end

	for iter_51_1 = 1, var_0_35() and #var_0_33 or 0 do
		local var_51_5, var_51_6, var_51_7, var_51_8 = var_0_39(iter_51_1)

		var_51_2[#var_51_2 + 1] = {
			group = "stall",
			id = "stallqty" .. iter_51_1,
			x = var_51_5 + var_51_7 / 2,
			y = var_51_6 + var_51_8 / 2,
			w = var_51_7,
			h = var_51_8
		}
	end

	for iter_51_2, iter_51_3 in ipairs(var_0_43) do
		if iter_51_3.owned() then
			local var_51_9, var_51_10, var_51_11, var_51_12 = var_0_46(iter_51_2)

			var_51_2[#var_51_2 + 1] = {
				group = "stall",
				id = "stallarm" .. iter_51_2,
				x = var_51_9 + var_51_11 / 2,
				y = var_51_10 + var_51_12 / 2,
				w = var_51_11,
				h = var_51_12
			}
		end
	end

	return var_51_2
end

function var_0_11.flash(arg_52_0, arg_52_1)
	local var_52_0 = var_0_130()[arg_52_0]

	if not var_52_0 then
		return
	end

	if arg_52_1 then
		var_0_71[var_52_0] = var_0_58
	else
		var_0_72[var_52_0] = var_0_58
	end
end

function var_0_11.update(arg_53_0, arg_53_1, arg_53_2, arg_53_3)
	var_0_58 = var_0_58 + (arg_53_0 or 0)

	if var_0_26 <= 0 then
		return
	end

	local var_53_0 = var_0_130()
	local var_53_1 = var_0_145()
	local var_53_2 = var_0_11.armAt(arg_53_1, arg_53_2)

	if var_53_2 then
		var_0_44 = var_53_2
	end

	var_0_45 = var_0_0.clamp(var_0_45 + (var_53_2 and 8 or -12) * (arg_53_0 or 0), 0, 1)

	local var_53_3 = {}

	for iter_53_0, iter_53_1 in ipairs(var_0_123 or {}) do
		var_53_3[iter_53_1] = true
	end

	for iter_53_2 in pairs(var_0_83) do
		if not var_53_3[iter_53_2] then
			var_0_83[iter_53_2] = nil
		end
	end

	for iter_53_3 in pairs(var_0_84 or {}) do
		if not var_53_3[iter_53_3] and require("magazines").isOwned(iter_53_3) then
			var_0_90[iter_53_3] = math.huge
			var_0_106 = true
		end
	end

	for iter_53_4 in pairs(var_53_3) do
		if var_0_84 and not var_0_84[iter_53_4] and not var_0_83[iter_53_4] then
			var_0_83[iter_53_4] = math.huge
		end
	end

	var_0_84 = var_53_3

	if arg_53_3 and var_0_58 - var_0_81 > var_0_73 and not require("shrimpchat").holdsStall() then
		local var_53_4 = false

		for iter_53_5, iter_53_6 in pairs(var_0_90) do
			if iter_53_6 == math.huge then
				var_0_90[iter_53_5] = var_0_58

				var_0_2.playVoice(var_0_2.sounds.rareReveal, 0.85, 0.7)

				for iter_53_7, iter_53_8 in ipairs(var_53_1.headers or {}) do
					if iter_53_8.tab == iter_53_5 then
						var_0_50 = var_0_0.clamp(iter_53_8.y - var_0_25 - 12, 0, var_53_1.maxScroll)
					end
				end
			end

			if var_0_58 - var_0_90[iter_53_5] < var_0_99 then
				var_53_4 = true
			end
		end

		local var_53_5 = next(var_0_90) ~= nil

		for iter_53_9, iter_53_10 in pairs(var_0_83) do
			if iter_53_10 == math.huge and not var_53_4 then
				var_0_83[iter_53_9] = var_0_58

				for iter_53_11, iter_53_12 in ipairs(var_53_1.strips or {}) do
					if iter_53_12.tab == iter_53_9 and not var_53_5 then
						var_0_50 = var_0_0.clamp(iter_53_12.y + iter_53_12.h / 2 - var_0_25 - var_0_27 / 2, 0, var_53_1.maxScroll)
					end
				end
			end
		end
	end

	for iter_53_13, iter_53_14 in pairs(var_0_90) do
		if iter_53_14 ~= math.huge then
			local var_53_6 = 0

			for iter_53_15 in ipairs(var_53_0) do
				local var_53_7 = var_53_1.pos[iter_53_15]

				if var_53_7 and var_53_7.tab == iter_53_13 and var_0_58 >= var_0_102(var_53_7, iter_53_14) + var_0_97 * var_0_98.AT then
					var_53_6 = var_53_6 + 1
				end
			end

			if var_53_6 > (var_0_91[iter_53_13] or 0) then
				var_0_91[iter_53_13] = var_53_6

				var_0_2.playVoice(var_0_2.sounds.tinSeat, var_0_98.PITCH + (var_53_6 - 1) * var_0_98.STEP, var_0_98.VOL)
			end

			if var_0_58 - iter_53_14 > var_0_100 then
				var_0_90[iter_53_13], var_0_91[iter_53_13] = nil
			end
		end
	end

	if var_0_105 and #var_53_0 > var_0_105 and not var_0_106 then
		var_0_2.playSfx(var_0_2.sounds.btnHover, true)
	end

	if var_0_105 and #var_53_0 ~= var_0_105 then
		var_0_106 = false
	end

	var_0_105 = #var_53_0

	if var_0_63 then
		if var_53_1.maxScroll > 0 and (arg_53_1 or -1) >= 0 and require("input").isPrimaryDown() then
			var_0_66(arg_53_2, var_53_1)
		else
			var_0_63 = nil
		end
	end

	var_0_64 = var_0_0.approach(var_0_64, (var_0_63 or var_0_11.scrollbarAt(arg_53_1 or -1, arg_53_2 or -1)) and 1 or 0, 14, arg_53_0)

	local var_53_8 = require("chevron").currentId()

	if var_53_8 ~= var_0_52 then
		var_0_52 = var_53_8

		if type(var_53_8) == "string" and var_53_8:find("^stall") then
			var_0_40 = var_53_8
		end

		for iter_53_16, iter_53_17 in ipairs(var_53_0) do
			local var_53_9 = var_53_1.pos[iter_53_16]

			if iter_53_17 == var_53_8 and var_53_9 then
				var_0_40 = iter_53_17

				local var_53_10, var_53_11 = var_0_133()
				local var_53_12 = var_53_9.shelfY - var_0_17 - var_53_11 - 14

				for iter_53_18, iter_53_19 in ipairs(var_53_1.headers or {}) do
					if iter_53_19.tab == var_53_9.tab and var_53_12 - iter_53_19.y < var_0_135 then
						var_53_12 = iter_53_19.y
					end
				end

				local var_53_13 = var_53_9.shelfY + var_0_18 + 14

				if var_53_12 - var_0_50 < var_0_25 then
					var_0_50 = var_53_12 - var_0_25
				elseif var_53_13 - var_0_50 > var_0_25 + var_0_27 then
					var_0_50 = var_53_13 - var_0_25 - var_0_27
				end
			end
		end
	end

	var_0_50 = var_0_0.clamp(var_0_50, 0, var_53_1.maxScroll)
	var_0_49 = var_0_0.approach(var_0_49, var_0_50, 12, arg_53_0)

	local var_53_14 = var_0_11.hit(arg_53_1 or -1, arg_53_2 or -1)

	if var_53_14 ~= var_0_67 then
		var_0_67, var_0_68 = var_53_14, 0
	elseif var_0_67 then
		var_0_68 = var_0_68 + (arg_53_0 or 0)
	end

	var_0_69 = var_0_11.unlockAt(arg_53_1 or -1, arg_53_2 or -1)

	for iter_53_20, iter_53_21 in ipairs(var_53_0) do
		var_0_70[iter_53_21] = var_0_70[iter_53_21] or var_0_4.newSpring()

		var_0_4.updateSpring(var_0_70[iter_53_21], arg_53_0, var_53_14 == iter_53_20)
	end

	for iter_53_22, iter_53_23 in ipairs(var_53_0) do
		local var_53_15 = var_0_3.level() >= (iter_53_23.unlockLevel or 0) and var_0_11.affordable(iter_53_23)

		if var_53_15 and var_0_76[iter_53_23] == false then
			var_0_77[iter_53_23] = var_0_58

			if (var_0_78[iter_53_23] or 0) > var_0_80 then
				var_0_2.playSfx(var_0_2.sounds.btnHover, true, 0.6)
			end
		end

		var_0_78[iter_53_23] = var_53_15 and 0 or (var_0_78[iter_53_23] or 0) + (arg_53_0 or 0)
		var_0_76[iter_53_23] = var_53_15
	end
end

function var_0_11.wheelmoved(arg_54_0, arg_54_1, arg_54_2)
	if var_0_26 <= 0 then
		return false
	end

	local var_54_0 = var_0_145()

	if var_54_0.maxScroll <= 0 then
		return false
	end

	if arg_54_1 < var_0_24 or arg_54_1 > var_0_24 + var_0_26 or arg_54_2 < var_0_25 or arg_54_2 > var_0_25 + var_0_27 then
		return false
	end

	local var_54_1 = var_0_0.clamp(var_0_50 - (arg_54_0 or 0) * var_0_51, 0, var_54_0.maxScroll)

	if var_54_1 ~= var_0_50 then
		var_0_56 = var_0_56 + math.abs(arg_54_0 or 0)

		local var_54_2 = love.timer.getTime()

		if var_0_56 >= 1 and var_54_2 - var_0_57 >= var_0_55 then
			var_0_56, var_0_57 = 0, var_54_2

			var_0_2.playVoice(var_0_2.sounds.dragClick, var_0_53 * (0.97 + love.math.random() * 0.06), var_0_54)
		end
	end

	var_0_50 = var_54_1

	return true
end

function var_0_11.scrollbarAt(arg_55_0, arg_55_1)
	if var_0_26 <= 0 then
		return false
	end

	local var_55_0 = var_0_145()

	if var_55_0.maxScroll <= 0 then
		return false
	end

	local var_55_1, var_55_2, var_55_3 = var_0_65(var_55_0)

	return arg_55_0 >= var_55_1 - var_0_62 and arg_55_0 <= var_55_1 + var_0_59 + var_0_62 and var_55_2 <= arg_55_1 and arg_55_1 <= var_55_2 + var_55_3
end

function var_0_11.scrollbarClick(arg_56_0, arg_56_1)
	if not var_0_11.scrollbarAt(arg_56_0, arg_56_1) then
		return false
	end

	local var_56_0 = var_0_145()
	local var_56_1, var_56_2, var_56_3, var_56_4, var_56_5 = var_0_65(var_56_0)

	if var_56_4 <= arg_56_1 and arg_56_1 <= var_56_4 + var_56_5 then
		var_0_63 = arg_56_1 - var_56_4
	else
		var_0_63 = var_56_5 / 2

		var_0_66(arg_56_1, var_56_0)
	end

	var_0_2.playSfx(var_0_2.voice(var_0_2.sounds.dragClick), 0.1, 0.45)

	return true
end

function var_0_146(arg_57_0, arg_57_1, arg_57_2, arg_57_3, arg_57_4)
	local var_57_0 = arg_57_0._shopTin

	if not var_57_0 then
		var_57_0 = {
			squashY = 1,
			squashX = 1,
			shake = 0,
			w = var_0_12,
			h = var_0_13,
			seed = 1400 + arg_57_1 * 7,
			lidImage = arg_57_0.coverImage,
			tabImage = arg_57_0.tabImage,
			tabOffsetX = arg_57_0.tabOffsetX,
			bodyImage = arg_57_0.bodyImage,
			backImage = arg_57_0.backImage,
			wellInsetX = arg_57_0.wellInsetX,
			wellInsetY = arg_57_0.wellInsetY,
			lidInsetY = arg_57_0.lidInsetY,
			coverShape = arg_57_0.coverShape,
			seamColor = arg_57_0.seamColor,
			openType = arg_57_0.openType,
			key = {
				peel = 0,
				hover = false,
				released = false,
				tabRotation = 0,
				twist = 0,
				tabRotVel = 0,
				tabYOffset = 0
			}
		}
		arg_57_0._shopTin = var_57_0
	end

	var_57_0.x, var_57_0.y, var_57_0.scale, var_57_0.rotation = arg_57_2, arg_57_3, var_0_14, arg_57_4

	return var_57_0
end

function var_0_11.tinFor(arg_58_0, arg_58_1, arg_58_2, arg_58_3)
	local var_58_0 = var_0_146(arg_58_0, 0, arg_58_1, arg_58_2, 0)

	var_58_0.scale = arg_58_3

	return var_58_0
end

local function var_0_147(arg_59_0, arg_59_1, arg_59_2)
	local var_59_0 = var_0_2.fonts
	local var_59_1 = var_0_11.affordable(arg_59_0)
	local var_59_2 = var_0_3.level() < (arg_59_0.unlockLevel or 0)
	local var_59_3 = var_0_70[arg_59_0] or var_0_4.newSpring()
	local var_59_4 = arg_59_2.cx
	local var_59_5 = arg_59_2.cy
	local var_59_6 = arg_59_2.rot
	local var_59_7 = arg_59_2.shelfY + 3
	local var_59_8 = var_0_58 - (var_0_71[arg_59_0] or -99)
	local var_59_9 = var_0_58 - (var_0_72[arg_59_0] or -99)
	local var_59_10 = var_0_58 - (var_0_77[arg_59_0] or -99)
	local var_59_11 = var_0_0.punch(var_59_8, var_0_73)
	local var_59_12 = var_0_75(var_59_9, 6)
	local var_59_13 = var_59_10 >= 0 and var_59_10 < var_0_79 and math.exp(-var_59_10 / var_0_79 * 3) * math.sin(var_59_10 / var_0_79 * math.pi * 2) * 0.1 or 0
	local var_59_14 = var_59_3.hoverT
	local var_59_15 = var_59_14 * 2.5

	if var_59_2 then
		local var_59_16 = var_0_146(arg_59_0, arg_59_1, var_59_4, var_59_5, var_59_6)

		var_0_6.drawShadow(var_59_16, 0, 0, 0.55)
		love.graphics.setFont(var_59_0.small)
		var_0_0.setInk(0.5)
		love.graphics.printf(var_0_10("stall.lvl", arg_59_0.unlockLevel or 0), var_59_4 - 60, var_59_7, 120, "center")

		return
	end

	require("levelstar").drawFor(arg_59_0.id, var_59_4, var_59_5 - var_59_15)

	local var_59_17 = var_0_146(arg_59_0, arg_59_1, var_59_4, var_59_5, var_59_6)

	if var_59_14 > 0.01 then
		var_0_6.drawShadow(var_59_17, 3 * var_59_14, 4 * var_59_14, 0.3 * var_59_14)
	end

	love.graphics.push()
	love.graphics.translate(var_59_4 + var_59_12, var_59_5 - var_59_15)
	love.graphics.rotate(var_59_11 * 0.12)

	local var_59_18 = (1 - var_59_11 * 0.24) * (1 + var_59_14 * 0.05 + var_59_13)

	love.graphics.scale(var_59_18, var_59_18)
	love.graphics.translate(-var_59_4, -var_59_5)
	love.graphics.setColor(1, 1, 1, 1)
	var_0_6.draw(var_59_17, var_59_17.key, 0, 0)

	if not var_59_1 then
		var_0_6.drawShadow(var_59_17, 0, 0, 0.48)
	end

	love.graphics.pop()
	love.graphics.setFont(var_59_0.small)

	local var_59_19 = var_0_11.qtyFor(arg_59_0)
	local var_59_20 = var_0_5.priceFor(arg_59_0)
	local var_59_21 = not var_59_1 and var_0_0.BAD or var_59_20 < arg_59_0.cost and var_0_0.GOOD or var_0_0.INK
	local var_59_22, var_59_23 = var_0_0.moneyText(var_59_20 * var_59_19, var_59_21)

	love.graphics.setColor(1, 1, 1, 1)

	if var_59_19 > 1 then
		local var_59_24 = "(" .. var_59_19 .. ")"
		local var_59_25 = 5
		local var_59_26 = var_59_0.small:getWidth(var_59_24)
		local var_59_27 = var_59_4 - (var_59_26 + var_59_25 + var_59_0.small:getWidth(var_59_23)) / 2

		var_0_0.setColor(var_0_0.GOLD, 1)
		love.graphics.print(var_59_24, var_59_27, var_59_7)
		love.graphics.setColor(1, 1, 1, 1)
		love.graphics.print(var_59_22, var_59_27 + var_59_26 + var_59_25, var_59_7)
	else
		love.graphics.printf(var_59_22, var_59_4 - 60, var_59_7, 120, "center")
	end

	local var_59_28 = require("caselevels")
	local var_59_29 = var_59_28.level(arg_59_0.id)

	if var_59_29 >= 2 then
		local var_59_30 = var_59_29 >= var_59_28.MAX_LEVEL and var_0_10("stall.lv_max") or var_0_10("stall.lv", var_59_29)
		local var_59_31 = var_59_0.tiny

		love.graphics.setFont(var_59_31)

		local var_59_32 = var_59_31:getWidth(var_59_30) + 8
		local var_59_33 = var_59_31:getHeight() + 4
		local var_59_34, var_59_35 = var_0_132()
		local var_59_36 = var_59_4 + var_59_34 * 0.5 - var_59_32 + 4
		local var_59_37 = var_59_5 - var_59_35 * 0.5 - var_59_33 * 0.5 + 2

		var_0_0.setColor(var_0_0.INK_FILL, 1)
		love.graphics.rectangle("fill", var_59_36, var_59_37, var_59_32, var_59_33)
		math.randomseed(1520 + arg_59_1)
		var_0_0.setInk(0.4)
		love.graphics.setLineWidth(1.2)
		var_0_1.sketchRect(var_59_36, var_59_37, var_59_32, var_59_33, 0.3, 1)
		love.graphics.setLineWidth(1.6)
		love.graphics.setColor(1, 0.86, 0.4, 1)
		love.graphics.printf(var_59_30, var_59_36, var_59_37 + 2, var_59_32, "center")
	end

	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_148(arg_60_0, arg_60_1, arg_60_2, arg_60_3, arg_60_4, arg_60_5, arg_60_6, arg_60_7, arg_60_8)
	local var_60_0 = var_0_111
	local var_60_1 = var_0_2.fonts.small
	local var_60_2 = arg_60_0 + arg_60_1 / 2

	if arg_60_8 then
		local var_60_3 = var_60_1:getWidth(arg_60_4) / 2 + 12

		love.graphics.setColor(var_60_0[1], var_60_0[2], var_60_0[3], arg_60_3 * 0.8)
		love.graphics.setLineWidth(1.6)
		math.randomseed(arg_60_5)

		if arg_60_0 < var_60_2 - var_60_3 then
			var_0_1.dashedLine(arg_60_0, arg_60_2, var_60_2 - var_60_3, arg_60_2, 10, 7, 0.5)
		end

		if var_60_2 + var_60_3 < arg_60_0 + arg_60_1 then
			var_0_1.dashedLine(var_60_2 + var_60_3, arg_60_2, arg_60_0 + arg_60_1, arg_60_2, 10, 7, 0.5)
		end

		love.graphics.setFont(var_60_1)
		love.graphics.setColor(var_60_0[1], var_60_0[2], var_60_0[3], arg_60_3)
		love.graphics.printf(arg_60_4, math.floor(arg_60_0), math.floor(arg_60_2 - var_60_1:getHeight() / 2), arg_60_1, "center")

		return
	end

	local var_60_4 = var_0_2.images.lock
	local var_60_5 = 24
	local var_60_6 = var_60_4 and var_60_5 / var_60_4:getHeight() or 1
	local var_60_7 = var_60_4 and var_60_4:getWidth() * var_60_6 or 0
	local var_60_8 = math.max(var_60_7, var_60_1:getWidth(arg_60_4)) / 2 + 14

	love.graphics.setColor(var_60_0[1], var_60_0[2], var_60_0[3], arg_60_3 * 0.8)
	love.graphics.setLineWidth(1.6)
	math.randomseed(arg_60_5)

	if arg_60_0 < var_60_2 - var_60_8 then
		var_0_1.dashedLine(arg_60_0, arg_60_2, var_60_2 - var_60_8, arg_60_2, 10, 7, 0.5)
	end

	if var_60_2 + var_60_8 < arg_60_0 + arg_60_1 then
		var_0_1.dashedLine(var_60_2 + var_60_8, arg_60_2, arg_60_0 + arg_60_1, arg_60_2, 10, 7, 0.5)
	end

	if var_60_4 then
		local var_60_9 = arg_60_6 or 1

		love.graphics.setColor(1, 1, 1, arg_60_3)
		love.graphics.draw(var_60_4, math.floor(var_60_2), math.floor(arg_60_2), arg_60_7 or 0, var_60_6 * var_60_9, var_60_6 * var_60_9, var_60_4:getWidth() / 2, var_60_4:getHeight() / 2)
	end

	love.graphics.setFont(var_60_1)
	love.graphics.setColor(var_60_0[1], var_60_0[2], var_60_0[3], arg_60_3)
	love.graphics.printf(arg_60_4, math.floor(arg_60_0), math.floor(arg_60_2 + var_60_5 / 2 + 2), arg_60_1, "center")
end

local var_0_149 = 6
local var_0_150 = 260

local function var_0_151(arg_61_0, arg_61_1, arg_61_2)
	local var_61_0 = love.timer.getTime()
	local var_61_1 = arg_61_0 <= arg_61_1 and 1 or -1
	local var_61_2 = math.abs(arg_61_1 - arg_61_0)

	love.graphics.setLineWidth(3)

	for iter_61_0 = 0, var_61_2 - 0.01, var_0_149 do
		local var_61_3, var_61_4, var_61_5 = var_0_0.rainbow((iter_61_0 / var_0_150 - var_61_0 * 0.3) % 1)

		love.graphics.setColor(var_61_3, var_61_4, var_61_5, 1)

		local var_61_6 = math.min(iter_61_0 + var_0_149, var_61_2)

		love.graphics.line(arg_61_0 + var_61_1 * iter_61_0, arg_61_2, arg_61_0 + var_61_1 * var_61_6, arg_61_2)
	end

	love.graphics.setLineWidth(1.6)
end

local var_0_152 = 14
local var_0_153 = 30

local function var_0_154(arg_62_0)
	local var_62_0 = math.sin(arg_62_0 * 12.9898) * 43758.5453

	return var_62_0 - math.floor(var_62_0)
end

local function var_0_155(arg_63_0)
	local var_63_0 = var_0_2.images.spark

	for iter_63_0, iter_63_1 in ipairs(arg_63_0) do
		if var_63_0 and var_0_115(iter_63_1.tab) then
			love.graphics.setBlendMode("add")

			local var_63_1 = var_63_0:getWidth()
			local var_63_2 = var_63_0:getHeight()
			local var_63_3 = love.timer.getTime()
			local var_63_4 = var_0_24 + var_0_21
			local var_63_5 = var_0_26 - var_0_21 - var_0_22
			local var_63_6 = iter_63_1.tinsY or iter_63_1.y0
			local var_63_7 = iter_63_1.y1 - var_63_6

			for iter_63_2 = 1, var_0_152 do
				local var_63_8 = var_63_3 * (0.45 + 0.35 * var_0_154(iter_63_2 * 7.13)) + var_0_154(iter_63_2 * 3.71)
				local var_63_9 = math.floor(var_63_8)
				local var_63_10 = math.sin((var_63_8 - var_63_9) * math.pi)
				local var_63_11 = var_63_4 + var_63_5 * var_0_154(iter_63_2 * 12.9898 + var_63_9 * 78.233)
				local var_63_12 = var_63_6 + var_63_7 * var_0_154(iter_63_2 * 39.346 + var_63_9 * 11.135)
				local var_63_13 = (2 + var_63_10 * 4) / var_0_153

				love.graphics.setColor(1, 1, 1, 0.85 * var_63_10)
				love.graphics.draw(var_63_0, var_63_11, var_63_12, 0, var_63_13, var_63_13, var_63_1 / 2, var_63_2 / 2)
			end

			love.graphics.setBlendMode("alpha")
			love.graphics.setColor(1, 1, 1, 1)
		end
	end
end

local function var_0_156(arg_64_0)
	local var_64_0 = require("magazines")
	local var_64_1 = var_0_2.fonts
	local var_64_2 = var_0_115(arg_64_0.tab)
	local var_64_3 = var_64_2 and var_0_10("stall.supporter") or var_64_0.nameOf(arg_64_0.tab) or ""
	local var_64_4 = var_64_1.small
	local var_64_5 = var_64_4:getWidth(var_64_3)
	local var_64_6 = var_64_4:getHeight()
	local var_64_7 = var_64_5 + 26
	local var_64_8 = var_64_6 + 12
	local var_64_9 = var_0_24 + var_0_21
	local var_64_10 = var_0_26 - var_0_21 - var_0_22
	local var_64_11 = math.floor(var_64_9 + (var_64_10 - var_64_7) / 2)
	local var_64_12 = arg_64_0.y + var_0_135 - var_64_8 - var_0_136
	local var_64_13 = var_64_12 + var_64_8 / 2
	local var_64_14 = var_0_101(arg_64_0.tab)
	local var_64_15 = 1
	local var_64_16

	if var_64_14 then
		if var_64_14 < var_0_92 then
			local var_64_17 = var_0_0.easeOutCubic(math.max(0, var_64_14) / var_0_92)

			var_0_148(var_64_9, var_64_10, var_64_13, var_0_112 * (1 - var_64_17), var_64_0.lockLabel(arg_64_0.tab), 823 + arg_64_0.tab, 1 + 0.45 * var_64_17, -0.25 * var_64_17)
		end

		if var_64_14 < var_0_93 then
			love.graphics.setColor(1, 1, 1, 1)

			return
		end

		var_64_15 = var_0_0.easeOutCubic(math.min(1, (var_64_14 - var_0_93) / var_0_94))
		var_64_16 = var_64_14 - var_0_93
	end

	local var_64_18 = var_64_11 + var_64_7 + 14
	local var_64_19 = var_64_9 + var_64_10
	local var_64_20 = var_64_11 - 14
	local var_64_21 = var_64_9
	local var_64_22 = var_64_18 + (var_64_19 - var_64_18) * var_64_15
	local var_64_23 = var_64_20 - (var_64_20 - var_64_21) * var_64_15

	var_0_0.setColor(var_0_111, 1)
	love.graphics.setLineWidth(1.6)

	if var_64_2 then
		if var_64_18 < var_64_19 - 6 and var_64_22 > var_64_18 + 4 then
			var_0_151(var_64_18, var_64_22, var_64_13)
		end

		if var_64_20 > var_64_21 + 6 and var_64_23 < var_64_20 - 4 then
			var_0_151(var_64_20, var_64_23, var_64_13)
		end
	else
		if var_64_18 < var_64_19 - 6 and var_64_22 > var_64_18 + 4 then
			math.randomseed(869 + arg_64_0.tab)
			var_0_1.sketchLine(var_64_18, var_64_13, var_64_22, var_64_13, 0.5, 1)
		end

		if var_64_20 > var_64_21 + 6 and var_64_23 < var_64_20 - 4 then
			math.randomseed(871 + arg_64_0.tab)
			var_0_1.sketchLine(var_64_20, var_64_13, var_64_23, var_64_13, 0.5, 1)
		end
	end

	if var_64_2 then
		require("caseodds").rainbowRect(var_64_11, var_64_12, var_64_7, var_64_8, love.timer.getTime(), 0)
	else
		math.randomseed(870 + arg_64_0.tab)
		var_0_0.setColor(var_0_111, var_64_15)
		love.graphics.setLineWidth(1.6)
		var_0_1.sketchRect(var_64_11, var_64_12, var_64_7, var_64_8, 0.35, 1)
	end

	require("floatingtext").draw(var_64_3, var_64_4, var_64_11 + 13, var_64_13, var_0_111, 1, arg_64_0.tab * 1.7, var_64_16)
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_157(arg_65_0)
	if var_0_89(arg_65_0.tab) then
		return
	end

	local var_65_0 = require("magazines")
	local var_65_1 = var_0_2.fonts
	local var_65_2 = var_65_0.isNotInDemo(arg_65_0.tab) and var_0_10("stall.not_in_demo") or var_65_0.lockLabel(arg_65_0.tab)
	local var_65_3 = var_0_58 - var_0_82
	local var_65_4 = var_0_58 - var_0_81
	local var_65_5 = var_0_75(var_65_3, 3)
	local var_65_6 = var_0_0.punch(var_65_4, var_0_73)
	local var_65_7 = arg_65_0.x + arg_65_0.w / 2
	local var_65_8 = arg_65_0.y + arg_65_0.h / 2
	local var_65_9 = var_0_83[arg_65_0.tab] and var_0_58 - var_0_83[arg_65_0.tab] or nil
	local var_65_10 = 0
	local var_65_11 = 1
	local var_65_12 = 1
	local var_65_13 = 0
	local var_65_14 = 0

	if var_65_9 and var_65_9 < var_0_85 + var_0_86 then
		if var_65_9 < var_0_85 then
			local var_65_15 = var_0_0.easeOutCubic(var_65_9 / var_0_85)

			var_65_10 = var_0_87 * (1 - var_65_15)
			var_65_11, var_65_12 = 1 - 0.1 * (1 - var_65_15), 1 + 0.17 * (1 - var_65_15)
			var_65_13 = -var_0_88 * (1 - var_65_15)
		else
			local var_65_16 = var_0_0.punch(var_65_9 - var_0_85, var_0_86)

			var_65_11, var_65_12 = 1 - var_65_16 * 0.1, 1 + var_65_16 * 0.14
			var_65_13 = var_65_16 * var_0_88 * 0.4
		end

		var_65_14 = 1 - var_0_0.clamp((var_65_9 - var_0_85) / 0.45, 0, 1)
	else
		var_65_9 = nil
	end

	love.graphics.push()
	love.graphics.translate(var_65_7 + var_65_5, var_65_8)
	love.graphics.scale(1 - var_65_6 * 0.12, 1 - var_65_6 * 0.12)
	love.graphics.translate(-var_65_7, -var_65_8)

	if var_65_9 then
		local var_65_17 = arg_65_0.y + arg_65_0.h

		love.graphics.translate(var_65_7, var_65_17 + var_65_10)
		love.graphics.rotate(var_65_13)
		love.graphics.scale(var_65_11, var_65_12)
		love.graphics.translate(-var_65_7, -var_65_17)
	end

	local var_65_18 = var_0_69 and var_0_69.tab == arg_65_0.tab and 0.15 or 0
	local var_65_19 = math.min(1, var_0_112 + var_65_18 + var_65_14 * 0.45)

	var_0_148(arg_65_0.x, arg_65_0.w, arg_65_0.y + arg_65_0.h / 2, var_65_19, var_65_2, 823 + arg_65_0.tab, nil, nil, var_65_0.isNotInDemo(arg_65_0.tab))

	if var_65_0.isSide(arg_65_0.tab) then
		local var_65_20 = var_65_1.small

		love.graphics.setFont(var_65_20)
		love.graphics.setColor(1, 0.82, 0.36, 0.7 + 0.3 * math.sin(var_0_58 * 2.4))
		love.graphics.printf(var_0_10("stall.high_risk"), math.floor(arg_65_0.x), math.floor(arg_65_0.y + (arg_65_0.h - var_65_20:getHeight()) / 2), arg_65_0.w - 12, "right")
	end

	love.graphics.pop()
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_158(arg_66_0, arg_66_1, arg_66_2)
	local var_66_0 = var_0_103(arg_66_2)

	if var_66_0 == nil then
		return var_0_147(arg_66_0, arg_66_1, arg_66_2)
	end

	if var_66_0 <= 0 then
		return
	end

	local var_66_1 = var_0_0.easeOutBack(var_66_0)

	love.graphics.push()
	love.graphics.translate(arg_66_2.cx, arg_66_2.shelfY)
	love.graphics.scale(var_66_1, var_66_1)
	love.graphics.translate(-arg_66_2.cx, -arg_66_2.shelfY)
	var_0_147(arg_66_0, arg_66_1, arg_66_2)
	love.graphics.pop()
end

local function var_0_159(arg_67_0, arg_67_1, arg_67_2, arg_67_3, arg_67_4, arg_67_5, arg_67_6, arg_67_7)
	local var_67_0 = var_0_2.fonts

	love.graphics.setFont(var_67_0.tiny)

	local var_67_1 = var_67_0.tiny:getHeight()
	local var_67_2 = var_67_0.tiny:getWidth(arg_67_0) + 16

	for iter_67_0, iter_67_1 in ipairs(arg_67_6 or {}) do
		var_67_2 = math.max(var_67_2, var_67_0.tiny:getWidth(iter_67_1[1]) + 16)
	end

	local var_67_3 = var_67_1 + 8 + #(arg_67_6 or {}) * (var_67_1 + 1)

	arg_67_2 = arg_67_2 - (var_67_3 - var_67_1 - 8) / 2

	local var_67_4 = var_0_0.easeOutBack(arg_67_3, 2.4)
	local var_67_5 = 0.05 * math.sin(var_0_58 * 0.9 + (arg_67_4 or 0)) * arg_67_3

	love.graphics.push()
	love.graphics.translate(arg_67_1, arg_67_2)
	love.graphics.rotate(var_67_5)
	love.graphics.scale(var_67_4, var_67_4)
	love.graphics.translate(-arg_67_1, -arg_67_2)

	local var_67_6 = arg_67_1 - var_67_2 / 2
	local var_67_7 = arg_67_2 - var_67_3 / 2

	var_0_0.setColor(var_0_0.INK_FILL, 1)
	love.graphics.rectangle("fill", var_67_6, var_67_7, var_67_2, var_67_3)

	if arg_67_7 then
		require("caseodds").rainbowRect(var_67_6, var_67_7, var_67_2, var_67_3, love.timer.getTime(), 0)
	else
		math.randomseed(1600 + math.floor((arg_67_4 or 0) * 97))
		var_0_0.setInk(0.6)
		love.graphics.setLineWidth(1.6)
		var_0_1.sketchRect(var_67_6, var_67_7, var_67_2, var_67_3, 0.35, 1)
	end

	love.graphics.setLineWidth(1.6)

	if arg_67_5 then
		love.graphics.setColor(arg_67_5[1], arg_67_5[2], arg_67_5[3], 1)
	else
		var_0_0.setInk(0.95)
	end

	love.graphics.printf(arg_67_0, var_67_6, var_67_7 + 4, var_67_2, "center")

	for iter_67_2, iter_67_3 in ipairs(arg_67_6 or {}) do
		if iter_67_3[2] then
			love.graphics.setColor(iter_67_3[2][1], iter_67_3[2][2], iter_67_3[2][3], 1)
		else
			var_0_0.setInk(0.65)
		end

		love.graphics.printf(iter_67_3[1], var_67_6, var_67_7 + 4 + iter_67_2 * (var_67_1 + 1), var_67_2, "center")
	end

	love.graphics.pop()
end

var_0_11.drawHoverChip = var_0_159

function var_0_11.draw()
	local var_68_0 = var_0_2.fonts
	local var_68_1 = var_0_145()
	local var_68_2 = var_0_24
	local var_68_3 = var_0_25
	local var_68_4 = var_0_26
	local var_68_5 = var_0_27
	local var_68_6 = var_0_130()
	local var_68_7 = var_68_1.pos
	local var_68_8 = var_68_2 - var_0_28
	local var_68_9 = var_68_3 - var_0_29
	local var_68_10 = var_68_4 + var_0_28 + var_0_30
	local var_68_11 = var_68_5 + var_0_29 + var_0_31

	var_0_8.drawPanel(var_68_8, var_68_9, var_68_10, var_68_11, var_0_107, var_0_108, var_0_32, var_0_32, 0, var_0_49 * var_0_7.scale())

	local var_68_12 = math.max(0, var_68_8 + 2)
	local var_68_13 = math.max(0, var_68_9 + 2)

	var_0_7.setLogicalScissor(var_68_12, var_68_13, var_68_8 + var_68_10 - 2 - var_68_12, var_68_9 + var_68_11 - 2 - var_68_13)
	var_0_8.drawPanelDiamonds(var_68_8, var_68_9, var_68_10, var_68_11, var_0_109, var_0_49, var_0_7.scale())
	love.graphics.push()
	love.graphics.translate(0, -var_0_49)

	for iter_68_0, iter_68_1 in ipairs(var_68_1.headers or {}) do
		var_0_156(iter_68_1)
	end

	require("hangdeco").dimStall(var_68_8, var_68_9 + var_0_49, var_68_10, var_68_11, var_0_32)

	local var_68_14

	for iter_68_2, iter_68_3 in ipairs(var_68_6) do
		if (var_0_70[iter_68_3] and var_0_70[iter_68_3].hoverT or 0) > 0.5 then
			var_68_14 = iter_68_2
		end
	end

	for iter_68_4, iter_68_5 in ipairs(var_68_6) do
		if iter_68_4 ~= var_68_14 then
			var_0_158(iter_68_5, iter_68_4, var_68_7[iter_68_4])
		end
	end

	if var_68_14 then
		var_0_158(var_68_6[var_68_14], var_68_14, var_68_7[var_68_14])
	end

	var_0_155(var_68_1.bands or {})

	for iter_68_6, iter_68_7 in ipairs(var_68_1.strips or {}) do
		var_0_157(iter_68_7)
	end

	love.graphics.pop()
	var_0_7.clearLogicalScissor()
	math.randomseed(731 + math.floor(var_68_2))
	var_0_0.setColor(var_0_110, 1)
	love.graphics.setLineWidth(2)
	var_0_1.sketchRect(var_68_8, var_68_9, var_68_10, var_68_11, 0.6, 2)
	love.graphics.setLineWidth(1.6)

	if var_68_1.maxScroll > 0 then
		local var_68_15, var_68_16, var_68_17, var_68_18, var_68_19 = var_0_65(var_68_1)
		local var_68_20 = var_0_63 and 1 or var_0_64

		love.graphics.setColor(0, 0, 0, 0.32)
		love.graphics.rectangle("fill", var_68_15, var_68_16, var_0_59, var_68_17, var_0_59 / 2, var_0_59 / 2)

		local var_68_21 = var_68_20 * 2

		var_0_0.setInk(0.78 + 0.22 * var_68_20)
		love.graphics.rectangle("fill", var_68_15 - var_68_21 / 2, var_68_18, var_0_59 + var_68_21, var_68_19, (var_0_59 + var_68_21) / 2, (var_0_59 + var_68_21) / 2)
		var_0_0.setColor(var_0_0.INK_FILL, 0.7)
		love.graphics.setLineWidth(1.4)

		local var_68_22 = var_68_18 + var_68_19 / 2

		for iter_68_8 = -1, 1 do
			love.graphics.line(var_68_15 + 1, var_68_22 + iter_68_8 * 4, var_68_15 + var_0_59 - 1, var_68_22 + iter_68_8 * 4)
		end

		love.graphics.setLineWidth(1.6)
		love.graphics.setColor(1, 1, 1, 1)
	end

	love.graphics.setFont(var_68_0.tiny)

	for iter_68_9 = 1, var_0_35() and #var_0_33 or 0 do
		local var_68_23, var_68_24, var_68_25, var_68_26 = var_0_39(iter_68_9)
		local var_68_27 = iter_68_9 == var_0_34

		var_0_0.setColor(var_0_0.INK_FILL, var_68_27 and 1 or 0.6)
		love.graphics.rectangle("fill", var_68_23, var_68_24, var_68_25, var_68_26)
		math.randomseed(911 + iter_68_9)

		if var_68_27 then
			love.graphics.setColor(1, 0.86, 0.4, 1)
			love.graphics.setLineWidth(2)
		else
			var_0_0.setInk(0.5)
			love.graphics.setLineWidth(1.4)
		end

		var_0_1.sketchRect(var_68_23, var_68_24, var_68_25, var_68_26, 0.35, 1)
		love.graphics.setLineWidth(1.6)

		if var_68_27 then
			love.graphics.setColor(1, 0.86, 0.4, 1)
		else
			var_0_0.setInk(0.8)
		end

		love.graphics.printf("x" .. var_0_33[iter_68_9], var_68_23, var_68_24 + (var_68_26 - var_68_0.tiny:getHeight()) / 2, var_68_25, "center")
	end

	var_0_47()

	if var_0_67 and var_68_6[var_0_67] then
		local var_68_28 = var_68_6[var_0_67]
		local var_68_29 = var_68_7[var_0_67]
		local var_68_30 = var_68_29.cy - var_0_49

		if var_68_30 > var_68_3 + 8 and var_68_30 < var_68_3 + var_68_5 - 8 then
			local var_68_31, var_68_32 = var_0_132()
			local var_68_33 = var_0_0.clamp((var_0_68 or 0) / 0.14, 0, 1)
			local var_68_34 = var_68_0.tiny:getHeight() + 8
			local var_68_35 = var_68_30 - var_68_32 * 0.5 - var_68_34 / 2 - 16
			local var_68_36, var_68_37, var_68_38 = require("logbook").setProgress(var_68_28)

			var_0_159(var_68_28.name, var_68_29.cx, var_68_35, var_68_33, 0, nil, nil, var_68_38 and not var_68_28.noSet)
		end
	end

	var_0_48()
	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_11
