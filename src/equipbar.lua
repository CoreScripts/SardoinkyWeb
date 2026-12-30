local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("button")
local var_0_3 = require("deco")
local var_0_4 = require("i18n").t
local var_0_5 = {}

var_0_5.H = 74
var_0_5.GAP = 16
var_0_5.BADGE = 54

local var_0_6 = 18
local var_0_7 = 20
local var_0_8 = 31
local var_0_9 = 76
local var_0_10 = {
	TILT = 7,
	DENY = 0.45,
	BACK = 2.6,
	REVEAL = 0.4,
	FLY = 0.24,
	STEP = 0.07,
	POP = 0.3
}
local var_0_11 = {
	0,
	0,
	0,
	var_0_5.H
}
local var_0_12 = 0
local var_0_13 = 0
local var_0_14 = {}
local var_0_15
local var_0_16 = {}
local var_0_17 = {}
local var_0_18 = {}
local var_0_19 = var_0_2.newSpring()

local function var_0_20()
	local var_1_0 = var_0_1.fonts

	return math.max(var_1_0.body:getWidth(var_0_4("achievements_ui.equipped")), var_1_0.small:getWidth("0 / 0"))
end

function var_0_5.width()
	return var_0_6 + var_0_20() + var_0_7 + (var_0_3.SLOTS - 1) * var_0_9 + 2 * var_0_8 + var_0_6
end

function var_0_5.layout(arg_3_0, arg_3_1)
	local var_3_0 = var_0_5.width()

	var_0_11[1], var_0_11[2], var_0_11[3], var_0_11[4] = math.floor(arg_3_0 - var_3_0 / 2), arg_3_1, var_3_0, var_0_5.H
end

function var_0_5.rect()
	return var_0_11[1], var_0_11[2], var_0_11[3], var_0_11[4]
end

function var_0_5.slotCenter(arg_5_0)
	return var_0_11[1] + var_0_6 + var_0_20() + var_0_7 + var_0_8 + (arg_5_0 - 1) * var_0_9, var_0_11[2] + var_0_5.H / 2
end

local function var_0_21(arg_6_0)
	return var_0_0.clamp((var_0_12 - var_0_13 - (arg_6_0 - 1) * var_0_10.STEP) / var_0_10.REVEAL, 0, 1)
end

function var_0_5.revealed(arg_7_0)
	return var_0_21(arg_7_0) >= 0.6
end

function var_0_5.slotAt(arg_8_0, arg_8_1)
	for iter_8_0 = 1, var_0_3.SLOTS do
		if var_0_21(iter_8_0) >= 0.6 then
			local var_8_0, var_8_1 = var_0_5.slotCenter(iter_8_0)
			local var_8_2 = arg_8_0 - var_8_0
			local var_8_3 = arg_8_1 - var_8_1

			if var_8_2 * var_8_2 + var_8_3 * var_8_3 <= (var_0_8 + 3)^2 then
				return iter_8_0
			end
		end
	end
end

function var_0_5.nearestSlot(arg_9_0)
	local var_9_0 = 1
	local var_9_1

	for iter_9_0 = 1, var_0_3.SLOTS do
		local var_9_2 = math.abs(var_0_5.slotCenter(iter_9_0) - arg_9_0)

		if not var_9_1 or var_9_2 < var_9_1 then
			var_9_0, var_9_1 = iter_9_0, var_9_2
		end
	end

	return var_9_0
end

function var_0_5.sound(arg_10_0)
	if arg_10_0 then
		var_0_1.playVoice(var_0_1.sounds.sweetSpot, 1.3, 0.6)
	else
		var_0_1.playSfx(var_0_1.sounds.btnClick, true)
	end
end

function var_0_5.deny()
	var_0_15 = var_0_12

	var_0_1.playSfx(var_0_1.sounds.tabFail, true)
end

function var_0_5.fly(arg_12_0, arg_12_1, arg_12_2, arg_12_3, arg_12_4, arg_12_5, arg_12_6, arg_12_7, arg_12_8)
	for iter_12_0 = #var_0_16, 1, -1 do
		if var_0_16[iter_12_0].id == arg_12_0 then
			local var_12_0 = table.remove(var_0_16, iter_12_0)

			if var_12_0.slot then
				var_0_17[var_12_0.slot] = nil
			end
		end
	end

	var_0_18[arg_12_0] = not arg_12_7 or nil

	if arg_12_7 then
		var_0_17[arg_12_7] = true
	end

	table.insert(var_0_16, {
		t = 0,
		id = arg_12_0,
		slot = arg_12_7,
		onLand = arg_12_8,
		x0 = arg_12_1,
		y0 = arg_12_2,
		x1 = arg_12_3,
		y1 = arg_12_4,
		s0 = arg_12_5,
		s1 = arg_12_6
	})
end

function var_0_5.isHoming(arg_13_0)
	return var_0_18[arg_13_0] == true
end

function var_0_5.reset(arg_14_0)
	var_0_12, var_0_13 = 0, arg_14_0 or 0
	var_0_16, var_0_17, var_0_18, var_0_15 = {}, {}, {}

	for iter_14_0 = 1, var_0_3.SLOTS do
		var_0_14[iter_14_0] = var_0_2.newSpring()
	end
end

local function var_0_22()
	return love.math.random() < 0.5 and -1 or 1
end

local function var_0_23(arg_16_0)
	var_0_17[arg_16_0] = nil

	local var_16_0 = var_0_14[arg_16_0]

	var_16_0.popAt, var_16_0.popAmp = love.timer.getTime(), var_0_10.POP
	var_16_0.tiltV = var_16_0.tiltV + var_0_22() * var_0_10.TILT

	var_0_1.playVoice(var_0_1.sounds.buyTin, 1.1)
end

function var_0_5.update(arg_17_0, arg_17_1)
	var_0_12 = var_0_12 + arg_17_0

	for iter_17_0 = 1, var_0_3.SLOTS do
		local var_17_0 = var_0_14[iter_17_0]

		if not var_17_0.kicked and var_0_21(iter_17_0) > 0 then
			var_17_0.kicked = true
			var_17_0.tiltV = var_17_0.tiltV + var_0_22() * 2.4
		end

		var_0_2.updateSpring(var_17_0, arg_17_0, arg_17_1 == iter_17_0)
	end

	for iter_17_1 = #var_0_16, 1, -1 do
		local var_17_1 = var_0_16[iter_17_1]

		var_17_1.t = var_17_1.t + arg_17_0 / var_0_10.FLY

		if var_17_1.t >= 1 then
			table.remove(var_0_16, iter_17_1)

			if var_17_1.slot then
				var_0_23(var_17_1.slot)
			else
				var_0_18[var_17_1.id] = nil
			end

			if var_17_1.onLand then
				var_17_1.onLand()
			end
		end
	end
end

local function var_0_24()
	local var_18_0 = math.max(0, var_0_15 and 1 - (var_0_12 - var_0_15) / var_0_10.DENY or 0)

	return math.sin((1 - var_18_0) * math.pi * 6) * 6 * var_18_0
end

function var_0_5.draw(arg_19_0)
	local var_19_0 = var_0_11[1]
	local var_19_1 = var_0_11[2]
	local var_19_2 = var_0_11[3]
	local var_19_3 = var_0_11[4]
	local var_19_4 = var_0_24()
	local var_19_5 = var_0_1.fonts
	local var_19_6 = var_19_5.body
	local var_19_7 = var_19_5.small
	local var_19_8 = var_19_0 + var_0_6 + var_19_4
	local var_19_9 = var_19_1 + var_19_3 / 2 - (var_19_6:getHeight() + var_19_7:getHeight()) / 2

	love.graphics.setFont(var_19_6)
	var_0_0.setInk(0.8)
	love.graphics.print(var_0_4("achievements_ui.equipped"), var_19_8, var_19_9)
	love.graphics.setFont(var_19_7)
	var_0_0.setColor(var_0_0.COUNT, 0.9)
	love.graphics.print(var_0_3.badgeCount() .. " / " .. var_0_3.SLOTS, var_19_8, var_19_9 + var_19_6:getHeight())

	for iter_19_0 = 1, var_0_3.SLOTS do
		local var_19_10, var_19_11 = var_0_5.slotCenter(iter_19_0)
		local var_19_12 = var_19_10 + var_19_4
		local var_19_13 = var_0_21(iter_19_0)

		if var_19_13 > 0 then
			local var_19_14 = var_19_13 < 1 and var_0_0.easeOutBack(var_19_13, var_0_10.BACK) or 1
			local var_19_15 = var_0_3.badges[iter_19_0]
			local var_19_16 = var_0_1.images.badgeSocket

			if var_19_16 then
				local var_19_17 = 2 * var_0_8 * var_19_14

				love.graphics.setColor(1, 1, 1, 1)
				love.graphics.draw(var_19_16, var_19_12 - var_19_17 / 2, var_19_11 - var_19_17 / 2, 0, var_19_17 / var_19_16:getWidth(), var_19_17 / var_19_16:getHeight())
			end

			if var_19_15 and not var_0_17[iter_19_0] then
				love.graphics.push()
				love.graphics.translate(var_19_12, var_19_11)
				love.graphics.scale(var_19_14, var_19_14)
				arg_19_0(var_19_15, 0, 0, var_0_5.BADGE, var_0_14[iter_19_0], 1, 100 + iter_19_0)
				love.graphics.pop()
			end
		end
	end

	love.graphics.setLineWidth(1.6)
	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_5.drawFlights(arg_20_0)
	for iter_20_0, iter_20_1 in ipairs(var_0_16) do
		local var_20_0 = iter_20_1.t * iter_20_1.t

		arg_20_0(iter_20_1.id, var_0_0.lerp(iter_20_1.x0, iter_20_1.x1, var_20_0), var_0_0.lerp(iter_20_1.y0, iter_20_1.y1, var_20_0), var_0_0.lerp(iter_20_1.s0, iter_20_1.s1, var_20_0), var_0_19, 1, 200)
	end

	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_5
