local var_0_0 = require("util")
local var_0_1 = {}
local var_0_2 = {
	drift = 0.1,
	warp = 0.9,
	band_count = 1.9,
	chunk = 600,
	edge_glow = 0.5,
	churn = 1.5,
	dark_band = {
		0.28,
		0.38,
		0.48,
		1
	},
	pale_band = {
		0.44,
		0.58,
		0.71,
		1
	}
}
local var_0_3 = {
	0.13,
	0.2,
	0.27
}
local var_0_4 = 8
local var_0_5 = 12
local var_0_6 = 44
local var_0_7 = 30
local var_0_8 = 0.06
local var_0_9 = 10
local var_0_10 = 6
local var_0_11
local var_0_12 = 0
local var_0_13 = {}

local function var_0_14(arg_1_0, arg_1_1, arg_1_2)
	local var_1_0 = var_0_13[arg_1_0]

	if not var_1_0 then
		var_1_0 = {
			0,
			0
		}
		var_0_13[arg_1_0] = var_1_0
	elseif var_1_0[1] == arg_1_1 and var_1_0[2] == arg_1_2 then
		return
	end

	var_1_0[1], var_1_0[2] = arg_1_1, arg_1_2

	var_0_11:send(arg_1_0, var_1_0)
end

local function var_0_15(arg_2_0, arg_2_1, arg_2_2, arg_2_3, arg_2_4)
	local var_2_0 = var_0_13[arg_2_0]

	if not var_2_0 then
		var_2_0 = {
			0,
			0,
			0,
			0
		}
		var_0_13[arg_2_0] = var_2_0
	elseif var_2_0[1] == arg_2_1 and var_2_0[2] == arg_2_2 and var_2_0[3] == arg_2_3 and var_2_0[4] == arg_2_4 then
		return
	end

	var_2_0[1], var_2_0[2], var_2_0[3], var_2_0[4] = arg_2_1, arg_2_2, arg_2_3, arg_2_4

	var_0_11:send(arg_2_0, var_2_0)
end

function var_0_1.load()
	local var_3_0, var_3_1 = pcall(love.graphics.newShader, "assets/shaders/swirl.glsl")

	var_0_11 = var_3_0 and var_3_1 or nil
	var_0_13 = {}

	if var_0_11 then
		var_0_11:send("band_count", var_0_2.band_count)
		var_0_11:send("warp", var_0_2.warp)
		var_0_11:send("drift", var_0_2.drift)
		var_0_11:send("churn", var_0_2.churn)
		var_0_11:send("edge_glow", var_0_2.edge_glow)
		var_0_11:send("chunk", var_0_2.chunk)
	end
end

local var_0_16 = 86400

function var_0_1.update(arg_4_0)
	var_0_12 = (var_0_12 + (arg_4_0 or 0)) % var_0_16
end

local var_0_17 = 0
local var_0_18 = 0
local var_0_19 = 0
local var_0_20 = 0

function var_0_1.setParallax(arg_5_0, arg_5_1, arg_5_2)
	var_0_19, var_0_20 = arg_5_0 or 0, arg_5_1 or 0

	if arg_5_2 then
		var_0_17, var_0_18 = var_0_19, var_0_20
	end
end

local var_0_21 = 0.15000000000000002
local var_0_22 = var_0_2.edge_glow * 0.4
local var_0_23
local var_0_24
local var_0_25
local var_0_26
local var_0_27
local var_0_28
local var_0_29 = {
	0,
	0,
	0
}
local var_0_30 = {
	0,
	0,
	0
}
local var_0_31 = {
	0,
	0,
	0
}
local var_0_32 = {
	0,
	0,
	0
}

function var_0_1.setWall(arg_6_0, arg_6_1, arg_6_2)
	var_0_23, var_0_24, var_0_25 = arg_6_0, arg_6_1, arg_6_2
end

local function var_0_33(arg_7_0, arg_7_1, arg_7_2, arg_7_3)
	for iter_7_0 = 1, 3 do
		arg_7_1[iter_7_0] = arg_7_3[iter_7_0] / (var_0_21 + var_0_22)
		arg_7_0[iter_7_0] = math.max(0, (arg_7_2[iter_7_0] - var_0_22 * arg_7_1[iter_7_0]) / var_0_21)
	end

	return arg_7_0, arg_7_1
end

local var_0_34 = {
	{
		"VertexPosition",
		"float",
		2
	}
}
local var_0_35 = {}

local function var_0_36(arg_8_0, arg_8_1, arg_8_2, arg_8_3, arg_8_4, arg_8_5, arg_8_6, arg_8_7, arg_8_8)
	local var_8_0 = var_0_35[arg_8_0]

	if var_8_0 and var_8_0.cols == arg_8_1 and var_8_0.rows == arg_8_2 and var_8_0.k == arg_8_3 then
		return var_8_0.mesh
	end

	if var_8_0 then
		var_8_0.mesh:release()
	end

	local var_8_1 = {}
	local var_8_2 = {}

	for iter_8_0 = 0, arg_8_2 do
		local var_8_3 = iter_8_0 % 2 == 0 and 0 or arg_8_8
		local var_8_4 = iter_8_0 * arg_8_5

		for iter_8_1 = 0, arg_8_1 - 1 do
			local var_8_5 = iter_8_1 * arg_8_4 + var_8_3
			local var_8_6 = #var_8_1

			var_8_1[var_8_6 + 1] = {
				var_8_5,
				var_8_4 - arg_8_7
			}
			var_8_1[var_8_6 + 2] = {
				var_8_5 + arg_8_6,
				var_8_4
			}
			var_8_1[var_8_6 + 3] = {
				var_8_5,
				var_8_4 + arg_8_7
			}
			var_8_1[var_8_6 + 4] = {
				var_8_5 - arg_8_6,
				var_8_4
			}

			local var_8_7 = #var_8_2

			var_8_2[var_8_7 + 1], var_8_2[var_8_7 + 2], var_8_2[var_8_7 + 3] = var_8_6 + 1, var_8_6 + 2, var_8_6 + 3
			var_8_2[var_8_7 + 4], var_8_2[var_8_7 + 5], var_8_2[var_8_7 + 6] = var_8_6 + 1, var_8_6 + 3, var_8_6 + 4
		end
	end

	local var_8_8 = love.graphics.newMesh(var_0_34, var_8_1, "triangles", "static")

	var_8_8:setVertexMap(var_8_2)

	var_0_35[arg_8_0] = {
		mesh = var_8_8,
		cols = arg_8_1,
		rows = arg_8_2,
		k = arg_8_3
	}

	return var_8_8
end

local function var_0_37(arg_9_0, arg_9_1, arg_9_2, arg_9_3, arg_9_4, arg_9_5, arg_9_6)
	local var_9_0 = var_0_6 / arg_9_6
	local var_9_1 = var_0_7 / arg_9_6
	local var_9_2 = var_0_4 / arg_9_6
	local var_9_3 = var_0_5 / arg_9_6
	local var_9_4 = var_9_0 * 0.5
	local var_9_5 = var_0_12 * var_0_9 / arg_9_6
	local var_9_6 = var_0_12 * var_0_10 / arg_9_6
	local var_9_7 = math.floor(var_9_6 / var_9_1)
	local var_9_8 = var_9_5 - math.floor(var_9_5 / var_9_0) * var_9_0
	local var_9_9 = var_9_6 - var_9_7 * var_9_1

	love.graphics.setColor(1, 1, 1, arg_9_5)

	local var_9_10 = math.ceil(arg_9_3 / var_9_0) + 2
	local var_9_11 = math.ceil(arg_9_4 / var_9_1) + 2
	local var_9_12 = var_9_7 % 2

	love.graphics.draw(var_0_36(arg_9_0, var_9_10, var_9_11, arg_9_6, var_9_0, var_9_1, var_9_2, var_9_3, var_9_4), arg_9_1 - var_9_0 + var_9_8, arg_9_2 - var_9_12 * var_9_1 - var_9_1 * 0.5 + var_9_9)
end

local function var_0_38(arg_10_0, arg_10_1, arg_10_2)
	var_0_37("wall", 0, 0, arg_10_0, arg_10_1, arg_10_2, 1)
end

local function var_0_39()
	var_0_11:send("time", var_0_12)

	local var_11_0, var_11_1 = love.graphics.getDimensions()

	var_0_14("screen_size", var_11_0, var_11_1)
end

local function var_0_40(arg_12_0, arg_12_1, arg_12_2)
	local var_12_0, var_12_1 = love.graphics.getDimensions()

	arg_12_2 = arg_12_2 or var_0_8

	if not var_0_11 then
		var_0_0.setColor(arg_12_0 or var_0_3)
		love.graphics.rectangle("fill", 0, 0, var_12_0, var_12_1)
		var_0_38(var_12_0, var_12_1, arg_12_2)

		return
	end

	local var_12_2 = var_0_2.dark_band
	local var_12_3 = var_0_2.pale_band

	if arg_12_0 and arg_12_1 then
		var_12_2, var_12_3 = var_0_33(var_0_29, var_0_30, arg_12_0, arg_12_1)
	end

	var_0_39()
	var_0_14("parallax_offset", var_0_17, var_0_18)
	var_0_15("dark_band", var_12_2[1], var_12_2[2], var_12_2[3], 1)
	var_0_15("pale_band", var_12_3[1], var_12_3[2], var_12_3[3], 1)
	love.graphics.setShader(var_0_11)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.rectangle("fill", 0, 0, var_12_0, var_12_1)
	love.graphics.setShader()
	var_0_38(var_12_0, var_12_1, arg_12_2)
end

function var_0_1.draw()
	var_0_17 = var_0_17 + (var_0_19 - var_0_17) * 0.12
	var_0_18 = var_0_18 + (var_0_20 - var_0_18) * 0.12
	var_0_19, var_0_20 = 0, 0
	var_0_26, var_0_27, var_0_28 = var_0_23, var_0_24, var_0_25
	var_0_23, var_0_24, var_0_25 = nil

	var_0_40(var_0_26, var_0_27, var_0_28)
end

function var_0_1.drawLast()
	var_0_40(var_0_26, var_0_27, var_0_28)
end

function var_0_1.drawWall(arg_15_0, arg_15_1, arg_15_2)
	var_0_40(arg_15_0, arg_15_1, arg_15_2)
end

local var_0_41 = 0.85
local var_0_42 = 3
local var_0_43 = 0.45

function var_0_1.drawPanelDiamonds(arg_16_0, arg_16_1, arg_16_2, arg_16_3, arg_16_4, arg_16_5, arg_16_6)
	arg_16_6 = arg_16_6 or 1

	local var_16_0 = 2 * var_0_7 / arg_16_6
	local var_16_1 = (arg_16_5 or 0) % var_16_0

	var_0_37("panel", arg_16_0, arg_16_1 - var_16_1, arg_16_2, arg_16_3 + var_16_0, arg_16_4, arg_16_6)
	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_1.drawPanel(arg_17_0, arg_17_1, arg_17_2, arg_17_3, arg_17_4, arg_17_5, arg_17_6, arg_17_7, arg_17_8, arg_17_9)
	if not var_0_11 then
		var_0_0.setColor(arg_17_4, 1)
		love.graphics.rectangle("fill", arg_17_0, arg_17_1, arg_17_2, arg_17_3, arg_17_6, arg_17_7)

		return
	end

	var_0_39()

	local var_17_0, var_17_1 = love.graphics.getDimensions()
	local var_17_2 = var_0_42 / (math.max(var_17_1, 1) * var_0_43)

	var_0_14("parallax_offset", var_0_41 + (arg_17_8 or 0) * var_17_2, -var_0_41 + (arg_17_9 or 0) * var_17_2)

	local var_17_3, var_17_4 = var_0_33(var_0_31, var_0_32, arg_17_4, arg_17_5)

	var_0_15("dark_band", var_17_3[1], var_17_3[2], var_17_3[3], 1)
	var_0_15("pale_band", var_17_4[1], var_17_4[2], var_17_4[3], 1)
	love.graphics.setShader(var_0_11)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.rectangle("fill", arg_17_0, arg_17_1, arg_17_2, arg_17_3, arg_17_6, arg_17_7)
	love.graphics.setShader()
end

return var_0_1
