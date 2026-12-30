local var_0_0 = {}
local var_0_1 = 1.6
local var_0_2 = 2.5
local var_0_3 = 160
local var_0_4 = 8
local var_0_5 = 0
local var_0_6

local function var_0_7(arg_1_0, arg_1_1)
	local var_1_0 = math.random()^3

	return {
		x = math.random() * arg_1_0,
		y = math.random() * arg_1_1,
		size = 0.7 + var_1_0 * 1.8,
		alpha = 0.35 + var_1_0 * 0.65,
		speed = var_0_4 * (0.15 + var_1_0 * 0.85),
		hz = 0.15 + math.random() * 0.6,
		phase = math.random() * math.pi * 2
	}
end

local function var_0_8(arg_2_0, arg_2_1)
	var_0_6 = {}

	for iter_2_0 = 1, var_0_3 do
		var_0_6[iter_2_0] = var_0_7(arg_2_0, arg_2_1)
	end
end

local function var_0_9(arg_3_0, arg_3_1, arg_3_2)
	for iter_3_0, iter_3_1 in ipairs(var_0_6) do
		iter_3_1.x = iter_3_1.x - iter_3_1.speed * arg_3_0

		if iter_3_1.x < -4 then
			iter_3_1.x, iter_3_1.y = arg_3_1 + 4, math.random() * arg_3_2
		end
	end
end

function var_0_0.update(arg_4_0, arg_4_1, arg_4_2, arg_4_3)
	if arg_4_1 then
		var_0_5 = math.min(1, var_0_5 + arg_4_0 * var_0_1)
	else
		var_0_5 = math.max(0, var_0_5 - arg_4_0 * var_0_2)
	end

	if var_0_5 <= 0 then
		var_0_6 = nil

		return
	end

	if not var_0_6 then
		var_0_8(arg_4_2, arg_4_3)
	end

	var_0_9(arg_4_0, arg_4_2, arg_4_3)
end

function var_0_0.clear()
	var_0_5, var_0_6 = 0
end

function var_0_0.draw(arg_6_0, arg_6_1)
	if var_0_5 <= 0 or not var_0_6 then
		return
	end

	require("viewport").fullscreenFill(0, 0, 0, var_0_5)

	local var_6_0 = love.timer.getTime()

	for iter_6_0, iter_6_1 in ipairs(var_0_6) do
		local var_6_1 = 0.55 + 0.45 * math.sin(var_6_0 * iter_6_1.hz * math.pi * 2 + iter_6_1.phase)

		love.graphics.setColor(1, 1, 1, iter_6_1.alpha * var_6_1 * var_0_5)
		love.graphics.circle("fill", iter_6_1.x, iter_6_1.y, iter_6_1.size)
	end

	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_0
