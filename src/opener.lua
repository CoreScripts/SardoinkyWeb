local var_0_0 = require("resources")
local var_0_1 = require("tin")
local var_0_2 = require("util")
local var_0_3 = require("sketch")
local var_0_4 = {}
local var_0_5 = 0.35
local var_0_6 = 0.66
local var_0_7 = 0.66
local var_0_8 = 0.6
local var_0_9 = 0.5
local var_0_10 = 0.74
local var_0_11 = 0.5
local var_0_12 = 0.425
local var_0_13 = 0.42
local var_0_14 = 0.34
local var_0_15 = 1
local var_0_16 = 4
local var_0_17 = 12
local var_0_18 = 20
local var_0_19 = 0.6
local var_0_20 = 0.12
local var_0_21 = 6
local var_0_22 = 0.35
local var_0_23 = 0.7
local var_0_24 = 0.9
local var_0_25 = 5
local var_0_26 = 0.45
local var_0_27 = 5
local var_0_28 = 9
local var_0_29 = 0.28
local var_0_30 = 4471
local var_0_31 = 4472
local var_0_32 = 0
local var_0_33 = 0
local var_0_34 = 220
local var_0_35 = 0
local var_0_36 = 1
local var_0_37 = false
local var_0_38 = 1
local var_0_39 = 0
local var_0_40
local var_0_41
local var_0_42 = {}

function var_0_4.capacity()
	return require("upgrades").openerCapacity()
end

function var_0_4.heldCount()
	return (var_0_41 and 1 or 0) + #var_0_42
end

function var_0_4.full()
	return var_0_4.heldCount() >= var_0_4.capacity()
end

local function var_0_43(arg_4_0)
	local var_4_0 = var_0_0.images.canOpener

	return var_0_32 + (arg_4_0 % 2 == 0 and 3 or -2), var_0_33 + (var_0_10 - 0.5) * var_4_0:getHeight() * var_0_36 + math.min(arg_4_0, 6) * var_0_25
end

function var_0_4.configure(arg_5_0, arg_5_1, arg_5_2, arg_5_3)
	var_0_32, var_0_33, var_0_34, var_0_35 = arg_5_0, arg_5_1, arg_5_2, arg_5_3 or 0

	local var_5_0 = var_0_0.images.canOpener

	var_0_36 = var_0_34 / math.max(var_5_0:getDimensions())
end

local function var_0_44(arg_6_0, arg_6_1, arg_6_2)
	local var_6_0, var_6_1 = var_0_0.images.canOpener:getDimensions()
	local var_6_2 = (arg_6_0 - 0.5) * var_6_0 * var_0_36
	local var_6_3 = (arg_6_1 - 0.5) * var_6_1 * var_0_36
	local var_6_4 = math.cos(arg_6_2)
	local var_6_5 = math.sin(arg_6_2)

	return var_0_32 + var_6_2 * var_6_4 - var_6_3 * var_6_5, var_0_33 + var_6_2 * var_6_5 + var_6_3 * var_6_4
end

local function var_0_45(arg_7_0, arg_7_1)
	local var_7_0 = var_0_34 / 2

	return arg_7_0 >= var_0_32 - var_7_0 and arg_7_0 <= var_0_32 + var_7_0 and arg_7_1 >= var_0_33 - var_7_0 and arg_7_1 <= var_0_33 + var_7_0
end

local function var_0_46(arg_8_0, arg_8_1)
	local var_8_0, var_8_1 = var_0_44(var_0_9, var_0_10, var_0_35 + var_0_39)
	local var_8_2 = (arg_8_0 - var_8_0) / (var_0_34 * var_0_13)
	local var_8_3 = (arg_8_1 - var_8_1) / (var_0_34 * var_0_14)

	return var_8_2 * var_8_2 + var_8_3 * var_8_3 <= 1
end

function var_0_4.dropPoint(arg_9_0, arg_9_1, arg_9_2, arg_9_3)
	if var_0_46(arg_9_0, arg_9_1) then
		return arg_9_0, arg_9_1
	end

	if arg_9_2 and var_0_46(arg_9_2, arg_9_3) then
		return arg_9_2, arg_9_3
	end

	return nil
end

function var_0_4.target()
	return var_0_32, var_0_33, var_0_34
end

local function var_0_47(arg_11_0, arg_11_1)
	return arg_11_0 and arg_11_0.primed and 1 or var_0_2.clamp((arg_11_0 and arg_11_0.primeProgress or 0) / math.max(1, arg_11_1), 0, 1)
end

local function var_0_48(arg_12_0, arg_12_1)
	local var_12_0 = arg_12_0.key and arg_12_0.key.clicksToPrime or require("cases").clicksFor(arg_12_0.case)
	local var_12_1 = require("upgrades").openerSpeedMult()
	local var_12_2 = math.min(var_0_18, var_0_15 + var_0_16 * math.log(1 + var_12_0 / var_0_17)) * var_12_1
	local var_12_3 = math.max(0, math.min(var_0_47(arg_12_0.key, var_12_0) * var_12_2, var_12_2 - var_0_19))

	var_0_41 = {
		tickSpin = 0,
		feedT = 0,
		spin = 0,
		done = false,
		can = arg_12_0,
		t = var_12_3,
		duration = var_12_2,
		clicks = var_12_0
	}

	if not arg_12_1 then
		var_0_0.playSfx(var_0_0.sounds.tinSeat, true)
	end
end

local function var_0_49(arg_13_0, arg_13_1, arg_13_2)
	local var_13_0 = var_0_45(arg_13_1, arg_13_2)

	if var_13_0 and not var_0_37 then
		var_0_38 = -var_0_38
	end

	var_0_37 = var_13_0

	local var_13_1 = var_0_37 and var_0_38 * var_0_20 or 0

	var_0_39 = var_0_2.approach(var_0_39, var_13_1, 10, arg_13_0)
end

local function var_0_50()
	local var_14_0 = math.min(1, var_0_41.t / var_0_41.duration)
	local var_14_1 = 0.95 + love.math.random() * 0.1

	var_0_0.playVoice(var_0_0.sounds.dragClick, (0.75 + var_14_0 * 0.35) * var_14_1, var_0_23)
end

local function var_0_51(arg_15_0)
	if not var_0_41 or var_0_41.done then
		return
	end

	var_0_41.t = var_0_41.t + arg_15_0
	var_0_41.spin = var_0_41.spin + arg_15_0 * var_0_21
	var_0_41.feedT = math.min(1, var_0_41.feedT + arg_15_0 / var_0_22)
	var_0_41.tickSpin = var_0_41.tickSpin + arg_15_0 * var_0_21

	if var_0_41.feedT >= 1 and var_0_41.tickSpin >= var_0_24 then
		var_0_41.tickSpin = var_0_41.tickSpin - var_0_24

		var_0_50()
	end

	if var_0_41.t >= var_0_41.duration then
		var_0_41.done = true
	end
end

local function var_0_52(arg_16_0)
	for iter_16_0, iter_16_1 in ipairs(var_0_42) do
		local var_16_0, var_16_1 = var_0_43(iter_16_0)

		iter_16_1.x = var_0_2.approach(iter_16_1.x, var_16_0, 9, arg_16_0)
		iter_16_1.y = var_0_2.approach(iter_16_1.y, var_16_1, 9, arg_16_0)

		local var_16_2 = iter_16_0 % 2 == 0 and 0.07 or -0.07

		iter_16_1.rotation = var_0_2.approach(iter_16_1.rotation or 0, var_16_2, 9, arg_16_0)
	end
end

local function var_0_53()
	local var_17_0 = var_0_41.can
	local var_17_1, var_17_2 = var_0_44(var_0_9, var_0_10, var_0_35 + var_0_39)
	local var_17_3 = 1 - (1 - var_0_41.feedT)^2

	var_17_0.x = var_17_1 + ((var_0_41.done or var_0_41.feedT < 1) and 0 or math.sin(var_0_41.t * 26) * 1.2)
	var_17_0.y = var_17_2 + (1 - var_17_3) * 46
	var_17_0.rotation = 0
end

function var_0_4.update(arg_18_0, arg_18_1, arg_18_2)
	var_0_49(arg_18_0, arg_18_1, arg_18_2)
	var_0_51(arg_18_0)

	if not var_0_41 and var_0_42[1] then
		var_0_48(table.remove(var_0_42, 1))
	end

	var_0_52(arg_18_0)

	if var_0_41 then
		var_0_53()
	end
end

function var_0_4.feed(arg_19_0)
	if var_0_4.full() then
		return false
	end

	if var_0_41 then
		var_0_42[#var_0_42 + 1] = arg_19_0

		var_0_0.playSfx(var_0_0.sounds.tinSeat, true)

		return true
	end

	var_0_48(arg_19_0)

	return true
end

function var_0_4.restore(arg_20_0)
	if var_0_4.full() then
		return false
	end

	if var_0_41 then
		var_0_42[#var_0_42 + 1] = arg_20_0
	else
		var_0_48(arg_20_0, true)
	end

	return true
end

function var_0_4.takeFinished()
	if not var_0_41 or not var_0_41.done then
		return nil
	end

	local var_21_0 = var_0_41.can
	local var_21_1, var_21_2 = var_0_44(var_0_9, var_0_10, var_0_35 + var_0_39)

	var_0_41 = nil

	return var_21_0, var_21_1, var_21_2
end

function var_0_4.heldEntries()
	local var_22_0 = {}

	if var_0_41 then
		var_22_0[#var_22_0 + 1] = var_0_41.can
	end

	for iter_22_0, iter_22_1 in ipairs(var_0_42) do
		var_22_0[#var_22_0 + 1] = iter_22_1
	end

	return var_22_0
end

function var_0_4.reset()
	var_0_41 = nil
	var_0_42 = {}
	var_0_37, var_0_39, var_0_38 = false, 0, 1
	var_0_40 = nil
end

function var_0_4.reject()
	var_0_40 = love.timer.getTime()
end

local function var_0_54()
	local var_25_0 = var_0_40 and love.timer.getTime() - var_0_40 or var_0_26

	if var_25_0 >= var_0_26 then
		return 0, 0, 0, 0
	end

	local var_25_1 = math.exp(-var_25_0 * 8) * (1 - var_25_0 / var_0_26)

	return math.sin(var_25_0 * 70) * 7 * var_25_1, math.cos(var_25_0 * 90) * 3 * var_25_1, math.sin(var_25_0 * 55) * 0.08 * var_25_1, -0.7 * var_25_1
end

local function var_0_55(arg_26_0, arg_26_1, arg_26_2, arg_26_3, arg_26_4)
	local var_26_0, var_26_1 = var_0_44(arg_26_1, arg_26_2, arg_26_3)
	local var_26_2, var_26_3 = arg_26_0:getDimensions()

	love.graphics.draw(arg_26_0, var_26_0, var_26_1, arg_26_3 + arg_26_4, var_0_36, var_0_36, var_26_2 / 2, var_26_3 / 2)
end

local function var_0_56(arg_27_0, arg_27_1)
	local var_27_0 = var_0_0.images
	local var_27_1 = require("badgebuffs").look("golden_opener")

	var_0_55(var_27_1 and var_27_0.goldenOpenerCogLeft or var_27_0.canOpenerCogLeft, var_0_5, var_0_6, arg_27_0, arg_27_1)
	var_0_55(var_27_1 and var_27_0.goldenOpenerCogRight or var_27_0.canOpenerCogRight, var_0_7, var_0_8, arg_27_0, -arg_27_1 * 1.3)

	local var_27_2 = var_27_1 and var_27_0.goldenOpener or var_27_0.canOpener

	love.graphics.draw(var_27_2, var_0_32, var_0_33, arg_27_0, var_0_36, var_0_36, var_27_2:getWidth() / 2, var_27_2:getHeight() / 2)

	local var_27_3 = var_27_1 and var_27_0.goldenOpenerHandle or var_27_0.canOpenerHandle
	local var_27_4, var_27_5 = var_0_44(var_0_11, var_0_12, arg_27_0)

	love.graphics.draw(var_27_3, var_27_4, var_27_5, arg_27_0 - arg_27_1, var_0_36, var_0_36, var_27_3:getWidth() * var_0_11, var_27_3:getHeight() * var_0_12)
end

local function var_0_57(arg_28_0, arg_28_1, arg_28_2, arg_28_3)
	love.graphics.push()
	love.graphics.translate(var_0_27 + arg_28_0, var_0_28 + arg_28_1)
	love.graphics.setColor(0, 0, 0, var_0_29)
	var_0_56(arg_28_2, arg_28_3)
	love.graphics.pop()
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_58()
	for iter_29_0 = #var_0_42, 1, -1 do
		local var_29_0 = var_0_42[iter_29_0]

		var_0_1.drawShadow(var_29_0, 4, 7, 0.22)
		var_0_1.draw(var_29_0, var_29_0.key, 0, 0)
	end

	love.graphics.setColor(1, 1, 1, 1)

	if var_0_41 then
		local var_29_1 = var_0_41.can

		var_0_1.draw(var_29_1, var_29_1.key, 0, 0)
		love.graphics.setColor(1, 1, 1, 1)
	end
end

local function var_0_59(arg_30_0)
	local var_30_0 = ("%d/%d"):format(arg_30_0, var_0_4.capacity())
	local var_30_1 = var_0_0.fonts.small
	local var_30_2 = var_30_1:getWidth(var_30_0) + 14
	local var_30_3 = var_30_1:getHeight() + 8
	local var_30_4 = math.floor(var_0_32 - var_0_34 * 0.33 - var_30_2)
	local var_30_5 = math.floor(var_0_33 - var_30_3 / 2) - 10

	var_0_2.setColor(var_0_2.INK_FILL, 0.95)
	love.graphics.rectangle("fill", var_30_4, var_30_5, var_30_2, var_30_3)
	math.randomseed(var_0_30)
	var_0_2.setInk(0.6)
	love.graphics.setLineWidth(1.5)
	var_0_3.sketchRect(var_30_4, var_30_5, var_30_2, var_30_3, 0.35, 1)
	love.graphics.setLineWidth(1.6)
	love.graphics.setFont(var_30_1)

	if var_0_4.full() then
		var_0_2.setColor(var_0_2.BAD, 1)
	else
		var_0_2.setInk(0.9)
	end

	love.graphics.printf(var_30_0, var_30_4, var_30_5 + (var_30_3 - var_30_1:getHeight()) / 2, var_30_2, "center")

	return var_30_4, var_30_5, var_30_2, var_30_3
end

local function var_0_60(arg_31_0, arg_31_1, arg_31_2, arg_31_3, arg_31_4)
	local var_31_0 = (arg_31_2 - 4) * arg_31_4
	local var_31_1 = var_0_41.can.case

	var_0_2.setColor(var_31_1 and var_31_1.barColor or var_0_2.GOOD, 0.97)
	love.graphics.rectangle("fill", arg_31_0 + 2, arg_31_1 + 2, var_31_0, arg_31_3 - 4)

	local var_31_2 = math.min(3, var_31_0)

	love.graphics.setColor(1, 1, 1, 0.45)
	love.graphics.rectangle("fill", arg_31_0 + 2 + var_31_0 - var_31_2, arg_31_1 + 2, var_31_2, arg_31_3 - 4)
end

local function var_0_61(arg_32_0, arg_32_1, arg_32_2, arg_32_3)
	local var_32_0 = var_0_0.fonts.small
	local var_32_1 = 1 - var_0_2.clamp(var_0_41.t / var_0_41.duration, 0, 1)
	local var_32_2 = var_0_41.clicks
	local var_32_3 = math.ceil(var_32_2 * var_32_1 - 1e-06) .. " / " .. var_32_2
	local var_32_4 = math.max(arg_32_2, var_32_0:getWidth(var_32_3) + 16, 64)
	local var_32_5 = var_32_0:getHeight() + 4
	local var_32_6 = math.floor(arg_32_0 + arg_32_2 / 2 - var_32_4 / 2)
	local var_32_7 = arg_32_1 + arg_32_3 + 4

	var_0_2.setColor(var_0_2.INK_FILL, 0.92)
	love.graphics.rectangle("fill", var_32_6, var_32_7, var_32_4, var_32_5)

	if var_32_1 > 0.001 then
		var_0_60(var_32_6, var_32_7, var_32_4, var_32_5, var_32_1)
	end

	math.randomseed(var_0_31)
	var_0_2.setInk(0.7)
	love.graphics.setLineWidth(1.5)
	var_0_3.sketchRect(var_32_6, var_32_7, var_32_4, var_32_5, 0.4, 2)
	love.graphics.setLineWidth(1.6)

	local var_32_8 = var_32_7 + (var_32_5 - var_32_0:getHeight()) / 2

	love.graphics.setColor(0, 0, 0, 0.55)
	love.graphics.printf(var_32_3, var_32_6 + 1, var_32_8 + 1, var_32_4, "center")
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.printf(var_32_3, var_32_6, var_32_8, var_32_4, "center")
end

function var_0_4.draw()
	local var_33_0, var_33_1, var_33_2, var_33_3 = var_0_54()
	local var_33_4 = var_0_35 + var_0_39 + var_33_2
	local var_33_5 = (var_0_41 and var_0_41.spin or 0) + var_33_3

	var_0_57(var_33_0, var_33_1, var_33_4, var_33_5)
	var_0_58()
	love.graphics.push()
	love.graphics.translate(var_33_0, var_33_1)
	var_0_56(var_33_4, var_33_5)
	love.graphics.pop()

	local var_33_6 = var_0_4.heldCount()

	if var_33_6 > 0 or var_0_37 then
		local var_33_7, var_33_8, var_33_9, var_33_10 = var_0_59(var_33_6)

		if var_0_41 then
			var_0_61(var_33_7, var_33_8, var_33_9, var_33_10)
		end

		love.graphics.setColor(1, 1, 1, 1)
	end
end

return var_0_4
