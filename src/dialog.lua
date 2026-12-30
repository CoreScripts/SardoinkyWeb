local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("resources")
local var_0_3 = require("button")
local var_0_4 = require("floatingtext")
local var_0_5 = require("viewport")
local var_0_6 = require("input")
local var_0_7 = require("patternfill")
local var_0_8 = {}
local var_0_9 = 500
local var_0_10 = 300
local var_0_11 = 180
local var_0_12 = 46
local var_0_13 = 36
local var_0_14 = 84
local var_0_15 = 18
local var_0_16 = 24
local var_0_17 = 22
local var_0_18 = {
	a = -1,
	down = 1,
	right = 1,
	d = 1,
	w = -1,
	s = 1,
	up = -1,
	left = -1
}
local var_0_19 = {
	dpup = -1,
	dpdown = 1,
	dpright = 1,
	dpleft = -1
}
local var_0_20 = {}
local var_0_21

local function var_0_22()
	local var_1_0 = var_0_2.fonts.med

	if var_0_21.measuredWith ~= var_1_0 then
		local var_1_1, var_1_2 = var_1_0:getWrap(var_0_21.body, var_0_9 - var_0_13 * 2)
		local var_1_3 = #var_1_2 * var_1_0:getHeight() * var_1_0:getLineHeight()

		var_0_21.bodyH = var_1_3
		var_0_21.boxH = math.max(var_0_10, math.ceil(var_0_14 + var_1_3 + var_0_15 + var_0_12 + var_0_16))
		var_0_21.measuredWith = var_1_0
	end

	return var_0_21.boxH
end

local function var_0_23()
	local var_2_0, var_2_1 = var_0_5.dims()
	local var_2_2 = var_0_22()

	return var_2_0 / 2 - var_0_9 / 2, math.floor(var_2_1 / 2 - var_2_2 / 2), var_0_9, var_2_2
end

local function var_0_24(arg_3_0, arg_3_1)
	local var_3_0, var_3_1, var_3_2, var_3_3 = var_0_23()
	local var_3_4 = arg_3_1 * var_0_11 + (arg_3_1 - 1) * var_0_17
	local var_3_5 = var_3_0 + var_3_2 / 2 - var_3_4 / 2 + (arg_3_0 - 1) * (var_0_11 + var_0_17)
	local var_3_6 = var_3_1 + var_3_3 - var_0_12 - var_0_16

	return var_3_5, var_3_6, var_0_11, var_0_12
end

local function var_0_25(arg_4_0)
	local var_4_0 = #var_0_21.buttons

	var_0_21.focusIndex = (var_0_21.focusIndex - 1 + arg_4_0) % var_4_0 + 1
end

local function var_0_26()
	local var_5_0 = var_0_21.buttons[var_0_21.focusIndex]

	if var_5_0 then
		var_5_0.btn.action()
	end
end

function var_0_8.open(arg_6_0, arg_6_1, arg_6_2, arg_6_3)
	var_0_21 = {
		stickX = 0,
		time = 0,
		title = arg_6_0,
		body = arg_6_1,
		middle = arg_6_3 and arg_6_3.middle,
		buttons = {},
		focusIndex = #arg_6_2
	}

	local var_6_0 = var_0_21

	for iter_6_0, iter_6_1 in ipairs(arg_6_2) do
		local var_6_1 = iter_6_1.action
		local var_6_2 = var_0_3.new(iter_6_1.label, function()
			if var_6_1 then
				var_6_1()
			end

			if var_0_21 == var_6_0 then
				var_0_21 = nil
			end
		end)

		var_6_2.fill = iter_6_1.fill
		var_6_2.pattern = var_0_2.images.cashPattern

		table.insert(var_0_21.buttons, {
			pressed = false,
			btn = var_6_2
		})
	end
end

function var_0_8.close()
	var_0_21 = nil
end

function var_0_8.isOpen()
	return var_0_21 ~= nil
end

function var_0_8.update(arg_10_0)
	if not var_0_21 then
		return false, false
	end

	local var_10_0, var_10_1 = var_0_5.mouse()

	var_0_21.time = var_0_21.time + (arg_10_0 or 0)

	local var_10_2 = var_0_6.mode() == "focus"
	local var_10_3 = false

	for iter_10_0, iter_10_1 in ipairs(var_0_21.buttons) do
		local var_10_4, var_10_5, var_10_6, var_10_7 = var_0_24(iter_10_0, #var_0_21.buttons)
		local var_10_8

		if var_10_2 then
			var_10_8 = var_0_21.focusIndex == iter_10_0
		else
			var_10_8 = var_0_3.hit(var_10_0, var_10_1, var_10_4, var_10_5, var_10_6, var_10_7)
		end

		var_0_3.update(iter_10_1.btn, arg_10_0, var_10_8, iter_10_1.pressed)

		if var_10_8 then
			var_10_3 = true
		end
	end

	return true, var_10_3
end

function var_0_8.draw()
	if not var_0_21 then
		return
	end

	local var_11_0 = require("i18n").t

	require("glyphs").setHints({
		{
			"a",
			var_11_0("hint.select")
		},
		{
			"b",
			var_11_0("panel.close")
		}
	})

	local var_11_1, var_11_2 = var_0_5.dims()

	love.graphics.setColor(0, 0, 0, 0.55)
	love.graphics.rectangle("fill", 0, 0, var_11_1, var_11_2)

	local var_11_3, var_11_4, var_11_5, var_11_6 = var_0_23()

	var_0_0.setColor(var_0_0.INK_FILL)
	love.graphics.rectangle("fill", var_11_3, var_11_4, var_11_5, var_11_6)
	var_0_7.draw(var_0_2.images.cashPattern, var_0_20, "box", var_11_3 + 8, var_11_4 + 8, var_11_5 - 16, var_11_6 - 16, 0.4)
	math.randomseed(751)
	var_0_0.setInk(0.85)
	love.graphics.setLineWidth(2.4)
	var_0_1.sketchRect(var_11_3, var_11_4, var_11_5, var_11_6, 0.5, 2)
	love.graphics.setLineWidth(1.6)

	local var_11_7 = var_0_2.fonts.big
	local var_11_8 = var_11_7:getWidth(var_0_21.title)

	var_0_4.draw(var_0_21.title, var_11_7, var_11_3 + var_11_5 / 2 - var_11_8 / 2, var_11_4 + 44, var_0_0.INK, 1, 0, var_0_21.time)
	love.graphics.setFont(var_0_2.fonts.med)
	var_0_0.setInk(0.9)

	local var_11_9 = var_11_4 + var_0_14

	if var_0_21.middle then
		local var_11_10 = var_11_6 - var_0_14 - var_0_15 - var_0_12 - var_0_16

		var_11_9 = var_11_9 + math.floor((var_11_10 - var_0_21.bodyH) / 2)
	end

	love.graphics.printf(var_0_21.body, var_11_3 + var_0_13, var_11_9, var_11_5 - var_0_13 * 2, "center")

	for iter_11_0, iter_11_1 in ipairs(var_0_21.buttons) do
		local var_11_11, var_11_12, var_11_13, var_11_14 = var_0_24(iter_11_0, #var_0_21.buttons)

		var_0_3.draw(iter_11_1.btn, var_11_11, var_11_12, var_11_13, var_11_14, 137 + iter_11_0 * 104)
	end
end

function var_0_8.mousepressed(arg_12_0, arg_12_1, arg_12_2)
	if not var_0_21 then
		return false
	end

	if arg_12_2 ~= 1 then
		return true
	end

	for iter_12_0, iter_12_1 in ipairs(var_0_21.buttons) do
		local var_12_0, var_12_1, var_12_2, var_12_3 = var_0_24(iter_12_0, #var_0_21.buttons)

		if var_0_3.hit(arg_12_0, arg_12_1, var_12_0, var_12_1, var_12_2, var_12_3) then
			iter_12_1.pressed = true

			break
		end
	end

	return true
end

function var_0_8.mousereleased(arg_13_0, arg_13_1, arg_13_2)
	if not var_0_21 then
		return false
	end

	if arg_13_2 ~= 1 then
		return true
	end

	local var_13_0 = var_0_21

	for iter_13_0, iter_13_1 in ipairs(var_13_0.buttons) do
		if iter_13_1.pressed then
			local var_13_1, var_13_2, var_13_3, var_13_4 = var_0_24(iter_13_0, #var_13_0.buttons)
			local var_13_5 = var_0_3.hit(arg_13_0, arg_13_1, var_13_1, var_13_2, var_13_3, var_13_4) or iter_13_1.btn.hover

			iter_13_1.pressed = false

			if var_13_5 then
				iter_13_1.btn.action()
			end

			break
		end
	end

	return true
end

function var_0_8.keypressed(arg_14_0)
	if not var_0_21 then
		return false
	end

	if arg_14_0 == "escape" then
		var_0_21 = nil
	elseif var_0_18[arg_14_0] then
		var_0_6.notifyFocus()
		var_0_25(var_0_18[arg_14_0])
	elseif arg_14_0 == "return" or arg_14_0 == "kpenter" or arg_14_0 == "space" then
		var_0_6.notifyFocus()
		var_0_26()
	end

	return true
end

function var_0_8.gamepadpressed(arg_15_0, arg_15_1)
	if not var_0_21 then
		return false
	end

	if var_0_19[arg_15_1] then
		var_0_25(var_0_19[arg_15_1])
	elseif arg_15_1 == "a" then
		var_0_26()
	elseif arg_15_1 == "b" then
		var_0_21 = nil
	end

	return true
end

function var_0_8.gamepadaxis(arg_16_0, arg_16_1, arg_16_2)
	if not var_0_21 then
		return false
	end

	if arg_16_1 ~= "leftx" then
		return true
	end

	local var_16_0 = var_0_6.stickEdge(var_0_21.stickX, arg_16_2)

	var_0_21.stickX = arg_16_2

	if var_16_0 ~= 0 then
		var_0_25(var_16_0)
	end

	return true
end

return var_0_8
