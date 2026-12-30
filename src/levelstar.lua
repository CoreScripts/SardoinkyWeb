local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = {}
local var_0_3 = 1.8
local var_0_4 = 0.35
local var_0_5 = 0.35
local var_0_6 = 0.5
local var_0_7 = 100
local var_0_8 = {}

function var_0_2.spawn(arg_1_0)
	if not arg_1_0 then
		return
	end

	var_0_8[arg_1_0] = {
		t = 0,
		startAngle = var_0_0.rand(-0.35, -0.15)
	}

	var_0_1.playVoice(var_0_1.sounds.bloopClick, var_0_0.rand(0.78, 0.84), 0.8)
end

function var_0_2.update(arg_2_0)
	for iter_2_0, iter_2_1 in pairs(var_0_8) do
		iter_2_1.t = iter_2_1.t + arg_2_0

		if iter_2_1.t >= var_0_3 then
			var_0_8[iter_2_0] = nil
		end
	end
end

function var_0_2.reset()
	var_0_8 = {}
end

local function var_0_9(arg_4_0)
	if arg_4_0 < var_0_4 then
		return var_0_0.easeOutBack(arg_4_0 / var_0_4)
	end

	if arg_4_0 > var_0_3 - var_0_5 then
		local var_4_0 = (var_0_3 - arg_4_0) / var_0_5

		return var_4_0 * var_4_0
	end

	return 1 + 0.04 * math.sin((arg_4_0 - var_0_4) * 7)
end

function var_0_2.drawFor(arg_5_0, arg_5_1, arg_5_2)
	local var_5_0 = var_0_8[arg_5_0]
	local var_5_1 = var_0_1.images.newFish

	if not var_5_0 or not var_5_1 then
		return
	end

	local var_5_2, var_5_3 = var_5_1:getDimensions()
	local var_5_4 = var_0_7 / math.max(var_5_2, var_5_3) * var_0_9(var_5_0.t)
	local var_5_5 = var_5_0.startAngle + var_0_6 * (var_5_0.t / var_0_3)

	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_5_1, arg_5_1, arg_5_2, var_5_5, var_5_4, var_5_4, var_5_2 / 2, var_5_3 / 2)
end

return var_0_2
