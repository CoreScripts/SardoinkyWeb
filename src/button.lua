local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("resources")
local var_0_3 = require("patternfill")
local var_0_4 = require("utf8")
local var_0_5 = {}
local var_0_6 = 1200
local var_0_7 = 32
local var_0_8 = 1400
local var_0_9 = 75
local var_0_10 = 1800
local var_0_11 = 10
local var_0_12 = 0.03333333333333333
local var_0_13 = 0.008333333333333333
local var_0_14 = 1.6
local var_0_15 = 2.4
local var_0_16 = 6
local var_0_17 = 0.6
local var_0_18 = 1.8
local var_0_19 = 0.05
local var_0_20 = 3.4
local var_0_21 = 2.3
local var_0_22 = 10
local var_0_23 = 7
local var_0_24 = 36

var_0_5.HIT_PAD = 6

function var_0_5.new(arg_1_0, arg_1_1)
	return {
		pressed = false,
		hover = false,
		tilt = 0,
		tiltV = 0,
		pressV = 0,
		pressT = 0,
		hoverV = 0,
		hoverT = 0,
		label = arg_1_0,
		action = arg_1_1
	}
end

function var_0_5.hit(arg_2_0, arg_2_1, arg_2_2, arg_2_3, arg_2_4, arg_2_5)
	local var_2_0 = var_0_5.HIT_PAD

	return arg_2_0 >= arg_2_2 - var_2_0 and arg_2_0 <= arg_2_2 + arg_2_4 + var_2_0 and arg_2_1 >= arg_2_3 - var_2_0 and arg_2_1 <= arg_2_3 + arg_2_5 + var_2_0
end

local function var_0_25(arg_3_0)
	arg_3_0.hoverT = math.max(-0.5, math.min(2, arg_3_0.hoverT))
	arg_3_0.tilt = math.max(-0.5, math.min(0.5, arg_3_0.tilt))
end

local function var_0_26(arg_4_0)
	local var_4_0 = love.math.random() < 0.5 and -1 or 1

	arg_4_0.tiltV = arg_4_0.tiltV + var_4_0 * var_0_0.rand(var_0_14, var_0_15)
	arg_4_0.hoverV = arg_4_0.hoverV + var_0_16

	var_0_2.playSfx(var_0_2.sounds.btnHover, true)
end

local function var_0_27(arg_5_0, arg_5_1, arg_5_2)
	local var_5_0 = arg_5_0.hover

	arg_5_0.hover = arg_5_2

	if arg_5_2 and not var_5_0 then
		var_0_26(arg_5_0)
	end

	local var_5_1 = arg_5_2 and 1 or 0
	local var_5_2 = math.min(arg_5_1 or 0, var_0_12)

	while var_5_2 > 0 do
		local var_5_3 = math.min(var_0_13, var_5_2)

		var_5_2 = var_5_2 - var_5_3
		arg_5_0.hoverV = arg_5_0.hoverV + ((var_5_1 - arg_5_0.hoverT) * var_0_6 - arg_5_0.hoverV * var_0_7) * var_5_3
		arg_5_0.hoverT = arg_5_0.hoverT + arg_5_0.hoverV * var_5_3
		arg_5_0.tiltV = arg_5_0.tiltV + (-arg_5_0.tilt * var_0_10 - arg_5_0.tiltV * var_0_11) * var_5_3
		arg_5_0.tilt = arg_5_0.tilt + arg_5_0.tiltV * var_5_3
	end

	var_0_25(arg_5_0)
end

local function var_0_28(arg_6_0, arg_6_1, arg_6_2)
	local var_6_0 = math.min(arg_6_1 or 0, var_0_12)

	while var_6_0 > 0 do
		local var_6_1 = math.min(var_0_13, var_6_0)

		var_6_0 = var_6_0 - var_6_1
		arg_6_0.pressV = arg_6_0.pressV + ((arg_6_2 - arg_6_0.pressT) * var_0_8 - arg_6_0.pressV * var_0_9) * var_6_1
		arg_6_0.pressT = arg_6_0.pressT + arg_6_0.pressV * var_6_1
	end

	arg_6_0.pressT = math.max(-0.5, math.min(2, arg_6_0.pressT))
end

function var_0_5.update(arg_7_0, arg_7_1, arg_7_2, arg_7_3)
	var_0_27(arg_7_0, arg_7_1, arg_7_2)

	local var_7_0 = arg_7_0.pressed

	arg_7_0.pressed = arg_7_3 and arg_7_2

	if arg_7_0.pressed and not var_7_0 then
		var_0_2.playSfx(var_0_2.sounds.btnClick, true)
	end

	var_0_28(arg_7_0, arg_7_1, arg_7_3 and arg_7_2 and 1 or 0)
end

function var_0_5.newSpring()
	return {
		hover = false,
		tiltV = 0,
		tilt = 0,
		hoverV = 0,
		hoverT = 0
	}
end

function var_0_5.updateSpring(arg_9_0, arg_9_1, arg_9_2)
	var_0_27(arg_9_0, arg_9_1, arg_9_2)
end

function var_0_5.pushSpring(arg_10_0, arg_10_1, arg_10_2, arg_10_3, arg_10_4, arg_10_5)
	local var_10_0 = 1 + arg_10_0.hoverT * 0.08
	local var_10_1 = -arg_10_0.hoverT * 6
	local var_10_2 = arg_10_1 + arg_10_3 / 2
	local var_10_3 = arg_10_2 + arg_10_4 / 2

	love.graphics.push()
	love.graphics.translate(var_10_2, var_10_3 + var_10_1)
	love.graphics.rotate(arg_10_0.tilt + (arg_10_5 or 0))
	love.graphics.scale(var_10_0, var_10_0)
	love.graphics.translate(-var_10_2, -var_10_3)
end

function var_0_5.popSpring()
	love.graphics.pop()
end

function var_0_5.pushBannerSpring(arg_12_0, arg_12_1, arg_12_2)
	local var_12_0 = arg_12_0.hoverT
	local var_12_1 = arg_12_0.pressT
	local var_12_2 = 1 + var_12_0 * 0.04 - var_12_1 * 0.04
	local var_12_3 = -var_12_0 * 4 + var_12_1 * 1.5

	love.graphics.push()
	love.graphics.translate(arg_12_1 / 2, arg_12_2 / 2 + var_12_3)
	love.graphics.rotate(arg_12_0.tilt * 0.3)
	love.graphics.scale(var_12_2, var_12_2)
	love.graphics.translate(-arg_12_1 / 2, -arg_12_2 / 2)
end

local function var_0_29(arg_13_0)
	if arg_13_0.color then
		local var_13_0 = arg_13_0.hoverT * 0.1

		love.graphics.setColor(math.min(1, arg_13_0.color[1] + var_13_0), math.min(1, arg_13_0.color[2] + var_13_0), math.min(1, arg_13_0.color[3] + var_13_0), 1)
	else
		var_0_0.setInk(0.9 + arg_13_0.hoverT * 0.1)
	end
end

local function var_0_30(arg_14_0, arg_14_1, arg_14_2, arg_14_3, arg_14_4, arg_14_5)
	local var_14_0 = arg_14_1:getHeight()
	local var_14_1 = love.timer.getTime()
	local var_14_2 = arg_14_3 / 2
	local var_14_3 = (arg_14_2 - arg_14_1:getWidth(arg_14_0)) / 2
	local var_14_4 = arg_14_5 * 0.013
	local var_14_5 = 0

	for iter_14_0, iter_14_1 in var_0_4.codes(arg_14_0) do
		var_14_5 = var_14_5 + 1

		local var_14_6 = var_0_4.char(iter_14_1)
		local var_14_7 = arg_14_1:getWidth(var_14_6)

		if var_14_6 ~= " " then
			local var_14_8 = math.sin(var_14_1 * var_0_20 + var_14_5 * 0.85 + var_14_4) * var_0_18 * arg_14_4
			local var_14_9 = math.sin(var_14_1 * var_0_21 + var_14_5 * 0.55 + var_14_4) * var_0_19 * arg_14_4

			love.graphics.push()
			love.graphics.translate(var_14_3 + var_14_7 / 2, var_14_2 + var_14_8)
			love.graphics.rotate(var_14_9)
			love.graphics.print(var_14_6, -var_14_7 / 2, -var_14_0 / 2)
			love.graphics.pop()
		end

		var_14_3 = var_14_3 + var_14_7
	end
end

local function var_0_31(arg_15_0, arg_15_1, arg_15_2, arg_15_3)
	local var_15_0 = arg_15_0.font or var_0_2.fonts.med

	love.graphics.setFont(var_15_0)
	var_0_29(arg_15_0)

	if arg_15_0.hoverT < 0.01 then
		love.graphics.print(arg_15_0.label, (arg_15_1 - var_15_0:getWidth(arg_15_0.label)) / 2, arg_15_2 / 2 - var_15_0:getHeight() / 2)

		return
	end

	var_0_30(arg_15_0.label, var_15_0, arg_15_1, arg_15_2, arg_15_0.hoverT, arg_15_3)
end

local function var_0_32(arg_16_0, arg_16_1, arg_16_2)
	local var_16_0 = arg_16_2.tl or 0
	local var_16_1 = arg_16_2.tr or 0
	local var_16_2 = arg_16_2.br or 0
	local var_16_3 = arg_16_2.bl or 0
	local var_16_4 = {}

	local function var_16_5(arg_17_0, arg_17_1)
		var_16_4[#var_16_4 + 1] = arg_17_0
		var_16_4[#var_16_4 + 1] = arg_17_1
	end

	if var_16_0 > 0 then
		var_16_5(var_16_0, 0)
	else
		var_16_5(0, 0)
	end

	if var_16_1 > 0 then
		var_16_5(arg_16_0 - var_16_1, 0)
		var_16_5(arg_16_0, var_16_1)
	else
		var_16_5(arg_16_0, 0)
	end

	if var_16_2 > 0 then
		var_16_5(arg_16_0, arg_16_1 - var_16_2)
		var_16_5(arg_16_0 - var_16_2, arg_16_1)
	else
		var_16_5(arg_16_0, arg_16_1)
	end

	if var_16_3 > 0 then
		var_16_5(var_16_3, arg_16_1)
		var_16_5(0, arg_16_1 - var_16_3)
	else
		var_16_5(0, arg_16_1)
	end

	if var_16_0 > 0 then
		var_16_5(0, var_16_0)
	end

	return var_16_4
end

local var_0_33 = {}

local function var_0_34(arg_18_0, arg_18_1, arg_18_2, arg_18_3, arg_18_4, arg_18_5)
	local var_18_0 = 0

	var_0_33[1], var_0_33[2] = arg_18_2(arg_18_0)

	local var_18_1 = 2

	if arg_18_0 < arg_18_3 and arg_18_3 < arg_18_1 then
		var_0_33[var_18_1 + 1], var_0_33[var_18_1 + 2] = arg_18_2(arg_18_3)
		var_18_1 = var_18_1 + 2
	end

	if arg_18_0 < arg_18_4 and arg_18_4 < arg_18_1 then
		var_0_33[var_18_1 + 1], var_0_33[var_18_1 + 2] = arg_18_2(arg_18_4)
		var_18_1 = var_18_1 + 2
	end

	if arg_18_0 < arg_18_5 and arg_18_5 < arg_18_1 then
		var_0_33[var_18_1 + 1], var_0_33[var_18_1 + 2] = arg_18_2(arg_18_5)
		var_18_1 = var_18_1 + 2
	end

	var_0_33[var_18_1 + 1], var_0_33[var_18_1 + 2] = arg_18_2(arg_18_1)

	local var_18_2 = var_18_1 + 2

	for iter_18_0 = #var_0_33, var_18_2 + 1, -1 do
		var_0_33[iter_18_0] = nil
	end

	love.graphics.line(var_0_33)
end

local function var_0_35(arg_19_0, arg_19_1)
	local var_19_0 = 2 * (arg_19_0 + arg_19_1)
	local var_19_1 = var_0_22 + var_0_23
	local var_19_2 = arg_19_0
	local var_19_3 = arg_19_0 + arg_19_1
	local var_19_4 = 2 * arg_19_0 + arg_19_1

	local function var_19_5(arg_20_0)
		if arg_20_0 < var_19_2 then
			return arg_20_0, 0
		end

		if arg_20_0 < var_19_3 then
			return arg_19_0, arg_20_0 - var_19_2
		end

		if arg_20_0 < var_19_4 then
			return arg_19_0 - (arg_20_0 - var_19_3), arg_19_1
		end

		return 0, arg_19_1 - (arg_20_0 - var_19_4)
	end

	var_0_0.setColor(var_0_0.GOLD, 1)
	love.graphics.setLineWidth(3)

	local var_19_6 = love.timer.getTime() * var_0_24 % var_19_1 - var_19_1

	while var_19_6 < var_19_0 do
		local var_19_7 = math.max(0, var_19_6)
		local var_19_8 = math.min(var_19_0 - 1e-06, var_19_6 + var_0_22)

		if var_19_7 < var_19_8 then
			var_0_34(var_19_7, var_19_8, var_19_5, var_19_2, var_19_3, var_19_4)
		end

		var_19_6 = var_19_6 + var_19_1
	end
end

function var_0_5.drawToggleTip(arg_21_0, arg_21_1, arg_21_2, arg_21_3, arg_21_4, arg_21_5)
	local var_21_0 = var_0_2.fonts
	local var_21_1 = var_21_0.tiny:getHeight()
	local var_21_2 = var_21_0.small:getWidth(arg_21_0)

	for iter_21_0, iter_21_1 in ipairs(arg_21_2) do
		var_21_2 = math.max(var_21_2, var_21_0.tiny:getWidth(iter_21_1[1]))
	end

	local var_21_3 = var_21_2 + 20
	local var_21_4 = var_21_0.small:getHeight() + var_21_1 * #arg_21_2 + 10
	local var_21_5, var_21_6 = arg_21_5(var_21_3, var_21_4)
	local var_21_7, var_21_8 = math.floor(var_21_5), math.floor(var_21_6)

	var_0_0.setColor(var_0_0.INK_FILL, 0.96 * arg_21_3)
	love.graphics.rectangle("fill", var_21_7, var_21_8, var_21_3, var_21_4)
	math.randomseed(arg_21_4)
	var_0_0.setInk(0.6 * arg_21_3)
	love.graphics.setLineWidth(1.5)
	var_0_1.sketchRect(var_21_7, var_21_8, var_21_3, var_21_4, 0.35, 1)
	love.graphics.setLineWidth(1.6)
	love.graphics.setFont(var_21_0.small)

	if arg_21_1 then
		var_0_0.setColor(var_0_0.GOOD, arg_21_3)
	else
		var_0_0.setInk(0.7 * arg_21_3)
	end

	love.graphics.printf(arg_21_0, var_21_7, var_21_8 + 4, var_21_3, "center")
	love.graphics.setFont(var_21_0.tiny)

	local var_21_9 = var_21_8 + 4 + var_21_0.small:getHeight()

	for iter_21_2, iter_21_3 in ipairs(arg_21_2) do
		var_0_0.setInk(iter_21_3[2] * arg_21_3)
		love.graphics.printf(iter_21_3[1], var_21_7, var_21_9, var_21_3, "center")

		var_21_9 = var_21_9 + var_21_1
	end

	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_5.drawMarching(arg_22_0, arg_22_1, arg_22_2, arg_22_3)
	love.graphics.push()
	love.graphics.translate(arg_22_0, arg_22_1)
	var_0_35(arg_22_2, arg_22_3)
	love.graphics.pop()
	love.graphics.setLineWidth(1.6)
end

local function var_0_36(arg_23_0, arg_23_1, arg_23_2)
	if not arg_23_0.chamfer then
		return nil
	end

	if not arg_23_0._poly or arg_23_0._polyW ~= arg_23_1 or arg_23_0._polyH ~= arg_23_2 then
		arg_23_0._poly, arg_23_0._polyW, arg_23_0._polyH = var_0_32(arg_23_1, arg_23_2, arg_23_0.chamfer), arg_23_1, arg_23_2
	end

	return arg_23_0._poly
end

local function var_0_37(arg_24_0, arg_24_1, arg_24_2, arg_24_3)
	local var_24_0 = arg_24_0.fill or var_0_0.INK_FILL
	local var_24_1 = arg_24_0.hoverT * 0.08

	love.graphics.setColor(var_24_0[1] + var_24_1, var_24_0[2] + var_24_1, var_24_0[3] + var_24_1, 1)

	if arg_24_3 then
		love.graphics.polygon("fill", arg_24_3)
	else
		love.graphics.rectangle("fill", 0, 0, arg_24_1, arg_24_2, 6, 6)
	end
end

local function var_0_38(arg_25_0, arg_25_1, arg_25_2)
	local var_25_0, var_25_1 = arg_25_0.image:getDimensions()
	local var_25_2 = math.max(arg_25_1 / var_25_0, arg_25_2 / var_25_1)
	local var_25_3 = arg_25_1 / var_25_2
	local var_25_4 = arg_25_2 / var_25_2

	if not arg_25_0._imgQuad then
		arg_25_0._imgQuad = love.graphics.newQuad(0, 0, 1, 1, var_25_0, var_25_1)
	end

	arg_25_0._imgQuad:setViewport((var_25_0 - var_25_3) / 2, (var_25_1 - var_25_4) / 2, var_25_3, var_25_4, var_25_0, var_25_1)

	local var_25_5 = math.max(0, math.min(1, arg_25_0.hoverT))
	local var_25_6 = var_0_17 + (1 - var_0_17) * var_25_5

	love.graphics.setColor(var_25_6, var_25_6, var_25_6, 1)
	love.graphics.draw(arg_25_0.image, arg_25_0._imgQuad, 0, 0, 0, var_25_2, var_25_2)
end

local function var_0_39(arg_26_0, arg_26_1, arg_26_2, arg_26_3, arg_26_4)
	math.randomseed(arg_26_4)
	var_0_0.setInk(0.65 + arg_26_0.hoverT * 0.33)
	love.graphics.setLineWidth(2 + arg_26_0.hoverT * 0.6)

	if arg_26_3 then
		for iter_26_0 = 1, 2 do
			for iter_26_1 = 1, #arg_26_3 - 2, 2 do
				var_0_1.roughLine(arg_26_3[iter_26_1], arg_26_3[iter_26_1 + 1], arg_26_3[iter_26_1 + 2], arg_26_3[iter_26_1 + 3], 0.5)
			end

			var_0_1.roughLine(arg_26_3[#arg_26_3 - 1], arg_26_3[#arg_26_3], arg_26_3[1], arg_26_3[2], 0.5)
		end
	elseif arg_26_0.marching then
		var_0_35(arg_26_1, arg_26_2)
	else
		var_0_1.sketchRect(0, 0, arg_26_1, arg_26_2, 0.5, 2)
	end

	love.graphics.setLineWidth(1.6)
end

function var_0_5.draw(arg_27_0, arg_27_1, arg_27_2, arg_27_3, arg_27_4, arg_27_5)
	local var_27_0 = 1 + arg_27_0.hoverT * 0.08 - arg_27_0.pressT * 0.07
	local var_27_1 = -arg_27_0.hoverT * 6 + arg_27_0.pressT * 2

	love.graphics.push()
	love.graphics.translate(arg_27_1 + arg_27_3 / 2, arg_27_2 + arg_27_4 / 2 + var_27_1)
	love.graphics.rotate(arg_27_0.tilt)
	love.graphics.scale(var_27_0, var_27_0)
	love.graphics.translate(-arg_27_3 / 2, -arg_27_4 / 2)

	local var_27_2 = var_0_36(arg_27_0, arg_27_3, arg_27_4)

	var_0_37(arg_27_0, arg_27_3, arg_27_4, var_27_2)

	if arg_27_0.image then
		var_0_38(arg_27_0, arg_27_3, arg_27_4)
	end

	if arg_27_0.pattern then
		var_0_3.draw(arg_27_0.pattern, arg_27_0, "_patQuad", 4, 4, arg_27_3 - 8, arg_27_4 - 8, 0.4, nil, true)
	end

	var_0_39(arg_27_0, arg_27_3, arg_27_4, var_27_2, arg_27_5)
	var_0_31(arg_27_0, arg_27_3, arg_27_4, arg_27_5)
	love.graphics.pop()
end

return var_0_5
