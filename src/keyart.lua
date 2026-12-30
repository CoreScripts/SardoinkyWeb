local var_0_0 = require("background")
local var_0_1 = require("viewport")
local var_0_2 = require("util")
local var_0_3 = {}
local var_0_4 = {
	0.1,
	0.36,
	0.55
}
local var_0_5 = {
	0.13,
	0.44,
	0.65
}
local var_0_6 = 0.1
local var_0_7 = {
	(var_0_4[1] + var_0_5[1]) / 2,
	(var_0_4[2] + var_0_5[2]) / 2,
	(var_0_4[3] + var_0_5[3]) / 2
}
local var_0_8 = 0.76
local var_0_9 = 14
local var_0_10 = 240
local var_0_11 = 700
local var_0_12 = 0.035
local var_0_13 = {
	0.45,
	0.45,
	0.35
}
local var_0_14 = {
	0.14,
	0.32,
	0.34
}
local var_0_15 = {
	0,
	0,
	0
}
local var_0_16 = 260
local var_0_17 = {
	0.1,
	0.22,
	0.22
}
local var_0_18 = 90
local var_0_19 = {
	0.25,
	0.3,
	0.28
}
local var_0_20
local var_0_21
local var_0_22
local var_0_23 = 0

function var_0_3.wallColor()
	return var_0_7
end

function var_0_3.wallColors()
	return var_0_4, var_0_5, var_0_6
end

local function var_0_24(arg_3_0, arg_3_1)
	local var_3_0 = {
		{
			0,
			0,
			0,
			0,
			arg_3_1[1],
			arg_3_1[2],
			arg_3_1[3],
			1
		}
	}
	local var_3_1 = 48

	for iter_3_0 = 0, var_3_1 do
		local var_3_2 = iter_3_0 / var_3_1 * math.pi * 2

		table.insert(var_3_0, {
			math.cos(var_3_2) * arg_3_0,
			math.sin(var_3_2) * arg_3_0,
			0,
			0,
			arg_3_1[1],
			arg_3_1[2],
			arg_3_1[3],
			0
		})
	end

	return love.graphics.newMesh(var_3_0, "fan", "static")
end

local function var_0_25(arg_4_0, arg_4_1, arg_4_2, arg_4_3)
	table.insert(arg_4_0, {
		math.cos(arg_4_1) * arg_4_2,
		math.sin(arg_4_1) * arg_4_2,
		0,
		0,
		arg_4_3[1],
		arg_4_3[2],
		arg_4_3[3],
		1
	})
end

local function var_0_26(arg_5_0, arg_5_1, arg_5_2)
	var_0_25(arg_5_0, 0, 0, var_0_13)
	var_0_25(arg_5_0, arg_5_1, var_0_10, var_0_14)
	var_0_25(arg_5_0, arg_5_2, var_0_10, var_0_14)
	var_0_25(arg_5_0, arg_5_1, var_0_10, var_0_14)
	var_0_25(arg_5_0, arg_5_1, var_0_11, var_0_15)
	var_0_25(arg_5_0, arg_5_2, var_0_11, var_0_15)
	var_0_25(arg_5_0, arg_5_1, var_0_10, var_0_14)
	var_0_25(arg_5_0, arg_5_2, var_0_11, var_0_15)
	var_0_25(arg_5_0, arg_5_2, var_0_10, var_0_14)
end

local function var_0_27()
	if var_0_20 then
		return
	end

	local var_6_0 = love.math.newRandomGenerator(20260924)
	local var_6_1 = math.pi * 2 / var_0_9
	local var_6_2 = {}

	for iter_6_0 = 0, var_0_9 - 1 do
		local var_6_3 = (iter_6_0 + (var_6_0:random() - 0.5) * 0.3) * var_6_1
		local var_6_4 = var_6_1 * (0.12 + var_6_0:random() * 0.14)

		var_0_26(var_6_2, var_6_3 - var_6_4, var_6_3 + var_6_4)
	end

	var_0_20 = love.graphics.newMesh(var_6_2, "triangles", "static")
	var_0_21 = var_0_24(var_0_16, var_0_17)
	var_0_22 = var_0_24(var_0_18, var_0_19)
end

local function var_0_28()
	var_0_0.setWall(var_0_4, var_0_5, var_0_6)
end

function var_0_3.enter()
	var_0_28()
end

function var_0_3.update(arg_9_0)
	var_0_23 = var_0_23 + (arg_9_0 or 0)

	var_0_28()
end

function var_0_3.drawWall()
	var_0_0.drawWall(var_0_4, var_0_5, var_0_6)
end

local function var_0_29(arg_11_0)
	local var_11_0 = var_0_2.easeOutBack(arg_11_0)

	love.graphics.setColor(1, 1, 1, math.min(1, arg_11_0 * 1.6))
	love.graphics.push()
	love.graphics.rotate(var_0_23 * var_0_12)
	love.graphics.scale(var_11_0, var_11_0)
	love.graphics.draw(var_0_20)
	love.graphics.pop()
end

local function var_0_30(arg_12_0)
	local var_12_0 = math.sin(arg_12_0 * math.pi) * 0.35
	local var_12_1 = var_0_2.easeOutBack(arg_12_0) * (1 + var_12_0)

	love.graphics.setColor(1, 1, 1, (0.9 + math.sin(var_0_23 * 0.8) * 0.1) * math.min(1, arg_12_0 * 1.5))
	love.graphics.scale(var_12_1, var_12_1)
	love.graphics.draw(var_0_21)
	love.graphics.draw(var_0_22)
end

function var_0_3.draw(arg_13_0)
	local var_13_0 = arg_13_0 or 1

	if var_13_0 <= 0 then
		return
	end

	local var_13_1, var_13_2 = var_0_1.dims()

	var_0_27()
	love.graphics.push("all")
	love.graphics.setBlendMode("add")
	love.graphics.translate(var_13_1 / 2, var_13_2 * var_0_8)

	local var_13_3 = var_0_2.clamp((var_13_0 - 0.15) / 0.85, 0, 1)

	if var_13_3 > 0 then
		var_0_29(var_13_3)
	end

	var_0_30(var_0_2.clamp(var_13_0 / 0.45, 0, 1))
	love.graphics.pop()
end

return var_0_3
