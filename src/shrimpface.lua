local var_0_0 = require("resources")
local var_0_1 = {
	EYES = {
		{
			519.5,
			536.5
		},
		{
			1355.5,
			500.5
		}
	},
	MOUTH = {
		939,
		766
	}
}
local var_0_2 = {
	SETTLE = 0.5,
	BOUNCE = 0.12,
	HOLD = 0.12,
	AGAIN = 0.15,
	DOUBLE = 0.2,
	GAP = {
		2.5,
		5.5
	}
}
local var_0_3 = love.math.newRandomGenerator(os.time())
local var_0_4
local var_0_5
local var_0_6 = false
local var_0_7

local function var_0_8()
	return var_0_2.GAP[1] + var_0_3:random() * (var_0_2.GAP[2] - var_0_2.GAP[1])
end

function var_0_1.resetBlink(arg_2_0)
	var_0_4, var_0_5, var_0_6, var_0_7 = arg_2_0 or var_0_8(), nil, false
end

var_0_1.resetBlink()

function var_0_1.updateBlink(arg_3_0, arg_3_1)
	if var_0_5 then
		var_0_5 = var_0_5 + arg_3_0

		if var_0_5 >= var_0_2.HOLD then
			var_0_5 = nil
			var_0_4 = var_0_3:random() < var_0_2.DOUBLE and var_0_2.AGAIN or var_0_8()
		end
	else
		var_0_4 = var_0_4 - arg_3_0

		if var_0_4 <= 0 then
			var_0_5 = 0
		end
	end

	local var_3_0 = arg_3_1 or var_0_5 ~= nil

	if var_3_0 ~= var_0_6 then
		var_0_6, var_0_7 = var_3_0, 0
	elseif var_0_7 then
		var_0_7 = var_0_7 + arg_3_0

		if var_0_7 >= var_0_2.SETTLE then
			var_0_7 = nil
		end
	end
end

local function var_0_9()
	if not var_0_7 then
		return 0
	end

	return var_0_2.BOUNCE * math.exp(-var_0_7 * 9) * math.cos(var_0_7 * 28)
end

function var_0_1.drawFace(arg_5_0, arg_5_1, arg_5_2, arg_5_3, arg_5_4, arg_5_5, arg_5_6)
	local var_5_0 = var_0_0.images

	love.graphics.draw(var_5_0.shrimpBody, arg_5_0, arg_5_1, 0, arg_5_2, arg_5_2)

	local var_5_1 = arg_5_3 and var_5_0.shrimpMouthTalk or var_5_0.shrimpMouthIdle
	local var_5_2, var_5_3 = var_5_1:getDimensions()

	love.graphics.draw(var_5_1, arg_5_0 + var_0_1.MOUTH[1] * arg_5_2, arg_5_1 + var_0_1.MOUTH[2] * arg_5_2, 0, arg_5_2, arg_5_2, var_5_2 / 2, var_5_3 / 2)

	local var_5_4 = var_0_6 and var_5_0.shrimpEyeBlink or var_5_0.shrimpEye
	local var_5_5, var_5_6 = var_5_4:getDimensions()
	local var_5_7 = var_0_9()
	local var_5_8, var_5_9, var_5_10, var_5_11 = love.graphics.getColor()

	if arg_5_6 and not var_0_6 then
		love.graphics.setColor(arg_5_6[1], arg_5_6[2], arg_5_6[3], var_5_11)
	end

	for iter_5_0, iter_5_1 in ipairs(var_0_1.EYES) do
		love.graphics.draw(var_5_4, arg_5_0 + (iter_5_1[1] + (arg_5_4 or 0)) * arg_5_2, arg_5_1 + (iter_5_1[2] + (arg_5_5 or 0)) * arg_5_2, 0, arg_5_2 * (1 + var_5_7), arg_5_2 * (1 - var_5_7), var_5_5 / 2, var_5_6 / 2)
	end

	love.graphics.setColor(var_5_8, var_5_9, var_5_10, var_5_11)
end

return var_0_1
