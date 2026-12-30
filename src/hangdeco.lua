local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = {}
local var_0_3 = math.pi * 2
local var_0_4 = {
	TOP_Y = -5,
	START_X = -40,
	SCALE = 0.5
}
local var_0_5 = {
	ALPHA = 0.9,
	CLOSE_SCALE = 2.2,
	CLOSE = 18,
	BENCH = 28,
	SIZE = {
		3,
		6
	},
	FALL = {
		18,
		34
	},
	SWAY = {
		8,
		22
	},
	SPIN = {
		0.6,
		2.2
	},
	FLIP = {
		2,
		5
	},
	COLORS = {
		{
			0.98,
			0.78,
			0.3
		},
		{
			0.18,
			0.62,
			0.6
		},
		{
			0.95,
			0.91,
			0.8
		},
		{
			0.3,
			0.45,
			0.76
		},
		{
			0.86,
			0.26,
			0.23
		}
	}
}
local var_0_6 = {
	SPECKS = 30,
	PIN_Y = -20,
	CLOSE_SCALE = 3,
	DROP = 66,
	SPIN = 0.6,
	R = 24,
	DIM_FADE = 3,
	X = 0.5,
	DIM = 0.45,
	HALO_A = 0.22,
	HALO_R = 5,
	HUE_DRIFT = 0.06,
	SPECK_A = 0.5,
	SPECK_R = {
		14,
		34
	},
	DIM_COL = {
		0.06,
		0.03,
		0.02
	},
	LIGHT = {
		-0.55,
		-0.65
	}
}

local function var_0_7(arg_1_0, arg_1_1)
	return arg_1_0[1] + (arg_1_0[2] - arg_1_0[1]) * arg_1_1
end

local function var_0_8(arg_2_0, arg_2_1, arg_2_2, arg_2_3, arg_2_4)
	local var_2_0 = var_0_5
	local var_2_1 = var_0_0.hash01(arg_2_0, 2.1)
	local var_2_2 = var_0_0.hash01(arg_2_0, 5.7)
	local var_2_3 = var_0_0.hash01(arg_2_0, 9.3)
	local var_2_4 = var_0_0.hash01(arg_2_0, 13.1)
	local var_2_5 = var_0_0.hash01(arg_2_0, 17.9)
	local var_2_6 = var_0_7(var_2_0.SIZE, var_2_2) * arg_2_3
	local var_2_7 = var_2_6 * 2
	local var_2_8 = arg_2_2 + var_2_7 * 2
	local var_2_9 = (var_2_3 * var_2_8 + arg_2_4 * var_0_7(var_2_0.FALL, var_2_4) * arg_2_3) % var_2_8 - var_2_7
	local var_2_10 = var_2_1 * arg_2_1 + math.sin(arg_2_4 * (0.6 + var_2_5) + arg_2_0 * 2.3) * var_0_7(var_2_0.SWAY, var_2_2) * arg_2_3
	local var_2_11 = arg_2_0 * 1.1 + arg_2_4 * var_0_7(var_2_0.SPIN, var_2_5) * (var_2_4 < 0.5 and -1 or 1)
	local var_2_12 = math.cos(arg_2_0 * 0.7 + arg_2_4 * var_0_7(var_2_0.FLIP, var_2_3))
	local var_2_13 = var_2_0.COLORS[(arg_2_0 - 1) % #var_2_0.COLORS + 1]
	local var_2_14 = var_2_12 < 0 and 0.78 or 1

	love.graphics.setColor(var_2_13[1] * var_2_14, var_2_13[2] * var_2_14, var_2_13[3] * var_2_14, var_2_0.ALPHA)
	love.graphics.push()
	love.graphics.translate(var_2_10, var_2_9)
	love.graphics.rotate(var_2_11)
	love.graphics.scale(math.max(0.15, math.abs(var_2_12)), 1)
	love.graphics.rectangle("fill", -var_2_6 / 2, -var_2_6 * 0.8, var_2_6, var_2_6 * 1.6)
	love.graphics.pop()
end

local function var_0_9(arg_3_0, arg_3_1, arg_3_2, arg_3_3, arg_3_4)
	for iter_3_0 = 1, arg_3_2 do
		var_0_8(iter_3_0, arg_3_0, arg_3_1, arg_3_3, arg_3_4)
	end
end

local function var_0_10(arg_4_0, arg_4_1)
	local var_4_0 = var_0_4
	local var_4_1 = var_0_1.images.bunting

	if not var_4_1 then
		return
	end

	local var_4_2 = var_4_1:getWidth() * var_4_0.SCALE - 1

	love.graphics.setColor(1, 1, 1, arg_4_1)

	for iter_4_0 = var_4_0.START_X, arg_4_0, var_4_2 do
		love.graphics.draw(var_4_1, iter_4_0, var_4_0.TOP_Y, 0, var_4_0.SCALE, var_4_0.SCALE)
	end
end

local var_0_11

local function var_0_12()
	if not var_0_11 then
		local var_5_0 = 64
		local var_5_1 = love.image.newImageData(var_5_0, var_5_0)

		var_5_1:mapPixel(function(arg_6_0, arg_6_1)
			local var_6_0 = (arg_6_0 + 0.5) / var_5_0 * 2 - 1
			local var_6_1 = (arg_6_1 + 0.5) / var_5_0 * 2 - 1
			local var_6_2 = math.max(0, 1 - math.sqrt(var_6_0 * var_6_0 + var_6_1 * var_6_1))

			return 1, 1, 1, var_6_2 * var_6_2 * (3 - 2 * var_6_2)
		end)

		var_0_11 = love.graphics.newImage(var_5_1)
	end

	return var_0_11
end

local var_0_13

local function var_0_14()
	if not var_0_13 then
		var_0_13 = love.graphics.newShader("assets/shaders/discoball.glsl")
	end

	return var_0_13
end

local function var_0_15(arg_8_0, arg_8_1, arg_8_2, arg_8_3, arg_8_4)
	local var_8_0 = var_0_6
	local var_8_1 = var_0_1.images.discoBall

	if not var_8_1 then
		return
	end

	local var_8_2 = var_0_14()

	var_8_2:send("scroll", (arg_8_4 or 0.4) * var_8_0.SPIN / var_0_3 % 1)
	var_8_2:send("light", var_8_0.LIGHT)
	love.graphics.setShader(var_8_2)
	love.graphics.setColor(1, 1, 1, arg_8_3)
	love.graphics.draw(var_8_1, arg_8_0 - arg_8_2, arg_8_1 - arg_8_2, 0, 2 * arg_8_2 / var_8_1:getWidth(), 2 * arg_8_2 / var_8_1:getHeight())
	love.graphics.setShader()
	love.graphics.setColor(0.1, 0.1, 0.12, 0.6 * arg_8_3)
	love.graphics.setLineWidth(1.6)
	love.graphics.circle("line", arg_8_0, arg_8_1, arg_8_2)
end

local var_0_16 = {}

local function var_0_17(arg_9_0)
	local var_9_0 = var_0_6
	local var_9_1 = arg_9_0 * var_9_0.X

	if not var_0_16.board then
		local var_9_2 = require("swingboard").new(2 * var_9_0.R, 2 * var_9_0.R, var_9_1, var_9_0.DROP, var_9_0.PIN_Y)

		var_9_2.stringW, var_9_2.knotR = 2, 0
		var_0_16.board = var_9_2
	end

	var_0_16.board.ax = var_9_1

	return var_0_16.board
end

local var_0_18
local var_0_19

local function var_0_20()
	var_0_15(var_0_6.R, var_0_6.R, var_0_6.R, var_0_18, var_0_19)
end

local function var_0_21(arg_11_0, arg_11_1, arg_11_2, arg_11_3)
	local var_11_0 = arg_11_0:getWidth()

	love.graphics.draw(arg_11_0, arg_11_1, arg_11_2, 0, 2 * arg_11_3 / var_11_0, 2 * arg_11_3 / var_11_0, var_11_0 / 2, var_11_0 / 2)
end

local function var_0_22(arg_12_0, arg_12_1, arg_12_2, arg_12_3, arg_12_4, arg_12_5, arg_12_6)
	local var_12_0 = var_0_6

	love.graphics.setBlendMode("add")

	local var_12_1 = var_0_12()
	local var_12_2 = math.max(arg_12_2, arg_12_3) * 0.65

	for iter_12_0 = 1, var_12_0.SPECKS do
		local var_12_3 = var_0_0.hash01(iter_12_0, 1.7)
		local var_12_4 = var_0_0.hash01(iter_12_0, 4.3)
		local var_12_5 = var_0_0.hash01(iter_12_0, 8.9)
		local var_12_6 = iter_12_0 / var_12_0.SPECKS * var_0_3 + arg_12_5 * 0.22
		local var_12_7 = var_12_2 * (0.2 + 0.8 * var_12_3)
		local var_12_8 = arg_12_0 + math.cos(var_12_6) * var_12_7
		local var_12_9 = arg_12_1 + math.abs(math.sin(var_12_6)) * var_12_7 * 0.75 + var_12_7 * 0.25
		local var_12_10 = (var_12_0.SPECK_R[1] + (var_12_0.SPECK_R[2] - var_12_0.SPECK_R[1]) * var_12_4) * arg_12_6
		local var_12_11 = 0.65 + 0.35 * math.sin(arg_12_5 * 2 + iter_12_0 * 1.9)
		local var_12_12, var_12_13, var_12_14 = var_0_0.rainbowVivid(var_12_5 + arg_12_5 * var_12_0.HUE_DRIFT)

		love.graphics.setColor(var_12_12, var_12_13, var_12_14, var_12_0.SPECK_A * var_12_11 * arg_12_4)
		var_0_21(var_12_1, var_12_8, var_12_9, var_12_10)
	end

	love.graphics.setBlendMode("alpha")
end

local function var_0_23(arg_13_0, arg_13_1, arg_13_2, arg_13_3)
	local var_13_0 = var_0_6

	love.graphics.setBlendMode("add")

	local var_13_1, var_13_2, var_13_3 = var_0_0.rainbowVivid(arg_13_3 * var_13_0.HUE_DRIFT * 0.5)

	love.graphics.setColor(0.6 + 0.4 * var_13_1, 0.6 + 0.4 * var_13_2, 0.6 + 0.4 * var_13_3, var_13_0.HALO_A * arg_13_2)
	var_0_21(var_0_12(), arg_13_0, arg_13_1, var_13_0.R * var_13_0.HALO_R)
	love.graphics.setBlendMode("alpha")
end

local function var_0_24(arg_14_0, arg_14_1, arg_14_2, arg_14_3)
	local var_14_0 = var_0_17(arg_14_0)
	local var_14_1, var_14_2 = require("viewport").mouse()

	var_14_0:update(love.timer.getDelta(), var_14_1 or 0, var_14_2 or 0)
	var_14_0:drawString()

	var_0_18, var_0_19 = arg_14_2, arg_14_3

	var_14_0:drawBody(var_0_20)

	var_0_16.seenAt = love.timer.getTime()

	var_0_23(var_14_0.cx, var_14_0.cy, arg_14_2, arg_14_3)
	var_0_22(var_14_0.cx, var_14_0.cy, arg_14_0, arg_14_1, arg_14_2, arg_14_3, 1)
end

local function var_0_25(arg_15_0)
	return require("deco").isHung(arg_15_0)
end

local var_0_26 = 0

local function var_0_27()
	var_0_26 = var_0_0.approach(var_0_26, var_0_25("disco") and 1 or 0, var_0_6.DIM_FADE, love.timer.getDelta())

	return var_0_6.DIM * var_0_26
end

local function var_0_28(arg_17_0)
	if arg_17_0 <= 0.002 then
		return
	end

	local var_17_0 = var_0_6.DIM_COL

	require("viewport").fullscreenFill(var_17_0[1], var_17_0[2], var_17_0[3], arg_17_0)
end

function var_0_2.dimBench(arg_18_0, arg_18_1, arg_18_2, arg_18_3, arg_18_4)
	local var_18_0 = var_0_27()

	if var_18_0 <= 0.002 then
		return
	end

	if arg_18_0 then
		love.graphics.stencil(function()
			love.graphics.rectangle("fill", arg_18_0, arg_18_1, arg_18_2, arg_18_3, arg_18_4, arg_18_4)
		end, "replace", 1)
		love.graphics.setStencilTest("equal", 0)
	end

	var_0_28(var_18_0)
	love.graphics.setStencilTest()
	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_2.dimStall(arg_20_0, arg_20_1, arg_20_2, arg_20_3, arg_20_4)
	local var_20_0 = var_0_6.DIM * var_0_26

	if var_20_0 <= 0.002 then
		return
	end

	local var_20_1, var_20_2, var_20_3, var_20_4 = love.graphics.getScissor()

	love.graphics.setScissor()
	var_0_0.setColor(var_0_6.DIM_COL, var_20_0)
	love.graphics.rectangle("fill", arg_20_0, arg_20_1, arg_20_2, arg_20_3, arg_20_4, arg_20_4)
	love.graphics.setColor(1, 1, 1, 1)

	if var_20_1 then
		love.graphics.setScissor(var_20_1, var_20_2, var_20_3, var_20_4)
	end
end

function var_0_2.drawBack(arg_21_0, arg_21_1)
	if var_0_25("bunting") then
		var_0_9(arg_21_0, arg_21_1, var_0_5.BENCH, 1, love.timer.getTime())
		var_0_10(arg_21_0, 1)
	end

	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_2.drawCloseUp(arg_22_0, arg_22_1)
	var_0_28(var_0_27())

	if var_0_25("bunting") then
		var_0_9(arg_22_0, arg_22_1, var_0_5.CLOSE, var_0_5.CLOSE_SCALE, love.timer.getTime())
	end

	if var_0_25("disco") then
		var_0_22(arg_22_0 * var_0_6.X, -arg_22_1 * 0.15, arg_22_0, arg_22_1, 1, love.timer.getTime(), var_0_6.CLOSE_SCALE)
	end

	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_2.drawFront(arg_23_0, arg_23_1)
	if var_0_25("disco") then
		var_0_24(arg_23_0, arg_23_1, 1, love.timer.getTime())
	end

	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_29(arg_24_0, arg_24_1)
	local var_24_0 = var_0_16.board

	if not var_24_0 or not var_0_25("disco") or not var_0_16.seenAt or love.timer.getTime() - var_0_16.seenAt >= 0.1 then
		return false
	end

	local var_24_1 = arg_24_0 - var_24_0.cx
	local var_24_2 = arg_24_1 - var_24_0.cy
	local var_24_3 = var_0_6.R + 4

	return var_24_1 * var_24_1 + var_24_2 * var_24_2 <= var_24_3 * var_24_3
end

function var_0_2.ballHit(arg_25_0, arg_25_1)
	return var_0_29(arg_25_0, arg_25_1)
end

function var_0_2.ballPress(arg_26_0, arg_26_1)
	if not var_0_29(arg_26_0, arg_26_1) then
		return false
	end

	var_0_16.board:grab(arg_26_0, arg_26_1)

	return true
end

function var_0_2.ballHeld()
	return var_0_16.board ~= nil and var_0_16.board.held == true
end

function var_0_2.ballRelease()
	if not var_0_2.ballHeld() then
		return false
	end

	var_0_16.board:release()

	return true
end

return var_0_2
