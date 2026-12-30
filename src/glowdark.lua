local var_0_0 = {}
local var_0_1 = 0.62
local var_0_2 = {
	0.02,
	0.03,
	0.08
}
local var_0_3 = 1.6
local var_0_4 = 2.5
local var_0_5 = 0.8
local var_0_6 = 9
local var_0_7 = {
	1,
	0.92,
	0.5
}
local var_0_8 = 18
local var_0_9 = 2.2
local var_0_10 = 14
local var_0_11 = 0
local var_0_12 = 0
local var_0_13 = {}
local var_0_14

function var_0_0.softDot()
	if not var_0_14 then
		local var_1_0 = 64
		local var_1_1 = love.image.newImageData(var_1_0, var_1_0)

		var_1_1:mapPixel(function(arg_2_0, arg_2_1)
			local var_2_0 = (arg_2_0 + 0.5) / var_1_0 * 2 - 1
			local var_2_1 = (arg_2_1 + 0.5) / var_1_0 * 2 - 1
			local var_2_2 = math.max(0, 1 - math.sqrt(var_2_0 * var_2_0 + var_2_1 * var_2_1))

			return 1, 1, 1, var_2_2 * var_2_2
		end)

		var_0_14 = love.graphics.newImage(var_1_1)
	end

	return var_0_14
end

function var_0_0.level()
	return var_0_11
end

local function var_0_15(arg_4_0, arg_4_1)
	return {
		x = arg_4_0 * (0.06 + 0.88 * math.random()),
		y = arg_4_1 * (0.08 + 0.8 * math.random()),
		heading = math.random() * math.pi * 2,
		turn = (math.random() - 0.5) * 1.2,
		blinkHz = 0.25 + math.random() * 0.35,
		phase = math.random() * math.pi * 2
	}
end

local function var_0_16(arg_5_0, arg_5_1)
	var_0_13 = {}

	for iter_5_0 = 1, var_0_6 do
		var_0_13[iter_5_0] = var_0_15(arg_5_0, arg_5_1)
	end
end

local function var_0_17(arg_6_0, arg_6_1, arg_6_2, arg_6_3)
	arg_6_0.turn = arg_6_0.turn + (math.random() - 0.5) * arg_6_1 * 2
	arg_6_0.turn = math.max(-1.2, math.min(1.2, arg_6_0.turn))
	arg_6_0.heading = arg_6_0.heading + arg_6_0.turn * arg_6_1
	arg_6_0.x = arg_6_0.x + math.cos(arg_6_0.heading) * var_0_10 * arg_6_1
	arg_6_0.y = arg_6_0.y + math.sin(arg_6_0.heading) * var_0_10 * arg_6_1

	if arg_6_0.x < 0 or arg_6_2 < arg_6_0.x or arg_6_0.y < 0 or arg_6_3 < arg_6_0.y then
		arg_6_0.heading = math.atan2(arg_6_3 / 2 - arg_6_0.y, arg_6_2 / 2 - arg_6_0.x)
	end
end

function var_0_0.update(arg_7_0, arg_7_1, arg_7_2, arg_7_3, arg_7_4)
	if arg_7_1 then
		var_0_11 = math.min(1, var_0_11 + arg_7_0 * var_0_3)
	else
		var_0_11 = math.max(0, var_0_11 - arg_7_0 * var_0_4)
	end

	if arg_7_2 then
		if var_0_12 == 0 then
			var_0_16(arg_7_3, arg_7_4)
		end

		var_0_12 = math.min(1, var_0_12 + arg_7_0 * var_0_5)
	else
		var_0_12 = math.max(0, var_0_12 - arg_7_0 * var_0_4)
	end

	if var_0_12 <= 0 then
		return
	end

	for iter_7_0, iter_7_1 in ipairs(var_0_13) do
		var_0_17(iter_7_1, arg_7_0, arg_7_3, arg_7_4)
	end
end

function var_0_0.clear()
	var_0_11, var_0_12, var_0_13 = 0, 0, {}
end

function var_0_0.drawDim()
	if var_0_11 <= 0 then
		return
	end

	local var_9_0 = var_0_2

	require("viewport").fullscreenFill(var_9_0[1], var_9_0[2], var_9_0[3], var_0_1 * var_0_11)
end

local function var_0_18(arg_10_0, arg_10_1)
	return 0.35 + 0.65 * (0.5 + 0.5 * math.sin(arg_10_1 * arg_10_0.blinkHz * math.pi * 2 + arg_10_0.phase))
end

function var_0_0.drawFireflies()
	if var_0_12 <= 0 or var_0_11 <= 0 then
		return
	end

	local var_11_0 = var_0_0.softDot()
	local var_11_1 = var_11_0:getWidth()
	local var_11_2 = var_0_8 * 2 / var_11_1
	local var_11_3 = var_0_7
	local var_11_4 = love.timer.getTime()

	love.graphics.setBlendMode("add")

	for iter_11_0, iter_11_1 in ipairs(var_0_13) do
		local var_11_5 = var_0_12 * var_0_11 * var_0_18(iter_11_1, var_11_4)

		love.graphics.setColor(var_11_3[1], var_11_3[2], var_11_3[3], 0.55 * var_11_5)
		love.graphics.draw(var_11_0, iter_11_1.x, iter_11_1.y, 0, var_11_2, var_11_2, var_11_1 / 2, var_11_1 / 2)
		love.graphics.setColor(1, 1, 0.85, var_11_5)
		love.graphics.circle("fill", iter_11_1.x, iter_11_1.y, var_0_9)
	end

	love.graphics.setBlendMode("alpha")
	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_0
