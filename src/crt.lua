local var_0_0 = require("util")
local var_0_1 = {}
local var_0_2 = 0.67
local var_0_3 = 6
local var_0_4 = 0.18
local var_0_5 = 1.5
local var_0_6 = 0.15
local var_0_7 = 1.6
local var_0_8 = {
	1.1,
	0.97,
	0.78
}
local var_0_9 = 0.85
local var_0_10 = 0.6
local var_0_11 = 2.5
local var_0_12 = math.pi * 100
local var_0_13
local var_0_14
local var_0_15
local var_0_16
local var_0_17 = {
	stencil = true
}
local var_0_18 = true
local var_0_19 = var_0_2
local var_0_20 = 0
local var_0_21 = 0
local var_0_22 = 0
local var_0_23 = 0
local var_0_24 = 0

local function var_0_25()
	if var_0_14 then
		var_0_14:release()
	end

	var_0_14, var_0_15, var_0_16 = nil
end

local function var_0_26()
	local var_2_0, var_2_1 = love.graphics.getDimensions()

	if var_0_14 and var_0_14:getWidth() == var_2_0 and var_0_14:getHeight() == var_2_1 then
		return
	end

	var_0_25()

	var_0_14 = love.graphics.newCanvas(var_2_0, var_2_1)

	var_0_14:setFilter("linear", "linear")

	var_0_15 = {
		var_0_14,
		stencil = true
	}
	var_0_16 = {
		var_2_0,
		var_2_1
	}
end

function var_0_1.load()
	var_0_13 = love.graphics.newShader("assets/shaders/crt.glsl")

	var_0_13:send("curvature", var_0_3)
	var_0_13:send("scanline_intensity", var_0_4)
	var_0_13:send("aberration", var_0_5)
	var_0_13:send("vignette_strength", var_0_6)
	var_0_13:send("film_tint", var_0_8)
	var_0_13:send("film_desat", var_0_9)
	var_0_13:send("film_vignette", var_0_10)
end

function var_0_1.setEnabled(arg_4_0)
	var_0_18 = arg_4_0 and true or false

	if not var_0_18 then
		var_0_25()
	end
end

function var_0_1.setStrength(arg_5_0)
	var_0_19 = var_0_0.clamp(arg_5_0 or 1, 0, 1)
end

function var_0_1.setFilm(arg_6_0)
	var_0_22 = arg_6_0 and 1 or 0
end

function var_0_1.setFrost(arg_7_0)
	var_0_24 = arg_7_0 and 1 or 0

	if not arg_7_0 then
		var_0_23 = 0
	end
end

function var_0_1.frost()
	return var_0_23
end

local function var_0_27(arg_9_0, arg_9_1, arg_9_2)
	if arg_9_0 < arg_9_1 then
		return math.min(arg_9_1, arg_9_0 + arg_9_2)
	end

	if arg_9_1 < arg_9_0 then
		return math.max(arg_9_1, arg_9_0 - arg_9_2)
	end

	return arg_9_0
end

function var_0_1.update(arg_10_0)
	arg_10_0 = arg_10_0 or 0
	var_0_20 = (var_0_20 + arg_10_0) % var_0_12

	if var_0_23 < var_0_24 then
		var_0_23 = math.min(var_0_24, var_0_23 + var_0_11 * arg_10_0)
	end

	var_0_21 = var_0_27(var_0_21, var_0_22, var_0_7 * arg_10_0)
end

local function var_0_28(arg_11_0)
	if arg_11_0 then
		var_0_17[1] = arg_11_0

		love.graphics.setCanvas(var_0_17)

		var_0_17[1] = nil
	else
		love.graphics.setCanvas()
	end
end

function var_0_1.draw(arg_12_0)
	if not var_0_13 or not var_0_18 and var_0_21 <= 0 and var_0_23 <= 0 then
		var_0_25()
		arg_12_0()

		return
	end

	var_0_26()

	local var_12_0 = love.graphics.getCanvas()

	love.graphics.setCanvas(var_0_15)
	love.graphics.clear(var_0_0.DARK_BG[1], var_0_0.DARK_BG[2], var_0_0.DARK_BG[3], 1)
	arg_12_0()
	var_0_28(var_12_0)
	var_0_13:send("strength", var_0_18 and var_0_19 or 0)
	var_0_13:send("screen_size", var_0_16)
	var_0_13:send("time", var_0_20)
	var_0_13:send("film", var_0_21)
	var_0_13:send("frost", var_0_23)
	love.graphics.setShader(var_0_13)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_0_14, 0, 0)
	love.graphics.setShader()
end

return var_0_1
