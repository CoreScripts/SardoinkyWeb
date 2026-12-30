local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("viewport")
local var_0_3 = require("sketch")
local var_0_4 = require("floatingtext")
local var_0_5 = require("steam")
local var_0_6 = require("rankguard")
local var_0_7 = require("locker")
local var_0_8 = require("input")
local var_0_9 = require("glyphs")
local var_0_10 = require("i18n").t
local var_0_11 = {}
local var_0_12 = 236
local var_0_13 = 294

var_0_11.W, var_0_11.H = var_0_12, var_0_13

local var_0_14 = 38
local var_0_15 = var_0_14
local var_0_16 = 24
local var_0_17 = 12
local var_0_18 = 34
local var_0_19 = 4
local var_0_20 = 68
local var_0_21 = 30
local var_0_22 = 7
local var_0_23 = 2
local var_0_24 = var_0_21 - var_0_23 * 2
local var_0_25 = 40
local var_0_26 = 44
local var_0_27 = var_0_26 + var_0_24 + 6
local var_0_28 = 14
local var_0_29 = 100
local var_0_30 = 0.22
local var_0_31 = 0.18
local var_0_32 = 0.55
local var_0_33 = 0.03
local var_0_34 = 1915
local var_0_35 = 1913
local var_0_36 = {}
local var_0_37 = {
	"global",
	"friends"
}
local var_0_38 = "global"
local var_0_39
local var_0_40
local var_0_41
local var_0_42
local var_0_43
local var_0_44 = false
local var_0_45 = -math.huge
local var_0_46
local var_0_47 = setmetatable({}, {
	__mode = "k"
})

local function var_0_48(arg_1_0)
	local var_1_0 = var_0_47[arg_1_0]

	if var_1_0 then
		return var_1_0
	end

	local var_1_1 = {
		hidden = 0,
		rows = {}
	}

	for iter_1_0, iter_1_1 in ipairs(arg_1_0) do
		if var_0_6.entryOk(iter_1_1.id, iter_1_1.score, iter_1_1.details) then
			var_1_1.rows[#var_1_1.rows + 1] = iter_1_1
		else
			var_1_1.hidden = var_1_1.hidden + 1
		end
	end

	table.sort(var_1_1.rows, function(arg_2_0, arg_2_1)
		return arg_2_0.worth > arg_2_1.worth
	end)

	var_0_47[arg_1_0] = var_1_1

	return var_1_1
end

local function var_0_49(arg_3_0, arg_3_1)
	local var_3_0 = var_0_1.fonts.small

	arg_3_0.rankText = arg_3_0.rank and "#" .. arg_3_0.rank or "#-"

	local var_3_1, var_3_2 = var_0_0.moneyText(arg_3_0.row.worth, var_0_0.GOLD)

	arg_3_0.money = var_0_0.fitText(var_3_0, var_3_2, var_0_29)
	arg_3_0.moneyW = var_3_0:getWidth(arg_3_0.money)
	arg_3_0.moneyTint = arg_3_0.money == var_3_2 and var_3_1 or nil
	arg_3_0.name = var_0_0.fitText(var_3_0, arg_3_1, math.max(0, var_0_12 - var_0_28 - arg_3_0.moneyW - 8 - var_0_27))
end

local function var_0_50(arg_4_0, arg_4_1)
	for iter_4_0, iter_4_1 in ipairs(arg_4_0) do
		if arg_4_1 >= iter_4_1.worth then
			return iter_4_0
		end
	end

	return #arg_4_0 + 1
end

local function var_0_51(arg_5_0, arg_5_1)
	local var_5_0 = {}

	for iter_5_0 = 1, math.min(#arg_5_0, var_0_22) do
		var_5_0[iter_5_0] = arg_5_0[iter_5_0]
	end

	if arg_5_1 > var_0_22 then
		var_5_0[var_0_22] = arg_5_0[arg_5_1]
	end

	return var_5_0
end

local function var_0_52(arg_6_0)
	var_0_44 = false

	for iter_6_0, iter_6_1 in ipairs(arg_6_0) do
		local var_6_0 = iter_6_1.row.you and var_0_5.myName() or var_0_5.playerName(iter_6_1.row.id)

		if not var_6_0 then
			var_6_0, var_0_44 = "...", true
		end

		var_0_49(iter_6_1, var_6_0)
	end
end

local function var_0_53(arg_7_0, arg_7_1, arg_7_2)
	local var_7_0 = var_0_48(arg_7_0)
	local var_7_1 = var_0_7.totalWorth()
	local var_7_2 = var_0_50(var_7_0.rows, var_7_1)
	local var_7_3 = var_7_2

	if var_7_2 > #var_7_0.rows and not arg_7_1 then
		var_7_3 = arg_7_2 and math.max(var_7_2, arg_7_2 - var_7_0.hidden) or nil
	end

	local var_7_4 = {}

	for iter_7_0, iter_7_1 in ipairs(var_7_0.rows) do
		var_7_4[#var_7_4 + 1] = {
			rank = iter_7_0 < var_7_2 and iter_7_0 or iter_7_0 + 1,
			row = iter_7_1
		}
	end

	table.insert(var_7_4, var_7_2, {
		rank = var_7_3,
		row = {
			you = true,
			id = var_0_5.myId(),
			worth = var_7_1
		}
	})

	local var_7_5 = var_0_51(var_7_4, var_7_2)

	var_0_52(var_7_5)

	return var_7_5
end

local function var_0_54(arg_8_0)
	return arg_8_0 == "global" and "friends" or "global"
end

local function var_0_55()
	return not var_0_5.available
end

local function var_0_56()
	local var_10_0 = {
		row = {
			you = true,
			id = "0",
			worth = var_0_7.totalWorth()
		}
	}

	var_0_49(var_10_0, var_0_10("menu.board_you"))

	return {
		var_10_0
	}
end

local function var_0_57(arg_11_0, arg_11_1)
	return not var_0_40 or var_0_39 ~= var_0_41 or var_0_7.totalWorth() ~= var_0_42 or arg_11_1 ~= var_0_43 or var_0_44 and arg_11_0 - var_0_45 > 1
end

function var_0_11.update()
	if var_0_55() then
		var_0_39 = "offline"

		if var_0_41 ~= "offline" or var_0_7.totalWorth() ~= var_0_42 then
			var_0_40, var_0_41, var_0_42 = var_0_56(), "offline", var_0_7.totalWorth()
		end

		return
	end

	local var_12_0, var_12_1 = var_0_5.board(var_0_38, var_0_22)

	var_0_39 = var_12_0

	if var_0_39 == nil then
		return
	end

	local var_12_2 = love.timer.getTime()
	local var_12_3 = var_0_5.myBoardRank()

	if var_0_57(var_12_2, var_12_3) then
		var_0_40 = var_0_53(var_0_39 or {}, var_12_1 or var_0_39 == false, var_12_3)
		var_0_41, var_0_42, var_0_43, var_0_45 = var_0_39, var_0_7.totalWorth(), var_12_3, var_12_2
	end
end

function var_0_11.visible()
	return var_0_39 ~= nil and var_0_40 ~= nil
end

function var_0_11.setTab(arg_14_0)
	if arg_14_0 == var_0_38 then
		return
	end

	var_0_38 = arg_14_0

	var_0_1.playSfx(var_0_1.sounds.btnClick, true)
end

function var_0_11.keypressed(arg_15_0)
	if arg_15_0 ~= "tab" or var_0_55() then
		return false
	end

	var_0_11.setTab(var_0_54(var_0_38))

	return true
end

function var_0_11.gamepadpressed(arg_16_0)
	if arg_16_0 ~= "leftshoulder" and arg_16_0 ~= "rightshoulder" or var_0_55() then
		return false
	end

	var_0_11.setTab(var_0_54(var_0_38))

	return true
end

local function var_0_58(arg_17_0)
	local var_17_0 = var_0_8.padActive() and var_0_18 or var_0_17
	local var_17_1 = (var_0_12 - var_17_0 * 2 - var_0_19) / 2

	return var_17_0 + (arg_17_0 - 1) * (var_17_1 + var_0_19), var_0_15, var_17_1, var_0_16
end

local function var_0_59(arg_18_0, arg_18_1)
	if var_0_55() then
		if var_0_46 and var_0_0.pointIn(arg_18_0, arg_18_1, var_0_46[1], var_0_46[2], var_0_46[3], var_0_46[4]) then
			return "link"
		end

		return nil
	end

	for iter_18_0, iter_18_1 in ipairs(var_0_37) do
		if var_0_0.pointIn(arg_18_0, arg_18_1, var_0_58(iter_18_0)) then
			return iter_18_1
		end
	end

	return nil
end

function var_0_11.hovers(arg_19_0, arg_19_1)
	return var_0_59(arg_19_0, arg_19_1) ~= nil
end

function var_0_11.click(arg_20_0, arg_20_1)
	local var_20_0 = var_0_59(arg_20_0, arg_20_1)

	if var_20_0 == "link" then
		var_0_1.playSfx(var_0_1.sounds.btnClick, true)
		var_0_5.openStorePage()
	elseif var_20_0 then
		var_0_11.setTab(var_20_0)
	end

	return var_20_0 ~= nil
end

local function var_0_60(arg_21_0)
	return (var_0_55() and var_0_15 + 4 or var_0_20) + (arg_21_0 - 1) * var_0_21
end

local function var_0_61(arg_22_0)
	if arg_22_0 then
		love.graphics.setColor(1, 1, 1, var_0_31)
	else
		love.graphics.setColor(0, 0, 0, var_0_30)
	end
end

local function var_0_62(arg_23_0)
	local var_23_0 = var_0_1.fonts.small

	love.graphics.setFont(var_23_0)

	for iter_23_0, iter_23_1 in ipairs(var_0_37) do
		local var_23_1, var_23_2, var_23_3, var_23_4 = var_0_58(iter_23_0)
		local var_23_5 = iter_23_1 == var_0_38

		var_0_61(var_23_5)
		love.graphics.rectangle("fill", var_23_1, var_23_2, var_23_3, var_23_4)

		if var_23_5 then
			math.randomseed(var_0_34)
			var_0_0.setColor(arg_23_0, 0.8)
			love.graphics.setLineWidth(1.4)
			var_0_3.sketchRect(var_23_1, var_23_2, var_23_3, var_23_4, 0.4, 1)
			love.graphics.setLineWidth(1.6)
		end

		var_0_0.setInk(var_23_5 and 1 or 0.55)
		love.graphics.printf(var_0_10("menu.board_" .. iter_23_1), var_23_1, var_23_2 + (var_23_4 - var_23_0:getHeight()) / 2, var_23_3, "center")
	end

	if var_0_8.padActive() then
		local var_23_6 = var_0_15 + var_0_16 / 2

		var_0_9.draw("lb", var_0_18 / 2 + 2, var_23_6, 14, 0.9)
		var_0_9.draw("rb", var_0_12 - var_0_18 / 2 - 2, var_23_6, 14, 0.9)
	end
end

local function var_0_63()
	love.graphics.rectangle("fill", 0, 0, var_0_12, var_0_13)
end

local function var_0_64(arg_25_0, arg_25_1, arg_25_2, arg_25_3)
	if arg_25_3 then
		love.graphics.stencil(var_0_63, "replace", 1)
		love.graphics.setStencilTest("greater", 0)
	else
		var_0_2.setLogicalScissor(arg_25_0, arg_25_1, var_0_12, var_0_13)
	end

	require("patternfill").draw(var_0_1.images.pattern16, var_0_36, "quad", 0, 0, var_0_12, var_0_13, var_0_32, var_0_33, true, nil, math.rad(2))
	require("felt").drawGrime(0, 0, var_0_12, var_0_13, arg_25_2, 1)

	if arg_25_3 then
		love.graphics.setStencilTest()
	else
		var_0_2.clearLogicalScissor()
	end
end

local function var_0_65(arg_26_0)
	math.randomseed(var_0_35)
	var_0_0.setColor(arg_26_0, 1)
	love.graphics.setLineWidth(2)
	var_0_3.sketchRect(0, 0, var_0_12, var_0_13, 0.6, 2)
	var_0_0.setColor(arg_26_0, 0.4)
	love.graphics.setLineWidth(1.2)
	var_0_3.sketchRect(7, 7, var_0_12 - 14, var_0_13 - 14, 0.4, 1)
	love.graphics.setLineWidth(1.6)
end

local function var_0_66(arg_27_0, arg_27_1)
	local var_27_0 = var_0_5.avatar(arg_27_0)

	if var_27_0 then
		love.graphics.setColor(1, 1, 1, 1)
		love.graphics.draw(var_27_0, var_0_26, arg_27_1, 0, var_0_24 / var_27_0:getWidth(), var_0_24 / var_27_0:getHeight())
	else
		var_0_0.setInk(0.1)
		love.graphics.rectangle("fill", var_0_26, arg_27_1, var_0_24, var_0_24)
	end
end

local function var_0_67(arg_28_0, arg_28_1, arg_28_2, arg_28_3, arg_28_4)
	if arg_28_2 then
		var_0_4.draw(arg_28_0.name, arg_28_1, var_0_27, arg_28_3 + var_0_21 / 2, var_0_0.INK, 1, 1.1, nil, require("fish").rarities.legendary.gradient)
		love.graphics.setFont(arg_28_1)
	else
		var_0_0.setInk(arg_28_0.row.you and 1 or 0.85)
		love.graphics.print(arg_28_0.name, var_0_27, arg_28_4)
	end
end

local function var_0_68(arg_29_0, arg_29_1)
	if arg_29_0.moneyTint then
		love.graphics.setColor(1, 1, 1, 1)
		love.graphics.print(arg_29_0.moneyTint, var_0_12 - var_0_28 - arg_29_0.moneyW, arg_29_1)
	else
		var_0_0.setColor(var_0_0.GOLD, 1)
		love.graphics.print(arg_29_0.money, var_0_12 - var_0_28 - arg_29_0.moneyW, arg_29_1)
	end
end

local function var_0_69(arg_30_0, arg_30_1, arg_30_2)
	local var_30_0 = arg_30_1.rank == 1
	local var_30_1 = var_0_60(arg_30_0)
	local var_30_2 = var_30_1 + (var_0_21 - arg_30_2:getHeight()) / 2

	var_0_61(arg_30_1.row.you)
	love.graphics.rectangle("fill", 8, var_30_1 + var_0_23, var_0_12 - 16, var_0_21 - var_0_23 * 2)

	if var_30_0 then
		var_0_0.setColor(var_0_0.GOLD, 1)
	else
		var_0_0.setInk(0.45)
	end

	love.graphics.print(arg_30_1.rankText, var_0_25 - arg_30_2:getWidth(arg_30_1.rankText), var_30_2)
	var_0_66(arg_30_1.row.id, var_30_1 + var_0_23)
	var_0_67(arg_30_1, arg_30_2, var_30_0, var_30_1, var_30_2)
	var_0_68(arg_30_1, var_30_2)
end

local function var_0_70()
	local var_31_0 = var_0_1.fonts.small

	love.graphics.setFont(var_31_0)

	for iter_31_0, iter_31_1 in ipairs(var_0_40) do
		var_0_69(iter_31_0, iter_31_1, var_31_0)
	end
end

local function var_0_71(arg_32_0, arg_32_1, arg_32_2)
	local var_32_0 = arg_32_1:getWidth(arg_32_0)
	local var_32_1 = (var_0_12 - var_32_0) / 2

	var_0_46 = {
		var_32_1 - 8,
		arg_32_2 - 4,
		var_32_0 + 16,
		arg_32_1:getHeight() + 8
	}

	var_0_0.setColor(var_0_0.GOLD, 1)
	love.graphics.setFont(arg_32_1)
	love.graphics.print(arg_32_0, var_32_1, arg_32_2)
	love.graphics.setLineWidth(1.4)
	love.graphics.line(var_32_1, arg_32_2 + arg_32_1:getHeight() + 1, var_32_1 + var_32_0, arg_32_2 + arg_32_1:getHeight() + 1)
	love.graphics.setLineWidth(1.6)
end

local function var_0_72()
	local var_33_0 = var_0_1.fonts.tiny
	local var_33_1 = var_0_1.fonts.small
	local var_33_2 = var_0_10("menu.board_offline")
	local var_33_3 = var_0_10("menu.board_offline_link")
	local var_33_4, var_33_5 = var_33_0:getWrap(var_33_2, var_0_12 - 40)
	local var_33_6 = #var_33_5 * var_33_0:getHeight()
	local var_33_7 = 14
	local var_33_8 = var_0_60(1) + var_0_21
	local var_33_9 = var_33_8 + (var_0_13 - 14 - var_33_8 - (var_33_6 + var_33_7 + var_33_1:getHeight())) / 2

	var_0_0.setInk(0.55)
	love.graphics.setFont(var_33_0)
	love.graphics.printf(var_33_2, 20, var_33_9, var_0_12 - 40, "center")
	var_0_71(var_33_3, var_33_1, var_33_9 + var_33_6 + var_33_7)
end

local function var_0_73()
	local var_34_0

	if var_0_39 == false then
		var_34_0 = var_0_10("menu.board_asking")
	elseif var_0_38 == "friends" then
		var_34_0 = var_0_10("menu.board_none_friends")
	else
		var_34_0 = var_0_10("menu.board_none_global")
	end

	local var_34_1 = var_0_1.fonts.tiny
	local var_34_2, var_34_3 = var_34_1:getWrap(var_34_0, var_0_12 - 40)
	local var_34_4 = var_0_60(1) + var_0_21
	local var_34_5 = #var_34_3 * var_34_1:getHeight()

	var_0_0.setInk(0.55)
	love.graphics.setFont(var_34_1)
	love.graphics.printf(var_34_0, 20, var_34_4 + (var_0_13 - var_34_4 - var_34_5) / 2, var_0_12 - 40, "center")
end

function var_0_11.draw(arg_35_0, arg_35_1, arg_35_2, arg_35_3)
	if not var_0_11.visible() then
		return
	end

	local var_35_0 = require("deco")
	local var_35_1 = var_35_0.tableColor()
	local var_35_2 = var_35_0.edgeColor()

	love.graphics.push()
	love.graphics.translate(arg_35_0, arg_35_1)
	love.graphics.setColor(0, 0, 0, 0.22)
	love.graphics.rectangle("fill", 4, 6, var_0_12, var_0_13)
	var_0_0.setColor(var_35_1, 1)
	love.graphics.rectangle("fill", 0, 0, var_0_12, var_0_13)
	var_0_64(arg_35_0, arg_35_1, var_35_1, arg_35_3)
	var_0_65(var_35_2)
	var_0_0.setInk()
	var_0_4.bannerLine(var_0_10("menu.board_title"), var_0_1.fonts.med, (var_0_14 - var_0_1.fonts.med:getHeight()) / 2 + 2, var_0_12, arg_35_2, 2.3)

	if not var_0_55() then
		var_0_62(var_35_2)
	end

	var_0_70()

	if var_0_55() then
		var_0_72()
	elseif #var_0_40 <= 1 then
		var_0_73()
	end

	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.pop()
end

return var_0_11
