local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = {}
local var_0_3 = "¢"
local var_0_4 = {
	0.44,
	0.76,
	0.42
}
local var_0_5 = {
	0.86,
	0.33,
	0.3
}
local var_0_6 = {
	0.08,
	0.14,
	0.08
}
local var_0_7 = 22
local var_0_8 = 10
local var_0_9 = 7
local var_0_10 = 2
local var_0_11 = 3
local var_0_12 = 0.28
local var_0_13 = 0.35
local var_0_14 = 2000
local var_0_15 = 3.2
local var_0_16 = 12000
local var_0_17 = 0.35
local var_0_18 = var_0_17 + 0.7
local var_0_19 = 0.008333333333333333

local function var_0_20(arg_1_0, arg_1_1, arg_1_2, arg_1_3, arg_1_4)
	if not arg_1_0.tagLast then
		arg_1_0.tagLast, arg_1_0.tagPhi, arg_1_0.tagW = arg_1_4, var_0_18, 0
		arg_1_0.tagPX, arg_1_0.tagPY, arg_1_0.tagVX, arg_1_0.tagVY = arg_1_1, arg_1_2, 0, 0

		return
	end

	local var_1_0 = math.min(0.05, arg_1_4 - arg_1_0.tagLast) * (arg_1_0.slowMo or 1)

	if var_1_0 <= 0 then
		return
	end

	arg_1_0.tagLast = arg_1_4

	local var_1_1 = (arg_1_1 - arg_1_0.tagPX) / var_1_0
	local var_1_2 = (arg_1_2 - arg_1_0.tagPY) / var_1_0
	local var_1_3 = var_0_0.clamp((var_1_1 - arg_1_0.tagVX) / var_1_0, -var_0_16, var_0_16)
	local var_1_4 = var_0_0.clamp((var_1_2 - arg_1_0.tagVY) / var_1_0, -var_0_16, var_0_16)

	arg_1_0.tagPX, arg_1_0.tagPY, arg_1_0.tagVX, arg_1_0.tagVY = arg_1_1, arg_1_2, var_1_1, var_1_2

	local var_1_5 = arg_1_0.tagPhi
	local var_1_6 = arg_1_0.tagW
	local var_1_7 = math.max(1, math.ceil(var_1_0 / var_0_19))
	local var_1_8 = var_1_0 / var_1_7

	for iter_1_0 = 1, var_1_7 do
		var_1_6 = var_1_6 + (-((var_0_14 + var_1_4) * math.sin(var_1_5 - var_0_17) + var_1_3 * math.cos(var_1_5)) / arg_1_3 - var_0_15 * var_1_6) * var_1_8
		var_1_5 = var_1_5 + var_1_6 * var_1_8
	end

	arg_1_0.tagPhi, arg_1_0.tagW = var_1_5, var_1_6
end

local function var_0_21(arg_2_0)
	local var_2_0 = arg_2_0.value or 0

	if arg_2_0.priceTagV ~= var_2_0 then
		arg_2_0.priceTagV, arg_2_0.priceTagText = var_2_0, var_0_0.money(var_2_0) .. var_0_3
	end

	return arg_2_0.priceTagText
end

local function var_0_22(arg_3_0)
	love.graphics.polygon("fill", 0, 0, var_0_8, -var_0_7 / 2, arg_3_0, -var_0_7 / 2, arg_3_0, var_0_7 / 2, var_0_8, var_0_7 / 2)
end

function var_0_2.drawOnFish(arg_4_0, arg_4_1, arg_4_2, arg_4_3, arg_4_4, arg_4_5)
	local var_4_0 = love.timer.getTime()

	arg_4_0.priceTagAt = arg_4_0.priceTagAt or var_4_0

	local var_4_1 = var_0_0.easeOutBack(math.min(1, (var_4_0 - arg_4_0.priceTagAt) / var_0_13))

	if var_4_1 <= 0 then
		return
	end

	local var_4_2 = var_0_1.fonts.small
	local var_4_3 = var_0_21(arg_4_0)
	local var_4_4 = var_0_8 + var_4_2:getWidth(var_4_3) + var_0_9 * 2
	local var_4_5 = arg_4_4 - arg_4_2 * arg_4_1 * 4
	local var_4_6 = arg_4_5 - arg_4_3 * arg_4_1 * 3
	local var_4_7 = arg_4_0.dragRot or 0
	local var_4_8 = math.cos(var_4_7)
	local var_4_9 = math.sin(var_4_7)
	local var_4_10 = arg_4_0.x + (arg_4_0.dragDX or 0) + var_4_5 * var_4_8 - var_4_6 * var_4_9
	local var_4_11 = arg_4_0.y + (arg_4_0.dragDY or 0) + var_4_5 * var_4_9 + var_4_6 * var_4_8

	var_0_20(arg_4_0, var_4_10, var_4_11, var_4_4 / 2, var_4_0)

	local var_4_12 = math.pi / 2 - arg_4_0.tagPhi

	love.graphics.push()
	love.graphics.translate(var_4_5, var_4_6)
	love.graphics.rotate(-var_4_7)
	love.graphics.scale(var_4_1, var_4_1)

	local var_4_13 = arg_4_0.holdT or 0

	love.graphics.push()
	love.graphics.translate(var_0_10 + var_4_13 * 3, var_0_11 + var_4_13 * 4)
	love.graphics.rotate(var_4_12)
	love.graphics.setColor(0, 0, 0, var_0_12)
	var_0_22(var_4_4)
	love.graphics.pop()
	love.graphics.rotate(var_4_12)
	var_0_0.setColor(arg_4_0.doubleRoll == "lost" and var_0_5 or var_0_4, 1)
	var_0_22(var_4_4)
	love.graphics.setFont(var_4_2)
	var_0_0.setColor(var_0_6, 1)
	love.graphics.print(var_4_3, var_0_8 + var_0_9, -var_4_2:getHeight() / 2)
	love.graphics.pop()
	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_2
