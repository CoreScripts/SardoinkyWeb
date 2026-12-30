local var_0_0 = require("resources")
local var_0_1 = require("util")
local var_0_2 = require("fish")
local var_0_3 = require("leap")
local var_0_4 = {}
local var_0_5 = {
	PEAK = 1.9,
	LENGTH = 0.75,
	FLIGHT = 0.8,
	COOLDOWN = 45,
	CHANCE = 0.4,
	NUDGE = 18,
	STRETCH = 0.12,
	HANG = 0.14,
	DELAY = {
		0.3,
		1.4
	},
	SUMMON = {
		1,
		2.2
	},
	AIM = {
		0.12,
		0.1
	}
}
local var_0_6 = {
	PUNCH = 1.2,
	LEAN = 0.08,
	FOLLOW = 0.07,
	D = 13,
	K = 140
}
local var_0_7 = {
	{
		"anglerSting",
		1,
		{
			0.96,
			1.04
		}
	},
	{
		"megaWhoosh",
		0.5,
		{
			0.7,
			0.8
		}
	}
}
local var_0_8 = {
	{
		"megaChomp",
		1,
		{
			0.55,
			0.62
		}
	},
	{
		"subDrop",
		0.8,
		{
			0.85,
			0.95
		}
	},
	{
		"megaSplash",
		0.3,
		{
			0.55,
			0.65
		}
	}
}
local var_0_9 = {
	{
		0,
		0.45,
		1,
		0.35
	},
	{
		1,
		0.45,
		0,
		0.35
	},
	{
		0,
		1,
		1,
		0
	},
	{
		1,
		1,
		0,
		0
	}
}
local var_0_10 = 0.6
local var_0_11 = 1.2
local var_0_12 = -math.huge
local var_0_13
local var_0_14
local var_0_15
local var_0_16
local var_0_17 = {
	vz = 0,
	vy = 0,
	vx = 0,
	z = 1,
	y = 0,
	x = 0
}

local function var_0_18(arg_1_0)
	for iter_1_0, iter_1_1 in ipairs(arg_1_0) do
		var_0_0.playVoice(var_0_0.sounds[iter_1_1[1]], var_0_1.rand(iter_1_1[3][1], iter_1_1[3][2]), iter_1_1[2])
	end
end

local function var_0_19(arg_2_0)
	var_0_12 = love.timer.getTime()
	var_0_13 = {
		chomped = false,
		hang = 0,
		path = var_0_9[love.math.random(#var_0_9)],
		aimX = 0.5 + var_0_1.rand(-var_0_5.AIM[1], var_0_5.AIM[1]),
		aimY = 0.5 + var_0_1.rand(-var_0_5.AIM[2], var_0_5.AIM[2]),
		t = -arg_2_0
	}
end

local function var_0_20(arg_3_0)
	require("state").anglerScares = arg_3_0

	require("save").markDirty()

	var_0_16 = arg_3_0
end

local function var_0_21()
	local var_4_0 = require("i18n").t

	require("dialog").open(var_4_0("scare.title"), var_4_0("scare.body"), {
		{
			label = var_4_0("scare.yes"),
			action = function()
				var_0_20(true)
			end
		},
		{
			label = var_4_0("scare.no"),
			action = function()
				var_0_20(false)
			end
		}
	}, {
		middle = true
	})
end

function var_0_4.start(arg_7_0)
	var_0_14 = arg_7_0

	local var_7_0 = require("state").anglerScares

	if var_7_0 == nil then
		if not require("net").started then
			var_0_15 = var_0_10
		end

		return
	end

	if not var_7_0 or var_0_13 or love.timer.getTime() - var_0_12 < var_0_5.COOLDOWN then
		return
	end

	if love.math.random() >= var_0_5.CHANCE then
		return
	end

	if require("shark").leaping() then
		return
	end

	var_0_19(var_0_1.rand(var_0_5.DELAY[1], var_0_5.DELAY[2]))
end

function var_0_4.noteSale()
	if not var_0_16 or var_0_13 or not require("state").anglerScares then
		return
	end

	var_0_16 = false

	var_0_19(var_0_11)
end

function var_0_4.summon(arg_9_0)
	if var_0_13 or not require("state").anglerScares or require("shark").leaping() then
		return
	end

	var_0_14 = arg_9_0

	var_0_19(var_0_1.rand(var_0_5.SUMMON[1], var_0_5.SUMMON[2]))
end

function var_0_4.devFly()
	if not var_0_13 then
		var_0_19(0)
	end
end

function var_0_4.devForget()
	var_0_16, var_0_15 = nil
	require("state").anglerScares = nil

	require("save").markDirty()
end

local function var_0_22(arg_12_0, arg_12_1, arg_12_2, arg_12_3, arg_12_4)
	local var_12_0 = arg_12_0 * arg_12_2 + (arg_12_0 < 0.5 and -arg_12_4 or arg_12_0 > 0.5 and arg_12_4 or 0)
	local var_12_1 = arg_12_1 * arg_12_3 + (arg_12_1 < 0.25 and -arg_12_4 or arg_12_1 > 0.75 and arg_12_4 or 0)

	return var_12_0, var_12_1
end

local function var_0_23(arg_13_0, arg_13_1, arg_13_2, arg_13_3)
	local var_13_0 = var_0_13.path
	local var_13_1, var_13_2 = var_0_22(var_13_0[1], var_13_0[2], arg_13_1, arg_13_2, arg_13_3)
	local var_13_3, var_13_4 = var_0_22(var_13_0[3], var_13_0[4], arg_13_1, arg_13_2, arg_13_3)

	return var_0_3.along(var_13_1, var_13_2, arg_13_1 * var_0_13.aimX, arg_13_2 * var_0_13.aimY, var_13_3, var_13_4, arg_13_0)
end

local function var_0_24(arg_14_0)
	local var_14_0 = 0
	local var_14_1 = 0
	local var_14_2 = 1

	if var_0_13 and var_0_13.t >= 0 then
		local var_14_3 = var_0_1.clamp(var_0_13.t / var_0_5.FLIGHT, 0, 1)
		local var_14_4, var_14_5 = var_0_23(var_14_3, 1, 1, 0)

		var_14_0, var_14_1 = (var_14_4 - 0.5) * var_0_6.FOLLOW, (var_14_5 - 0.5) * var_0_6.FOLLOW
		var_14_2 = 1 + var_0_6.LEAN * math.sin(var_14_3 * math.pi)^2
	end

	arg_14_0 = math.min(arg_14_0, 0.03333333333333333)
	var_0_17.x, var_0_17.vx = var_0_1.spring(var_0_17.x, var_0_17.vx, var_14_0, var_0_6.K, var_0_6.D, arg_14_0)
	var_0_17.y, var_0_17.vy = var_0_1.spring(var_0_17.y, var_0_17.vy, var_14_1, var_0_6.K, var_0_6.D, arg_14_0)
	var_0_17.z, var_0_17.vz = var_0_1.spring(var_0_17.z, var_0_17.vz, var_14_2, var_0_6.K, var_0_6.D, arg_14_0)
end

function var_0_4.pushCamera(arg_15_0, arg_15_1)
	if math.abs(var_0_17.x) + math.abs(var_0_17.y) + math.abs(var_0_17.z - 1) < 0.0001 and math.abs(var_0_17.vx) + math.abs(var_0_17.vy) + math.abs(var_0_17.vz) < 0.001 then
		return false
	end

	local var_15_0 = math.max(var_0_17.z, 1 + 2 * math.max(math.abs(var_0_17.x), math.abs(var_0_17.y)))

	love.graphics.push()
	love.graphics.translate(arg_15_0 / 2 - var_0_17.x * arg_15_0, arg_15_1 / 2 - var_0_17.y * arg_15_1)
	love.graphics.scale(var_15_0, var_15_0)
	love.graphics.translate(-arg_15_0 / 2, -arg_15_1 / 2)

	return true
end

local function var_0_25()
	local var_16_0 = require("state")

	if var_16_0.shrimpSaid.angler or require("net").started or not require("mrshrimp").available() then
		return
	end

	var_16_0.shrimpSaid.angler = true

	require("save").markDirty()
	require("mrshrimp").queueTalk("angler", true)
end

function var_0_4.update(arg_17_0)
	var_0_24(arg_17_0)

	if var_0_15 then
		var_0_15 = var_0_15 - arg_17_0

		if var_0_15 <= 0 and not love.mouse.isDown(1) then
			var_0_15 = nil

			if require("state").anglerScares == nil then
				var_0_21()
			end
		end
	end

	if not var_0_13 then
		return
	end

	if var_0_13.hang > 0 then
		var_0_13.hang = var_0_13.hang - arg_17_0

		return
	end

	local var_17_0 = var_0_13.t

	var_0_13.t = var_0_13.t + arg_17_0

	if var_17_0 <= 0 and var_0_13.t > 0 then
		var_0_18(var_0_7)
	end

	if not var_0_13.chomped and var_0_13.t >= var_0_5.FLIGHT / 2 then
		var_0_13.chomped, var_0_13.hang = true, var_0_5.HANG
		var_0_17.vz = var_0_17.vz + var_0_6.PUNCH

		var_0_18(var_0_8)

		if var_0_14 then
			var_0_14(var_0_5.NUDGE)
		end
	end

	if var_0_13.t >= var_0_5.FLIGHT then
		var_0_13 = nil

		var_0_25()
	end
end

local function var_0_26(arg_18_0)
	return 1 + (var_0_5.PEAK - 1) * math.sin(arg_18_0 * math.pi)^2
end

function var_0_4.draw(arg_19_0, arg_19_1)
	if not var_0_13 or var_0_13.t < 0 then
		return
	end

	local var_19_0 = var_0_2.spriteForId("anglerfish")

	if not var_19_0 then
		return
	end

	local var_19_1 = var_0_0.spriteBounds[var_19_0] or {
		y = 0,
		x = 0,
		w = var_19_0:getWidth(),
		h = var_19_0:getHeight()
	}
	local var_19_2 = var_0_1.clamp(var_0_13.t / var_0_5.FLIGHT, 0, 1)
	local var_19_3 = math.min(arg_19_0, arg_19_1) * var_0_5.LENGTH / var_19_1.w
	local var_19_4 = var_19_3 * var_0_26(var_19_2)
	local var_19_5, var_19_6, var_19_7 = var_0_23(var_19_2, arg_19_0, arg_19_1, var_19_1.w * var_19_3)
	local var_19_8 = var_19_7 - math.pi
	local var_19_9 = 1

	if math.cos(var_19_7) >= 0 then
		var_19_8, var_19_9 = var_19_7, -1
	end

	local var_19_10, var_19_11 = var_0_3.stretch(var_0_5.STRETCH, var_0_5.STRETCH, var_0_13.hang > 0)

	var_0_3.drawWithShadow(var_19_0, var_19_5, var_19_6, var_19_8, var_19_4 * var_19_10 * var_19_9, var_19_4 * var_19_11, var_19_1.x + var_19_1.w / 2, var_19_1.y + var_19_1.h / 2)
end

return var_0_4
