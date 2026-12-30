local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("coop")
local var_0_3 = require("felt")
local var_0_4 = {}
local var_0_5 = 92
local var_0_6 = 46
local var_0_7 = {
	HIT = 38,
	HOME_EASE = 0.16,
	SPOT_Y = -6,
	SIZE = 64
}
local var_0_8 = {
	DAMP = 0.96,
	REST_LEN = 70,
	SLACK = 1.04,
	TAIL = 0.42,
	ANCHOR_DOWN = 10,
	SEGS = 14,
	WIDTH = 2.2,
	TICK_PX = 9,
	GRAVITY = 900,
	STEP = 0.008333333333333333,
	ITER = 10,
	COLOR = {
		0.86,
		0.8,
		0.66
	}
}
local var_0_9 = {
	SPREAD = 0.2,
	PITCH = 1.3,
	VOL = 0.35
}
local var_0_10 = {
	MOVING = 60,
	SEEK = 260,
	VEL = 0.25,
	TURN = 0.12
}
local var_0_11 = {
	AMP = 0.035,
	SQUASH = 0.04,
	MAX = 4,
	KICK_T = 0.35,
	KICK = 0.22,
	HZ = 14
}
local var_0_12 = {
	H = 640,
	W = 1024
}
local var_0_13 = {
	wound = 0,
	acc = 0
}

local function var_0_14()
	return {}
end

function var_0_4.configure(arg_2_0)
	var_0_14 = arg_2_0
end

var_0_4.riders = {}
var_0_4.tool = nil

function var_0_4.release(arg_3_0)
	for iter_3_0, iter_3_1 in ipairs(var_0_4.riders) do
		iter_3_1.riding = nil

		if arg_3_0 then
			iter_3_1.vx = (love.math.random() * 2 - 1) * 40
			iter_3_1.vy = (love.math.random() * 2 - 1) * 40
			iter_3_1.vrot = (love.math.random() * 2 - 1) * 0.8
		end
	end

	var_0_4.riders = {}
end

local function var_0_15(arg_4_0)
	return not arg_4_0.riding and not arg_4_0.dragging and not var_0_2.claimedByOther(arg_4_0)
end

local function var_0_16(arg_5_0, arg_5_1)
	arg_5_0.riding = true
	arg_5_0.vx, arg_5_0.vy, arg_5_0.vrot = 0, 0, 0
	arg_5_0.homeX, arg_5_0.homeY = nil
	arg_5_1.kick = 1
	var_0_4.riders[#var_0_4.riders + 1] = arg_5_0

	local var_5_0 = var_0_1.sounds.tinHandle

	var_5_0:setPitch(1.25 + love.math.random() * 0.1)
	var_0_1.playSfx(var_5_0, false, 0.5)
end

local function var_0_17(arg_6_0, arg_6_1)
	for iter_6_0, iter_6_1 in ipairs(var_0_14()) do
		if arg_6_1 <= #var_0_4.riders then
			break
		end

		if var_0_15(iter_6_1) then
			local var_6_0 = iter_6_1.x - arg_6_0.x
			local var_6_1 = iter_6_1.y - arg_6_0.y

			if var_6_0 * var_6_0 + var_6_1 * var_6_1 <= var_0_5 * var_0_5 then
				var_0_16(iter_6_1, arg_6_0)
			end
		end
	end
end

local function var_0_18(arg_7_0, arg_7_1)
	local var_7_0 = arg_7_0

	for iter_7_0, iter_7_1 in ipairs(var_0_4.riders) do
		local var_7_1 = iter_7_1.x - var_7_0.x
		local var_7_2 = iter_7_1.y - var_7_0.y
		local var_7_3 = math.sqrt(var_7_1 * var_7_1 + var_7_2 * var_7_2)

		if var_7_3 > 1 then
			iter_7_1.x = var_0_0.approach(iter_7_1.x, var_7_0.x + var_7_1 / var_7_3 * var_0_6, 14, arg_7_1)
			iter_7_1.y = var_0_0.approach(iter_7_1.y, var_7_0.y + var_7_2 / var_7_3 * var_0_6, 14, arg_7_1)
		end

		var_7_0 = iter_7_1
	end
end

function var_0_4.tick(arg_8_0, arg_8_1)
	local var_8_0 = require("upgrades").magnetTrainSize()

	if var_8_0 > #var_0_4.riders then
		var_0_17(arg_8_1, var_8_0)
	end

	var_0_18(arg_8_1, arg_8_0)
end

local function var_0_19()
	return require("upgrades").isOwned("grip_magnet")
end

local function var_0_20()
	local var_10_0 = var_0_12.W

	return (var_0_3.clampX(-math.huge, var_10_0) + var_0_3.clampX(math.huge, var_10_0)) / 2, var_0_3.clampY(math.huge) + var_0_7.SPOT_Y
end

local function var_0_21()
	return var_0_20(), var_0_12.H + var_0_8.ANCHOR_DOWN
end

local function var_0_22(arg_12_0)
	return (arg_12_0.lift - 1) / 0.12
end

local function var_0_23(arg_13_0)
	local var_13_0 = var_0_7.SIZE * arg_13_0.lift * var_0_8.TAIL

	return arg_13_0.x - math.sin(arg_13_0.tilt) * var_13_0, arg_13_0.y - 6 * var_0_22(arg_13_0) + math.cos(arg_13_0.tilt) * var_13_0
end

function var_0_4.ensure(arg_14_0, arg_14_1)
	var_0_12.W, var_0_12.H = arg_14_0 or var_0_12.W, arg_14_1 or var_0_12.H

	if not var_0_19() then
		var_0_4.tool, var_0_13.pts = nil

		return
	end

	if not var_0_4.tool then
		local var_14_0, var_14_1 = var_0_20()

		var_0_4.tool, var_0_13.pts = {
			lift = 1,
			tilt = 0,
			x = var_14_0,
			y = var_14_1
		}
	end
end

function var_0_4.held()
	return var_0_4.tool ~= nil and var_0_4.tool.held == true
end

function var_0_4.hit(arg_16_0, arg_16_1)
	local var_16_0 = var_0_4.tool

	if not var_16_0 then
		return false
	end

	local var_16_1 = arg_16_0 - var_16_0.x
	local var_16_2 = arg_16_1 - var_16_0.y

	return var_16_1 * var_16_1 + var_16_2 * var_16_2 <= var_0_7.HIT * var_0_7.HIT
end

function var_0_4.press(arg_17_0, arg_17_1)
	if not var_0_4.hit(arg_17_0, arg_17_1) then
		return false
	end

	local var_17_0 = var_0_4.tool

	var_17_0.held, var_17_0.offX, var_17_0.offY = true, var_17_0.x - arg_17_0, var_17_0.y - arg_17_1

	var_0_1.playVoice(var_0_1.sounds.tinHandle, 1.35 + love.math.random() * 0.1, 0.8)

	return true
end

function var_0_4.drop()
	local var_18_0 = var_0_4.tool

	if not var_18_0 or not var_18_0.held then
		return
	end

	var_18_0.held = false

	var_0_1.playVoice(var_0_1.sounds.tinHandle, 1 + love.math.random() * 0.1, 0.7)
end

function var_0_4.cancel()
	local var_19_0 = var_0_4.tool

	if not var_19_0 or not var_19_0.held then
		return
	end

	var_19_0.held = false
	var_19_0.x, var_19_0.y = var_0_20()
	var_0_13.pts = nil
end

local function var_0_24(arg_20_0, arg_20_1, arg_20_2, arg_20_3)
	local var_20_0 = var_0_8.SEGS
	local var_20_1 = {}

	for iter_20_0 = 0, var_20_0 do
		local var_20_2 = iter_20_0 / var_20_0
		local var_20_3 = arg_20_0 + (arg_20_2 - arg_20_0) * var_20_2
		local var_20_4 = arg_20_1 + (arg_20_3 - arg_20_1) * var_20_2

		var_20_1[iter_20_0] = {
			x = var_20_3,
			y = var_20_4,
			px = var_20_3,
			py = var_20_4
		}
	end

	var_0_13.pts, var_0_13.acc, var_0_13.len, var_0_13.wound = var_20_1, 0, nil, 0

	return var_20_1
end

local function var_0_25(arg_21_0)
	var_0_13.wound = math.min(var_0_13.wound + math.abs(arg_21_0 - (var_0_13.len or arg_21_0)), var_0_8.TICK_PX * 2)
	var_0_13.len = arg_21_0

	if var_0_13.wound < var_0_8.TICK_PX then
		return
	end

	var_0_13.wound = var_0_13.wound - var_0_8.TICK_PX

	var_0_1.playVoice(var_0_1.sounds.dragClick, var_0_9.PITCH + love.math.random() * var_0_9.SPREAD, var_0_9.VOL)
end

local function var_0_26(arg_22_0, arg_22_1, arg_22_2)
	for iter_22_0 = 1, arg_22_1 - 1 do
		local var_22_0 = arg_22_0[iter_22_0]
		local var_22_1 = (var_22_0.x - var_22_0.px) * var_0_8.DAMP
		local var_22_2 = (var_22_0.y - var_22_0.py) * var_0_8.DAMP

		var_22_0.px, var_22_0.py = var_22_0.x, var_22_0.y
		var_22_0.x, var_22_0.y = var_22_0.x + var_22_1, var_22_0.y + var_22_2 + arg_22_2
	end
end

local function var_0_27(arg_23_0, arg_23_1, arg_23_2)
	for iter_23_0 = 0, arg_23_1 - 1 do
		local var_23_0 = arg_23_0[iter_23_0]
		local var_23_1 = arg_23_0[iter_23_0 + 1]
		local var_23_2 = var_23_1.x - var_23_0.x
		local var_23_3 = var_23_1.y - var_23_0.y
		local var_23_4 = math.sqrt(var_23_2 * var_23_2 + var_23_3 * var_23_3)
		local var_23_5 = iter_23_0 == 0 and 0 or 0.5
		local var_23_6 = iter_23_0 + 1 == arg_23_1 and 0 or 0.5

		if var_23_4 > 1e-06 and var_23_5 + var_23_6 > 0 then
			local var_23_7 = (var_23_4 - arg_23_2) / var_23_4 / (var_23_5 + var_23_6)

			var_23_0.x, var_23_0.y = var_23_0.x + var_23_2 * var_23_7 * var_23_5, var_23_0.y + var_23_3 * var_23_7 * var_23_5
			var_23_1.x, var_23_1.y = var_23_1.x - var_23_2 * var_23_7 * var_23_6, var_23_1.y - var_23_3 * var_23_7 * var_23_6
		end
	end
end

local function var_0_28(arg_24_0, arg_24_1)
	local var_24_0, var_24_1 = var_0_21()
	local var_24_2, var_24_3 = var_0_23(arg_24_1)
	local var_24_4 = var_0_8.SEGS
	local var_24_5 = var_0_13.pts or var_0_24(var_24_0, var_24_1, var_24_2, var_24_3)
	local var_24_6 = math.sqrt((var_24_2 - var_24_0)^2 + (var_24_3 - var_24_1)^2)
	local var_24_7 = math.max(var_0_8.REST_LEN, var_24_6 * var_0_8.SLACK)
	local var_24_8 = var_24_7 / var_24_4
	local var_24_9 = var_0_8.GRAVITY * var_0_8.STEP * var_0_8.STEP

	var_0_25(var_24_7)

	var_0_13.acc = math.min(var_0_13.acc + arg_24_0, 0.1)

	while var_0_13.acc >= var_0_8.STEP do
		var_0_13.acc = var_0_13.acc - var_0_8.STEP

		var_0_26(var_24_5, var_24_4, var_24_9)

		var_24_5[0].x, var_24_5[0].y, var_24_5[var_24_4].x, var_24_5[var_24_4].y = var_24_0, var_24_1, var_24_2, var_24_3

		for iter_24_0 = 1, var_0_8.ITER do
			var_0_27(var_24_5, var_24_4, var_24_8)
		end
	end

	var_24_5[0].x, var_24_5[0].y, var_24_5[var_24_4].x, var_24_5[var_24_4].y = var_24_0, var_24_1, var_24_2, var_24_3
end

local function var_0_29(arg_25_0, arg_25_1)
	return math.atan2(arg_25_0, -arg_25_1)
end

local function var_0_30(arg_26_0, arg_26_1, arg_26_2)
	return arg_26_0 + ((arg_26_1 - arg_26_0 + math.pi) % (2 * math.pi) - math.pi) * arg_26_2
end

local function var_0_31(arg_27_0)
	local var_27_0
	local var_27_1 = var_0_10.SEEK * var_0_10.SEEK

	for iter_27_0, iter_27_1 in ipairs(var_0_14()) do
		if var_0_15(iter_27_1) then
			local var_27_2 = iter_27_1.x - arg_27_0.x
			local var_27_3 = iter_27_1.y - arg_27_0.y
			local var_27_4 = var_27_2 * var_27_2 + var_27_3 * var_27_3

			if var_27_4 < var_27_1 then
				var_27_0, var_27_1 = iter_27_1, var_27_4
			end
		end
	end

	return var_27_0
end

local function var_0_32(arg_28_0)
	local var_28_0 = #var_0_4.riders < require("upgrades").magnetTrainSize() and var_0_31(arg_28_0)
	local var_28_1 = var_0_4.riders[1]

	if var_28_0 then
		return var_0_29(var_28_0.x - arg_28_0.x, var_28_0.y - arg_28_0.y)
	elseif var_28_1 then
		return var_0_29(var_28_1.x - arg_28_0.x, var_28_1.y - arg_28_0.y)
	elseif (arg_28_0.vx or 0)^2 + (arg_28_0.vy or 0)^2 > var_0_10.MOVING^2 then
		return var_0_29(-arg_28_0.vx, -arg_28_0.vy)
	end

	return 0
end

local function var_0_33(arg_29_0, arg_29_1, arg_29_2, arg_29_3, arg_29_4, arg_29_5)
	local var_29_0 = arg_29_0.x
	local var_29_1 = arg_29_0.y

	arg_29_0.x, arg_29_0.y = var_0_0.lerp(arg_29_0.x, arg_29_2 + arg_29_0.offX, arg_29_4), var_0_0.lerp(arg_29_0.y, arg_29_3 + arg_29_0.offY, arg_29_4)
	arg_29_0.lift = var_0_0.lerp(arg_29_0.lift, var_0_3.HANDLING.LIFT, arg_29_4)

	var_0_4.tick(arg_29_1, arg_29_0)

	local var_29_2 = 1 - (1 - var_0_10.VEL)^(arg_29_1 * 60)

	if arg_29_1 > 0 then
		arg_29_0.vx = var_0_0.lerp(arg_29_0.vx or 0, (arg_29_0.x - var_29_0) / arg_29_1, var_29_2)
		arg_29_0.vy = var_0_0.lerp(arg_29_0.vy or 0, (arg_29_0.y - var_29_1) / arg_29_1, var_29_2)
	end

	arg_29_0.tilt = var_0_30(arg_29_0.tilt, var_0_32(arg_29_0), arg_29_5)
end

local function var_0_34(arg_30_0, arg_30_1, arg_30_2, arg_30_3)
	arg_30_0.vx, arg_30_0.vy = 0, 0
	arg_30_0.tilt = var_0_30(arg_30_0.tilt, 0, arg_30_3)
	arg_30_0.lift = var_0_0.lerp(arg_30_0.lift, 1, arg_30_2)

	local var_30_0, var_30_1 = var_0_20()
	local var_30_2 = 1 - (1 - var_0_7.HOME_EASE)^(arg_30_1 * 60)

	arg_30_0.x, arg_30_0.y = var_0_0.lerp(arg_30_0.x, var_30_0, var_30_2), var_0_0.lerp(arg_30_0.y, var_30_1, var_30_2)

	if math.abs(arg_30_0.x - var_30_0) < 0.5 and math.abs(arg_30_0.y - var_30_1) < 0.5 then
		arg_30_0.x, arg_30_0.y = var_30_0, var_30_1
	end
end

function var_0_4.update(arg_31_0, arg_31_1, arg_31_2)
	local var_31_0 = var_0_4.tool

	if not var_31_0 then
		return
	end

	local var_31_1 = 1 - (1 - var_0_3.HANDLING.FOLLOW)^(arg_31_0 * 60)
	local var_31_2 = 1 - (1 - var_0_10.TURN)^(arg_31_0 * 60)

	var_31_0.kick = math.max(0, (var_31_0.kick or 0) - arg_31_0 / var_0_11.KICK_T)

	if var_31_0.held then
		var_0_33(var_31_0, arg_31_0, arg_31_1, arg_31_2, var_31_1, var_31_2)
	else
		var_0_34(var_31_0, arg_31_0, var_31_1, var_31_2)
	end

	var_0_28(arg_31_0, var_31_0)
end

local function var_0_35()
	local var_32_0 = {}

	for iter_32_0 = 0, var_0_8.SEGS do
		var_32_0[#var_32_0 + 1] = var_0_13.pts[iter_32_0].x
		var_32_0[#var_32_0 + 1] = var_0_13.pts[iter_32_0].y
	end

	love.graphics.setLineJoin("bevel")
	love.graphics.setLineWidth(var_0_8.WIDTH)
	love.graphics.push()
	love.graphics.translate(2, 4)
	love.graphics.setColor(0, 0, 0, 0.25)
	love.graphics.line(var_32_0)
	love.graphics.pop()
	var_0_0.setColor(var_0_8.COLOR, 1)
	love.graphics.line(var_32_0)
	love.graphics.setLineJoin("miter")
	love.graphics.setLineWidth(1.6)
end

local function var_0_36(arg_33_0, arg_33_1)
	local var_33_0 = arg_33_0.tilt
	local var_33_1 = arg_33_1
	local var_33_2 = arg_33_1
	local var_33_3 = arg_33_0.held and math.min(#var_0_4.riders, var_0_11.MAX) or 0
	local var_33_4 = (arg_33_0.kick or 0)^2

	if var_33_3 > 0 or var_33_4 > 0 then
		local var_33_5 = love.timer.getTime() * var_0_11.HZ * 2 * math.pi

		var_33_0 = var_33_0 + math.sin(var_33_5) * (var_0_11.AMP * var_33_3 + var_0_11.KICK * var_33_4)

		local var_33_6 = math.sin(var_33_5 * 1.3) * var_0_11.SQUASH * (var_33_3 / var_0_11.MAX + var_33_4)

		var_33_1, var_33_2 = arg_33_1 * (1 + var_33_6), arg_33_1 * (1 - var_33_6)
	end

	return var_33_0, var_33_1, var_33_2
end

function var_0_4.draw()
	local var_34_0 = var_0_4.tool
	local var_34_1 = var_0_1.images.magnetTool

	if not var_34_0 or not var_34_1 then
		return
	end

	if var_0_13.pts then
		var_0_35()
	end

	local var_34_2 = var_0_7.SIZE / var_34_1:getHeight() * var_34_0.lift
	local var_34_3 = var_0_22(var_34_0)
	local var_34_4, var_34_5, var_34_6 = var_0_36(var_34_0, var_34_2)

	love.graphics.setColor(0, 0, 0, 0.28 + 0.1 * var_34_3)
	love.graphics.draw(var_34_1, var_34_0.x + 3 + 6 * var_34_3, var_34_0.y + 5 + 10 * var_34_3, var_34_4, var_34_5, var_34_6, var_34_1:getWidth() / 2, var_34_1:getHeight() / 2)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_34_1, var_34_0.x, var_34_0.y - 6 * var_34_3, var_34_4, var_34_5, var_34_6, var_34_1:getWidth() / 2, var_34_1:getHeight() / 2)
end

return var_0_4
