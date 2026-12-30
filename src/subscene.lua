local var_0_0 = require("sketch")
local var_0_1 = require("util")
local var_0_2 = require("resources")
local var_0_3 = require("floatingtext")
local var_0_4 = require("viewport")
local var_0_5 = {}
local var_0_6 = 30
local var_0_7 = 2
local var_0_8 = {}
local var_0_9 = 0
local var_0_10 = {}

local function var_0_11(arg_1_0, arg_1_1, arg_1_2, arg_1_3, arg_1_4, arg_1_5, arg_1_6, arg_1_7, arg_1_8, arg_1_9, arg_1_10)
	if not arg_1_8 or not arg_1_8.bottom and not arg_1_8.right then
		var_0_0.dashedRect(arg_1_0, arg_1_1, arg_1_2, arg_1_3, arg_1_4, arg_1_5, arg_1_6, arg_1_7)

		return
	end

	local var_1_0 = arg_1_8.right and arg_1_9 or arg_1_0 + arg_1_2
	local var_1_1 = arg_1_8.bottom and arg_1_10 or arg_1_1 + arg_1_3

	for iter_1_0 = 1, arg_1_7 or 1 do
		var_0_0.dashedLine(arg_1_0, arg_1_1, var_1_0, arg_1_1, arg_1_4, arg_1_5, arg_1_6)

		if not arg_1_8.right then
			var_0_0.dashedLine(arg_1_0 + arg_1_2, arg_1_1, arg_1_0 + arg_1_2, var_1_1, arg_1_4, arg_1_5, arg_1_6)
		end

		if not arg_1_8.bottom then
			var_0_0.dashedLine(var_1_0, arg_1_1 + arg_1_3, arg_1_0, arg_1_1 + arg_1_3, arg_1_4, arg_1_5, arg_1_6)
		end

		var_0_0.dashedLine(arg_1_0, var_1_1, arg_1_0, arg_1_1, arg_1_4, arg_1_5, arg_1_6)
	end
end

local function var_0_12(arg_2_0, arg_2_1, arg_2_2, arg_2_3)
	local var_2_0 = 16
	local var_2_1 = 16
	local var_2_2 = arg_2_2 - 32
	local var_2_3 = arg_2_3 - 32

	math.randomseed(arg_2_0)
	var_0_1.setInk(0.55)
	love.graphics.setLineWidth(2)
	var_0_11(var_2_0, var_2_1, var_2_2, var_2_3, 14, 8, 0.6, 2, arg_2_1, arg_2_2, arg_2_3)
	var_0_1.setInk(0.22)
	love.graphics.setLineWidth(1.2)
	var_0_11(var_2_0 + 7, var_2_1 + 7, var_2_2 - 14, var_2_3 - 14, 10, 6, 0.4, 1, arg_2_1, arg_2_2, arg_2_3)
	love.graphics.setLineWidth(1.6)
end

local function var_0_13(arg_3_0, arg_3_1)
	return arg_3_0 * 4 + (arg_3_1 and arg_3_1.bottom and 1 or 0) + (arg_3_1 and arg_3_1.right and 2 or 0)
end

local function var_0_14(arg_4_0)
	for iter_4_0, iter_4_1 in ipairs(arg_4_0.strips) do
		iter_4_1.canvas:release()
	end
end

local function var_0_15(arg_5_0, arg_5_1, arg_5_2)
	local var_5_0, var_5_1 = love.graphics.transformPoint(0, 0)
	local var_5_2, var_5_3 = love.graphics.transformPoint(1, 1)

	return math.abs(var_5_0 - arg_5_0) < 0.0001 and math.abs(var_5_1 - arg_5_1) < 0.0001 and math.abs(var_5_2 - arg_5_0 - arg_5_2) < 0.0001 and math.abs(var_5_3 - arg_5_1 - arg_5_2) < 0.0001
end

local function var_0_16(arg_6_0, arg_6_1, arg_6_2, arg_6_3, arg_6_4)
	local var_6_0 = math.floor(arg_6_3)
	local var_6_1 = math.floor(arg_6_4)
	local var_6_2 = math.ceil(arg_6_3 + arg_6_0 * arg_6_2)
	local var_6_3 = math.ceil(arg_6_4 + arg_6_1 * arg_6_2)
	local var_6_4 = math.ceil(arg_6_4 + var_0_6 * arg_6_2)
	local var_6_5 = math.floor(arg_6_4 + (arg_6_1 - var_0_6) * arg_6_2)
	local var_6_6 = math.ceil(arg_6_3 + var_0_6 * arg_6_2)
	local var_6_7 = math.floor(arg_6_3 + (arg_6_0 - var_0_6) * arg_6_2)

	return {
		{
			var_6_0,
			var_6_1,
			var_6_2 - var_6_0,
			var_6_4 - var_6_1
		},
		{
			var_6_0,
			var_6_5,
			var_6_2 - var_6_0,
			var_6_3 - var_6_5
		},
		{
			var_6_0,
			var_6_4,
			var_6_6 - var_6_0,
			var_6_5 - var_6_4
		},
		{
			var_6_7,
			var_6_4,
			var_6_2 - var_6_7,
			var_6_5 - var_6_4
		}
	}
end

local function var_0_17(arg_7_0)
	local var_7_0 = math.random
	local var_7_1 = 0

	function math.random(...)
		var_7_1 = var_7_1 + 1

		return var_7_0(...)
	end

	arg_7_0()

	math.random = var_7_0

	return var_7_1
end

local function var_0_18(arg_9_0)
	while var_0_9 > var_0_7 do
		local var_9_0
		local var_9_1

		for iter_9_0, iter_9_1 in pairs(var_0_8) do
			if iter_9_0 ~= arg_9_0 and (not var_9_1 or var_9_1 > iter_9_1.used) then
				var_9_0, var_9_1 = iter_9_0, iter_9_1.used
			end
		end

		if not var_9_0 then
			break
		end

		var_0_14(var_0_8[var_9_0])

		var_0_8[var_9_0] = nil
		var_0_9 = var_0_9 - 1
	end
end

local function var_0_19(arg_10_0, arg_10_1)
	local var_10_0, var_10_1 = var_0_4.dims()
	local var_10_2 = var_0_4.scale()
	local var_10_3, var_10_4 = var_0_4.contentRect()
	local var_10_5 = {
		nRand = 0,
		strips = {},
		W = var_10_0,
		H = var_10_1,
		s = var_10_2,
		ox = var_10_3,
		oy = var_10_4
	}

	love.graphics.push("all")

	for iter_10_0, iter_10_1 in ipairs(var_0_16(var_10_0, var_10_1, var_10_2, var_10_3, var_10_4)) do
		if iter_10_1[3] > 0 and iter_10_1[4] > 0 then
			local var_10_6 = love.graphics.newCanvas(iter_10_1[3], iter_10_1[4])

			love.graphics.setCanvas(var_10_6)
			love.graphics.clear(0, 0, 0, 0)
			love.graphics.setBlendMode("alpha")
			love.graphics.origin()
			love.graphics.translate(var_10_3 - iter_10_1[1], var_10_4 - iter_10_1[2])
			love.graphics.scale(var_10_2, var_10_2)

			if iter_10_0 == 1 then
				var_10_5.nRand = var_0_17(function()
					var_0_12(arg_10_0, arg_10_1, var_10_0, var_10_1)
				end)
			else
				var_0_12(arg_10_0, arg_10_1, var_10_0, var_10_1)
			end

			table.insert(var_10_5.strips, {
				canvas = var_10_6,
				x = iter_10_1[1],
				y = iter_10_1[2]
			})
		end
	end

	love.graphics.pop()

	local var_10_7 = var_0_13(arg_10_0, arg_10_1)

	if var_0_8[var_10_7] then
		var_0_14(var_0_8[var_10_7])
	else
		var_0_9 = var_0_9 + 1
	end

	var_10_5.used = love.timer.getTime()
	var_0_8[var_10_7] = var_10_5

	var_0_18(var_10_7)
end

function var_0_5.bakePending()
	for iter_12_0, iter_12_1 in pairs(var_0_10) do
		var_0_10[iter_12_0] = nil

		var_0_19(iter_12_1[1], iter_12_1[2])
	end
end

local function var_0_20(arg_13_0, arg_13_1)
	arg_13_0.used = love.timer.getTime()

	love.graphics.push()
	love.graphics.origin()

	local var_13_0, var_13_1 = love.graphics.getBlendMode()

	love.graphics.setBlendMode("alpha", "premultiplied")
	love.graphics.setColor(1, 1, 1, 1)

	for iter_13_0, iter_13_1 in ipairs(arg_13_0.strips) do
		love.graphics.draw(iter_13_1.canvas, iter_13_1.x, iter_13_1.y)
	end

	love.graphics.setBlendMode(var_13_0, var_13_1)
	love.graphics.pop()
	var_0_1.setInk(0.22)
	love.graphics.setLineWidth(1.6)
	math.randomseed(arg_13_1)

	for iter_13_2 = 1, arg_13_0.nRand do
		math.random()
	end
end

function var_0_5.drawFrame(arg_14_0, arg_14_1)
	local var_14_0, var_14_1 = var_0_4.dims()
	local var_14_2 = var_0_4.scale()
	local var_14_3, var_14_4 = var_0_4.contentRect()

	if not var_0_15(var_14_3, var_14_4, var_14_2) then
		var_0_12(arg_14_0, arg_14_1, var_14_0, var_14_1)

		return
	end

	local var_14_5 = var_0_13(arg_14_0, arg_14_1)
	local var_14_6 = var_0_8[var_14_5]

	if not var_14_6 or var_14_6.W ~= var_14_0 or var_14_6.H ~= var_14_1 or var_14_6.s ~= var_14_2 or var_14_6.ox ~= var_14_3 or var_14_6.oy ~= var_14_4 then
		var_0_12(arg_14_0, arg_14_1, var_14_0, var_14_1)

		if not var_0_10[var_14_5] then
			var_0_10[var_14_5] = {
				arg_14_0,
				arg_14_1
			}
		end

		return
	end

	var_0_20(var_14_6, arg_14_0)
end

function var_0_5.drawTitle(arg_15_0, arg_15_1, arg_15_2, arg_15_3, arg_15_4, arg_15_5)
	local var_15_0 = var_0_4.dims()

	arg_15_5 = arg_15_5 or var_0_2.fonts.huge

	local var_15_1 = arg_15_5:getWidth(arg_15_0)

	var_0_3.draw(arg_15_0, arg_15_5, arg_15_3 or var_15_0 / 2 - var_15_1 / 2, arg_15_1 + arg_15_5:getHeight() / 2, var_0_1.INK, arg_15_4 or 1, 0, arg_15_2)
end

var_0_5.BACK_W, var_0_5.BACK_H = 200, 50

function var_0_5.drawFooter(arg_16_0, arg_16_1, arg_16_2)
	if require("input").padActive() then
		return
	end

	var_0_1.setInk(0.25)
	love.graphics.setFont(var_0_2.fonts.tiny)
	love.graphics.printf(arg_16_2 or require("i18n").t("panel.esc_back"), 0, arg_16_1 - 22, arg_16_0, "center")
end

return var_0_5
