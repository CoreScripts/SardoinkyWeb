local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("decal")
local var_0_3 = {}
local var_0_4 = {
	MIN_FLIP = 0.3,
	SQUIRM_HZ = 4.5,
	SQUIRM_RUSH = 0.35,
	SQUIRM_RUSH_HZ = 0.7,
	PAD = 6,
	SPIN = 1.6,
	D = 9,
	K = 450,
	FOLD = 1.2,
	MIN_HALF = 0.3,
	COLS = 16,
	SMOOTH = 0.06,
	MAX = 1.2,
	GAIN = 9e-05,
	G = 6000
}
local var_0_5 = {
	LOUD = 6,
	QUIET = 0.25,
	VOL = 0.35,
	MAX_LEN = 0.4,
	GAP = 0.45,
	FADE = 0.12,
	EVERY = 0.6,
	STOP = 1.5
}
local var_0_6
local var_0_7
local var_0_8
local var_0_9
local var_0_10

local function var_0_11(arg_1_0)
	if not var_0_6 then
		var_0_6 = {}

		for iter_1_0, iter_1_1 in ipairs(var_0_1.sounds.tentacleSlimes or {}) do
			var_0_6[iter_1_0] = iter_1_1:clone()
		end
	end

	if #var_0_6 == 0 then
		return
	end

	local var_1_0 = love.math.random(#var_0_6)

	if var_1_0 == var_0_7 and #var_0_6 > 1 then
		var_1_0 = var_1_0 % #var_0_6 + 1
	end

	var_0_7 = var_1_0

	if var_0_8 then
		var_0_8.src:stop()
	end

	var_0_1.playSfx(var_0_6[var_1_0], 0.15, arg_1_0)

	var_0_8 = {
		t = 0,
		k = 1,
		src = var_0_6[var_1_0],
		vol = arg_1_0
	}
end

local function var_0_12(arg_2_0, arg_2_1)
	if not var_0_8 then
		return
	end

	if not var_0_8.src:isPlaying() then
		var_0_8 = nil

		return
	end

	var_0_8.t = var_0_8.t + arg_2_1

	if arg_2_0 >= var_0_5.STOP and var_0_8.t < var_0_5.MAX_LEN then
		return
	end

	var_0_8.k = var_0_8.k - arg_2_1 / var_0_5.FADE

	if var_0_8.k <= 0 then
		var_0_8.src:stop()

		var_0_8 = nil

		return
	end

	var_0_8.src:setVolume((require("prefs").get("sfxVolume") or 1) * var_0_8.vol * var_0_8.k)
end

function var_0_3.hush()
	if var_0_8 then
		var_0_8.src:stop()
	end

	var_0_8 = nil
end

local function var_0_13(arg_4_0)
	local var_4_0 = arg_4_0.dragRot or 0
	local var_4_1 = math.cos(var_4_0)
	local var_4_2 = math.sin(var_4_0)
	local var_4_3 = arg_4_0.pinAX or 0
	local var_4_4 = arg_4_0.pinAY or 0
	local var_4_5 = var_0_4.G * var_4_1 - (-var_4_3 * var_4_2 + var_4_4 * var_4_1)
	local var_4_6 = (arg_4_0.spinA or 0) * var_0_4.SPIN
	local var_4_7 = var_0_0.clamp((var_4_5 + var_4_6 * (arg_4_0.bendLL or 60) * 0.5) * var_0_4.GAIN, -var_0_4.MAX, var_0_4.MAX)
	local var_4_8 = var_0_0.clamp((var_4_5 - var_4_6 * (arg_4_0.bendLR or 60) * 0.5) * var_0_4.GAIN, -var_0_4.MAX, var_0_4.MAX)

	return var_4_7, var_4_8
end

local function var_0_14(arg_5_0, arg_5_1, arg_5_2)
	arg_5_0.squirmT = (arg_5_0.squirmT or 0) + arg_5_1

	local var_5_0 = 1 + var_0_4.SQUIRM_RUSH * math.sin(arg_5_0.squirmT * var_0_4.SQUIRM_RUSH_HZ * 2 * math.pi)

	arg_5_0.squirmPh = (arg_5_0.squirmPh or 0) + arg_5_1 * var_0_4.SQUIRM_HZ * var_5_0 * 2 * math.pi

	return math.sin(arg_5_0.squirmPh) * arg_5_2 * (arg_5_0.holdT or 0)
end

local function var_0_15(arg_6_0, arg_6_1, arg_6_2, arg_6_3, arg_6_4, arg_6_5, arg_6_6, arg_6_7)
	arg_6_0.slimeAcc = math.min(var_0_5.EVERY * 1.5, (arg_6_0.slimeAcc or 0) + math.abs(arg_6_3 - arg_6_1) + math.abs(arg_6_4 - arg_6_2))
	arg_6_0.slimeCD = math.max(0, (arg_6_0.slimeCD or 0) - arg_6_6)

	if not arg_6_7 and arg_6_0.slimeAcc >= var_0_5.EVERY and arg_6_0.slimeCD <= 0 then
		var_0_11(var_0_5.VOL * var_0_0.clamp(arg_6_5 / var_0_5.LOUD, var_0_5.QUIET, 1))

		arg_6_0.slimeAcc, arg_6_0.slimeCD = 0, var_0_5.GAP
	end

	var_0_12(arg_6_5, arg_6_6)
end

function var_0_3.step(arg_7_0, arg_7_1, arg_7_2, arg_7_3)
	local var_7_0 = arg_7_0.bendL or 0
	local var_7_1 = arg_7_0.bendR or 0
	local var_7_2 = arg_7_0.bendVL or 0
	local var_7_3 = arg_7_0.bendVR or 0
	local var_7_4 = 0
	local var_7_5 = 0

	if arg_7_1 then
		var_7_4, var_7_5 = var_0_13(arg_7_0)
	end

	arg_7_0.bendTL = var_0_0.approach(arg_7_0.bendTL or 0, var_7_4, 1 / var_0_4.SMOOTH, arg_7_2)
	arg_7_0.bendTR = var_0_0.approach(arg_7_0.bendTR or 0, var_7_5, 1 / var_0_4.SMOOTH, arg_7_2)

	local var_7_6, var_7_7 = arg_7_0.bendTL, arg_7_0.bendTR
	local var_7_8 = arg_7_1 and arg_7_0.type and arg_7_0.type.squirm

	if var_7_8 then
		local var_7_9 = var_0_14(arg_7_0, arg_7_2, var_7_8)

		var_7_6, var_7_7 = var_7_6 + var_7_9, var_7_7 - var_7_9
	end

	local var_7_10 = var_7_0
	local var_7_11 = var_7_1
	local var_7_12, var_7_13 = var_0_0.spring(var_7_0, var_7_2, var_7_6, var_0_4.K, var_0_4.D, arg_7_2)
	local var_7_14, var_7_15 = var_0_0.spring(var_7_1, var_7_3, var_7_7, var_0_4.K, var_0_4.D, arg_7_2)
	local var_7_16 = var_0_0.clamp(var_7_12, -var_0_4.MAX, var_0_4.MAX)
	local var_7_17 = var_0_0.clamp(var_7_14, -var_0_4.MAX, var_0_4.MAX)

	var_0_15(arg_7_0, var_7_10, var_7_11, var_7_16, var_7_17, math.abs(var_7_13) + math.abs(var_7_15), arg_7_2, arg_7_3)

	if not arg_7_1 and math.abs(var_7_16) + math.abs(var_7_17) < 0.001 and math.abs(var_7_13) + math.abs(var_7_15) < 0.01 then
		var_7_16, var_7_17, var_7_13, var_7_15 = 0, 0, 0, 0
		arg_7_0.bendTL, arg_7_0.bendTR = 0, 0
	end

	arg_7_0.bendL, arg_7_0.bendR, arg_7_0.bendVL, arg_7_0.bendVR = var_7_16, var_7_17, var_7_13, var_7_15
end

local function var_0_16()
	var_0_10 = {}

	for iter_8_0 = 1, (var_0_4.COLS + 1) * 2 do
		var_0_10[iter_8_0] = {
			0,
			0,
			0,
			0,
			1,
			1,
			1,
			1
		}
	end

	var_0_9 = love.graphics.newMesh(var_0_10, "strip", "dynamic")
end

local function var_0_17(arg_9_0, arg_9_1, arg_9_2, arg_9_3, arg_9_4, arg_9_5, arg_9_6, arg_9_7)
	local var_9_0 = arg_9_0.bendL or 0
	local var_9_1 = arg_9_0.bendR or 0

	if math.abs(arg_9_7) < var_0_4.MIN_FLIP * math.abs(arg_9_6) then
		return nil
	end

	local var_9_2 = arg_9_1:getWidth()
	local var_9_3 = arg_9_1:getHeight()

	arg_9_5 = arg_9_5 or var_0_1.spriteBounds[arg_9_1] or {
		y = 0,
		x = 0,
		w = var_9_2,
		h = var_9_3
	}

	local var_9_4 = var_0_4.PAD
	local var_9_5 = math.max(0, arg_9_5.x - var_9_4)
	local var_9_6 = math.min(var_9_2, arg_9_5.x + arg_9_5.w + var_9_4)
	local var_9_7 = math.max(0, arg_9_5.y - var_9_4)
	local var_9_8 = math.min(var_9_3, arg_9_5.y + arg_9_5.h + var_9_4)
	local var_9_9 = arg_9_6 * (var_9_5 - arg_9_3) * arg_9_2
	local var_9_10 = arg_9_6 * (var_9_6 - arg_9_3) * arg_9_2
	local var_9_11 = math.min(var_9_9, var_9_10)
	local var_9_12 = math.max(var_9_9, var_9_10)
	local var_9_13 = var_0_0.clamp(arg_9_0.grabLX or 0, var_9_11, var_9_12)
	local var_9_14 = var_9_12 - var_9_11
	local var_9_15 = math.max(var_9_13 - var_9_11, var_9_14 * var_0_4.MIN_HALF)
	local var_9_16 = math.max(var_9_12 - var_9_13, var_9_14 * var_0_4.MIN_HALF)

	arg_9_0.bendLL, arg_9_0.bendLR = var_9_15, var_9_16

	local var_9_17 = math.abs(arg_9_7) * (var_9_8 - var_9_7) * 0.5 * arg_9_2 * var_0_4.FOLD
	local var_9_18 = var_0_0.clamp(var_9_0, -var_9_15 / var_9_17, var_9_15 / var_9_17)
	local var_9_19 = var_0_0.clamp(var_9_1, -var_9_16 / var_9_17, var_9_16 / var_9_17)

	return var_9_5, var_9_6, var_9_7, var_9_8, var_9_13, var_9_15, var_9_16, var_9_18, var_9_19
end

local function var_0_18(arg_10_0, arg_10_1, arg_10_2, arg_10_3, arg_10_4, arg_10_5)
	local var_10_0 = 1
	local var_10_1 = arg_10_0 - arg_10_1
	local var_10_2 = arg_10_5 / arg_10_3

	if var_10_1 < 0 then
		var_10_0, var_10_1, var_10_2 = -1, -var_10_1, arg_10_4 / arg_10_2
	end

	local var_10_3 = var_10_2 * var_10_1

	if math.abs(var_10_3) < 1e-06 then
		return arg_10_0, var_10_2 * var_10_1 * var_10_1 / 2, var_10_0 * var_10_3
	end

	local var_10_4 = math.sqrt(1 + var_10_3 * var_10_3)

	return arg_10_1 + var_10_0 * (math.log(math.abs(var_10_3) + var_10_4) / math.abs(var_10_2)), (var_10_4 - 1) / var_10_2, var_10_0 * var_10_3
end

function var_0_3.point(arg_11_0, arg_11_1, arg_11_2, arg_11_3, arg_11_4, arg_11_5, arg_11_6, arg_11_7, arg_11_8)
	local var_11_0, var_11_1, var_11_2, var_11_3, var_11_4, var_11_5, var_11_6, var_11_7, var_11_8 = var_0_17(arg_11_0, arg_11_3, arg_11_4, arg_11_5, arg_11_6, nil, arg_11_7, arg_11_8)

	if not var_11_4 then
		return arg_11_1, arg_11_2
	end

	local var_11_9, var_11_10, var_11_11 = var_0_18(arg_11_1, var_11_4, var_11_5, var_11_6, var_11_7, var_11_8)
	local var_11_12 = math.atan(var_11_11)

	return var_11_9 - math.sin(var_11_12) * arg_11_2, var_11_10 + math.cos(var_11_12) * arg_11_2
end

local function var_0_19(arg_12_0, arg_12_1, arg_12_2, arg_12_3, arg_12_4, arg_12_5, arg_12_6, arg_12_7, arg_12_8, arg_12_9, arg_12_10, arg_12_11, arg_12_12, arg_12_13, arg_12_14)
	local var_12_0, var_12_1, var_12_2 = var_0_18(arg_12_3 * arg_12_0, arg_12_5, arg_12_6, arg_12_7, arg_12_8, arg_12_9)
	local var_12_3 = var_12_0 / arg_12_3
	local var_12_4 = var_12_1 / arg_12_4
	local var_12_5 = math.atan(var_12_2)
	local var_12_6 = math.cos(var_12_5)
	local var_12_7 = math.sin(var_12_5) * arg_12_4 / arg_12_3
	local var_12_8 = var_12_3 - var_12_7 * arg_12_1
	local var_12_9 = var_12_4 + var_12_6 * arg_12_1
	local var_12_10 = var_12_3 - var_12_7 * arg_12_2
	local var_12_11 = var_12_4 + var_12_6 * arg_12_2

	if arg_12_14 then
		var_12_8, var_12_9 = var_0_2.project(var_12_8, var_12_9, arg_12_10, arg_12_11, arg_12_12, arg_12_13, arg_12_14)
		var_12_10, var_12_11 = var_0_2.project(var_12_10, var_12_11, arg_12_10, arg_12_11, arg_12_12, arg_12_13, arg_12_14)
	end

	return var_12_8, var_12_9, var_12_10, var_12_11
end

function var_0_3.mesh(arg_13_0, arg_13_1, arg_13_2, arg_13_3, arg_13_4, arg_13_5, arg_13_6, arg_13_7, arg_13_8, arg_13_9, arg_13_10, arg_13_11)
	local var_13_0, var_13_1, var_13_2, var_13_3, var_13_4, var_13_5, var_13_6, var_13_7, var_13_8 = var_0_17(arg_13_0, arg_13_1, arg_13_2, arg_13_3, arg_13_4, arg_13_5, arg_13_6, arg_13_7)

	if not var_13_0 then
		return nil
	end

	if not var_0_9 then
		var_0_16()
	end

	local var_13_9 = arg_13_1:getWidth()
	local var_13_10 = arg_13_1:getHeight()

	if arg_13_11 then
		var_13_0, var_13_1 = math.max(0, math.min(var_13_0, arg_13_11[1])), math.min(var_13_9, math.max(var_13_1, arg_13_11[3]))
		var_13_2, var_13_3 = math.max(0, math.min(var_13_2, arg_13_11[2])), math.min(var_13_10, math.max(var_13_3, arg_13_11[4]))
	end

	local var_13_11 = (var_13_2 - arg_13_4) * arg_13_2
	local var_13_12 = (var_13_3 - arg_13_4) * arg_13_2
	local var_13_13 = var_13_2 / var_13_10
	local var_13_14 = var_13_3 / var_13_10
	local var_13_15
	local var_13_16
	local var_13_17
	local var_13_18
	local var_13_19

	if arg_13_8 and arg_13_8 > 0.001 then
		var_13_15, var_13_16, var_13_17, var_13_18, var_13_19 = var_0_2.perspFrame(arg_13_1, arg_13_2, arg_13_9 or 0, arg_13_10 or 0, arg_13_8)
	end

	for iter_13_0 = 0, var_0_4.COLS do
		local var_13_20 = (var_13_0 + (var_13_1 - var_13_0) * iter_13_0 / var_0_4.COLS) / var_13_9
		local var_13_21, var_13_22, var_13_23, var_13_24 = var_0_19((var_13_20 * var_13_9 - arg_13_3) * arg_13_2, var_13_11, var_13_12, arg_13_6, arg_13_7, var_13_4, var_13_5, var_13_6, var_13_7, var_13_8, var_13_15, var_13_16, var_13_17, var_13_18, var_13_19)
		local var_13_25 = var_0_10[iter_13_0 * 2 + 1]
		local var_13_26 = var_0_10[iter_13_0 * 2 + 2]

		var_13_25[1], var_13_25[2], var_13_25[3], var_13_25[4] = var_13_21, var_13_22, var_13_20, var_13_13
		var_13_26[1], var_13_26[2], var_13_26[3], var_13_26[4] = var_13_23, var_13_24, var_13_20, var_13_14
	end

	var_0_9:setVertices(var_0_10)
	var_0_9:setTexture(arg_13_1)

	return var_0_9
end

function var_0_3.artPoint(arg_14_0, arg_14_1, arg_14_2, arg_14_3, arg_14_4, arg_14_5, arg_14_6, arg_14_7, arg_14_8, arg_14_9, arg_14_10, arg_14_11, arg_14_12)
	local var_14_0, var_14_1, var_14_2, var_14_3, var_14_4, var_14_5, var_14_6, var_14_7, var_14_8 = var_0_17(arg_14_0, arg_14_1, arg_14_2, arg_14_3, arg_14_4, arg_14_5, arg_14_6, arg_14_7)

	if not var_14_0 then
		return nil
	end

	local var_14_9 = (var_14_2 - arg_14_4) * arg_14_2
	local var_14_10 = (var_14_3 - arg_14_4) * arg_14_2
	local var_14_11
	local var_14_12
	local var_14_13
	local var_14_14
	local var_14_15

	if arg_14_8 and arg_14_8 > 0.001 then
		var_14_11, var_14_12, var_14_13, var_14_14, var_14_15 = var_0_2.perspFrame(arg_14_1, arg_14_2, arg_14_9 or 0, arg_14_10 or 0, arg_14_8)
	end

	local var_14_16 = var_0_0.clamp((arg_14_11 / arg_14_2 + arg_14_3 - var_14_0) / (var_14_1 - var_14_0) * var_0_4.COLS, 0, var_0_4.COLS - 1e-06)
	local var_14_17 = math.floor(var_14_16)
	local var_14_18 = var_14_16 - var_14_17
	local var_14_19 = (arg_14_12 - var_14_9) / (var_14_10 - var_14_9)
	local var_14_20 = (var_14_0 + (var_14_1 - var_14_0) * var_14_17 / var_0_4.COLS - arg_14_3) * arg_14_2
	local var_14_21 = (var_14_0 + (var_14_1 - var_14_0) * (var_14_17 + 1) / var_0_4.COLS - arg_14_3) * arg_14_2
	local var_14_22, var_14_23, var_14_24, var_14_25 = var_0_19(var_14_20, var_14_9, var_14_10, arg_14_6, arg_14_7, var_14_4, var_14_5, var_14_6, var_14_7, var_14_8, var_14_11, var_14_12, var_14_13, var_14_14, var_14_15)
	local var_14_26, var_14_27, var_14_28, var_14_29 = var_0_19(var_14_21, var_14_9, var_14_10, arg_14_6, arg_14_7, var_14_4, var_14_5, var_14_6, var_14_7, var_14_8, var_14_11, var_14_12, var_14_13, var_14_14, var_14_15)

	if var_14_18 + var_14_19 <= 1 then
		return var_14_22 + var_14_18 * (var_14_26 - var_14_22) + var_14_19 * (var_14_24 - var_14_22), var_14_23 + var_14_18 * (var_14_27 - var_14_23) + var_14_19 * (var_14_25 - var_14_23)
	end

	return var_14_28 + (1 - var_14_18) * (var_14_24 - var_14_28) + (1 - var_14_19) * (var_14_26 - var_14_28), var_14_29 + (1 - var_14_18) * (var_14_25 - var_14_29) + (1 - var_14_19) * (var_14_27 - var_14_29)
end

return var_0_3
