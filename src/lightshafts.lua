local var_0_0 = {}
local var_0_1 = 0.11
local var_0_2 = 0.3
local var_0_3 = 0.25
local var_0_4 = 1.6
local var_0_5 = 0.018
local var_0_6 = 1.4
local var_0_7 = 2.5
local var_0_8 = {
	1,
	0.93,
	0.74
}
local var_0_9 = 14
local var_0_10 = {
	1.2,
	3
}
local var_0_11 = {
	0.006,
	0.02
}
local var_0_12 = 0.1
local var_0_13 = 0.55
local var_0_14 = {
	{
		ph = 0,
		ang = -0.36,
		x = 0.1,
		w = 0.07,
		hz = 0.11
	},
	{
		ph = 2.1,
		ang = -0.33,
		x = 0.3,
		w = 0.13,
		hz = 0.08
	},
	{
		ph = 4,
		ang = -0.35,
		x = 0.58,
		w = 0.06,
		hz = 0.14
	},
	{
		ph = 1.3,
		ang = -0.31,
		x = 0.76,
		w = 0.1,
		hz = 0.09
	}
}
local var_0_15
local var_0_16 = 0
local var_0_17 = 0
local var_0_18

local function var_0_19(arg_1_0, arg_1_1)
	return arg_1_0 + love.math.random() * (arg_1_1 - arg_1_0)
end

local function var_0_20()
	local var_2_0 = {
		{
			-0.5,
			0
		},
		{
			-0.25,
			0.6
		},
		{
			0,
			1
		},
		{
			0.25,
			0.6
		},
		{
			0.5,
			0
		}
	}
	local var_2_1 = {}

	for iter_2_0, iter_2_1 in ipairs({
		{
			0,
			1,
			1
		},
		{
			1,
			var_0_3,
			var_0_4
		}
	}) do
		for iter_2_2, iter_2_3 in ipairs(var_2_0) do
			table.insert(var_2_1, {
				iter_2_3[1] * iter_2_1[3],
				iter_2_1[1],
				0,
				0,
				1,
				1,
				1,
				iter_2_3[2] * iter_2_1[2]
			})
		end
	end

	local var_2_2 = {}

	for iter_2_4 = 1, 4 do
		local var_2_3 = iter_2_4
		local var_2_4 = iter_2_4 + 1
		local var_2_5 = iter_2_4 + 5
		local var_2_6 = iter_2_4 + 6

		for iter_2_5, iter_2_6 in ipairs({
			var_2_3,
			var_2_4,
			var_2_5,
			var_2_4,
			var_2_6,
			var_2_5
		}) do
			table.insert(var_2_2, iter_2_6)
		end
	end

	var_0_15 = love.graphics.newMesh(var_2_1, "triangles", "static")

	var_0_15:setVertexMap(var_2_2)
end

local function var_0_21(arg_3_0, arg_3_1)
	arg_3_0.s = var_0_19(-0.45, 0.45)
	arg_3_0.t = arg_3_1 and var_0_19(-0.05, 0) or var_0_19(0, 1)
	arg_3_0.vt = var_0_19(var_0_11[1], var_0_11[2])
	arg_3_0.size = var_0_19(var_0_10[1], var_0_10[2])
	arg_3_0.hz = var_0_19(0.2, 0.6)
	arg_3_0.ph = var_0_19(0, 6.283)

	return arg_3_0
end

local function var_0_22()
	var_0_18 = {}

	for iter_4_0, iter_4_1 in ipairs(var_0_14) do
		local var_4_0 = {}

		for iter_4_2 = 1, math.max(3, math.floor(var_0_9 * iter_4_1.w / 0.1 + 0.5)) do
			table.insert(var_4_0, var_0_21({}, false))
		end

		var_0_18[iter_4_0] = var_4_0
	end
end

function var_0_0.update(arg_5_0, arg_5_1)
	if arg_5_1 then
		var_0_16 = math.min(1, var_0_16 + arg_5_0 * var_0_6)
	else
		var_0_16 = math.max(0, var_0_16 - arg_5_0 * var_0_7)
	end

	if var_0_16 <= 0 then
		return
	end

	var_0_17 = var_0_17 + arg_5_0

	if not var_0_18 then
		var_0_22()
	end

	for iter_5_0, iter_5_1 in ipairs(var_0_18) do
		for iter_5_2, iter_5_3 in ipairs(iter_5_1) do
			iter_5_3.t = iter_5_3.t + iter_5_3.vt * arg_5_0

			if iter_5_3.t > 1 then
				var_0_21(iter_5_3, true)
			end
		end
	end
end

local function var_0_23(arg_6_0)
	local var_6_0 = 1 - math.abs(arg_6_0) * 2

	return var_6_0 > 0 and var_6_0 * var_6_0 * (3 - 2 * var_6_0) or 0
end

local function var_0_24(arg_7_0, arg_7_1, arg_7_2, arg_7_3, arg_7_4, arg_7_5)
	local var_7_0 = math.cos(arg_7_5)
	local var_7_1 = math.sin(arg_7_5)

	for iter_7_0, iter_7_1 in ipairs(arg_7_0) do
		local var_7_2 = iter_7_1.s + math.sin(var_0_17 * iter_7_1.hz * 6.283 + iter_7_1.ph) * var_0_12
		local var_7_3 = iter_7_1.t
		local var_7_4 = var_7_2 * arg_7_3 * (1 + (var_0_4 - 1) * var_7_3)
		local var_7_5 = var_7_3 * arg_7_4
		local var_7_6 = 0.6 + 0.4 * math.sin(var_0_17 * iter_7_1.hz * 9 + iter_7_1.ph * 2)
		local var_7_7 = var_0_13 * var_0_23(var_7_2) * (1 - var_7_3 * (1 - var_0_3)) * var_7_6 * var_0_16

		if var_7_7 > 0.01 and var_7_3 > 0 then
			love.graphics.setColor(var_0_8[1], var_0_8[2], var_0_8[3], var_7_7)
			love.graphics.circle("fill", arg_7_1 + var_7_4 * var_7_0 - var_7_5 * var_7_1, arg_7_2 + var_7_4 * var_7_1 + var_7_5 * var_7_0, iter_7_1.size)
		end
	end
end

function var_0_0.draw(arg_8_0, arg_8_1)
	if var_0_16 <= 0 then
		return
	end

	if not var_0_15 then
		var_0_20()
	end

	if not var_0_18 then
		var_0_22()
	end

	local var_8_0 = -0.08 * arg_8_1

	love.graphics.setBlendMode("add")

	for iter_8_0, iter_8_1 in ipairs(var_0_14) do
		local var_8_1 = iter_8_1.ang + math.sin(var_0_17 * iter_8_1.hz * 1.7 + iter_8_1.ph) * var_0_5
		local var_8_2 = iter_8_1.x * arg_8_0
		local var_8_3 = iter_8_1.w * arg_8_0
		local var_8_4 = (arg_8_1 - var_8_0) / math.cos(var_8_1) * 1.05
		local var_8_5 = var_0_1 * (1 + var_0_2 * math.sin(var_0_17 * iter_8_1.hz * 6.283 + iter_8_1.ph)) * var_0_16

		love.graphics.setColor(var_0_8[1], var_0_8[2], var_0_8[3], var_8_5)
		love.graphics.draw(var_0_15, var_8_2, var_8_0, var_8_1, var_8_3, var_8_4)
		var_0_24(var_0_18[iter_8_0], var_8_2, var_8_0, var_8_3, var_8_4, var_8_1)
	end

	love.graphics.setBlendMode("alpha")
	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_0
