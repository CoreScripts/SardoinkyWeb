local var_0_0 = require("resources")
local var_0_1 = require("viewport")
local var_0_2 = {}
local var_0_3 = 0.12
local var_0_4 = 14
local var_0_5 = 70
local var_0_6 = 22
local var_0_7 = 0.35
local var_0_8 = {
	10,
	24
}
local var_0_9 = {
	3,
	8
}
local var_0_10 = {
	35,
	90
}
local var_0_11 = {
	-18,
	18
}
local var_0_12 = {
	8,
	26
}
local var_0_13 = {
	0.2,
	0.6
}
local var_0_14 = {
	0.3,
	1.4
}
local var_0_15 = 0.4
local var_0_16 = {
	{
		1,
		1,
		1
	},
	{
		1,
		1,
		1
	},
	{
		0.86,
		0.95,
		1
	}
}
local var_0_17 = {}
local var_0_18 = false
local var_0_19 = 0

local function var_0_20(arg_1_0)
	return arg_1_0[1] + love.math.random() * (arg_1_0[2] - arg_1_0[1])
end

local function var_0_21(arg_2_0, arg_2_1)
	if #var_0_17 >= var_0_5 then
		return
	end

	local var_2_0 = love.math.random() < var_0_7
	local var_2_1 = love.math.random()
	local var_2_2 = var_2_0 and var_0_8 or var_0_9
	local var_2_3 = var_2_2[1] + var_2_1 * var_2_1 * (var_2_2[2] - var_2_2[1])
	local var_2_4 = (var_2_3 - var_2_2[1]) / (var_2_2[2] - var_2_2[1])

	table.insert(var_0_17, {
		age = 0,
		x = arg_2_0,
		y = arg_2_1,
		size = var_2_3,
		flake = var_2_0,
		vy = var_0_10[1] + (var_0_10[2] - var_0_10[1]) * (0.3 + 0.7 * var_2_4) * (0.8 + 0.2 * love.math.random()),
		vx = var_0_20(var_0_11),
		sway = var_0_20(var_0_12),
		hz = var_0_20(var_0_13),
		phase = love.math.random() * math.pi * 2,
		spin = var_2_0 and var_0_20(var_0_14) * (love.math.random() < 0.5 and -1 or 1) or 0,
		ang = love.math.random() * math.pi * 2,
		color = var_0_16[love.math.random(#var_0_16)]
	})
end

local function var_0_22(arg_3_0, arg_3_1)
	arg_3_0.age = arg_3_0.age + arg_3_1
	arg_3_0.x = arg_3_0.x + arg_3_0.vx * arg_3_1
	arg_3_0.y = arg_3_0.y + arg_3_0.vy * arg_3_1
	arg_3_0.ang = arg_3_0.ang + arg_3_0.spin * arg_3_1
end

local function var_0_23(arg_4_0, arg_4_1, arg_4_2)
	return arg_4_0.y > arg_4_2 + arg_4_0.size or arg_4_0.x < -arg_4_0.size - 60 or arg_4_0.x > arg_4_1 + arg_4_0.size + 60
end

function var_0_2.clear()
	var_0_17, var_0_18, var_0_19 = {}, false, 0
end

function var_0_2.update(arg_6_0, arg_6_1)
	if not arg_6_1 then
		if var_0_18 or #var_0_17 > 0 then
			var_0_2.clear()
		end

		return
	end

	local var_6_0, var_6_1 = love.graphics.getDimensions()
	local var_6_2 = var_0_1.scale()
	local var_6_3 = var_6_0 / var_6_2
	local var_6_4 = var_6_1 / var_6_2

	if not var_0_18 then
		for iter_6_0 = 1, var_0_6 do
			var_0_21(love.math.random() * var_6_3, love.math.random() * var_6_4)
		end

		var_0_18 = true
	end

	var_0_19 = var_0_19 + var_0_4 * arg_6_0

	while var_0_19 >= 1 do
		var_0_19 = var_0_19 - 1

		var_0_21(love.math.random() * var_6_3, -var_0_8[2])
	end

	for iter_6_1 = #var_0_17, 1, -1 do
		local var_6_5 = var_0_17[iter_6_1]

		var_0_22(var_6_5, arg_6_0)

		if var_0_23(var_6_5, var_6_3, var_6_4) then
			table.remove(var_0_17, iter_6_1)
		end
	end
end

local function var_0_24(arg_7_0)
	local var_7_0 = var_0_0.images.snowflake

	for iter_7_0, iter_7_1 in ipairs(var_0_17) do
		local var_7_1 = math.min(1, iter_7_1.age / var_0_15)
		local var_7_2 = (iter_7_1.x + math.sin(iter_7_1.phase + iter_7_1.age * iter_7_1.hz * math.pi * 2) * iter_7_1.sway) * arg_7_0
		local var_7_3 = iter_7_1.y * arg_7_0

		if iter_7_1.flake and var_7_0 then
			local var_7_4 = iter_7_1.size * arg_7_0 / var_7_0:getWidth()

			love.graphics.setColor(1, 1, 1, var_7_1)
			love.graphics.draw(var_7_0, var_7_2, var_7_3, iter_7_1.ang, var_7_4, var_7_4, var_7_0:getWidth() / 2, var_7_0:getHeight() / 2)
		else
			love.graphics.setColor(iter_7_1.color[1], iter_7_1.color[2], iter_7_1.color[3], 0.8 * var_7_1)
			love.graphics.circle("fill", var_7_2, var_7_3, iter_7_1.size * arg_7_0 / 2)
		end
	end
end

local function var_0_25(arg_8_0, arg_8_1, arg_8_2, arg_8_3)
	local var_8_0 = 1 - (1 - arg_8_1)^3
	local var_8_1 = 1 + var_0_3 * (1 - var_8_0)

	love.graphics.setColor(1, 1, 1, var_8_0)
	love.graphics.draw(arg_8_0, arg_8_2 / 2, arg_8_3 / 2, 0, arg_8_2 / arg_8_0:getWidth() * var_8_1, arg_8_3 / arg_8_0:getHeight() * var_8_1, arg_8_0:getWidth() / 2, arg_8_0:getHeight() / 2)
end

function var_0_2.draw()
	local var_9_0 = require("crt").frost()
	local var_9_1 = var_0_0.images.frostBorder

	if var_9_0 <= 0 and #var_0_17 == 0 then
		return
	end

	local var_9_2, var_9_3, var_9_4, var_9_5 = love.graphics.getScissor()

	love.graphics.setScissor()
	love.graphics.push()
	love.graphics.origin()

	local var_9_6, var_9_7 = love.graphics.getDimensions()

	var_0_24(var_0_1.scale())

	if var_9_0 > 0 and var_9_1 then
		var_0_25(var_9_1, var_9_0, var_9_6, var_9_7)
	end

	love.graphics.pop()
	love.graphics.setColor(1, 1, 1, 1)

	if var_9_2 then
		love.graphics.setScissor(var_9_2, var_9_3, var_9_4, var_9_5)
	end
end

return var_0_2
