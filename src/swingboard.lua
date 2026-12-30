local var_0_0 = require("util")
local var_0_1 = {}

var_0_1.__index = var_0_1

local var_0_2 = 2400
local var_0_3 = 0.008333333333333333
local var_0_4 = 0.1
local var_0_5 = 110
local var_0_6 = 3.5
local var_0_7 = 150
local var_0_8 = 1.1
local var_0_9 = 2.6
local var_0_10 = 1.4
local var_0_11 = 2
local var_0_12 = 0.35
local var_0_13 = 40000
local var_0_14 = 14
local var_0_15 = 2600
local var_0_16 = {
	0.04,
	0.04,
	0.05
}
local var_0_17 = 5
local var_0_18 = 16
local var_0_19 = {}

function var_0_1.new(arg_1_0, arg_1_1, arg_1_2, arg_1_3, arg_1_4)
	local var_1_0 = setmetatable({}, var_0_1)

	var_1_0.w, var_1_0.h = arg_1_0, arg_1_1
	var_1_0.s = arg_1_1 / 2
	var_1_0.ax, var_1_0.ay = arg_1_2, arg_1_4
	var_1_0.len = arg_1_3 - arg_1_4 - var_0_2 / var_0_5
	var_1_0.inertia = (arg_1_0 * arg_1_0 + arg_1_1 * arg_1_1) / 12
	var_1_0.acc = 0

	var_1_0:place(arg_1_2, arg_1_3)

	return var_1_0
end

function var_0_1.place(arg_2_0, arg_2_1, arg_2_2)
	arg_2_0.cx, arg_2_0.cy = arg_2_1, arg_2_2 + arg_2_0.s
	arg_2_0.vx, arg_2_0.vy = 0, 0
	arg_2_0.rot, arg_2_0.spin = 0, 0
	arg_2_0.held = false
end

local function var_0_20(arg_3_0)
	return arg_3_0.cx + arg_3_0.s * math.sin(arg_3_0.rot), arg_3_0.cy - arg_3_0.s * math.cos(arg_3_0.rot)
end

local function var_0_21(arg_4_0, arg_4_1, arg_4_2)
	local var_4_0 = arg_4_1 - arg_4_0.cx
	local var_4_1 = arg_4_2 - arg_4_0.cy
	local var_4_2 = math.cos(arg_4_0.rot)
	local var_4_3 = math.sin(arg_4_0.rot)

	return var_4_0 * var_4_2 + var_4_1 * var_4_3, -var_4_0 * var_4_3 + var_4_1 * var_4_2
end

function var_0_1.hit(arg_5_0, arg_5_1, arg_5_2)
	local var_5_0, var_5_1 = var_0_21(arg_5_0, arg_5_1, arg_5_2)

	return math.abs(var_5_0) <= arg_5_0.w / 2 and math.abs(var_5_1) <= arg_5_0.h / 2
end

function var_0_1.grab(arg_6_0, arg_6_1, arg_6_2)
	arg_6_0.held = true
	arg_6_0.gx, arg_6_0.gy = var_0_21(arg_6_0, arg_6_1, arg_6_2)

	local var_6_0 = arg_6_1 - arg_6_0.cx
	local var_6_1 = arg_6_2 - arg_6_0.cy

	arg_6_0.pinX, arg_6_0.pinY = arg_6_1, arg_6_2
	arg_6_0.pinVX, arg_6_0.pinVY = arg_6_0.vx - arg_6_0.spin * var_6_1, arg_6_0.vy + arg_6_0.spin * var_6_0
end

function var_0_1.release(arg_7_0)
	if not arg_7_0.held then
		return
	end

	arg_7_0.held = false

	local var_7_0 = math.sqrt(arg_7_0.vx * arg_7_0.vx + arg_7_0.vy * arg_7_0.vy)

	if var_7_0 > var_0_15 then
		arg_7_0.vx, arg_7_0.vy = arg_7_0.vx * var_0_15 / var_7_0, arg_7_0.vy * var_0_15 / var_7_0
	end
end

local function var_0_22(arg_8_0, arg_8_1, arg_8_2, arg_8_3, arg_8_4)
	local var_8_0 = arg_8_1 - arg_8_0.ax
	local var_8_1 = arg_8_2 - arg_8_0.ay
	local var_8_2 = math.sqrt(var_8_0 * var_8_0 + var_8_1 * var_8_1)

	if var_8_2 <= arg_8_0.len or var_8_2 < 1e-06 then
		return 0, 0
	end

	local var_8_3 = var_8_0 / var_8_2
	local var_8_4 = var_8_1 / var_8_2
	local var_8_5 = -var_0_5 * (var_8_2 - arg_8_0.len) - var_0_6 * (arg_8_3 * var_8_3 + arg_8_4 * var_8_4)

	if var_8_5 > 0 then
		return 0, 0
	end

	return var_8_5 * var_8_3, var_8_5 * var_8_4
end

local function var_0_23(arg_9_0)
	local var_9_0 = math.cos(arg_9_0.rot)
	local var_9_1 = math.sin(arg_9_0.rot)

	return -(arg_9_0.gx * var_9_0 - arg_9_0.gy * var_9_1), -(arg_9_0.gx * var_9_1 + arg_9_0.gy * var_9_0)
end

local function var_0_24(arg_10_0, arg_10_1, arg_10_2)
	local var_10_0 = var_0_0.lerp(arg_10_0.pinVX, (arg_10_1 - arg_10_0.pinX) / var_0_3, var_0_12)
	local var_10_1 = var_0_0.lerp(arg_10_0.pinVY, (arg_10_2 - arg_10_0.pinY) / var_0_3, var_0_12)
	local var_10_2 = (var_10_0 - arg_10_0.pinVX) / var_0_3
	local var_10_3 = (var_10_1 - arg_10_0.pinVY) / var_0_3
	local var_10_4 = math.sqrt(var_10_2 * var_10_2 + var_10_3 * var_10_3)

	if var_10_4 > var_0_13 then
		var_10_2, var_10_3 = var_10_2 / var_10_4 * var_0_13, var_10_3 / var_10_4 * var_0_13
	end

	return var_10_0, var_10_1, var_10_2, var_10_3
end

local function var_0_25(arg_11_0, arg_11_1, arg_11_2, arg_11_3, arg_11_4, arg_11_5, arg_11_6)
	local var_11_0 = arg_11_1 + arg_11_5 - arg_11_0.ax
	local var_11_1 = arg_11_2 + arg_11_6 - arg_11_0.ay
	local var_11_2 = math.sqrt(var_11_0 * var_11_0 + var_11_1 * var_11_1)
	local var_11_3 = arg_11_0.len + var_0_7

	if var_11_2 <= var_11_3 then
		return arg_11_1, arg_11_2, arg_11_3, arg_11_4
	end

	local var_11_4 = var_11_2 - var_11_3
	local var_11_5 = math.max(0, (arg_11_3 * var_11_0 + arg_11_4 * var_11_1) / var_11_2)

	return arg_11_1 - var_11_0 / var_11_2 * var_11_4, arg_11_2 - var_11_1 / var_11_2 * var_11_4, arg_11_3 - var_11_0 / var_11_2 * var_11_5, arg_11_4 - var_11_1 / var_11_2 * var_11_5
end

local function var_0_26(arg_12_0, arg_12_1, arg_12_2)
	local var_12_0, var_12_1, var_12_2, var_12_3 = var_0_24(arg_12_0, arg_12_1, arg_12_2)
	local var_12_4, var_12_5 = var_0_23(arg_12_0)
	local var_12_6 = math.sin(arg_12_0.rot)
	local var_12_7 = math.cos(arg_12_0.rot)
	local var_12_8 = var_12_4 + arg_12_0.s * var_12_6
	local var_12_9 = var_12_5 - arg_12_0.s * var_12_7
	local var_12_10
	local var_12_11
	local var_12_12, var_12_13, var_12_14, var_12_15 = var_0_25(arg_12_0, arg_12_1, arg_12_2, var_12_0, var_12_1, var_12_8, var_12_9)

	arg_12_0.pinX, arg_12_0.pinY, arg_12_0.pinVX, arg_12_0.pinVY = var_12_12, var_12_13, var_12_14, var_12_15

	local var_12_16, var_12_17 = var_0_22(arg_12_0, var_12_12 + var_12_8, var_12_13 + var_12_9, var_12_14 - arg_12_0.spin * var_12_9, var_12_15 + arg_12_0.spin * var_12_8)
	local var_12_18 = arg_12_0.inertia + var_12_4 * var_12_4 + var_12_5 * var_12_5
	local var_12_19 = (-(var_12_4 * var_12_3 - var_12_5 * var_12_2) * var_0_10 + var_12_4 * var_0_2 + (var_12_8 * var_12_17 - var_12_9 * var_12_16)) / var_12_18

	arg_12_0.spin = var_0_0.clamp((arg_12_0.spin + var_12_19 * var_0_3) * (1 - var_0_11 * var_0_3), -var_0_14, var_0_14)
	arg_12_0.rot = arg_12_0.rot + arg_12_0.spin * var_0_3

	local var_12_20, var_12_21 = var_0_23(arg_12_0)

	arg_12_0.cx, arg_12_0.cy = var_12_12 + var_12_20, var_12_13 + var_12_21
	arg_12_0.vx, arg_12_0.vy = var_12_14 - arg_12_0.spin * var_12_21, var_12_15 + arg_12_0.spin * var_12_20
end

local function var_0_27(arg_13_0)
	local var_13_0 = math.sin(arg_13_0.rot)
	local var_13_1 = math.cos(arg_13_0.rot)
	local var_13_2 = arg_13_0.s * var_13_0
	local var_13_3 = -arg_13_0.s * var_13_1
	local var_13_4, var_13_5 = var_0_22(arg_13_0, arg_13_0.cx + var_13_2, arg_13_0.cy + var_13_3, arg_13_0.vx - arg_13_0.spin * var_13_3, arg_13_0.vy + arg_13_0.spin * var_13_2)

	arg_13_0.vx = (arg_13_0.vx + var_13_4 * var_0_3) * (1 - var_0_8 * var_0_3)
	arg_13_0.vy = (arg_13_0.vy + (var_0_2 + var_13_5) * var_0_3) * (1 - var_0_8 * var_0_3)
	arg_13_0.spin = arg_13_0.spin + (var_13_2 * var_13_5 - var_13_3 * var_13_4) / arg_13_0.inertia * var_0_3
	arg_13_0.spin = var_0_0.clamp(arg_13_0.spin * (1 - var_0_9 * var_0_3), -var_0_14, var_0_14)
	arg_13_0.cx, arg_13_0.cy = arg_13_0.cx + arg_13_0.vx * var_0_3, arg_13_0.cy + arg_13_0.vy * var_0_3
	arg_13_0.rot = arg_13_0.rot + arg_13_0.spin * var_0_3
end

function var_0_1.update(arg_14_0, arg_14_1, arg_14_2, arg_14_3)
	arg_14_0.acc = math.min(arg_14_0.acc + (arg_14_1 or 0), var_0_4)

	while arg_14_0.acc >= var_0_3 do
		if arg_14_0.held then
			var_0_26(arg_14_0, arg_14_2, arg_14_3)
		else
			var_0_27(arg_14_0)
		end

		arg_14_0.acc = arg_14_0.acc - var_0_3
	end
end

function var_0_1.drawString(arg_15_0)
	local var_15_0 = arg_15_0.ax
	local var_15_1 = arg_15_0.ay
	local var_15_2, var_15_3 = var_0_20(arg_15_0)
	local var_15_4 = var_15_2 - var_15_0
	local var_15_5 = var_15_3 - var_15_1
	local var_15_6 = math.sqrt(var_15_4 * var_15_4 + var_15_5 * var_15_5)
	local var_15_7 = math.max(0, arg_15_0.len - var_15_6)
	local var_15_8 = (var_15_0 + var_15_2) / 2
	local var_15_9 = (var_15_1 + var_15_3) / 2 + var_15_7 * 0.6
	local var_15_10 = 0

	for iter_15_0 = 0, var_0_18 do
		local var_15_11 = iter_15_0 / var_0_18
		local var_15_12 = 1 - iter_15_0 / var_0_18

		var_0_19[var_15_10 + 1] = var_15_12 * var_15_12 * var_15_0 + 2 * var_15_12 * var_15_11 * var_15_8 + var_15_11 * var_15_11 * var_15_2
		var_0_19[var_15_10 + 2] = var_15_12 * var_15_12 * var_15_1 + 2 * var_15_12 * var_15_11 * var_15_9 + var_15_11 * var_15_11 * var_15_3
		var_15_10 = var_15_10 + 2
	end

	for iter_15_1 = #var_0_19, var_15_10 + 1, -1 do
		var_0_19[iter_15_1] = nil
	end

	var_0_0.setColor(var_0_16, 1)
	love.graphics.setLineWidth((arg_15_0.stringW or var_0_17) * var_0_0.clamp(arg_15_0.len / math.max(var_15_6, 1), 0.6, 1))
	love.graphics.setLineJoin("bevel")
	love.graphics.line(var_0_19)
	love.graphics.setLineJoin("miter")
	love.graphics.setLineWidth(1.6)
end

function var_0_1.drawBody(arg_16_0, arg_16_1)
	love.graphics.push()
	love.graphics.translate(arg_16_0.cx, arg_16_0.cy)
	love.graphics.rotate(arg_16_0.rot)
	love.graphics.translate(-arg_16_0.w / 2, -arg_16_0.s)
	arg_16_1()

	local var_16_0 = arg_16_0.knotR or 6

	if var_16_0 > 0 then
		var_0_0.setColor(var_0_16, 1)
		love.graphics.circle("fill", arg_16_0.w / 2, 0, var_16_0)
	end

	love.graphics.pop()
	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_1.draw(arg_17_0, arg_17_1)
	arg_17_0:drawString()
	arg_17_0:drawBody(arg_17_1)
end

return var_0_1
