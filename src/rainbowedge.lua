local var_0_0 = require("viewport")
local var_0_1 = {}
local var_0_2 = {
	{
		0.93,
		0.27,
		0.27
	},
	{
		0.98,
		0.58,
		0.2
	},
	{
		0.99,
		0.86,
		0.27
	},
	{
		0.36,
		0.8,
		0.42
	},
	{
		0.27,
		0.58,
		0.95
	},
	{
		0.66,
		0.4,
		0.92
	}
}
local var_0_3 = 12
local var_0_4 = 80
local var_0_5 = 90
local var_0_6 = false

function var_0_1.update(arg_1_0)
	var_0_6 = arg_1_0 and true or false
end

function var_0_1.drawBand(arg_2_0, arg_2_1, arg_2_2, arg_2_3, arg_2_4, arg_2_5, arg_2_6, arg_2_7)
	arg_2_7 = arg_2_7 or 0

	local var_2_0 = #var_0_2
	local var_2_1 = arg_2_5 % (arg_2_4 * var_2_0)
	local var_2_2 = math.floor((arg_2_0 - var_2_1) / arg_2_4) - 1
	local var_2_3 = var_2_2 * arg_2_4 + var_2_1
	local var_2_4 = arg_2_7 > 0 and arg_2_4 - arg_2_7 or arg_2_4 + 1

	while var_2_3 < arg_2_1 do
		local var_2_5 = math.max(var_2_3, arg_2_0)
		local var_2_6 = math.min(var_2_3 + var_2_4, arg_2_1)

		if var_2_5 < var_2_6 then
			local var_2_7 = var_0_2[var_2_2 % var_2_0 + 1]

			love.graphics.setColor(var_2_7[1], var_2_7[2], var_2_7[3], arg_2_6 or 1)
			love.graphics.rectangle("fill", math.floor(var_2_5), arg_2_2, math.ceil(var_2_6 - var_2_5), arg_2_3)
		end

		var_2_3 = var_2_3 + arg_2_4
		var_2_2 = var_2_2 + 1
	end
end

function var_0_1.draw()
	if not var_0_6 then
		return
	end

	local var_3_0, var_3_1, var_3_2, var_3_3 = love.graphics.getScissor()

	love.graphics.setScissor()
	love.graphics.push()
	love.graphics.origin()

	local var_3_4, var_3_5 = love.graphics.getDimensions()
	local var_3_6 = var_0_0.scale()
	local var_3_7 = var_0_3 * var_3_6
	local var_3_8 = var_0_4 * var_3_6
	local var_3_9 = love.timer.getTime() * var_0_5 * var_3_6

	var_0_1.drawBand(0, var_3_4, 0, var_3_7, var_3_8, var_3_9, 1)
	var_0_1.drawBand(0, var_3_4, var_3_5 - var_3_7, var_3_7, var_3_8, -var_3_9, 1)
	love.graphics.pop()
	love.graphics.setColor(1, 1, 1, 1)

	if var_3_0 then
		love.graphics.setScissor(var_3_0, var_3_1, var_3_2, var_3_3)
	end
end

return var_0_1
