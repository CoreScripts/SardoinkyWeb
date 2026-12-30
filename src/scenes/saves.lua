local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("scenes")
local var_0_3 = require("viewport")
local var_0_4 = require("button")
local var_0_5 = require("subscene")
local var_0_6 = require("keyart")
local var_0_7 = require("sketch")
local var_0_8 = require("dialog")
local var_0_9 = require("input")
local var_0_10 = require("transition")
local var_0_11 = require("focus")
local var_0_12 = require("slots")
local var_0_13 = require("save")
local var_0_14 = require("platform")
local var_0_15 = require("patternfill")
local var_0_16 = require("tin")
local var_0_17 = require("i18n").t
local var_0_18 = {}
local var_0_19 = 50
local var_0_20 = 186
local var_0_21 = 176
local var_0_22 = 248
local var_0_23 = 24
local var_0_24 = 104
local var_0_25 = 38
local var_0_26 = 14
local var_0_27 = 180
local var_0_28 = 50
local var_0_29 = 260
local var_0_30 = 18
local var_0_31 = 64
local var_0_32 = 0.06
local var_0_33 = 12
local var_0_34 = 8
local var_0_35 = {
	CAN = 0.27,
	BAR_H = 8,
	FOOT_Y = 212,
	BAR_Y = 200,
	BAR_X = 16,
	RANK_Y = 160,
	CASH_Y = 138,
	CAN_ROT = 0.06,
	CAN_Y = 76,
	LABEL_Y = 16
}
local var_0_36 = 1100
local var_0_37 = 62
local var_0_38 = 60
local var_0_39 = var_0_11.new()
local var_0_40 = {}
local var_0_41 = {}
local var_0_42
local var_0_43
local var_0_44
local var_0_45
local var_0_46
local var_0_47
local var_0_48
local var_0_49
local var_0_50
local var_0_51
local var_0_52
local var_0_53
local var_0_54
local var_0_55 = {}
local var_0_56

local function var_0_57(arg_1_0)
	local var_1_0 = var_0_12.MAX * var_0_21 + (var_0_12.MAX - 1) * var_0_23

	return var_0_43 / 2 - var_1_0 / 2 + (arg_1_0 - 1) * (var_0_21 + var_0_23), var_0_20, var_0_21, var_0_22
end

local function var_0_58(arg_2_0)
	local var_2_0, var_2_1, var_2_2, var_2_3 = var_0_57(arg_2_0)

	return var_2_0 + (var_2_2 - var_0_24) / 2, var_2_1 + var_2_3 + var_0_26, var_0_24, var_0_25
end

local function var_0_59()
	if not var_0_42 then
		var_0_42 = {}

		local var_3_0 = {}

		for iter_3_0, iter_3_1 in pairs(require("cases").byMagazine or {}) do
			for iter_3_2, iter_3_3 in ipairs(iter_3_1) do
				local var_3_1 = iter_3_3.coverImage

				if var_3_1 and not var_3_0[var_3_1] then
					var_3_0[var_3_1] = true
					var_0_42[#var_0_42 + 1] = var_3_1
				end
			end
		end
	end

	return var_0_42
end

local function var_0_60(arg_4_0, arg_4_1, arg_4_2, arg_4_3, arg_4_4)
	local var_4_0 = love.math.random(3)
	local var_4_1
	local var_4_2
	local var_4_3

	if var_4_0 == 1 then
		var_4_1, var_4_2 = arg_4_1, arg_4_2 + love.math.random() * arg_4_4 * 0.7
		var_4_3 = -60 - love.math.random() * 120
	elseif var_4_0 == 2 then
		var_4_1, var_4_2 = arg_4_1 + arg_4_3, arg_4_2 + love.math.random() * arg_4_4 * 0.7
		var_4_3 = 60 + love.math.random() * 120
	else
		var_4_1, var_4_2 = arg_4_1 + love.math.random() * arg_4_3, arg_4_2
		var_4_3 = (love.math.random() - 0.5) * 200
	end

	return {
		img = arg_4_0[love.math.random(#arg_4_0)],
		x = var_4_1,
		y = var_4_2,
		vx = var_4_3,
		vy = -90 - love.math.random() * 190,
		angle = (love.math.random() - 0.5) * 0.6,
		spin = (love.math.random() - 0.5) * 7,
		size = 0.8 + love.math.random() * 0.45
	}
end

local function var_0_61(arg_5_0)
	local var_5_0 = var_0_59()

	if #var_5_0 == 0 then
		return
	end

	local var_5_1, var_5_2, var_5_3, var_5_4 = var_0_57(arg_5_0)
	local var_5_5 = var_0_48[arg_5_0].exists and 6 or 3

	for iter_5_0 = 1, var_5_5 do
		if #var_0_55 >= var_0_38 then
			table.remove(var_0_55, 1)
		end

		var_0_55[#var_0_55 + 1] = var_0_60(var_5_0, var_5_1, var_5_2, var_5_3, var_5_4)
	end
end

local function var_0_62(arg_6_0)
	for iter_6_0 = #var_0_55, 1, -1 do
		local var_6_0 = var_0_55[iter_6_0]

		var_6_0.vy = var_6_0.vy + var_0_36 * arg_6_0
		var_6_0.x, var_6_0.y = var_6_0.x + var_6_0.vx * arg_6_0, var_6_0.y + var_6_0.vy * arg_6_0
		var_6_0.angle = var_6_0.angle + var_6_0.spin * arg_6_0

		if var_6_0.y > var_0_44 + 60 then
			table.remove(var_0_55, iter_6_0)
		end
	end
end

local function var_0_63()
	love.graphics.setColor(1, 1, 1, 1)

	for iter_7_0, iter_7_1 in ipairs(var_0_55) do
		local var_7_0, var_7_1 = iter_7_1.img:getDimensions()
		local var_7_2 = var_0_37 * iter_7_1.size / var_7_0

		love.graphics.draw(iter_7_1.img, iter_7_1.x, iter_7_1.y, iter_7_1.angle, var_7_2, var_7_2, var_7_0 / 2, var_7_1 / 2)
	end
end

local function var_0_64(arg_8_0)
	local var_8_0 = var_0_41[arg_8_0]

	if var_8_0 == nil then
		var_8_0 = false

		for iter_8_0, iter_8_1 in ipairs(require("cases").byMagazine[arg_8_0] or {}) do
			if not var_8_0 or (iter_8_1.cost or 0) < (var_8_0.cost or 0) then
				var_8_0 = iter_8_1
			end
		end

		var_0_41[arg_8_0] = var_8_0
	end

	return var_8_0 or nil
end

local function var_0_65()
	return require("net").available()
end

local function var_0_66()
	return require("net").NOT_IN_DEMO and not var_0_14.isWeb
end

local function var_0_67()
	return var_0_65() or var_0_66()
end

local function var_0_68(arg_12_0)
	local var_12_0 = {}

	if var_0_67() then
		var_12_0[#var_12_0 + 1] = {
			name = "friends",
			width = var_0_29
		}
	end

	var_12_0[#var_12_0 + 1] = {
		name = "back",
		width = var_0_27
	}

	local var_12_1 = (#var_12_0 - 1) * var_0_30

	for iter_12_0, iter_12_1 in ipairs(var_12_0) do
		var_12_1 = var_12_1 + iter_12_1.width
	end

	local var_12_2 = var_0_43 / 2 - var_12_1 / 2

	for iter_12_2, iter_12_3 in ipairs(var_12_0) do
		if iter_12_3.name == arg_12_0 then
			return var_12_2, var_0_44 - var_0_31 - var_0_28 / 2, iter_12_3.width, var_0_28
		end

		var_12_2 = var_12_2 + iter_12_3.width + var_0_30
	end

	return nil
end

local function var_0_69()
	return var_0_68("friends")
end

local function var_0_70()
	return var_0_68("back")
end

local function var_0_71(arg_15_0)
	if (arg_15_0 or 0) < 60 then
		return var_0_17("saves.under_minute")
	end

	return var_0_0.duration(arg_15_0)
end

local function var_0_72(arg_16_0)
	var_0_12.makeLive(arg_16_0)
	var_0_13.markInRun()
	var_0_10.start()
	var_0_2.switch("game")
end

local function var_0_73(arg_17_0, arg_17_1)
	for iter_17_0, iter_17_1 in pairs(arg_17_1) do
		for iter_17_2, iter_17_3 in ipairs(iter_17_1) do
			arg_17_0[iter_17_3].adjust = function(arg_18_0)
				local var_18_0 = iter_17_1[iter_17_2 + arg_18_0]

				if var_18_0 then
					var_0_39:focusTo(var_18_0)
				end
			end
		end
	end
end

local function var_0_74()
	local var_19_0 = {}
	local var_19_1 = {}

	var_0_54 = {}

	local function var_19_2(arg_20_0, arg_20_1, arg_20_2, arg_20_3, arg_20_4)
		var_19_0[#var_19_0 + 1] = {
			isHit = arg_20_3,
			action = arg_20_4
		}
		var_0_54[#var_19_0] = {
			kind = arg_20_1,
			n = arg_20_2
		}
		var_19_1[arg_20_0] = var_19_1[arg_20_0] or {}
		var_19_1[arg_20_0][#var_19_1[arg_20_0] + 1] = #var_19_0
	end

	for iter_19_0 = 1, var_0_12.MAX do
		var_19_2("cards", "card", iter_19_0, function(arg_21_0, arg_21_1)
			return var_0_4.hit(arg_21_0, arg_21_1, var_0_57(iter_19_0))
		end, function()
			var_0_72(iter_19_0)
		end)
	end

	for iter_19_1 = 1, var_0_12.MAX do
		if var_0_48[iter_19_1].exists then
			var_19_2("toss", "del", iter_19_1, function(arg_23_0, arg_23_1)
				return var_0_4.hit(arg_23_0, arg_23_1, var_0_58(iter_19_1))
			end, function()
				var_0_51[iter_19_1].action()
			end)
		end
	end

	if var_0_65() then
		var_19_2("bottom", "friends", nil, function(arg_25_0, arg_25_1)
			return var_0_4.hit(arg_25_0, arg_25_1, var_0_69())
		end, function()
			var_0_53.action()
		end)
	end

	var_19_2("bottom", "back", nil, function(arg_27_0, arg_27_1)
		return var_0_4.hit(arg_27_0, arg_27_1, var_0_70())
	end, function()
		var_0_52.action()
	end)
	var_0_73(var_19_0, var_19_1)

	return var_19_0
end

local function var_0_75(arg_29_0)
	var_0_48 = {}

	for iter_29_0 = 1, var_0_12.MAX do
		var_0_48[iter_29_0] = var_0_12.summary(iter_29_0)
	end

	var_0_39:setItems(var_0_74(), arg_29_0 or 1)
end

local function var_0_76(arg_30_0)
	if arg_30_0 == var_0_12.current() then
		var_0_13.leaveRun()
	end

	var_0_12.delete(arg_30_0)

	if arg_30_0 == var_0_12.current() then
		var_0_12.activate(arg_30_0)
	end

	var_0_75(arg_30_0)
end

local function var_0_77(arg_31_0)
	var_0_8.open(var_0_17("saves.toss_title", arg_31_0), var_0_17("saves.toss_body"), {
		{
			label = var_0_17("saves.toss_confirm"),
			fill = var_0_0.ROYALE,
			action = function()
				var_0_76(arg_31_0)
			end
		},
		{
			label = var_0_17("common.nevermind")
		}
	})
end

local function var_0_78()
	var_0_8.open(var_0_17("saves.host_title"), var_0_17("saves.host_body"), {
		{
			label = var_0_17("saves.host_confirm"),
			fill = var_0_0.ROYALE,
			action = function()
				var_0_2.switch("lobby", {
					hosting = true
				})
			end
		},
		{
			label = var_0_17("saves.host_decline")
		}
	})
end

local function var_0_79(arg_35_0, arg_35_1)
	local var_35_0 = var_0_39:hoveredIndex()

	if not var_35_0 or not var_0_54[var_35_0] then
		return false
	end

	local var_35_1 = var_0_54[var_35_0]

	return var_35_1.kind == arg_35_0 and var_35_1.n == arg_35_1
end

local function var_0_80()
	local var_36_0 = var_0_39:hoveredIndex()
	local var_36_1 = var_36_0 and var_0_54[var_36_0]

	return var_36_1 and var_36_1.kind == "card" and var_36_1.n or nil
end

local function var_0_81(arg_37_0, arg_37_1)
	local var_37_0 = var_0_4.new(arg_37_0, arg_37_1)

	var_37_0.pattern = var_0_1.images.cashPattern

	return var_37_0
end

local function var_0_82(arg_38_0)
	local var_38_0 = var_0_4.new(var_0_17("saves.toss"), function()
		var_0_77(arg_38_0)
	end)

	var_38_0.fill = var_0_0.ROYALE
	var_38_0.pattern = var_0_1.images.cashPattern

	return var_38_0
end

function var_0_18.enter(arg_40_0)
	var_0_43, var_0_44 = var_0_3.dims()

	var_0_6.enter()

	var_0_45 = arg_40_0 and arg_40_0.back or "menu"
	var_0_46 = 0
	var_0_47 = nil
	var_0_55, var_0_56 = {}

	var_0_8.close()

	var_0_49 = {}
	var_0_50 = {}
	var_0_51 = {}

	for iter_40_0 = 1, var_0_12.MAX do
		var_0_49[iter_40_0] = var_0_4.newSpring()
		var_0_50[iter_40_0] = 0
		var_0_51[iter_40_0] = var_0_82(iter_40_0)
	end

	var_0_52 = var_0_81(var_0_17("common.back"), function()
		var_0_2.switch(var_0_45)
	end)
	var_0_53 = var_0_81(var_0_17("saves.play_friends"), var_0_78)

	var_0_75(var_0_12.current())
end

local function var_0_83(arg_42_0, arg_42_1)
	for iter_42_0 = 1, var_0_12.MAX do
		var_0_4.updateSpring(var_0_49[iter_42_0], arg_42_0, false)
		var_0_4.update(var_0_51[iter_42_0], arg_42_0, false, false)

		var_0_50[iter_42_0] = var_0_0.approach(var_0_50[iter_42_0], 0, var_0_33, arg_42_0)
	end

	var_0_4.update(var_0_52, arg_42_0, false, false)

	if var_0_9.mode() == "mouse" then
		var_0_9.setCursor(arg_42_1 and var_0_1.cursors.hand or var_0_1.cursors.arrow)
	end
end

local function var_0_84()
	local var_43_0
	local var_43_1

	for iter_43_0 = 1, var_0_12.MAX do
		if var_0_79("card", iter_43_0) or var_0_79("del", iter_43_0) then
			var_43_0 = iter_43_0
		end

		if var_0_79("card", iter_43_0) then
			var_43_1 = iter_43_0
		end
	end

	return var_43_0, var_43_1
end

local function var_0_85(arg_44_0, arg_44_1)
	for iter_44_0 = 1, var_0_12.MAX do
		var_0_50[iter_44_0] = var_0_0.approach(var_0_50[iter_44_0], arg_44_1 and arg_44_1 ~= iter_44_0 and 1 or 0, var_0_33, arg_44_0)

		var_0_4.updateSpring(var_0_49[iter_44_0], arg_44_0, var_0_79("card", iter_44_0))
		var_0_4.update(var_0_51[iter_44_0], arg_44_0, var_0_48[iter_44_0].exists and var_0_79("del", iter_44_0), var_0_47 == "del" .. iter_44_0)
	end
end

local function var_0_86(arg_45_0)
	var_0_4.update(var_0_52, arg_45_0, var_0_79("back"), var_0_47 == "back")

	if var_0_65() then
		var_0_4.update(var_0_53, arg_45_0, var_0_79("friends"), var_0_47 == "friends")
	end
end

function var_0_18.update(arg_46_0)
	var_0_43, var_0_44 = var_0_3.dims()

	var_0_6.update(arg_46_0)

	var_0_46 = var_0_46 + (arg_46_0 or 0)

	var_0_62(arg_46_0 or 0)
	require("glyphs").setHints({
		{
			"dpad",
			var_0_17("hint.navigate")
		},
		{
			"a",
			var_0_17("hint.select")
		},
		{
			"b",
			var_0_17("hint.back")
		}
	})

	local var_46_0, var_46_1 = var_0_8.update(arg_46_0)

	if var_46_0 then
		var_0_83(arg_46_0, var_46_1)

		return
	end

	var_0_39:update()

	local var_46_2 = var_0_39:hoveredIndex() ~= nil
	local var_46_3, var_46_4 = var_0_84()

	if var_46_4 and var_46_4 ~= var_0_56 then
		var_0_61(var_46_4)
	end

	var_0_56 = var_46_4

	var_0_85(arg_46_0, var_46_3)
	var_0_86(arg_46_0)
	var_0_9.setHoverCursor(var_46_2, var_0_47)
end

local function var_0_87(arg_47_0, arg_47_1, arg_47_2, arg_47_3, arg_47_4)
	local var_47_0 = var_0_1.fonts.tiny
	local var_47_1 = var_0_17("saves.last_played")
	local var_47_2 = var_47_0:getWidth(var_47_1) + 14
	local var_47_3 = var_47_0:getHeight() + 4
	local var_47_4 = arg_47_1 + arg_47_3 / 2 - var_47_2 / 2
	local var_47_5 = arg_47_2 - var_47_3 / 2

	var_0_0.setColor(var_0_0.INK_FILL, 1)
	love.graphics.rectangle("fill", var_47_4, var_47_5, var_47_2, var_47_3)
	math.randomseed(1777 + arg_47_0)
	var_0_0.setInk(0.5 + arg_47_4 * 0.3)
	love.graphics.setLineWidth(1.2)
	var_0_7.sketchRect(var_47_4, var_47_5, var_47_2, var_47_3, 0.3, 1)
	love.graphics.setLineWidth(1.6)
	love.graphics.setFont(var_47_0)
	var_0_0.setColor(var_0_0.GOLD, 1)
	love.graphics.printf(var_47_1, var_47_4, var_47_5 + 2, var_47_2, "center")
end

local function var_0_88(arg_48_0, arg_48_1, arg_48_2, arg_48_3, arg_48_4, arg_48_5)
	local var_48_0 = var_0_0.INK_FILL
	local var_48_1 = arg_48_5 * 0.08

	love.graphics.setColor(var_48_0[1] + var_48_1, var_48_0[2] + var_48_1, var_48_0[3] + var_48_1, 1)
	love.graphics.rectangle("fill", arg_48_1, arg_48_2, arg_48_3, arg_48_4)
	var_0_15.draw(var_0_1.images.cashPattern, var_0_40, arg_48_0, arg_48_1 + 4, arg_48_2 + 4, arg_48_3 - 8, arg_48_4 - 8, 0.4, nil, true)
	math.randomseed(6131 + arg_48_0 * 17)
	var_0_0.setInk(0.65 + arg_48_5 * 0.33)
	love.graphics.setLineWidth(2 + arg_48_5 * 0.6)
	var_0_7.sketchRect(arg_48_1, arg_48_2, arg_48_3, arg_48_4, 0.5, 2)
	love.graphics.setLineWidth(1.6)
end

local function var_0_89(arg_49_0, arg_49_1, arg_49_2, arg_49_3, arg_49_4)
	love.graphics.setFont(var_0_1.fonts.small)
	var_0_0.setInk(arg_49_4)
	love.graphics.printf(var_0_17("saves.slot", arg_49_0), arg_49_1, arg_49_2 + var_0_35.LABEL_Y, arg_49_3, "center")
end

local function var_0_90(arg_50_0, arg_50_1, arg_50_2, arg_50_3, arg_50_4)
	local var_50_0 = var_0_64(arg_50_1)

	if not var_50_0 then
		return
	end

	local var_50_1 = require("tinshop").tinFor(var_50_0, arg_50_2 + arg_50_4 / 2, arg_50_3 + var_0_35.CAN_Y, var_0_35.CAN)

	var_50_1.rotation = (arg_50_0 % 2 == 0 and 1 or -1) * var_0_35.CAN_ROT

	var_0_16.drawShadow(var_50_1, 2, 3, 0.3)
	love.graphics.setColor(1, 1, 1, 1)
	var_0_16.draw(var_50_1, var_50_1.key, 0, 0)
end

local function var_0_91(arg_51_0, arg_51_1, arg_51_2, arg_51_3, arg_51_4)
	local var_51_0 = var_0_1.fonts
	local var_51_1, var_51_2 = var_0_0.moneyText(arg_51_1, var_0_0.GOLD)
	local var_51_3 = var_51_0.header

	if var_51_3:getWidth(var_51_2) > arg_51_4 - 20 then
		var_51_3 = var_51_0.med
	end

	if var_51_3:getWidth(var_51_2) > arg_51_4 - 20 then
		var_51_3 = var_51_0.body
	end

	require("floatingtext").drawMoney(arg_51_1, var_51_3, arg_51_2 + arg_51_4 / 2, arg_51_3 + var_0_35.CASH_Y, var_0_0.GOLD, 0.92, arg_51_0)
end

local function var_0_92(arg_52_0, arg_52_1, arg_52_2, arg_52_3, arg_52_4)
	local var_52_0 = var_0_1.fonts.small
	local var_52_1 = var_0_17("stall.lvl", arg_52_1)
	local var_52_2 = var_52_0:getWidth(var_52_1)
	local var_52_3 = var_0_0.fitText(var_52_0, require("magazines").nameOf(arg_52_0) or "", arg_52_4 - 20 - var_0_34 - var_52_2)
	local var_52_4 = var_52_0:getWidth(var_52_3)
	local var_52_5 = math.floor(arg_52_2 + arg_52_4 / 2 - (var_52_4 + var_0_34 + var_52_2) / 2)

	love.graphics.setFont(var_52_0)
	var_0_0.setInk(0.9)
	love.graphics.print(var_52_3, var_52_5, arg_52_3 + var_0_35.RANK_Y)
	var_0_0.setInk(0.55)
	love.graphics.print(var_52_1, var_52_5 + var_52_4 + var_0_34, arg_52_3 + var_0_35.RANK_Y)
end

local function var_0_93(arg_53_0)
	local var_53_0 = require("magazines")
	local var_53_1 = math.max(1, var_53_0.levelOf(var_53_0.available()))

	return arg_53_0.ending and 100 or math.min(99, math.floor(arg_53_0.level / var_53_1 * 100))
end

local function var_0_94(arg_54_0, arg_54_1, arg_54_2, arg_54_3)
	love.graphics.stencil(function()
		love.graphics.rectangle("fill", arg_54_0, arg_54_1, arg_54_2, arg_54_3, arg_54_3 / 2, arg_54_3 / 2)
	end, "replace", 1)
	love.graphics.setStencilTest("equal", 1)
	var_0_0.rainbowBar(arg_54_0, arg_54_1, arg_54_2, arg_54_3, 0.95)
	love.graphics.setStencilTest()
end

local function var_0_95(arg_56_0, arg_56_1, arg_56_2, arg_56_3, arg_56_4)
	local var_56_0 = var_0_1.fonts
	local var_56_1 = var_0_93(arg_56_0)
	local var_56_2 = arg_56_2 + var_0_35.BAR_X
	local var_56_3 = arg_56_3 + var_0_35.BAR_Y
	local var_56_4 = arg_56_4 - 2 * var_0_35.BAR_X
	local var_56_5 = var_0_35.BAR_H

	var_0_0.setInk(0.12)
	love.graphics.rectangle("fill", var_56_2, var_56_3, var_56_4, var_56_5, var_56_5 / 2, var_56_5 / 2)

	if arg_56_0.ending then
		var_0_94(var_56_2, var_56_3, var_56_4, var_56_5)
	elseif var_56_1 > 0 then
		local var_56_6 = require("magazines").colorOf(arg_56_1)

		love.graphics.setColor(var_0_0.lerp(var_56_6[1], 1, 0.2), var_0_0.lerp(var_56_6[2], 1, 0.2), var_0_0.lerp(var_56_6[3], 1, 0.2), 1)
		love.graphics.rectangle("fill", var_56_2, var_56_3, math.max(var_56_5, var_56_4 * var_56_1 / 100), var_56_5, var_56_5 / 2, var_56_5 / 2)
	end

	love.graphics.setFont(var_56_0.tiny)
	var_0_0.setInk(0.6)
	love.graphics.print(var_0_0.fitText(var_56_0.tiny, var_0_71(arg_56_0.playSeconds), var_56_4 - 40), var_56_2, arg_56_3 + var_0_35.FOOT_Y)

	local var_56_7 = var_56_1 .. "%"

	if arg_56_0.ending then
		var_0_0.rainbowText(var_56_7, var_56_0.tiny, var_56_2 + var_56_4 - var_56_0.tiny:getWidth(var_56_7), arg_56_3 + var_0_35.FOOT_Y)
	else
		var_0_0.setInk(0.85)
		love.graphics.printf(var_56_7, var_56_2, arg_56_3 + var_0_35.FOOT_Y, var_56_4, "right")
	end
end

local function var_0_96(arg_57_0, arg_57_1, arg_57_2, arg_57_3, arg_57_4, arg_57_5, arg_57_6)
	local var_57_0 = require("magazines").rankAtLevel(arg_57_5.level)

	var_0_88(arg_57_0, arg_57_1, arg_57_2, arg_57_3, arg_57_4, arg_57_6)
	var_0_89(arg_57_0, arg_57_1, arg_57_2, arg_57_3, 0.55 + arg_57_6 * 0.2)
	var_0_90(arg_57_0, var_57_0, arg_57_1, arg_57_2, arg_57_3)
	var_0_91(arg_57_0, arg_57_5.cash, arg_57_1, arg_57_2, arg_57_3)
	var_0_92(var_57_0, arg_57_5.level, arg_57_1, arg_57_2, arg_57_3)
	var_0_95(arg_57_5, var_57_0, arg_57_1, arg_57_2, arg_57_3)

	if arg_57_0 == var_0_12.current() then
		var_0_87(arg_57_0, arg_57_1, arg_57_2, arg_57_3, arg_57_6)
	end
end

local function var_0_97(arg_58_0, arg_58_1, arg_58_2, arg_58_3, arg_58_4, arg_58_5)
	local var_58_0 = var_0_1.fonts
	local var_58_1 = var_0_0.DARK_BG

	love.graphics.setColor(var_58_1[1], var_58_1[2], var_58_1[3], 0.55 + arg_58_5 * 0.3)
	love.graphics.rectangle("fill", arg_58_1, arg_58_2, arg_58_3, arg_58_4)
	math.randomseed(6131 + arg_58_0 * 17)
	var_0_0.setInk(0.35 + arg_58_5 * 0.45)
	love.graphics.setLineWidth(2 + arg_58_5 * 0.4)
	var_0_7.dashedRect(arg_58_1, arg_58_2, arg_58_3, arg_58_4, 14, 9, 0.5, 1)
	love.graphics.setLineWidth(1.6)
	var_0_89(arg_58_0, arg_58_1, arg_58_2, arg_58_3, 0.4 + arg_58_5 * 0.2)
	love.graphics.setFont(var_58_0.med)
	var_0_0.setInk(0.6 + arg_58_5 * 0.35)
	love.graphics.printf(var_0_17("saves.new_game"), arg_58_1, arg_58_2 + arg_58_4 / 2 - var_58_0.med:getHeight() / 2, arg_58_3, "center")
end

local function var_0_98(arg_59_0)
	local var_59_0, var_59_1, var_59_2, var_59_3 = var_0_57(arg_59_0)
	local var_59_4 = var_0_48[arg_59_0]
	local var_59_5 = var_0_49[arg_59_0].hoverT
	local var_59_6 = 1 - var_0_32 * var_0_50[arg_59_0]

	love.graphics.push()
	love.graphics.translate(var_59_0 + var_59_2 / 2, var_59_1 + var_59_3 / 2)
	love.graphics.scale(var_59_6, var_59_6)
	love.graphics.translate(-(var_59_0 + var_59_2 / 2), -(var_59_1 + var_59_3 / 2))
	var_0_4.pushSpring(var_0_49[arg_59_0], var_59_0, var_59_1, var_59_2, var_59_3)

	if var_59_4.exists then
		var_0_96(arg_59_0, var_59_0, var_59_1, var_59_2, var_59_3, var_59_4, var_59_5)
	else
		var_0_97(arg_59_0, var_59_0, var_59_1, var_59_2, var_59_3, var_59_5)
	end

	var_0_4.popSpring()
	love.graphics.pop()
end

local function var_0_99()
	local var_60_0 = var_0_80()

	for iter_60_0 = 1, var_0_12.MAX do
		if iter_60_0 ~= var_60_0 then
			var_0_98(iter_60_0)
		end
	end

	if var_60_0 then
		var_0_98(var_60_0)
	end
end

local function var_0_100()
	for iter_61_0 = 1, var_0_12.MAX do
		if var_0_48[iter_61_0].exists then
			local var_61_0, var_61_1, var_61_2, var_61_3 = var_0_58(iter_61_0)

			var_0_4.draw(var_0_51[iter_61_0], var_61_0, var_61_1, var_61_2, var_61_3, 741 + iter_61_0)
		end
	end
end

local function var_0_101(arg_62_0, arg_62_1, arg_62_2)
	local var_62_0 = var_0_1.images.lock

	if not var_62_0 then
		return arg_62_0 + 10
	end

	local var_62_1 = arg_62_2 * 0.56 / var_62_0:getHeight()

	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_62_0, arg_62_0 + 14, arg_62_1 + (arg_62_2 - var_62_0:getHeight() * var_62_1) / 2, 0, var_62_1, var_62_1)

	return arg_62_0 + 14 + var_62_0:getWidth() * var_62_1 + 8
end

local function var_0_102(arg_63_0, arg_63_1, arg_63_2, arg_63_3, arg_63_4, arg_63_5, arg_63_6)
	local var_63_0 = var_0_1.fonts

	love.graphics.setColor(0, 0, 0, 0.95)
	love.graphics.rectangle("fill", arg_63_0, arg_63_1, arg_63_2, arg_63_3)
	math.randomseed(arg_63_6)
	var_0_0.setInk(0.32)
	love.graphics.setLineWidth(1.8)
	var_0_7.sketchRect(arg_63_0, arg_63_1, arg_63_2, arg_63_3, 0.5, 2)
	love.graphics.setLineWidth(1.6)

	local var_63_1 = var_0_101(arg_63_0, arg_63_1, arg_63_3)
	local var_63_2 = arg_63_0 + arg_63_2 - 10 - var_63_1
	local var_63_3 = var_63_0.small:getHeight()
	local var_63_4 = var_63_0.tiny:getHeight()
	local var_63_5 = arg_63_1 + (arg_63_3 - var_63_3 - var_63_4) / 2

	love.graphics.setFont(var_63_0.small)
	var_0_0.setInk(0.6)
	love.graphics.printf(var_0_0.fitText(var_63_0.small, arg_63_4, var_63_2), var_63_1, var_63_5, var_63_2, "center")
	love.graphics.setFont(var_63_0.tiny)
	var_0_0.setInk(0.45)
	love.graphics.printf(var_0_0.fitText(var_63_0.tiny, arg_63_5, var_63_2), var_63_1, var_63_5 + var_63_3, var_63_2, "center")
end

local function var_0_103()
	if var_0_65() then
		local var_64_0, var_64_1, var_64_2, var_64_3 = var_0_69()

		var_0_4.draw(var_0_53, var_64_0, var_64_1, var_64_2, var_64_3, 977)
	elseif var_0_66() then
		local var_64_4, var_64_5, var_64_6, var_64_7 = var_0_69()

		var_0_102(var_64_4, var_64_5, var_64_6, var_64_7, var_0_17("saves.play_friends"), var_0_17("saves.coming_very_soon"), 977)
	end

	local var_64_8, var_64_9, var_64_10, var_64_11 = var_0_70()

	var_0_4.draw(var_0_52, var_64_8, var_64_9, var_64_10, var_64_11, 983)
end

function var_0_18.draw()
	var_0_6.draw()
	var_0_5.drawFrame(613)
	var_0_5.drawTitle(var_0_17("saves.title"), var_0_19, var_0_46)
	var_0_63()
	var_0_99()
	var_0_100()
	var_0_103()
	var_0_5.drawFooter(var_0_43, var_0_44)
	var_0_8.draw()
end

function var_0_18.mousepressed(arg_66_0, arg_66_1, arg_66_2)
	if var_0_8.mousepressed(arg_66_0, arg_66_1, arg_66_2) then
		return
	end

	if arg_66_2 ~= 1 then
		return
	end

	for iter_66_0 = 1, var_0_12.MAX do
		if var_0_48[iter_66_0].exists and var_0_4.hit(arg_66_0, arg_66_1, var_0_58(iter_66_0)) then
			var_0_47 = "del" .. iter_66_0

			return
		end

		if var_0_4.hit(arg_66_0, arg_66_1, var_0_57(iter_66_0)) then
			var_0_47 = "card" .. iter_66_0

			return
		end
	end

	if var_0_65() and var_0_4.hit(arg_66_0, arg_66_1, var_0_69()) then
		var_0_47 = "friends"

		return
	end

	if var_0_4.hit(arg_66_0, arg_66_1, var_0_70()) then
		var_0_47 = "back"
	end
end

local function var_0_104(arg_67_0, arg_67_1)
	if var_0_47 == "back" then
		if var_0_4.hit(arg_67_0, arg_67_1, var_0_70()) or var_0_52.hover then
			return var_0_52.action
		end
	elseif var_0_47 == "friends" then
		if var_0_65() and (var_0_4.hit(arg_67_0, arg_67_1, var_0_69()) or var_0_53.hover) then
			return var_0_53.action
		end
	elseif var_0_47 then
		for iter_67_0 = 1, var_0_12.MAX do
			if var_0_47 == "del" .. iter_67_0 then
				if var_0_48[iter_67_0].exists and (var_0_4.hit(arg_67_0, arg_67_1, var_0_58(iter_67_0)) or var_0_51[iter_67_0].hover) then
					return var_0_51[iter_67_0].action
				end
			elseif var_0_47 == "card" .. iter_67_0 and var_0_4.hit(arg_67_0, arg_67_1, var_0_57(iter_67_0)) then
				return function()
					var_0_72(iter_67_0)
				end
			end
		end
	end

	return nil
end

function var_0_18.mousereleased(arg_69_0, arg_69_1, arg_69_2)
	if var_0_8.mousereleased(arg_69_0, arg_69_1, arg_69_2) then
		return
	end

	if arg_69_2 ~= 1 then
		return
	end

	local var_69_0 = var_0_104(arg_69_0, arg_69_1)

	var_0_47 = nil

	if var_69_0 then
		var_69_0()
	end
end

function var_0_18.keypressed(arg_70_0)
	if var_0_8.keypressed(arg_70_0) then
		return
	end

	if var_0_39:keypressed(arg_70_0) then
		return
	end

	if arg_70_0 == "escape" then
		var_0_2.switch(var_0_45)
	end
end

function var_0_18.gamepadpressed(arg_71_0, arg_71_1)
	if var_0_8.gamepadpressed(arg_71_0, arg_71_1) then
		return true
	end

	if var_0_39:gamepadpressed(arg_71_0, arg_71_1) then
		return true
	end

	if arg_71_1 == "b" then
		var_0_2.switch(var_0_45)

		return true
	end
end

function var_0_18.gamepadaxis(arg_72_0, arg_72_1, arg_72_2)
	if var_0_8.gamepadaxis(arg_72_0, arg_72_1, arg_72_2) then
		return
	end

	var_0_39:gamepadaxis(arg_72_0, arg_72_1, arg_72_2)
end

return var_0_18
