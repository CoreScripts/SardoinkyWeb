local var_0_0 = require("resources")
local var_0_1 = require("tin")
local var_0_2 = require("util")
local var_0_3 = {}

var_0_3.PRINT_TIME = 6
var_0_3.COOLDOWN = 30
var_0_3.COPY_VALUE = 0.5

function var_0_3.cooldown()
	local var_1_0 = require("upgrades")

	return var_0_3.COOLDOWN * var_1_0.printCooldownMult() / var_1_0.printSpeedMult()
end

function var_0_3.printTime()
	return var_0_3.PRINT_TIME / require("upgrades").printSpeedMult()
end

local var_0_4 = {
	IN_SLOT = 0.14,
	SHOW_W = 115,
	OUT_SLOT = 0.86,
	BAR = {
		COUNT = 10,
		TRACK = {
			28,
			55,
			174,
			32
		}
	}
}
local var_0_5 = 0.62
local var_0_6 = 0.7
local var_0_7 = 0.35
local var_0_8 = 24
local var_0_9 = {
	110,
	60
}
local var_0_10 = 0.6
local var_0_11 = 0.12
local var_0_12 = 18
local var_0_13 = 0.6
local var_0_14 = 9
local var_0_15 = 0.06
local var_0_16 = 7
local var_0_17 = 0.45
local var_0_18 = 0.12
local var_0_19 = 10
local var_0_20 = 5
local var_0_21 = 8
local var_0_22 = 0.28
local var_0_23 = {
	AMOUNT = 0.25,
	RATE = 6
}
local var_0_24 = {
	0.55,
	0.78,
	1
}
local var_0_25 = 520
local var_0_26 = 400
local var_0_27 = false
local var_0_28 = 1
local var_0_29 = 0
local var_0_30
local var_0_31
local var_0_32 = 0
local var_0_33

function var_0_3.configure(arg_3_0, arg_3_1)
	var_0_25, var_0_26 = arg_3_0, arg_3_1
end

local function var_0_34()
	local var_4_0, var_4_1 = var_0_0.images.printerBack:getDimensions()
	local var_4_2 = var_0_4.SHOW_W / var_4_0

	return var_4_2, var_0_25 - var_4_0 * var_4_2 / 2, var_0_26 - var_4_1 * var_4_2 / 2, var_4_0 * var_4_2, var_4_1 * var_4_2
end

local function var_0_35(arg_5_0)
	local var_5_0, var_5_1, var_5_2, var_5_3, var_5_4 = var_0_34()

	return var_5_2 + arg_5_0 * var_5_4
end

local function var_0_36(arg_6_0)
	return (arg_6_0.h or var_0_1.BENCH_H) * (arg_6_0.scale or 1)
end

local function var_0_37(arg_7_0, arg_7_1)
	local var_7_0 = math.cos(var_0_29)
	local var_7_1 = math.sin(var_0_29)
	local var_7_2 = arg_7_0 - var_0_25
	local var_7_3 = arg_7_1 - var_0_26

	return var_0_25 + var_7_2 * var_7_0 - var_7_3 * var_7_1, var_0_26 + var_7_2 * var_7_1 + var_7_3 * var_7_0
end

local function var_0_38()
	love.graphics.translate(var_0_25, var_0_26)
	love.graphics.rotate(var_0_29)
	love.graphics.translate(-var_0_25, -var_0_26)
end

local function var_0_39(arg_9_0, arg_9_1)
	local var_9_0, var_9_1, var_9_2, var_9_3, var_9_4 = var_0_34()

	return arg_9_0 >= var_9_1 - 8 and arg_9_0 <= var_9_1 + var_9_3 + 8 and arg_9_1 >= var_9_2 - 30 and arg_9_1 <= var_9_2 + var_9_4 + 8
end

function var_0_3.dropPoint(arg_10_0, arg_10_1, arg_10_2, arg_10_3)
	if var_0_39(arg_10_0, arg_10_1) then
		return arg_10_0, arg_10_1
	end

	if arg_10_2 and var_0_39(arg_10_2, arg_10_3) then
		return arg_10_2, arg_10_3
	end

	return nil
end

function var_0_3.target()
	local var_11_0, var_11_1, var_11_2, var_11_3, var_11_4 = var_0_34()

	return var_0_25, var_0_26, var_11_3, var_11_4
end

function var_0_3.mouth()
	return var_0_25, var_0_26
end

function var_0_3.busy()
	return var_0_33 ~= nil
end

function var_0_3.heldCount()
	return var_0_33 and 1 or 0
end

function var_0_3.heldEntries()
	if var_0_33 then
		return {
			var_0_33.can
		}
	end

	return {}
end

function var_0_3.saveSpot()
	return var_0_25, var_0_35(1) + 50
end

function var_0_3.landingSpot()
	return var_0_25 + var_0_9[1], var_0_26 + var_0_9[2]
end

local function var_0_40(arg_18_0)
	var_0_33.copy = arg_18_0
	arg_18_0.scale = var_0_33.scale * var_0_5
	var_0_33.t, var_0_33.tick, var_0_33.steps = 0, 0, 0
	var_0_33.out, var_0_33.tip, var_0_33.dropV = 0, 0
	var_0_33.done = false
	var_0_33.dur = var_0_3.printTime()
end

local function var_0_41()
	return var_0_31 ~= nil
end

local function var_0_42(arg_20_0, arg_20_1, arg_20_2)
	var_0_33 = {
		can = arg_20_0,
		scale = arg_20_0.scale or 1,
		feedT = arg_20_2 and 1 or 0
	}

	var_0_40(arg_20_1)

	arg_20_0.scale = var_0_33.scale * var_0_5
	arg_20_0.vx, arg_20_0.vy, arg_20_0.vrot = 0, 0, 0
	arg_20_0.homeX, arg_20_0.homeY = nil
	arg_20_0.dragLift, arg_20_0.dragTilt = nil, 0

	if not arg_20_2 then
		var_0_0.playSfx(var_0_0.sounds.tinSeat, true)
	end
end

function var_0_3.feed(arg_21_0, arg_21_1)
	if var_0_33 then
		return false
	end

	var_0_42(arg_21_0, arg_21_1)

	return true
end

function var_0_3.restore(arg_22_0, arg_22_1)
	if var_0_33 then
		return false
	end

	var_0_42(arg_22_0, arg_22_1, true)

	var_0_31 = 0

	return true
end

function var_0_3.takeFinished()
	if not var_0_33 or not var_0_33.done or not (var_0_33.out > 0.98) then
		return nil
	end

	local var_23_0 = var_0_33.copy

	var_23_0.scale = var_0_33.scale
	var_0_33.copy = nil
	var_0_31 = 0

	return var_23_0, var_23_0.x, var_23_0.y
end

function var_0_3.next(arg_24_0)
	if var_0_33 and not var_0_33.copy then
		var_0_40(arg_24_0)
	end
end

function var_0_3.model()
	return var_0_33 and var_0_33.feedT >= 1 and var_0_33.can or nil
end

function var_0_3.modelAt(arg_26_0, arg_26_1)
	local var_26_0 = var_0_3.model()

	if not var_26_0 or not var_0_1.isOverBody(var_26_0, arg_26_0, arg_26_1) then
		return false
	end

	local var_26_1, var_26_2 = var_0_37(var_0_25, var_0_35(var_0_4.IN_SLOT))

	return arg_26_1 <= var_26_2 + 2
end

function var_0_3.modelTarget()
	local var_27_0 = var_0_3.model()

	if not var_27_0 then
		return nil
	end

	local var_27_1, var_27_2 = var_0_37(var_0_25, var_0_35(var_0_4.IN_SLOT))
	local var_27_3 = var_27_0.y - var_0_36(var_27_0) / 2
	local var_27_4 = (var_27_0.w or var_0_1.BENCH_W) * (var_27_0.scale or 1)

	return var_27_0.x, (var_27_3 + var_27_2) / 2, var_27_4, math.max(8, var_27_2 - var_27_3)
end

function var_0_3.eject()
	local var_28_0 = var_0_3.model()

	if not var_28_0 then
		return nil
	end

	var_28_0.scale, var_28_0.rotation, var_28_0.dragLift = var_0_33.scale, var_0_29, var_0_5
	var_0_33 = nil

	return var_28_0, var_28_0.x, var_28_0.y
end

function var_0_3.progress()
	if not var_0_33 or var_0_33.feedT < 1 then
		return 0
	end

	return var_0_2.clamp(var_0_33.t / var_0_33.dur, 0, 1)
end

local function var_0_43()
	var_0_33.steps = var_0_33.steps + 1
	var_0_33.tip = var_0_33.steps % 2 == 0 and var_0_15 or -var_0_15

	var_0_0.playVoice(var_0_0.sounds.printerTick, (0.95 + var_0_3.progress() * 0.12) * (0.96 + love.math.random() * 0.08), var_0_11)
end

local function var_0_44(arg_31_0, arg_31_1, arg_31_2)
	local var_31_0, var_31_1, var_31_2, var_31_3, var_31_4 = var_0_34()

	arg_31_1, arg_31_2 = arg_31_1 or -100000, arg_31_2 or -100000

	local var_31_5 = var_31_1 <= arg_31_1 and arg_31_1 <= var_31_1 + var_31_3 and var_31_2 <= arg_31_2 and arg_31_2 <= var_31_2 + var_31_4

	if var_31_5 and not var_0_27 then
		var_0_28 = -var_0_28
	end

	var_0_27 = var_31_5
	var_0_29 = var_0_2.approach(var_0_29, var_0_27 and var_0_28 * var_0_18 or 0, var_0_19, arg_31_0)
end

local function var_0_45(arg_32_0)
	if var_0_31 then
		var_0_31 = var_0_31 + arg_32_0

		if var_0_31 >= var_0_3.cooldown() then
			var_0_31 = nil
		end
	end

	var_0_32 = var_0_2.approach(var_0_32, var_0_31 and 1 or 0, var_0_23.RATE, arg_32_0)
end

local function var_0_46(arg_33_0)
	local var_33_0 = var_0_33.can

	var_0_33.feedT = math.min(1, var_0_33.feedT + arg_33_0 / var_0_7)

	local var_33_1 = (1 - var_0_33.feedT)^2 * var_0_8

	var_33_0.x, var_33_0.y = var_0_37(var_0_25, var_0_35(var_0_4.IN_SLOT) - var_0_36(var_33_0) * (var_0_6 - 0.5) - var_33_1)
	var_33_0.rotation = var_0_29 + var_0_33.tip * 0.3
end

local function var_0_47(arg_34_0)
	var_0_33.t = var_0_33.t + arg_34_0
	var_0_33.tick = var_0_33.tick + arg_34_0

	if var_0_33.tick >= var_0_10 then
		var_0_33.tick = var_0_33.tick - var_0_10

		var_0_43()
	end

	if var_0_33.t >= var_0_33.dur then
		var_0_33.done = true

		var_0_43()
	end
end

local function var_0_48(arg_35_0, arg_35_1)
	local var_35_0 = var_0_33.copy

	var_0_33.waiting = var_0_33.done and arg_35_1 == false and not var_0_33.dropV

	if var_0_33.done and arg_35_1 ~= false then
		var_0_33.dropV = (var_0_33.dropV or 0) + var_0_14 * arg_35_0
		var_0_33.out = math.min(1, var_0_33.out + var_0_33.dropV * arg_35_0)
	elseif not var_0_33.done then
		local var_35_1 = var_0_2.clamp(var_0_33.steps * var_0_10 / var_0_33.dur, 0, 1) * var_0_13

		var_0_33.out = var_0_2.approach(var_0_33.out, var_35_1, var_0_12, arg_35_0)
	end

	var_0_33.tip = var_0_2.approach(var_0_33.tip, 0, var_0_16, arg_35_0)

	local var_35_2 = var_0_36(var_35_0) * (var_0_33.out - 0.5)

	var_35_0.x, var_35_0.y = var_0_37(var_0_25 - math.sin(var_0_33.tip) * var_35_2, var_0_35(var_0_4.OUT_SLOT) + math.cos(var_0_33.tip) * var_35_2)
	var_35_0.rotation = var_0_33.tip + var_0_29
end

function var_0_3.update(arg_36_0, arg_36_1, arg_36_2, arg_36_3)
	var_0_44(arg_36_0, arg_36_1, arg_36_2)
	var_0_45(arg_36_0)

	if not var_0_33 then
		return
	end

	local var_36_0 = var_0_33.copy

	var_0_46(arg_36_0)

	if not var_36_0 then
		return
	end

	if var_0_33.feedT >= 1 and not var_0_33.done and not var_0_41() then
		var_0_47(arg_36_0)
	end

	var_0_48(arg_36_0, arg_36_3)
end

function var_0_3.reset()
	var_0_33, var_0_30, var_0_31, var_0_32 = nil, nil, nil, 0
	var_0_27, var_0_29, var_0_28 = false, 0, 1
end

function var_0_3.reject()
	var_0_30 = love.timer.getTime()
end

local function var_0_49()
	local var_39_0 = var_0_30 and love.timer.getTime() - var_0_30 or var_0_17

	if var_39_0 >= var_0_17 then
		return 0, 0
	end

	local var_39_1 = math.exp(-var_39_0 * 8) * (1 - var_39_0 / var_0_17)

	return math.sin(var_39_0 * 70) * 5 * var_39_1, math.cos(var_39_0 * 90) * 2 * var_39_1
end

local function var_0_50(arg_40_0, arg_40_1, arg_40_2, arg_40_3)
	love.graphics.push()
	var_0_38()
	love.graphics.draw(arg_40_0, arg_40_2, arg_40_3, 0, arg_40_1, arg_40_1)
	love.graphics.pop()
end

local function var_0_51(arg_41_0, arg_41_1)
	local var_41_0 = var_0_2.clamp(var_0_31 / var_0_3.cooldown(), 0, 1) * var_0_4.BAR.COUNT
	local var_41_1 = math.floor(var_41_0)

	for iter_41_0 = 0, var_41_1 - 1 do
		arg_41_0(iter_41_0, var_0_24[1], var_0_24[2], var_0_24[3], 0.85)
	end

	if var_41_1 < var_0_4.BAR.COUNT then
		arg_41_0(var_41_1, var_0_24[1], var_0_24[2], var_0_24[3], 0.15 + 0.2 * (0.5 + 0.5 * math.sin(arg_41_1 * 6)))
	end
end

local function var_0_52(arg_42_0, arg_42_1, arg_42_2)
	local var_42_0 = var_0_0.images.printerCell
	local var_42_1 = var_0_4.BAR.COUNT
	local var_42_2 = var_0_4.BAR.TRACK
	local var_42_3 = var_42_2[1]
	local var_42_4 = var_42_2[2]
	local var_42_5 = var_42_2[3]
	local var_42_6 = var_42_2[4]
	local var_42_7, var_42_8 = var_42_0:getDimensions()
	local var_42_9 = (var_42_5 - var_42_1 * var_42_7) / (var_42_1 + 1)
	local var_42_10 = var_42_3 + var_42_9
	local var_42_11 = var_42_4 + (var_42_6 - var_42_8) / 2
	local var_42_12 = love.timer.getTime()

	local function var_42_13(arg_43_0, arg_43_1, arg_43_2, arg_43_3, arg_43_4)
		love.graphics.setColor(arg_43_1, arg_43_2, arg_43_3, arg_43_4)
		love.graphics.draw(var_42_0, arg_42_1 + (var_42_10 + arg_43_0 * (var_42_7 + var_42_9)) * arg_42_0, arg_42_2 + var_42_11 * arg_42_0, 0, arg_42_0, arg_42_0)
	end

	if var_0_41() then
		var_0_51(var_42_13, var_42_12)
	elseif var_0_33 and var_0_33.copy and var_0_33.feedT >= 1 and not var_0_33.done then
		local var_42_14 = math.ceil((1 - var_0_3.progress()) * var_42_1 - 1e-06)

		for iter_42_0 = 0, var_42_14 - 1 do
			var_42_13(iter_42_0, 1, 1, 1, 1)
		end
	elseif var_0_33 and var_0_33.copy and var_0_33.done then
		if var_0_33.waiting and var_42_12 % 0.8 < 0.5 then
			for iter_42_1 = 0, var_42_1 - 1 do
				var_42_13(iter_42_1, 1, 1, 1, 0.25)
			end
		end
	else
		for iter_42_2 = 0, var_42_1 - 1 do
			var_42_13(iter_42_2, 1, 1, 1, 1)
		end
	end

	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_53(arg_44_0, arg_44_1, arg_44_2)
	love.graphics.push()
	love.graphics.translate(var_0_20, var_0_21)
	love.graphics.setColor(0, 0, 0, var_0_22)
	var_0_50(var_0_0.images.printerBack, arg_44_0, arg_44_1, arg_44_2)
	love.graphics.pop()
end

local function var_0_54()
	if not var_0_33 then
		return
	end

	var_0_1.draw(var_0_33.can, var_0_33.can.key, 0, 0)
	love.graphics.setColor(1, 1, 1, 1)

	if var_0_33.copy then
		var_0_1.draw(var_0_33.copy, var_0_33.copy.key, 0, 0)
	end

	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_3.draw()
	local var_46_0 = var_0_0.images
	local var_46_1, var_46_2, var_46_3 = var_0_34()
	local var_46_4, var_46_5 = var_0_49()

	love.graphics.push()
	love.graphics.translate(var_46_4, var_46_5)
	var_0_53(var_46_1, var_46_2, var_46_3)

	local var_46_6 = 1 - var_0_23.AMOUNT * var_0_32

	love.graphics.setColor(var_46_6, var_46_6, var_46_6, 1)
	var_0_50(var_46_0.printerBack, var_46_1, var_46_2, var_46_3)
	love.graphics.setColor(1, 1, 1, 1)
	var_0_54()
	love.graphics.setColor(var_46_6, var_46_6, var_46_6, 1)
	var_0_50(var_46_0.printerFront, var_46_1, var_46_2, var_46_3)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.push()
	var_0_38()
	var_0_52(var_46_1, var_46_2, var_46_3)
	love.graphics.pop()
	love.graphics.pop()
	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_3
