local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = {}
local var_0_3 = {
	{
		0.93,
		0.9,
		0.82
	},
	{
		0.86,
		0.77,
		0.62
	},
	{
		0.91,
		0.75,
		0.7
	},
	{
		0.76,
		0.7,
		0.8
	},
	{
		0.68,
		0.7,
		0.72
	},
	{
		0.82,
		0.8,
		0.71
	},
	{
		0.9,
		0.6,
		0.5
	},
	{
		0.72,
		0.81,
		0.75
	}
}
local var_0_4 = "assets/sprites/can/Barnacle.png"
local var_0_5 = 13
local var_0_6 = 25
local var_0_7 = 12
local var_0_8 = 10
local var_0_9 = 0.85
local var_0_10 = 120
local var_0_11 = 4
local var_0_12 = 0.25
local var_0_13 = 2
local var_0_14 = 4
local var_0_15 = 1.1
local var_0_16 = 1500
local var_0_17 = 700
local var_0_18 = 0.55
local var_0_19 = 0.4

local function var_0_20(arg_1_0, arg_1_1, arg_1_2)
	local var_1_0 = love.math.newRandomGenerator(love.math.random(1, 1073741824))
	local var_1_1 = arg_1_2 < 17 and 1 or arg_1_2 < 21 and 2 or 3

	if var_1_0:random() < var_0_12 then
		var_1_1 = var_1_1 + var_1_0:random(var_0_13, var_0_14)
	end

	local var_1_2 = var_0_3[var_1_0:random(1, #var_0_3)]
	local var_1_3 = 0.94 + var_1_0:random() * 0.1

	return {
		x = arg_1_0,
		y = arg_1_1,
		r = arg_1_2,
		hp = var_1_1,
		rot = var_1_0:random() * 2 * math.pi,
		flip = var_1_0:random() < 0.5 and -1 or 1,
		aspect = 0.92 + var_1_0:random() * 0.16,
		col = {
			var_1_2[1] * var_1_3,
			var_1_2[2] * var_1_3,
			var_1_2[3] * var_1_3
		},
		fx = 38 + var_1_0:random() * 24,
		fy = 46 + var_1_0:random() * 26,
		fr = 24 + var_1_0:random() * 20,
		ax = 1.6 + var_1_0:random() * 1.8,
		ay = 1.2 + var_1_0:random() * 1.6,
		ar = 0.06 + var_1_0:random() * 0.09,
		px = var_1_0:random() * 6.28,
		py = var_1_0:random() * 6.28,
		pr = var_1_0:random() * 6.28,
		lag = var_1_0:random() * 0.05,
		spark = var_1_0:random() * 6.28
	}
end

var_0_2.FROM_RANK = 5
var_0_2.CHANCE = 0.4
var_0_2.MOST = 6

function var_0_2.crustOf(arg_2_0)
	if not arg_2_0 or arg_2_0.sarduun then
		return nil
	end

	local var_2_0 = arg_2_0.id and require("cases").magazineOf[arg_2_0.id]

	if not arg_2_0.barnacles and (not var_2_0 or not (var_2_0 >= var_0_2.FROM_RANK)) then
		return nil
	end

	return arg_2_0.barnacles or var_0_2.MOST, (arg_2_0.barnacleChance or var_0_2.CHANCE) * require("badgebuffs").less("barnacle")
end

var_0_2.SHAPES = {
	disc = {
		r = 157
	},
	square = {
		y1 = 314,
		y0 = 6,
		x0 = 210,
		x1 = 519,
		corner = 16
	},
	panel = {
		y1 = 302,
		y0 = 18,
		x0 = 134,
		x1 = 596,
		corner = 48
	},
	wide = {
		y1 = 305,
		y0 = 14,
		x0 = 76,
		x1 = 653,
		corner = 74
	},
	reserve = {
		y1 = 258,
		y0 = 60,
		x0 = 32,
		x1 = 698,
		corner = 18
	}
}

local var_0_21 = 320

local function var_0_22(arg_3_0)
	local var_3_0 = arg_3_0.case and arg_3_0.case.lidShape

	var_3_0 = var_3_0 or arg_3_0.coverShape == "disc" and "disc" or arg_3_0.coverShape == "square" and "square" or "wide"

	return var_0_2.SHAPES[var_3_0] or var_0_2.SHAPES.wide
end

local function var_0_23(arg_4_0, arg_4_1, arg_4_2, arg_4_3)
	local var_4_0 = arg_4_2 / var_0_21
	local var_4_1 = arg_4_3 + var_0_7

	if arg_4_0.r then
		local var_4_2 = love.math.random() * 2 * math.pi
		local var_4_3 = math.sqrt(love.math.random()) * math.max(0, arg_4_0.r * var_4_0 - var_4_1)

		return arg_4_1 / 2 + math.cos(var_4_2) * var_4_3, arg_4_2 / 2 + math.sin(var_4_2) * var_4_3
	end

	local var_4_4 = arg_4_0.x0 * var_4_0 + var_4_1
	local var_4_5 = arg_4_0.x1 * var_4_0 - var_4_1
	local var_4_6 = arg_4_0.y0 * var_4_0 + var_4_1
	local var_4_7 = arg_4_0.y1 * var_4_0 - var_4_1

	if var_4_5 < var_4_4 or var_4_7 < var_4_6 then
		return nil
	end

	local var_4_8 = var_4_4 + love.math.random() * (var_4_5 - var_4_4)
	local var_4_9 = var_4_6 + love.math.random() * (var_4_7 - var_4_6)
	local var_4_10 = arg_4_0.corner * var_4_0

	if var_4_1 < var_4_10 then
		local var_4_11 = math.max(arg_4_0.x0 * var_4_0 + var_4_10, math.min(arg_4_0.x1 * var_4_0 - var_4_10, var_4_8))
		local var_4_12 = math.max(arg_4_0.y0 * var_4_0 + var_4_10, math.min(arg_4_0.y1 * var_4_0 - var_4_10, var_4_9))

		if (var_4_8 - var_4_11)^2 + (var_4_9 - var_4_12)^2 > (var_4_10 - var_4_1)^2 then
			return nil
		end
	end

	return var_4_8, var_4_9
end

function var_0_2.roll(arg_5_0, arg_5_1)
	local var_5_0 = arg_5_0.key
	local var_5_1, var_5_2 = var_0_2.crustOf(arg_5_0.case)

	if not var_5_1 or var_5_1 < 1 or not var_5_0 then
		return
	end

	if var_5_0.primed or var_5_0.released or (var_5_0.primeProgress or 0) > 0 or (var_5_0.peel or 0) > 0 then
		return
	end

	if var_5_0.scraped then
		return
	end

	if require("net").started then
		return
	end

	arg_5_1 = arg_5_1 and math.floor(arg_5_1)

	if arg_5_1 and arg_5_1 < 1 then
		arg_5_1 = nil
	end

	if not arg_5_1 and var_5_2 <= love.math.random() then
		var_5_0.scraped = true

		return
	end

	local var_5_3 = arg_5_0.w
	local var_5_4 = arg_5_0.h
	local var_5_5 = var_0_22(arg_5_0)
	local var_5_6, var_5_7, var_5_8, var_5_9 = require("tin").tabRestLocal(arg_5_0)
	local var_5_10 = {}

	for iter_5_0 = 1, arg_5_1 and math.min(arg_5_1, var_5_1) or love.math.random(1, var_5_1) do
		for iter_5_1 = 1, var_0_10 do
			local var_5_11 = var_0_0.rand(var_0_5, var_0_6)
			local var_5_12, var_5_13 = var_0_23(var_5_5, var_5_3, var_5_4, var_5_11)
			local var_5_14 = var_5_12 ~= nil and (math.abs(var_5_12 - var_5_6) > var_5_8 + var_5_11 + var_0_8 or math.abs(var_5_13 - var_5_7) > var_5_9 + var_5_11 + var_0_8)

			for iter_5_2, iter_5_3 in ipairs(var_5_10) do
				if var_5_14 and (var_5_12 - iter_5_3.x)^2 + (var_5_13 - iter_5_3.y)^2 < ((var_5_11 + iter_5_3.r) * var_0_9)^2 then
					var_5_14 = false
				end
			end

			if var_5_14 then
				var_5_10[#var_5_10 + 1] = var_0_20(var_5_12, var_5_13, var_5_11)

				break
			end
		end
	end

	var_5_0.barnacles = var_5_10[1] and var_5_10 or nil
end

function var_0_2.left(arg_6_0)
	local var_6_0 = arg_6_0 and not arg_6_0.primed and arg_6_0.barnacles and #arg_6_0.barnacles or 0

	return var_6_0 > 0 and var_6_0 or nil
end

function var_0_2.blocking(arg_7_0)
	return arg_7_0 ~= nil and not arg_7_0.primed and arg_7_0.barnacles ~= nil and arg_7_0.barnacles[1] ~= nil
end

function var_0_2.at(arg_8_0, arg_8_1, arg_8_2, arg_8_3)
	if not var_0_2.blocking(arg_8_1) then
		return nil
	end

	local var_8_0, var_8_1 = require("tin").toLocal(arg_8_0, arg_8_2, arg_8_3)

	for iter_8_0 = #arg_8_1.barnacles, 1, -1 do
		local var_8_2 = arg_8_1.barnacles[iter_8_0]
		local var_8_3 = var_8_2.r + var_0_11

		if (var_8_0 - var_8_2.x)^2 + (var_8_1 - var_8_2.y)^2 <= var_8_3 * var_8_3 then
			return var_8_2
		end
	end

	return nil
end

function var_0_2.nudge(arg_9_0, arg_9_1, arg_9_2, arg_9_3)
	arg_9_1.barnacleNudge = love.timer.getTime()
	arg_9_1.nudgeX, arg_9_1.nudgeY = require("tin").toLocal(arg_9_0, arg_9_2, arg_9_3)
end

local var_0_24 = {}
local var_0_25 = {}
local var_0_26 = {}
local var_0_27 = {}

local function var_0_28(arg_10_0, arg_10_1, arg_10_2, arg_10_3, arg_10_4, arg_10_5)
	arg_10_5 = arg_10_5 or var_0_25

	for iter_10_0 = 1, arg_10_4 do
		arg_10_5[#arg_10_5 + 1] = {
			maxLife = 0.6,
			life = 0.6,
			x = arg_10_0 + var_0_0.rand(-6, 6) * arg_10_3,
			y = arg_10_1 + var_0_0.rand(-6, 6) * arg_10_3,
			vx = var_0_0.rand(-220, 220),
			vy = var_0_0.rand(-380, -120),
			rot = var_0_0.rand(0, 6.28),
			vrot = var_0_0.rand(-16, 16),
			size = var_0_0.rand(2.5, 5) * math.max(0.5, arg_10_3),
			col = arg_10_2
		}
	end
end

function var_0_2.hit(arg_11_0, arg_11_1, arg_11_2)
	local var_11_0 = require("tin")

	arg_11_2.hp, arg_11_2.hitAt = arg_11_2.hp - 1, love.timer.getTime()

	local var_11_1, var_11_2 = var_11_0.toWorld(arg_11_0, arg_11_2.x, arg_11_2.y)
	local var_11_3 = arg_11_0.scale or 1

	var_0_1.playVoice(var_0_1.sounds.tinHandle, 1.35 + love.math.random() * 0.3, 0.8)
	var_0_28(var_11_1, var_11_2, arg_11_2.col, var_11_3, arg_11_2.hp > 0 and 2 or 6)

	if arg_11_2.hp > 0 then
		return "hit"
	end

	for iter_11_0, iter_11_1 in ipairs(arg_11_1.barnacles) do
		if iter_11_1 == arg_11_2 then
			table.remove(arg_11_1.barnacles, iter_11_0)

			break
		end
	end

	local var_11_4 = var_11_1 - arg_11_0.x >= 0 and 1 or -1

	var_0_24[#var_0_24 + 1] = {
		b = arg_11_2,
		x = var_11_1,
		y = var_11_2,
		s = var_11_3,
		vx = var_11_4 * var_0_0.rand(140, 280),
		vy = var_0_0.rand(-460, -280),
		rot = arg_11_2.rot + (arg_11_0.rotation or 0),
		vrot = var_11_4 * var_0_0.rand(6, 12),
		life = var_0_15,
		maxLife = var_0_15
	}

	var_0_1.playVoice(var_0_1.sounds.canLid, 1.55 + love.math.random() * 0.2, 0.55)

	if arg_11_1.barnacles[1] then
		return "off"
	end

	arg_11_1.barnacles = nil
	arg_11_1.scraped = true

	var_0_1.playVoice(var_0_1.sounds.sweetSpot, 1.2, 0.6)

	return "clear"
end

function var_0_2.biteOff(arg_12_0, arg_12_1)
	while arg_12_1 and arg_12_1.barnacles and arg_12_1.barnacles[1] do
		local var_12_0 = arg_12_1.barnacles[1]

		var_12_0.hp = 1

		var_0_2.hit(arg_12_0, arg_12_1, var_12_0)
	end
end

function var_0_2.knockOff(arg_13_0, arg_13_1, arg_13_2, arg_13_3, arg_13_4)
	if not arg_13_0 or not arg_13_0.barnacles then
		return true
	end

	for iter_13_0, iter_13_1 in ipairs(arg_13_0.barnacles) do
		if iter_13_1 == arg_13_1 then
			table.remove(arg_13_0.barnacles, iter_13_0)

			break
		end
	end

	local var_13_0 = love.math.random() < 0.5 and -1 or 1

	var_0_26[#var_0_26 + 1] = {
		b = arg_13_1,
		x = arg_13_2,
		y = arg_13_3,
		s = arg_13_4 or 1,
		vx = var_13_0 * var_0_0.rand(90, 200),
		vy = var_0_0.rand(-380, -240),
		rot = arg_13_1.rot,
		vrot = var_13_0 * var_0_0.rand(6, 12),
		life = var_0_15,
		maxLife = var_0_15
	}

	var_0_28(arg_13_2, arg_13_3, arg_13_1.col, arg_13_4 or 1, 4, var_0_27)
	var_0_1.playVoice(var_0_1.sounds.canLid, 1.6 + love.math.random() * 0.25, 0.45)

	if arg_13_0.barnacles[1] then
		return false
	end

	arg_13_0.barnacles = nil
	arg_13_0.scraped = true

	return true
end

local function var_0_29(arg_14_0, arg_14_1)
	for iter_14_0 = #arg_14_0, 1, -1 do
		local var_14_0 = arg_14_0[iter_14_0]

		var_14_0.life = var_14_0.life - arg_14_1

		if var_14_0.life <= 0 then
			table.remove(arg_14_0, iter_14_0)
		else
			var_14_0.vy = var_14_0.vy + var_0_16 * arg_14_1
			var_14_0.x, var_14_0.y = var_14_0.x + var_14_0.vx * arg_14_1, var_14_0.y + var_14_0.vy * arg_14_1
			var_14_0.rot = var_14_0.rot + var_14_0.vrot * arg_14_1
		end
	end
end

function var_0_2.update(arg_15_0)
	var_0_29(var_0_24, arg_15_0)
	var_0_29(var_0_25, arg_15_0)
	var_0_29(var_0_26, arg_15_0)
	var_0_29(var_0_27, arg_15_0)
end

local var_0_30
local var_0_31
local var_0_32

local function var_0_33()
	local var_16_0 = var_0_1.images.barnacle

	if not var_0_32 then
		local var_16_1 = love.image.newImageData(var_0_4)
		local var_16_2, var_16_3 = var_16_1:getDimensions()
		local var_16_4 = var_16_2
		local var_16_5 = var_16_3
		local var_16_6 = -1
		local var_16_7 = -1

		for iter_16_0 = 0, var_16_3 - 1 do
			for iter_16_1 = 0, var_16_2 - 1 do
				local var_16_8, var_16_9, var_16_10, var_16_11 = var_16_1:getPixel(iter_16_1, iter_16_0)

				if var_16_11 > 0.08 then
					if iter_16_1 < var_16_4 then
						var_16_4 = iter_16_1
					end

					if var_16_6 < iter_16_1 then
						var_16_6 = iter_16_1
					end

					if iter_16_0 < var_16_5 then
						var_16_5 = iter_16_0
					end

					if var_16_7 < iter_16_0 then
						var_16_7 = iter_16_0
					end
				end
			end
		end

		if var_16_6 < 0 then
			var_16_4, var_16_5, var_16_6, var_16_7 = 0, 0, var_16_2 - 1, var_16_3 - 1
		end

		var_0_30, var_0_31 = (var_16_4 + var_16_6 + 1) / 2, (var_16_5 + var_16_7 + 1) / 2
		var_0_32 = math.max(var_16_6 - var_16_4 + 1, var_16_7 - var_16_5 + 1) / 2
	end

	return var_16_0, var_0_30, var_0_31, var_0_32
end

local var_0_34 = 0.1
local var_0_35 = 0.16
local var_0_36 = 0.25

local function var_0_37(arg_17_0, arg_17_1)
	local var_17_0, var_17_1, var_17_2, var_17_3 = var_0_33()
	local var_17_4 = arg_17_0.r / var_17_3 * 1.03

	love.graphics.setColor(0, 0, 0, var_0_36 * arg_17_1)
	love.graphics.draw(var_17_0, 0, 0, 0, var_17_4 * arg_17_0.flip, var_17_4 * arg_17_0.aspect, var_17_1, var_17_2)
end

local function var_0_38(arg_18_0, arg_18_1, arg_18_2)
	local var_18_0, var_18_1, var_18_2, var_18_3 = var_0_33()
	local var_18_4 = arg_18_0.r / var_18_3
	local var_18_5 = var_18_4 * arg_18_0.flip
	local var_18_6 = var_18_4 * arg_18_0.aspect

	love.graphics.setColor(arg_18_0.col[1], arg_18_0.col[2], arg_18_0.col[3], arg_18_1)
	love.graphics.draw(var_18_0, 0, 0, 0, var_18_5, var_18_6, var_18_1, var_18_2)

	if arg_18_2 and arg_18_2 > 0 then
		love.graphics.setBlendMode("add")
		love.graphics.setColor(1, 1, 1, arg_18_2 * arg_18_1)
		love.graphics.draw(var_18_0, 0, 0, 0, var_18_5, var_18_6, var_18_1, var_18_2)
		love.graphics.setBlendMode("alpha")
	end
end

local function var_0_39(arg_19_0, arg_19_1, arg_19_2)
	if arg_19_1 < 0 or arg_19_1 >= var_0_18 then
		return 0, 0, 0, 1, 1
	end

	local var_19_0 = math.exp(-arg_19_1 * 6) * (1 - arg_19_1 / var_0_18)
	local var_19_1 = arg_19_2 * 0.14 * math.exp(-arg_19_1 * 16) * math.cos(arg_19_1 * 34)

	return arg_19_2 * arg_19_0.ax * var_19_0 * math.sin(arg_19_1 * arg_19_0.fx + arg_19_0.px), arg_19_2 * arg_19_0.ay * var_19_0 * math.sin(arg_19_1 * arg_19_0.fy + arg_19_0.py), arg_19_2 * arg_19_0.ar * var_19_0 * math.sin(arg_19_1 * arg_19_0.fr + arg_19_0.pr), 1 + var_19_1, 1 - var_19_1 * 0.8
end

local function var_0_40(arg_20_0, arg_20_1, arg_20_2, arg_20_3)
	local var_20_0 = arg_20_2 * 0.18

	love.graphics.setBlendMode("add")
	love.graphics.setColor(1, 1, 1, arg_20_3)
	love.graphics.polygon("fill", arg_20_0, arg_20_1 - arg_20_2, arg_20_0 + var_20_0, arg_20_1, arg_20_0, arg_20_1 + arg_20_2, arg_20_0 - var_20_0, arg_20_1)
	love.graphics.polygon("fill", arg_20_0 - arg_20_2, arg_20_1, arg_20_0, arg_20_1 - var_20_0, arg_20_0 + arg_20_2, arg_20_1, arg_20_0, arg_20_1 + var_20_0)
	love.graphics.setBlendMode("alpha")
end

local function var_0_41(arg_21_0, arg_21_1, arg_21_2, arg_21_3, arg_21_4)
	local var_21_0 = arg_21_1 - arg_21_2 - (math.sqrt((arg_21_0.x - arg_21_3)^2 + (arg_21_0.y - arg_21_4)^2) / var_0_17 + arg_21_0.lag)
	local var_21_1 = arg_21_1 - (arg_21_0.hitAt or -10)
	local var_21_2, var_21_3, var_21_4, var_21_5, var_21_6 = var_0_39(arg_21_0, var_21_0, 1)
	local var_21_7, var_21_8, var_21_9, var_21_10, var_21_11 = var_0_39(arg_21_0, var_21_1, 1.8)

	return arg_21_0.x + var_21_2 + var_21_7, arg_21_0.y + var_21_3 + var_21_8, arg_21_0.rot + var_21_4 + var_21_9, var_21_5 * var_21_10, var_21_6 * var_21_11, var_21_0, var_21_1
end

function var_0_2.drawOn(arg_22_0)
	local var_22_0 = love.timer.getTime()
	local var_22_1 = arg_22_0.barnacleNudge or -10
	local var_22_2 = arg_22_0.nudgeX or 0
	local var_22_3 = arg_22_0.nudgeY or 0

	for iter_22_0, iter_22_1 in ipairs(arg_22_0.barnacles) do
		local var_22_4, var_22_5, var_22_6, var_22_7, var_22_8 = var_0_41(iter_22_1, var_22_0, var_22_1, var_22_2, var_22_3)

		love.graphics.push()
		love.graphics.translate(var_22_4 + iter_22_1.r * var_0_34, var_22_5 + iter_22_1.r * var_0_35)
		love.graphics.rotate(var_22_6)
		love.graphics.scale(var_22_7, var_22_8)
		var_0_37(iter_22_1, 1)
		love.graphics.pop()
	end

	for iter_22_2, iter_22_3 in ipairs(arg_22_0.barnacles) do
		local var_22_9, var_22_10, var_22_11, var_22_12, var_22_13, var_22_14, var_22_15 = var_0_41(iter_22_3, var_22_0, var_22_1, var_22_2, var_22_3)
		local var_22_16 = 0

		if var_22_14 >= 0 and var_22_14 < var_0_19 then
			var_22_16 = 0.7 * (1 - var_22_14 / var_0_19)^2
		end

		if var_22_15 >= 0 and var_22_15 < var_0_19 then
			var_22_16 = math.max(var_22_16, 0.5 * (1 - var_22_15 / var_0_19)^2)
		end

		love.graphics.push()
		love.graphics.translate(var_22_9, var_22_10)
		love.graphics.rotate(var_22_11)
		love.graphics.scale(var_22_12, var_22_13)
		var_0_38(iter_22_3, 1, var_22_16)
		love.graphics.pop()

		if var_22_14 >= 0 and var_22_14 < var_0_19 then
			local var_22_17 = math.sin(math.pi * var_22_14 / var_0_19)

			var_0_40(var_22_9 + math.cos(iter_22_3.spark) * iter_22_3.r * 0.45, var_22_10 + math.sin(iter_22_3.spark) * iter_22_3.r * 0.45, iter_22_3.r * 0.6 * var_22_17, 0.9 * var_22_17)
		end
	end

	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_42(arg_23_0, arg_23_1)
	if not arg_23_0[1] and not arg_23_1[1] then
		return
	end

	for iter_23_0 = 1, 2 do
		for iter_23_1, iter_23_2 in ipairs(arg_23_0) do
			local var_23_0 = math.min(1, iter_23_2.life / 0.3)
			local var_23_1 = iter_23_2.b.r * iter_23_2.s

			love.graphics.push()

			if iter_23_0 == 1 then
				love.graphics.translate(iter_23_2.x + var_23_1 * var_0_34, iter_23_2.y + var_23_1 * var_0_35)
			else
				love.graphics.translate(iter_23_2.x, iter_23_2.y)
			end

			love.graphics.rotate(iter_23_2.rot)
			love.graphics.scale(iter_23_2.s, iter_23_2.s)

			if iter_23_0 == 1 then
				var_0_37(iter_23_2.b, var_23_0)
			else
				var_0_38(iter_23_2.b, var_23_0)
			end

			love.graphics.pop()
		end
	end

	for iter_23_3, iter_23_4 in ipairs(arg_23_1) do
		local var_23_2 = math.min(1, iter_23_4.life / 0.25)
		local var_23_3 = math.cos(iter_23_4.rot)
		local var_23_4 = math.sin(iter_23_4.rot)
		local var_23_5 = iter_23_4.size

		love.graphics.setColor(iter_23_4.col[1], iter_23_4.col[2], iter_23_4.col[3], var_23_2)
		love.graphics.polygon("fill", iter_23_4.x + var_23_3 * var_23_5, iter_23_4.y + var_23_4 * var_23_5, iter_23_4.x - var_23_4 * var_23_5 * 0.8, iter_23_4.y + var_23_3 * var_23_5 * 0.8, iter_23_4.x - var_23_3 * var_23_5 * 0.7, iter_23_4.y - var_23_4 * var_23_5 * 0.7)
	end

	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_2.drawFlying()
	var_0_42(var_0_24, var_0_25)
end

function var_0_2.drawLoose()
	var_0_42(var_0_26, var_0_27)
end

return var_0_2
