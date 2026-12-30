local var_0_0 = require("util")
local var_0_1 = require("viewport")
local var_0_2 = require("camera")
local var_0_3 = require("resources")
local var_0_4 = require("floatingtext")
local var_0_5 = require("i18n").t
local var_0_6 = {}
local var_0_7 = 2.6
local var_0_8 = 0.25
local var_0_9 = 0.7
local var_0_10 = 0.6
local var_0_11 = 7
local var_0_12 = "¢"
local var_0_13 = {
	1,
	1,
	1
}
local var_0_14 = {
	1,
	0.84,
	0.36
}
local var_0_15 = {
	rainbow = true
}
local var_0_16 = false
local var_0_17
local var_0_18 = 0
local var_0_19
local var_0_20
local var_0_21 = 0
local var_0_22 = 0

local function var_0_23(arg_1_0)
	var_0_17 = arg_1_0

	var_0_3.playVoice(var_0_3.sounds.rareReveal, 1.12, 0.85)
	var_0_2.push(1.6)
end

function var_0_6.update(arg_2_0, arg_2_1)
	if arg_2_1 and not var_0_16 then
		var_0_23(love.timer.getTime())
	end

	var_0_16 = arg_2_1 and true or false

	if var_0_18 > 0 then
		var_0_18 = math.max(0, var_0_18 - arg_2_0)

		if var_0_18 == 0 then
			var_0_19 = nil
		end
	end

	var_0_2.holdBars(var_0_16 or var_0_18 > 0, "double")
end

function var_0_6.hit(arg_3_0, arg_3_1)
	var_0_19, var_0_20, var_0_18 = "hit", love.timer.getTime(), var_0_7
	var_0_21, var_0_22 = arg_3_0 or 0, arg_3_1 or 0
end

function var_0_6.miss()
	var_0_16, var_0_19, var_0_18 = false, nil, 0

	var_0_2.holdBars(false, "double")
end

function var_0_6.clear()
	var_0_16, var_0_17, var_0_18, var_0_19, var_0_20 = false, nil, 0

	var_0_2.holdBars(false, "double")
end

local function var_0_24(arg_6_0, arg_6_1, arg_6_2)
	local var_6_0 = arg_6_0 and (arg_6_2 - arg_6_0) / var_0_8 or 1

	return var_0_0.easeOutBack(var_0_0.clamp(var_6_0, 0, 1), arg_6_1)
end

local function var_0_25(arg_7_0, arg_7_1, arg_7_2, arg_7_3, arg_7_4, arg_7_5, arg_7_6, arg_7_7, arg_7_8, arg_7_9)
	if arg_7_5 <= 0 then
		return
	end

	local var_7_0 = arg_7_1:getWidth(arg_7_0)

	love.graphics.push()
	love.graphics.translate(arg_7_2, arg_7_3)
	love.graphics.rotate(var_0_2.CINEMA_TILT)
	love.graphics.scale(arg_7_4 * arg_7_5, arg_7_4 * arg_7_5)
	var_0_4.draw(arg_7_0, arg_7_1, -var_7_0 / 2, 0, arg_7_6, math.min(1, arg_7_5 * 1.5) * (arg_7_9 or 1), arg_7_8, nil, arg_7_7)
	love.graphics.pop()
end

local function var_0_26(arg_8_0, arg_8_1, arg_8_2, arg_8_3, arg_8_4)
	local var_8_0 = arg_8_4 - var_0_20
	local var_8_1 = arg_8_0 + 400 * arg_8_2
	local var_8_2 = 0.75 * math.max(0, 1 - var_8_0 / var_0_10)
	local var_8_3 = math.min(1, var_8_0 / 0.15) * math.min(1, var_0_18 / 0.3)
	local var_8_4 = arg_8_4 * 140 * arg_8_2
	local var_8_5 = require("rainbowedge").drawBand

	for iter_8_0 = 0, 1 do
		love.graphics.push()
		love.graphics.translate(arg_8_0 / 2, iter_8_0 == 0 and 0 or arg_8_1)
		love.graphics.rotate(var_0_2.CINEMA_TILT)

		local var_8_6 = iter_8_0 == 0 and 0 or -arg_8_3

		if var_8_2 > 0 then
			var_0_0.setColor(var_0_14, var_8_2)
			love.graphics.rectangle("fill", -var_8_1 / 2, var_8_6, var_8_1, arg_8_3)
		end

		if var_8_3 > 0 then
			local var_8_7 = iter_8_0 == 0 and arg_8_3 - var_0_11 * arg_8_2 or -arg_8_3

			var_8_5(-var_8_1 / 2, var_8_1 / 2, var_8_7, var_0_11 * arg_8_2, 60 * arg_8_2, iter_8_0 == 0 and var_8_4 or -var_8_4, var_8_3)
		end

		love.graphics.pop()
	end
end

local function var_0_27(arg_9_0, arg_9_1)
	var_0_26(arg_9_0.cw, arg_9_0.ch, arg_9_0.s, arg_9_0.barH, arg_9_1)

	local var_9_0 = arg_9_1 - var_0_20
	local var_9_1 = 1 + 0.6 * math.max(0, 1 - var_9_0 / 0.25)
	local var_9_2 = 1 + 0.05 * math.sin(arg_9_1 * 9)

	var_0_25(var_0_5("bench.double_offer_hit"), arg_9_0.font, arg_9_0.cw / 2, arg_9_0.topY, arg_9_0.fit * 1.15 * var_9_1 * var_9_2, var_0_24(var_0_20, 4.2, arg_9_1), var_0_13, var_0_15, 1.7)

	local var_9_3 = var_0_0.easeOutCubic(var_0_0.clamp(var_9_0 / var_0_9, 0, 1))
	local var_9_4 = math.floor(var_0_21 + (var_0_22 - var_0_21) * var_9_3 + 0.5)

	var_0_25(var_0_5("bench.double_offer_worth", var_0_0.money(var_9_4) .. var_0_12), arg_9_0.font, arg_9_0.cw / 2, arg_9_0.botY, arg_9_0.fit, var_0_24(var_0_20 + 0.1, 3, arg_9_1), arg_9_0.gold.color, arg_9_0.gold.gradient, 2.9)
end

local function var_0_28(arg_10_0, arg_10_1)
	var_0_25(var_0_5("bench.double_offer_top"), arg_10_0.font, arg_10_0.cw / 2, arg_10_0.topY, arg_10_0.fit, var_0_24(var_0_17, nil, arg_10_1), arg_10_0.gold.color, arg_10_0.gold.gradient, 1.7)

	local var_10_0 = 1 + 0.04 * math.sin(arg_10_1 * 6)

	var_0_25(var_0_5("bench.double_offer_flip"), arg_10_0.font, arg_10_0.cw / 2, arg_10_0.botY, arg_10_0.fit * var_10_0, var_0_24(var_0_17 and var_0_17 + 0.12, nil, arg_10_1), var_0_13, nil, 2.9)
end

function var_0_6.draw()
	if not var_0_16 and not (var_0_18 > 0) then
		return
	end

	if var_0_2.bars() / var_0_2.CINEMA_MAX < 0.6 then
		return
	end

	local var_11_0 = love.timer.getTime()
	local var_11_1, var_11_2, var_11_3, var_11_4 = love.graphics.getScissor()

	love.graphics.setScissor()
	love.graphics.push()
	love.graphics.origin()

	local var_11_5, var_11_6 = love.graphics.getDimensions()
	local var_11_7 = var_0_1.scale()
	local var_11_8 = var_0_2.bars() * var_11_7
	local var_11_9 = var_0_3.fonts.header
	local var_11_10 = {
		cw = var_11_5,
		ch = var_11_6,
		s = var_11_7,
		barH = var_11_8,
		font = var_11_9,
		fit = var_11_7 * math.min(1, var_0_2.CINEMA_MAX * 0.78 / var_11_9:getHeight()),
		topY = var_11_8 / 2,
		botY = var_11_6 - var_11_8 / 2,
		gold = require("fish").rarities.legendary
	}

	if var_0_19 == "hit" then
		var_0_27(var_11_10, var_11_0)
	else
		var_0_28(var_11_10, var_11_0)
	end

	love.graphics.pop()
	love.graphics.setColor(1, 1, 1, 1)

	if var_11_1 then
		love.graphics.setScissor(var_11_1, var_11_2, var_11_3, var_11_4)
	end
end

return var_0_6
