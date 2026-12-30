local var_0_0 = require("viewport")
local var_0_1 = require("resources")
local var_0_2 = {}
local var_0_3 = 700
local var_0_4 = 110
local var_0_5 = 60
local var_0_6 = 0.12
local var_0_7 = {}
local var_0_8 = 0
local var_0_9

local function var_0_10()
	local var_1_0 = {}
	local var_1_1 = {}

	for iter_1_0, iter_1_1 in ipairs(require("cases").byMagazine or {}) do
		for iter_1_2, iter_1_3 in ipairs(iter_1_1) do
			local var_1_2 = iter_1_3.coverImage

			if var_1_2 and not var_1_1[var_1_2] then
				var_1_1[var_1_2] = true

				table.insert(var_1_0, var_1_2)
			end
		end
	end

	return var_1_0
end

local function var_0_11(arg_2_0)
	var_0_9 = var_0_9 or var_0_10()

	local var_2_0 = love.math.random(#var_0_9 + 1)

	return var_0_9[var_2_0] or arg_2_0.lidImage or var_0_1.images.canTop
end

local function var_0_12(arg_3_0)
	if #var_0_7 >= var_0_5 then
		table.remove(var_0_7, 1)
	end

	local var_3_0 = var_0_0.dims()

	table.insert(var_0_7, {
		img = var_0_11(arg_3_0),
		x = love.math.random() * var_3_0,
		y = -var_0_4,
		vx = (love.math.random() - 0.5) * 120,
		vy = love.math.random() * 60,
		angle = (love.math.random() - 0.5) * 0.6,
		spin = (love.math.random() - 0.5) * 7,
		size = 0.8 + love.math.random() * 0.45
	})
end

local function var_0_13(arg_4_0)
	local var_4_0, var_4_1 = var_0_0.dims()

	for iter_4_0 = #var_0_7, 1, -1 do
		local var_4_2 = var_0_7[iter_4_0]

		var_4_2.vy = var_4_2.vy + var_0_3 * arg_4_0
		var_4_2.x = var_4_2.x + var_4_2.vx * arg_4_0
		var_4_2.y = var_4_2.y + var_4_2.vy * arg_4_0
		var_4_2.angle = var_4_2.angle + var_4_2.spin * arg_4_0

		if var_4_2.y > var_4_1 + var_0_4 then
			table.remove(var_0_7, iter_4_0)
		end
	end
end

function var_0_2.update(arg_5_0, arg_5_1)
	if arg_5_1 then
		var_0_8 = var_0_8 - arg_5_0

		while var_0_8 <= 0 do
			var_0_8 = var_0_8 + var_0_6

			var_0_12(arg_5_1)
		end
	else
		var_0_8 = 0
	end

	var_0_13(arg_5_0)
end

function var_0_2.draw()
	love.graphics.setColor(1, 1, 1, 1)

	for iter_6_0, iter_6_1 in ipairs(var_0_7) do
		local var_6_0, var_6_1 = iter_6_1.img:getDimensions()
		local var_6_2 = var_0_4 * iter_6_1.size / var_6_0

		love.graphics.draw(iter_6_1.img, iter_6_1.x, iter_6_1.y, iter_6_1.angle, var_6_2, var_6_2, var_6_0 / 2, var_6_1 / 2)
	end
end

function var_0_2.clear()
	var_0_7, var_0_8 = {}, 0
end

return var_0_2
