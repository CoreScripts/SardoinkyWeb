local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("resources")
local var_0_3 = require("scenes")
local var_0_4 = require("viewport")
local var_0_5 = require("button")
local var_0_6 = require("input")
local var_0_7 = require("floatingtext")
local var_0_8 = require("tierlist")
local var_0_9 = require("i18n").t
local var_0_10 = {}
local var_0_11 = 26
local var_0_12 = 38
local var_0_13 = 140
local var_0_14 = 28
local var_0_15 = 8
local var_0_16 = 66
local var_0_17 = 44
local var_0_18 = 3
local var_0_19 = 46
local var_0_20 = 10
local var_0_21 = 56
local var_0_22 = 58
local var_0_23 = 38
local var_0_24 = 170
local var_0_25 = 44
local var_0_26 = 12
local var_0_27 = 48
local var_0_28 = 700
local var_0_29 = 6
local var_0_30 = 0.14
local var_0_31 = 1.4
local var_0_32 = {
	"mine",
	"friends",
	"global"
}
local var_0_33 = {
	global = "menu.board_global",
	friends = "menu.board_friends",
	mine = "tierlist.tab_mine"
}
local var_0_34 = #var_0_8.TIERS + 1
local var_0_35 = {
	0,
	0,
	0,
	0.3
}
local var_0_36
local var_0_37
local var_0_38 = 0
local var_0_39 = {
	y = 0,
	x = 0
}
local var_0_40 = "game"
local var_0_41 = "mine"
local var_0_42
local var_0_43 = 0
local var_0_44 = 0
local var_0_45 = {}
local var_0_46
local var_0_47 = 0
local var_0_48 = {
	zone = 1,
	index = 1
}
local var_0_49
local var_0_50
local var_0_51
local var_0_52 = {}
local var_0_53

local function var_0_54(arg_1_0, arg_1_1, arg_1_2, arg_1_3, arg_1_4, arg_1_5)
	return arg_1_2 <= arg_1_0 and arg_1_0 <= arg_1_2 + arg_1_4 and arg_1_3 <= arg_1_1 and arg_1_1 <= arg_1_3 + arg_1_5
end

local function var_0_55()
	return var_0_42 and var_0_42.moved
end

local function var_0_56(arg_3_0)
	return var_0_55() and var_0_42.id == arg_3_0
end

local function var_0_57(arg_4_0)
	if arg_4_0 == var_0_34 then
		return var_0_8.unplaced()
	end

	if var_0_41 == "mine" then
		return var_0_8.rows()[arg_4_0]
	end

	return var_0_52[arg_4_0] or {}
end

local function var_0_58()
	return var_0_41 == "mine" and #var_0_8.unplaced() > 0
end

local function var_0_59()
	return var_0_37 - var_0_11 - var_0_25
end

local function var_0_60()
	local var_7_0 = var_0_16
	local var_7_1 = var_0_59() - var_0_26

	if var_0_58() then
		var_7_1 = var_7_1 - var_0_21 - var_0_20
	end

	return var_0_11, var_7_0, var_0_36 - 2 * var_0_11, var_7_1 - var_7_0
end

local function var_0_61()
	local var_8_0, var_8_1, var_8_2 = var_0_60()

	return math.max(1, math.floor((var_8_2 - var_0_19 - 16) / var_0_22))
end

local function var_0_62(arg_9_0)
	return math.max(1, math.ceil(#var_0_57(arg_9_0) / var_0_61()))
end

local function var_0_63(arg_10_0)
	local var_10_0, var_10_1, var_10_2 = var_0_60()
	local var_10_3 = var_10_1 - var_0_44

	for iter_10_0 = 1, arg_10_0 - 1 do
		var_10_3 = var_10_3 + var_0_62(iter_10_0) * var_0_17 + var_0_18
	end

	return var_10_0, var_10_3, var_10_2, var_0_62(arg_10_0) * var_0_17
end

local function var_0_64()
	local var_11_0 = 0

	for iter_11_0 = 1, #var_0_8.TIERS do
		var_11_0 = var_11_0 + var_0_62(iter_11_0) * var_0_17 + var_0_18
	end

	return var_11_0 - var_0_18
end

local function var_0_65()
	local var_12_0, var_12_1, var_12_2, var_12_3 = var_0_60()

	return math.max(0, var_0_64() - var_12_3)
end

local function var_0_66(arg_13_0)
	local var_13_0, var_13_1, var_13_2, var_13_3 = var_0_63(arg_13_0)

	return var_13_0 + var_0_19 + 6, var_13_1, var_13_2 - var_0_19 - 10, var_13_3
end

local function var_0_67()
	return var_0_11, var_0_59() - var_0_26 - var_0_21, var_0_36 - 2 * var_0_11, var_0_21
end

local function var_0_68(arg_15_0)
	return var_0_36 - var_0_11 - #var_0_32 * (var_0_13 + var_0_15) + var_0_15 + (arg_15_0 - 1) * (var_0_13 + var_0_15), var_0_12 - var_0_14 / 2, var_0_13, var_0_14
end

local function var_0_69()
	return var_0_11, var_0_59(), var_0_24, var_0_25
end

local function var_0_70()
	return var_0_36 - var_0_11 - var_0_24, var_0_59(), var_0_24, var_0_25
end

local function var_0_71(arg_18_0, arg_18_1)
	if arg_18_0 == var_0_34 then
		local var_18_0, var_18_1, var_18_2, var_18_3 = var_0_67()

		return var_18_0 + 6 + (arg_18_1 - 0.5) * var_0_22 - var_0_43, var_18_1 + var_18_3 / 2
	end

	local var_18_4, var_18_5 = var_0_66(arg_18_0)
	local var_18_6 = var_0_61()
	local var_18_7 = arg_18_1 - 1

	return var_18_4 + (var_18_7 % var_18_6 + 0.5) * var_0_22, var_18_5 + math.floor(var_18_7 / var_18_6) * var_0_17 + var_0_17 / 2
end

local function var_0_72(arg_19_0, arg_19_1)
	if var_0_54(arg_19_0, arg_19_1, var_0_60()) then
		for iter_19_0 = 1, #var_0_8.TIERS do
			if var_0_54(arg_19_0, arg_19_1, var_0_63(iter_19_0)) then
				return iter_19_0
			end
		end
	end

	if var_0_58() and var_0_54(arg_19_0, arg_19_1, var_0_67()) then
		return var_0_34
	end

	return nil
end

local function var_0_73(arg_20_0, arg_20_1, arg_20_2)
	local var_20_0 = var_0_57(arg_20_0)
	local var_20_1, var_20_2 = var_0_66(arg_20_0)
	local var_20_3 = var_0_61()
	local var_20_4 = var_0_0.clamp(math.floor((arg_20_2 - var_20_2) / var_0_17), 0, var_0_62(arg_20_0) - 1)
	local var_20_5 = var_0_0.clamp(math.floor((arg_20_1 - var_20_1) / var_0_22 + 0.5), 0, var_20_3)

	return var_0_0.clamp(var_20_4 * var_20_3 + var_20_5 + 1, 1, #var_20_0 + 1)
end

local function var_0_74(arg_21_0, arg_21_1)
	local var_21_0 = var_0_72(arg_21_0, arg_21_1)

	if not var_21_0 then
		return nil
	end

	local var_21_1 = var_0_57(var_21_0)

	for iter_21_0 = #var_21_1, 1, -1 do
		local var_21_2, var_21_3 = var_0_71(var_21_0, iter_21_0)

		if math.abs(arg_21_0 - var_21_2) <= var_0_22 / 2 and math.abs(arg_21_1 - var_21_3) <= var_0_17 / 2 then
			return var_21_1[iter_21_0], var_21_0, iter_21_0
		end
	end

	return nil
end

local function var_0_75()
	local var_22_0, var_22_1, var_22_2 = var_0_67()
	local var_22_3 = #var_0_8.unplaced()

	var_0_43 = var_0_0.clamp(var_0_43, 0, math.max(0, var_22_3 * var_0_22 + 12 - var_22_2))
	var_0_44 = var_0_0.clamp(var_0_44, 0, var_0_65())
end

local function var_0_76()
	var_0_53 = var_0_8.community(var_0_41)

	if type(var_0_53) ~= "table" then
		for iter_23_0 = 1, #var_0_8.TIERS do
			var_0_52[iter_23_0] = {}
		end

		return
	end

	if var_0_52.from ~= var_0_53 or var_0_52.ver ~= var_0_8.version() then
		var_0_52 = var_0_8.orderedRows(var_0_53)
		var_0_52.from, var_0_52.ver = var_0_53, var_0_8.version()
	end
end

local function var_0_77(arg_24_0, arg_24_1, arg_24_2, arg_24_3, arg_24_4, arg_24_5)
	local var_24_0 = require("fish").spriteForId(arg_24_0)

	if not var_24_0 then
		return
	end

	local var_24_1 = var_0_2.spriteBounds[var_24_0] or {
		y = 0,
		x = 0,
		w = var_24_0:getWidth(),
		h = var_24_0:getHeight()
	}
	local var_24_2 = math.min(arg_24_3 / var_24_1.w, arg_24_4 / var_24_1.h)

	love.graphics.setColor(1, 1, 1, arg_24_5 or 1)
	love.graphics.draw(var_24_0, arg_24_1, arg_24_2, 0, var_24_2, var_24_2, var_24_1.x + var_24_1.w / 2, var_24_1.y + var_24_1.h / 2)
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_78(arg_25_0)
	local var_25_0 = require("fish").byId[arg_25_0]

	return var_25_0 and var_25_0.name or "???"
end

local function var_0_79(arg_26_0)
	local var_26_0 = var_0_8.TIERS[arg_26_0]
	local var_26_1, var_26_2, var_26_3, var_26_4 = var_0_63(arg_26_0)

	love.graphics.setColor(var_0_35)
	love.graphics.rectangle("fill", var_26_1 + var_0_19, var_26_2, var_26_3 - var_0_19, var_26_4)
	var_0_0.setColor(var_26_0.color, 1)
	love.graphics.rectangle("fill", var_26_1, var_26_2, var_0_19, var_26_4)
	love.graphics.setFont(var_0_2.fonts.med)
	love.graphics.setColor(0.08, 0.06, 0.06, 0.9)
	love.graphics.printf(var_26_0.id, var_26_1, var_26_2 + var_26_4 / 2 - var_0_2.fonts.med:getHeight() / 2, var_0_19, "center")

	local var_26_5 = var_0_57(arg_26_0)

	if var_0_55() and var_0_72(var_0_39.x, var_0_39.y) == arg_26_0 then
		var_0_0.setColor(var_26_0.color, 0.22)
		love.graphics.rectangle("fill", var_26_1 + var_0_19, var_26_2, var_26_3 - var_0_19, var_26_4)
	end

	for iter_26_0, iter_26_1 in ipairs(var_26_5) do
		local var_26_6, var_26_7 = var_0_71(arg_26_0, iter_26_0)

		var_0_77(iter_26_1, var_26_6, var_26_7, var_0_22 - 6, var_0_23, var_0_56(iter_26_1) and 0.25 or 1)
	end
end

local function var_0_80()
	local var_27_0, var_27_1, var_27_2, var_27_3 = var_0_60()

	love.graphics.stencil(function()
		love.graphics.rectangle("fill", var_27_0, var_27_1, var_27_2, var_27_3)
	end, "replace", 1)
	love.graphics.setStencilTest("greater", 0)

	for iter_27_0 = 1, #var_0_8.TIERS do
		local var_27_4, var_27_5, var_27_6, var_27_7 = var_0_63(iter_27_0)

		if var_27_1 <= var_27_5 + var_27_7 and var_27_5 <= var_27_1 + var_27_3 then
			var_0_79(iter_27_0)
		end
	end

	love.graphics.setStencilTest()

	local var_27_8 = var_0_65()

	if var_27_8 > 0 then
		var_0_0.drawScrollbar(var_27_0 + var_27_2 - 6, var_27_1, var_27_3, var_0_64(), var_0_44, var_27_8, 0.55)
	end
end

local function var_0_81()
	local var_29_0, var_29_1, var_29_2, var_29_3 = var_0_67()

	love.graphics.setColor(0, 0, 0, 0.3)
	love.graphics.rectangle("fill", var_29_0, var_29_1, var_29_2, var_29_3)

	if var_0_55() and var_0_72(var_0_39.x, var_0_39.y) == var_0_34 then
		love.graphics.setColor(1, 1, 1, 0.1)
		love.graphics.rectangle("fill", var_29_0, var_29_1, var_29_2, var_29_3)
	end

	math.randomseed(4471)
	var_0_0.setInk(0.35)
	var_0_1.sketchRect(var_29_0, var_29_1, var_29_2, var_29_3, 0.4, 1)

	local var_29_4 = var_0_8.unplaced()

	love.graphics.stencil(function()
		love.graphics.rectangle("fill", var_29_0 + 2, var_29_1, var_29_2 - 4, var_29_3)
	end, "replace", 1)
	love.graphics.setStencilTest("greater", 0)

	for iter_29_0, iter_29_1 in ipairs(var_29_4) do
		local var_29_5, var_29_6 = var_0_71(var_0_34, iter_29_0)

		if var_29_5 > var_29_0 - var_0_22 and var_29_5 < var_29_0 + var_29_2 + var_0_22 then
			var_0_77(iter_29_1, var_29_5, var_29_6, var_0_22 - 8, var_0_23, var_0_56(iter_29_1) and 0.25 or 1)
		end
	end

	love.graphics.setStencilTest()
end

local function var_0_82()
	local var_31_0, var_31_1, var_31_2, var_31_3 = var_0_60()
	local var_31_4

	if var_0_53 == nil then
		var_31_4 = var_0_9("tierlist.offline")
	elseif var_0_53 == false then
		var_31_4 = var_0_9("tierlist.counting")
	else
		return
	end

	love.graphics.setFont(var_0_2.fonts.small)
	var_0_0.setInk(0.75)
	love.graphics.printf(var_31_4, var_31_0, var_31_1 + var_31_3 / 2 - 9, var_31_2, "center")
end

local function var_0_83()
	local var_32_0 = var_0_8.hasVoted()

	for iter_32_0, iter_32_1 in ipairs(var_0_32) do
		local var_32_1, var_32_2, var_32_3, var_32_4 = var_0_68(iter_32_0)
		local var_32_5 = var_0_41 == iter_32_1
		local var_32_6 = iter_32_1 ~= "mine" and not var_32_0

		if var_32_5 then
			love.graphics.setColor(0.95, 0.92, 0.84, 0.92)
		else
			love.graphics.setColor(0, 0, 0, 0.35)
		end

		love.graphics.rectangle("fill", var_32_1, var_32_2, var_32_3, var_32_4, var_32_4 / 2, var_32_4 / 2)
		love.graphics.setFont(var_0_2.fonts.small)

		if var_32_5 then
			love.graphics.setColor(0.1, 0.08, 0.07, 1)
		else
			var_0_0.setInk(var_32_6 and 0.35 or 0.8)
		end

		love.graphics.printf(var_0_9(var_0_33[iter_32_1]), var_32_1, var_32_2 + var_32_4 / 2 - 9, var_32_3, "center")
	end
end

local function var_0_84()
	local var_33_0 = var_0_48.zone
	local var_33_1 = var_0_57(var_33_0)

	if var_0_42 then
		if var_33_0 == var_0_34 then
			local var_33_2, var_33_3, var_33_4, var_33_5 = var_0_67()

			return var_33_2 + var_33_4 / 2, var_33_3 + var_33_5 / 2
		end

		return var_0_71(var_33_0, var_0_48.index)
	end

	if var_33_1[var_0_48.index] then
		return var_0_71(var_33_0, var_0_48.index)
	end

	local var_33_6
	local var_33_7
	local var_33_8

	if var_33_0 == var_0_34 then
		local var_33_9, var_33_10, var_33_11, var_33_12 = var_0_67()

		var_33_6, var_33_7, var_33_8 = var_33_9, var_33_10, var_33_12
	else
		local var_33_13, var_33_14, var_33_15, var_33_16 = var_0_66(var_33_0)

		var_33_6, var_33_7, var_33_8 = var_33_13, var_33_14, var_33_16
	end

	return var_33_6 + var_0_22 / 2, var_33_7 + var_33_8 / 2
end

local function var_0_85()
	if var_0_6.mode() ~= "focus" then
		return
	end

	local var_34_0, var_34_1 = var_0_84()

	var_0_0.setColor(var_0_0.GOLD, 0.9)
	love.graphics.setLineWidth(2.5)
	love.graphics.rectangle("line", var_34_0 - var_0_22 / 2, var_34_1 - var_0_23 / 2 - 4, var_0_22, var_0_23 + 8, 6, 6)
	love.graphics.setLineWidth(1.6)

	if var_0_42 then
		var_0_77(var_0_42.id, var_34_0, var_34_1 - 32, var_0_22, var_0_23, 1)
	end

	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_86()
	var_0_7.draw(var_0_9("tierlist.title"), var_0_2.fonts.big, var_0_11, var_0_12, var_0_0.INK, 1, 0, var_0_38)
end

local function var_0_87()
	local var_36_0, var_36_1, var_36_2, var_36_3 = var_0_69()

	var_0_5.draw(var_0_49, var_36_0, var_36_1, var_36_2, var_36_3, 5511)

	if var_0_41 == "mine" then
		local var_36_4, var_36_5, var_36_6, var_36_7 = var_0_70()

		var_0_5.draw(var_0_50, var_36_4, var_36_5, var_36_6, var_36_7, 5512)
	end
end

local function var_0_88()
	if var_0_46 and not var_0_42 then
		require("tinshop").drawHoverChip(var_0_78(var_0_46.id), var_0_46.x, var_0_46.y - var_0_23 / 2 - 14, var_0_47, 0, nil)
	end
end

local function var_0_89()
	if not var_0_55() then
		return
	end

	love.graphics.push()
	love.graphics.translate(var_0_39.x, var_0_39.y)
	love.graphics.rotate(math.sin(var_0_38 * 6) * 0.06)
	var_0_77(var_0_42.id, 0, 0, var_0_22 * 1.25, var_0_23 * 1.25, 1)
	love.graphics.pop()
end

local function var_0_90()
	for iter_39_0, iter_39_1 in ipairs(var_0_45) do
		local var_39_0 = math.min(1, (var_0_31 - iter_39_1.age) / 0.4)

		love.graphics.setFont(var_0_2.fonts.small)
		var_0_0.setColor(iter_39_1.ok and var_0_0.GOLD or var_0_0.BAD, var_39_0)
		love.graphics.printf(iter_39_1.text, iter_39_1.x - 160, iter_39_1.y - 22 - iter_39_1.age * 30, 320, "center")
	end

	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_91(arg_40_0, arg_40_1, arg_40_2, arg_40_3)
	var_0_45[#var_0_45 + 1] = {
		age = 0,
		text = arg_40_0,
		ok = arg_40_1,
		x = arg_40_2,
		y = arg_40_3
	}
end

local function var_0_92()
	var_0_3.back(var_0_40)
end

local function var_0_93(arg_42_0)
	if arg_42_0 ~= "mine" and not var_0_8.hasVoted() then
		local var_42_0, var_42_1, var_42_2 = var_0_68(arg_42_0 == "friends" and 2 or 3)

		var_0_91(var_0_9("tierlist.vote_first"), false, var_42_0 + var_42_2 / 2, var_42_1 + 40)
		var_0_2.playSfx(var_0_2.sounds.tabFail, true)

		return
	end

	if arg_42_0 ~= var_0_41 then
		var_0_41, var_0_42 = arg_42_0
		var_0_48.zone, var_0_48.index = 1, 1
		var_0_44 = 0

		var_0_2.playSfx(var_0_2.sounds.btnHover, true)
	end
end

local function var_0_94()
	for iter_43_0, iter_43_1 in ipairs(var_0_32) do
		if iter_43_1 == var_0_41 then
			return var_0_32[iter_43_0 % #var_0_32 + 1]
		end
	end

	return "mine"
end

local function var_0_95()
	local var_44_0, var_44_1, var_44_2 = var_0_70()

	if var_0_8.vote() == "empty" then
		var_0_91(var_0_9("tierlist.rank_first"), false, var_44_0 + var_44_2 / 2, var_44_1 - 6)
		var_0_2.playSfx(var_0_2.sounds.tabFail, true)

		return
	end

	var_0_93("global")
end

local function var_0_96(arg_45_0, arg_45_1)
	local var_45_0 = var_0_72(arg_45_0, arg_45_1)

	if var_45_0 == var_0_34 then
		var_0_8.place(var_0_42.id, nil)
	elseif var_45_0 then
		var_0_8.place(var_0_42.id, var_45_0, var_0_73(var_45_0, arg_45_0, arg_45_1))
	end

	var_0_2.playSfx(var_0_2.sounds.dragClick, true)
end

function var_0_10.enter(arg_46_0)
	require("keyart").enter()

	var_0_36, var_0_37 = var_0_4.dims()
	var_0_40 = arg_46_0 and arg_46_0.back or "game"
	var_0_38, var_0_42, var_0_51 = 0
	var_0_41 = "mine"
	var_0_43, var_0_44 = 0, 0
	var_0_45 = {}
	var_0_48.zone, var_0_48.index = 1, 1
	var_0_49 = var_0_5.new(var_0_9("common.back"), var_0_92)
	var_0_50 = var_0_5.new(var_0_9("tierlist.vote"), var_0_95)
	var_0_49.fill = var_0_0.ROYALE
	var_0_49.pattern = var_0_2.images.cashPattern
	var_0_50.pattern = var_0_2.images.cashPattern
end

local function var_0_97()
	if var_0_42 and not var_0_42.moved and not var_0_42.fromPad and math.abs(var_0_39.x - var_0_42.startX) + math.abs(var_0_39.y - var_0_42.startY) > var_0_29 then
		var_0_42.moved = true
	end
end

local function var_0_98(arg_48_0)
	if not var_0_55() then
		return
	end

	local var_48_0, var_48_1, var_48_2, var_48_3 = var_0_60()
	local var_48_4 = 0

	if var_0_39.y < var_48_1 + var_0_27 then
		var_48_4 = -var_0_0.clamp((var_48_1 + var_0_27 - var_0_39.y) / var_0_27, 0, 1)
	elseif var_0_39.y > var_48_1 + var_48_3 - var_0_27 and (var_0_39.y <= var_48_1 + var_48_3 or not var_0_58()) then
		var_48_4 = var_0_0.clamp((var_0_39.y - (var_48_1 + var_48_3 - var_0_27)) / var_0_27, 0, 1)
	end

	if var_48_4 ~= 0 then
		var_0_44 = var_0_44 + var_48_4 * var_0_28 * arg_48_0

		var_0_75()
	end
end

local function var_0_99()
	if var_0_6.mode() == "focus" then
		local var_49_0 = var_0_57(var_0_48.zone)

		if var_49_0[var_0_48.index] and not var_0_42 then
			return var_49_0[var_0_48.index], var_0_48.zone, var_0_48.index
		end
	elseif not var_0_42 then
		return var_0_74(var_0_39.x, var_0_39.y)
	end

	return nil
end

local function var_0_100(arg_50_0)
	local var_50_0, var_50_1, var_50_2 = var_0_99()

	if var_50_0 then
		local var_50_3, var_50_4 = var_0_71(var_50_1, var_50_2)

		if not var_0_46 or var_0_46.id ~= var_50_0 then
			var_0_47 = 0
		end

		var_0_46 = {
			id = var_50_0,
			x = var_50_3,
			y = var_50_4
		}
		var_0_47 = math.min(1, var_0_47 + arg_50_0 / var_0_30)
	else
		var_0_46 = nil
	end
end

local function var_0_101()
	if var_0_8.voteCurrent() then
		return "tierlist.voted"
	end

	return var_0_8.hasVoted() and "tierlist.revote" or "tierlist.vote"
end

local function var_0_102(arg_52_0)
	var_0_50.label = var_0_9(var_0_101())

	local var_52_0 = var_0_54(var_0_39.x, var_0_39.y, var_0_69())
	local var_52_1 = var_0_41 == "mine" and var_0_54(var_0_39.x, var_0_39.y, var_0_70())

	var_0_5.update(var_0_49, arg_52_0, var_52_0, var_0_51 == var_0_49)
	var_0_5.update(var_0_50, arg_52_0, var_52_1, var_0_51 == var_0_50)

	return var_52_0, var_52_1
end

local function var_0_103(arg_53_0)
	for iter_53_0 = #var_0_45, 1, -1 do
		local var_53_0 = var_0_45[iter_53_0]

		var_53_0.age = var_53_0.age + arg_53_0

		if var_53_0.age > var_0_31 then
			table.remove(var_0_45, iter_53_0)
		end
	end
end

local function var_0_104()
	return var_0_54(var_0_39.x, var_0_39.y, var_0_68(1)) or var_0_54(var_0_39.x, var_0_39.y, var_0_68(2)) or var_0_54(var_0_39.x, var_0_39.y, var_0_68(3))
end

local function var_0_105()
	local var_55_0 = {}

	if var_0_41 == "mine" then
		var_55_0[#var_55_0 + 1] = {
			"a",
			var_0_9(var_0_42 and "tierlist.hint_drop" or "tierlist.hint_pick")
		}
		var_55_0[#var_55_0 + 1] = {
			"x",
			var_0_9("tierlist.vote")
		}
	end

	var_55_0[#var_55_0 + 1] = {
		"y",
		var_0_9(var_0_33[var_0_94()])
	}
	var_55_0[#var_55_0 + 1] = {
		"b",
		var_0_9(var_0_42 and "tierlist.hint_cancel" or "hint.back")
	}

	require("glyphs").setHints(var_55_0)
end

function var_0_10.update(arg_56_0)
	require("keyart").update(arg_56_0)

	var_0_36, var_0_37 = var_0_4.dims()
	arg_56_0 = arg_56_0 or 0
	var_0_38 = var_0_38 + arg_56_0
	var_0_39.x, var_0_39.y = var_0_4.mouse()

	var_0_75()

	if var_0_41 ~= "mine" then
		var_0_76()
	end

	var_0_97()
	var_0_98(arg_56_0)
	var_0_100(arg_56_0)

	local var_56_0, var_56_1 = var_0_102(arg_56_0)

	var_0_103(arg_56_0)
	var_0_6.setHoverCursor(var_56_0 or var_56_1 or var_0_104() or var_0_46 ~= nil, var_0_42 ~= nil)
	var_0_105()
end

function var_0_10.draw()
	var_0_86()
	var_0_83()
	var_0_80()

	if var_0_58() then
		var_0_81()
	elseif var_0_41 ~= "mine" then
		var_0_82()
	end

	var_0_87()
	var_0_85()
	var_0_88()
	var_0_89()
	var_0_90()
end

function var_0_10.mousepressed(arg_58_0, arg_58_1, arg_58_2)
	if arg_58_2 ~= 1 then
		return
	end

	if var_0_54(arg_58_0, arg_58_1, var_0_69()) then
		var_0_51 = var_0_49

		return
	end

	if var_0_41 == "mine" and var_0_54(arg_58_0, arg_58_1, var_0_70()) then
		var_0_51 = var_0_50

		return
	end

	for iter_58_0, iter_58_1 in ipairs(var_0_32) do
		if var_0_54(arg_58_0, arg_58_1, var_0_68(iter_58_0)) then
			var_0_93(iter_58_1)

			return
		end
	end

	if var_0_41 ~= "mine" then
		return
	end

	local var_58_0 = var_0_74(arg_58_0, arg_58_1)

	if var_58_0 then
		var_0_42 = {
			moved = false,
			id = var_58_0,
			startX = arg_58_0,
			startY = arg_58_1
		}

		var_0_2.playSfx(var_0_2.sounds.dragClick, true)
	end
end

function var_0_10.mousereleased(arg_59_0, arg_59_1, arg_59_2)
	if arg_59_2 ~= 1 then
		return
	end

	if var_0_42 then
		if var_0_42.moved then
			var_0_96(arg_59_0, arg_59_1)
		end

		var_0_42 = nil

		return
	end

	local var_59_0 = var_0_51

	var_0_51 = nil

	if var_59_0 == var_0_49 and var_0_54(arg_59_0, arg_59_1, var_0_69()) then
		var_59_0.action()
	end

	if var_59_0 == var_0_50 and var_0_54(arg_59_0, arg_59_1, var_0_70()) then
		var_59_0.action()
	end
end

function var_0_10.wheelmoved(arg_60_0, arg_60_1)
	if var_0_41 == "mine" and var_0_54(var_0_39.x, var_0_39.y, var_0_67()) then
		var_0_43 = var_0_43 - arg_60_1 * 48
	else
		var_0_44 = var_0_44 - arg_60_1 * 40
	end

	var_0_75()
end

function var_0_10.keypressed(arg_61_0)
	if arg_61_0 == "escape" then
		if var_0_42 then
			var_0_42 = nil
		else
			var_0_92()
		end
	elseif arg_61_0 == "tab" then
		var_0_93(var_0_94())
	end
end

local function var_0_106()
	local var_62_0, var_62_1, var_62_2, var_62_3 = var_0_60()
	local var_62_4, var_62_5 = var_0_71(var_0_48.zone, var_0_48.index)

	if var_62_1 > var_62_5 - var_0_17 / 2 then
		var_0_44 = var_0_44 - (var_62_1 - (var_62_5 - var_0_17 / 2))
	end

	if var_62_5 + var_0_17 / 2 > var_62_1 + var_62_3 then
		var_0_44 = var_0_44 + (var_62_5 + var_0_17 / 2 - (var_62_1 + var_62_3))
	end

	var_0_75()
end

local function var_0_107()
	local var_63_0, var_63_1, var_63_2 = var_0_67()
	local var_63_3 = var_63_0 + 6 + (var_0_48.index - 0.5) * var_0_22 - var_0_43

	if var_63_3 < var_63_0 + var_0_22 then
		var_0_43 = var_0_43 - (var_63_0 + var_0_22 - var_63_3)
	end

	if var_63_3 > var_63_0 + var_63_2 - var_0_22 then
		var_0_43 = var_0_43 + (var_63_3 - (var_63_0 + var_63_2 - var_0_22))
	end

	var_0_75()
end

local function var_0_108()
	if var_0_48.zone == var_0_34 and not var_0_58() then
		var_0_48.zone = #var_0_8.TIERS
	end

	local var_64_0 = #var_0_57(var_0_48.zone)

	var_0_48.index = var_0_0.clamp(var_0_48.index, 1, math.max(1, var_0_42 and var_64_0 + 1 or var_64_0))

	if var_0_48.zone ~= var_0_34 then
		var_0_106()
	else
		var_0_107()
	end
end

local function var_0_109(arg_65_0)
	local var_65_0 = var_0_58() and var_0_34 or #var_0_8.TIERS

	if arg_65_0 == "dpup" or arg_65_0 == "dpdown" then
		var_0_48.zone = var_0_0.clamp(var_0_48.zone + (arg_65_0 == "dpup" and -1 or 1), 1, var_65_0)
	elseif arg_65_0 == "dpleft" or arg_65_0 == "dpright" then
		var_0_48.index = var_0_48.index + (arg_65_0 == "dpleft" and -1 or 1)
	else
		return false
	end

	var_0_108()
	var_0_2.playSfx(var_0_2.sounds.dragClick, true)

	return true
end

local function var_0_110()
	if var_0_42 then
		if var_0_48.zone == var_0_34 then
			var_0_8.place(var_0_42.id, nil)
		else
			var_0_8.place(var_0_42.id, var_0_48.zone, var_0_48.index)
		end

		var_0_42 = nil

		var_0_2.playSfx(var_0_2.sounds.dragClick, true)
	else
		local var_66_0 = var_0_57(var_0_48.zone)[var_0_48.index]

		if var_66_0 then
			var_0_42 = {
				startY = 0,
				moved = false,
				startX = 0,
				fromPad = true,
				id = var_66_0
			}

			var_0_2.playSfx(var_0_2.sounds.dragClick, true)
		end
	end

	var_0_108()
end

function var_0_10.gamepadpressed(arg_67_0, arg_67_1)
	if arg_67_1 == "b" or arg_67_1 == "start" then
		if var_0_42 and arg_67_1 == "b" then
			var_0_42 = nil
		else
			var_0_92()
		end

		return true
	end

	if arg_67_1 == "y" then
		var_0_93(var_0_94())

		return true
	end

	if var_0_109(arg_67_1) then
		return true
	end

	if var_0_41 ~= "mine" then
		return true
	end

	if arg_67_1 == "x" then
		var_0_95()
	elseif arg_67_1 == "a" then
		var_0_110()
	end

	return true
end

return var_0_10
