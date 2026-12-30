local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("resources")
local var_0_3 = require("scenes")
local var_0_4 = require("viewport")
local var_0_5 = require("button")
local var_0_6 = require("achievements")
local var_0_7 = require("input")
local var_0_8 = require("floatingtext")
local var_0_9 = require("patternfill")
local var_0_10 = require("subscene")
local var_0_11 = require("deco")
local var_0_12 = require("equipbar")
local var_0_13 = require("i18n").t
local var_0_14 = {}
local var_0_15 = {
	back = "game",
	on = false
}
local var_0_16
local var_0_17
local var_0_18
local var_0_19
local var_0_20
local var_0_21
local var_0_22
local var_0_23
local var_0_24
local var_0_25
local var_0_26
local var_0_27
local var_0_28
local var_0_29
local var_0_30
local var_0_31
local var_0_32 = {}
local var_0_33
local var_0_34
local var_0_35
local var_0_36
local var_0_37
local var_0_38
local var_0_39
local var_0_40
local var_0_41
local var_0_42
local var_0_43
local var_0_44 = {
	SIDE = 60,
	PAD_Y = 20,
	PAD_X = 30,
	OPEN = 0.32,
	ROOM = 354,
	FILL = {
		0.12,
		0.25,
		0.28
	}
}
local var_0_45 = {
	TITLE = 150,
	LIFT = 20,
	COUNT = 92
}
local var_0_46 = {
	SINK = 4,
	RISE = 80,
	INSET = 18,
	RISE_T = 0.45
}
local var_0_47 = 14
local var_0_48 = 62
local var_0_49 = 16
local var_0_50 = 16
local var_0_51 = 12
local var_0_52 = 0.35
local var_0_53 = 0.45
local var_0_54 = 0.5
local var_0_55 = {
	color = {
		1,
		0.55,
		0.45
	},
	hang = {
		0.55,
		0.8,
		1
	}
}
local var_0_56 = {
	"",
	"color",
	"hang"
}
local var_0_57 = 22
local var_0_58 = {
	CLICK_POP = 0.16,
	HOME_TILT = 5,
	SHAKE = 5,
	HOME_SHAKE = 2.5,
	POP_TIME = 0.5,
	HOME_POP = 0.22,
	SHAKE_TIME = 0.35,
	CLICK_TILT = 4
}
local var_0_59 = 0.06
local var_0_60 = 0.8
local var_0_61 = 1.6
local var_0_62 = 0.45
local var_0_63 = 3.4
local var_0_64 = 3
local var_0_65 = 0.025
local var_0_66 = 0.16
local var_0_67 = 0.2
local var_0_68 = {
	GAP = 0.06,
	HIGH = 1.45,
	VOL = 0.45,
	LOW = 0.9
}
local var_0_69 = {
	PAD = 12,
	MIN_W = 220,
	TITLE_COL = {
		0.5,
		0.84,
		0.62
	},
	TITLE_INK = {
		1,
		1,
		1
	},
	TITLE_SHADOW = {
		0.06,
		0.09,
		0.12
	},
	BUFF = {
		var_0_0.GOOD[1],
		var_0_0.GOOD[2],
		var_0_0.GOOD[3],
		1
	}
}

local function var_0_70()
	local var_1_0 = var_0_16 - 2 * var_0_44.SIDE - 2 * var_0_44.PAD_X
	local var_1_1 = math.floor((var_1_0 + var_0_49) / (var_0_48 + var_0_49))

	return var_0_0.clamp(var_1_1, 1, math.min(var_0_50, #var_0_6.defs))
end

local function var_0_71()
	local var_2_0 = var_0_70()

	if var_0_40 and var_0_40.c == var_2_0 and var_0_40.n == #var_0_39 then
		return var_0_40
	end

	var_0_40 = {
		c = var_2_0,
		n = #var_0_39,
		pos = {},
		rows = {},
		rowOf = {},
		dividers = {}
	}

	local var_2_1 = 0
	local var_2_2 = 1

	while var_2_2 <= #var_0_39 do
		local var_2_3 = var_0_11.groupOf(var_0_39[var_2_2].id) or ""
		local var_2_4 = var_2_2

		while var_0_39[var_2_4 + 1] and (var_0_11.groupOf(var_0_39[var_2_4 + 1].id) or "") == var_2_3 do
			var_2_4 = var_2_4 + 1
		end

		if var_2_2 > 1 then
			local var_2_5 = var_2_1 - var_0_49

			var_0_40.dividers[#var_0_40.dividers + 1] = var_2_5 + (var_0_49 + var_0_57) / 2
			var_2_1 = var_2_5 + var_0_49 + var_0_57
		end

		for iter_2_0 = var_2_2, var_2_4, var_2_0 do
			local var_2_6 = math.min(var_2_4, iter_2_0 + var_2_0 - 1)
			local var_2_7 = (var_2_6 - iter_2_0 + 1) * (var_0_48 + var_0_49) - var_0_49

			var_0_40.rows[#var_0_40.rows + 1] = {
				iter_2_0,
				var_2_6
			}

			for iter_2_1 = iter_2_0, var_2_6 do
				var_0_40.pos[iter_2_1] = {
					-var_2_7 / 2 + (iter_2_1 - iter_2_0) * (var_0_48 + var_0_49),
					var_2_1
				}
				var_0_40.rowOf[iter_2_1] = #var_0_40.rows
			end

			var_2_1 = var_2_1 + var_0_48 + var_0_49
		end

		var_2_2 = var_2_4 + 1
	end

	var_0_40.height = math.max(0, var_2_1 - var_0_49)

	return var_0_40
end

local function var_0_72()
	return var_0_71().height + 2 * var_0_51
end

local function var_0_73()
	local var_4_0 = var_0_70() * (var_0_48 + var_0_49) - var_0_49 + 2 * var_0_44.PAD_X
	local var_4_1 = math.min(var_0_72() + 2 * var_0_44.PAD_Y, var_0_17 - var_0_44.ROOM)
	local var_4_2 = var_0_45.TITLE + var_4_1 + var_0_12.GAP + var_0_12.H + var_0_47 + var_0_10.BACK_H
	local var_4_3 = math.max(16, math.floor((var_0_17 - var_4_2) / 2) - var_0_45.LIFT)

	return math.floor(var_0_16 / 2 - var_4_0 / 2), var_4_3 + var_0_45.TITLE, var_4_0, var_4_1
end

local function var_0_74()
	local var_5_0, var_5_1, var_5_2, var_5_3 = var_0_73()

	var_0_12.layout(var_0_16 / 2, var_5_1 + var_5_3 + var_0_12.GAP)

	return var_0_12.rect()
end

local function var_0_75()
	local var_6_0, var_6_1, var_6_2, var_6_3 = var_0_73()

	return var_6_0 + 4, var_6_1 + var_0_44.PAD_Y, var_6_2 - 8, var_6_3 - 2 * var_0_44.PAD_Y
end

local function var_0_76()
	local var_7_0, var_7_1, var_7_2, var_7_3 = var_0_74()
	local var_7_4 = var_0_10.BACK_W
	local var_7_5 = var_0_10.BACK_H

	return var_0_16 / 2 - var_7_4 / 2, var_7_1 + var_7_3 + var_0_47, var_7_4, var_7_5
end

local function var_0_77()
	local var_8_0, var_8_1, var_8_2, var_8_3 = var_0_75()

	return math.max(0, var_0_72() - var_8_3)
end

local function var_0_78()
	local var_9_0, var_9_1, var_9_2, var_9_3 = var_0_75()

	return var_9_1 + math.max(0, (var_9_3 - var_0_72()) / 2) + var_0_51 - var_0_23
end

local function var_0_79(arg_10_0)
	local var_10_0 = var_0_71().pos[arg_10_0]
	local var_10_1, var_10_2, var_10_3 = var_0_75()

	return var_10_1 + var_10_3 / 2 + var_10_0[1], var_0_78() + var_10_0[2], var_0_48, var_0_48
end

local function var_0_80()
	return var_0_0.clamp(var_0_22 / var_0_44.OPEN, 0, 1)
end

local function var_0_81(arg_12_0)
	return var_0_0.clamp((var_0_22 - var_0_44.OPEN - (arg_12_0 - 1) * var_0_65) / var_0_62, 0, 1)
end

local function var_0_82(arg_13_0, arg_13_1)
	local var_13_0, var_13_1, var_13_2, var_13_3 = var_0_75()

	if arg_13_0 < var_13_0 or arg_13_0 > var_13_0 + var_13_2 or arg_13_1 < var_13_1 or arg_13_1 > var_13_1 + var_13_3 then
		return nil
	end

	for iter_13_0 = 1, #var_0_39 do
		if var_0_81(iter_13_0) >= 0.6 then
			local var_13_4, var_13_5, var_13_6 = var_0_79(iter_13_0)
			local var_13_7 = arg_13_0 - (var_13_4 + var_13_6 / 2)
			local var_13_8 = arg_13_1 - (var_13_5 + var_13_6 / 2)

			if var_13_7 * var_13_7 + var_13_8 * var_13_8 <= (var_13_6 / 2)^2 then
				return iter_13_0
			end
		end
	end
end

local function var_0_83(arg_14_0, arg_14_1)
	return var_0_5.hit(arg_14_0, arg_14_1, var_0_73()) or var_0_5.hit(arg_14_0, arg_14_1, var_0_74())
end

local function var_0_84()
	local var_15_0 = var_0_0.clamp((var_0_22 - var_0_44.OPEN) / var_0_46.RISE_T, 0, 1)

	if var_0_80() < 1 then
		return nil
	end

	local var_15_1, var_15_2, var_15_3 = var_0_73()

	return var_15_1 + var_0_46.INSET, var_15_3 - 2 * var_0_46.INSET, var_15_2 + var_0_46.SINK, (1 - var_0_0.easeOutBack(var_15_0, 1.4)) * var_0_46.RISE
end

local function var_0_85()
	if var_0_15.on then
		var_0_3.switch(var_0_15.back)
	else
		var_0_3.back("game")
	end
end

local function var_0_86(arg_17_0)
	return arg_17_0.name, arg_17_0.desc, var_0_6.unlocked[arg_17_0.id]
end

local function var_0_87(arg_18_0)
	if not arg_18_0 or not var_0_6.unlocked[arg_18_0.id] or var_0_11.slotOf(arg_18_0.id) then
		return nil
	end

	local var_18_0 = var_0_11.slotFor(arg_18_0.id)

	return var_18_0 and var_0_11.badges[var_18_0] and var_18_0 or nil
end

local function var_0_88(arg_19_0)
	local var_19_0 = var_0_71().pos[arg_19_0][2]
	local var_19_1, var_19_2, var_19_3, var_19_4 = var_0_75()

	if var_19_0 < var_0_24 then
		var_0_24 = var_19_0
	elseif var_19_0 + var_0_48 + 2 * var_0_51 > var_0_24 + var_19_4 then
		var_0_24 = var_19_0 + var_0_48 + 2 * var_0_51 - var_19_4
	end
end

local function var_0_89(arg_20_0)
	local var_20_0 = var_0_42 and (var_0_22 - var_0_42) / var_0_58.SHAKE_TIME or 1

	if arg_20_0 >= (var_20_0 < 1 and var_0_43 * (1 - var_20_0)^2 or 0) then
		var_0_42, var_0_43 = var_0_22, arg_20_0
	end
end

local function var_0_90(arg_21_0, arg_21_1, arg_21_2)
	if not arg_21_0 then
		return
	end

	arg_21_0.popAt, arg_21_0.popAmp = love.timer.getTime(), arg_21_1
	arg_21_0.tiltV = arg_21_0.tiltV + (love.math.random() < 0.5 and -1 or 1) * arg_21_2
end

local function var_0_91(arg_22_0, arg_22_1)
	local var_22_0 = var_0_38[arg_22_0]

	if not var_22_0 then
		return
	end

	local var_22_1, var_22_2 = var_0_12.slotCenter(arg_22_1)
	local var_22_3, var_22_4, var_22_5 = var_0_79(var_22_0)

	var_0_12.fly(arg_22_0, var_22_1, var_22_2, var_22_3 + var_22_5 / 2, var_22_4 + var_22_5 / 2, var_0_12.BADGE, var_0_48, nil, function()
		var_0_90(var_0_28 and var_0_28[var_22_0], var_0_58.HOME_POP, var_0_58.HOME_TILT)
		var_0_89(var_0_58.HOME_SHAKE)
	end)
end

local function var_0_92(arg_24_0)
	local var_24_0 = var_0_11.unequipSlot(arg_24_0)

	if not var_24_0 then
		return false
	end

	var_0_12.sound(false)
	var_0_91(var_24_0, arg_24_0)

	return true
end

local function var_0_93(arg_25_0)
	local var_25_0 = var_0_39[arg_25_0]

	if not var_25_0 then
		return
	end

	local var_25_1 = var_0_28 and var_0_28[arg_25_0]
	local var_25_2 = var_0_11.slotOf(var_25_0.id)

	if var_25_2 then
		var_0_90(var_25_1, var_0_58.CLICK_POP, var_0_58.CLICK_TILT)
		var_0_92(var_25_2)

		return
	end

	local var_25_3, var_25_4 = var_0_11.equipBadge(var_25_0.id, var_0_15.on)

	if not var_25_3 then
		if var_25_4 == "full" then
			var_0_12.deny()
		else
			if var_25_1 then
				var_25_1.tiltV = var_25_1.tiltV + (love.math.random() < 0.5 and -1 or 1) * 7
			end

			var_0_2.playSfx(var_0_2.sounds.tabFail, true)
		end

		return
	end

	var_0_12.sound(true)
	var_0_90(var_25_1, var_0_58.CLICK_POP, var_0_58.CLICK_TILT)

	if var_25_4 then
		var_0_91(var_25_4, var_25_3)
	end

	local var_25_5, var_25_6, var_25_7 = var_0_79(arg_25_0)
	local var_25_8, var_25_9 = var_0_12.slotCenter(var_25_3)

	var_0_12.fly(var_25_0.id, var_25_5 + var_25_7 / 2, var_25_6 + var_25_7 / 2, var_25_8, var_25_9, var_0_48, var_0_12.BADGE, var_25_3, function()
		var_0_89(var_0_58.SHAKE)
	end)
end

local function var_0_94(arg_27_0, arg_27_1)
	local var_27_0 = var_0_71().rows[arg_27_0]
	local var_27_1 = var_27_0[1]
	local var_27_2

	for iter_27_0 = var_27_0[1], var_27_0[2] do
		local var_27_3, var_27_4, var_27_5 = var_0_79(iter_27_0)
		local var_27_6 = math.abs(var_27_3 + var_27_5 / 2 - arg_27_1)

		if not var_27_2 or var_27_6 < var_27_2 then
			var_27_1, var_27_2 = iter_27_0, var_27_6
		end
	end

	return var_27_1
end

local function var_0_95(arg_28_0, arg_28_1)
	var_0_29 = true

	if #var_0_39 == 0 then
		return
	end

	local var_28_0 = var_0_71()
	local var_28_1 = #var_28_0.rows

	if var_0_35 == "slots" then
		if arg_28_1 < 0 then
			var_0_25, var_0_35 = var_0_94(var_28_1, (var_0_12.slotCenter(var_0_36))), "grid"

			var_0_88(var_0_25)
		else
			var_0_36 = var_0_0.clamp(var_0_36 + arg_28_0, 1, var_0_11.SLOTS)
		end

		return
	end

	local var_28_2 = var_28_0.rowOf[var_0_25]

	if arg_28_1 > 0 and var_28_2 == var_28_1 then
		local var_28_3, var_28_4, var_28_5 = var_0_79(var_0_25)

		var_0_36, var_0_35 = var_0_12.nearestSlot(var_28_3 + var_28_5 / 2), "slots"

		return
	end

	if arg_28_1 ~= 0 then
		local var_28_6, var_28_7, var_28_8 = var_0_79(var_0_25)

		var_0_25 = var_0_94(var_0_0.clamp(var_28_2 + arg_28_1, 1, var_28_1), var_28_6 + var_28_8 / 2)
	else
		var_0_25 = var_0_0.clamp(var_0_25 + arg_28_0, var_28_0.rows[var_28_2][1], var_28_0.rows[var_28_2][2])
	end

	var_0_88(var_0_25)
end

local function var_0_96()
	if var_0_35 == "slots" then
		var_0_92(var_0_36)
	else
		var_0_93(var_0_25)
	end
end

local function var_0_97(arg_30_0, arg_30_1)
	local var_30_0 = var_0_2.images.badgeArt and var_0_2.images.badgeArt[arg_30_0.id]
	local var_30_1 = var_30_0 and (arg_30_1 and var_30_0.on or not arg_30_1 and var_30_0.off or var_30_0.on or var_30_0.off)

	if var_30_1 then
		return var_30_1, true
	end

	return var_0_2.images.badgePlaceholder, false
end

function var_0_14.enter(arg_31_0)
	var_0_16, var_0_17 = var_0_4.dims()
	var_0_15.back = arg_31_0 and arg_31_0.back or "game"
	var_0_15.on = var_0_15.back ~= "game"

	if var_0_15.on then
		require("keyart").enter()
	end

	var_0_18 = {
		y = 0,
		x = 0
	}
	var_0_22 = 0
	var_0_23 = 0
	var_0_24 = 0
	var_0_25 = 1
	var_0_26, var_0_27 = nil, 0
	var_0_29, var_0_30, var_0_31 = false
	var_0_39, var_0_40 = {}

	for iter_31_0, iter_31_1 in ipairs(var_0_56) do
		for iter_31_2, iter_31_3 in ipairs(var_0_6.defs) do
			if (var_0_11.groupOf(iter_31_3.id) or "") == iter_31_1 then
				var_0_39[#var_0_39 + 1] = iter_31_3
			end
		end
	end

	var_0_28 = {}

	for iter_31_4 = 1, #var_0_39 do
		var_0_28[iter_31_4] = var_0_5.newSpring()
	end

	var_0_42, var_0_43 = nil, 0
	var_0_20, var_0_21 = false, false
	var_0_33 = -math.huge
	var_0_35, var_0_36, var_0_37 = "grid", 1
	var_0_38 = {}

	for iter_31_5, iter_31_6 in ipairs(var_0_39) do
		var_0_38[iter_31_6.id] = iter_31_5
	end

	var_0_12.reset(var_0_44.OPEN)
	var_0_74()

	var_0_34 = require("fishdancers").new()
	var_0_19 = var_0_5.new(var_0_13("common.back"), var_0_85)
	var_0_19.pattern = var_0_2.images.cashPattern
end

function var_0_14.update(arg_32_0)
	var_0_16, var_0_17 = var_0_4.dims()

	if var_0_15.on then
		require("keyart").update(arg_32_0)
	end

	var_0_22 = var_0_22 + (arg_32_0 or 0)
	var_0_18.x, var_0_18.y = var_0_4.mouse()

	var_0_74()

	var_0_24 = var_0_0.clamp(var_0_24, 0, var_0_77())
	var_0_23 = var_0_0.approach(var_0_23, var_0_24, 14, arg_32_0)

	local var_32_0 = var_0_7.mode() == "mouse"

	if var_0_30 and (var_0_18.x ~= var_0_30 or var_0_18.y ~= var_0_31) then
		var_0_29 = false
	end

	var_0_30, var_0_31 = var_0_18.x, var_0_18.y

	local var_32_1 = var_0_26
	local var_32_2 = var_0_37

	if var_32_0 and not var_0_29 then
		var_0_26 = var_0_82(var_0_18.x, var_0_18.y)
		var_0_37 = var_0_80() >= 1 and var_0_12.slotAt(var_0_18.x, var_0_18.y) or nil

		if var_0_26 then
			var_0_25, var_0_35 = var_0_26, "grid"
		end

		if var_0_37 then
			var_0_36, var_0_35 = var_0_37, "slots"
		end
	elseif var_0_35 == "slots" then
		var_0_26, var_0_37 = nil, var_0_12.revealed(var_0_36) and var_0_36 or nil
	else
		var_0_26, var_0_37 = var_0_81(var_0_25) >= 0.6 and var_0_25 or nil
	end

	if var_0_26 ~= var_32_1 or var_0_37 ~= var_32_2 then
		var_0_27 = var_0_22

		local var_32_3 = (not var_32_0 or not not var_0_29) and var_0_37 and var_0_11.badges[var_0_37] and var_0_38[var_0_11.badges[var_0_37]]

		if var_32_3 then
			var_0_88(var_32_3)
		end
	end

	local var_32_4 = var_0_87(var_0_26 and var_0_39[var_0_26])

	var_0_41 = var_32_4 and var_0_11.badges[var_32_4] or nil

	var_0_12.update(arg_32_0, var_0_37 or var_32_4)

	for iter_32_0, iter_32_1 in ipairs(var_0_28) do
		if not iter_32_1.kicked and var_0_81(iter_32_0) > 0 then
			iter_32_1.kicked = true
			iter_32_1.tiltV = iter_32_1.tiltV + (love.math.random() < 0.5 and -1 or 1) * var_0_64

			if var_0_22 - var_0_33 >= var_0_68.GAP then
				var_0_33 = var_0_22

				local var_32_5 = var_0_2.sounds.btnHover
				local var_32_6 = #var_0_28 > 1 and (iter_32_0 - 1) / (#var_0_28 - 1) or 0

				var_32_5:setPitch(var_0_68.LOW + (var_0_68.HIGH - var_0_68.LOW) * var_32_6)
				var_0_2.playSfx(var_32_5, nil, var_0_68.VOL)
			end
		end

		var_0_5.updateSpring(iter_32_1, arg_32_0, var_0_26 == iter_32_0)
	end

	local var_32_7, var_32_8, var_32_9, var_32_10 = var_0_76()
	local var_32_11 = var_0_80() >= 1 and var_0_5.hit(var_0_18.x, var_0_18.y, var_32_7, var_32_8, var_32_9, var_32_10)

	var_0_5.update(var_0_19, arg_32_0, var_32_11, var_0_20)

	local var_32_12

	if var_0_35 == "slots" then
		var_32_12 = var_0_11.badges[var_0_36] and var_0_13("achievements_ui.unequip")
	else
		local var_32_13 = var_0_39[var_0_25]

		if var_32_13 and var_0_6.unlocked[var_32_13.id] then
			var_32_12 = var_0_13(var_0_11.slotOf(var_32_13.id) and "achievements_ui.unequip" or "achievements_ui.equip")
		end
	end

	if var_32_12 then
		require("glyphs").setHints({
			{
				"dpad",
				var_0_13("hint.navigate")
			},
			{
				"a",
				var_32_12
			},
			{
				"b",
				var_0_13("hint.back")
			}
		})
	else
		require("glyphs").setHints({
			{
				"dpad",
				var_0_13("hint.navigate")
			},
			{
				"b",
				var_0_13("hint.back")
			}
		})
	end

	local var_32_14 = false
	local var_32_15, var_32_16, var_32_17 = var_0_84()

	if var_32_15 then
		local var_32_18 = require("fishdancers")

		var_32_18.update(var_0_34, arg_32_0, var_32_16, var_0_22)

		var_32_14 = var_32_18.hovering(var_0_34, var_32_16, var_32_17, var_0_18.x - var_32_15, var_0_18.y)
	end

	if var_32_0 then
		var_0_7.setCursor((var_32_11 or var_0_26 or var_0_37 or var_32_14) and var_0_2.cursors.hand or var_0_2.cursors.arrow)
	end
end

local function var_0_98(arg_33_0, arg_33_1, arg_33_2, arg_33_3, arg_33_4)
	local var_33_0 = arg_33_0 * 1.7
	local var_33_1 = var_0_60 * (0.75 + arg_33_0 * 37 % 50 / 100)
	local var_33_2 = (1 - arg_33_3.hoverT) * arg_33_4
	local var_33_3 = arg_33_3.tilt + var_0_59 * math.sin(var_0_22 * var_33_1 + var_33_0) * var_33_2
	local var_33_4 = var_0_61 * math.sin(var_0_22 * var_33_1 * 0.7 + var_33_0 * 1.3) * var_33_2
	local var_33_5 = (arg_33_4 < 1 and var_0_0.easeOutBack(arg_33_4, var_0_63) or 1) * (1 + arg_33_3.hoverT * var_0_66)
	local var_33_6 = 1
	local var_33_7 = 1
	local var_33_8 = arg_33_3.popAt and (love.timer.getTime() - arg_33_3.popAt) / var_0_58.POP_TIME

	if var_33_8 and var_33_8 < 1 then
		local var_33_9 = (arg_33_3.popAmp or var_0_58.CLICK_POP) * (1 - var_33_8)^2 * math.cos(var_33_8 * 9)

		var_33_6, var_33_7 = 1 + var_33_9, 1 - var_33_9 * 0.5
	end

	love.graphics.push()
	love.graphics.translate(arg_33_1, arg_33_2 + var_33_4)
	love.graphics.rotate(var_33_3)
	love.graphics.scale(var_33_5 * var_33_6, var_33_5 * var_33_7)
end

local function var_0_99(arg_34_0, arg_34_1, arg_34_2, arg_34_3, arg_34_4, arg_34_5, arg_34_6)
	if arg_34_6 <= 0 then
		return
	end

	local var_34_0, var_34_1, var_34_2 = var_0_86(arg_34_0)
	local var_34_3 = arg_34_4 / 2

	var_0_98(arg_34_1, arg_34_2, arg_34_3, arg_34_5, arg_34_6)

	local var_34_4 = math.max(0, math.min(1, arg_34_5.hoverT))

	if var_34_4 > 0.01 then
		love.graphics.setColor(0, 0, 0, 0.3 * var_34_4)
		love.graphics.circle("fill", 3 * var_34_4, 4 * var_34_4, var_34_3, 40)
	end

	local var_34_5 = var_34_2 and 1 or var_0_53 + (1 - var_0_53) * 0.35 * var_34_4

	if arg_34_0.id == var_0_41 then
		var_34_5 = var_0_54
	end

	local var_34_6 = var_0_97(arg_34_0, var_34_2)

	if var_34_6 then
		local var_34_7 = var_34_3 * 0.9

		love.graphics.stencil(function()
			love.graphics.circle("fill", 0, 0, var_34_7, 40)
		end, "replace", 1)
		love.graphics.setStencilTest("greater", 0)
		love.graphics.setColor(var_34_5, var_34_5, var_34_5, 1)
		love.graphics.draw(var_34_6, -var_34_7, -var_34_7, 0, 2 * var_34_7 / var_34_6:getWidth(), 2 * var_34_7 / var_34_6:getHeight())
		love.graphics.setStencilTest()
	end

	local var_34_8 = var_0_2.images.badgeBorder

	if var_34_8 then
		local var_34_9 = var_0_55[var_0_11.groupOf(arg_34_0.id) or ""]

		if var_34_9 then
			love.graphics.setColor(var_34_5 * var_34_9[1], var_34_5 * var_34_9[2], var_34_5 * var_34_9[3], 1)
		else
			love.graphics.setColor(var_34_5, var_34_5, var_34_5, 1)
		end

		love.graphics.draw(var_34_8, -var_34_3, -var_34_3, 0, arg_34_4 / var_34_8:getWidth(), arg_34_4 / var_34_8:getHeight())
	end

	love.graphics.setLineWidth(1.6)
	love.graphics.pop()
end

local function var_0_100(arg_36_0, arg_36_1, arg_36_2, arg_36_3, arg_36_4)
	local var_36_0 = arg_36_2 + arg_36_4 / 2
	local var_36_1 = arg_36_3 + arg_36_4 / 2
	local var_36_2 = var_0_28[arg_36_1]
	local var_36_3 = var_0_81(arg_36_1)

	if not var_0_11.slotOf(arg_36_0.id) and not var_0_12.isHoming(arg_36_0.id) then
		var_0_99(arg_36_0, arg_36_1, var_36_0, var_36_1, arg_36_4, var_36_2, var_36_3)

		return
	end

	local var_36_4 = var_0_2.images.badgeEmptySlot

	if not var_36_4 or var_36_3 <= 0 then
		return
	end

	var_0_98(arg_36_1, var_36_0, var_36_1, var_36_2, var_36_3)

	local var_36_5 = arg_36_4 * var_0_52

	love.graphics.setColor(1, 1, 1, 0.9)
	love.graphics.draw(var_36_4, -var_36_5 / 2, -var_36_5 / 2, 0, var_36_5 / var_36_4:getWidth(), var_36_5 / var_36_4:getHeight())
	love.graphics.pop()
end

local function var_0_101(arg_37_0, arg_37_1, arg_37_2, arg_37_3, arg_37_4, arg_37_5, arg_37_6)
	local var_37_0 = var_0_38[arg_37_0]
	local var_37_1 = var_37_0 and var_0_39[var_37_0]

	if var_37_1 then
		var_0_99(var_37_1, arg_37_6, arg_37_1, arg_37_2, arg_37_3, arg_37_4, arg_37_5)
	end
end

local function var_0_102(arg_38_0, arg_38_1, arg_38_2, arg_38_3, arg_38_4, arg_38_5)
	local var_38_0 = arg_38_2 + arg_38_4 / 2

	love.graphics.push()
	love.graphics.translate(0, var_38_0)
	love.graphics.scale(1, arg_38_0)
	love.graphics.translate(0, -var_38_0)
	love.graphics.setColor(0, 0, 0, 0.35)
	love.graphics.rectangle("fill", arg_38_1 + 3, arg_38_2 + 5, arg_38_3, arg_38_4)
	var_0_0.setColor(var_0_44.FILL, 1)
	love.graphics.rectangle("fill", arg_38_1, arg_38_2, arg_38_3, arg_38_4)
	var_0_9.draw(var_0_2.images.cashPattern, var_0_32, arg_38_5, arg_38_1 + 4, arg_38_2 + 4, arg_38_3 - 8, arg_38_4 - 8, 0.4, 0.035, true)
	math.randomseed(arg_38_5 == "q" and 2471 or 3307)
	var_0_0.setColor(var_0_0.INK_FILL, 0.9)
	love.graphics.setLineWidth(2.4)
	var_0_1.sketchRect(arg_38_1, arg_38_2, arg_38_3, arg_38_4, 0.5, 2)
	love.graphics.setLineWidth(1.6)
	love.graphics.pop()
end

local function var_0_103(arg_39_0, arg_39_1)
	local var_39_0, var_39_1, var_39_2 = var_0_86(arg_39_0)
	local var_39_3 = {
		title = var_39_0,
		desc = var_39_1,
		seed = arg_39_1,
		buff = require("badgebuffs").describe(arg_39_0.id)
	}

	if var_39_2 then
		if var_0_11.slotOf(arg_39_0.id) then
			var_39_3.badgeText, var_39_3.badgeCol = var_0_13("achievements_ui.equipped"), var_0_0.GOOD
		elseif var_0_11.slotFor(arg_39_0.id) then
			var_39_3.badgeText, var_39_3.badgeCol = var_0_13("achievements_ui.equip"), var_0_0.GOLD
		else
			var_39_3.badgeText, var_39_3.badgeCol = var_0_13("achievements_ui.slots_full"), var_0_0.BAD
		end
	elseif arg_39_0.progress then
		local var_39_4, var_39_5 = var_0_6.progressFor(arg_39_0)

		var_39_3.badgeText, var_39_3.badgeCol = var_0_0.money(var_39_4) .. " / " .. var_0_0.money(var_39_5), var_0_0.COUNT
	else
		var_39_3.badgeText, var_39_3.badgeCol = var_0_13("achievements_ui.locked"), var_0_0.BAD
	end

	return var_39_3
end

local function var_0_104()
	if var_0_37 then
		local var_40_0, var_40_1 = var_0_12.slotCenter(var_0_37)
		local var_40_2 = var_0_12.BADGE / 2 + 6
		local var_40_3 = var_0_11.badges[var_0_37]
		local var_40_4 = var_40_3 and var_0_38[var_40_3]
		local var_40_5

		if var_40_4 then
			var_40_5 = var_0_103(var_0_39[var_40_4], var_40_4)
			var_40_5.badgeText, var_40_5.badgeCol = var_0_13("achievements_ui.unequip"), var_0_0.GOLD
		else
			var_40_5 = {
				title = var_0_13("achievements_ui.empty_slot"),
				desc = var_0_13("achievements_ui.empty_desc"),
				seed = 90 + var_0_37
			}
		end

		var_40_5.rect, var_40_5.above = {
			var_40_0 - var_40_2,
			var_40_1 - var_40_2,
			2 * var_40_2,
			2 * var_40_2
		}, true

		return var_40_5
	end

	local var_40_6 = var_0_26 and var_0_39[var_0_26]

	if not var_40_6 then
		return nil
	end

	local var_40_7 = var_0_103(var_40_6, var_0_26)

	var_40_7.rect = {
		var_0_79(var_0_26)
	}

	return var_40_7
end

local function var_0_105()
	local var_41_0 = var_0_104()

	if not var_41_0 then
		return
	end

	local var_41_1 = var_41_0.title
	local var_41_2 = var_41_0.desc
	local var_41_3 = var_41_0.badgeText
	local var_41_4 = var_41_0.badgeCol
	local var_41_5 = var_41_0.seed
	local var_41_6 = var_0_2.fonts.small
	local var_41_7 = var_41_6:getHeight()
	local var_41_8 = var_0_69.PAD
	local var_41_9 = var_41_7 + 10
	local var_41_10 = var_41_6:getWidth(var_41_1) + 24
	local var_41_11 = var_41_7 + 12
	local var_41_12 = var_41_3 and var_41_6:getWidth(var_41_3) + 28 or 0
	local var_41_13 = math.max(var_0_69.MIN_W, var_41_10 + var_41_8 * 2, var_41_12 + 24 + var_41_8)
	local var_41_14 = var_41_13 - var_41_8 * 2
	local var_41_15, var_41_16 = var_41_6:getWrap(var_41_2, var_41_14)
	local var_41_17 = {}

	if var_41_0.buff then
		var_41_17[#var_41_17 + 1] = {
			var_41_0.buff,
			var_0_69.BUFF
		}
	end

	local var_41_18 = 0

	for iter_41_0, iter_41_1 in ipairs(var_41_17) do
		local var_41_19, var_41_20 = var_0_0.luckText(iter_41_1[1], iter_41_1[2])
		local var_41_21, var_41_22 = var_41_6:getWrap(var_41_20, var_41_14)

		iter_41_1[3], iter_41_1[4] = var_41_19, #var_41_22 * var_41_7
		var_41_18 = var_41_18 + iter_41_1[4] + 4
	end

	local var_41_23 = var_41_9 / 2 + 8 + math.max(1, #var_41_16) * var_41_7 + var_41_18 + (var_41_3 and var_41_8 + 8 or var_41_8)
	local var_41_24
	local var_41_25
	local var_41_26
	local var_41_27 = var_41_0.rect[1]
	local var_41_28 = var_41_0.rect[2]
	local var_41_29 = var_41_0.rect[3]
	local var_41_30 = var_41_0.rect[4]

	if var_0_7.mode() == "mouse" and not var_0_29 then
		local var_41_31 = 22
		local var_41_32 = 20

		var_41_24 = var_0_18.x + var_41_31

		if var_41_24 + var_41_13 > var_0_16 - 24 then
			var_41_24 = var_0_18.x - var_41_31 - var_41_13
		end

		var_41_25 = var_0_18.y + var_41_32 + var_41_9 / 2

		if var_41_25 + var_41_23 + var_41_11 / 2 > var_0_17 - 24 then
			var_41_25, var_41_26 = var_0_18.y - var_41_32 - var_41_23, true
		end
	else
		var_41_24 = var_41_27 + var_41_29 / 2 - var_41_13 / 2
		var_41_25 = var_41_28 + var_41_30 + 14 + var_41_9 / 2

		if var_41_0.above or var_41_25 + var_41_23 + var_41_11 / 2 > var_0_17 - 24 then
			var_41_25, var_41_26 = var_41_28 - 14 - var_41_23 - var_41_11 / 2, true
		end
	end

	local var_41_33 = var_0_0.clamp(var_41_24, 24, var_0_16 - var_41_13 - 24)
	local var_41_34 = math.max(var_41_9 / 2 + 8, var_41_25)
	local var_41_35 = var_0_0.clamp((var_0_22 - var_0_27) / var_0_67, 0, 1)
	local var_41_36 = var_0_0.easeOutBack(var_41_35, 1.9)
	local var_41_37 = (1 - var_41_35) * (var_41_26 and 8 or -8)
	local var_41_38 = var_41_33 + var_41_13 / 2
	local var_41_39 = var_41_34 + var_41_23 / 2

	love.graphics.push()
	love.graphics.translate(var_41_38, var_41_39 + var_41_37)
	love.graphics.scale(var_41_36, var_41_36)
	love.graphics.translate(-var_41_38, -var_41_39)
	var_0_0.setColor(var_0_0.INK_FILL, 0.97)
	love.graphics.rectangle("fill", var_41_33, var_41_34, var_41_13, var_41_23)
	math.randomseed(var_41_5 * 47 + 11)
	var_0_0.setInk(0.7)
	love.graphics.setLineWidth(2)
	var_0_1.sketchRect(var_41_33, var_41_34, var_41_13, var_41_23, 0.45, 2)
	love.graphics.setLineWidth(1.6)
	love.graphics.setFont(var_41_6)
	var_0_0.setInk(0.85)
	love.graphics.printf(var_41_2, var_41_33 + var_41_8, var_41_34 + var_41_9 / 2 + 8, var_41_14, "center")

	local var_41_40 = var_41_34 + var_41_9 / 2 + 8 + math.max(1, #var_41_16) * var_41_7 + 4

	love.graphics.setColor(1, 1, 1, 1)

	for iter_41_2, iter_41_3 in ipairs(var_41_17) do
		love.graphics.printf(iter_41_3[3], var_41_33 + var_41_8, var_41_40, var_41_14, "center")

		var_41_40 = var_41_40 + iter_41_3[4] + 4
	end

	local var_41_41 = var_41_33 + var_41_8
	local var_41_42 = var_41_34 - var_41_9 / 2

	var_0_0.setColor(var_0_69.TITLE_COL, 1)
	love.graphics.rectangle("fill", var_41_41, var_41_42, var_41_10, var_41_9)
	math.randomseed(var_41_5 * 61 + 7)
	love.graphics.setLineWidth(1.8)
	var_0_1.sketchRect(var_41_41, var_41_42, var_41_10, var_41_9, 0.35, 2)
	love.graphics.setLineWidth(1.6)

	local var_41_43 = var_41_41 + (var_41_10 - var_41_6:getWidth(var_41_1)) / 2

	var_0_8.draw(var_41_1, var_41_6, var_41_43 + 1, var_41_42 + var_41_9 / 2 + 1, var_0_69.TITLE_SHADOW, 0.55, 0.7)
	var_0_8.draw(var_41_1, var_41_6, var_41_43, var_41_42 + var_41_9 / 2, var_0_69.TITLE_INK, 1, 0.7)

	if var_41_3 then
		local var_41_44 = var_41_33 + var_41_13 - 12 - var_41_12
		local var_41_45 = var_41_34 + var_41_23 - var_41_11 / 2

		var_0_0.setColor(var_0_0.INK_FILL, 1)
		love.graphics.rectangle("fill", var_41_44, var_41_45, var_41_12, var_41_11)
		math.randomseed(var_41_5 * 53 + 3)
		love.graphics.setColor(1, 1, 1, 1)
		love.graphics.setLineWidth(2)
		var_0_1.sketchRect(var_41_44, var_41_45, var_41_12, var_41_11, 0.4, 2)
		love.graphics.setLineWidth(1.6)
		var_0_0.setColor(var_41_4, 1)
		love.graphics.printf(var_41_3, var_41_44, var_41_45 + var_41_11 / 2 - var_41_7 / 2, var_41_12, "center")
	end

	love.graphics.pop()
end

function var_0_14.draw()
	local var_42_0 = var_0_80()

	if var_0_15.on then
		require("keyart").draw()
	else
		require("scenes.game").draw()
	end

	var_0_4.fullscreenFill(0, 0, 0, 0.62 * math.min(1, var_42_0 * 2))

	local var_42_1, var_42_2 = var_0_73()
	local var_42_3 = (1 - var_42_0) * -10

	var_0_10.drawTitle(var_0_13("achievements_ui.title"), var_42_2 - var_0_45.TITLE + var_42_3, var_0_22, nil, var_42_0)

	local var_42_4, var_42_5 = var_0_6.totals()

	love.graphics.setFont(var_0_2.fonts.body)
	var_0_0.setInk(0.75 * var_42_0)
	love.graphics.printf(var_0_13("achievements_ui.count", var_42_4, var_42_5), 0, var_42_2 - var_0_45.COUNT + var_42_3, var_0_16, "center")

	local var_42_6 = 0
	local var_42_7 = 0
	local var_42_8 = var_0_42 and (var_0_22 - var_0_42) / var_0_58.SHAKE_TIME

	if var_42_8 and var_42_8 < 1 then
		local var_42_9 = var_0_43 * (1 - var_42_8)^2

		var_42_6, var_42_7 = math.sin(var_0_22 * 70) * var_42_9, math.cos(var_0_22 * 83) * var_42_9 * 0.6
	end

	love.graphics.push()
	love.graphics.translate(var_42_6, var_42_7)

	local var_42_10, var_42_11, var_42_12, var_42_13 = var_0_84()

	if var_42_10 then
		love.graphics.push()
		love.graphics.translate(var_42_10, var_42_13)
		require("fishdancers").draw(var_0_34, var_42_11, var_42_12, var_0_22)
		love.graphics.pop()
		love.graphics.setColor(1, 1, 1, 1)
	end

	local var_42_14 = var_0_0.easeOutBack(var_42_0, 1.6)
	local var_42_15, var_42_16, var_42_17, var_42_18 = var_0_73()

	var_0_102(var_42_14, var_42_15, var_42_16, var_42_17, var_42_18, "q")

	local var_42_19, var_42_20, var_42_21, var_42_22 = var_0_74()

	var_0_102(var_42_14, var_42_19, var_42_20, var_42_21, var_42_22, "s")

	if var_42_0 >= 1 then
		local var_42_23, var_42_24, var_42_25, var_42_26 = var_0_75()

		var_0_4.setLogicalScissor(var_42_23 + var_42_6, var_42_24 - var_0_51 + var_42_7, var_42_25, var_42_26 + 2 * var_0_51)

		local var_42_27 = var_0_78()

		var_0_0.setInk(0.22)
		love.graphics.setLineWidth(1.4)

		for iter_42_0, iter_42_1 in ipairs(var_0_71().dividers) do
			local var_42_28 = var_42_27 + iter_42_1

			if var_42_28 >= var_42_24 - var_0_49 and var_42_28 <= var_42_24 + var_42_26 + var_0_49 then
				love.graphics.line(var_42_23 + 24, var_42_28, var_42_23 + var_42_25 - 24, var_42_28)
			end
		end

		love.graphics.setLineWidth(1.6)

		for iter_42_2, iter_42_3 in ipairs(var_0_39) do
			local var_42_29, var_42_30, var_42_31 = var_0_79(iter_42_2)

			if iter_42_2 ~= var_0_26 and var_42_30 + var_42_31 >= var_42_24 - var_0_49 and var_42_30 <= var_42_24 + var_42_26 + var_0_49 then
				var_0_100(iter_42_3, iter_42_2, var_42_29, var_42_30, var_42_31)
			end
		end

		if var_0_26 then
			local var_42_32, var_42_33, var_42_34 = var_0_79(var_0_26)

			var_0_100(var_0_39[var_0_26], var_0_26, var_42_32, var_42_33, var_42_34)
		end

		var_0_4.clearLogicalScissor()

		if var_0_77() > 0 then
			var_0_0.drawScrollbar(var_42_23 + var_42_25 - 8, var_42_24, var_42_26, var_0_72(), var_0_23, var_0_77(), 0.55)
		end

		var_0_12.draw(var_0_101)
		var_0_12.drawFlights(var_0_101)
	end

	love.graphics.pop()

	local var_42_35, var_42_36, var_42_37, var_42_38 = var_0_76()

	var_0_5.draw(var_0_19, var_42_35, var_42_36, var_42_37, var_42_38, 977)
	var_0_105()
	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_14.mousepressed(arg_43_0, arg_43_1, arg_43_2)
	if arg_43_2 ~= 1 then
		return
	end

	local var_43_0, var_43_1, var_43_2 = var_0_84()

	if var_43_0 and require("fishdancers").mousepressed(var_0_34, arg_43_0 - var_43_0, arg_43_1, arg_43_2, var_43_1, var_43_2) then
		return
	end

	local var_43_3, var_43_4, var_43_5, var_43_6 = var_0_76()

	if var_0_5.hit(arg_43_0, arg_43_1, var_43_3, var_43_4, var_43_5, var_43_6) then
		var_0_20 = true
	elseif not var_0_83(arg_43_0, arg_43_1) then
		var_0_21 = true
	elseif var_0_80() >= 1 then
		local var_43_7 = var_0_82(arg_43_0, arg_43_1)

		if var_43_7 then
			var_0_93(var_43_7)

			return
		end

		local var_43_8 = var_0_12.slotAt(arg_43_0, arg_43_1)

		if var_43_8 then
			var_0_92(var_43_8)
		end
	end
end

function var_0_14.mousereleased(arg_44_0, arg_44_1, arg_44_2)
	if arg_44_2 ~= 1 then
		return
	end

	if var_0_20 then
		local var_44_0, var_44_1, var_44_2, var_44_3 = var_0_76()
		local var_44_4 = var_0_5.hit(arg_44_0, arg_44_1, var_44_0, var_44_1, var_44_2, var_44_3) or var_0_19.hover

		var_0_20 = false

		if var_44_4 then
			var_0_19.action()
		end
	elseif var_0_21 then
		var_0_21 = false

		if not var_0_83(arg_44_0, arg_44_1) then
			var_0_85()
		end
	end
end

function var_0_14.wheelmoved(arg_45_0, arg_45_1)
	var_0_24 = var_0_0.clamp(var_0_24 - arg_45_1 * (var_0_48 + var_0_49) * 0.8, 0, var_0_77())
end

local var_0_106 = {
	left = {
		-1,
		0
	},
	right = {
		1,
		0
	},
	up = {
		0,
		-1
	},
	down = {
		0,
		1
	},
	dpleft = {
		-1,
		0
	},
	dpright = {
		1,
		0
	},
	dpup = {
		0,
		-1
	},
	dpdown = {
		0,
		1
	}
}

function var_0_14.keypressed(arg_46_0)
	if arg_46_0 == "escape" then
		var_0_85()
	elseif var_0_106[arg_46_0] then
		var_0_95(var_0_106[arg_46_0][1], var_0_106[arg_46_0][2])
	elseif arg_46_0 == "return" or arg_46_0 == "space" then
		var_0_96()
	end
end

function var_0_14.gamepadpressed(arg_47_0, arg_47_1)
	if arg_47_1 == "b" or arg_47_1 == "start" then
		var_0_85()
	elseif var_0_106[arg_47_1] then
		var_0_95(var_0_106[arg_47_1][1], var_0_106[arg_47_1][2])
	elseif arg_47_1 == "a" then
		var_0_96()
	else
		return false
	end

	return true
end

return var_0_14
