local var_0_0 = require("resources")
local var_0_1 = require("util")
local var_0_2 = {}
local var_0_3 = 0.33
local var_0_4 = 56
local var_0_5 = 24
local var_0_6 = {
	0.2,
	0.23,
	0.18,
	0.22,
	0.19,
	0.21
}
local var_0_7 = 0.35
local var_0_8 = 0.95
local var_0_9 = 0.18
local var_0_10 = 0.34

local function var_0_11(arg_1_0)
	return math.max(2, math.floor((arg_1_0 - var_0_5 * 2) / var_0_4) + 1)
end

local function var_0_12(arg_2_0, arg_2_1, arg_2_2)
	return var_0_5 + (arg_2_0 - 1) * ((arg_2_2 - var_0_5 * 2) / (arg_2_1 - 1))
end

local function var_0_13(arg_3_0)
	return var_0_6[(arg_3_0 - 1) % #var_0_6 + 1]
end

local function var_0_14(arg_4_0, arg_4_1)
	if arg_4_0 >= var_0_8 then
		return 0, 1, 1, 1
	end

	local var_4_0 = 0.22
	local var_4_1 = 0.28
	local var_4_2 = var_0_8 - var_4_0 - var_4_1

	if arg_4_0 < var_4_0 then
		local var_4_3 = arg_4_0 / var_4_0

		return var_4_3 * var_4_3 * (arg_4_1 + 60), 1 + 0.4 * var_4_3, 1 - 0.18 * var_4_3, 1
	elseif arg_4_0 < var_4_0 + var_4_1 then
		return arg_4_1 + 60, 1.4, 0.82, 1
	else
		local var_4_4 = (arg_4_0 - var_4_0 - var_4_1) / var_4_2
		local var_4_5 = var_0_1.easeOutBack(var_4_4)
		local var_4_6 = math.max(0, (var_4_4 - 0.65) / 0.35)
		local var_4_7 = math.sin(var_4_6 * math.pi)
		local var_4_8 = 1.4 - 0.4 * var_4_4 - 0.18 * var_4_7
		local var_4_9 = 0.82 + 0.18 * var_4_4 + 0.2 * var_4_7

		return (arg_4_1 + 60) * (1 - var_4_5), var_4_8, var_4_9, 1
	end
end

local function var_0_15(arg_5_0)
	if arg_5_0 >= var_0_7 then
		return 0, 0, 0
	end

	local var_5_0 = arg_5_0 / var_0_7

	return math.sin(var_5_0 * math.pi), math.sin(var_5_0 * math.pi * 4) * (1 - var_5_0), (1 - var_5_0) * (1 - var_5_0)
end

local function var_0_16(arg_6_0, arg_6_1, arg_6_2, arg_6_3, arg_6_4, arg_6_5)
	if (arg_6_0.diveT[arg_6_1] or math.huge) < var_0_8 then
		return false
	end

	local var_6_0 = var_0_11(arg_6_4)

	if var_6_0 < arg_6_1 then
		return false
	end

	local var_6_1 = var_0_0.images.herring
	local var_6_2 = var_6_1:getWidth()
	local var_6_3 = var_6_1:getHeight()
	local var_6_4 = var_0_13(arg_6_1)
	local var_6_5 = var_6_2 * var_6_4
	local var_6_6 = var_0_12(arg_6_1, var_6_0, arg_6_4)
	local var_6_7 = arg_6_5 + var_6_5 * (0.5 - var_0_3)
	local var_6_8 = var_6_3 * var_6_4 / 2

	return arg_6_2 >= var_6_6 - var_6_8 and arg_6_2 <= var_6_6 + var_6_8 and arg_6_3 >= var_6_7 - var_6_5 / 2 and arg_6_3 <= arg_6_5
end

function var_0_2.new()
	return {
		nextBeatT = 0,
		danceT = {},
		diveT = {}
	}
end

local function var_0_17(arg_8_0, arg_8_1)
	local var_8_0 = {}

	for iter_8_0 = 1, arg_8_1 do
		if arg_8_0.danceT[iter_8_0] >= var_0_7 then
			table.insert(var_8_0, iter_8_0)
		end
	end

	if #var_8_0 > 0 then
		return var_8_0[love.math.random(#var_8_0)]
	end

	return love.math.random(arg_8_1)
end

function var_0_2.update(arg_9_0, arg_9_1, arg_9_2, arg_9_3)
	local var_9_0 = var_0_11(arg_9_2)

	for iter_9_0 = 1, var_9_0 do
		arg_9_0.danceT[iter_9_0] = arg_9_0.danceT[iter_9_0] or math.huge
		arg_9_0.diveT[iter_9_0] = arg_9_0.diveT[iter_9_0] or math.huge
	end

	if var_0_0.musicPlaying() and arg_9_3 >= arg_9_0.nextBeatT then
		arg_9_0.nextBeatT = arg_9_3 + var_0_9 + love.math.random() * (var_0_10 - var_0_9)
		arg_9_0.danceT[var_0_17(arg_9_0, var_9_0)] = 0
	end

	for iter_9_1 = 1, var_9_0 do
		arg_9_0.danceT[iter_9_1] = arg_9_0.danceT[iter_9_1] + arg_9_1
		arg_9_0.diveT[iter_9_1] = arg_9_0.diveT[iter_9_1] + arg_9_1
	end
end

function var_0_2.draw(arg_10_0, arg_10_1, arg_10_2, arg_10_3)
	local var_10_0 = var_0_0.images.herring
	local var_10_1 = var_10_0:getWidth()
	local var_10_2 = var_10_0:getHeight()
	local var_10_3 = var_0_11(arg_10_1)

	for iter_10_0 = 1, var_10_3 do
		local var_10_4, var_10_5, var_10_6 = var_0_15(arg_10_0.danceT[iter_10_0] or math.huge)
		local var_10_7 = var_0_13(iter_10_0) * (1 + var_10_6 * 0.08)
		local var_10_8 = iter_10_0 % 2 == 0 and -1 or 1
		local var_10_9 = iter_10_0 * 0.83
		local var_10_10 = var_10_1 * var_10_7
		local var_10_11 = var_0_12(iter_10_0, var_10_3, arg_10_1)
		local var_10_12 = arg_10_2 + var_10_10 * (0.5 - var_0_3)
		local var_10_13 = math.sin(arg_10_3 * 2.4 + var_10_9) * 5 - var_10_4 * 14
		local var_10_14 = math.sin(arg_10_3 * 3.2 + var_10_9 * 1.3) * 0.14 + var_10_5 * 0.35
		local var_10_15, var_10_16, var_10_17, var_10_18 = var_0_14(arg_10_0.diveT[iter_10_0] or math.huge, var_10_10)

		love.graphics.setColor(1, 1, 1, var_10_18)
		love.graphics.push()
		love.graphics.translate(var_10_11, var_10_12 + var_10_13 + var_10_15)
		love.graphics.rotate(-math.pi / 2 + var_10_14)
		love.graphics.scale(var_10_8 * var_10_7 * var_10_16, var_10_7 * var_10_17)
		love.graphics.draw(var_10_0, 0, 0, 0, 1, 1, var_10_1 / 2, var_10_2 / 2)
		love.graphics.pop()
	end
end

function var_0_2.hovering(arg_11_0, arg_11_1, arg_11_2, arg_11_3, arg_11_4)
	for iter_11_0 = 1, var_0_11(arg_11_1) do
		if var_0_16(arg_11_0, iter_11_0, arg_11_3, arg_11_4, arg_11_1, arg_11_2) then
			return true
		end
	end

	return false
end

function var_0_2.mousepressed(arg_12_0, arg_12_1, arg_12_2, arg_12_3, arg_12_4, arg_12_5)
	if arg_12_3 ~= 1 then
		return false
	end

	for iter_12_0 = 1, var_0_11(arg_12_4) do
		if var_0_16(arg_12_0, iter_12_0, arg_12_1, arg_12_2, arg_12_4, arg_12_5) then
			arg_12_0.diveT[iter_12_0] = 0

			var_0_0.playSfx(var_0_0.sounds.fishPlop, true, 0.15)

			return true
		end
	end

	return false
end

return var_0_2
