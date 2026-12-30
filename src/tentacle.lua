local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("felt")
local var_0_3 = require("floatingtext")
local var_0_4 = {}
local var_0_5 = "assets/sprites/fish/pablo.png"
local var_0_6 = 1.27
local var_0_7 = 0.25
local var_0_8 = 1.44
local var_0_9 = 0.8
local var_0_10 = 0.4
local var_0_11 = 1.3
local var_0_12 = 16
local var_0_13 = 6
local var_0_14 = 0.72
local var_0_15 = 0.4
local var_0_16 = 110
local var_0_17 = 40
local var_0_18 = 32
local var_0_19 = 7
local var_0_20 = 0.4
local var_0_21 = {
	0.95,
	0.38,
	0.36
}
local var_0_22
local var_0_23 = {}
local var_0_24 = 0
local var_0_25 = {}
local var_0_26
local var_0_27 = {
	n = 0,
	x = {},
	y = {},
	cum = {}
}

local function var_0_28()
	local var_1_0 = var_0_1.sounds.tentacleSlimes
	local var_1_1 = love.math.random(#var_1_0)

	if var_1_1 == var_0_24 and #var_1_0 > 1 then
		var_1_1 = var_1_1 % #var_1_0 + 1
	end

	var_0_24 = var_1_1

	var_0_1.playSfx(var_1_0[var_1_1], true, var_0_20)
end

local function var_0_29(arg_2_0, arg_2_1, arg_2_2)
	local var_2_0 = {}
	local var_2_1 = 0

	for iter_2_0 = 0, arg_2_1 - 1 do
		local var_2_2
		local var_2_3
		local var_2_4

		for iter_2_1 = 0, arg_2_2 do
			if (iter_2_1 < arg_2_2 and select(4, arg_2_0:getPixel(iter_2_0, iter_2_1)) or 0) > 0.1 then
				var_2_4 = var_2_4 or iter_2_1
			elseif var_2_4 then
				if not var_2_2 or iter_2_1 - var_2_4 > var_2_3 - var_2_2 then
					var_2_2, var_2_3 = var_2_4, iter_2_1
				end

				var_2_4 = nil
			end
		end

		if var_2_2 then
			var_2_0[iter_2_0] = (var_2_2 + var_2_3 - 1) / 2
			var_2_1 = iter_2_0
		end
	end

	local var_2_5 = arg_2_2 / 2

	for iter_2_2 = 0, var_2_1 do
		if var_2_0[iter_2_2] then
			var_2_5 = var_2_0[iter_2_2]
		else
			var_2_0[iter_2_2] = var_2_5
		end
	end

	return var_2_0, var_2_1
end

local function var_0_30(arg_3_0, arg_3_1)
	local var_3_0 = {}
	local var_3_1 = {}

	for iter_3_0 = 0, arg_3_1 do
		local var_3_2 = 0
		local var_3_3 = 0

		for iter_3_1 = math.max(0, iter_3_0 - 6), math.min(arg_3_1, iter_3_0 + 6) do
			var_3_2, var_3_3 = var_3_2 + arg_3_0[iter_3_1], var_3_3 + 1
		end

		var_3_0[iter_3_0] = var_3_2 / var_3_3
	end

	var_3_1[0] = 0

	for iter_3_2 = 1, arg_3_1 do
		local var_3_4 = var_3_0[iter_3_2] - var_3_0[iter_3_2 - 1]

		var_3_1[iter_3_2] = var_3_1[iter_3_2 - 1] + math.sqrt(1 + var_3_4 * var_3_4)
	end

	return var_3_0, var_3_1
end

local function var_0_31(arg_4_0, arg_4_1, arg_4_2, arg_4_3)
	local var_4_0 = {}
	local var_4_1 = {}
	local var_4_2 = {}
	local var_4_3 = 0

	for iter_4_0 = 0, var_0_12 do
		local var_4_4 = arg_4_3 * iter_4_0 / var_0_12

		while var_4_3 < arg_4_2 and var_4_4 > arg_4_1[var_4_3 + 1] do
			var_4_3 = var_4_3 + 1
		end

		local var_4_5 = math.min(arg_4_2, var_4_3 + 1)
		local var_4_6 = arg_4_1[var_4_5] - arg_4_1[var_4_3]
		local var_4_7 = var_4_6 > 0 and var_0_0.clamp((var_4_4 - arg_4_1[var_4_3]) / var_4_6, 0, 1) or 0

		var_4_0[iter_4_0], var_4_1[iter_4_0], var_4_2[iter_4_0] = var_4_3 + var_4_7 * (var_4_5 - var_4_3), var_0_0.lerp(arg_4_0[var_4_3], arg_4_0[var_4_5], var_4_7), var_4_4
	end

	local var_4_8 = {}
	local var_4_9 = {}

	for iter_4_1 = 0, var_0_12 - 1 do
		local var_4_10 = var_4_0[iter_4_1 + 1] - var_4_0[iter_4_1]
		local var_4_11 = var_4_1[iter_4_1 + 1] - var_4_1[iter_4_1]

		var_4_8[iter_4_1], var_4_9[iter_4_1] = math.atan2(var_4_11, var_4_10), math.sqrt(var_4_10 * var_4_10 + var_4_11 * var_4_11)
	end

	return {
		x = var_4_0,
		y = var_4_1,
		arc = var_4_2,
		angle = var_4_8,
		len = var_4_9
	}
end

local function var_0_32(arg_5_0, arg_5_1, arg_5_2, arg_5_3)
	local var_5_0 = math.cos(arg_5_0.angle[arg_5_1])
	local var_5_1 = math.sin(arg_5_0.angle[arg_5_1])
	local var_5_2 = arg_5_2 - arg_5_0.x[arg_5_1]
	local var_5_3 = arg_5_3 - arg_5_0.y[arg_5_1]

	return var_5_2 * var_5_0 + var_5_3 * var_5_1, -var_5_2 * var_5_1 + var_5_3 * var_5_0
end

local function var_0_33(arg_6_0)
	local var_6_0 = {}

	for iter_6_0 = 0, arg_6_0, var_0_13 do
		var_6_0[#var_6_0 + 1] = iter_6_0
	end

	if var_6_0[#var_6_0] ~= arg_6_0 then
		var_6_0[#var_6_0 + 1] = arg_6_0
	end

	return var_6_0
end

local function var_0_34(arg_7_0, arg_7_1, arg_7_2, arg_7_3, arg_7_4, arg_7_5)
	local var_7_0 = {}

	for iter_7_0, iter_7_1 in ipairs(var_0_33(arg_7_3)) do
		local var_7_1 = arg_7_1[iter_7_1]
		local var_7_2 = var_0_0.clamp(math.floor(var_7_1 / arg_7_2 * var_0_12), 0, var_0_12 - 1)
		local var_7_3 = (var_7_1 - arg_7_0.arc[var_7_2]) / (arg_7_0.arc[var_7_2 + 1] - arg_7_0.arc[var_7_2])
		local var_7_4
		local var_7_5 = 0

		if var_7_3 < 0.5 and var_7_2 > 0 then
			var_7_4, var_7_5 = var_7_2 - 1, 0.5 * (1 - 2 * var_7_3)^2
		elseif var_7_3 >= 0.5 and var_7_2 < var_0_12 - 1 then
			var_7_4, var_7_5 = var_7_2 + 1, 0.5 * (2 * var_7_3 - 1)^2
		end

		for iter_7_2, iter_7_3 in ipairs({
			0,
			arg_7_5
		}) do
			local var_7_6, var_7_7 = var_0_32(arg_7_0, var_7_2, iter_7_1, iter_7_3)
			local var_7_8 = {
				b = var_7_2,
				u = var_7_6,
				w = var_7_7,
				nb = var_7_4,
				wn = var_7_5,
				tu = iter_7_1 / arg_7_4,
				tv = iter_7_3 / arg_7_5
			}

			if var_7_4 then
				var_7_8.u2, var_7_8.w2 = var_0_32(arg_7_0, var_7_4, iter_7_1, iter_7_3)
			end

			var_7_0[#var_7_0 + 1] = var_7_8
		end
	end

	return var_7_0
end

local function var_0_35(arg_8_0)
	local var_8_0 = love.image.newImageData(arg_8_0)
	local var_8_1 = love.graphics.newImage(var_8_0)
	local var_8_2, var_8_3 = var_8_0:getDimensions()
	local var_8_4, var_8_5 = var_0_29(var_8_0, var_8_2, var_8_3)
	local var_8_6, var_8_7 = var_0_30(var_8_4, var_8_5)
	local var_8_8 = var_8_7[var_8_5]
	local var_8_9 = var_0_31(var_8_6, var_8_7, var_8_5, var_8_8)
	local var_8_10 = var_0_34(var_8_9, var_8_7, var_8_8, var_8_5, var_8_2, var_8_3)
	local var_8_11 = love.graphics.newMesh(#var_8_10, "strip", "stream")

	var_8_11:setTexture(var_8_1)

	return {
		img = var_8_1,
		mesh = var_8_11,
		skin = var_8_10,
		jarc = var_8_9.arc,
		blen = var_8_9.len,
		total = var_8_8,
		jointX = {},
		jointY = {},
		boneAngle = {},
		boneStretch = {}
	}
end

local function var_0_36(arg_9_0)
	local var_9_0 = var_0_25[arg_9_0]

	if not var_9_0 then
		var_9_0 = var_0_35(arg_9_0)
		var_0_25[arg_9_0] = var_9_0
	end

	return var_9_0
end

local function var_0_37(arg_10_0, arg_10_1, arg_10_2)
	local var_10_0 = arg_10_0.n + 1

	arg_10_0.x[var_10_0], arg_10_0.y[var_10_0] = arg_10_1, arg_10_2

	if var_10_0 == 1 then
		arg_10_0.cum[var_10_0] = 0
	else
		local var_10_1 = arg_10_1 - arg_10_0.x[var_10_0 - 1]
		local var_10_2 = arg_10_2 - arg_10_0.y[var_10_0 - 1]

		arg_10_0.cum[var_10_0] = arg_10_0.cum[var_10_0 - 1] + math.sqrt(var_10_1 * var_10_1 + var_10_2 * var_10_2)
	end

	arg_10_0.n = var_10_0
end

local function var_0_38(arg_11_0, arg_11_1, arg_11_2, arg_11_3, arg_11_4)
	local var_11_0 = 1 - arg_11_0

	return var_11_0 * var_11_0 * var_11_0 * arg_11_1 + 3 * var_11_0 * var_11_0 * arg_11_0 * arg_11_2 + 3 * var_11_0 * arg_11_0 * arg_11_0 * arg_11_3 + arg_11_0 * arg_11_0 * arg_11_0 * arg_11_4
end

local function var_0_39(arg_12_0, arg_12_1, arg_12_2)
	local var_12_0 = var_0_22.side
	local var_12_1 = arg_12_0.w * arg_12_0.scale * 0.5
	local var_12_2 = arg_12_1 - var_12_0 * var_12_1 * 0.5
	local var_12_3 = arg_12_2

	var_0_27.ax, var_0_27.ay = var_12_2, var_12_3

	local var_12_4 = arg_12_1 + var_12_0 * var_0_16
	local var_12_5 = var_0_22.floor + var_0_17
	local var_12_6 = var_12_4
	local var_12_7 = var_12_5 - 90
	local var_12_8 = arg_12_1 + var_12_0 * var_12_1 * 1.3
	local var_12_9 = arg_12_2
	local var_12_10 = love.timer.getTime()
	local var_12_11 = var_0_22.phase == "grip" or var_0_22.phase == "sink"
	local var_12_12 = var_0_19 * (var_12_11 and 0.3 or 1)

	var_0_27.n = 0

	for iter_12_0 = 0, var_0_18 do
		local var_12_13 = iter_12_0 / var_0_18
		local var_12_14 = var_0_38(var_12_13, var_12_4, var_12_6, var_12_8, var_12_2)
		local var_12_15 = var_0_38(var_12_13, var_12_5, var_12_7, var_12_9, var_12_3)

		var_0_37(var_0_27, var_12_14 + math.sin(var_12_10 * 3.6 + var_12_13 * 5.5) * var_12_12 * var_12_13 * (1 - var_12_13) * 4, var_12_15)
	end
end

local function var_0_40(arg_13_0, arg_13_1, arg_13_2)
	local var_13_0 = arg_13_0.n
	local var_13_1 = arg_13_0.x
	local var_13_2 = arg_13_0.y
	local var_13_3 = arg_13_0.cum

	if arg_13_1 <= 0 then
		local var_13_4 = var_13_1[2] - var_13_1[1]
		local var_13_5 = var_13_2[2] - var_13_2[1]
		local var_13_6 = math.max(1e-06, var_13_3[2])

		return var_13_1[1] + var_13_4 / var_13_6 * arg_13_1, var_13_2[1] + var_13_5 / var_13_6 * arg_13_1, 1
	end

	if arg_13_1 >= var_13_3[var_13_0] then
		local var_13_7 = var_13_1[var_13_0] - var_13_1[var_13_0 - 1]
		local var_13_8 = var_13_2[var_13_0] - var_13_2[var_13_0 - 1]
		local var_13_9 = math.max(1e-06, var_13_3[var_13_0] - var_13_3[var_13_0 - 1])
		local var_13_10 = arg_13_1 - var_13_3[var_13_0]

		return var_13_1[var_13_0] + var_13_7 / var_13_9 * var_13_10, var_13_2[var_13_0] + var_13_8 / var_13_9 * var_13_10, var_13_0 - 1
	end

	local var_13_11 = math.max(1, arg_13_2 or 1)

	while arg_13_1 > var_13_3[var_13_11 + 1] do
		var_13_11 = var_13_11 + 1
	end

	local var_13_12 = (arg_13_1 - var_13_3[var_13_11]) / math.max(1e-06, var_13_3[var_13_11 + 1] - var_13_3[var_13_11])

	return var_0_0.lerp(var_13_1[var_13_11], var_13_1[var_13_11 + 1], var_13_12), var_0_0.lerp(var_13_2[var_13_11], var_13_2[var_13_11 + 1], var_13_12), var_13_11
end

local function var_0_41()
	local var_14_0 = var_0_27.cum[var_0_27.n]

	if var_0_22.phase == "sink" then
		return (1 - var_0_22.back) * var_14_0 - var_0_22.back * var_0_22.exit
	end

	return var_0_22.ext * var_14_0
end

local function var_0_42(arg_15_0)
	local var_15_0, var_15_1 = var_0_40(var_0_27, arg_15_0 - 6)
	local var_15_2, var_15_3 = var_0_40(var_0_27, arg_15_0)

	return math.atan2(var_15_3 - var_15_1, var_15_2 - var_15_0)
end

local function var_0_43(arg_16_0, arg_16_1)
	local var_16_0 = var_0_27.cum[var_0_27.n]
	local var_16_1, var_16_2 = var_0_40(var_0_27, arg_16_1)
	local var_16_3 = var_0_42(arg_16_1) - var_0_42(var_16_0)
	local var_16_4 = var_0_22.canX - var_0_27.ax
	local var_16_5 = var_0_22.canY - var_0_27.ay
	local var_16_6 = math.cos(var_16_3)
	local var_16_7 = math.sin(var_16_3)

	arg_16_0.x = var_16_1 + var_16_6 * var_16_4 - var_16_7 * var_16_5
	arg_16_0.y = var_16_2 + var_16_7 * var_16_4 + var_16_6 * var_16_5
	arg_16_0.rotation = var_0_22.rot0 + var_16_3
end

local function var_0_44(arg_17_0, arg_17_1, arg_17_2, arg_17_3, arg_17_4)
	local var_17_0 = math.max(arg_17_3, (arg_17_1.cum[arg_17_1.n] + arg_17_4) / arg_17_0.total)
	local var_17_1 = arg_17_2 - arg_17_0.total * var_17_0
	local var_17_2 = 1

	for iter_17_0 = 0, var_0_12 do
		arg_17_0.jointX[iter_17_0], arg_17_0.jointY[iter_17_0], var_17_2 = var_0_40(arg_17_1, var_17_1 + arg_17_0.jarc[iter_17_0] * var_17_0, var_17_2)
	end

	for iter_17_1 = 0, var_0_12 - 1 do
		local var_17_3 = arg_17_0.jointX[iter_17_1 + 1] - arg_17_0.jointX[iter_17_1]
		local var_17_4 = arg_17_0.jointY[iter_17_1 + 1] - arg_17_0.jointY[iter_17_1]

		arg_17_0.boneAngle[iter_17_1] = math.atan2(var_17_4, var_17_3)
		arg_17_0.boneStretch[iter_17_1] = math.sqrt(var_17_3 * var_17_3 + var_17_4 * var_17_4) / arg_17_0.blen[iter_17_1]
	end
end

local function var_0_45(arg_18_0, arg_18_1)
	local var_18_0 = arg_18_0.mesh

	for iter_18_0, iter_18_1 in ipairs(arg_18_0.skin) do
		local var_18_1 = iter_18_1.b
		local var_18_2 = math.cos(arg_18_0.boneAngle[var_18_1])
		local var_18_3 = math.sin(arg_18_0.boneAngle[var_18_1])
		local var_18_4 = iter_18_1.u * arg_18_0.boneStretch[var_18_1]
		local var_18_5 = iter_18_1.w * arg_18_1
		local var_18_6 = arg_18_0.jointX[var_18_1] + var_18_2 * var_18_4 - var_18_3 * var_18_5
		local var_18_7 = arg_18_0.jointY[var_18_1] + var_18_3 * var_18_4 + var_18_2 * var_18_5

		if iter_18_1.nb then
			local var_18_8 = iter_18_1.nb
			local var_18_9 = math.cos(arg_18_0.boneAngle[var_18_8])
			local var_18_10 = math.sin(arg_18_0.boneAngle[var_18_8])
			local var_18_11 = iter_18_1.u2 * arg_18_0.boneStretch[var_18_8]
			local var_18_12 = iter_18_1.w2 * arg_18_1

			var_18_6 = var_0_0.lerp(var_18_6, arg_18_0.jointX[var_18_8] + var_18_9 * var_18_11 - var_18_10 * var_18_12, iter_18_1.wn)
			var_18_7 = var_0_0.lerp(var_18_7, arg_18_0.jointY[var_18_8] + var_18_10 * var_18_11 + var_18_9 * var_18_12, iter_18_1.wn)
		end

		var_18_0:setVertex(iter_18_0, var_18_6, var_18_7, iter_18_1.tu, iter_18_1.tv, 1, 1, 1, 1)
	end
end

local function var_0_46(arg_19_0, arg_19_1, arg_19_2, arg_19_3, arg_19_4, arg_19_5, arg_19_6)
	var_0_44(arg_19_0, arg_19_1, arg_19_2, arg_19_4, arg_19_6)
	var_0_45(arg_19_0, -arg_19_3 * arg_19_5)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(arg_19_0.mesh)
end

function var_0_4.reset()
	var_0_22, var_0_23 = nil, {}
end

function var_0_4.idle()
	return var_0_22 == nil
end

function var_0_4.reach(arg_22_0, arg_22_1)
	if not var_0_26 then
		var_0_26 = var_0_36(var_0_5)
	end

	local var_22_0 = love.math.random() < 0.5 and -1 or 1

	var_0_22 = {
		phase = "rise",
		t = 0,
		ext = 0,
		back = 0,
		q = arg_22_0,
		side = var_22_0,
		floor = arg_22_1
	}

	var_0_28()
end

function var_0_4.abort()
	if var_0_22 and var_0_22.phase == "rise" then
		var_0_22.phase, var_0_22.t, var_0_22.q = "retract", 0

		var_0_28()
	end
end

function var_0_4.carry()
	if not var_0_22 then
		return
	end

	local var_24_0 = var_0_22.q

	var_0_22.phase, var_0_22.t = "grip", 0
	var_0_22.canX, var_0_22.canY, var_0_22.rot0 = var_24_0.x, var_24_0.y, var_24_0.rotation or 0
	var_0_22.exit = var_24_0.w * var_24_0.scale + 40
end

function var_0_4.carrying()
	if var_0_22 and (var_0_22.phase == "grip" or var_0_22.phase == "sink") then
		return var_0_22.q
	end

	return nil
end

function var_0_4.showSale(arg_26_0, arg_26_1, arg_26_2)
	var_0_23[#var_0_23 + 1] = {
		t = 0,
		x = arg_26_1,
		y = arg_26_2 - 26,
		value = arg_26_0 or 0,
		phaseOff = love.math.random() * 6
	}
end

local function var_0_47(arg_27_0)
	for iter_27_0 = #var_0_23, 1, -1 do
		local var_27_0 = var_0_23[iter_27_0]

		var_27_0.t = var_27_0.t + arg_27_0

		if var_27_0.t >= var_0_11 then
			table.remove(var_0_23, iter_27_0)
		end
	end
end

local function var_0_48()
	var_0_22.ext = var_0_0.easeOutCubic(math.min(1, var_0_22.t / var_0_6))

	if var_0_22.t >= var_0_6 then
		var_0_22.phase = "landed"

		return "gripped"
	end

	return nil
end

local function var_0_49()
	local var_29_0 = math.min(1, var_0_22.t / var_0_7)

	var_0_22.q.squashX = 1 - 0.06 * var_29_0
	var_0_22.q.squashY = 1 + 0.04 * var_29_0

	if var_0_22.t >= var_0_7 then
		var_0_22.phase, var_0_22.t = "sink", 0

		var_0_28()
	end
end

local function var_0_50()
	local var_30_0 = math.min(1, var_0_22.t / var_0_8)

	var_0_22.back = var_30_0 * var_30_0 * var_30_0

	if var_0_22.t >= var_0_8 then
		local var_30_1 = var_0_22.q

		var_0_22.phase, var_0_22.t, var_0_22.q = "rest", 0

		return "gone", var_30_1
	end

	return nil
end

local function var_0_51(arg_31_0)
	var_0_22.ext = math.max(0, var_0_22.ext - arg_31_0 / var_0_10)

	if var_0_22.ext <= 0 then
		var_0_22.phase, var_0_22.t = "rest", 0
	end
end

function var_0_4.update(arg_32_0, arg_32_1)
	var_0_47(arg_32_0)

	if not var_0_22 then
		return nil
	end

	arg_32_0 = arg_32_0 * (arg_32_1 or 1)
	var_0_22.t = var_0_22.t + arg_32_0

	local var_32_0 = var_0_22.phase

	if var_32_0 == "rise" then
		return var_0_48()
	elseif var_32_0 == "landed" then
		var_0_22.phase, var_0_22.t, var_0_22.q = "retract", 0
	elseif var_32_0 == "grip" then
		var_0_49()
	elseif var_32_0 == "sink" then
		return var_0_50()
	elseif var_32_0 == "retract" then
		var_0_51(arg_32_0)
	elseif var_32_0 == "rest" and var_0_22.t >= var_0_9 then
		var_0_22 = nil
	end

	return nil
end

local function var_0_52()
	if not var_0_22 or var_0_22.phase == "rest" or not var_0_26 then
		return
	end

	local var_33_0 = var_0_22.q
	local var_33_1 = var_33_0 and (var_0_22.phase == "grip" or var_0_22.phase == "sink")

	if var_33_0 and not var_33_1 then
		var_0_22.lastX, var_0_22.lastY = var_33_0.x, var_33_0.y
		var_0_22.lastW, var_0_22.lastH, var_0_22.lastScale = var_33_0.w, var_33_0.h, var_33_0.scale
	end

	if not var_0_22.lastX then
		return
	end

	var_0_39(var_33_0 or {
		w = var_0_22.lastW,
		h = var_0_22.lastH,
		scale = var_0_22.lastScale
	}, var_0_22.lastX, var_0_22.lastY)

	local var_33_2 = var_0_41()

	if var_33_1 then
		var_0_43(var_33_0, var_33_2)
		var_0_2.drawTin(var_33_0)
	end

	var_0_46(var_0_26, var_0_27, var_33_2, var_0_22.side, var_0_14, var_0_15, var_0_17)
end

local function var_0_53(arg_34_0)
	if arg_34_0 > 0 then
		return "+" .. var_0_0.money(arg_34_0) .. "¢", var_0_0.GOLD
	elseif arg_34_0 < 0 then
		return var_0_0.money(arg_34_0) .. "¢", var_0_21
	end

	return "0¢", var_0_0.INK, true
end

local function var_0_54()
	local var_35_0 = var_0_1.fonts.med

	for iter_35_0, iter_35_1 in ipairs(var_0_23) do
		local var_35_1 = iter_35_1.t / var_0_11
		local var_35_2 = var_0_0.clamp((1 - var_35_1) * 2.5, 0, 1)
		local var_35_3, var_35_4, var_35_5 = var_0_53(iter_35_1.value)

		if var_35_5 then
			var_35_2 = var_35_2 * 0.6
		end

		local var_35_6 = iter_35_1.y - var_0_0.easeOutCubic(math.min(1, var_35_1)) * 36

		var_0_3.draw(var_35_3, var_35_0, iter_35_1.x - var_35_0:getWidth(var_35_3) / 2, var_35_6, var_35_4, var_35_2, iter_35_1.phaseOff)
	end
end

function var_0_4.draw()
	var_0_52()
	var_0_54()
	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_4.newPath()
	return {
		n = 0,
		x = {},
		y = {},
		cum = {}
	}
end

function var_0_4.pathPoint(arg_38_0, arg_38_1, arg_38_2)
	var_0_37(arg_38_0, arg_38_1, arg_38_2)
end

function var_0_4.pathLength(arg_39_0)
	return arg_39_0.cum[arg_39_0.n] or 0
end

function var_0_4.drawArm(arg_40_0, arg_40_1, arg_40_2, arg_40_3, arg_40_4, arg_40_5, arg_40_6)
	if arg_40_1.n < 2 then
		return
	end

	var_0_46(var_0_36(arg_40_0), arg_40_1, arg_40_2, arg_40_3, arg_40_4, arg_40_5, arg_40_6 or 0)
end

return var_0_4
