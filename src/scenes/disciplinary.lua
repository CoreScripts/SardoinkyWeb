local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("viewport")
local var_0_3 = require("background")
local var_0_4 = require("transition")
local var_0_5 = require("mrshrimp")
local var_0_6 = require("roomsalmon")
local var_0_7 = require("state")
local var_0_8 = require("save")
local var_0_9 = require("scenes")
local var_0_10 = require("input")
local var_0_11 = require("glyphs")
local var_0_12 = require("fish")
local var_0_13 = require("fishbend")
local var_0_14 = require("i18n").t
local var_0_15 = {}

var_0_15.GOAL = 500
var_0_15.FADE = 1.4

local var_0_16 = 25
local var_0_17 = 7.5
local var_0_18 = 60
local var_0_19 = 0.6
local var_0_20 = 40
local var_0_21 = {
	40,
	60
}
local var_0_22 = {
	0.05,
	0.17,
	0.26
}
local var_0_23 = {
	0.065,
	0.21,
	0.31
}
local var_0_24 = 0.2
local var_0_25 = 0.016666666666666666
local var_0_26 = 8
local var_0_27 = 16
local var_0_28 = 0.42
local var_0_29 = {
	{
		Y = 0.36,
		X = 135,
		TILT = -0.07,
		TURN = true,
		pic = "roomPicLeft",
		W = 150
	},
	{
		Y = 0.79,
		X = -150,
		TILT = 0.05,
		pic = "roomPicRight",
		W = 180
	}
}
local var_0_30 = {
	Y = 7,
	X = 5,
	A = 0.3
}
local var_0_31 = {
	RATE = 10,
	LEAN = 0.12
}
local var_0_32 = {}
local var_0_33 = {
	PX = 9,
	DECAY = 6,
	ROT = 0.006,
	MAX = 14,
	SPEED = 38
}
local var_0_34 = 0
local var_0_35 = 0
local var_0_36 = 1
local var_0_37 = {
	DAMP = 4,
	SPRING = 90,
	KICK = 1.4,
	LOOSEN = 0.025,
	SLIP = 2.5,
	TO_FALL = 10
}
local var_0_38 = {
	HOP = -140,
	SPIN = 1.6,
	GRAVITY = 2200,
	JOLT = 5
}
local var_0_39 = {
	TILT = 0.06,
	DY = -10,
	SHADOW = 0.25,
	W = 92
}
local var_0_40
local var_0_41 = {
	"room_spin_1",
	"room_spin_2",
	"room_spin_3",
	"room_spin_4",
	"room_spin_5",
	"room_spin_6",
	"room_spin_7",
	"room_spin_8"
}
local var_0_42 = {
	"room_fast_1",
	"room_fast_2",
	"room_fast_3"
}
local var_0_43 = {
	"room_poke_1",
	"room_poke_2",
	"room_poke_3",
	"room_poke_4",
	"room_poke_5"
}
local var_0_44 = {
	"room_back_1",
	"room_back_2",
	"room_back_3"
}
local var_0_45
local var_0_46
local var_0_47 = 0
local var_0_48 = 0
local var_0_49 = 0
local var_0_50 = var_0_15.GOAL
local var_0_51 = 0
local var_0_52 = false
local var_0_53 = false
local var_0_54 = false
local var_0_55 = 0
local var_0_56
local var_0_57
local var_0_58 = 0
local var_0_59 = 0

local function var_0_60()
	return love.math.random(var_0_21[1], var_0_21[2])
end

local function var_0_61(arg_2_0)
	local var_2_0

	repeat
		var_2_0 = arg_2_0[love.math.random(#arg_2_0)]
	until var_2_0 ~= var_0_56

	var_0_56 = var_2_0

	return "shrimp." .. var_2_0
end

local function var_0_62()
	local var_3_0 = var_0_12.spriteForId("green_sardine")

	if not var_3_0 then
		return nil
	end

	local var_3_1 = var_0_1.spriteBounds[var_3_0] or {
		y = 0,
		x = 0,
		w = var_3_0:getWidth(),
		h = var_3_0:getHeight()
	}

	return var_3_0, var_3_1, var_0_45 * var_0_24 / var_3_1.w
end

local function var_0_63(arg_4_0, arg_4_1)
	local var_4_0, var_4_1, var_4_2 = var_0_62()

	if not var_4_0 then
		return false
	end

	local var_4_3 = var_4_1.w * var_4_2 / 2

	return (arg_4_0 - var_0_45 / 2)^2 + (arg_4_1 - var_0_46 / 2)^2 <= var_4_3 * var_4_3
end

local function var_0_64()
	return not var_0_54 and not var_0_4.isActive()
end

local function var_0_65(arg_6_0)
	return arg_6_0 < 0 and -1 or 1
end

local function var_0_66(arg_7_0, arg_7_1, arg_7_2, arg_7_3, arg_7_4, arg_7_5, arg_7_6)
	local var_7_0 = math.cos(-arg_7_6)
	local var_7_1 = math.sin(-arg_7_6)
	local var_7_2 = (arg_7_0 - arg_7_2) * var_7_0 - (arg_7_1 - arg_7_3) * var_7_1
	local var_7_3 = (arg_7_0 - arg_7_2) * var_7_1 + (arg_7_1 - arg_7_3) * var_7_0

	return math.abs(var_7_2) <= arg_7_4 / 2 and math.abs(var_7_3) <= arg_7_5 / 2
end

local function var_0_67(arg_8_0)
	local var_8_0 = var_0_29[arg_8_0]

	return var_8_0.X < 0 and var_0_45 + var_8_0.X or var_8_0.X, var_0_46 * var_8_0.Y
end

local function var_0_68(arg_9_0)
	local var_9_0 = var_0_29[arg_9_0]
	local var_9_1 = var_0_1.images.fishFrame
	local var_9_2 = var_9_1:getWidth()
	local var_9_3 = var_9_1:getHeight()

	if var_9_0.TURN then
		var_9_2, var_9_3 = var_9_3, var_9_2
	end

	local var_9_4 = var_9_0.W / var_9_2
	local var_9_5, var_9_6 = var_0_67(arg_9_0)
	local var_9_7 = var_9_0.TILT
	local var_9_8 = var_0_32[arg_9_0].lean

	if arg_9_0 == var_0_36 then
		local var_9_9 = math.min(var_0_40.knocks, var_0_37.TO_FALL - 1)

		var_9_6 = var_9_6 + var_9_9 * var_0_37.SLIP + var_0_40.fallY
		var_9_7 = var_9_7 + var_0_65(var_9_0.TILT) * var_9_9 * var_0_37.LOOSEN
		var_9_8 = var_9_8 + var_0_40.swing
	end

	return var_9_5, var_9_6, var_9_2 * var_9_4, var_9_3 * var_9_4, var_9_7 + var_9_8, var_9_7
end

local function var_0_69(arg_10_0, arg_10_1, arg_10_2)
	if arg_10_0 == var_0_36 and var_0_40.falling then
		return false
	end

	local var_10_0, var_10_1, var_10_2, var_10_3, var_10_4, var_10_5 = var_0_68(arg_10_0)

	return var_0_66(arg_10_1, arg_10_2, var_10_0, var_10_1, var_10_2, var_10_3, var_10_5)
end

local function var_0_70(arg_11_0, arg_11_1, arg_11_2)
	for iter_11_0 = 1, #var_0_29 do
		local var_11_0 = var_0_32[iter_11_0]
		local var_11_1 = var_0_69(iter_11_0, arg_11_1, arg_11_2)

		if var_11_1 and not var_11_0.over then
			var_11_0.side = -var_11_0.side
		end

		var_11_0.over = var_11_1
		var_11_0.lean = var_0_0.approach(var_11_0.lean, var_11_1 and var_11_0.side * var_0_31.LEAN or 0, var_0_31.RATE, arg_11_0)
	end
end

local function var_0_71()
	var_0_40.knocks = var_0_40.knocks + 1

	if var_0_40.knocks >= var_0_37.TO_FALL then
		var_0_40.falling = true
		var_0_40.fallV = var_0_38.HOP
		var_0_40.spin = var_0_65(var_0_29[var_0_36].TILT) * var_0_38.SPIN

		var_0_1.playVoice(var_0_1.sounds.knockClick, 0.7, 0.8)

		return
	end

	var_0_40.swingV = var_0_40.swingV + var_0_37.KICK * (love.math.random() < 0.5 and -1 or 1)

	var_0_1.playVoice(var_0_1.sounds.knockClick, 1.15 - var_0_40.knocks * 0.03 + love.math.random() * 0.08, 0.55)
end

local function var_0_72(arg_13_0)
	if not var_0_40.falling then
		var_0_40.swing, var_0_40.swingV = var_0_0.spring(var_0_40.swing, var_0_40.swingV, 0, var_0_37.SPRING, var_0_37.DAMP, arg_13_0)

		return
	end

	if var_0_40.gone then
		return
	end

	var_0_40.fallV = var_0_40.fallV + var_0_38.GRAVITY * arg_13_0
	var_0_40.fallY = var_0_40.fallY + var_0_40.fallV * arg_13_0
	var_0_40.swing = var_0_40.swing + var_0_40.spin * arg_13_0

	local var_13_0, var_13_1, var_13_2, var_13_3 = var_0_68(var_0_36)

	if not var_0_40.landed and var_13_1 > var_0_46 then
		var_0_40.landed = true
		var_0_34 = math.min(var_0_33.MAX, var_0_34 + var_0_38.JOLT)

		var_0_1.playVoice(var_0_1.sounds.thudClick, 0.8, 0.9)
	end

	var_0_40.gone = var_13_1 - math.max(var_13_2, var_13_3) > var_0_46
end

local function var_0_73()
	local var_14_0 = var_0_1.images.roomNote
	local var_14_1 = var_0_1.spriteBounds[var_14_0] or {
		y = 0,
		x = 0,
		w = var_14_0:getWidth(),
		h = var_14_0:getHeight()
	}
	local var_14_2, var_14_3 = var_0_67(var_0_36)
	local var_14_4 = var_14_3 + var_0_39.DY
	local var_14_5 = var_0_39.W / var_14_1.w
	local var_14_6 = var_14_1.x + var_14_1.w / 2
	local var_14_7 = var_14_1.y + var_14_1.h / 2
	local var_14_8 = var_0_39.W * 0.03

	love.graphics.setColor(0, 0, 0, var_0_39.SHADOW)
	love.graphics.draw(var_14_0, var_14_2 + var_14_8, var_14_4 + var_14_8 * 1.5, var_0_39.TILT, var_14_5, var_14_5, var_14_6, var_14_7)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_14_0, var_14_2, var_14_4, var_0_39.TILT, var_14_5, var_14_5, var_14_6, var_14_7)
end

local function var_0_74(arg_15_0)
	return love.math.noise(var_0_35 * var_0_33.SPEED, arg_15_0) * 2 - 1
end

local function var_0_75()
	if var_0_34 <= 0 then
		return 0, 0
	end

	return var_0_74(3.3) * var_0_34, var_0_74(7.7) * var_0_34
end

local function var_0_76(arg_17_0)
	local var_17_0 = var_0_29[arg_17_0]
	local var_17_1 = var_0_1.images.fishFrame
	local var_17_2 = var_17_1:getWidth()
	local var_17_3 = var_17_1:getHeight()
	local var_17_4 = var_0_1.images[var_17_0.pic]
	local var_17_5, var_17_6, var_17_7, var_17_8, var_17_9 = var_0_68(arg_17_0)

	if var_0_34 > 0 then
		var_17_9 = var_17_9 + var_0_74(11 + arg_17_0 * 4.7) * var_0_34 * var_0_33.ROT
	end

	local var_17_10 = var_17_7 / var_17_4:getWidth()
	local var_17_11 = var_17_8 / var_17_4:getHeight()
	local var_17_12 = var_17_4:getWidth() / 2
	local var_17_13 = var_17_4:getHeight() / 2
	local var_17_14 = var_17_0.W / (var_17_0.TURN and var_17_3 or var_17_2)

	love.graphics.setColor(0, 0, 0, var_0_30.A)
	love.graphics.draw(var_17_4, var_17_5 + var_0_30.X, var_17_6 + var_0_30.Y, var_17_9, var_17_10, var_17_11, var_17_12, var_17_13)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_17_4, var_17_5, var_17_6, var_17_9, var_17_10, var_17_11, var_17_12, var_17_13)
	love.graphics.draw(var_17_1, var_17_5, var_17_6, var_17_9 + (var_17_0.TURN and math.pi / 2 or 0), var_17_14, var_17_14, var_17_2 / 2, var_17_3 / 2)
end

local function var_0_77()
	if var_0_40.falling then
		var_0_73()
	end

	for iter_18_0 = 1, #var_0_29 do
		if iter_18_0 ~= var_0_36 or not var_0_40.gone then
			var_0_76(iter_18_0)
		end
	end
end

function var_0_15.finish()
	if var_0_54 then
		return
	end

	var_0_54 = true
	var_0_7.reviewGoal, var_0_7.reviewTurns = 0, 0
	var_0_5.away = false

	var_0_5.queueTalk("served")
	var_0_8.markDirty()
	var_0_4.start(var_0_15.FADE, nil, {
		fade = true,
		onDark = function()
			if var_0_9.isCurrent("disciplinary") then
				var_0_9.back("game")
			end
		end
	})
end

local function var_0_78()
	var_0_48 = math.min(var_0_18, var_0_48 + var_0_17)

	var_0_1.playVoice(var_0_1.sounds.trenchClick, 0.9 + 0.25 * var_0_48 / var_0_18 + love.math.random() * 0.2, 0.5)
end

local function var_0_79()
	var_0_50 = var_0_50 + var_0_16
	var_0_7.reviewGoal = var_0_50

	var_0_8.markDirty()

	var_0_55 = var_0_60()
	var_0_34 = math.min(var_0_33.MAX, var_0_34 + var_0_33.PX)

	var_0_5.roomPoke(var_0_61(var_0_43))
end

local function var_0_80(arg_23_0)
	var_0_49 = var_0_49 + arg_23_0
	var_0_7.reviewTurns = var_0_49

	var_0_8.markDirty()

	if var_0_48 > 2.5 then
		var_0_1.playVoice(var_0_1.sounds.fishSwish, 0.8 + 0.7 * var_0_48 / var_0_18, 0.2 + 0.55 * var_0_48 / var_0_18)
	end

	if var_0_49 >= var_0_50 then
		return var_0_15.finish()
	end

	var_0_55 = var_0_55 - arg_23_0

	if var_0_48 >= var_0_20 and var_0_49 >= var_0_50 / 2 then
		var_0_6.come()
	end

	if var_0_55 <= 0 and not var_0_5.talking() and not var_0_6.visiting() then
		var_0_55 = var_0_60()

		var_0_5.roomSay(var_0_61(var_0_48 >= var_0_20 and var_0_42 or var_0_41))
	end
end

local function var_0_81()
	if not var_0_64() then
		return {}
	end

	return {
		{
			"a",
			var_0_14("bench.punish_spin")
		},
		{
			"x",
			var_0_14("bench.punish_poke")
		},
		{
			"start",
			var_0_14("bench.hint_menu")
		}
	}
end

local function var_0_82()
	var_0_9.switch("ingamemenu", {
		from = "disciplinary"
	})
end

function var_0_15.enter(arg_26_0)
	var_0_45, var_0_46 = var_0_2.dims()

	if arg_26_0 and arg_26_0.resume then
		return
	end

	var_0_50 = (var_0_7.reviewGoal or 0) > 0 and var_0_7.reviewGoal or var_0_15.GOAL
	var_0_49 = math.max(0, var_0_7.reviewTurns or 0)
	var_0_47, var_0_48 = 0, 0
	var_0_51 = 0
	var_0_52 = false
	var_0_53 = arg_26_0 and arg_26_0.returned or false
	var_0_54 = false
	var_0_56 = nil
	var_0_55 = var_0_60()
	var_0_57 = {
		grabLX = 0,
		type = var_0_12.byId.green_sardine
	}
	var_0_58 = 0
	var_0_59 = 0

	for iter_26_0 = 1, #var_0_29 do
		var_0_32[iter_26_0] = {
			lean = 0,
			side = 1,
			over = false
		}
	end

	var_0_40 = {
		swingV = 0,
		swing = 0,
		fallY = 0,
		knocks = 0,
		spin = 0,
		fallV = 0
	}
	var_0_34, var_0_35 = 0, 0

	var_0_5.roomEnter()
	var_0_6.reset()
end

function var_0_15.leave()
	var_0_5.roomLeave()
	var_0_10.setHoverCursor(false, false)
end

local function var_0_83(arg_28_0)
	var_0_48 = var_0_48 * math.exp(-var_0_19 * arg_28_0)

	if var_0_48 < 0.05 then
		var_0_48 = 0
	end

	local var_28_0 = var_0_47

	var_0_47 = var_0_47 + var_0_48 * arg_28_0

	local var_28_1 = math.floor(var_0_47 / (2 * math.pi)) - math.floor(var_28_0 / (2 * math.pi))

	if var_28_1 > 0 and not var_0_54 then
		var_0_80(var_28_1)
	end
end

local function var_0_84(arg_29_0)
	var_0_57.dragRot = var_0_47
	var_0_57.spinA = arg_29_0 > 0 and (var_0_48 - var_0_59) / arg_29_0 or 0
	var_0_59 = var_0_48
	var_0_58 = math.min(var_0_58 + arg_29_0, var_0_25 * 4)

	while var_0_58 >= var_0_25 do
		var_0_13.step(var_0_57, true, var_0_25, true)

		var_0_58 = var_0_58 - var_0_25
	end
end

local function var_0_85(arg_30_0)
	var_0_35 = var_0_35 + arg_30_0
	var_0_34 = var_0_34 * math.exp(-var_0_33.DECAY * arg_30_0)

	if var_0_34 < 0.05 then
		var_0_34 = 0
	end
end

local function var_0_86(arg_31_0)
	if var_0_10.mode() == "mouse" and not var_0_4.isActive() then
		var_0_70(arg_31_0, var_0_2.mouse())
	else
		var_0_70(arg_31_0, -100000, -100000)
	end
end

local function var_0_87(arg_32_0)
	var_0_51 = var_0_51 + arg_32_0

	if not var_0_52 and var_0_51 >= 1 then
		var_0_52 = true

		var_0_5.roomSay(var_0_53 and var_0_61(var_0_44) or "shrimp.room_open")
	end
end

function var_0_15.update(arg_33_0)
	var_0_45, var_0_46 = var_0_2.dims()

	var_0_3.setWall(var_0_22, var_0_23, 0.06)
	var_0_83(arg_33_0)
	var_0_84(arg_33_0)
	var_0_85(arg_33_0)
	var_0_72(arg_33_0)
	var_0_86(arg_33_0)
	var_0_5.roomUpdate(arg_33_0)
	var_0_6.update(arg_33_0)
	var_0_11.setHints(var_0_81())

	if var_0_4.isActive() then
		var_0_10.setHoverCursor(false, false)

		return
	end

	if var_0_54 then
		var_0_9.back("game")

		return
	end

	var_0_87(arg_33_0)

	local var_33_0, var_33_1 = var_0_2.mouse()
	local var_33_2 = var_0_5.roomHit(var_33_0, var_33_1, var_0_46) or var_0_63(var_33_0, var_33_1) or var_0_69(var_0_36, var_33_0, var_33_1)

	var_0_10.setHoverCursor(var_33_2, var_33_2 and love.mouse.isDown(1))
end

local function var_0_88()
	local var_34_0, var_34_1, var_34_2 = var_0_62()

	if not var_34_0 then
		return
	end

	local var_34_3 = var_34_1.x + var_34_1.w / 2
	local var_34_4 = var_34_1.y + var_34_1.h / 2
	local var_34_5 = var_0_13.mesh(var_0_57, var_34_0, var_34_2, var_34_3, var_34_4, var_34_1, 1, 1)

	for iter_34_0 = 1, 2 do
		local var_34_6 = iter_34_0 == 1

		love.graphics.push()
		love.graphics.translate(var_0_45 / 2 + (var_34_6 and var_0_26 or 0), var_0_46 / 2 + (var_34_6 and var_0_27 or 0))
		love.graphics.rotate(var_0_47)

		if var_34_6 then
			love.graphics.setColor(0, 0, 0, var_0_28)
		else
			love.graphics.setColor(1, 1, 1, 1)
		end

		if var_34_5 then
			love.graphics.draw(var_34_5)
		else
			love.graphics.draw(var_34_0, 0, 0, 0, var_34_2, var_34_2, var_34_3, var_34_4)
		end

		love.graphics.pop()
	end

	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_89()
	local var_35_0 = var_0_1.fonts.med

	love.graphics.setFont(var_35_0)
	love.graphics.setColor(0, 0, 0, 0.75)
	love.graphics.printf(var_0_14("bench.punish_count", var_0_49, var_0_50), 0, var_0_46 * 0.78 - var_35_0:getHeight() / 2, var_0_45, "center")
	love.graphics.setColor(1, 1, 1)
end

function var_0_15.draw()
	local var_36_0, var_36_1 = var_0_75()

	var_0_5.drawBacking(0, 0, var_0_45, var_0_46, var_36_0, var_36_1)
	love.graphics.push()
	love.graphics.translate(var_36_0, var_36_1)
	var_0_77()
	var_0_88()
	var_0_89()
	love.graphics.pop()
	var_0_5.roomDraw(var_0_46)
	love.graphics.push()
	love.graphics.translate(var_36_0, var_36_1)
	var_0_6.draw(var_0_45, var_0_46)
	love.graphics.pop()
end

function var_0_15.mousepressed(arg_37_0, arg_37_1, arg_37_2)
	if arg_37_2 ~= 1 or not var_0_64() then
		return
	end

	if var_0_5.roomHit(arg_37_0, arg_37_1, var_0_46) then
		var_0_79()
	elseif var_0_63(arg_37_0, arg_37_1) then
		var_0_78()
	elseif var_0_69(var_0_36, arg_37_0, arg_37_1) then
		var_0_71()
	end
end

function var_0_15.keypressed(arg_38_0)
	if not var_0_64() then
		return
	end

	if arg_38_0 == "escape" then
		var_0_82()
	elseif arg_38_0 == "space" or arg_38_0 == "return" then
		var_0_78()
	end
end

function var_0_15.gamepadpressed(arg_39_0, arg_39_1)
	if not var_0_64() then
		return true
	end

	if arg_39_1 == "start" then
		var_0_82()
	elseif arg_39_1 == "a" then
		var_0_78()
	elseif arg_39_1 == "x" then
		var_0_79()
	elseif arg_39_1 == "y" and not var_0_40.falling then
		var_0_71()
	end

	return true
end

return var_0_15
