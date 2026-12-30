local var_0_0 = require("resources")
local var_0_1 = {}
local var_0_2 = 0.5
local var_0_3 = -40
local var_0_4 = -4
local var_0_5 = 3.1
local var_0_6 = 0.8
local var_0_7 = 0.65
local var_0_8 = {
	{
		key = "tl",
		bottom = 0,
		right = 0
	},
	{
		key = "tr",
		bottom = 0,
		right = 1
	},
	{
		key = "bl",
		bottom = 1,
		right = 0
	},
	{
		key = "br",
		bottom = 1,
		right = 1
	}
}

local function var_0_9(arg_1_0, arg_1_1)
	local var_1_0 = 0.18 * math.sin(arg_1_0 * 1.3 + arg_1_1 * 1.7)
	local var_1_1 = 0.05 * math.sin(arg_1_0 * 9.1 + arg_1_1 * 4.3)

	return math.max(0, 0.78 + var_1_0 + var_1_1)
end

local function var_0_10(arg_2_0, arg_2_1, arg_2_2, arg_2_3, arg_2_4, arg_2_5)
	local var_2_0 = var_0_0.images.stringLightsHalo
	local var_2_1 = var_0_0.lightBulbs[arg_2_0]

	if not var_2_0 or not var_2_1 then
		return
	end

	local var_2_2 = var_2_0:getWidth()

	for iter_2_0, iter_2_1 in ipairs(var_2_1) do
		local var_2_3 = iter_2_1.r * var_0_5 * 2 / var_2_2 * var_0_2

		love.graphics.setColor(1, 1, 1, var_0_9(arg_2_5, arg_2_4 + iter_2_0) * arg_2_3)
		love.graphics.draw(var_2_0, arg_2_1 + iter_2_1.x * var_0_2, arg_2_2 + iter_2_1.y * var_0_2, 0, var_2_3, var_2_3, var_2_2 / 2, var_2_2 / 2)
	end
end

local function var_0_11(arg_3_0, arg_3_1, arg_3_2, arg_3_3)
	local var_3_0 = arg_3_0.right * (arg_3_2 - arg_3_1:getWidth() * var_0_2)
	local var_3_1 = arg_3_0.bottom * (arg_3_3 - arg_3_1:getHeight() * var_0_2)

	return var_3_0, var_3_1
end

function var_0_1.drawCorners(arg_4_0, arg_4_1)
	local var_4_0 = var_0_0.images.stringLightsCorners

	if not require("deco").lights or not var_4_0 then
		return
	end

	local var_4_1 = love.timer.getTime()

	love.graphics.setColor(1, 1, 1, var_0_6)

	for iter_4_0, iter_4_1 in ipairs(var_0_8) do
		local var_4_2 = var_4_0[iter_4_1.key]

		if var_4_2 then
			local var_4_3, var_4_4 = var_0_11(iter_4_1, var_4_2, arg_4_0, arg_4_1)

			love.graphics.draw(var_4_2, var_4_3, var_4_4, 0, var_0_2)
		end
	end

	love.graphics.setBlendMode("add")

	for iter_4_2, iter_4_3 in ipairs(var_0_8) do
		local var_4_5 = var_4_0[iter_4_3.key]

		if var_4_5 then
			local var_4_6, var_4_7 = var_0_11(iter_4_3, var_4_5, arg_4_0, arg_4_1)

			var_0_10(var_4_5, var_4_6, var_4_7, var_0_7, 50 + iter_4_2 * 11, var_4_1)
		end
	end

	love.graphics.setBlendMode("alpha")
	love.graphics.setColor(1, 1, 1)
end

function var_0_1.draw(arg_5_0)
	local var_5_0 = var_0_0.images.stringLights

	if not require("deco").lights or not var_5_0 then
		return
	end

	local var_5_1 = love.timer.getTime()
	local var_5_2 = var_5_0:getWidth() * var_0_2 - 1

	love.graphics.setColor(1, 1, 1)

	for iter_5_0 = var_0_3, arg_5_0, var_5_2 do
		love.graphics.draw(var_5_0, iter_5_0, var_0_4, 0, var_0_2)
	end

	love.graphics.setBlendMode("add")

	local var_5_3 = 0

	for iter_5_1 = var_0_3, arg_5_0, var_5_2 do
		var_0_10(var_5_0, iter_5_1, var_0_4, 1, var_5_3 * 7, var_5_1)

		var_5_3 = var_5_3 + 1
	end

	love.graphics.setBlendMode("alpha")
	love.graphics.setColor(1, 1, 1)
end

return var_0_1
