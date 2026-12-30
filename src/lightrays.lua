local var_0_0 = require("fish")
local var_0_1 = require("viewport")
local var_0_2 = require("util")
local var_0_3 = {}
local var_0_4 = math.pi * 2
local var_0_5 = var_0_2.easeOutCubic
local var_0_6 = var_0_2.hash01
local var_0_7 = {
	exclusive = 26,
	legendary = 30,
	uncommon = 18,
	eldritch = 36,
	rare = 22,
	epic = 26
}
local var_0_8 = 20
local var_0_9 = 20
local var_0_10 = 14
local var_0_11 = {
	1,
	1,
	1
}
local var_0_12 = 0.35
local var_0_13 = 0.18
local var_0_14 = 0.5
local var_0_15 = 4
local var_0_16 = 220
local var_0_17 = 140
local var_0_18 = 1.1
local var_0_19 = 1
local var_0_20 = 0.75
local var_0_21 = 0.25
local var_0_22 = 0.5
local var_0_23 = 14
local var_0_24 = 320
local var_0_25 = 0.55
local var_0_26 = 1.6
local var_0_27 = 0.3
local var_0_28 = 4
local var_0_29 = 380
local var_0_30 = 8
local var_0_31 = 1
local var_0_32 = 1
local var_0_33 = 0.35
local var_0_34 = {
	SEGS = 16,
	BASE_ALPHA = 0.9,
	GAP_DARKEN = 0.45,
	ALPHA_OUT = 1,
	ALPHA_IN = 1,
	ROT_SPEED = 0.13,
	ARMS = 12,
	WIDTH = 0.55,
	CURVE = 0.18
}
local var_0_35 = 110
local var_0_36 = 18
local var_0_37 = 2
local var_0_38 = 0.9
local var_0_39 = 0.45
local var_0_40 = 1
local var_0_41 = 8
local var_0_42 = 14
local var_0_43 = 1.6
local var_0_44 = 0.85
local var_0_45 = {
	offset = 0,
	phase = 7004,
	life = {
		41.9,
		0.71
	},
	dist = {
		13.1,
		0.61
	},
	jitter = {
		23.7,
		0.53
	},
	curve = {
		71.3,
		0.37
	},
	stretch = {
		57.1,
		0.29
	},
	size = {
		37.9,
		0.47
	}
}
local var_0_46 = {
	offset = 0.5,
	phase = 8005,
	life = {
		47.7,
		0.83
	},
	dist = {
		11.9,
		0.43
	},
	jitter = {
		29.3,
		0.67
	},
	curve = {
		61.7,
		0.41
	},
	stretch = {
		53.9,
		0.23
	},
	size = {
		19.3,
		0.59
	}
}
local var_0_47 = 0.03
local var_0_48 = 0.087
local var_0_49 = {
	HUE_DRIFT = 0.025,
	BASE_ALPHA = 0.9,
	FADE_IN = 0.9,
	SWAY = 0.1,
	ORB_LIFE = 12,
	RAYS = 22,
	TURN = 0.6,
	GHOST_SWING = 0.16,
	GHOST_ALPHA = 0.3,
	BREATHE = 0.35,
	RAY_DRIFT = 0.06,
	ARM_SHADE = 0.85,
	ARM_ALPHA = 0.85,
	BASE = {
		0.07,
		0.04,
		0.16
	}
}
local var_0_50 = 512
local var_0_51 = var_0_50 * 4
local var_0_52
local var_0_53 = {}
local var_0_54 = {}

local function var_0_55(arg_1_0)
	return 0.62 + 0.33 * math.cos(var_0_4 * arg_1_0), 0.58 + 0.32 * math.cos(var_0_4 * (arg_1_0 + 0.33)), 0.8 + 0.2 * math.cos(var_0_4 * (arg_1_0 + 0.67))
end

local function var_0_56()
	for iter_2_0 = 1, var_0_51 do
		var_0_53[iter_2_0] = {
			0,
			0,
			0,
			0,
			1,
			1,
			1,
			0
		}
	end

	var_0_52 = love.graphics.newMesh(var_0_53, "triangles", "dynamic")

	local var_2_0 = {}

	for iter_2_1 = 0, var_0_50 - 1 do
		local var_2_1 = iter_2_1 * 4

		var_2_0[#var_2_0 + 1] = var_2_1 + 1
		var_2_0[#var_2_0 + 1] = var_2_1 + 2
		var_2_0[#var_2_0 + 1] = var_2_1 + 3
		var_2_0[#var_2_0 + 1] = var_2_1 + 1
		var_2_0[#var_2_0 + 1] = var_2_1 + 3
		var_2_0[#var_2_0 + 1] = var_2_1 + 4
	end

	var_0_52:setVertexMap(var_2_0)
end

local function var_0_57(arg_3_0, arg_3_1, arg_3_2, arg_3_3, arg_3_4, arg_3_5, arg_3_6, arg_3_7, arg_3_8, arg_3_9, arg_3_10, arg_3_11, arg_3_12, arg_3_13, arg_3_14, arg_3_15, arg_3_16)
	local var_3_0 = arg_3_0 * 4
	local var_3_1
	local var_3_2 = var_0_53[var_3_0 + 1]

	var_3_2[1] = arg_3_1
	var_3_2[2] = arg_3_2
	var_3_2[5] = arg_3_9
	var_3_2[6] = arg_3_10
	var_3_2[7] = arg_3_11
	var_3_2[8] = arg_3_12

	local var_3_3 = var_0_53[var_3_0 + 2]

	var_3_3[1] = arg_3_3
	var_3_3[2] = arg_3_4
	var_3_3[5] = arg_3_9
	var_3_3[6] = arg_3_10
	var_3_3[7] = arg_3_11
	var_3_3[8] = arg_3_12

	local var_3_4 = var_0_53[var_3_0 + 3]

	var_3_4[1] = arg_3_5
	var_3_4[2] = arg_3_6
	var_3_4[5] = arg_3_13
	var_3_4[6] = arg_3_14
	var_3_4[7] = arg_3_15
	var_3_4[8] = arg_3_16

	local var_3_5 = var_0_53[var_3_0 + 4]

	var_3_5[1] = arg_3_7
	var_3_5[2] = arg_3_8
	var_3_5[5] = arg_3_13
	var_3_5[6] = arg_3_14
	var_3_5[7] = arg_3_15
	var_3_5[8] = arg_3_16
end

local function var_0_58(arg_4_0, arg_4_1, arg_4_2, arg_4_3, arg_4_4, arg_4_5, arg_4_6, arg_4_7, arg_4_8, arg_4_9, arg_4_10, arg_4_11, arg_4_12, arg_4_13)
	local var_4_0 = math.cos(arg_4_3)
	local var_4_1 = math.sin(arg_4_3)
	local var_4_2 = -var_4_1 * arg_4_5
	local var_4_3 = var_4_0 * arg_4_5
	local var_4_4 = arg_4_1 + var_4_0 * arg_4_4
	local var_4_5 = arg_4_2 + var_4_1 * arg_4_4

	var_0_57(arg_4_0, arg_4_1 + var_4_2, arg_4_2 + var_4_3, arg_4_1 - var_4_2, arg_4_2 - var_4_3, var_4_4 - var_4_2, var_4_5 - var_4_3, var_4_4 + var_4_2, var_4_5 + var_4_3, arg_4_6, arg_4_7, arg_4_8, arg_4_9, arg_4_10, arg_4_11, arg_4_12, arg_4_13)
end

local function var_0_59(arg_5_0)
	if arg_5_0 <= 0 then
		return
	end

	var_0_52:setVertices(var_0_53)
	var_0_52:setDrawRange(1, arg_5_0 * 6)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_0_52)
	var_0_52:setDrawRange()
end

local function var_0_60(arg_6_0, arg_6_1, arg_6_2, arg_6_3)
	return (arg_6_0 / arg_6_1 + var_0_6(arg_6_2 * 13.37 + arg_6_3 * 0.27)) % 1
end

local function var_0_61(arg_7_0)
	local var_7_0 = math.min(1, arg_7_0 * 8)
	local var_7_1 = math.min(1, (1 - arg_7_0) * 2.5)

	return math.min(var_7_0, var_7_1)
end

local function var_0_62(arg_8_0)
	local var_8_0 = arg_8_0 and arg_8_0.affixes

	return (var_8_0 and (var_8_0.FOILED or var_8_0.SHINY or var_8_0.GOLDEN or var_8_0.PEARLESCENT or var_8_0.RAINBOW)) ~= nil
end

local function var_0_63(arg_9_0)
	return arg_9_0.type ~= nil and arg_9_0.type.look == "spaced"
end

local function var_0_64(arg_10_0, arg_10_1)
	local var_10_0, var_10_1 = var_0_1.dims()
	local var_10_2 = math.max(arg_10_0, var_10_0 - arg_10_0)
	local var_10_3 = math.max(arg_10_1, var_10_1 - arg_10_1)

	return math.sqrt(var_10_2 * var_10_2 + var_10_3 * var_10_3)
end

local function var_0_65(arg_11_0, arg_11_1, arg_11_2, arg_11_3, arg_11_4, arg_11_5, arg_11_6, arg_11_7)
	var_0_57(arg_11_0, arg_11_1 - arg_11_3, arg_11_2 - arg_11_3, arg_11_1 + arg_11_3, arg_11_2 - arg_11_3, arg_11_1 + arg_11_3, arg_11_2 + arg_11_3, arg_11_1 - arg_11_3, arg_11_2 + arg_11_3, arg_11_4, arg_11_5, arg_11_6, arg_11_7, arg_11_4, arg_11_5, arg_11_6, arg_11_7)

	return arg_11_0 + 1
end

local function var_0_66(arg_12_0, arg_12_1, arg_12_2, arg_12_3, arg_12_4, arg_12_5)
	if arg_12_1 == "rainbow" then
		return var_0_2.rainbowVivid(arg_12_0 / var_0_34.ARMS)
	elseif arg_12_1 == "spaced" then
		local var_12_0, var_12_1, var_12_2 = var_0_55(arg_12_0 / var_0_34.ARMS + arg_12_2 * var_0_49.HUE_DRIFT)

		return var_12_0 * var_0_49.ARM_SHADE, var_12_1 * var_0_49.ARM_SHADE, var_12_2 * var_0_49.ARM_SHADE
	end

	return arg_12_3, arg_12_4, arg_12_5
end

local function var_0_67(arg_13_0, arg_13_1, arg_13_2, arg_13_3, arg_13_4, arg_13_5, arg_13_6, arg_13_7, arg_13_8, arg_13_9, arg_13_10, arg_13_11, arg_13_12)
	local var_13_0 = arg_13_9 == "spaced"
	local var_13_1 = var_0_4 / var_0_34.ARMS

	for iter_13_0 = 0, var_0_34.ARMS - 1 do
		local var_13_2 = arg_13_5 + iter_13_0 * var_13_1
		local var_13_3, var_13_4, var_13_5 = var_0_66(iter_13_0, arg_13_9, arg_13_4, arg_13_10, arg_13_11, arg_13_12)
		local var_13_6 = arg_13_6

		if var_13_0 then
			var_13_6 = arg_13_6 * (1 + var_0_49.BREATHE * math.sin(arg_13_4 * 0.5 + iter_13_0 * 1.7))
		end

		local var_13_7
		local var_13_8
		local var_13_9
		local var_13_10
		local var_13_11

		for iter_13_1 = 0, var_0_34.SEGS do
			local var_13_12 = iter_13_1 / var_0_34.SEGS
			local var_13_13 = var_13_12 * arg_13_3
			local var_13_14 = var_0_34.CURVE * var_13_12 * var_13_12

			if var_13_0 then
				var_13_14 = var_13_14 + var_0_49.SWAY * var_13_12 * math.sin(arg_13_4 * 0.6 + var_13_12 * 3 + iter_13_0 * 0.9)
			end

			local var_13_15 = arg_13_7 + (arg_13_8 - arg_13_7) * var_13_12
			local var_13_16 = var_13_2 + var_13_14 - var_13_6
			local var_13_17 = var_13_2 + var_13_14 + var_13_6
			local var_13_18 = arg_13_1 + math.cos(var_13_17) * var_13_13
			local var_13_19 = arg_13_2 + math.sin(var_13_17) * var_13_13
			local var_13_20 = arg_13_1 + math.cos(var_13_16) * var_13_13
			local var_13_21 = arg_13_2 + math.sin(var_13_16) * var_13_13

			if iter_13_1 > 0 then
				var_0_57(arg_13_0, var_13_7, var_13_8, var_13_9, var_13_10, var_13_20, var_13_21, var_13_18, var_13_19, var_13_3, var_13_4, var_13_5, var_13_11, var_13_3, var_13_4, var_13_5, var_13_15)

				arg_13_0 = arg_13_0 + 1
			end

			var_13_7, var_13_8, var_13_9, var_13_10, var_13_11 = var_13_18, var_13_19, var_13_20, var_13_21, var_13_15
		end
	end

	return arg_13_0
end

local function var_0_68(arg_14_0, arg_14_1, arg_14_2, arg_14_3, arg_14_4, arg_14_5, arg_14_6, arg_14_7, arg_14_8)
	local var_14_0 = arg_14_2
	local var_14_1 = arg_14_3 * (0.6 + var_0_6(arg_14_0 * var_14_0.life[1] + arg_14_5 * var_14_0.life[2]) * 1.1)
	local var_14_2 = var_0_60(arg_14_4, var_14_1, arg_14_0, arg_14_5 + var_14_0.phase)
	local var_14_3 = arg_14_8 * (0.45 + var_0_6(arg_14_0 * var_14_0.dist[1] + arg_14_5 * var_14_0.dist[2]) * 0.75) * var_14_2
	local var_14_4 = (var_0_6(arg_14_0 * var_14_0.jitter[1] + arg_14_5 * var_14_0.jitter[2]) - 0.5) * 2 * 0.28
	local var_14_5 = (arg_14_0 + var_14_0.offset) / arg_14_1 * var_0_4 + var_14_4
	local var_14_6 = (var_0_6(arg_14_0 * var_14_0.curve[1] + arg_14_5 * var_14_0.curve[2]) - 0.5) * 2 * var_0_39 * var_14_3 * var_14_2
	local var_14_7 = var_14_5 + math.pi / 2
	local var_14_8 = arg_14_6 + math.cos(var_14_5) * var_14_3 + math.cos(var_14_7) * var_14_6
	local var_14_9 = arg_14_7 + math.sin(var_14_5) * var_14_3 + math.sin(var_14_7) * var_14_6
	local var_14_10 = 0.4 + var_0_6(arg_14_0 * var_14_0.size[1] + arg_14_5 * var_14_0.size[2]) * 0.6
	local var_14_11 = var_0_38 * var_0_6(arg_14_0 * var_14_0.stretch[1] + arg_14_5 * var_14_0.stretch[2])

	return var_14_8, var_14_9, var_14_5, var_14_2, var_0_61(var_14_2), var_14_10, var_14_11
end

local function var_0_69(arg_15_0, arg_15_1, arg_15_2, arg_15_3, arg_15_4, arg_15_5, arg_15_6, arg_15_7, arg_15_8, arg_15_9, arg_15_10, arg_15_11)
	for iter_15_0 = 0, arg_15_0 - 1 do
		local var_15_0, var_15_1, var_15_2, var_15_3, var_15_4, var_15_5, var_15_6 = var_0_68(iter_15_0, arg_15_0, arg_15_1, var_0_41, arg_15_7, arg_15_8, arg_15_9, arg_15_10, arg_15_11)

		love.graphics.push()
		love.graphics.translate(var_15_0, var_15_1)
		love.graphics.rotate(var_15_2)
		love.graphics.scale(1 + var_15_6 * var_15_3, 1)
		love.graphics.setColor(arg_15_3, arg_15_4, arg_15_5, arg_15_6 * var_15_4)
		love.graphics.circle("fill", 0, 0, arg_15_2 * var_15_5 * var_15_4)
		love.graphics.pop()
	end
end

local function var_0_70(arg_16_0, arg_16_1, arg_16_2, arg_16_3, arg_16_4, arg_16_5, arg_16_6, arg_16_7, arg_16_8)
	local var_16_0 = var_0_64(arg_16_0, arg_16_1)
	local var_16_1 = var_16_0 * 1.25
	local var_16_2 = var_0_34.GAP_DARKEN
	local var_16_3 = var_0_65(0, arg_16_0, arg_16_1, var_16_1, arg_16_4 * var_16_2, arg_16_5 * var_16_2, arg_16_6 * var_16_2, arg_16_3 * var_0_34.BASE_ALPHA)
	local var_16_4 = var_0_67(var_16_3, arg_16_0, arg_16_1, var_16_1, arg_16_2, arg_16_2 * var_0_34.ROT_SPEED, math.pi / var_0_34.ARMS * (arg_16_7 and 1 or var_0_34.WIDTH), var_0_34.ALPHA_IN * arg_16_3, var_0_34.ALPHA_OUT * arg_16_3, arg_16_7 and "rainbow" or "flat", arg_16_4, arg_16_5, arg_16_6)

	love.graphics.setBlendMode("alpha")
	var_0_59(var_16_4)
	var_0_69(var_0_42, var_0_46, var_0_43, arg_16_4 * var_16_2, arg_16_5 * var_16_2, arg_16_6 * var_16_2, var_0_44 * arg_16_3, arg_16_2, arg_16_8, arg_16_0, arg_16_1, var_16_0)
	love.graphics.setBlendMode("add")
	var_0_69(var_0_36, var_0_45, var_0_37, 1, 1, 1, var_0_40 * arg_16_3, arg_16_2, arg_16_8, arg_16_0, arg_16_1, var_16_0)
end

local function var_0_71(arg_17_0, arg_17_1, arg_17_2, arg_17_3, arg_17_4, arg_17_5)
	for iter_17_0 = 0, var_0_36 - 1 do
		local var_17_0, var_17_1, var_17_2, var_17_3, var_17_4, var_17_5 = var_0_68(iter_17_0, var_0_36, var_0_45, var_0_49.ORB_LIFE, arg_17_2, arg_17_3, arg_17_0, arg_17_1, arg_17_5)
		local var_17_6 = 0.6 + 0.4 * math.sin(arg_17_2 * (1.2 + var_0_6(iter_17_0 * 5.7 + arg_17_3) * 2) + iter_17_0)
		local var_17_7, var_17_8, var_17_9 = var_0_55(iter_17_0 / var_0_36 + arg_17_2 * var_0_49.HUE_DRIFT)

		love.graphics.setColor(0.5 + var_17_7 * 0.5, 0.5 + var_17_8 * 0.5, 0.5 + var_17_9 * 0.5, arg_17_4 * var_17_4 * var_17_6)
		love.graphics.circle("fill", var_17_0, var_17_1, var_0_37 * 1.4 * var_17_5 * var_17_4, 12)
	end
end

local function var_0_72(arg_18_0, arg_18_1, arg_18_2, arg_18_3, arg_18_4)
	local var_18_0 = var_0_5(math.min(1, arg_18_2 / var_0_49.FADE_IN)) * (arg_18_4 or 1)
	local var_18_1 = var_0_64(arg_18_0, arg_18_1)
	local var_18_2 = var_18_1 * 1.25
	local var_18_3 = math.pi / var_0_34.ARMS * var_0_34.WIDTH
	local var_18_4 = arg_18_2 * var_0_34.ROT_SPEED * var_0_49.TURN
	local var_18_5 = var_0_49.BASE
	local var_18_6 = var_0_65(0, arg_18_0, arg_18_1, var_18_2, var_18_5[1], var_18_5[2], var_18_5[3], var_18_0 * var_0_49.BASE_ALPHA)
	local var_18_7 = var_0_49.GHOST_ALPHA * var_18_0
	local var_18_8 = var_0_67(var_18_6, arg_18_0, arg_18_1, var_18_2, arg_18_2, var_18_4 + math.sin(arg_18_2 * 0.45) * var_0_49.GHOST_SWING, var_18_3, var_18_7, var_18_7, "spaced")
	local var_18_9 = var_0_49.ARM_ALPHA * var_18_0
	local var_18_10 = var_0_67(var_18_8, arg_18_0, arg_18_1, var_18_2, arg_18_2, var_18_4, var_18_3, var_18_9, var_18_9, "spaced")

	love.graphics.setBlendMode("alpha")
	var_0_59(var_18_10)
	love.graphics.setBlendMode("add")
	var_0_71(arg_18_0, arg_18_1, arg_18_2, arg_18_3, var_18_0, var_18_1)
end

local function var_0_73(arg_19_0, arg_19_1, arg_19_2, arg_19_3)
	local var_19_0 = arg_19_1 and var_0_11 or arg_19_3.color
	local var_19_1 = var_19_0[1]
	local var_19_2 = var_19_0[2]
	local var_19_3 = var_19_0[3]
	local var_19_4 = var_19_1
	local var_19_5 = var_19_2
	local var_19_6 = var_19_3
	local var_19_7 = var_19_1
	local var_19_8 = var_19_2
	local var_19_9 = var_19_3
	local var_19_10 = not arg_19_1 and arg_19_3.gradient or nil

	if arg_19_2 then
		var_19_1, var_19_2, var_19_3 = var_0_55(arg_19_0.elapsed * var_0_49.RAY_DRIFT)
		var_19_4, var_19_5, var_19_6 = var_19_1, var_19_2, var_19_3
		var_19_7, var_19_8, var_19_9 = var_0_55(arg_19_0.elapsed * var_0_49.RAY_DRIFT + 0.3)
	elseif var_19_10 then
		var_19_4, var_19_5, var_19_6 = var_19_10[1][1], var_19_10[1][2], var_19_10[1][3]
		var_19_7, var_19_8, var_19_9 = var_19_10[2][1], var_19_10[2][2], var_19_10[2][3]
	end

	arg_19_0.r, arg_19_0.g, arg_19_0.b = var_19_1, var_19_2, var_19_3
	arg_19_0.rIn, arg_19_0.gIn, arg_19_0.bIn = var_19_4, var_19_5, var_19_6
	arg_19_0.rOut, arg_19_0.gOut, arg_19_0.bOut = var_19_7, var_19_8, var_19_9
end

local function var_0_74(arg_20_0, arg_20_1)
	if arg_20_0.rainbow then
		local var_20_0, var_20_1, var_20_2 = var_0_2.rainbowVivid(arg_20_1 / var_0_4 + arg_20_0.elapsed * var_0_47)

		return var_20_0, var_20_1, var_20_2, var_20_0, var_20_1, var_20_2
	end

	return arg_20_0.rIn, arg_20_0.gIn, arg_20_0.bIn, arg_20_0.rOut, arg_20_0.gOut, arg_20_0.bOut
end

local function var_0_75(arg_21_0)
	local var_21_0 = 1 - arg_21_0.elapsed / var_0_13
	local var_21_1 = (1 - var_21_0) * (1 - var_21_0)

	love.graphics.setColor(1, 1, 1, var_21_0 * 0.9)
	love.graphics.circle("fill", arg_21_0.cx, arg_21_0.cy, 50 + var_21_1 * 120)
	love.graphics.setColor(arg_21_0.r, arg_21_0.g, arg_21_0.b, var_21_0 * 0.7)
	love.graphics.circle("fill", arg_21_0.cx, arg_21_0.cy, 100 + var_21_1 * 220)
end

local function var_0_76(arg_22_0, arg_22_1)
	local var_22_0 = arg_22_0.cx
	local var_22_1 = arg_22_0.cy
	local var_22_2 = arg_22_0.fade
	local var_22_3 = var_0_35 * arg_22_1

	love.graphics.setColor(arg_22_0.r, arg_22_0.g, arg_22_0.b, 0.32 * var_22_2)
	love.graphics.circle("fill", var_22_0, var_22_1, var_22_3)
	love.graphics.setColor(arg_22_0.r, arg_22_0.g, arg_22_0.b, 0.45 * var_22_2)
	love.graphics.circle("fill", var_22_0, var_22_1, var_22_3 * 0.65)
	love.graphics.setColor(arg_22_0.r, arg_22_0.g, arg_22_0.b, 0.62 * var_22_2)
	love.graphics.circle("fill", var_22_0, var_22_1, var_22_3 * 0.38)
end

local function var_0_77(arg_23_0, arg_23_1)
	local var_23_0 = arg_23_0.cx
	local var_23_1 = arg_23_0.cy
	local var_23_2 = arg_23_0.fade

	love.graphics.setColor(1, 1, 1, 0.22 * var_23_2 * arg_23_1)
	love.graphics.circle("fill", var_23_0, var_23_1, 30)
	love.graphics.setColor(1, 1, 1, 0.4 * var_23_2)
	love.graphics.circle("fill", var_23_0, var_23_1, 17)
	love.graphics.setColor(1, 1, 1, 0.65 * var_23_2)
	love.graphics.circle("fill", var_23_0, var_23_1, 8)
end

local function var_0_78(arg_24_0, arg_24_1, arg_24_2)
	local var_24_0 = arg_24_0.elapsed
	local var_24_1 = arg_24_0.pattern
	local var_24_2 = arg_24_0.fade
	local var_24_3 = math.floor(arg_24_2 * var_0_22 + 0.5)

	for iter_24_0 = 0, var_24_3 - 1 do
		local var_24_4 = var_0_60(var_24_0, var_0_26, iter_24_0, var_24_1 + 4001)
		local var_24_5 = var_0_24 * var_0_5(math.min(1, var_24_4 * 1.6))
		local var_24_6 = var_0_25 * var_24_2 * var_0_61(var_24_4)
		local var_24_7 = (var_0_6(iter_24_0 * 31.3 + var_24_1 * 0.17) - 0.5) * 2 * (var_0_48 * 1.5)
		local var_24_8 = iter_24_0 / var_24_3 * var_0_4 + var_24_7
		local var_24_9, var_24_10, var_24_11, var_24_12, var_24_13, var_24_14 = var_0_74(arg_24_0, var_24_8)

		var_0_58(arg_24_1, arg_24_0.cx, arg_24_0.cy, var_24_8, var_24_5, var_0_23, var_24_9, var_24_10, var_24_11, var_24_6, var_24_12, var_24_13, var_24_14, var_24_6 * var_0_27)

		arg_24_1 = arg_24_1 + 1
	end

	return arg_24_1
end

local function var_0_79(arg_25_0, arg_25_1, arg_25_2)
	local var_25_0 = arg_25_0.elapsed
	local var_25_1 = arg_25_0.pattern
	local var_25_2 = arg_25_0.fade

	for iter_25_0 = 0, arg_25_2 - 1 do
		local var_25_3 = iter_25_0 % 2 == 0
		local var_25_4 = var_0_60(var_25_0, var_0_18, iter_25_0, var_25_1 + 5002)
		local var_25_5 = (var_25_3 and var_0_16 or var_0_17) * var_0_5(math.min(1, var_25_4 * 1.6))
		local var_25_6 = (var_25_3 and var_0_19 or var_0_20) * var_25_2 * var_0_61(var_25_4)
		local var_25_7 = (var_0_6(iter_25_0 * 17.3 + var_25_1 * 0.31) - 0.5) * 2 * var_0_48
		local var_25_8 = iter_25_0 / arg_25_2 * var_0_4 + var_25_7
		local var_25_9, var_25_10, var_25_11, var_25_12, var_25_13, var_25_14 = var_0_74(arg_25_0, var_25_8)

		var_0_58(arg_25_1, arg_25_0.cx, arg_25_0.cy, var_25_8, var_25_5, var_0_15, var_25_9, var_25_10, var_25_11, var_25_6, var_25_12, var_25_13, var_25_14, var_25_6 * var_0_21)

		arg_25_1 = arg_25_1 + 1
	end

	return arg_25_1
end

local function var_0_80(arg_26_0, arg_26_1)
	local var_26_0 = arg_26_0.elapsed
	local var_26_1 = arg_26_0.pattern
	local var_26_2 = arg_26_0.fade

	for iter_26_0 = 0, var_0_28 - 1 do
		local var_26_3 = var_0_60(var_26_0, var_0_32, iter_26_0, var_26_1 + 6003)
		local var_26_4 = var_0_29 * var_0_5(math.min(1, var_26_3 * 1.5))
		local var_26_5 = var_0_31 * var_26_2 * var_0_61(var_26_3)
		local var_26_6 = iter_26_0 * math.pi / 2
		local var_26_7, var_26_8, var_26_9, var_26_10, var_26_11, var_26_12 = var_0_74(arg_26_0, var_26_6)

		var_0_58(arg_26_1, arg_26_0.cx, arg_26_0.cy, var_26_6, var_26_4, var_0_30, 1, 1, 1, var_26_5, var_26_10, var_26_11, var_26_12, var_26_5 * var_0_33)

		arg_26_1 = arg_26_1 + 1
	end

	return arg_26_1
end

local function var_0_81(arg_27_0, arg_27_1)
	local var_27_0 = 0.92 + 0.08 * math.sin(arg_27_0.elapsed * 1.6)

	love.graphics.setBlendMode("add")

	if arg_27_0.elapsed < var_0_13 then
		var_0_75(arg_27_0)
	end

	var_0_76(arg_27_0, var_27_0)
	var_0_77(arg_27_0, var_27_0)

	local var_27_1 = var_0_78(arg_27_0, 0, arg_27_1)
	local var_27_2 = var_0_79(arg_27_0, var_27_1, arg_27_1)
	local var_27_3 = var_0_80(arg_27_0, var_27_2)

	var_0_59(var_27_3)
end

function var_0_3.qualifies(arg_28_0)
	if not arg_28_0 or arg_28_0.isTicket or arg_28_0.doubleRoll == "lost" then
		return false
	end

	if arg_28_0.isPrestige or var_0_63(arg_28_0) then
		return true
	end

	local var_28_0 = arg_28_0.type and arg_28_0.type.rarity

	if var_0_7[var_28_0] then
		return true
	end

	return var_0_62(arg_28_0)
end

local function var_0_82(arg_29_0)
	if arg_29_0.doubleRoll ~= "lost" then
		return 1
	end

	if not arg_29_0.doubleAt then
		return 0
	end

	return 1 - math.min(1, (require("timers").now() - arg_29_0.doubleAt) / var_0_14)
end

local function var_0_83(arg_30_0, arg_30_1, arg_30_2)
	local var_30_0 = arg_30_0.type and arg_30_0.type.rarity
	local var_30_1 = arg_30_1 or var_0_7[var_30_0] or arg_30_2 and var_0_49.RAYS or nil

	if arg_30_0.isTicket then
		var_30_1 = var_0_9
	end

	if not var_30_1 and var_0_62(arg_30_0) then
		var_30_1 = var_0_8
	end

	if not var_30_1 and arg_30_0.affixes and arg_30_0.affixes[1] then
		if not var_0_0.affixRevealed(arg_30_0, arg_30_0.affixes[1].id) then
			return nil
		end

		return var_0_10, true
	end

	return var_30_1, false
end

local function var_0_84(arg_31_0, arg_31_1)
	if arg_31_1 and arg_31_0.revealAnchor then
		return require("timers").now() - arg_31_0.revealAnchor
	end

	return love.timer.getTime() - arg_31_0.openedAt
end

function var_0_3.draw(arg_32_0, arg_32_1, arg_32_2)
	if not arg_32_0 or not arg_32_0.openedAt then
		return
	end

	local var_32_0 = var_0_82(arg_32_0)

	if var_32_0 <= 0 then
		return
	end

	local var_32_1 = arg_32_2 ~= "front"
	local var_32_2 = arg_32_2 ~= "back"
	local var_32_3 = var_0_63(arg_32_0)
	local var_32_4, var_32_5 = var_0_83(arg_32_0, arg_32_1, var_32_3)

	if not var_32_4 then
		return
	end

	local var_32_6 = var_0_84(arg_32_0, var_32_5)

	if var_32_6 < 0 then
		return
	end

	if not var_0_52 then
		var_0_56()
	end

	local var_32_7 = var_0_0.rarityLook(arg_32_0.type)
	local var_32_8 = (arg_32_0.affixes and arg_32_0.affixes.rainbow) ~= nil or arg_32_0.isTicket == true
	local var_32_9 = math.max(0, var_0_2.easeOutBack(math.min(1, var_32_6 / var_0_12))) * var_32_0
	local var_32_10 = arg_32_0.seed or 0
	local var_32_11 = arg_32_0.x
	local var_32_12 = arg_32_0.y

	love.graphics.push("all")

	if var_32_1 then
		if var_32_3 then
			var_0_72(var_32_11, var_32_12, var_32_6, var_32_10, var_32_0)
		else
			local var_32_13 = var_32_7.color

			var_0_70(var_32_11, var_32_12, var_32_6, var_32_9, var_32_13[1], var_32_13[2], var_32_13[3], var_32_8, var_32_10)
		end
	end

	if var_32_2 then
		local var_32_14 = var_0_54

		var_32_14.cx, var_32_14.cy, var_32_14.elapsed, var_32_14.fade = var_32_11, var_32_12, var_32_6, var_32_9
		var_32_14.pattern, var_32_14.rainbow = var_32_10, var_32_8

		var_0_73(var_32_14, var_32_5, var_32_3, var_32_7)
		var_0_81(var_32_14, var_32_4)
	end

	love.graphics.setBlendMode("alpha")
	love.graphics.pop()
end

return var_0_3
