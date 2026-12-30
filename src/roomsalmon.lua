local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("typewriter")
local var_0_3 = require("fish")
local var_0_4 = require("i18n").t
local var_0_5 = {}
local var_0_6 = {
	Y = 0.4,
	SLIDE_IN = 2.6,
	PEEK = 0.5,
	SLIDE_OUT = 2.6,
	W = 0.26,
	NOSE = {
		0.03,
		0.4
	}
}
local var_0_7 = 8
local var_0_8 = 16
local var_0_9 = 0.42
local var_0_10 = {
	MAX_W = 210,
	FADE = 0.35,
	SLANT = 6,
	DELAY = 0.3,
	MARGIN = 8,
	PER = 0.035,
	PAD = 10,
	RATE = 26,
	HOLD = 1.8,
	POP = 0.18,
	TAIL = {
		4,
		20
	}
}
local var_0_11 = {
	key = "shrimpVoice",
	pitch = 1.3,
	spread = 0.3,
	vol = 0.3
}
local var_0_12 = {
	key = "fishSwish",
	pitch = 0.6,
	vol = 0.25
}
local var_0_13
local var_0_14
local var_0_15

local function var_0_16(arg_1_0, arg_1_1)
	var_0_1.playVoice(var_0_1.sounds[arg_1_0.key], arg_1_1, arg_1_0.vol)
end

local var_0_17 = var_0_2.new({
	speed = var_0_10.RATE,
	width = var_0_10.MAX_W,
	onLetter = function()
		var_0_16(var_0_11, var_0_11.pitch + love.math.random() * var_0_11.spread)
	end
})

function var_0_5.reset()
	var_0_13, var_0_14, var_0_15 = nil, 0
end

function var_0_5.come()
	if var_0_13 then
		return
	end

	var_0_13, var_0_14 = "in", 0

	var_0_16(var_0_12, var_0_12.pitch)
end

function var_0_5.visiting()
	return var_0_13 ~= nil and var_0_13 ~= "done"
end

local function var_0_18()
	var_0_13, var_0_14 = "talk", 0

	var_0_17:open(function()
		return var_0_4("shrimp.room_salmon")
	end)

	var_0_15 = {
		held = 0,
		t = -var_0_10.DELAY,
		life = var_0_10.HOLD + var_0_10.PER * #var_0_17:layout().glyphs
	}
end

local function var_0_19(arg_8_0)
	var_0_15.t = var_0_15.t + arg_8_0

	if var_0_15.t < 0 then
		return
	end

	var_0_17:update(arg_8_0)

	if not var_0_17.done then
		return
	end

	var_0_15.held = var_0_15.held + arg_8_0

	if var_0_15.held > var_0_15.life + var_0_10.FADE then
		var_0_13, var_0_14, var_0_15 = "out", 0

		var_0_16(var_0_12, var_0_12.pitch)
	end
end

function var_0_5.update(arg_9_0)
	if not var_0_13 or var_0_13 == "done" then
		return
	end

	var_0_14 = var_0_14 + arg_9_0

	if var_0_13 == "in" and var_0_14 >= var_0_6.SLIDE_IN then
		var_0_18()
	elseif var_0_13 == "talk" then
		var_0_19(arg_9_0)
	elseif var_0_13 == "out" and var_0_14 >= var_0_6.SLIDE_OUT then
		var_0_13 = "done"
	end
end

local function var_0_20()
	if var_0_13 == "in" then
		return var_0_0.smoothstep(math.min(1, var_0_14 / var_0_6.SLIDE_IN))
	end

	if var_0_13 == "out" then
		return 1 - var_0_0.smoothstep(math.min(1, var_0_14 / var_0_6.SLIDE_OUT))
	end

	return 1
end

local function var_0_21(arg_11_0, arg_11_1, arg_11_2)
	if not var_0_15 or var_0_15.t < 0 then
		return
	end

	local var_11_0 = var_0_10
	local var_11_1, var_11_2 = var_0_17:size()
	local var_11_3 = var_11_1 + var_11_0.PAD * 2
	local var_11_4 = var_11_2 + var_11_0.PAD * 2
	local var_11_5 = var_0_0.clamp(arg_11_1 - var_11_3 + 6, var_11_0.MARGIN, arg_11_0 - var_11_3 - var_11_0.MARGIN - var_11_0.SLANT)
	local var_11_6 = math.max(var_11_0.MARGIN, arg_11_2 - 10 - var_11_4)
	local var_11_7 = 1 - var_0_0.clamp((var_0_15.held - var_0_15.life) / var_11_0.FADE, 0, 1)
	local var_11_8 = var_0_0.easeOutBack(math.min(1, var_0_15.t / var_11_0.POP))

	love.graphics.push()
	love.graphics.translate(arg_11_1, arg_11_2)
	love.graphics.scale(var_11_8, var_11_8)
	love.graphics.translate(-arg_11_1, -arg_11_2)
	love.graphics.setColor(0, 0, 0, var_11_7)
	love.graphics.polygon("fill", var_11_5, var_11_6 + var_11_4, var_11_5 + var_11_3, var_11_6 + var_11_4, var_11_5 + var_11_3 + var_11_0.SLANT, var_11_6, var_11_5 + var_11_0.SLANT, var_11_6)
	love.graphics.polygon("fill", arg_11_1 - var_11_0.TAIL[1], var_11_6 + var_11_4 - 1, arg_11_1 - var_11_0.TAIL[2], var_11_6 + var_11_4 - 1, arg_11_1, arg_11_2)
	var_0_17:draw(var_11_5 + var_11_0.SLANT / 2 + var_11_0.PAD, var_11_6 + var_11_0.PAD, var_11_7)
	love.graphics.pop()
end

function var_0_5.draw(arg_12_0, arg_12_1)
	if not var_0_13 or var_0_13 == "done" then
		return
	end

	local var_12_0 = var_0_3.spriteForId("salmon")

	if not var_12_0 then
		return
	end

	local var_12_1 = var_0_1.spriteBounds[var_12_0] or {
		y = 0,
		x = 0,
		w = var_12_0:getWidth(),
		h = var_12_0:getHeight()
	}
	local var_12_2 = arg_12_0 * var_0_6.W / var_12_1.w
	local var_12_3 = var_12_1.x + var_12_1.w / 2
	local var_12_4 = var_12_1.y + var_12_1.h / 2
	local var_12_5 = var_12_1.w * var_12_2
	local var_12_6 = arg_12_0 + var_12_5 / 2 - var_12_5 * var_0_6.PEEK * var_0_20()
	local var_12_7 = arg_12_1 * var_0_6.Y

	love.graphics.setColor(0, 0, 0, var_0_9)
	love.graphics.draw(var_12_0, var_12_6 + var_0_7, var_12_7 + var_0_8, 0, var_12_2, var_12_2, var_12_3, var_12_4)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_12_0, var_12_6, var_12_7, 0, var_12_2, var_12_2, var_12_3, var_12_4)

	local var_12_8 = var_12_6 + (var_12_1.x + var_12_1.w * var_0_6.NOSE[1] - var_12_3) * var_12_2
	local var_12_9 = var_12_7 + (var_12_1.y + var_12_1.h * var_0_6.NOSE[2] - var_12_4) * var_12_2 - 6

	var_0_21(arg_12_0, var_12_8, var_12_9)
	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_5
