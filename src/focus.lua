local var_0_0 = require("input")
local var_0_1 = require("viewport")
local var_0_2 = {}

var_0_2.__index = var_0_2

local var_0_3 = {
	["return"] = "ok",
	space = "ok",
	kpenter = "ok",
	right = "right",
	w = "up",
	a = "left",
	down = "down",
	d = "right",
	s = "down",
	up = "up",
	left = "left"
}
local var_0_4 = {
	a = "ok",
	dpdown = "down",
	dpup = "up",
	dpright = "right",
	dpleft = "left"
}

function var_0_2.new()
	return setmetatable({
		stickY = 0,
		stickX = 0,
		focusSyncedThisRun = false,
		focusIndex = 1,
		items = {}
	}, var_0_2)
end

function var_0_2.setItems(arg_2_0, arg_2_1, arg_2_2)
	arg_2_0.items = arg_2_1
	arg_2_0.focusIndex = math.max(1, math.min(#arg_2_1, arg_2_2 or arg_2_0.focusIndex))
	arg_2_0.lastMouseHover = nil
	arg_2_0.focusSyncedThisRun = false
end

local function var_0_5(arg_3_0)
	local var_3_0, var_3_1 = var_0_1.mouse()

	for iter_3_0, iter_3_1 in ipairs(arg_3_0) do
		if iter_3_1.isHit and iter_3_1.isHit(var_3_0, var_3_1) then
			return iter_3_0
		end
	end

	return nil
end

function var_0_2.update(arg_4_0)
	if var_0_0.mode() == "mouse" then
		arg_4_0.focusSyncedThisRun = false
		arg_4_0.lastMouseHover = var_0_5(arg_4_0.items)
	end

	arg_4_0:syncFromMouseIfNeeded()
end

function var_0_2.syncFromMouseIfNeeded(arg_5_0)
	if var_0_0.mode() ~= "focus" then
		return
	end

	if arg_5_0.focusSyncedThisRun then
		return
	end

	if arg_5_0.lastMouseHover then
		arg_5_0.focusIndex = arg_5_0.lastMouseHover
	end

	arg_5_0.focusSyncedThisRun = true
end

function var_0_2.hoveredIndex(arg_6_0)
	if var_0_0.mode() == "focus" then
		return arg_6_0.focusIndex
	end

	return arg_6_0.lastMouseHover
end

function var_0_2.isHovered(arg_7_0, arg_7_1)
	return arg_7_0:hoveredIndex() == arg_7_1
end

function var_0_2.nav(arg_8_0, arg_8_1)
	arg_8_0:syncFromMouseIfNeeded()

	local var_8_0 = #arg_8_0.items

	if var_8_0 == 0 then
		return
	end

	arg_8_0.focusIndex = (arg_8_0.focusIndex - 1 + arg_8_1) % var_8_0 + 1
end

function var_0_2.focusTo(arg_9_0, arg_9_1)
	arg_9_0:syncFromMouseIfNeeded()

	if arg_9_0.items[arg_9_1] then
		arg_9_0.focusIndex = arg_9_1
	end
end

function var_0_2.fire(arg_10_0)
	arg_10_0:syncFromMouseIfNeeded()

	local var_10_0 = arg_10_0.items[arg_10_0.focusIndex]

	if var_10_0 and var_10_0.action then
		var_10_0.action()
	end
end

function var_0_2.adjust(arg_11_0, arg_11_1)
	arg_11_0:syncFromMouseIfNeeded()

	local var_11_0 = arg_11_0.items[arg_11_0.focusIndex]

	if var_11_0 and var_11_0.adjust then
		var_11_0.adjust(arg_11_1)
	end
end

local function var_0_6(arg_12_0, arg_12_1)
	if arg_12_1 == "up" then
		arg_12_0:nav(-1)
	elseif arg_12_1 == "down" then
		arg_12_0:nav(1)
	elseif arg_12_1 == "left" then
		arg_12_0:adjust(-1)
	elseif arg_12_1 == "right" then
		arg_12_0:adjust(1)
	elseif arg_12_1 == "ok" then
		arg_12_0:fire()
	end
end

function var_0_2.keypressed(arg_13_0, arg_13_1)
	local var_13_0 = var_0_3[arg_13_1]

	if not var_13_0 then
		return false
	end

	var_0_0.notifyFocus()
	var_0_6(arg_13_0, var_13_0)

	return true
end

function var_0_2.gamepadpressed(arg_14_0, arg_14_1, arg_14_2)
	local var_14_0 = var_0_4[arg_14_2]

	if not var_14_0 then
		return false
	end

	var_0_6(arg_14_0, var_14_0)

	return true
end

function var_0_2.gamepadaxis(arg_15_0, arg_15_1, arg_15_2, arg_15_3)
	if arg_15_2 == "lefty" then
		local var_15_0 = var_0_0.stickEdge(arg_15_0.stickY, arg_15_3)

		arg_15_0.stickY = arg_15_3

		if var_15_0 ~= 0 then
			arg_15_0:nav(var_15_0)

			return true
		end
	elseif arg_15_2 == "leftx" then
		local var_15_1 = var_0_0.stickEdge(arg_15_0.stickX, arg_15_3)

		arg_15_0.stickX = arg_15_3

		if var_15_1 ~= 0 then
			arg_15_0:adjust(var_15_1)

			return true
		end
	end

	return false
end

return var_0_2
