local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("resources")
local var_0_3 = require("floatingtext")
local var_0_4 = require("state")
local var_0_5 = require("patternfill")
local var_0_6 = {}
local var_0_7 = 6
local var_0_8 = 22

var_0_6.TAB_H = var_0_8

local var_0_9 = 14
local var_0_10 = 709
local var_0_11 = 729
local var_0_12 = 0.32
local var_0_13 = 0.5
local var_0_14 = 0.07
local var_0_15 = 0.6
local var_0_16 = {}
local var_0_17 = {}

local function var_0_18(arg_1_0)
	local var_1_0 = var_0_17[arg_1_0]

	if not var_1_0 then
		var_1_0 = {
			counter = {
				startTime = 0,
				to = 0,
				from = 0
			},
			bounce = {
				startTime = -1,
				size = 0
			}
		}
		var_0_17[arg_1_0] = var_1_0
	end

	return var_1_0
end

local function var_0_19(arg_2_0, arg_2_1, arg_2_2)
	if arg_2_0.shown == nil then
		arg_2_0.shown, arg_2_0.to = arg_2_1, arg_2_1

		return
	end

	if arg_2_1 ~= arg_2_0.to then
		arg_2_0.from, arg_2_0.to, arg_2_0.startTime = arg_2_0.shown, arg_2_1, arg_2_2
	end

	if arg_2_0.shown == arg_2_0.to then
		return
	end

	local var_2_0 = (arg_2_2 - arg_2_0.startTime) / var_0_12

	if var_2_0 >= 1 then
		arg_2_0.shown = arg_2_0.to
	else
		arg_2_0.shown = var_0_0.lerp(arg_2_0.from, arg_2_0.to, var_0_0.easeOutCubic(var_2_0))
	end
end

local function var_0_20(arg_3_0, arg_3_1)
	local var_3_0 = arg_3_0 / math.max(1, arg_3_1)

	return math.min(1, 0.35 + 0.3 * math.log10(1 + 100 * var_3_0))
end

local function var_0_21(arg_4_0)
	return -math.min(1, 0.3 + arg_4_0 / 600)
end

local function var_0_22(arg_5_0, arg_5_1, arg_5_2)
	local var_5_0 = arg_5_0.lastCash

	arg_5_0.lastCash = arg_5_1

	if var_5_0 == nil or arg_5_1 == var_5_0 then
		return
	end

	if var_5_0 < arg_5_1 then
		arg_5_0.size = var_0_20(arg_5_1 - var_5_0, var_5_0)
	else
		arg_5_0.size = var_0_21(var_5_0 - arg_5_1)
	end

	arg_5_0.startTime = arg_5_2
end

local function var_0_23(arg_6_0, arg_6_1)
	if arg_6_0.startTime < 0 then
		return 0
	end

	local var_6_0 = (arg_6_1 - arg_6_0.startTime) / var_0_13

	if var_6_0 >= 1 then
		return 0
	end

	return arg_6_0.size * math.exp(-var_6_0 * 5) * math.cos(var_6_0 * math.pi * 3)
end

local function var_0_24(arg_7_0, arg_7_1, arg_7_2, arg_7_3, arg_7_4, arg_7_5, arg_7_6)
	var_0_0.setColor(var_0_0.INK_FILL, 0.95)
	love.graphics.rectangle("fill", arg_7_0, arg_7_1, arg_7_2, arg_7_3)
	var_0_5.draw(var_0_2.images.cashPattern, var_0_16, arg_7_6, arg_7_0 + var_0_7, arg_7_1 + var_0_7, arg_7_2 - var_0_7 * 2, arg_7_3 - var_0_7 * 2, 0.4, nil, arg_7_5)
	math.randomseed(var_0_10)
	var_0_0.setInk(arg_7_4)
	love.graphics.setLineWidth(2)
	var_0_1.sketchRect(arg_7_0, arg_7_1, arg_7_2, arg_7_3, 0.5, 2)
	love.graphics.setLineWidth(1.6)
end

local function var_0_25(arg_8_0, arg_8_1, arg_8_2, arg_8_3)
	local var_8_0 = var_0_2.fonts.small
	local var_8_1 = arg_8_2 - var_0_9 * 2
	local var_8_2 = arg_8_0 + var_0_9
	local var_8_3 = arg_8_1 - var_0_8 / 2

	var_0_0.setColor(var_0_0.INK_FILL, 1)
	love.graphics.rectangle("fill", var_8_2, var_8_3, var_8_1, var_0_8)
	math.randomseed(var_0_11)
	var_0_0.setInk(0.6)
	love.graphics.setLineWidth(1.8)
	var_0_1.sketchRect(var_8_2, var_8_3, var_8_1, var_0_8, 0.35, 2)
	love.graphics.setLineWidth(1.6)
	love.graphics.setFont(var_8_0)
	var_0_0.setInk(0.9)
	love.graphics.printf(require("i18n").t(arg_8_3), var_8_2, var_8_3 + (var_0_8 - var_8_0:getHeight()) / 2, var_8_1, "center")
end

local function var_0_26(arg_9_0, arg_9_1)
	return {
		var_0_0.lerp(arg_9_0[1], 1, arg_9_1),
		var_0_0.lerp(arg_9_0[2], 1, arg_9_1),
		var_0_0.lerp(arg_9_0[3], 1, arg_9_1)
	}
end

local function var_0_27(arg_10_0, arg_10_1, arg_10_2, arg_10_3, arg_10_4, arg_10_5, arg_10_6)
	local var_10_0 = arg_10_6 or var_0_0.GOLD
	local var_10_1 = 0

	if arg_10_5 > 0.01 and not arg_10_6 then
		var_10_1 = math.min(1, arg_10_5) * var_0_15
		var_10_0 = var_0_26(var_10_0, var_10_1)
	end

	var_0_3.drawMoney(math.floor(arg_10_0.shown + 0.5), var_0_2.fonts.med, arg_10_1 + arg_10_3 / 2, arg_10_2 + arg_10_4 / 2 + 4, var_10_0, 1, 0.9, var_10_1)
end

function var_0_6.draw(arg_11_0, arg_11_1, arg_11_2, arg_11_3, arg_11_4)
	arg_11_4 = arg_11_4 or {}

	local var_11_0 = love.timer.getTime()
	local var_11_1 = arg_11_4.track or "cash"
	local var_11_2 = var_0_18(var_11_1)
	local var_11_3 = arg_11_4.value or math.max(0, var_0_4.cash - math.max(0, arg_11_4.inFlight or 0))

	var_0_22(var_11_2.bounce, var_11_3, var_11_0)
	var_0_19(var_11_2.counter, var_11_3, var_11_0)

	local var_11_4 = var_0_23(var_11_2.bounce, var_11_0)
	local var_11_5 = math.abs(var_11_4) > 0.001
	local var_11_6 = var_11_2.bounce.size > 0 and var_11_4 > 0 and var_11_4 or 0

	if var_11_5 then
		local var_11_7 = arg_11_0 + arg_11_2 / 2
		local var_11_8 = arg_11_1 + arg_11_3 / 2
		local var_11_9 = 1 + var_11_4 * var_0_14

		love.graphics.push()
		love.graphics.translate(var_11_7, var_11_8)
		love.graphics.scale(var_11_9, var_11_9)
		love.graphics.translate(-var_11_7, -var_11_8)
	end

	var_0_24(arg_11_0, arg_11_1, arg_11_2, arg_11_3, 0.65 + var_11_6 * 0.3, var_11_5, var_11_1 == "cash" and "chip" or var_11_1)
	var_0_25(arg_11_0, arg_11_1, arg_11_2, arg_11_4.label or "common.cash")
	var_0_27(var_11_2.counter, arg_11_0, arg_11_1, arg_11_2, arg_11_3, var_11_6, arg_11_4.color)

	if var_11_5 then
		love.graphics.pop()
	end
end

return var_0_6
