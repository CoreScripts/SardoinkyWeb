local var_0_0 = require("viewport")
local var_0_1 = require("input")
local var_0_2 = {}
local var_0_3 = 512
local var_0_4 = 320
local var_0_5 = false
local var_0_6
local var_0_7 = "arrow"
local var_0_8 = false
local var_0_9
local var_0_10
local var_0_11

local function var_0_12()
	var_0_11 = var_0_11 or require("scenes")

	return var_0_11
end

function var_0_2.active()
	return var_0_1.mode() == "focus" and var_0_12().pointerScene()
end

var_0_0.setPointerOverride(function()
	if var_0_2.active() then
		return var_0_3, var_0_4
	end

	return nil
end)

function var_0_2.pos()
	return var_0_3, var_0_4
end

function var_0_2.setPos(arg_5_0, arg_5_1)
	var_0_3, var_0_4 = arg_5_0, arg_5_1
end

function var_0_2.setSprite(arg_6_0)
	var_0_7 = arg_6_0
end

function var_0_2.isDown()
	return var_0_5
end

function var_0_2.isSynthetic()
	return var_0_8
end

function var_0_2.update(arg_9_0)
	if var_0_2.active() then
		local var_9_0 = require("chevron")

		if var_9_0.active() then
			var_0_3, var_0_4 = var_9_0.pos()
		end
	elseif var_0_1.mode() == "mouse" then
		var_0_3, var_0_4 = var_0_0.mouse()
	end
end

function var_0_2.press(arg_10_0, arg_10_1, arg_10_2)
	if arg_10_0 then
		var_0_3, var_0_4 = arg_10_0, arg_10_1
	end

	if var_0_5 then
		return
	end

	var_0_5, var_0_6 = true, arg_10_2 or "a"

	var_0_1.setVirtualPrimary(true)

	var_0_8 = true

	var_0_12().mousepressed(var_0_3, var_0_4, 1)

	var_0_8 = false
end

function var_0_2.release(arg_11_0)
	if not var_0_5 then
		return
	end

	if arg_11_0 and var_0_6 and arg_11_0 ~= var_0_6 then
		return
	end

	var_0_5 = false

	var_0_1.setVirtualPrimary(false)

	var_0_8 = true

	var_0_12().mousereleased(var_0_3, var_0_4, 1)

	var_0_8 = false
end

function var_0_2.flush()
	var_0_2.release(nil)
end

function var_0_2.buttonpressed(arg_13_0)
	if arg_13_0 ~= "a" and arg_13_0 ~= "rt" then
		return false
	end

	if var_0_12().justSwitched() then
		return false
	end

	local var_13_0 = require("chevron")

	if var_13_0.active() then
		local var_13_1, var_13_2 = var_13_0.pos()

		var_0_2.press(var_13_1, var_13_2, arg_13_0)

		return true
	end

	if not var_0_2.active() then
		return false
	end

	var_0_2.press(nil, nil, arg_13_0)

	return true
end

function var_0_2.buttonreleased(arg_14_0)
	var_0_2.release(arg_14_0)
end

local function var_0_13()
	var_0_9 = {
		arrow = love.graphics.newImage("assets/sprites/ui/pointer_a.png"),
		hand = love.graphics.newImage("assets/sprites/ui/hand_thin_small_open.png"),
		closed = love.graphics.newImage("assets/sprites/ui/hand_thin_small_closed.png")
	}
	var_0_10 = {
		arrow = {
			19,
			12
		},
		hand = {
			32,
			32
		},
		closed = {
			31,
			31
		}
	}
end

function var_0_2.draw()
	if not var_0_2.active() or not var_0_7 then
		return
	end

	if not var_0_1.padActive() then
		return
	end

	if require("chevron").active() then
		return
	end

	if not var_0_9 then
		var_0_13()
	end

	local var_16_0 = var_0_9[var_0_7] or var_0_9.arrow
	local var_16_1 = var_0_10[var_0_7] or var_0_10.arrow

	love.graphics.setColor(0, 0, 0, 0.35)
	love.graphics.draw(var_16_0, var_0_3 - var_16_1[1] + 2, var_0_4 - var_16_1[2] + 3)
	require("resources").setCursorTintColor()
	love.graphics.draw(var_16_0, var_0_3 - var_16_1[1], var_0_4 - var_16_1[2])
end

return var_0_2
