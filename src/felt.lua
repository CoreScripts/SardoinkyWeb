local var_0_0 = require("util")
local var_0_1 = require("tin")
local var_0_2 = require("fish")
local var_0_3 = {}
local var_0_4 = 240
local var_0_5 = 40
local var_0_6 = 420
local var_0_7 = 600
local var_0_8 = 14
local var_0_9 = 4500
local var_0_10 = 6
local var_0_11 = 0.55
local var_0_12 = 0.12
local var_0_13 = 0.86

var_0_3.HOME_EASE = 0.16
var_0_3.HANDLING = {
	FOLLOW = 0.3,
	LIFT_EASE = 0.3,
	LIFT = 1.12,
	TILT_EASE = 0.35,
	TILT_GAIN = 0.006,
	MAX_TILT = 0.3
}
var_0_3.TABLE_PAT_SCALE, var_0_3.TABLE_PAT_ALPHA = 0.55, 0.015
var_0_3.CLOSEUP_PAT_SCALE, var_0_3.CLOSEUP_PAT_ALPHA = 1.6, 0.028

local var_0_14 = 7714
local var_0_15 = 0.3
local var_0_16 = 0.06
local var_0_17 = 64
local var_0_18 = 18
local var_0_19 = 46
local var_0_20 = 7
local var_0_21 = 2.6
local var_0_22 = 0.35
local var_0_23 = 30
local var_0_24 = 85
local var_0_25 = 0.22
local var_0_26 = 9
local var_0_27 = {
	0.88,
	0.74,
	0.45
}
local var_0_28 = {
	0.12,
	0.18,
	0.26
}
local var_0_29 = {}
local var_0_30 = 4

local function var_0_31()
	return {}
end

local var_0_32 = 0

function var_0_3.configure(arg_2_0, arg_2_1)
	var_0_31 = arg_2_0 or var_0_31
	var_0_32 = arg_2_1 or var_0_32
end

local function var_0_33(arg_3_0)
	return var_0_4 + var_0_32, arg_3_0 - var_0_5 - var_0_32
end

function var_0_3.clampX(arg_4_0, arg_4_1)
	local var_4_0, var_4_1 = var_0_33(arg_4_1)

	if var_4_1 < var_4_0 then
		local var_4_2 = (var_4_0 + var_4_1) / 2

		var_4_0, var_4_1 = var_4_2, var_4_2
	end

	return var_0_0.clamp(arg_4_0 or var_4_0, var_4_0, var_4_1)
end

function var_0_3.clampY(arg_5_0)
	return var_0_0.clamp(arg_5_0 or var_0_6, var_0_6, var_0_7)
end

function var_0_3.sendHome(arg_6_0, arg_6_1)
	local var_6_0 = var_0_3.clampX(arg_6_0.x, arg_6_1)
	local var_6_1 = var_0_3.clampY(arg_6_0.y)

	if math.abs(var_6_0 - arg_6_0.x) < 0.5 and math.abs(var_6_1 - arg_6_0.y) < 0.5 then
		return false
	end

	arg_6_0.homeX, arg_6_0.homeY = var_6_0, var_6_1
	arg_6_0.vx, arg_6_0.vy = 0, 0

	return true
end

local function var_0_34(arg_7_0, arg_7_1, arg_7_2)
	local var_7_0 = math.huge

	for iter_7_0, iter_7_1 in ipairs(arg_7_2) do
		local var_7_1 = arg_7_0 - iter_7_1.targetX
		local var_7_2 = arg_7_1 - iter_7_1.targetY
		local var_7_3 = var_7_1 * var_7_1 + var_7_2 * var_7_2

		if var_7_3 < var_7_0 then
			var_7_0 = var_7_3
		end
	end

	return var_7_0
end

function var_0_3.pickSpot(arg_8_0)
	local var_8_0, var_8_1 = var_0_33(arg_8_0)
	local var_8_2 = var_0_6
	local var_8_3 = var_0_7
	local var_8_4 = var_0_31()
	local var_8_5 = (var_8_0 + var_8_1) / 2
	local var_8_6 = (var_8_2 + var_8_3) / 2
	local var_8_7 = -1

	for iter_8_0 = 1, var_0_8 do
		local var_8_8 = var_8_0 + love.math.random() * (var_8_1 - var_8_0)
		local var_8_9 = var_8_2 + love.math.random() * (var_8_3 - var_8_2)
		local var_8_10 = var_0_34(var_8_8, var_8_9, var_8_4)

		if var_8_7 < var_8_10 then
			var_8_7 = var_8_10
			var_8_5, var_8_6 = var_8_8, var_8_9
		end
	end

	return var_8_5, var_8_6
end

function var_0_3.tossToward(arg_9_0, arg_9_1, arg_9_2, arg_9_3)
	local var_9_0 = arg_9_2 - arg_9_0
	local var_9_1 = arg_9_3 - arg_9_1
	local var_9_2 = math.sqrt(var_9_0 * var_9_0 + var_9_1 * var_9_1)

	if var_9_2 <= 0 then
		return 0, 0
	end

	local var_9_3 = math.sqrt(2 * var_0_9 * var_9_2)

	return var_9_3 * var_9_0 / var_9_2, var_9_3 * var_9_1 / var_9_2
end

function var_0_3.throwFrom(arg_10_0, arg_10_1, arg_10_2)
	local var_10_0 = arg_10_0 + var_0_0.rand(-40, 40)
	local var_10_1 = arg_10_2 + 240
	local var_10_2, var_10_3 = var_0_3.tossToward(var_10_0, var_10_1, arg_10_0, arg_10_1)

	return var_10_0, var_10_1, var_10_2, var_10_3
end

function var_0_3.tossIn(arg_11_0, arg_11_1)
	local var_11_0, var_11_1, var_11_2, var_11_3 = var_0_3.throwFrom(arg_11_0.targetX or arg_11_0.x, arg_11_0.targetY or arg_11_0.y, arg_11_1)

	arg_11_0.x, arg_11_0.y, arg_11_0.vx, arg_11_0.vy = var_11_0, var_11_1, var_11_2, var_11_3
	arg_11_0.vrot = var_0_0.rand(-2.6, 2.6)
	arg_11_0.rotation = 0
end

function var_0_3.applyTinEntryDefaults(arg_12_0, arg_12_1)
	arg_12_1 = arg_12_1 or {}
	arg_12_0.lidImage = arg_12_1.lidImage or arg_12_1.coverImage
	arg_12_0.tabImage = arg_12_1.tabImage
	arg_12_0.tabOffsetX = arg_12_1.tabOffsetX
	arg_12_0.bodyImage = arg_12_1.bodyImage
	arg_12_0.backImage = arg_12_1.backImage
	arg_12_0.wellInsetX = arg_12_1.wellInsetX
	arg_12_0.wellInsetY = arg_12_1.wellInsetY
	arg_12_0.lidInsetY = arg_12_1.lidInsetY
	arg_12_0.coverShape = arg_12_1.coverShape
	arg_12_0.seamColor = arg_12_1.seamColor
	arg_12_0.openType = arg_12_1.openType
	arg_12_0.premium = arg_12_1.premium
	arg_12_0.squashX, arg_12_0.squashY, arg_12_0.shake = 1, 1, 0
	arg_12_0.hover, arg_12_0.prevHover = false, false
	arg_12_0.dragging, arg_12_0.held, arg_12_0.dragTilt, arg_12_0.dragTiltTarget = false, false, 0, 0
end

local function var_0_35(arg_13_0)
	arg_13_0.homeX, arg_13_0.homeY = nil

	local var_13_0 = var_0_3.HANDLING
	local var_13_1 = arg_13_0.dragTargetX or arg_13_0.x
	local var_13_2 = arg_13_0.dragTargetY or arg_13_0.y

	arg_13_0.x = var_0_0.lerp(arg_13_0.x, var_13_1, var_13_0.FOLLOW)
	arg_13_0.y = var_0_0.lerp(arg_13_0.y, var_13_2, var_13_0.FOLLOW)
	arg_13_0.targetX, arg_13_0.targetY = arg_13_0.x, arg_13_0.y
	arg_13_0.dragTiltTarget = var_0_0.clamp((var_13_1 - arg_13_0.x) * var_13_0.TILT_GAIN, -var_13_0.MAX_TILT, var_13_0.MAX_TILT)
	arg_13_0.dragTilt = var_0_0.lerp(arg_13_0.dragTilt or 0, arg_13_0.dragTiltTarget or 0, var_13_0.TILT_EASE)
	arg_13_0.dragLift = var_0_0.lerp(arg_13_0.dragLift or 1, var_13_0.LIFT, var_13_0.LIFT_EASE)
end

local function var_0_36(arg_14_0)
	arg_14_0.dragTilt = var_0_0.lerp(arg_14_0.dragTilt or 0, 0, var_0_3.HANDLING.TILT_EASE)
	arg_14_0.dragLift = var_0_0.lerp(arg_14_0.dragLift or 1, var_0_3.HANDLING.LIFT, var_0_3.HANDLING.LIFT_EASE)
end

local function var_0_37(arg_15_0, arg_15_1)
	local var_15_0 = math.sqrt(arg_15_0.vx * arg_15_0.vx + arg_15_0.vy * arg_15_0.vy)

	if var_15_0 > 0 then
		local var_15_1 = math.max(0, var_15_0 - var_0_9 * arg_15_1)
		local var_15_2 = var_15_1 > 0 and var_15_1 / var_15_0 or 0

		arg_15_0.vx = arg_15_0.vx * var_15_2
		arg_15_0.vy = arg_15_0.vy * var_15_2
		arg_15_0.x = arg_15_0.x + arg_15_0.vx * arg_15_1
		arg_15_0.y = arg_15_0.y + arg_15_0.vy * arg_15_1
	end

	if arg_15_0.vrot ~= 0 then
		local var_15_3 = math.abs(arg_15_0.vrot)
		local var_15_4 = math.max(0, var_15_3 - var_0_10 * arg_15_1)

		arg_15_0.vrot = arg_15_0.vrot >= 0 and var_15_4 or -var_15_4
		arg_15_0.rotation = arg_15_0.rotation + arg_15_0.vrot * arg_15_1
	end
end

var_0_3.coast = var_0_37

local function var_0_38(arg_16_0)
	if not arg_16_0.homeX then
		return
	end

	arg_16_0.x = var_0_0.lerp(arg_16_0.x, arg_16_0.homeX, var_0_3.HOME_EASE)
	arg_16_0.y = var_0_0.lerp(arg_16_0.y, arg_16_0.homeY, var_0_3.HOME_EASE)

	if math.abs(arg_16_0.x - arg_16_0.homeX) < 0.5 and math.abs(arg_16_0.y - arg_16_0.homeY) < 0.5 then
		arg_16_0.x, arg_16_0.y, arg_16_0.homeX, arg_16_0.homeY = arg_16_0.homeX, arg_16_0.homeY
	end

	arg_16_0.targetX, arg_16_0.targetY = arg_16_0.x, arg_16_0.y
end

local function var_0_39(arg_17_0)
	arg_17_0.dragTilt = var_0_0.lerp(arg_17_0.dragTilt or 0, arg_17_0.dragTiltTarget or 0, var_0_11)
	arg_17_0.dragLift = var_0_0.lerp(arg_17_0.dragLift or 1, 1, var_0_3.HANDLING.LIFT_EASE)
end

local function var_0_40(arg_18_0)
	arg_18_0.squashX = var_0_0.lerp(arg_18_0.squashX or 1, 1, var_0_12)
	arg_18_0.squashY = var_0_0.lerp(arg_18_0.squashY or 1, 1, var_0_12)
	arg_18_0.shake = (arg_18_0.shake or 0) * var_0_13
end

function var_0_3.step(arg_19_0)
	for iter_19_0, iter_19_1 in ipairs(var_0_31()) do
		if iter_19_1.dragging then
			var_0_35(iter_19_1)
		elseif iter_19_1.held then
			var_0_36(iter_19_1)
		else
			var_0_37(iter_19_1, arg_19_0)
			var_0_38(iter_19_1)
			var_0_39(iter_19_1)
		end

		var_0_40(iter_19_1)
	end
end

local function var_0_41(arg_20_0)
	love.graphics.push()
	love.graphics.translate(arg_20_0.x, arg_20_0.y)
	love.graphics.rotate(arg_20_0.rotation)
	love.graphics.scale(arg_20_0.scale, arg_20_0.scale)

	var_0_2.REFLECT.off = true

	for iter_20_0, iter_20_1 in ipairs(arg_20_0.parkedFishes) do
		local var_20_0 = iter_20_1.x
		local var_20_1 = iter_20_1.y

		iter_20_1.x, iter_20_1.y = iter_20_1.relX or 0, iter_20_1.relY or 0

		var_0_2.drawSlot(iter_20_1)

		iter_20_1.x, iter_20_1.y = var_20_0, var_20_1
	end

	var_0_2.REFLECT.off = false

	love.graphics.pop()
end

local function var_0_42(arg_21_0, arg_21_1, arg_21_2, arg_21_3, arg_21_4)
	local var_21_0, var_21_1 = arg_21_1[arg_21_2]:getDimensions()

	arg_21_3 = arg_21_3 * arg_21_0.zoom

	table.insert(arg_21_0.marks[arg_21_2], {
		x = arg_21_0.bx + math.random() * arg_21_0.bw,
		y = arg_21_0.by + math.random() * arg_21_0.bh,
		rot = math.random() * math.pi * 2,
		sx = arg_21_3 * (math.random() < 0.5 and -1 or 1),
		sy = arg_21_3,
		ox = var_21_0 / 2,
		oy = var_21_1 / 2,
		a = arg_21_4
	})
end

local function var_0_43(arg_22_0, arg_22_1)
	for iter_22_0 = 1, var_0_20 do
		var_0_42(arg_22_0, arg_22_1, (iter_22_0 - 1) % #arg_22_1 + 1, var_0_15 * var_0_21 * (0.7 + math.random() * 0.8), var_0_16 * var_0_22 * (0.6 + math.random() * 0.8))
	end
end

local function var_0_44(arg_23_0, arg_23_1)
	for iter_23_0 = 1, var_0_23 do
		var_0_42(arg_23_0, arg_23_1, (iter_23_0 - 1) % #arg_23_1 + 1, var_0_15 * (0.45 + math.random() * 0.95), var_0_16 * (0.5 + math.random() * 1.1))
	end
end

local function var_0_45(arg_24_0)
	local var_24_0 = arg_24_0.bx
	local var_24_1 = arg_24_0.by
	local var_24_2 = arg_24_0.bw
	local var_24_3 = arg_24_0.bh
	local var_24_4 = arg_24_0.zoom

	for iter_24_0 = 1, var_0_24 do
		local var_24_5 = var_24_0 + math.random() * var_24_2
		local var_24_6 = var_24_1 + math.random() * var_24_3
		local var_24_7 = (1.5 + math.random() * 5) / 2 * var_24_4
		local var_24_8 = (0.8 + math.random() * 1.2) / 2 * var_24_4
		local var_24_9 = math.random() * math.pi
		local var_24_10 = math.cos(var_24_9)
		local var_24_11 = math.sin(var_24_9)
		local var_24_12 = var_24_7 * var_24_10 - var_24_8 * var_24_11
		local var_24_13 = var_24_7 * var_24_11 + var_24_8 * var_24_10
		local var_24_14 = var_24_7 * var_24_10 + var_24_8 * var_24_11
		local var_24_15 = var_24_7 * var_24_11 - var_24_8 * var_24_10

		table.insert(arg_24_0.specks, {
			v = {
				var_24_5 + var_24_12,
				var_24_6 + var_24_13,
				var_24_5 + var_24_14,
				var_24_6 + var_24_15,
				var_24_5 - var_24_12,
				var_24_6 - var_24_13,
				var_24_5 - var_24_14,
				var_24_6 - var_24_15
			},
			a = var_0_25 * (0.35 + math.random() * 0.9)
		})
	end
end

local function var_0_46(arg_25_0)
	local var_25_0 = arg_25_0.bx
	local var_25_1 = arg_25_0.by
	local var_25_2 = arg_25_0.bw
	local var_25_3 = arg_25_0.bh
	local var_25_4 = arg_25_0.zoom

	for iter_25_0 = 1, var_0_26 do
		local var_25_5 = (1 + math.random() * 1.6) * var_25_4

		table.insert(arg_25_0.motes, {
			x = var_25_0 + math.random() * var_25_2,
			y = var_25_1 + math.random() * var_25_3,
			s = var_25_5,
			a = 0.1 + math.random() * 0.16
		})
	end
end

local function var_0_47(arg_26_0, arg_26_1, arg_26_2, arg_26_3, arg_26_4, arg_26_5)
	math.randomseed(var_0_14)

	local var_26_0 = {
		bx = arg_26_1,
		by = arg_26_2,
		bw = arg_26_3,
		bh = arg_26_4,
		zoom = arg_26_5,
		marks = {},
		specks = {},
		motes = {}
	}

	for iter_26_0 = 1, #arg_26_0 do
		var_26_0.marks[iter_26_0] = {}
	end

	var_0_43(var_26_0, arg_26_0)
	var_0_44(var_26_0, arg_26_0)
	var_0_45(var_26_0)
	var_0_46(var_26_0)

	return var_26_0
end

local function var_0_48(arg_27_0, arg_27_1, arg_27_2, arg_27_3, arg_27_4, arg_27_5)
	for iter_27_0, iter_27_1 in ipairs(var_0_29) do
		if iter_27_1.bx == arg_27_1 and iter_27_1.by == arg_27_2 and iter_27_1.bw == arg_27_3 and iter_27_1.bh == arg_27_4 and iter_27_1.zoom == arg_27_5 then
			return iter_27_1
		end
	end

	if #var_0_29 >= var_0_30 then
		var_0_29 = {}
	end

	local var_27_0 = var_0_47(arg_27_0, arg_27_1, arg_27_2, arg_27_3, arg_27_4, arg_27_5)

	var_0_29[#var_0_29 + 1] = var_27_0

	return var_27_0
end

local function var_0_49(arg_28_0)
	local var_28_0 = arg_28_0 or var_0_28

	if 0.299 * var_28_0[1] + 0.587 * var_28_0[2] + 0.114 * var_28_0[3] < 0.3 then
		return var_28_0[1] + 0.55, var_28_0[2] + 0.52, var_28_0[3] + 0.46
	end

	return var_28_0[1] * 0.35, var_28_0[2] * 0.33, var_28_0[3] * 0.33
end

local function var_0_50(arg_29_0, arg_29_1, arg_29_2, arg_29_3, arg_29_4, arg_29_5, arg_29_6)
	local var_29_0 = var_0_48(arg_29_0, arg_29_1, arg_29_2, arg_29_3, arg_29_4, arg_29_6)
	local var_29_1, var_29_2, var_29_3 = var_0_49(arg_29_5)

	for iter_29_0, iter_29_1 in ipairs(arg_29_0) do
		for iter_29_2, iter_29_3 in ipairs(var_29_0.marks[iter_29_0]) do
			love.graphics.setColor(var_29_1, var_29_2, var_29_3, iter_29_3.a)
			love.graphics.draw(iter_29_1, iter_29_3.x, iter_29_3.y, iter_29_3.rot, iter_29_3.sx, iter_29_3.sy, iter_29_3.ox, iter_29_3.oy)
		end
	end

	for iter_29_4, iter_29_5 in ipairs(var_29_0.specks) do
		love.graphics.setColor(var_29_1, var_29_2, var_29_3, iter_29_5.a)
		love.graphics.polygon("fill", iter_29_5.v)
	end

	for iter_29_6, iter_29_7 in ipairs(var_29_0.motes) do
		love.graphics.setColor(var_0_27[1], var_0_27[2], var_0_27[3], iter_29_7.a)
		love.graphics.rectangle("fill", iter_29_7.x, iter_29_7.y, iter_29_7.s, iter_29_7.s)
	end

	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_3.drawFlecks(arg_30_0, arg_30_1, arg_30_2, arg_30_3, arg_30_4)
	local var_30_0 = require("resources").images.flecks

	if not var_30_0 or #var_30_0 == 0 then
		return
	end

	local var_30_1 = math.max(arg_30_0, var_0_4)
	local var_30_2 = arg_30_0 + arg_30_2 - var_0_17
	local var_30_3 = arg_30_1 + var_0_18
	local var_30_4 = arg_30_1 + arg_30_3 - var_0_19

	if var_30_2 <= var_30_1 or var_30_4 <= var_30_3 then
		return
	end

	var_0_50(var_30_0, var_30_1, var_30_3, var_30_2 - var_30_1, var_30_4 - var_30_3, arg_30_4, 1)
end

function var_0_3.drawCloseUp(arg_31_0, arg_31_1, arg_31_2, arg_31_3, arg_31_4, arg_31_5, arg_31_6)
	arg_31_6 = arg_31_6 or require("deco").tableColor()

	var_0_0.setColor(arg_31_6, 1)
	love.graphics.rectangle("fill", arg_31_0, arg_31_1, arg_31_2, arg_31_3)
	require("patternfill").draw(require("resources").images.pattern16, arg_31_4, arg_31_5, arg_31_0, arg_31_1, arg_31_2, arg_31_3, var_0_3.CLOSEUP_PAT_SCALE, var_0_3.CLOSEUP_PAT_ALPHA, nil, nil, math.rad(2))
	var_0_3.drawGrime(arg_31_0, arg_31_1, arg_31_2, arg_31_3, arg_31_6, var_0_3.CLOSEUP_PAT_SCALE / var_0_3.TABLE_PAT_SCALE)
end

function var_0_3.drawGrime(arg_32_0, arg_32_1, arg_32_2, arg_32_3, arg_32_4, arg_32_5)
	local var_32_0 = require("resources").images.flecks

	if not var_32_0 or #var_32_0 == 0 or arg_32_2 <= 0 or arg_32_3 <= 0 then
		return
	end

	var_0_50(var_32_0, arg_32_0, arg_32_1, arg_32_2, arg_32_3, arg_32_4, arg_32_5 or 1)
end

local function var_0_51(arg_33_0)
	if arg_33_0.openType == "twist" then
		var_0_1.drawLidTwist(arg_33_0, arg_33_0.key, 0, 0)
		var_0_1.drawBody(arg_33_0, 0, 0, arg_33_0.key)
	elseif arg_33_0.openType == "rollkey" then
		var_0_1.drawLid(arg_33_0, arg_33_0.key, 0, 0)
		var_0_1.drawBody(arg_33_0, 0, 0, arg_33_0.key)
		var_0_1.drawRollKey(arg_33_0, arg_33_0.key, 0, 0)
		var_0_1.drawRollCoil(arg_33_0, arg_33_0.key, 0, 0)
	else
		var_0_1.drawLid(arg_33_0, arg_33_0.key, 0, 0)
		var_0_1.drawBody(arg_33_0, 0, 0, arg_33_0.key)
		var_0_1.drawPeelFlap(arg_33_0, arg_33_0.key, 0, 0)
		var_0_1.drawTab(arg_33_0, arg_33_0.key, 0, 0)
	end
end

local function var_0_52(arg_34_0)
	local var_34_0 = arg_34_0.key and arg_34_0.key.released

	if arg_34_0.openType == "twist" then
		var_0_1.drawTwistHandle(arg_34_0, arg_34_0.key, 0, 0)
	end

	var_0_1.drawBack(arg_34_0, 0, 0)

	if not var_34_0 and arg_34_0.openType ~= "twist" and arg_34_0.key and (arg_34_0.key.peel or 0) >= 0.02 then
		var_0_41(arg_34_0)
	end

	var_0_51(arg_34_0)

	if var_34_0 then
		var_0_41(arg_34_0)
	end
end

function var_0_3.drawTin(arg_35_0)
	local var_35_0 = arg_35_0.rotation
	local var_35_1 = arg_35_0.scale

	arg_35_0.rotation = var_35_0 + (arg_35_0.dragTilt or 0)
	arg_35_0.scale = var_35_1 * (arg_35_0.dragLift or 1)

	if arg_35_0.dragging or arg_35_0.held then
		var_0_1.drawShadow(arg_35_0, 6, 10, 0.42)
	end

	if arg_35_0.parkedFishes then
		var_0_52(arg_35_0)
	else
		if arg_35_0.key and arg_35_0.key.released then
			var_0_1.drawBack(arg_35_0, 0, 0)
		end

		var_0_1.draw(arg_35_0, arg_35_0.key, 0, 0)
	end

	arg_35_0.rotation = var_35_0
	arg_35_0.scale = var_35_1
end

return var_0_3
