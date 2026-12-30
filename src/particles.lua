local var_0_0 = require("util")
local var_0_1 = {}
local var_0_2 = {}
local var_0_3 = {
	lvlxp = true
}
local var_0_4 = {}
local var_0_5 = 0.89
local var_0_6 = 19
local var_0_7 = 44
local var_0_8 = 0.46
local var_0_9 = 3

function var_0_1.spawn(arg_1_0)
	table.insert(var_0_2, arg_1_0)
end

function var_0_1.clear()
	var_0_2 = {}
end

function var_0_1.count(arg_3_0)
	local var_3_0 = 0

	for iter_3_0, iter_3_1 in ipairs(var_0_2) do
		if iter_3_1.type == arg_3_0 then
			var_3_0 = var_3_0 + 1
		end
	end

	return var_3_0
end

function var_0_1.retarget(arg_4_0, arg_4_1, arg_4_2)
	for iter_4_0, iter_4_1 in ipairs(var_0_2) do
		if iter_4_1.type == arg_4_0 then
			iter_4_1.tx, iter_4_1.ty = arg_4_1, arg_4_2
		end
	end
end

local function var_0_10(arg_5_0)
	arg_5_0.vy = arg_5_0.vy + 0.35
	arg_5_0.vx = arg_5_0.vx * 0.96
end

local function var_0_11(arg_6_0)
	arg_6_0.vy = arg_6_0.vy * 0.95 - 0.08
end

local function var_0_12(arg_7_0)
	arg_7_0.vx = arg_7_0.vx * 0.94
	arg_7_0.vy = arg_7_0.vy * 0.94 + 0.1
end

local function var_0_13(arg_8_0)
	local var_8_0 = arg_8_0.tx
	local var_8_1 = arg_8_0.ty
	local var_8_2 = var_8_0 - arg_8_0.x
	local var_8_3 = var_8_1 - arg_8_0.y
	local var_8_4 = math.sqrt(var_8_2 * var_8_2 + var_8_3 * var_8_3)

	arg_8_0.pull = (arg_8_0.pull or 0) + arg_8_0.accel

	if var_8_4 > 1 then
		arg_8_0.vx = arg_8_0.vx + var_8_2 / var_8_4 * arg_8_0.pull
		arg_8_0.vy = arg_8_0.vy + var_8_3 / var_8_4 * arg_8_0.pull
	end

	arg_8_0.vx, arg_8_0.vy = arg_8_0.vx * var_0_5, arg_8_0.vy * var_0_5

	local var_8_5 = math.sqrt(arg_8_0.vx * arg_8_0.vx + arg_8_0.vy * arg_8_0.vy)

	if var_8_5 > var_0_6 then
		local var_8_6 = var_0_6 / var_8_5

		arg_8_0.vx, arg_8_0.vy, var_8_5 = arg_8_0.vx * var_8_6, arg_8_0.vy * var_8_6, var_0_6
	end

	if var_8_4 < var_0_7 then
		arg_8_0.x = arg_8_0.x + var_8_2 * var_0_8
		arg_8_0.y = arg_8_0.y + var_8_3 * var_0_8
		arg_8_0.vx, arg_8_0.vy = arg_8_0.vx * 0.72, arg_8_0.vy * 0.72

		local var_8_7, var_8_8 = var_8_0 - arg_8_0.x, var_8_1 - arg_8_0.y

		var_8_4 = math.sqrt(var_8_7 * var_8_7 + var_8_8 * var_8_8)
		var_8_5 = math.sqrt(arg_8_0.vx * arg_8_0.vx + arg_8_0.vy * arg_8_0.vy)
	end

	if var_8_4 <= var_0_9 or var_8_4 <= var_8_5 then
		arg_8_0.x, arg_8_0.y = var_8_0, var_8_1
		arg_8_0.life = 0

		if arg_8_0.onLand then
			arg_8_0.onLand(arg_8_0)
		end
	end
end

local var_0_14 = {
	spark = var_0_10,
	puff = var_0_11,
	reveal = var_0_12,
	lvlxp = var_0_13
}

function var_0_1.update()
	for iter_9_0 = #var_0_2, 1, -1 do
		local var_9_0 = var_0_2[iter_9_0]

		var_9_0.x = var_9_0.x + var_9_0.vx
		var_9_0.y = var_9_0.y + var_9_0.vy

		local var_9_1 = var_0_14[var_9_0.type]

		if var_9_1 then
			var_9_1(var_9_0)
		end

		var_9_0.life = var_9_0.life - var_9_0.decay

		if var_9_0.life <= 0 then
			table.remove(var_0_2, iter_9_0)
		end
	end
end

local function var_0_15(arg_10_0)
	love.graphics.setColor(1, 0.86, 0.42, arg_10_0.life)
	love.graphics.setLineWidth(2)
	love.graphics.line(arg_10_0.x, arg_10_0.y, arg_10_0.x - arg_10_0.vx * 0.4, arg_10_0.y - arg_10_0.vy * 0.4)
	love.graphics.setLineWidth(1.6)
end

local function var_0_16(arg_11_0)
	var_0_0.setInk(arg_11_0.life * 0.4)
	love.graphics.circle("fill", arg_11_0.x, arg_11_0.y, arg_11_0.r)
end

local function var_0_17(arg_12_0)
	love.graphics.setColor(arg_12_0.color[1], arg_12_0.color[2], arg_12_0.color[3], arg_12_0.life)
	love.graphics.circle("fill", arg_12_0.x, arg_12_0.y, arg_12_0.r)
end

local function var_0_18(arg_13_0)
	local var_13_0 = arg_13_0.color or var_0_0.GOLD
	local var_13_1 = math.min(1, arg_13_0.life * 3)

	love.graphics.setColor(var_13_0[1], var_13_0[2], var_13_0[3], var_13_1 * 0.45)
	love.graphics.setLineWidth(arg_13_0.r * 1.25)
	love.graphics.line(arg_13_0.x, arg_13_0.y, arg_13_0.x - arg_13_0.vx * 2.6, arg_13_0.y - arg_13_0.vy * 2.6)
	love.graphics.setColor(var_13_0[1], var_13_0[2], var_13_0[3], var_13_1)
	love.graphics.circle("fill", arg_13_0.x, arg_13_0.y, arg_13_0.r)
	love.graphics.setColor(var_13_0[1] * 0.7, var_13_0[2] * 0.7, var_13_0[3] * 0.55, var_13_1 * 0.9)
	love.graphics.setLineWidth(1)
	love.graphics.circle("line", arg_13_0.x, arg_13_0.y, arg_13_0.r)
	love.graphics.setColor(1, 0.95, 0.7, var_13_1 * 0.9)
	love.graphics.circle("fill", arg_13_0.x - arg_13_0.r * 0.3, arg_13_0.y - arg_13_0.r * 0.3, arg_13_0.r * 0.35)
end

local var_0_19 = {
	spark = var_0_15,
	puff = var_0_16,
	reveal = var_0_17,
	lvlxp = var_0_18
}

local function var_0_20(arg_14_0)
	local var_14_0 = var_0_19[arg_14_0.type]

	if var_14_0 then
		var_14_0(arg_14_0)
	end
end

function var_0_1.drawAll()
	for iter_15_0, iter_15_1 in ipairs(var_0_2) do
		if not var_0_3[iter_15_1.type] then
			var_0_20(iter_15_1)
		end
	end
end

function var_0_1.drawOnly(arg_16_0)
	local var_16_0 = var_0_4[arg_16_0]

	if var_16_0 then
		love.graphics.setBlendMode(var_16_0)
	end

	for iter_16_0, iter_16_1 in ipairs(var_0_2) do
		if iter_16_1.type == arg_16_0 then
			var_0_20(iter_16_1)
		end
	end

	if var_16_0 then
		love.graphics.setBlendMode("alpha")
	end

	love.graphics.setLineWidth(1.6)
end

return var_0_1
