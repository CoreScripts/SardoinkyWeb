local var_0_0 = {}
local var_0_1 = require("platform").isSteamDeck
local var_0_2 = var_0_1 and 196 or 16
local var_0_3 = 0.5
local var_0_4 = var_0_1 and "focus" or "mouse"
local var_0_5 = var_0_1 and "pad" or "mouse"
local var_0_6
local var_0_7 = 0
local var_0_8 = 0
local var_0_9 = false
local var_0_10 = false
local var_0_11

function var_0_0.mode()
	return var_0_4
end

function var_0_0.source()
	return var_0_5
end

function var_0_0.padActive()
	return var_0_5 == "pad"
end

function var_0_0.setMode(arg_4_0)
	if arg_4_0 == var_0_4 then
		return
	end

	var_0_4 = arg_4_0

	love.mouse.setVisible(arg_4_0 == "mouse")
end

local function var_0_12()
	var_0_5 = "mouse"

	var_0_0.setMode("mouse")
end

function var_0_0.setGamepad(arg_6_0)
	var_0_6 = arg_6_0
end

function var_0_0.dropGamepad(arg_7_0)
	if var_0_6 ~= arg_7_0 then
		return
	end

	var_0_6 = nil

	for iter_7_0, iter_7_1 in ipairs(love.joystick.getJoysticks()) do
		if iter_7_1:isGamepad() then
			var_0_6 = iter_7_1

			break
		end
	end
end

function var_0_0.gamepad()
	return var_0_6
end

function var_0_0.feedDelta(arg_9_0, arg_9_1)
	var_0_7 = var_0_7 + (arg_9_0 or 0)
	var_0_8 = var_0_8 + (arg_9_1 or 0)
end

function var_0_0.notifyMouseMove(arg_10_0, arg_10_1)
	var_0_0.feedDelta(arg_10_0, arg_10_1)

	if arg_10_0 * arg_10_0 + arg_10_1 * arg_10_1 > var_0_2 then
		var_0_12()
	end
end

function var_0_0.consumeMouseDelta()
	local var_11_0 = var_0_7
	local var_11_1 = var_0_8

	var_0_7, var_0_8 = 0, 0

	return var_11_0, var_11_1
end

function var_0_0.notifyMousePress()
	var_0_12()
end

function var_0_0.notifyFocus(arg_13_0)
	var_0_5 = arg_13_0 or "key"

	var_0_0.setMode("focus")
end

function var_0_0.setVirtualPrimary(arg_14_0)
	var_0_9 = arg_14_0
end

function var_0_0.isPrimaryDown()
	return love.mouse.isDown(1) or var_0_9
end

function var_0_0.setCursor(arg_16_0)
	if arg_16_0 == var_0_10 then
		return
	end

	var_0_10 = arg_16_0

	love.mouse.setCursor(arg_16_0)
end

function var_0_0.forgetCursor()
	var_0_10 = false
end

function var_0_0.cursorKind()
	local var_18_0 = require("resources").cursors

	if var_18_0 and var_0_10 == var_18_0.closed then
		return "closed"
	end

	if var_18_0 and var_0_10 == var_18_0.hand then
		return "hand"
	end

	return "arrow"
end

function var_0_0.setHoverCursor(arg_19_0, arg_19_1)
	if var_0_4 ~= "mouse" then
		return
	end

	local var_19_0 = require("resources").cursors

	if arg_19_1 then
		var_0_0.setCursor(var_19_0.closed)
	elseif arg_19_0 then
		var_0_0.setCursor(var_19_0.hand)
	else
		var_0_0.setCursor(var_19_0.arrow)
	end
end

function var_0_0.stickDeadzone()
	return var_0_3
end

function var_0_0.stickEdge(arg_21_0, arg_21_1)
	if math.abs(arg_21_1) >= var_0_3 and math.abs(arg_21_0 or 0) < var_0_3 then
		return arg_21_1 < 0 and -1 or 1
	end

	return 0
end

function var_0_0.notePadEvent(arg_22_0)
	var_0_11 = arg_22_0
end

function var_0_0.lastPadEvent()
	return var_0_11
end

return var_0_0
