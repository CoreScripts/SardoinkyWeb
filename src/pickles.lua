local var_0_0 = require("state")
local var_0_1 = require("resources")
local var_0_2 = {}

var_0_2.CHANCE = 0.01
var_0_2.LUCK = 0.1
var_0_2.BITES = 5

local var_0_3 = 0.8
local var_0_4 = 1.5
local var_0_5 = 0.2
local var_0_6 = 6
local var_0_7 = 6
local var_0_8 = 18
local var_0_9 = {
	0.17,
	0.25,
	0.12
}
local var_0_10 = {
	0.8,
	0.86,
	0.52
}

function var_0_2.species()
	local var_1_0 = require("i18n").t

	return {
		id = "pickle",
		rarity = "common",
		bendy = true,
		sprite = "pickle",
		noTag = true,
		size = 0.85,
		value = 0,
		plain = true,
		name = var_1_0("sentinel.pickle"),
		desc = var_1_0("sentinel.pickle_desc")
	}
end

function var_0_2.rolls()
	return require("upgrades").isOwned("pan_pickles") and not require("net").started and love.math.random() < var_0_2.CHANCE
end

function var_0_2.held()
	return 0, false, false
end

var_0_2.rolling = nil

function var_0_2.free()
	return (var_0_0.pickleLuck or 0) - var_0_2.held()
end

local function var_0_11()
	if var_0_2.rolling ~= nil then
		return var_0_2.rolling
	end

	local var_5_0, var_5_1, var_5_2 = var_0_2.held()

	if var_5_2 then
		return var_5_1
	end

	return var_5_0 < (var_0_0.pickleLuck or 0)
end

function var_0_2.luckOdds()
	return var_0_11() and 1 + var_0_2.LUCK or 1
end

function var_0_2.luckFill()
	return var_0_11() and 1 + var_0_2.LUCK * var_0_3 or 1
end

function var_0_2.eat()
	var_0_0.pickleLuck = (var_0_0.pickleLuck or 0) + 1

	require("save").markDirty()
end

function var_0_2.used()
	var_0_0.pickleLuck = math.max(0, (var_0_0.pickleLuck or 0) - 1)

	require("save").markDirty()
end

local function var_0_12()
	local var_10_0 = var_0_1.spriteBounds[var_0_1.images.pickle]

	return var_10_0.x, var_10_0.x + var_10_0.w, var_10_0.y + var_10_0.h / 2, var_10_0.h / 2
end

local function var_0_13(arg_11_0)
	local var_11_0, var_11_1 = var_0_12()

	return var_11_1 - (var_11_1 - var_11_0) * arg_11_0 / var_0_2.BITES
end

function var_0_2.biteSpot(arg_12_0)
	local var_12_0, var_12_1, var_12_2 = var_0_12()

	return (var_0_13(arg_12_0 - 1) + var_0_13(arg_12_0)) / 2, var_12_2
end

function var_0_2.biteOut(arg_13_0, arg_13_1)
	local var_13_0, var_13_1, var_13_2, var_13_3 = var_0_12()
	local var_13_4 = var_13_3 * var_0_4
	local var_13_5 = var_13_3 * var_0_5
	local var_13_6 = var_0_13(arg_13_1)
	local var_13_7 = var_13_6 + var_13_4
	local var_13_8 = math.asin(var_13_3 / var_13_4) * 0.85
	local var_13_9 = {}

	for iter_13_0 = 0, var_0_6 - 1 do
		local var_13_10 = -var_13_8 + 2 * var_13_8 * iter_13_0 / (var_0_6 - 1)

		var_13_9[#var_13_9 + 1] = {
			var_13_7 - var_13_4 * math.cos(var_13_10),
			var_13_2 + var_13_4 * math.sin(var_13_10)
		}
	end

	local var_13_11 = var_13_6 - var_13_5 - var_0_8 - 1

	arg_13_0:mapPixel(function(arg_14_0, arg_14_1, arg_14_2, arg_14_3, arg_14_4, arg_14_5)
		local var_14_0 = arg_14_0 + 0.5
		local var_14_1 = arg_14_1 + 0.5

		if arg_14_5 == 0 or var_14_0 < var_13_11 then
			return arg_14_2, arg_14_3, arg_14_4, arg_14_5
		end

		if var_14_0 > var_13_7 + 1 then
			return 0, 0, 0, 0
		end

		local var_14_2 = var_14_0 - var_13_7
		local var_14_3 = var_14_1 - var_13_2
		local var_14_4 = math.min(var_13_7 - var_14_0, math.sqrt(var_14_2 * var_14_2 + var_14_3 * var_14_3) - var_13_4)

		for iter_14_0 = 1, var_0_6 do
			local var_14_5 = var_13_9[iter_14_0]
			local var_14_6 = var_14_0 - var_14_5[1]
			local var_14_7 = var_14_1 - var_14_5[2]

			var_14_4 = math.min(var_14_4, math.sqrt(var_14_6 * var_14_6 + var_14_7 * var_14_7) - var_13_5)
		end

		if var_14_4 <= -0.5 then
			return 0, 0, 0, 0
		end

		if var_14_4 < var_0_7 then
			arg_14_2, arg_14_3, arg_14_4 = var_0_9[1], var_0_9[2], var_0_9[3]
		elseif var_14_4 < var_0_8 and arg_14_2 + arg_14_3 + arg_14_4 > 0.75 then
			local var_14_8 = 1 - (var_14_4 - var_0_7) / (var_0_8 - var_0_7)

			arg_14_2 = arg_14_2 + (var_0_10[1] - arg_14_2) * var_14_8
			arg_14_3 = arg_14_3 + (var_0_10[2] - arg_14_3) * var_14_8
			arg_14_4 = arg_14_4 + (var_0_10[3] - arg_14_4) * var_14_8
		end

		return arg_14_2, arg_14_3, arg_14_4, arg_14_5 * math.min(1, var_14_4 + 0.5)
	end)
end

function var_0_2.art(arg_15_0)
	if arg_15_0 <= 0 then
		return "pickle"
	end

	local var_15_0 = "pickle_bite" .. arg_15_0

	if not var_0_1.images[var_15_0] then
		local var_15_1 = love.image.newImageData("assets/sprites/fish/pickle.png")

		var_0_2.biteOut(var_15_1, arg_15_0)

		local var_15_2 = love.graphics.newImage(var_15_1, {
			mipmaps = false
		})

		var_0_1.spriteBounds[var_15_2] = var_0_1.alphaBounds(var_15_1)

		var_15_1:release()

		var_0_1.images[var_15_0] = var_15_2
	end

	return var_15_0
end

return var_0_2
