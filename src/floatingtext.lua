local var_0_0 = require("utf8")
local var_0_1 = require("util")
local var_0_2 = {}
local var_0_3 = "¢"
local var_0_4 = 0.04
local var_0_5 = 0.28
local var_0_6 = 512

var_0_2.LETTER_INTRO_STAGGER = var_0_4
var_0_2.LETTER_INTRO_DUR = var_0_5

local function var_0_7(arg_1_0, arg_1_1, arg_1_2)
	if type(arg_1_0) == "function" then
		return arg_1_0(arg_1_1, arg_1_2)
	end

	if arg_1_0.rainbow then
		return var_0_1.rainbow(((arg_1_1 - 1) * 0.09 - arg_1_2 * 0.06) % 1)
	end

	local var_1_0 = (1 + math.cos(((arg_1_1 - 1) * 0.11 - arg_1_2 * 0.55) * math.pi * 2)) / 2
	local var_1_1 = arg_1_0[1]
	local var_1_2 = arg_1_0[2]

	return var_0_1.lerp(var_1_1[1], var_1_2[1], var_1_0), var_0_1.lerp(var_1_1[2], var_1_2[2], var_1_0), var_0_1.lerp(var_1_1[3], var_1_2[3], var_1_0)
end

local var_0_8 = {}
local var_0_9 = 0

function var_0_2.flushCache()
	var_0_8, var_0_9 = {}, 0
end

local function var_0_10(arg_3_0, arg_3_1)
	local var_3_0 = var_0_8[arg_3_0] and var_0_8[arg_3_0][arg_3_1]

	if var_3_0 then
		return var_3_0
	end

	if var_0_9 >= var_0_6 then
		var_0_2.flushCache()
	end

	var_0_8[arg_3_0] = var_0_8[arg_3_0] or {}

	local var_3_1 = {}

	for iter_3_0 in var_0_0.codes(arg_3_1) do
		local var_3_2 = var_0_0.offset(arg_3_1, 2, iter_3_0) or #arg_3_1 + 1
		local var_3_3 = arg_3_1:sub(iter_3_0, var_3_2 - 1)

		table.insert(var_3_1, var_3_3)
		table.insert(var_3_1, arg_3_0:getWidth(var_3_3))
	end

	var_0_8[arg_3_0][arg_3_1] = var_3_1
	var_0_9 = var_0_9 + 1

	return var_3_1
end

function var_0_2.introTime(arg_4_0)
	return (var_0_0.len(arg_4_0) or #arg_4_0) * var_0_4
end

local function var_0_11(arg_5_0)
	if arg_5_0 >= 1 then
		return 1, 0, 1
	end

	return var_0_1.easeOutBack(arg_5_0), (arg_5_0 - 1) * 10, math.min(1, arg_5_0 * 2.5)
end

local function var_0_12(arg_6_0, arg_6_1, arg_6_2, arg_6_3)
	local var_6_0 = math.sin(arg_6_1 * 3.4 + arg_6_0 * 0.85 + arg_6_2) * 1.6 * arg_6_3
	local var_6_1 = math.sin(arg_6_1 * 2.3 + arg_6_0 * 0.55 + arg_6_2) * 0.045 * arg_6_3

	return var_6_0, var_6_1
end

function var_0_2.draw(arg_7_0, arg_7_1, arg_7_2, arg_7_3, arg_7_4, arg_7_5, arg_7_6, arg_7_7, arg_7_8, arg_7_9)
	love.graphics.setFont(arg_7_1)

	local var_7_0 = love.timer.getTime()
	local var_7_1 = arg_7_1:getHeight() / 2
	local var_7_2 = arg_7_9 or 1
	local var_7_3 = var_0_10(arg_7_1, arg_7_0)

	for iter_7_0 = 1, #var_7_3 / 2 do
		local var_7_4 = var_7_3[iter_7_0 * 2 - 1]
		local var_7_5 = var_7_3[iter_7_0 * 2]
		local var_7_6 = arg_7_7 and (arg_7_7 - (iter_7_0 - 1) * var_0_4) / var_0_5 or 1

		if var_7_4 ~= " " and var_7_6 > 0 then
			local var_7_7, var_7_8, var_7_9 = var_0_11(var_7_6)
			local var_7_10 = 0
			local var_7_11 = 0

			if arg_7_6 and var_7_4 ~= var_0_3 then
				var_7_10, var_7_11 = var_0_12(iter_7_0, var_7_0, arg_7_6, var_7_2)
			end

			local var_7_12
			local var_7_13
			local var_7_14

			if arg_7_8 then
				var_7_12, var_7_13, var_7_14 = var_0_7(arg_7_8, iter_7_0, var_7_0)
			else
				var_7_12, var_7_13, var_7_14 = arg_7_4[1], arg_7_4[2], arg_7_4[3]
			end

			love.graphics.setColor(var_7_12, var_7_13, var_7_14, arg_7_5 * var_7_9)
			love.graphics.print(var_7_4, arg_7_2 + var_7_5 / 2, arg_7_3 + var_7_10 + var_7_8, var_7_11, var_7_7, var_7_7, var_7_5 / 2, var_7_1)
		end

		arg_7_2 = arg_7_2 + var_7_5
	end
end

local var_0_13 = {}

function var_0_2.bannerLine(arg_8_0, arg_8_1, arg_8_2, arg_8_3, arg_8_4, arg_8_5)
	local var_8_0, var_8_1, var_8_2, var_8_3 = love.graphics.getColor()

	var_0_13[1], var_0_13[2], var_0_13[3] = var_8_0, var_8_1, var_8_2

	var_0_2.draw(arg_8_0, arg_8_1, (arg_8_3 - arg_8_1:getWidth(arg_8_0)) / 2, arg_8_2 + arg_8_1:getHeight() / 2, var_0_13, var_8_3, arg_8_5, arg_8_4)
	love.graphics.setColor(var_8_0, var_8_1, var_8_2, var_8_3)
end

local var_0_14 = {
	suffixEnd = 0,
	suffixStart = 0,
	suffix = {
		1,
		1,
		1
	}
}

local function var_0_15(arg_9_0)
	local var_9_0 = arg_9_0 > var_0_14.suffixStart and arg_9_0 <= var_0_14.suffixEnd and var_0_14.suffix or var_0_14.base

	return var_9_0[1], var_9_0[2], var_9_0[3]
end

function var_0_2.drawMoney(arg_10_0, arg_10_1, arg_10_2, arg_10_3, arg_10_4, arg_10_5, arg_10_6, arg_10_7)
	local var_10_0, var_10_1, var_10_2 = var_0_1.moneyParts(arg_10_0)

	if var_10_2 then
		var_10_0 = var_10_0 .. " "
	end

	local var_10_3 = var_10_0 .. var_10_1 .. var_0_3

	if var_10_2 then
		var_0_14.suffixStart, var_0_14.suffixEnd, var_0_14.base = #var_10_0, #var_10_0 + #var_10_1, arg_10_4

		for iter_10_0 = 1, 3 do
			var_0_14.suffix[iter_10_0] = var_0_1.lerp(var_10_2[iter_10_0], 1, arg_10_7 or 0)
		end
	end

	var_0_2.draw(var_10_3, arg_10_1, arg_10_2 - arg_10_1:getWidth(var_10_3) / 2, arg_10_3, arg_10_4, arg_10_5, arg_10_6, nil, var_10_2 and var_0_15 or nil)
end

return var_0_2
