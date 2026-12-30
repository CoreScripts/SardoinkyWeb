local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("fish")
local var_0_3 = {}
local var_0_4 = 4
local var_0_5 = 8
local var_0_6 = 5
local var_0_7 = 0.6
local var_0_8 = 18
local var_0_9 = 3
local var_0_10 = 12
local var_0_11 = 26
local var_0_12 = 5
local var_0_13 = 4
local var_0_14 = 30
local var_0_15 = 14
local var_0_16 = 0.32
local var_0_17 = "¢"
local var_0_18 = {}
local var_0_19 = {}

local function var_0_20(arg_1_0)
	local var_1_0 = table.remove(var_0_18, arg_1_0)

	for iter_1_0 = #var_1_0.chips, 1, -1 do
		var_1_0.chips[iter_1_0] = nil
	end

	table.insert(var_0_19, var_1_0)
end

local function var_0_21()
	local var_2_0 = 0

	for iter_2_0, iter_2_1 in ipairs(var_0_18) do
		if iter_2_1.life > var_0_7 then
			var_2_0 = var_2_0 + 1
		end
	end

	return var_2_0
end

local function var_0_22()
	for iter_3_0, iter_3_1 in ipairs(var_0_18) do
		if iter_3_1.life > var_0_7 then
			iter_3_1.life = var_0_7

			return
		end
	end
end

local function var_0_23()
	if var_0_21() >= var_0_4 then
		var_0_22()
	end

	while #var_0_18 >= var_0_5 do
		var_0_20(1)
	end

	local var_4_0 = table.remove(var_0_19) or {
		chips = {}
	}

	var_4_0.slide, var_4_0.pop, var_4_0.slot, var_4_0.font = var_0_14, 0, #var_0_18

	table.insert(var_0_18, var_4_0)

	return var_4_0
end

local function var_0_24(arg_5_0)
	local var_5_0 = math.floor(arg_5_0.shown + 0.5)

	if var_5_0 == arg_5_0.valN then
		return
	end

	arg_5_0.valN = var_5_0
	arg_5_0.valStr = var_0_0.money(var_5_0) .. var_0_17

	if arg_5_0.font then
		arg_5_0.valW = arg_5_0.font:getWidth(arg_5_0.valStr)
		arg_5_0.w = arg_5_0.baseW + arg_5_0.valW
	end
end

local function var_0_25(arg_6_0)
	arg_6_0.countStr = arg_6_0.count > 1 and "x" .. arg_6_0.count or nil
	arg_6_0.life = var_0_6
	arg_6_0.font = nil
	arg_6_0.countFrom, arg_6_0.countT = arg_6_0.shown, 0

	var_0_24(arg_6_0)
end

local function var_0_26(arg_7_0)
	local var_7_0 = arg_7_0.type.id

	for iter_7_0, iter_7_1 in ipairs(arg_7_0.affixes or {}) do
		var_7_0 = var_7_0 .. "|" .. iter_7_1.id
	end

	return var_7_0
end

local function var_0_27(arg_8_0)
	for iter_8_0, iter_8_1 in ipairs(var_0_18) do
		if iter_8_1.key == arg_8_0 then
			return iter_8_1
		end
	end
end

function var_0_3.push(arg_9_0)
	local var_9_0 = arg_9_0.type and arg_9_0.type.id

	if not var_9_0 then
		return
	end

	local var_9_1 = arg_9_0.value or 0
	local var_9_2 = var_0_26(arg_9_0)
	local var_9_3 = var_0_27(var_9_2)

	if var_9_3 then
		var_9_3.count = var_9_3.count + 1
		var_9_3.value = var_9_3.value + var_9_1
		var_9_3.pop = 1

		var_0_25(var_9_3)

		return
	end

	local var_9_4 = var_0_23()

	var_9_4.key, var_9_4.name, var_9_4.count, var_9_4.value, var_9_4.shown, var_9_4.valN = var_9_2, arg_9_0.type.name or var_9_0, 1, var_9_1, var_9_1
	var_9_4.col = var_0_2.rarityLook(arg_9_0.type).color
	var_9_4.sprite = var_0_2.spriteForId(var_9_0)

	for iter_9_0, iter_9_1 in ipairs(arg_9_0.affixes or {}) do
		table.insert(var_9_4.chips, {
			text = iter_9_1.name,
			col = iter_9_1.color
		})
	end

	var_0_25(var_9_4)
end

function var_0_3.reset()
	while #var_0_18 > 0 do
		var_0_20(#var_0_18)
	end
end

local function var_0_28(arg_11_0, arg_11_1)
	if arg_11_0.shown == arg_11_0.value then
		return
	end

	arg_11_0.countT = arg_11_0.countT + arg_11_1 / var_0_16

	if arg_11_0.countT >= 1 then
		arg_11_0.shown = arg_11_0.value
	else
		arg_11_0.shown = var_0_0.lerp(arg_11_0.countFrom, arg_11_0.value, var_0_0.easeOutCubic(arg_11_0.countT))
	end

	var_0_24(arg_11_0)
end

function var_0_3.update(arg_12_0)
	for iter_12_0 = #var_0_18, 1, -1 do
		local var_12_0 = var_0_18[iter_12_0]

		var_12_0.life = var_12_0.life - arg_12_0

		if var_12_0.life <= 0 then
			var_0_20(iter_12_0)
		else
			var_12_0.pop = var_12_0.pop * math.max(0, 1 - 9 * arg_12_0)
			var_12_0.slide = var_12_0.slide * math.max(0, 1 - var_0_15 * arg_12_0)

			var_0_28(var_12_0, arg_12_0)
		end
	end

	local var_12_1 = math.min(1, var_0_15 * arg_12_0)

	for iter_12_1, iter_12_2 in ipairs(var_0_18) do
		iter_12_2.slot = iter_12_2.slot + (iter_12_1 - 1 - iter_12_2.slot) * var_12_1
	end
end

local function var_0_29(arg_13_0, arg_13_1)
	arg_13_0.font = arg_13_1
	arg_13_0.iconW = 0

	if arg_13_0.sprite then
		local var_13_0, var_13_1 = arg_13_0.sprite:getDimensions()

		arg_13_0.iconW = math.min(var_0_11, var_0_10 * var_13_0 / var_13_1)
	end

	arg_13_0.nameW = arg_13_1:getWidth(arg_13_0.name)
	arg_13_0.countW = arg_13_0.countStr and arg_13_1:getWidth(arg_13_0.countStr) or 0
	arg_13_0.valW = arg_13_1:getWidth(arg_13_0.valStr)

	local var_13_2 = var_0_12 + (arg_13_0.iconW > 0 and arg_13_0.iconW + var_0_13 or 0) + arg_13_0.nameW

	if arg_13_0.countStr then
		var_13_2 = var_13_2 + var_0_13 + arg_13_0.countW
	end

	for iter_13_0, iter_13_1 in ipairs(arg_13_0.chips) do
		iter_13_1.w = arg_13_1:getWidth(iter_13_1.text)
		var_13_2 = var_13_2 + var_0_13 + iter_13_1.w
	end

	arg_13_0.baseW = var_13_2 + var_0_13 * 2 + var_0_12
	arg_13_0.w = arg_13_0.baseW + arg_13_0.valW
end

local function var_0_30(arg_14_0, arg_14_1, arg_14_2, arg_14_3)
	local var_14_0 = arg_14_1:getHeight()
	local var_14_1 = var_0_0.clamp(arg_14_0.life / var_0_7, 0, 1) * (1 - arg_14_0.slide / var_0_14 * 0.8)

	love.graphics.push()

	if arg_14_0.pop > 0.01 then
		local var_14_2 = 1 + arg_14_0.pop * 0.1

		love.graphics.translate(arg_14_2, arg_14_3 + var_0_8 / 2)
		love.graphics.scale(var_14_2, var_14_2)
		love.graphics.translate(-arg_14_2, -(arg_14_3 + var_0_8 / 2))
	end

	var_0_0.setColor(var_0_0.INK_FILL, 0.84 * var_14_1)
	love.graphics.rectangle("fill", arg_14_2, arg_14_3, arg_14_0.w, var_0_8, 4, 4)

	local var_14_3 = arg_14_2 + var_0_12

	if arg_14_0.sprite then
		local var_14_4, var_14_5 = arg_14_0.sprite:getDimensions()
		local var_14_6 = math.min(var_0_10 / var_14_5, arg_14_0.iconW / var_14_4)

		love.graphics.setColor(1, 1, 1, var_14_1)
		love.graphics.draw(arg_14_0.sprite, var_14_3 + arg_14_0.iconW / 2, arg_14_3 + var_0_8 / 2, 0, var_14_6, var_14_6, var_14_4 / 2, var_14_5 / 2)

		var_14_3 = var_14_3 + arg_14_0.iconW + var_0_13
	end

	love.graphics.setFont(arg_14_1)

	local var_14_7 = arg_14_3 + math.floor((var_0_8 - var_14_0) / 2)

	var_0_0.setColor(arg_14_0.col, var_14_1)
	love.graphics.print(arg_14_0.name, var_14_3, var_14_7)

	local var_14_8 = var_14_3 + arg_14_0.nameW

	if arg_14_0.countStr then
		var_0_0.setInk(0.95 * var_14_1)
		love.graphics.print(arg_14_0.countStr, var_14_8 + var_0_13, var_14_7)

		var_14_8 = var_14_8 + var_0_13 + arg_14_0.countW
	end

	for iter_14_0, iter_14_1 in ipairs(arg_14_0.chips) do
		var_14_8 = var_14_8 + var_0_13

		var_0_0.setColor(iter_14_1.col, 0.95 * var_14_1)
		love.graphics.print(iter_14_1.text, var_14_8, var_14_7)

		var_14_8 = var_14_8 + iter_14_1.w
	end

	var_0_0.setColor(arg_14_0.value < 0 and var_0_0.BAD or var_0_0.GOOD, var_14_1)
	love.graphics.print(arg_14_0.valStr, arg_14_2 + arg_14_0.w - var_0_12 - arg_14_0.valW, var_14_7)
	love.graphics.pop()
end

function var_0_3.draw(arg_15_0, arg_15_1)
	if #var_0_18 == 0 then
		return
	end

	local var_15_0 = var_0_1.fonts.tiny

	for iter_15_0, iter_15_1 in ipairs(var_0_18) do
		if iter_15_1.font ~= var_15_0 then
			var_0_29(iter_15_1, var_15_0)
		end

		local var_15_1 = math.floor(arg_15_0 - iter_15_1.slide)
		local var_15_2 = math.floor(arg_15_1 + iter_15_1.slot * (var_0_8 + var_0_9))

		var_0_30(iter_15_1, var_15_0, var_15_1, var_15_2)
	end

	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_3
