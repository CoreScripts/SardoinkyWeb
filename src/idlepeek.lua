local var_0_0 = require("shrimpface")
local var_0_1 = {}

var_0_1.IDLE = 180

local var_0_2 = 0.35
local var_0_3 = 220
local var_0_4 = 6
local var_0_5 = 0.6
local var_0_6 = 0.45
local var_0_7 = 4
local var_0_8 = 1.3
local var_0_9 = 0
local var_0_10 = 0
local var_0_11
local var_0_12
local var_0_13

local function var_0_14(arg_1_0)
	return arg_1_0 * arg_1_0 * (3 - 2 * arg_1_0)
end

local function var_0_15(arg_2_0)
	if var_0_11 == "sink" then
		var_0_11 = "unsink"
	elseif var_0_11 == "up" then
		var_0_11, var_0_13, var_0_12 = "drop", var_0_12, 0

		local var_2_0 = require("mrshrimp")

		var_2_0.slideBack()

		if arg_2_0 then
			var_0_10 = var_0_10 + 1

			var_2_0.idleTalk(var_0_10)
		end
	end
end

function var_0_1.poke()
	var_0_9 = 0

	var_0_15(true)
end

function var_0_1.reset()
	var_0_9, var_0_11, var_0_12, var_0_13 = 0
end

function var_0_1.hidesCorner()
	return var_0_11 == "up"
end

function var_0_1.busy()
	return var_0_11 ~= nil
end

function var_0_1.cornerDrop()
	if var_0_11 ~= "sink" and var_0_11 ~= "unsink" then
		return 0
	end

	local var_7_0 = var_0_12 / var_0_2

	return var_7_0 * var_7_0 * var_0_3
end

local function var_0_16()
	local var_8_0 = require("mrshrimp")

	if not var_8_0.available() or var_8_0.away then
		return false
	end

	if var_8_0.talking() or var_8_0.asideShowing() then
		return false
	end

	local var_8_1 = require("jumpscare")

	if var_8_1.active() or var_8_1.pending() then
		return false
	end

	if require("sarduun").showing() then
		return false
	end

	if require("net").started then
		return false
	end

	return not require("transition").isActive()
end

function var_0_1.update(arg_9_0)
	if love.mouse.isDown(1, 2, 3) then
		var_0_1.poke()
	end

	if not var_0_16() then
		var_0_9 = 0

		var_0_15(false)
	end

	if var_0_11 == "sink" then
		var_0_12 = var_0_12 + arg_9_0

		if var_0_12 >= var_0_2 then
			var_0_11, var_0_12 = "up", 0

			var_0_0.resetBlink()
		end
	elseif var_0_11 == "unsink" then
		var_0_12 = var_0_12 - arg_9_0

		if var_0_12 <= 0 then
			var_0_11, var_0_12 = nil
		end
	elseif var_0_11 == "up" then
		var_0_12 = var_0_12 + arg_9_0
	elseif var_0_11 == "drop" then
		var_0_12 = var_0_12 + arg_9_0

		if var_0_12 >= var_0_5 then
			var_0_11, var_0_12, var_0_13 = nil
		end
	elseif var_0_16() then
		var_0_9 = var_0_9 + arg_9_0

		if var_0_9 >= var_0_1.IDLE then
			var_0_11, var_0_12 = "sink", 0
		end
	end

	if var_0_11 == "up" or var_0_11 == "drop" then
		var_0_0.updateBlink(arg_9_0)
	end
end

function var_0_1.draw(arg_10_0, arg_10_1)
	if var_0_11 ~= "up" and var_0_11 ~= "drop" then
		return
	end

	local var_10_0, var_10_1, var_10_2, var_10_3, var_10_4, var_10_5 = require("jumpscare").layout(arg_10_0, arg_10_1)

	if not var_10_0 then
		return
	end

	local var_10_6 = var_0_11 == "up" and var_0_12 or var_0_13
	local var_10_7 = var_0_14(math.min(1, var_10_6 / var_0_4))
	local var_10_8 = var_10_5 + (arg_10_1 - var_10_5) * (1 - var_10_7) + math.sin(var_10_6 * var_0_8) * var_0_7 * var_10_7
	local var_10_9 = var_0_6 * var_10_7

	if var_0_11 == "drop" then
		local var_10_10 = var_0_12 / var_0_5

		var_10_8 = var_10_8 + var_10_10 * var_10_10 * var_10_10 * (arg_10_1 + var_10_3 * 0.2)
		var_10_9 = var_10_9 * (1 - var_10_10)
	end

	love.graphics.setColor(0, 0, 0, var_10_9)
	love.graphics.rectangle("fill", 0, 0, arg_10_0, arg_10_1)
	love.graphics.setColor(1, 1, 1, 1)
	var_0_0.drawFace(var_10_4, var_10_8, var_10_1)
end

return var_0_1
