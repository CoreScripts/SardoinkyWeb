local var_0_0 = require("util")
local var_0_1 = require("fish")
local var_0_2 = {
	ROT_K = 90,
	HOME_D = 11,
	HOME_K = 170,
	MAX_THROW = 2500,
	MAX_SPIN = 45,
	MAX_ACCEL = 60000,
	FIXED = 0.016666666666666666,
	SWING = 1.6,
	SPIN_DAMP = 1.6,
	GRAVITY = 6000,
	CLICK_T = 0.3,
	CLICK_PX = 6,
	ROT_D = 5
}
local var_0_3 = var_0_2.FIXED
local var_0_4 = var_0_1.SLOT_H / 2 * var_0_1.HORIZONTAL_SCALE
local var_0_5 = var_0_1.SLOT_W / 2 * var_0_1.HORIZONTAL_SCALE
local var_0_6 = 18

function var_0_2.fishLocal(arg_1_0, arg_1_1, arg_1_2)
	local var_1_0 = arg_1_1 - (arg_1_0.x + (arg_1_0.dragDX or 0))
	local var_1_1 = arg_1_2 - (arg_1_0.y + (arg_1_0.dragDY or 0))
	local var_1_2 = math.cos(-(arg_1_0.dragRot or 0))
	local var_1_3 = math.sin(-(arg_1_0.dragRot or 0))

	return var_1_0 * var_1_2 - var_1_1 * var_1_3, var_1_0 * var_1_3 + var_1_1 * var_1_2
end

function var_0_2.halfExtents()
	return var_0_4, var_0_5
end

function var_0_2.isOver(arg_3_0, arg_3_1, arg_3_2)
	local var_3_0, var_3_1 = var_0_2.fishLocal(arg_3_0, arg_3_1, arg_3_2)
	local var_3_2, var_3_3 = var_0_1.artHalf(arg_3_0)
	local var_3_4 = math.min(var_0_4, var_3_2 + var_0_6)
	local var_3_5 = math.min(var_0_5, var_3_3 + var_0_6)

	return var_3_4 > math.abs(var_3_0) and var_3_5 > math.abs(var_3_1) or var_0_1.artHit(arg_3_0, var_3_0, var_3_1)
end

local function var_0_7(arg_4_0)
	local var_4_0 = math.cos(arg_4_0.dragRot)
	local var_4_1 = math.sin(arg_4_0.dragRot)

	return -(arg_4_0.grabLX * var_4_0 - arg_4_0.grabLY * var_4_1), -(arg_4_0.grabLX * var_4_1 + arg_4_0.grabLY * var_4_0)
end

local function var_0_8(arg_5_0, arg_5_1, arg_5_2)
	local var_5_0 = var_0_0.lerp(arg_5_0.pinVX, (arg_5_1 - arg_5_0.pinX) / var_0_3, 0.35)
	local var_5_1 = var_0_0.lerp(arg_5_0.pinVY, (arg_5_2 - arg_5_0.pinY) / var_0_3, 0.35)
	local var_5_2 = (var_5_0 - arg_5_0.pinVX) / var_0_3
	local var_5_3 = (var_5_1 - arg_5_0.pinVY) / var_0_3
	local var_5_4 = math.sqrt(var_5_2 * var_5_2 + var_5_3 * var_5_3)

	if var_5_4 > var_0_2.MAX_ACCEL then
		var_5_2, var_5_3 = var_5_2 / var_5_4 * var_0_2.MAX_ACCEL, var_5_3 / var_5_4 * var_0_2.MAX_ACCEL
	end

	arg_5_0.pinX, arg_5_0.pinY, arg_5_0.pinVX, arg_5_0.pinVY = arg_5_1, arg_5_2, var_5_0, var_5_1

	return var_5_2, var_5_3
end

function var_0_2.swing(arg_6_0, arg_6_1, arg_6_2, arg_6_3, arg_6_4)
	local var_6_0, var_6_1 = var_0_8(arg_6_0, arg_6_3, arg_6_4)
	local var_6_2, var_6_3 = var_0_7(arg_6_0)
	local var_6_4 = (4 * arg_6_1 * arg_6_1 + 4 * arg_6_2 * arg_6_2) / 12 + var_6_2 * var_6_2 + var_6_3 * var_6_3
	local var_6_5 = (-(var_6_2 * var_6_1 - var_6_3 * var_6_0) * var_0_2.SWING + var_6_2 * var_0_2.GRAVITY) / var_6_4

	arg_6_0.pinAX, arg_6_0.pinAY, arg_6_0.spinA = var_6_0, var_6_1, var_6_5

	local var_6_6 = var_0_3 * (arg_6_0.slowMo or 1)

	arg_6_0.spinV = var_0_0.clamp((arg_6_0.spinV + var_6_5 * var_6_6) * (1 - var_0_2.SPIN_DAMP * var_6_6), -var_0_2.MAX_SPIN, var_0_2.MAX_SPIN)
	arg_6_0.dragRot = arg_6_0.dragRot + arg_6_0.spinV * var_6_6

	local var_6_7, var_6_8 = var_0_7(arg_6_0)
	local var_6_9 = var_6_8

	arg_6_0.dragDX = arg_6_3 + var_6_7 - arg_6_0.x
	arg_6_0.dragDY = arg_6_4 + var_6_9 - arg_6_0.y
end

function var_0_2.throwOf(arg_7_0)
	local var_7_0, var_7_1 = var_0_7(arg_7_0)
	local var_7_2 = arg_7_0.pinVX - arg_7_0.spinV * var_7_1
	local var_7_3 = arg_7_0.pinVY + arg_7_0.spinV * var_7_0
	local var_7_4 = math.sqrt(var_7_2 * var_7_2 + var_7_3 * var_7_3)

	if var_7_4 > var_0_2.MAX_THROW then
		var_7_2, var_7_3 = var_7_2 / var_7_4 * var_0_2.MAX_THROW, var_7_3 / var_7_4 * var_0_2.MAX_THROW
	end

	return var_7_2, var_7_3
end

function var_0_2.clickTick(arg_8_0, arg_8_1, arg_8_2)
	arg_8_0.grabT = arg_8_0.grabT + var_0_3

	if arg_8_0.grabMoved then
		return
	end

	if math.abs(arg_8_1 - arg_8_0.grabSX) + math.abs(arg_8_2 - arg_8_0.grabSY) > var_0_2.CLICK_PX or arg_8_0.grabT > var_0_2.CLICK_T then
		arg_8_0.grabMoved = true
	end
end

local function var_0_9(arg_9_0, arg_9_1, arg_9_2, arg_9_3)
	return math.abs(arg_9_1) + math.abs(arg_9_2) < 0.05 and math.abs(arg_9_3) < 0.001 and math.abs(arg_9_0.dragVX) + math.abs(arg_9_0.dragVY) < 1 and math.abs(arg_9_0.spinV) < 0.01
end

function var_0_2.springHome(arg_10_0, arg_10_1)
	arg_10_1 = arg_10_1 or 0

	local var_10_0 = var_0_3 * (arg_10_0.slowMo or 1)
	local var_10_1 = arg_10_0.dragDX or 0
	local var_10_2 = arg_10_0.dragDY or 0
	local var_10_3 = ((arg_10_0.dragRot or 0) - arg_10_1 + math.pi) % (2 * math.pi) - math.pi
	local var_10_4

	var_10_4, arg_10_0.dragVX = var_0_0.spring(var_10_1, arg_10_0.dragVX or 0, 0, var_0_2.HOME_K, var_0_2.HOME_D, var_10_0)

	local var_10_5

	var_10_5, arg_10_0.dragVY = var_0_0.spring(var_10_2, arg_10_0.dragVY or 0, 0, var_0_2.HOME_K, var_0_2.HOME_D, var_10_0)

	local var_10_6

	var_10_6, arg_10_0.spinV = var_0_0.spring(var_10_3, arg_10_0.spinV or 0, 0, var_0_2.ROT_K, var_0_2.ROT_D, var_10_0)

	if var_0_9(arg_10_0, var_10_4, var_10_5, var_10_6) then
		var_10_4, var_10_5, var_10_6, arg_10_0.dragVX, arg_10_0.dragVY, arg_10_0.spinV = 0, 0, 0, 0, 0, 0
	end

	arg_10_0.dragDX, arg_10_0.dragDY, arg_10_0.dragRot = var_10_4, var_10_5, arg_10_1 + var_10_6
end

return var_0_2
