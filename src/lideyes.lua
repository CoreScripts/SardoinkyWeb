local var_0_0 = require("resources")
local var_0_1 = require("viewport")
local var_0_2 = {}
local var_0_3 = {
	[var_0_0.images.caseCovers.sarduun] = {
		pupil = var_0_0.images.lidPupil,
		dot = {
			y = 186,
			x = 382,
			r = 13.5
		},
		eyes = {
			{
				y = 185.6,
				x = 381.3,
				p = 0.42,
				r = 27.3
			},
			{
				y = 87.3,
				x = 217.7,
				p = 0.58,
				r = 20.2
			},
			{
				y = 81,
				x = 506.8,
				p = 0.5,
				r = 16.6
			},
			{
				y = 239.4,
				x = 512.4,
				p = 0.62,
				r = 19
			},
			{
				y = 246.2,
				x = 198.7,
				p = 0.46,
				r = 14.3
			},
			{
				y = 141,
				x = 336.9,
				p = 0.6,
				r = 10
			},
			{
				y = 240.2,
				x = 243.1,
				p = 0.55,
				r = 7.1
			}
		}
	}
}

var_0_2.RIM = 0.12
var_0_2.REACH = 6
var_0_2.FOLLOW = 7

local function var_0_4()
	local var_1_0, var_1_1 = var_0_1.mouse()
	local var_1_2 = var_0_1.scale()
	local var_1_3, var_1_4 = var_0_1.contentRect()

	return love.graphics.inverseTransformPoint(var_1_3 + var_1_0 * var_1_2, var_1_4 + var_1_1 * var_1_2)
end

local function var_0_5(arg_2_0)
	local var_2_0 = love.timer.getTime()
	local var_2_1 = math.min(0.1, math.max(0, var_2_0 - (arg_2_0.eyeLookAt or var_2_0)))

	arg_2_0.eyeLookAt = var_2_0

	return var_2_1
end

local function var_0_6(arg_3_0, arg_3_1, arg_3_2, arg_3_3, arg_3_4, arg_3_5)
	local var_3_0 = arg_3_3 - arg_3_1
	local var_3_1 = arg_3_4 - arg_3_2
	local var_3_2 = math.sqrt(var_3_0 * var_3_0 + var_3_1 * var_3_1)

	if var_3_2 <= 0.001 then
		return 0, 0
	end

	local var_3_3 = arg_3_0.r * arg_3_5 * var_0_2.REACH
	local var_3_4 = math.max(0, 1 - arg_3_0.p - var_0_2.RIM) * arg_3_0.r
	local var_3_5 = math.min(1, var_3_2 / var_3_3) * var_3_4

	return var_3_0 / var_3_2 * var_3_5, var_3_1 / var_3_2 * var_3_5
end

local function var_0_7(arg_4_0, arg_4_1, arg_4_2, arg_4_3)
	local var_4_0 = arg_4_0.pupil

	if not var_4_0 then
		return
	end

	local var_4_1 = arg_4_2 / arg_4_0.frameW
	local var_4_2 = arg_4_3 / arg_4_0.frameH
	local var_4_3, var_4_4 = var_0_4()
	local var_4_5 = 1 - math.exp(-var_0_5(arg_4_1) * var_0_2.FOLLOW)

	arg_4_1.eyeLook = arg_4_1.eyeLook or {}

	local var_4_6 = arg_4_1.eyeLook

	love.graphics.setColor(1, 1, 1, 1)

	for iter_4_0, iter_4_1 in ipairs(arg_4_0.eyes) do
		local var_4_7 = iter_4_1.x * var_4_1
		local var_4_8 = iter_4_1.y * var_4_2
		local var_4_9, var_4_10 = var_0_6(iter_4_1, var_4_7, var_4_8, var_4_3, var_4_4, var_4_1)
		local var_4_11 = var_4_6[iter_4_0]

		if not var_4_11 then
			var_4_11 = {
				x = var_4_9,
				y = var_4_10
			}
			var_4_6[iter_4_0] = var_4_11
		end

		var_4_11.x = var_4_11.x + (var_4_9 - var_4_11.x) * var_4_5
		var_4_11.y = var_4_11.y + (var_4_10 - var_4_11.y) * var_4_5

		local var_4_12 = iter_4_1.r * iter_4_1.p / arg_4_0.dot.r

		love.graphics.draw(var_4_0, var_4_7 + var_4_11.x * var_4_1, var_4_8 + var_4_11.y * var_4_2, 0, var_4_1 * var_4_12, var_4_2 * var_4_12, arg_4_0.dot.x, arg_4_0.dot.y)
	end
end

function var_0_2.overlayFor(arg_5_0, arg_5_1)
	local var_5_0 = arg_5_0 and var_0_3[arg_5_0.lidImage]

	if not var_5_0 or not arg_5_1 then
		return nil
	end

	if not var_5_0.frameW then
		var_5_0.frameW, var_5_0.frameH = arg_5_0.lidImage:getDimensions()
	end

	return function(arg_6_0, arg_6_1)
		var_0_7(var_5_0, arg_5_1, arg_6_0, arg_6_1)
	end
end

return var_0_2
