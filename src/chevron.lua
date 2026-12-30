local var_0_0 = require("util")
local var_0_1 = require("input")
local var_0_2 = {}
local var_0_3 = {
	left = {
		-1,
		0
	},
	right = {
		1,
		0
	},
	up = {
		0,
		-1
	},
	down = {
		0,
		1
	}
}
local var_0_4 = {
	dpup = "up",
	dpdown = "down",
	dpright = "right",
	dpleft = "left"
}
local var_0_5 = {}
local var_0_6 = 0
local var_0_7
local var_0_8
local var_0_9
local var_0_10
local var_0_11
local var_0_12 = 0
local var_0_13 = 0
local var_0_14 = 0

local function var_0_15(arg_1_0)
	var_0_7, var_0_8, var_0_9, var_0_10 = arg_1_0.id, arg_1_0.x, arg_1_0.y, arg_1_0.group
end

function var_0_2.setTargets(arg_2_0)
	var_0_5 = arg_2_0 or {}
	var_0_6 = 2

	if var_0_11 then
		for iter_2_0, iter_2_1 in ipairs(var_0_5) do
			if iter_2_1.id == var_0_11 then
				var_0_15(iter_2_1)

				var_0_11 = nil

				break
			end
		end

		var_0_12 = var_0_12 - 1

		if var_0_12 <= 0 then
			var_0_11 = nil
		end
	end
end

function var_0_2.select(arg_3_0)
	for iter_3_0, iter_3_1 in ipairs(var_0_5) do
		if iter_3_1.id == arg_3_0 then
			var_0_15(iter_3_1)

			var_0_11 = nil

			return
		end
	end

	var_0_11, var_0_12 = arg_3_0, 3
end

local function var_0_16(arg_4_0)
	local var_4_0
	local var_4_1

	for iter_4_0, iter_4_1 in ipairs(var_0_5) do
		if arg_4_0(iter_4_1) then
			local var_4_2 = var_0_8 and (iter_4_1.x - var_0_8)^2 + (iter_4_1.y - var_0_9)^2 or 0

			if not var_4_0 or var_4_2 < var_4_1 then
				var_4_0, var_4_1 = iter_4_1, var_4_2
			end
		end
	end

	return var_4_0
end

local function var_0_17(arg_5_0)
	return var_0_16(function(arg_6_0)
		return arg_6_0.group == arg_5_0
	end)
end

function var_0_2.selectNearest(arg_7_0)
	local var_7_0 = var_0_17(arg_7_0)

	if not var_7_0 then
		return false
	end

	var_0_15(var_7_0)

	var_0_11 = nil

	return true
end

function var_0_2.active()
	return var_0_6 > 0 and #var_0_5 > 0 and var_0_1.mode() == "focus"
end

local function var_0_18()
	if #var_0_5 == 0 then
		return nil
	end

	for iter_9_0, iter_9_1 in ipairs(var_0_5) do
		if iter_9_1.id == var_0_7 then
			return iter_9_1
		end
	end

	local var_9_0 = var_0_17(var_0_10) or var_0_16(function()
		return true
	end)

	var_0_7 = var_9_0.id

	return var_9_0
end

function var_0_2.current()
	if not var_0_2.active() then
		return nil
	end

	local var_11_0 = var_0_18()

	if var_11_0 then
		var_0_8, var_0_9, var_0_10 = var_11_0.x, var_11_0.y, var_11_0.group
	end

	return var_11_0
end

function var_0_2.pos()
	local var_12_0 = var_0_2.current()

	if var_12_0 then
		return var_12_0.x, var_12_0.y
	end

	return var_0_8 or 0, var_0_9 or 0
end

function var_0_2.currentId()
	local var_13_0 = var_0_2.current()

	return var_13_0 and var_13_0.id or nil
end

function var_0_2.nav(arg_14_0)
	local var_14_0 = var_0_2.current()

	if not var_14_0 then
		return
	end

	local var_14_1 = var_0_3[arg_14_0] or var_0_3.down
	local var_14_2 = var_14_1[1]
	local var_14_3 = var_14_1[2]
	local var_14_4
	local var_14_5

	for iter_14_0, iter_14_1 in ipairs(var_0_5) do
		if iter_14_1.id ~= var_14_0.id and iter_14_1.group == var_14_0.group then
			local var_14_6 = iter_14_1.x - var_14_0.x
			local var_14_7 = iter_14_1.y - var_14_0.y
			local var_14_8 = var_14_6 * var_14_2 + var_14_7 * var_14_3

			if var_14_8 > 8 then
				local var_14_9 = var_14_8 + (math.abs(var_14_6 * var_14_3) + math.abs(var_14_7 * var_14_2)) * 2.2

				if not var_14_5 or var_14_9 < var_14_5 then
					var_14_4, var_14_5 = iter_14_1, var_14_9
				end
			end
		end
	end

	if var_14_4 then
		var_0_15(var_14_4)
	end
end

function var_0_2.gamepadpressed(arg_15_0)
	if not var_0_2.active() then
		return false
	end

	local var_15_0 = var_0_4[arg_15_0]

	if not var_15_0 then
		return false
	end

	var_0_2.nav(var_15_0)

	return true
end

function var_0_2.gamepadaxis(arg_16_0, arg_16_1)
	if arg_16_0 == "leftx" then
		local var_16_0 = var_0_1.stickEdge(var_0_13, arg_16_1)

		var_0_13 = arg_16_1

		if var_0_2.active() and var_16_0 ~= 0 then
			var_0_2.nav(var_16_0 < 0 and "left" or "right")

			return true
		end
	elseif arg_16_0 == "lefty" then
		local var_16_1 = var_0_1.stickEdge(var_0_14, arg_16_1)

		var_0_14 = arg_16_1

		if var_0_2.active() and var_16_1 ~= 0 then
			var_0_2.nav(var_16_1 < 0 and "up" or "down")

			return true
		end
	end

	return false
end

function var_0_2.keypressed(arg_17_0)
	if var_0_3[arg_17_0] then
		var_0_1.notifyFocus()

		if var_0_6 > 0 and #var_0_5 > 0 then
			var_0_2.nav(arg_17_0)
		end

		return true
	end

	if (arg_17_0 == "return" or arg_17_0 == "kpenter" or arg_17_0 == "space") and var_0_2.active() then
		local var_17_0, var_17_1 = var_0_2.pos()

		require("pointer").press(var_17_0, var_17_1, "key")

		return true
	end

	return false
end

function var_0_2.keyreleased(arg_18_0)
	if arg_18_0 == "return" or arg_18_0 == "kpenter" or arg_18_0 == "space" then
		require("pointer").release("key")
	end
end

local function var_0_19(arg_19_0, arg_19_1)
	local var_19_0 = 12
	local var_19_1 = 14

	if arg_19_0.side == "left" then
		local var_19_2 = arg_19_0.x - (arg_19_0.w or 44) / 2 - 2 + arg_19_1

		return var_19_2 - var_19_1, arg_19_0.y - var_19_0, var_19_2 - var_19_1, arg_19_0.y + var_19_0, var_19_2, arg_19_0.y
	end

	local var_19_3 = arg_19_0.y - (arg_19_0.h or 44) / 2 - 10 + arg_19_1

	return arg_19_0.x - var_19_0, var_19_3 - var_19_1, arg_19_0.x + var_19_0, var_19_3 - var_19_1, arg_19_0.x, var_19_3
end

function var_0_2.draw()
	if var_0_6 > 0 then
		var_0_6 = var_0_6 - 1
	end

	local var_20_0 = var_0_2.current()

	if not var_20_0 then
		return
	end

	if var_20_0.marker == false then
		return
	end

	local var_20_1 = math.sin(love.timer.getTime() * 5.2) * 3
	local var_20_2, var_20_3, var_20_4, var_20_5, var_20_6, var_20_7 = var_0_19(var_20_0, var_20_1)

	love.graphics.setColor(0, 0, 0, 0.35)
	love.graphics.polygon("fill", var_20_2 + 2, var_20_3 + 3, var_20_4 + 2, var_20_5 + 3, var_20_6 + 2, var_20_7 + 3)
	love.graphics.setColor(var_0_0.GOLD[1], var_0_0.GOLD[2], var_0_0.GOLD[3], 1)
	love.graphics.polygon("fill", var_20_2, var_20_3, var_20_4, var_20_5, var_20_6, var_20_7)
	love.graphics.setColor(0.1, 0.13, 0.19, 1)
	love.graphics.setLineWidth(1.6)
	love.graphics.polygon("line", var_20_2, var_20_3, var_20_4, var_20_5, var_20_6, var_20_7)
	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_2
