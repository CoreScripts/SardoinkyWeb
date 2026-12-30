local var_0_0 = require("resources")
local var_0_1 = require("shrimpface")
local var_0_2 = {}

var_0_2.DELAY = 0

local var_0_3 = 0.97
local var_0_4 = 0.6

var_0_2.DURATION = var_0_3 + var_0_4

local var_0_5 = 6
local var_0_6 = 0.45
local var_0_7 = 0.55
local var_0_8 = 0.45
local var_0_9 = {
	{
		"sweetSpot",
		1,
		0.85
	}
}
local var_0_10
local var_0_11

local function var_0_12()
	for iter_1_0, iter_1_1 in ipairs(var_0_9) do
		local var_1_0 = var_0_0.sounds[iter_1_1[1]]

		if var_1_0 and iter_1_1[4] then
			var_1_0 = var_1_0[iter_1_1[4]]
		end

		var_0_0.playVoice(var_1_0, iter_1_1[3], iter_1_1[2])
	end
end

function var_0_2.start()
	var_0_10 = 0

	var_0_1.resetBlink(var_0_8)
	var_0_12()
end

function var_0_2.dueAt()
	local var_3_0 = require("state")

	if var_3_0.shrimpScared then
		return false
	end

	return (var_3_0.lifetimeEarned or 0) >= var_3_0.levelThreshold(1)
end

function var_0_2.holdsLevel()
	return var_0_11 ~= nil or var_0_10 ~= nil
end

function var_0_2.noteSale()
	if not var_0_11 and var_0_2.dueAt() then
		var_0_11 = var_0_2.DELAY
	end
end

function var_0_2.pending()
	return var_0_11 ~= nil
end

function var_0_2.tickDue(arg_7_0, arg_7_1)
	if not var_0_11 then
		return false
	end

	var_0_11 = math.max(0, var_0_11 - arg_7_0)

	if var_0_11 > 0 or not arg_7_1 then
		return false
	end

	var_0_11 = nil

	return var_0_2.dueAt()
end

function var_0_2.fire()
	require("state").shrimpScared = true

	require("save").markDirty()
	var_0_2.start()

	return var_0_2.DURATION
end

function var_0_2.active()
	return var_0_10 ~= nil
end

function var_0_2.shrimpActive()
	return var_0_10 ~= nil
end

function var_0_2.covering()
	return var_0_10 ~= nil and var_0_10 < var_0_3
end

function var_0_2.stop()
	var_0_10 = nil
end

function var_0_2.update(arg_13_0)
	if not var_0_10 then
		return
	end

	var_0_10 = var_0_10 + arg_13_0

	var_0_1.updateBlink(arg_13_0)

	if var_0_10 >= var_0_2.DURATION then
		var_0_10 = nil
	end
end

function var_0_2.layout(arg_14_0, arg_14_1)
	local var_14_0 = var_0_0.images.shrimpBody

	if not var_14_0 then
		return nil
	end

	local var_14_1, var_14_2 = var_14_0:getDimensions()
	local var_14_3 = math.max(arg_14_0 * 1.25 / var_14_1, arg_14_1 * 1.3 / var_14_2)
	local var_14_4 = var_14_1 * var_14_3
	local var_14_5 = var_14_2 * var_14_3

	return var_14_0, var_14_3, var_14_4, var_14_5, (arg_14_0 - var_14_4) / 2, arg_14_1 + var_14_5 * 0.1 - var_14_5
end

function var_0_2.draw(arg_15_0, arg_15_1)
	if not var_0_10 then
		return
	end

	local var_15_0, var_15_1, var_15_2, var_15_3, var_15_4, var_15_5 = var_0_2.layout(arg_15_0, arg_15_1)

	if not var_15_0 then
		return
	end

	local var_15_6 = 1
	local var_15_7 = 0
	local var_15_8 = 0
	local var_15_9 = var_0_7

	if var_0_10 < var_0_3 then
		local var_15_10 = var_0_10 / var_0_3

		var_15_7 = var_0_5 * (1 - var_15_10)^2 + 1
		var_15_6 = 1 + 0.01 * math.sin(var_0_10 * 18)
	else
		local var_15_11 = (var_0_10 - var_0_3) / var_0_4

		var_15_8 = var_15_11 * var_15_11 * var_15_11 * (arg_15_1 + var_15_3 * 0.2)
		var_15_9 = var_0_7 * (1 - var_15_11)
	end

	local var_15_12 = math.sin(var_0_10 * 71) * var_15_7
	local var_15_13 = math.cos(var_0_10 * 83) * var_15_7 * 0.6

	love.graphics.setColor(0, 0, 0, var_15_9)
	love.graphics.rectangle("fill", 0, 0, arg_15_0, arg_15_1)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.push()
	love.graphics.translate(var_15_4 + var_15_2 / 2 + var_15_12, var_15_5 + var_15_3 + var_15_13 + var_15_8)
	love.graphics.scale(var_15_6, var_15_6)
	var_0_1.drawFace(-var_15_2 / 2, -var_15_3, var_15_1)
	love.graphics.pop()

	if var_0_10 < 0.2 and require("prefs").get("popFlash") then
		love.graphics.setColor(1, 1, 1, var_0_6 * (1 - var_0_10 / 0.2))
		love.graphics.rectangle("fill", 0, 0, arg_15_0, arg_15_1)
	end

	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_2
