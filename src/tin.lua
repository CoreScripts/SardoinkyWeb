local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = {}
local var_0_3 = 4
local var_0_4 = 0.1095890410958904
local var_0_5 = 0.046875

var_0_2.WELL_INSET_X = var_0_4
var_0_2.WELL_INSET_Y = var_0_5
var_0_2.BENCH_H = 200
var_0_2.BENCH_W = math.floor(var_0_2.BENCH_H * 730 / 320 / 4 + 0.5) * 4
var_0_2.BENCH_SHADOW = {
	y = 18,
	x = 12,
	a = 0.48
}

local var_0_6 = 0.01875
local var_0_7 = {
	0.62,
	0.2,
	0.22
}

local function var_0_8(arg_1_0)
	return arg_1_0.wellInsetX or var_0_4, arg_1_0.wellInsetY or var_0_5, arg_1_0.lidInsetY or var_0_6
end

local var_0_9 = 53
local var_0_10 = 40
local var_0_11 = 32
local var_0_12 = 26

local function var_0_13(arg_2_0, arg_2_1)
	local var_2_0 = var_0_8(arg_2_0)
	local var_2_1 = arg_2_0.w * var_2_0
	local var_2_2 = arg_2_0.w - 2 * var_2_1

	return var_2_1 + var_0_9 / 2 + (arg_2_1 or 0) * (var_2_2 - var_0_9 / 2) + (arg_2_0.tabOffsetX or 0) * arg_2_0.w
end

local function var_0_14(arg_3_0, arg_3_1, arg_3_2, arg_3_3, arg_3_4)
	local var_3_0 = arg_3_4 or var_0_1.images.canBody

	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_3_0, arg_3_0, arg_3_1, 0, arg_3_2 / var_3_0:getWidth(), arg_3_3 / var_3_0:getHeight())
end

local var_0_15
local var_0_16
local var_0_17

local function var_0_18()
	love.graphics.push()
	love.graphics.translate(var_0_15, var_0_16)
	love.graphics.rotate(var_0_17)
	love.graphics.rectangle("fill", 0, -10000, 20000, 20000)
	love.graphics.pop()
end

local function var_0_19(arg_5_0, arg_5_1, arg_5_2, arg_5_3, arg_5_4, arg_5_5, arg_5_6, arg_5_7, arg_5_8, arg_5_9)
	arg_5_5 = arg_5_5 or 0
	arg_5_6 = arg_5_6 or 0

	if arg_5_4 >= 0.99 then
		return
	end

	local var_5_0 = arg_5_7 or var_0_1.images.canTop
	local var_5_1, var_5_2 = var_5_0:getDimensions()

	if arg_5_4 < 0.02 then
		love.graphics.setColor(1, 1, 1, 1)
		love.graphics.draw(var_5_0, arg_5_0, arg_5_1, 0, arg_5_2 / var_5_1, arg_5_3 / var_5_2)

		if arg_5_9 then
			arg_5_9(arg_5_2, arg_5_3)
		end

		return
	end

	local var_5_3 = arg_5_2 * (arg_5_8 or var_0_4)
	local var_5_4 = var_5_3
	local var_5_5 = arg_5_0 + (var_5_4 + arg_5_4 * (arg_5_2 - var_5_3 - var_5_4 - var_0_9 / 2))
	local var_5_6 = arg_5_1 + arg_5_3 / 2 + arg_5_6

	var_0_15, var_0_16, var_0_17 = var_5_5, var_5_6, arg_5_5

	love.graphics.stencil(var_0_18, "replace", 1)
	love.graphics.setStencilTest("equal", 1)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_5_0, arg_5_0, arg_5_1, 0, arg_5_2 / var_5_1, arg_5_3 / var_5_2)

	if arg_5_9 then
		arg_5_9(arg_5_2, arg_5_3)
	end

	love.graphics.setStencilTest()
end

local var_0_20 = 1.3
local var_0_21 = 120

local function var_0_22(arg_6_0, arg_6_1, arg_6_2, arg_6_3, arg_6_4, arg_6_5, arg_6_6)
	if arg_6_4 == nil then
		arg_6_4 = 0
	end

	local var_6_0 = arg_6_5 or var_0_1.images.canTop
	local var_6_1, var_6_2 = var_6_0:getDimensions()
	local var_6_3 = arg_6_2 / var_6_1
	local var_6_4 = arg_6_3 / var_6_2

	love.graphics.push()
	love.graphics.translate(arg_6_2 / 2, arg_6_3 / 2)
	love.graphics.rotate(arg_6_4)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_6_0, 0, 0, 0, var_6_3, var_6_4, var_6_1 / 2, var_6_2 / 2)

	if arg_6_6 then
		love.graphics.translate(-arg_6_2 / 2, -arg_6_3 / 2)
		arg_6_6(arg_6_2, arg_6_3)
	end

	love.graphics.pop()
end

local function var_0_23(arg_7_0, arg_7_1, arg_7_2, arg_7_3, arg_7_4, arg_7_5, arg_7_6, arg_7_7)
	if arg_7_4 == nil then
		arg_7_4 = 0
	end

	local var_7_0 = var_0_1.images.canTwistHandle
	local var_7_1, var_7_2 = var_7_0:getDimensions()
	local var_7_3 = var_0_21
	local var_7_4 = var_0_21 * (var_7_2 / var_7_1)
	local var_7_5 = var_7_3 / var_7_1
	local var_7_6 = var_7_4 / var_7_2
	local var_7_7 = -(arg_7_3 / 2 - arg_7_3 * (arg_7_6 or var_0_6)) * var_0_20 + var_7_3

	love.graphics.push()
	love.graphics.translate(arg_7_2 / 2, arg_7_3 / 2)
	love.graphics.rotate(arg_7_4)
	love.graphics.translate(0, var_7_7)
	love.graphics.rotate(arg_7_5 or 0)

	if arg_7_7 and arg_7_7 ~= 1 then
		local var_7_8 = -var_7_3 * 0.85

		love.graphics.translate(0, var_7_8)
		love.graphics.scale(arg_7_7, arg_7_7)
		love.graphics.translate(0, -var_7_8)
	end

	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_7_0, 0, 0, -math.pi / 2, var_7_5, var_7_6, 0, var_7_2 / 2)
	love.graphics.pop()
end

local function var_0_24(arg_8_0, arg_8_1, arg_8_2, arg_8_3, arg_8_4)
	local var_8_0 = arg_8_3 or var_0_1.images.canTab
	local var_8_1 = var_8_0:getWidth()
	local var_8_2 = var_8_0:getHeight()
	local var_8_3 = var_0_9 / var_8_1 * (arg_8_4 or 1)
	local var_8_4 = var_0_10 / var_8_2 * (arg_8_4 or 1)

	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_8_0, arg_8_0, arg_8_1, arg_8_2 or 0, var_8_3, var_8_4, var_8_1 / 2, var_8_2 / 2)
end

local var_0_25 = 0
local var_0_26 = 46
local var_0_27 = 34
local var_0_28 = math.pi / 2
local var_0_29 = math.pi * 6
local var_0_30 = 4
local var_0_31 = 6
local var_0_32 = 16

local function var_0_33(arg_9_0, arg_9_1)
	local var_9_0 = var_0_8(arg_9_0)
	local var_9_1 = arg_9_0.w * var_9_0
	local var_9_2 = arg_9_0.w - 2 * var_9_1

	return var_9_1 + (arg_9_1 or 0) * (var_9_2 - var_0_9 / 2)
end

local function var_0_34(arg_10_0, arg_10_1, arg_10_2, arg_10_3, arg_10_4, arg_10_5, arg_10_6)
	local var_10_0 = var_0_1.images.canRollKey
	local var_10_1, var_10_2 = var_10_0:getDimensions()
	local var_10_3 = var_0_26
	local var_10_4 = var_10_3 * (var_10_1 / var_10_2)
	local var_10_5 = arg_10_2 * (arg_10_5 or var_0_4)
	local var_10_6 = arg_10_2 - 2 * var_10_5
	local var_10_7 = var_10_5 + (arg_10_4 or 0) * (var_10_6 - var_0_9 / 2) + var_0_30
	local var_10_8 = math.cos((arg_10_4 or 0) * var_0_29)

	love.graphics.push()
	love.graphics.translate(arg_10_0 + var_10_7, arg_10_1 + arg_10_3 * var_0_25)
	love.graphics.scale(var_10_8, 1)
	love.graphics.rotate(var_0_28)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_10_0, 0, 0, 0, var_10_4 / var_10_1 * (arg_10_6 or 1), var_10_3 / var_10_2 * (arg_10_6 or 1), var_10_1 / 2, var_10_2 / 2)
	love.graphics.pop()
end

local var_0_35

local function var_0_36(arg_11_0, arg_11_1, arg_11_2, arg_11_3, arg_11_4, arg_11_5, arg_11_6)
	local var_11_0 = var_0_1.images.canRollKeyStrip

	if not var_11_0 then
		return
	end

	local var_11_1 = arg_11_2 * (arg_11_5 or var_0_4)
	local var_11_2 = arg_11_2 - 2 * var_11_1
	local var_11_3 = var_11_1 + (arg_11_4 or 0) * (var_11_2 - var_0_9 / 2) + var_0_30
	local var_11_4 = arg_11_3 * var_0_25 + var_0_32
	local var_11_5 = arg_11_3 - arg_11_3 * (arg_11_6 or var_0_6)

	if var_11_5 <= var_11_4 then
		return
	end

	local var_11_6, var_11_7 = var_11_0:getDimensions()
	local var_11_8 = math.floor(var_11_6 / 2 + 2)

	if not var_0_35 or var_0_35.img ~= var_11_0 then
		var_0_35 = {
			img = var_11_0,
			top = love.graphics.newQuad(0, 0, var_11_6, var_11_8, var_11_6, var_11_7),
			mid = love.graphics.newQuad(0, var_11_8, var_11_6, var_11_7 - 2 * var_11_8, var_11_6, var_11_7),
			bot = love.graphics.newQuad(0, var_11_7 - var_11_8, var_11_6, var_11_8, var_11_6, var_11_7)
		}
	end

	local var_11_9 = var_0_31 / var_11_6
	local var_11_10 = var_11_8 * var_11_9
	local var_11_11 = var_11_5 - var_11_4 - 2 * var_11_10

	if var_11_11 < 0 then
		return
	end

	local var_11_12 = arg_11_0 + var_11_3 - var_0_31 / 2

	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_11_0, var_0_35.top, var_11_12, arg_11_1 + var_11_4, 0, var_11_9, var_11_9)
	love.graphics.draw(var_11_0, var_0_35.mid, var_11_12, arg_11_1 + var_11_4 + var_11_10, 0, var_11_9, var_11_11 / (var_11_7 - 2 * var_11_8))
	love.graphics.draw(var_11_0, var_0_35.bot, var_11_12, arg_11_1 + var_11_5 - var_11_10, 0, var_11_9, var_11_9)
end

local function var_0_37(arg_12_0, arg_12_1, arg_12_2, arg_12_3, arg_12_4, arg_12_5, arg_12_6, arg_12_7, arg_12_8)
	local var_12_0 = arg_12_0[arg_12_1]

	if not var_12_0 then
		var_12_0 = {}
		arg_12_0[arg_12_1] = var_12_0
	end

	var_12_0[1], var_12_0[2], var_12_0[3], var_12_0[4], var_12_0[5], var_12_0[6], var_12_0[7], var_12_0[8] = arg_12_2, arg_12_3, arg_12_4, arg_12_5, arg_12_6, arg_12_7, arg_12_8, 1
end

local var_0_38 = {
	0.7,
	0.72,
	0.77
}
local var_0_39 = {
	HL_MIX = 0.8,
	SHADOW = 0.72,
	HL_TO = -0.3,
	HL_FROM = -0.6,
	SHADOW_FROM = 0.35,
	LINE = 1.5,
	HIGHLIGHT = {
		0.94,
		0.95,
		0.97
	},
	INK = {
		0.28,
		0.28,
		0.28
	}
}
local var_0_40 = {
	FROM = 0.15,
	LEN = 0.06,
	START = 0.02
}

local function var_0_41(arg_13_0)
	local var_13_0 = var_0_0.clamp((arg_13_0 - var_0_40.START) / var_0_40.LEN, 0, 1)
	local var_13_1 = var_13_0 * var_13_0 * (3 - 2 * var_13_0)

	return (7 + 11 * arg_13_0^0.4) * (var_0_40.FROM + (1 - var_0_40.FROM) * var_13_1)
end

local var_0_42 = 48

local function var_0_43(arg_14_0, arg_14_1)
	local var_14_0 = var_0_40.START

	if arg_14_0 <= var_14_0 then
		return 0
	end

	local var_14_1 = (arg_14_0 - var_14_0) / var_0_42
	local var_14_2 = 0

	for iter_14_0 = 1, var_0_42 do
		local var_14_3 = math.max(1, var_0_41(var_14_0 + (iter_14_0 - 0.5) * var_14_1))

		var_14_2 = var_14_2 + arg_14_1 * var_14_1 / (2 * math.pi * var_14_3)
	end

	return var_14_2
end

local var_0_44

local function var_0_45()
	if not var_0_44 then
		var_0_44 = love.graphics.newShader("assets/shaders/rollcoil.glsl")
	end

	return var_0_44
end

local var_0_46 = 2
local var_0_47 = 2

local function var_0_48(arg_16_0, arg_16_1, arg_16_2, arg_16_3, arg_16_4, arg_16_5, arg_16_6, arg_16_7, arg_16_8)
	if arg_16_4 < 0.02 or arg_16_4 >= 0.99 then
		return
	end

	local var_16_0 = arg_16_2 * (arg_16_5 or var_0_4)
	local var_16_1 = arg_16_3 * (arg_16_6 or var_0_6)
	local var_16_2 = arg_16_2 - 2 * var_16_0
	local var_16_3 = arg_16_0 + (var_16_0 + arg_16_4 * (var_16_2 - var_0_9 / 2) + var_0_30)
	local var_16_4 = arg_16_1 + var_16_1 + var_0_46
	local var_16_5 = arg_16_1 + arg_16_3 - var_16_1 - var_0_47
	local var_16_6 = var_0_41(arg_16_4)

	if var_16_6 < 1 then
		return
	end

	local var_16_7 = var_0_38[1]
	local var_16_8 = var_0_38[2]
	local var_16_9 = var_0_38[3]
	local var_16_10 = var_16_3 - var_16_6
	local var_16_11 = var_16_3 + var_16_6
	local var_16_12 = var_16_5 - var_16_4
	local var_16_13 = var_0_39.HIGHLIGHT
	local var_16_14 = var_0_1.images.canRollCoil

	if var_16_14 and not love.graphics.getShader() then
		local var_16_15, var_16_16 = var_16_14:getDimensions()
		local var_16_17 = var_0_45()

		var_16_17:send("scroll", var_0_43(arg_16_4, var_16_2 - var_0_9 / 2) % 1)
		var_16_17:send("vRepeat", var_16_12 / (var_16_16 * 2 * math.pi * var_16_6 / var_16_15))
		var_16_17:send("shadowFrom", var_0_39.SHADOW_FROM)
		var_16_17:send("shadow", var_0_39.SHADOW)
		var_16_17:send("hlFrom", var_0_39.HL_FROM)
		var_16_17:send("hlTo", var_0_39.HL_TO)
		var_16_17:send("highlight", var_16_13)
		var_16_17:send("hlMix", var_0_39.HL_MIX)
		love.graphics.setShader(var_16_17)
		love.graphics.setColor(1, 1, 1, 1)
		love.graphics.draw(var_16_14, var_16_10, var_16_4, 0, 2 * var_16_6 / var_16_15, var_16_12 / var_16_16)
		love.graphics.setShader()
	else
		love.graphics.setColor(var_16_7, var_16_8, var_16_9, 1)
		love.graphics.rectangle("fill", var_16_10, var_16_4, 2 * var_16_6, var_16_12)

		local var_16_18 = var_0_39.SHADOW

		love.graphics.setColor(var_16_7 * var_16_18, var_16_8 * var_16_18, var_16_9 * var_16_18, 1)
		love.graphics.rectangle("fill", var_16_3 + var_0_39.SHADOW_FROM * var_16_6, var_16_4, (1 - var_0_39.SHADOW_FROM) * var_16_6, var_16_12)
		love.graphics.setColor(var_16_13[1], var_16_13[2], var_16_13[3], 1)
		love.graphics.rectangle("fill", var_16_3 + var_0_39.HL_FROM * var_16_6, var_16_4, (var_0_39.HL_TO - var_0_39.HL_FROM) * var_16_6, var_16_12)
	end

	local var_16_19 = var_0_39.INK

	love.graphics.setColor(var_16_19[1], var_16_19[2], var_16_19[3], 1)
	love.graphics.setLineWidth(var_0_39.LINE)
	love.graphics.line(var_16_10, var_16_4, var_16_10, var_16_5)
	love.graphics.line(var_16_11, var_16_4, var_16_11, var_16_5)
	love.graphics.setLineWidth(1)

	local var_16_20 = var_0_7[1]
	local var_16_21 = var_0_7[2]
	local var_16_22 = var_0_7[3]

	if arg_16_7 then
		var_16_20, var_16_21, var_16_22 = arg_16_7[1], arg_16_7[2], arg_16_7[3]
	end

	local var_16_23 = math.min(1.25, var_16_6 * 0.09)

	love.graphics.setColor(var_16_7 * 0.55, var_16_8 * 0.55, var_16_9 * 0.55, 1)
	love.graphics.ellipse("fill", var_16_3, var_16_4, var_16_6, var_16_23)
	love.graphics.ellipse("fill", var_16_3, var_16_5, var_16_6, var_16_23)
	love.graphics.setLineWidth(1.25)

	for iter_16_0 = 0, 1 do
		local var_16_24 = iter_16_0 == 0 and var_16_4 or var_16_5

		love.graphics.setColor(var_16_20, var_16_21, var_16_22, 0.9)
		love.graphics.ellipse("line", var_16_3, var_16_24, var_16_6, var_16_23)
		love.graphics.setColor(var_16_7 * 0.7, var_16_8 * 0.7, var_16_9 * 0.7, 0.9)

		for iter_16_1 = 1, 2 do
			love.graphics.ellipse("line", var_16_3, var_16_24, var_16_6 * (iter_16_1 / 3), var_16_23 * (iter_16_1 / 3))
		end
	end

	love.graphics.setLineWidth(1)
end

local var_0_49 = 18
local var_0_50 = math.rad(140)
local var_0_51 = 0
local var_0_52 = {
	0.7,
	0.72,
	0.77
}
local var_0_53 = 0.71
local var_0_54
local var_0_55 = {}
local var_0_56

local function var_0_57()
	if not var_0_56 then
		var_0_56 = love.graphics.newShader("assets/shaders/alpha_mask.glsl")
	end

	return var_0_56
end

local var_0_58

local function var_0_59()
	if not var_0_58 then
		var_0_58 = love.graphics.newShader("assets/shaders/peelback.glsl")
	end

	return var_0_58
end

var_0_2.shaderWarmers = {
	var_0_57,
	var_0_45,
	var_0_59
}

local function var_0_60(arg_19_0, arg_19_1)
	local var_19_0

	if arg_19_0.premium then
		var_19_0 = "golden"
	end

	if not var_19_0 then
		return false
	end

	return require("fish").beginTreatmentShader(var_19_0, arg_19_1, arg_19_0.seed or 0)
end

local function var_0_61(arg_20_0)
	if arg_20_0 then
		love.graphics.setShader()
	end
end

local var_0_62

local function var_0_63(arg_21_0, arg_21_1)
	if (arg_21_0 or 0) < 0.01 and not arg_21_1 then
		return false
	end

	var_0_62 = var_0_62 or love.graphics.newShader("assets/shaders/lid_light.glsl")

	var_0_62:send("flash", arg_21_0 or 0)
	var_0_62:send("sweep", arg_21_1 or -1)
	love.graphics.setShader(var_0_62)

	return true
end

local function var_0_64(arg_22_0, arg_22_1, arg_22_2, arg_22_3, arg_22_4, arg_22_5, arg_22_6, arg_22_7, arg_22_8, arg_22_9, arg_22_10, arg_22_11)
	if arg_22_4 < 0.02 or arg_22_4 >= 0.99 then
		return
	end

	local var_22_0 = arg_22_2 * (arg_22_6 or var_0_4)
	local var_22_1 = arg_22_3 * (arg_22_7 or var_0_6)
	local var_22_2 = arg_22_2 - 2 * var_22_0
	local var_22_3 = arg_22_0 + var_22_0
	local var_22_4 = var_22_3 + arg_22_4 * (var_22_2 - var_0_9 / 2)
	local var_22_5 = var_22_4 - var_22_3

	if var_22_5 < 3 then
		return
	end

	local var_22_6 = (arg_22_3 - 2 * var_22_1) / 2
	local var_22_7 = arg_22_1 + arg_22_3 / 2
	local var_22_8 = (arg_22_1 + var_22_1) / arg_22_3
	local var_22_9 = (arg_22_1 + arg_22_3 - var_22_1) / arg_22_3
	local var_22_10 = math.max(0.001, arg_22_4 * var_0_50)
	local var_22_11 = var_22_5 / var_22_10
	local var_22_12 = arg_22_9 or var_0_1.images.canTop
	local var_22_13 = math.pi / 2
	local var_22_14 = var_0_49
	local var_22_15 = var_22_13 < var_22_10 and math.floor(var_22_13 / var_22_10 * var_22_14) or var_22_14
	local var_22_16 = var_0_52[1]
	local var_22_17 = var_0_52[2]
	local var_22_18 = var_0_52[3]

	if arg_22_8 then
		var_22_16, var_22_17, var_22_18 = arg_22_8[1], arg_22_8[2], arg_22_8[3]
	end

	local var_22_19 = 0

	for iter_22_0 = 0, var_22_14 do
		local var_22_20 = iter_22_0 / var_22_14
		local var_22_21 = var_22_20 * var_22_10
		local var_22_22 = var_22_4 - var_22_11 * math.sin(var_22_21)
		local var_22_23 = 1 + var_22_11 * (1 - math.cos(var_22_21)) * var_0_51
		local var_22_24 = (arg_22_5 or 0) * var_22_20
		local var_22_25 = var_22_7 - var_22_6 * var_22_23 + var_22_24
		local var_22_26 = var_22_7 + var_22_6 * var_22_23 + var_22_24
		local var_22_27 = (var_22_4 - arg_22_0 - var_22_20 * var_22_5) / arg_22_2
		local var_22_28
		local var_22_29
		local var_22_30

		if var_22_21 <= var_22_13 then
			local var_22_31 = 0.72 + 0.28 * math.cos(var_22_21)

			var_22_28, var_22_29, var_22_30 = var_22_31, var_22_31, var_22_31
		else
			local var_22_32 = 0.55 + 0.45 * -math.cos(var_22_21)

			var_22_28, var_22_29, var_22_30 = var_22_16 * var_22_32, var_22_17 * var_22_32, var_22_18 * var_22_32
		end

		var_22_19 = var_22_19 + 1

		var_0_37(var_0_55, var_22_19, var_22_22, var_22_25, var_22_27, var_22_8, var_22_28, var_22_29, var_22_30)

		var_22_19 = var_22_19 + 1

		var_0_37(var_0_55, var_22_19, var_22_22, var_22_26, var_22_27, var_22_9, var_22_28, var_22_29, var_22_30)
	end

	for iter_22_1 = #var_0_55, var_22_19 + 1, -1 do
		var_0_55[iter_22_1] = nil
	end

	if var_22_15 < var_22_14 then
		var_0_55[2 * var_22_15 + 1][5], var_0_55[2 * var_22_15 + 1][6], var_0_55[2 * var_22_15 + 1][7] = 0.3, 0.3, 0.32
		var_0_55[2 * var_22_15 + 2][5], var_0_55[2 * var_22_15 + 2][6], var_0_55[2 * var_22_15 + 2][7] = 0.3, 0.3, 0.32
	end

	if not var_0_54 then
		var_0_54 = love.graphics.newMesh(2 * (var_0_49 + 1), "strip", "dynamic")
	end

	var_0_54:setVertices(var_0_55)
	love.graphics.setColor(1, 1, 1, 1)
	var_0_54:setTexture(var_22_12)
	var_0_54:setDrawRange(1, 2 * (var_22_15 + 1))
	love.graphics.draw(var_0_54, 0, 0)

	local var_22_33 = require("lidfoil")
	local var_22_34 = arg_22_10 and var_22_33.lidImage(arg_22_9)

	if var_22_34 then
		local var_22_35 = var_22_33.begin(arg_22_10, arg_22_11, arg_22_2, arg_22_3)

		if var_22_35 ~= false then
			var_0_54:setTexture(var_22_34)
			love.graphics.draw(var_0_54, 0, 0)
			var_0_54:setTexture(var_22_12)
			var_22_33.finish(var_22_35)
		end
	end

	if var_22_15 < var_22_14 then
		local var_22_36 = var_0_1.images.canRollCoil

		if var_22_36 then
			local var_22_37 = var_0_59()
			local var_22_38, var_22_39 = var_22_12:getDimensions()
			local var_22_40, var_22_41 = var_22_36:getDimensions()

			var_22_37:send("steel", var_22_36)
			var_22_37:send("steelScale", {
				var_22_38 / var_22_40,
				var_22_39 / var_22_41
			})
			var_22_37:send("steelMid", var_0_53)
			love.graphics.setShader(var_22_37)
		else
			love.graphics.setShader(var_0_57())
		end

		var_0_54:setDrawRange(2 * var_22_15 + 1, 2 * (var_22_14 - var_22_15 + 1))
		love.graphics.draw(var_0_54, 0, 0)
		love.graphics.setShader()
	end

	var_0_54:setDrawRange()
end

local function var_0_65(arg_23_0, arg_23_1, arg_23_2, arg_23_3, arg_23_4)
	local var_23_0 = arg_23_0 * (arg_23_4 or var_0_4)
	local var_23_1 = arg_23_0 - 2 * var_23_0 - var_0_9 / 2
	local var_23_2 = var_23_0 + (arg_23_2 or 0) * var_23_1
	local var_23_3 = math.max(0.001, (arg_23_2 or 0) * var_0_50)
	local var_23_4 = var_23_2 - (arg_23_2 or 0) * var_23_1 / var_23_3 * math.sin(var_23_3)
	local var_23_5 = arg_23_1 / 2 + (arg_23_3 or 0)

	return var_23_4, var_23_5
end

function var_0_2.tabWorldPos(arg_24_0, arg_24_1)
	local var_24_0 = arg_24_0.scale or 1
	local var_24_1 = var_0_8(arg_24_0)
	local var_24_2, var_24_3 = var_0_65(arg_24_0.w, arg_24_0.h, arg_24_1 or 0, 0, var_24_1)
	local var_24_4 = var_24_2 + (arg_24_0.tabOffsetX or 0) * arg_24_0.w

	return arg_24_0.x + (var_24_4 - arg_24_0.w / 2) * var_24_0, arg_24_0.y + (var_24_3 - arg_24_0.h / 2) * var_24_0
end

function var_0_2.tabGripWorldPos(arg_25_0, arg_25_1)
	local var_25_0, var_25_1 = var_0_2.tabWorldPos(arg_25_0, arg_25_1)
	local var_25_2 = arg_25_0.scale or 1
	local var_25_3 = -(arg_25_1 or 0) * 0.3

	return var_25_0 + math.cos(var_25_3) * (var_0_9 / 2) * var_25_2, var_25_1 + math.sin(var_25_3) * (var_0_9 / 2) * var_25_2
end

local var_0_66 = 38
local var_0_67 = 30

function var_0_2.isOverTab(arg_26_0, arg_26_1, arg_26_2, arg_26_3)
	local var_26_0, var_26_1 = var_0_2.tabWorldPos(arg_26_0, arg_26_3)
	local var_26_2 = arg_26_0.scale or 1
	local var_26_3 = -(arg_26_3 or 0) * 0.3
	local var_26_4 = math.cos(var_26_3)
	local var_26_5 = math.sin(var_26_3)
	local var_26_6 = var_26_0 + var_26_4 * (var_0_9 / 2) * var_26_2
	local var_26_7 = var_26_1 + var_26_5 * (var_0_9 / 2) * var_26_2
	local var_26_8 = arg_26_1 - var_26_6
	local var_26_9 = arg_26_2 - var_26_7
	local var_26_10 = var_26_8 * var_26_4 + var_26_9 * var_26_5
	local var_26_11 = -var_26_8 * var_26_5 + var_26_9 * var_26_4
	local var_26_12 = var_0_66 * var_26_2
	local var_26_13 = var_0_67 * var_26_2

	return var_26_10 * var_26_10 / (var_26_12 * var_26_12) + var_26_11 * var_26_11 / (var_26_13 * var_26_13) <= 1
end

function var_0_2.lidWorldBounds(arg_27_0)
	local var_27_0 = arg_27_0.scale or 1
	local var_27_1 = var_0_13(arg_27_0, 0)
	local var_27_2 = var_0_13(arg_27_0, 1)

	return arg_27_0.x + (var_27_1 - arg_27_0.w / 2) * var_27_0, arg_27_0.x + (var_27_2 - arg_27_0.w / 2) * var_27_0
end

function var_0_2.isOverBody(arg_28_0, arg_28_1, arg_28_2)
	local var_28_0 = arg_28_0.scale or 1

	if arg_28_0.coverShape == "disc" then
		local var_28_1 = arg_28_0.h / 2 * var_28_0
		local var_28_2 = arg_28_1 - arg_28_0.x
		local var_28_3 = arg_28_2 - arg_28_0.y

		return var_28_2 * var_28_2 + var_28_3 * var_28_3 <= var_28_1 * var_28_1
	end

	local var_28_4 = arg_28_0.coverShape == "square" and arg_28_0.h * var_28_0 or arg_28_0.w * var_28_0
	local var_28_5 = arg_28_0.h * var_28_0
	local var_28_6 = arg_28_0.rotation or 0
	local var_28_7 = arg_28_1 - arg_28_0.x
	local var_28_8 = arg_28_2 - arg_28_0.y
	local var_28_9 = math.cos(var_28_6)
	local var_28_10 = math.sin(var_28_6)
	local var_28_11 = var_28_7 * var_28_9 + var_28_8 * var_28_10
	local var_28_12 = -var_28_7 * var_28_10 + var_28_8 * var_28_9

	return var_28_11 >= -var_28_4 / 2 and var_28_11 <= var_28_4 / 2 and var_28_12 >= -var_28_5 / 2 and var_28_12 <= var_28_5 / 2
end

local function var_0_68(arg_29_0)
	local var_29_0 = arg_29_0.bodyImage or var_0_1.images.canBody
	local var_29_1 = var_0_1.spriteBounds[var_29_0]

	if not var_29_1 then
		return 0, 0, arg_29_0.w, arg_29_0.h
	end

	local var_29_2 = arg_29_0.w / var_29_0:getWidth()
	local var_29_3 = arg_29_0.h / var_29_0:getHeight()

	return var_29_1.x * var_29_2, var_29_1.y * var_29_3, var_29_1.w * var_29_2, var_29_1.h * var_29_3
end

function var_0_2.isOverArt(arg_30_0, arg_30_1, arg_30_2, arg_30_3)
	local var_30_0 = arg_30_0.scale or 1
	local var_30_1, var_30_2, var_30_3, var_30_4 = var_0_68(arg_30_0)
	local var_30_5 = var_30_1 + var_30_3 / 2 - arg_30_0.w / 2
	local var_30_6 = var_30_2 + var_30_4 / 2 - arg_30_0.h / 2
	local var_30_7 = arg_30_0.rotation or 0
	local var_30_8 = math.cos(var_30_7)
	local var_30_9 = math.sin(var_30_7)
	local var_30_10 = arg_30_1 - arg_30_0.x
	local var_30_11 = arg_30_2 - arg_30_0.y
	local var_30_12 = (var_30_10 * var_30_8 + var_30_11 * var_30_9) / var_30_0 - var_30_5
	local var_30_13 = (-var_30_10 * var_30_9 + var_30_11 * var_30_8) / var_30_0 - var_30_6
	local var_30_14 = var_30_3 / 2 + (arg_30_3 or 0) / var_30_0
	local var_30_15 = var_30_4 / 2 + (arg_30_3 or 0) / var_30_0

	if arg_30_0.coverShape == "disc" then
		return var_30_12 * var_30_12 / (var_30_14 * var_30_14) + var_30_13 * var_30_13 / (var_30_15 * var_30_15) <= 1
	end

	return var_30_14 >= math.abs(var_30_12) and var_30_15 >= math.abs(var_30_13)
end

local function var_0_69(arg_31_0, arg_31_1, arg_31_2)
	love.graphics.translate(arg_31_0.x + arg_31_1, arg_31_0.y + arg_31_2)

	if arg_31_0.rotation then
		love.graphics.rotate(arg_31_0.rotation)
	end

	local var_31_0 = arg_31_0.scale or 1

	love.graphics.scale(arg_31_0.squashX * var_31_0, arg_31_0.squashY * var_31_0)
	love.graphics.translate(-arg_31_0.w / 2, -arg_31_0.h / 2)
end

function var_0_2.toLocal(arg_32_0, arg_32_1, arg_32_2)
	local var_32_0 = arg_32_0.scale or 1
	local var_32_1 = arg_32_0.rotation or 0
	local var_32_2 = math.cos(var_32_1)
	local var_32_3 = math.sin(var_32_1)
	local var_32_4 = arg_32_1 - arg_32_0.x
	local var_32_5 = arg_32_2 - arg_32_0.y

	return (var_32_4 * var_32_2 + var_32_5 * var_32_3) / ((arg_32_0.squashX or 1) * var_32_0) + arg_32_0.w / 2, (-var_32_4 * var_32_3 + var_32_5 * var_32_2) / ((arg_32_0.squashY or 1) * var_32_0) + arg_32_0.h / 2
end

function var_0_2.toWorld(arg_33_0, arg_33_1, arg_33_2)
	local var_33_0 = arg_33_0.scale or 1
	local var_33_1 = arg_33_0.rotation or 0
	local var_33_2 = math.cos(var_33_1)
	local var_33_3 = math.sin(var_33_1)
	local var_33_4 = (arg_33_1 - arg_33_0.w / 2) * (arg_33_0.squashX or 1) * var_33_0
	local var_33_5 = (arg_33_2 - arg_33_0.h / 2) * (arg_33_0.squashY or 1) * var_33_0

	return arg_33_0.x + var_33_4 * var_33_2 - var_33_5 * var_33_3, arg_33_0.y + var_33_4 * var_33_3 + var_33_5 * var_33_2
end

function var_0_2.tabRestLocal(arg_34_0)
	return var_0_13(arg_34_0, 0), arg_34_0.h / 2, var_0_9 / 2, var_0_10 / 2
end

local function var_0_70(arg_35_0, arg_35_1)
	if arg_35_1.barnacles and arg_35_1.barnacles[1] and not arg_35_1.primed and (arg_35_1.peel or 0) < 0.02 then
		require("barnacles").drawOn(arg_35_1)
	end
end

function var_0_2.drawBody(arg_36_0, arg_36_1, arg_36_2, arg_36_3)
	love.graphics.push()
	var_0_69(arg_36_0, arg_36_1, arg_36_2)

	local var_36_0 = var_0_60(arg_36_0, arg_36_0.bodyImage or var_0_1.images.canBody)

	var_0_14(0, 0, arg_36_0.w, arg_36_0.h, arg_36_0.bodyImage)
	var_0_61(var_36_0)
	require("lidfoil").drawBody(arg_36_0, arg_36_3)

	if arg_36_3 then
		var_0_70(arg_36_0, arg_36_3)
	end

	love.graphics.pop()
end

local var_0_71 = {
	0.85,
	0.99,
	0.27
}
local var_0_72

local function var_0_73(arg_37_0)
	if not var_0_72 then
		local var_37_0 = var_0_1.images

		var_0_72 = {
			[var_37_0.canBody] = var_0_71,
			[var_37_0.caseBodies.scraps] = {
				0.44,
				0.99,
				0.49
			},
			[var_37_0.caseBodies.goldies] = {
				0.84,
				0.97,
				0.27
			},
			[var_37_0.caseBodies.smugglers] = {
				0.64,
				0.93,
				0.08
			},
			[var_37_0.caseBodies.saltycatch] = {
				0.81,
				0.96,
				0.27
			},
			[var_37_0.caseBodies.mystery] = {
				0.64,
				0.93,
				0.08
			},
			[var_37_0.caseBodies.crab] = {
				0.44,
				1,
				0.07
			},
			[var_37_0.caseBodies.bitfish] = {
				0.64,
				0.95,
				0
			},
			[var_37_0.caseBodies.reservestock] = {
				0.93,
				0.66,
				0.11
			},
			[var_37_0.caseBodies.primepulls] = {
				0.65,
				0.95,
				0.16
			}
		}
	end

	return var_0_72[arg_37_0] or var_0_1.bodyShadows[arg_37_0] or var_0_71
end

function var_0_2.drawDropShadow(arg_38_0, arg_38_1, arg_38_2, arg_38_3)
	local var_38_0 = var_0_73(arg_38_0.bodyImage or var_0_1.images.canBody)
	local var_38_1 = arg_38_0.w * var_38_0[1]
	local var_38_2 = arg_38_0.h * var_38_0[2]
	local var_38_3 = var_38_2 * var_38_0[3]

	love.graphics.push()
	var_0_69(arg_38_0, arg_38_1 or 0, arg_38_2 or 0)
	love.graphics.setColor(0, 0, 0, arg_38_3 or 0.4)
	love.graphics.rectangle("fill", (arg_38_0.w - var_38_1) / 2, (arg_38_0.h - var_38_2) / 2, var_38_1, var_38_2, var_38_3, var_38_3)
	love.graphics.pop()
end

function var_0_2.drawShadow(arg_39_0, arg_39_1, arg_39_2, arg_39_3)
	local var_39_0 = arg_39_0.backImage or var_0_1.images.canBack

	love.graphics.push()
	var_0_69(arg_39_0, arg_39_1 or 0, arg_39_2 or 0)
	love.graphics.setColor(0, 0, 0, arg_39_3 or 0.4)
	love.graphics.draw(var_39_0, 0, 0, 0, arg_39_0.w / var_39_0:getWidth(), arg_39_0.h / var_39_0:getHeight())
	love.graphics.pop()
end

function var_0_2.drawBack(arg_40_0, arg_40_1, arg_40_2)
	local var_40_0 = arg_40_0.backImage or var_0_1.images.canBack

	love.graphics.push()
	var_0_69(arg_40_0, arg_40_1, arg_40_2)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_40_0, 0, 0, 0, arg_40_0.w / var_40_0:getWidth(), arg_40_0.h / var_40_0:getHeight())
	love.graphics.pop()
end

local function var_0_74(arg_41_0, arg_41_1)
	return require("lideyes").overlayFor(arg_41_0, arg_41_1) or require("lidfoil").overlayFor(arg_41_0, arg_41_1)
end

function var_0_2.drawLid(arg_42_0, arg_42_1, arg_42_2, arg_42_3)
	if arg_42_1.released then
		return
	end

	local var_42_0 = var_0_8(arg_42_0)

	love.graphics.push()
	var_0_69(arg_42_0, arg_42_2, arg_42_3)

	local var_42_1 = var_0_60(arg_42_0, arg_42_0.lidImage or var_0_1.images.canTop)

	var_0_19(0, 0, arg_42_0.w, arg_42_0.h, arg_42_1.peel, 0, 0, arg_42_0.lidImage, var_42_0, var_0_74(arg_42_0, arg_42_1))
	var_0_61(var_42_1)

	if var_0_63(arg_42_1.lidFlash, arg_42_1.lidSweep) then
		var_0_19(0, 0, arg_42_0.w, arg_42_0.h, arg_42_1.peel, 0, 0, arg_42_0.lidImage, var_42_0)
		love.graphics.setShader()
	end

	love.graphics.pop()
end

function var_0_2.drawPeelFlap(arg_43_0, arg_43_1, arg_43_2, arg_43_3)
	if arg_43_1.released then
		return
	end

	local var_43_0, var_43_1, var_43_2 = var_0_8(arg_43_0)

	love.graphics.push()
	var_0_69(arg_43_0, arg_43_2, arg_43_3)

	local var_43_3 = var_0_60(arg_43_0, arg_43_0.lidImage or var_0_1.images.canTop)

	var_0_64(0, 0, arg_43_0.w, arg_43_0.h, arg_43_1.peel or 0, arg_43_1.tabYOffset or 0, var_43_0, var_43_2, arg_43_0.seamColor, arg_43_0.lidImage, arg_43_0, arg_43_1)
	var_0_61(var_43_3)
	love.graphics.pop()
end

function var_0_2.drawLidTwist(arg_44_0, arg_44_1, arg_44_2, arg_44_3)
	if arg_44_1.released then
		return
	end

	love.graphics.push()
	var_0_69(arg_44_0, arg_44_2, arg_44_3)

	local var_44_0 = var_0_60(arg_44_0, arg_44_0.lidImage or var_0_1.images.canTop)

	var_0_22(0, 0, arg_44_0.w, arg_44_0.h, arg_44_1.twist or 0, arg_44_0.lidImage, var_0_74(arg_44_0, arg_44_1))
	var_0_61(var_44_0)

	if var_0_63(arg_44_1.lidFlash, arg_44_1.lidSweep) then
		var_0_22(0, 0, arg_44_0.w, arg_44_0.h, arg_44_1.twist or 0, arg_44_0.lidImage)
		love.graphics.setShader()
	end

	love.graphics.pop()
end

function var_0_2.drawTwistHandle(arg_45_0, arg_45_1, arg_45_2, arg_45_3)
	if arg_45_1.released then
		return
	end

	local var_45_0, var_45_1, var_45_2 = var_0_8(arg_45_0)
	local var_45_3 = 1 + (arg_45_1.tabPop or 0)

	love.graphics.push()
	var_0_69(arg_45_0, arg_45_2, arg_45_3)
	var_0_23(0, 0, arg_45_0.w, arg_45_0.h, arg_45_1.twist or 0, arg_45_1.tabRotation or 0, var_45_2, var_45_3)

	if var_0_63(arg_45_1.tabFlash) then
		var_0_23(0, 0, arg_45_0.w, arg_45_0.h, arg_45_1.twist or 0, arg_45_1.tabRotation or 0, var_45_2, var_45_3)
		love.graphics.setShader()
	end

	love.graphics.pop()
end

function var_0_2.handleWorldPos(arg_46_0, arg_46_1)
	arg_46_1 = arg_46_1 or 0

	local var_46_0 = arg_46_0.scale or 1
	local var_46_1, var_46_2, var_46_3 = var_0_8(arg_46_0)
	local var_46_4 = arg_46_0.h / 2 - arg_46_0.h * var_46_3

	return arg_46_0.x + math.sin(arg_46_1) * var_46_4 * var_0_20 * var_46_0, arg_46_0.y + -math.cos(arg_46_1) * var_46_4 * var_0_20 * var_46_0
end

function var_0_2.isOverHandle(arg_47_0, arg_47_1, arg_47_2, arg_47_3)
	local var_47_0, var_47_1 = var_0_2.handleWorldPos(arg_47_0, arg_47_3)
	local var_47_2 = arg_47_0.scale or 1
	local var_47_3 = math.max(var_0_11, var_0_12) * var_47_2
	local var_47_4 = arg_47_1 - var_47_0
	local var_47_5 = arg_47_2 - var_47_1

	return var_47_4 * var_47_4 + var_47_5 * var_47_5 <= var_47_3 * var_47_3
end

function var_0_2.drawRollKey(arg_48_0, arg_48_1, arg_48_2, arg_48_3)
	if arg_48_1.released then
		return
	end

	local var_48_0, var_48_1, var_48_2 = var_0_8(arg_48_0)
	local var_48_3 = 1 + (arg_48_1.tabPop or 0)

	love.graphics.push()
	var_0_69(arg_48_0, arg_48_2, arg_48_3)

	local var_48_4 = var_0_60(arg_48_0, var_0_1.images.canRollKeyStrip)

	var_0_36(0, 0, arg_48_0.w, arg_48_0.h, arg_48_1.peel or 0, var_48_0, var_48_2)
	var_0_61(var_48_4)
	var_0_34(0, 0, arg_48_0.w, arg_48_0.h, arg_48_1.peel or 0, var_48_0, var_48_3)

	if var_0_63(arg_48_1.tabFlash) then
		var_0_34(0, 0, arg_48_0.w, arg_48_0.h, arg_48_1.peel or 0, var_48_0, var_48_3)
		love.graphics.setShader()
	end

	love.graphics.pop()
end

function var_0_2.drawRollCoil(arg_49_0, arg_49_1, arg_49_2, arg_49_3)
	if arg_49_1.released then
		return
	end

	local var_49_0, var_49_1, var_49_2 = var_0_8(arg_49_0)

	love.graphics.push()
	var_0_69(arg_49_0, arg_49_2, arg_49_3)

	local var_49_3 = var_0_60(arg_49_0, arg_49_0.lidImage or var_0_1.images.canTop)

	var_0_48(0, 0, arg_49_0.w, arg_49_0.h, arg_49_1.peel or 0, var_49_0, var_49_2, arg_49_0.seamColor, arg_49_0.lidImage)
	var_0_61(var_49_3)
	love.graphics.pop()
end

function var_0_2.keyWorldPos(arg_50_0, arg_50_1)
	local var_50_0 = arg_50_0.scale or 1
	local var_50_1 = var_0_33(arg_50_0, arg_50_1 or 0) + var_0_30

	return arg_50_0.x + (var_50_1 - arg_50_0.w / 2) * var_50_0, arg_50_0.y + (arg_50_0.h * var_0_25 - arg_50_0.h / 2) * var_50_0
end

function var_0_2.isOverKey(arg_51_0, arg_51_1, arg_51_2, arg_51_3)
	local var_51_0, var_51_1 = var_0_2.keyWorldPos(arg_51_0, arg_51_3)
	local var_51_2 = arg_51_0.scale or 1
	local var_51_3 = var_0_27 * var_51_2
	local var_51_4 = arg_51_1 - var_51_0
	local var_51_5 = arg_51_2 - var_51_1

	return var_51_4 * var_51_4 + var_51_5 * var_51_5 <= var_51_3 * var_51_3
end

function var_0_2.gripWorldPos(arg_52_0, arg_52_1)
	if arg_52_0.openType == "twist" then
		return var_0_2.handleWorldPos(arg_52_0, arg_52_1.twist)
	elseif arg_52_0.openType == "rollkey" then
		return var_0_2.keyWorldPos(arg_52_0, arg_52_1.peel)
	end

	return var_0_2.tabWorldPos(arg_52_0, arg_52_1.peel)
end

function var_0_2.isOverGrip(arg_53_0, arg_53_1, arg_53_2, arg_53_3)
	if arg_53_0.openType == "twist" then
		return var_0_2.isOverHandle(arg_53_0, arg_53_1, arg_53_2, arg_53_3.twist)
	elseif arg_53_0.openType == "rollkey" then
		return var_0_2.isOverKey(arg_53_0, arg_53_1, arg_53_2, arg_53_3.peel)
	end

	return var_0_2.isOverTab(arg_53_0, arg_53_1, arg_53_2, arg_53_3.peel)
end

function var_0_2.drawTab(arg_54_0, arg_54_1, arg_54_2, arg_54_3)
	if arg_54_1.released then
		return
	end

	love.graphics.push()
	var_0_69(arg_54_0, arg_54_2, arg_54_3)

	local var_54_0 = var_0_8(arg_54_0)
	local var_54_1, var_54_2 = var_0_65(arg_54_0.w, arg_54_0.h, arg_54_1.peel, arg_54_1.tabYOffset or 0, var_54_0)
	local var_54_3 = var_54_1 + (arg_54_0.tabOffsetX or 0) * arg_54_0.w
	local var_54_4 = -(arg_54_1.peel or 0) * 0.3 + (arg_54_1.tabRotation or 0)

	love.graphics.push()
	love.graphics.translate(var_54_3, var_54_2)
	love.graphics.rotate(var_54_4)

	local var_54_5 = 1 + (arg_54_1.tabPop or 0)
	local var_54_6 = var_0_60(arg_54_0, arg_54_0.tabImage or var_0_1.images.canTab)

	var_0_24(var_0_9 / 2, 0, 0, arg_54_0.tabImage, var_54_5)
	var_0_61(var_54_6)

	if var_0_63(arg_54_1.tabFlash) then
		var_0_24(var_0_9 / 2, 0, 0, arg_54_0.tabImage, var_54_5)
		love.graphics.setShader()
	end

	love.graphics.pop()
	love.graphics.pop()
end

function var_0_2.draw(arg_55_0, arg_55_1, arg_55_2, arg_55_3)
	if arg_55_0.openType == "twist" then
		var_0_2.drawTwistHandle(arg_55_0, arg_55_1, arg_55_2, arg_55_3)
		var_0_2.drawLidTwist(arg_55_0, arg_55_1, arg_55_2, arg_55_3)
		var_0_2.drawBody(arg_55_0, arg_55_2, arg_55_3, arg_55_1)
	elseif arg_55_0.openType == "rollkey" then
		var_0_2.drawLid(arg_55_0, arg_55_1, arg_55_2, arg_55_3)
		var_0_2.drawBody(arg_55_0, arg_55_2, arg_55_3, arg_55_1)
		var_0_2.drawRollKey(arg_55_0, arg_55_1, arg_55_2, arg_55_3)
		var_0_2.drawRollCoil(arg_55_0, arg_55_1, arg_55_2, arg_55_3)
	else
		var_0_2.drawLid(arg_55_0, arg_55_1, arg_55_2, arg_55_3)
		var_0_2.drawBody(arg_55_0, arg_55_2, arg_55_3, arg_55_1)
		var_0_2.drawPeelFlap(arg_55_0, arg_55_1, arg_55_2, arg_55_3)
		var_0_2.drawTab(arg_55_0, arg_55_1, arg_55_2, arg_55_3)
	end
end

function var_0_2.drawDetachedLid(arg_56_0, arg_56_1, arg_56_2, arg_56_3, arg_56_4, arg_56_5, arg_56_6, arg_56_7)
	local var_56_0 = arg_56_5 or var_0_1.images.canTop
	local var_56_1 = arg_56_2 / var_56_0:getWidth()
	local var_56_2 = arg_56_3 / var_56_0:getHeight()
	local var_56_3 = var_56_0:getWidth() / 2
	local var_56_4 = var_56_0:getHeight() / 2

	love.graphics.push()
	love.graphics.translate(arg_56_0, arg_56_1)
	love.graphics.rotate(arg_56_4 or 0)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_56_0, 0, 0, 0, var_56_1, var_56_2, var_56_3, var_56_4)
	require("lidfoil").drawDetached(var_56_0, arg_56_2, arg_56_3)

	if var_0_63(arg_56_6, arg_56_7) then
		love.graphics.draw(var_56_0, 0, 0, 0, var_56_1, var_56_2, var_56_3, var_56_4)
		love.graphics.setShader()
	end

	love.graphics.pop()
end

return var_0_2
