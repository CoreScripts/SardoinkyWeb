local var_0_0 = require("resources")
local var_0_1 = require("fish")
local var_0_2 = {}
local var_0_3 = 0.55
local var_0_4 = 220
local var_0_5 = 2500
local var_0_6 = 0.6
local var_0_7 = 2.5
local var_0_8 = 0.35
local var_0_9 = 2
local var_0_10 = 0
local var_0_11 = {}

function var_0_2.update(arg_1_0)
	var_0_10 = var_0_10 + arg_1_0
end

local function var_0_12(arg_2_0)
	local var_2_0 = arg_2_0.r * (arg_2_0.p or var_0_3)

	return var_2_0, arg_2_0.r - var_2_0
end

local function var_0_13(arg_3_0, arg_3_1, arg_3_2, arg_3_3, arg_3_4)
	local var_3_0 = var_0_0.images.shrimpEye
	local var_3_1, var_3_2 = var_3_0:getDimensions()

	love.graphics.push()
	love.graphics.origin()
	love.graphics.translate(arg_3_0, arg_3_1)
	love.graphics.rotate(arg_3_3)
	love.graphics.scale(1, arg_3_4)
	love.graphics.rotate(-arg_3_3)
	love.graphics.draw(var_3_0, 0, 0, 0, arg_3_2 * 2 / var_3_1, arg_3_2 * 2 / var_3_2, var_3_1 / 2, var_3_2 / 2)
	love.graphics.pop()
end

local function var_0_14(arg_4_0, arg_4_1, arg_4_2, arg_4_3, arg_4_4)
	return arg_4_0 * arg_4_2 + arg_4_1 * arg_4_3, arg_4_4 * (arg_4_1 * arg_4_2 - arg_4_0 * arg_4_3)
end

local function var_0_15(arg_5_0, arg_5_1, arg_5_2, arg_5_3)
	local var_5_0 = math.sqrt(arg_5_2 * arg_5_2 + arg_5_3 * arg_5_3)

	if var_5_0 > var_0_5 then
		arg_5_2, arg_5_3 = arg_5_2 * var_0_5 / var_5_0, arg_5_3 * var_0_5 / var_5_0
	end

	local var_5_1 = math.max(0, 1 - var_0_6 * arg_5_1)

	arg_5_0.vx, arg_5_0.vy = (arg_5_0.vx + arg_5_2 * arg_5_1) * var_5_1, (arg_5_0.vy + arg_5_3 * arg_5_1) * var_5_1
	arg_5_0.x, arg_5_0.y = arg_5_0.x + arg_5_0.vx * arg_5_1, arg_5_0.y + arg_5_0.vy * arg_5_1

	local var_5_2 = math.sqrt(arg_5_0.x * arg_5_0.x + arg_5_0.y * arg_5_0.y)

	if var_5_2 <= 1 then
		return
	end

	local var_5_3 = arg_5_0.x / var_5_2
	local var_5_4 = arg_5_0.y / var_5_2

	arg_5_0.x, arg_5_0.y = var_5_3, var_5_4

	local var_5_5 = arg_5_0.vx * var_5_3 + arg_5_0.vy * var_5_4
	local var_5_6 = arg_5_0.vx - var_5_5 * var_5_3
	local var_5_7 = arg_5_0.vy - var_5_5 * var_5_4

	if var_5_5 > var_0_9 then
		var_5_5 = -var_5_5 * var_0_8
	elseif var_5_5 > 0 then
		var_5_5 = 0
	end

	local var_5_8 = math.max(0, 1 - var_0_7 * arg_5_1)

	arg_5_0.vx, arg_5_0.vy = var_5_5 * var_5_3 + var_5_6 * var_5_8, var_5_5 * var_5_4 + var_5_7 * var_5_8
end

local function var_0_16(arg_6_0, arg_6_1, arg_6_2, arg_6_3, arg_6_4)
	local var_6_0 = 0
	local var_6_1 = 0
	local var_6_2 = 0
	local var_6_3 = 0

	if arg_6_0.lastX and not arg_6_4 then
		var_6_0, var_6_1 = (arg_6_1 - arg_6_0.lastX) / arg_6_3, (arg_6_2 - arg_6_0.lastY) / arg_6_3
		var_6_2, var_6_3 = (var_6_0 - arg_6_0.lastVx) / arg_6_3, (var_6_1 - arg_6_0.lastVy) / arg_6_3
	end

	arg_6_0.lastX, arg_6_0.lastY, arg_6_0.lastVx, arg_6_0.lastVy = arg_6_1, arg_6_2, var_6_0, var_6_1

	return var_6_2, var_6_3
end

function var_0_2.drawLive(arg_7_0, arg_7_1, arg_7_2, arg_7_3, arg_7_4, arg_7_5)
	local var_7_0 = arg_7_2 * 0.96 / arg_7_1:getHeight()
	local var_7_1, var_7_2 = arg_7_1:getDimensions()

	local function var_7_3(arg_8_0, arg_8_1)
		arg_8_0, arg_8_1 = var_0_1.bodyPoint(arg_7_0, arg_7_1, var_7_0, arg_7_3, arg_7_4, arg_7_5, (arg_8_0 - var_7_1 / 2) * var_7_0, (arg_8_1 - var_7_2 / 2) * var_7_0)

		return love.graphics.transformPoint(arg_8_0, arg_8_1)
	end

	local var_7_4 = arg_7_0.googly or {
		drawnAt = var_0_10 - 1
	}

	arg_7_0.googly = var_7_4

	local var_7_5 = var_0_10 - var_7_4.drawnAt
	local var_7_6 = math.min(var_7_5, 0.03333333333333333)
	local var_7_7 = var_7_5 > 0.25

	var_7_4.drawnAt = var_0_10

	love.graphics.setColor(1, 1, 1, 1)

	for iter_7_0, iter_7_1 in ipairs(arg_7_0.type.googly) do
		local var_7_8, var_7_9 = var_0_12(iter_7_1)
		local var_7_10 = var_7_9 / 2
		local var_7_11, var_7_12 = var_7_3(iter_7_1.x, iter_7_1.y)
		local var_7_13, var_7_14 = var_7_3(iter_7_1.x + var_7_10, iter_7_1.y)
		local var_7_15, var_7_16 = var_7_3(iter_7_1.x, iter_7_1.y + var_7_10)
		local var_7_17, var_7_18, var_7_19, var_7_20 = (var_7_13 - var_7_11) / var_7_10, (var_7_14 - var_7_12) / var_7_10, (var_7_15 - var_7_11) / var_7_10, (var_7_16 - var_7_12) / var_7_10
		local var_7_21 = math.sqrt(var_7_17 * var_7_17 + var_7_18 * var_7_18)
		local var_7_22 = var_7_9 * var_7_21

		if var_7_22 < 0.001 then
			return
		end

		local var_7_23 = var_7_17 / var_7_21
		local var_7_24 = var_7_18 / var_7_21
		local var_7_25 = var_7_17 * var_7_20 - var_7_18 * var_7_19
		local var_7_26 = var_7_25 < 0 and -1 or 1
		local var_7_27 = var_7_4[iter_7_0]

		if not var_7_27 then
			var_7_27 = {
				vx = 0,
				vy = 0
			}
			var_7_27.x, var_7_27.y = var_0_14(0, 1, var_7_23, var_7_24, var_7_26)
			var_7_4[iter_7_0] = var_7_27
		end

		if var_7_6 > 0 then
			local var_7_28, var_7_29 = var_0_16(var_7_27, var_7_11, var_7_12, var_7_5, var_7_7)

			var_0_15(var_7_27, var_7_6, var_0_14(-var_7_28 / var_7_22, var_0_4 - var_7_29 / var_7_22, var_7_23, var_7_24, var_7_26))
		end

		local var_7_30, var_7_31 = var_7_3(iter_7_1.x + var_7_27.x * var_7_9, iter_7_1.y + var_7_27.y * var_7_9)

		var_0_13(var_7_30, var_7_31, var_7_8 * var_7_21, math.atan2(var_7_24, var_7_23), math.abs(var_7_25) / (var_7_21 * var_7_21))
	end
end

local function var_0_17(arg_9_0, arg_9_1)
	local var_9_0 = love.graphics.newCanvas(arg_9_0:getDimensions())

	love.graphics.push("all")
	love.graphics.setCanvas(var_9_0)
	love.graphics.origin()
	love.graphics.clear(0, 0, 0, 0)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.setBlendMode("replace", "premultiplied")
	love.graphics.draw(arg_9_0, 0, 0)
	love.graphics.setBlendMode("alpha")

	for iter_9_0, iter_9_1 in ipairs(arg_9_1) do
		local var_9_1, var_9_2 = var_0_12(iter_9_1)

		var_0_13(iter_9_1.x, iter_9_1.y + var_9_2, var_9_1, 0, 1)
	end

	love.graphics.pop()

	local var_9_3 = var_9_0:newImageData()
	local var_9_4 = love.graphics.newImage(var_9_3)

	var_9_4:setFilter(arg_9_0:getFilter())
	var_9_3:release()
	var_9_0:release()

	var_0_0.spriteBounds[var_9_4] = var_0_0.spriteBounds[arg_9_0]

	return var_9_4
end

function var_0_2.bake(arg_10_0)
	for iter_10_0, iter_10_1 in ipairs(arg_10_0) do
		local var_10_0 = iter_10_1.googly and var_0_0.images[iter_10_1.sprite]

		if var_10_0 then
			var_0_11[iter_10_1.id] = var_0_17(var_10_0, iter_10_1.googly)
		end
	end
end

function var_0_2.restArt(arg_11_0)
	return var_0_11[arg_11_0.id]
end

return var_0_2
