local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("resources")
local var_0_3 = require("state")
local var_0_4 = require("button")
local var_0_5 = require("i18n").t
local var_0_6 = {}
local var_0_7 = 0.2

local function var_0_8(arg_1_0)
	local var_1_0 = -math.huge
	local var_1_1

	return function()
		local var_2_0 = love.timer.getTime()

		if var_2_0 - var_1_0 >= var_0_7 then
			var_1_0, var_1_1 = var_2_0, arg_1_0()
		end

		return var_1_1
	end
end

local function var_0_9(arg_3_0)
	if arg_3_0 == nil then
		return true
	end

	if type(arg_3_0) == "function" then
		return arg_3_0()
	end

	return var_0_3[arg_3_0]()
end

local var_0_10 = {
	{
		lockSeed = 739,
		id = "upg",
		seed = 733,
		image = "cansPattern",
		gate = "upgradesUnlocked",
		scene = "upgrades",
		label = "rail.upgrades",
		row = 2,
		alert = var_0_8(function()
			return require("upgrades").anyFresh()
		end)
	},
	{
		lockSeed = 641,
		id = "coll",
		side = -1,
		seed = 641,
		gate = "collectionUnlocked",
		scene = "catchlog",
		label = "rail.catalog",
		book = true,
		row = 4
	},
	{
		lockSeed = 653,
		id = "badge",
		scene = "achievements",
		seed = 653,
		side = 1,
		art = "badge",
		still = true,
		iconScale = 0.5,
		label = "rail.badges",
		book = true,
		row = 4
	},
	{
		lockSeed = 661,
		id = "gamb",
		seed = 661,
		marquee = true,
		scene = "gamble",
		label = "rail.wheel",
		row = 5,
		gate = require("gamble").roomOpen,
		notInDemo = require("gamble").NOT_IN_DEMO and "rail.not_in_demo" or nil
	}
}
local var_0_11
local var_0_12 = {}
local var_0_13 = {}

function var_0_6.configure(arg_5_0)
	var_0_11 = arg_5_0
end

local var_0_14 = {
	TILT = 0.085,
	BOB = 3,
	SPEED = 0.8,
	H = 88,
	W = 72
}

local function var_0_15(arg_6_0)
	local var_6_0, var_6_1, var_6_2, var_6_3 = var_0_11(arg_6_0.row)

	if arg_6_0.book then
		local var_6_4, var_6_5 = var_0_11(arg_6_0.row - 1)
		local var_6_6 = (var_6_5 + var_6_1 + var_6_3) / 2
		local var_6_7 = var_6_0 + var_6_2 / 2 + (arg_6_0.side or 0) * var_6_2 / 4
		local var_6_8 = arg_6_0.iconScale or 1

		return var_6_7 - var_0_14.W * var_6_8 / 2, var_6_6 - var_0_14.H * var_6_8 / 2, var_0_14.W * var_6_8, var_0_14.H * var_6_8
	end

	return var_6_0, var_6_1, var_6_2, var_6_3
end

function var_0_6.reset()
	var_0_12, var_0_13 = {}, {}
end

local function var_0_16(arg_8_0, arg_8_1, arg_8_2, arg_8_3, arg_8_4, arg_8_5)
	love.graphics.setColor(0, 0, 0, 0.95)
	love.graphics.rectangle("fill", arg_8_0, arg_8_1, arg_8_2, arg_8_3)
	math.randomseed(arg_8_4)
	var_0_0.setInk(0.32)
	love.graphics.setLineWidth(1.8)
	var_0_1.sketchRect(arg_8_0, arg_8_1, arg_8_2, arg_8_3, 0.5, 2)
	love.graphics.setLineWidth(1.6)

	local var_8_0 = var_0_2.images.lock

	if var_8_0 then
		local var_8_1 = math.min(arg_8_2, arg_8_3) * (arg_8_5 and 0.42 or 0.6)
		local var_8_2 = var_8_1 / var_8_0:getHeight()

		love.graphics.setColor(1, 1, 1, 1)
		love.graphics.draw(var_8_0, arg_8_0 + (arg_8_2 - var_8_0:getWidth() * var_8_2) / 2, arg_8_5 and arg_8_1 + arg_8_3 * 0.12 or arg_8_1 + (arg_8_3 - var_8_1) / 2, 0, var_8_2, var_8_2)
	end

	if arg_8_5 then
		local var_8_3 = var_0_2.fonts.tiny

		love.graphics.setFont(var_8_3)
		var_0_0.setInk(0.55)
		love.graphics.printf(arg_8_5, arg_8_0, arg_8_1 + arg_8_3 - var_8_3:getHeight() - arg_8_3 * 0.1, arg_8_2, "center")
	end
end

local var_0_17 = {
	badge = "badgeSymbol"
}

local function var_0_18(arg_9_0, arg_9_1, arg_9_2, arg_9_3)
	local var_9_0 = var_0_2.images[var_0_17[arg_9_0.art] or "catalogSymbol"]

	if not var_9_0 then
		return
	end

	local var_9_1 = var_0_2.spriteBounds[var_9_0]
	local var_9_2 = var_9_1 and var_9_1.w or var_9_0:getWidth()
	local var_9_3 = var_9_1 and var_9_1.h or var_9_0:getHeight()
	local var_9_4 = math.min(var_0_14.W / var_9_2, var_0_14.H / var_9_3) * (arg_9_0.iconScale or 1) * (arg_9_3 or 1)
	local var_9_5 = var_9_1 and var_9_1.x + var_9_1.w / 2 or var_9_0:getWidth() / 2
	local var_9_6 = var_9_1 and var_9_1.y + var_9_1.h / 2 or var_9_0:getHeight() / 2

	love.graphics.draw(var_9_0, arg_9_1, arg_9_2, 0, var_9_4, var_9_4, var_9_5, var_9_6)
end

local function var_0_19(arg_10_0, arg_10_1, arg_10_2, arg_10_3)
	love.graphics.setColor(0, 0, 0, 0.55)
	var_0_18(arg_10_0, arg_10_1, arg_10_2, 1)

	local var_10_0 = var_0_2.images.lock

	if var_10_0 then
		local var_10_1 = arg_10_3 * 0.5 / var_10_0:getHeight()

		love.graphics.setColor(1, 1, 1, 0.9)
		love.graphics.draw(var_10_0, arg_10_1, arg_10_2, 0, var_10_1, var_10_1, var_10_0:getWidth() / 2, var_10_0:getHeight() / 2)
	end
end

local function var_0_20(arg_11_0, arg_11_1, arg_11_2, arg_11_3, arg_11_4, arg_11_5)
	local var_11_0 = arg_11_1 + arg_11_3 / 2
	local var_11_1 = arg_11_2 + arg_11_4 / 2

	if not arg_11_5 then
		var_0_19(arg_11_0, var_11_0, var_11_1, arg_11_3)

		return
	end

	local var_11_2 = var_0_13[arg_11_0.id]
	local var_11_3 = love.timer.getTime()
	local var_11_4 = arg_11_0.still and 0 or math.max(0, 1 - var_11_2.hoverT)
	local var_11_5 = var_0_14.TILT * math.sin(var_11_3 * var_0_14.SPEED + arg_11_0.seed) * var_11_4
	local var_11_6 = var_0_14.BOB * math.sin(var_11_3 * var_0_14.SPEED * 0.7 + arg_11_0.seed * 1.3) * var_11_4
	local var_11_7 = math.max(0, math.min(1, var_11_2.hoverT))

	if var_11_7 > 0.01 then
		love.graphics.push()
		love.graphics.translate(var_11_0 + 3 * var_11_7, var_11_1 + var_11_6 + 4 * var_11_7)
		love.graphics.rotate(var_11_2.tilt + var_11_5)
		love.graphics.setColor(0, 0, 0, 0.3 * var_11_7)
		var_0_18(arg_11_0, 0, 0)
		love.graphics.pop()
	end

	var_0_4.pushSpring(var_11_2, arg_11_1, arg_11_2 + var_11_6, arg_11_3, arg_11_4, var_11_5)
	love.graphics.setColor(1, 1, 1, 1)
	var_0_18(arg_11_0, var_11_0, var_11_1 + var_11_6)
	var_0_4.popSpring()
	love.graphics.setLineWidth(1.6)
end

local function var_0_21(arg_12_0, arg_12_1, arg_12_2, arg_12_3, arg_12_4)
	local var_12_0 = math.max(0, math.min(1, arg_12_0.hoverT or 0))

	if var_12_0 <= 0.01 then
		return
	end

	love.graphics.push()
	love.graphics.translate(arg_12_1 + arg_12_3 / 2 + 3 * var_12_0, arg_12_2 + arg_12_4 / 2 + 4 * var_12_0)
	love.graphics.rotate(arg_12_0.tilt or 0)
	love.graphics.setColor(0, 0, 0, 0.3 * var_12_0)
	love.graphics.rectangle("fill", -arg_12_3 / 2, -arg_12_4 / 2, arg_12_3, arg_12_4, 6, 6)
	love.graphics.pop()
end

local function var_0_22(arg_13_0, arg_13_1, arg_13_2, arg_13_3, arg_13_4, arg_13_5, arg_13_6)
	local var_13_0 = var_0_2.fonts
	local var_13_1 = var_13_0.med

	if var_13_1:getWidth(arg_13_2) > arg_13_5 - 28 then
		var_13_1 = var_13_0.body
	end

	if var_13_1:getWidth(arg_13_2) > arg_13_5 - 28 then
		var_13_1 = var_13_0.small
	end

	var_0_4.pushSpring(arg_13_1, arg_13_3, arg_13_4, arg_13_5, arg_13_6)

	local var_13_2 = 1 - 0.04 * math.max(0, math.min(1, arg_13_1.pressT or 0))

	love.graphics.push()
	love.graphics.translate(arg_13_3 + arg_13_5 / 2, arg_13_4 + arg_13_6 / 2)
	love.graphics.scale(var_13_2, var_13_2)
	require("marquee").draw(arg_13_5, arg_13_6, arg_13_2, var_13_1, love.timer.getTime(), arg_13_0.seed, var_0_2.images.cashPattern)
	love.graphics.pop()

	if arg_13_1.marching then
		var_0_4.drawMarching(arg_13_3, arg_13_4, arg_13_5, arg_13_6)
	end

	var_0_4.popSpring()
end

local function var_0_23(arg_14_0, arg_14_1, arg_14_2, arg_14_3)
	local var_14_0 = var_0_2.fonts.small
	local var_14_1 = tostring(arg_14_0)
	local var_14_2 = math.max(11, var_14_0:getWidth(var_14_1) / 2 + 6)
	local var_14_3 = arg_14_1 + arg_14_3 - 4
	local var_14_4 = arg_14_2 + 4

	love.graphics.setColor(1, 0.82, 0.36, 1)
	love.graphics.circle("fill", var_14_3, var_14_4, var_14_2, 24)
	var_0_0.setColor(var_0_0.INK_FILL, 1)
	love.graphics.setLineWidth(2)
	love.graphics.circle("line", var_14_3, var_14_4, var_14_2, 24)
	love.graphics.setLineWidth(1.6)
	love.graphics.setFont(var_14_0)
	love.graphics.print(var_14_1, var_14_3 - var_14_0:getWidth(var_14_1) / 2, var_14_4 - var_14_0:getHeight() / 2)
end

local function var_0_24(arg_15_0)
	if var_0_13[arg_15_0.id] then
		return var_0_13[arg_15_0.id]
	end

	local var_15_0 = var_0_4.new(var_0_5(arg_15_0.label), function()
		return
	end)

	var_15_0.image = arg_15_0.image and var_0_2.images[arg_15_0.image] or nil
	var_15_0.pattern = not var_15_0.image and var_0_2.images.cashPattern or nil
	var_15_0.fill = arg_15_0.fill
	var_0_13[arg_15_0.id] = var_15_0

	return var_15_0
end

local function var_0_25(arg_17_0, arg_17_1, arg_17_2, arg_17_3, arg_17_4)
	var_0_12[arg_17_0.id] = {
		x = arg_17_1,
		y = arg_17_2,
		w = arg_17_3,
		h = arg_17_4
	}

	local var_17_0 = var_0_24(arg_17_0)
	local var_17_1 = var_0_5(arg_17_0.label)
	local var_17_2 = var_0_2.fonts.body

	if var_17_2:getWidth(var_17_1) > arg_17_3 - 16 then
		var_17_2 = var_0_2.fonts.small
	end

	var_17_0.font = var_17_2
	var_17_0.label = var_17_1
	var_17_0.marching = arg_17_0.alert and arg_17_0.alert() or nil

	var_0_21(var_17_0, arg_17_1, arg_17_2, arg_17_3, arg_17_4)

	if arg_17_0.marquee then
		var_0_22(arg_17_0, var_17_0, var_17_1, arg_17_1, arg_17_2, arg_17_3, arg_17_4)
	else
		var_0_4.draw(var_17_0, arg_17_1, arg_17_2, arg_17_3, arg_17_4, arg_17_0.seed)
	end

	local var_17_3 = arg_17_0.badge and (var_0_3[arg_17_0.badge] or 0) or 0

	if var_17_3 > 0 then
		var_0_23(var_17_3, arg_17_1, arg_17_2, arg_17_3)
	end
end

local function var_0_26(arg_18_0, arg_18_1, arg_18_2, arg_18_3, arg_18_4)
	local var_18_0 = var_0_9(arg_18_0.gate)

	var_0_12[arg_18_0.id] = var_18_0 and {
		x = arg_18_1,
		y = arg_18_2,
		w = arg_18_3,
		h = arg_18_4
	} or nil

	if var_18_0 and not var_0_13[arg_18_0.id] then
		var_0_13[arg_18_0.id] = var_0_4.newSpring()
	end

	if not var_18_0 then
		var_0_13[arg_18_0.id] = nil
	end

	var_0_20(arg_18_0, arg_18_1, arg_18_2, arg_18_3, arg_18_4, var_18_0)
end

local function var_0_27(arg_19_0, arg_19_1, arg_19_2, arg_19_3, arg_19_4, arg_19_5)
	var_0_12[arg_19_0.id] = nil
	var_0_13[arg_19_0.id] = nil

	var_0_16(arg_19_1, arg_19_2, arg_19_3, arg_19_4, arg_19_0.lockSeed or arg_19_0.seed, arg_19_5)
end

function var_0_6.draw()
	for iter_20_0, iter_20_1 in ipairs(var_0_10) do
		local var_20_0, var_20_1, var_20_2, var_20_3 = var_0_15(iter_20_1)

		if iter_20_1.notInDemo then
			var_0_27(iter_20_1, var_20_0, var_20_1, var_20_2, var_20_3, var_0_5(iter_20_1.notInDemo))
		elseif iter_20_1.book then
			var_0_26(iter_20_1, var_20_0, var_20_1, var_20_2, var_20_3)
		elseif var_0_9(iter_20_1.gate) then
			var_0_25(iter_20_1, var_20_0, var_20_1, var_20_2, var_20_3)
		else
			var_0_27(iter_20_1, var_20_0, var_20_1, var_20_2, var_20_3)
		end
	end

	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_6.update(arg_21_0, arg_21_1, arg_21_2, arg_21_3)
	local var_21_0 = false

	for iter_21_0, iter_21_1 in ipairs(var_0_10) do
		local var_21_1 = var_0_12[iter_21_1.id]
		local var_21_2 = var_0_13[iter_21_1.id]

		if var_21_1 and var_21_2 then
			local var_21_3 = arg_21_3 and var_0_4.hit(arg_21_1, arg_21_2, var_21_1.x, var_21_1.y, var_21_1.w, var_21_1.h)

			if iter_21_1.book then
				var_0_4.updateSpring(var_21_2, arg_21_0, var_21_3)
			else
				var_0_4.update(var_21_2, arg_21_0, var_21_3, false)
			end

			if var_21_3 then
				var_21_0 = true
			end
		end
	end

	return var_21_0
end

function var_0_6.hit(arg_22_0, arg_22_1)
	for iter_22_0, iter_22_1 in ipairs(var_0_10) do
		local var_22_0 = var_0_12[iter_22_1.id]

		if var_22_0 and var_0_4.hit(arg_22_0, arg_22_1, var_22_0.x, var_22_0.y, var_22_0.w, var_22_0.h) then
			return iter_22_1
		end
	end

	return nil
end

function var_0_6.targets(arg_23_0)
	for iter_23_0, iter_23_1 in ipairs(var_0_10) do
		local var_23_0 = var_0_12[iter_23_1.id]

		if var_23_0 then
			arg_23_0(iter_23_1.id .. "btn", var_23_0.x + var_23_0.w / 2, var_23_0.y + var_23_0.h / 2, var_23_0.w, var_23_0.h)
		end
	end
end

return var_0_6
