local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("sketch")
local var_0_3 = require("tin")
local var_0_4 = {}
local var_0_5 = 280
local var_0_6 = 22
local var_0_7 = 150
local var_0_8 = 30
local var_0_9 = 900
local var_0_10
local var_0_11 = {}
local var_0_12 = 0

function var_0_4.bind(arg_1_0)
	var_0_10 = arg_1_0
end

function var_0_4.rect()
	local var_2_0 = var_0_10.dims()
	local var_2_1 = var_0_10.getTin()

	return var_2_0 / 2 - var_0_5 / 2, var_2_1.y + var_2_1.h / 2 + 40, var_0_5, var_0_6
end

function var_0_4.rectAt(arg_3_0, arg_3_1)
	return arg_3_0 - var_0_5 / 2, arg_3_1, var_0_5, var_0_6
end

local function var_0_13(arg_4_0, arg_4_1, arg_4_2)
	return arg_4_1 + 3 + (arg_4_2 - 6) * var_0_0.clamp(arg_4_0.barFill or 1, 0, 1)
end

var_0_4.frontX = var_0_13

function var_0_4.front()
	local var_5_0, var_5_1, var_5_2 = var_0_4.rect()

	return var_0_13(var_0_10.getKey(), var_5_0, var_5_2), var_5_1
end

function var_0_4.spawnDamage(arg_6_0, arg_6_1)
	local var_6_0, var_6_1 = var_0_4.front()

	var_0_10.spawnDamageNumber(var_6_0, var_6_1, math.floor((arg_6_0 or 1) + 0.5), arg_6_1 and true or false)
end

local function var_0_14(arg_7_0, arg_7_1, arg_7_2, arg_7_3)
	local var_7_0 = arg_7_0.cogSpin or 0
	local var_7_1 = var_0_8 / var_0_7
	local var_7_2 = var_0_1.images.canOpenerCogLeft
	local var_7_3 = var_0_1.images.canOpenerCogRight

	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_7_2, arg_7_1, arg_7_2 - 2, var_7_0, var_7_1, var_7_1, var_7_2:getWidth() / 2, var_7_2:getHeight() / 2)
	love.graphics.draw(var_7_3, arg_7_1, arg_7_2 + arg_7_3 + 2, -var_7_0 * 1.3, var_7_1, var_7_1, var_7_3:getWidth() / 2, var_7_3:getHeight() / 2)
end

local function var_0_15()
	for iter_8_0, iter_8_1 in ipairs(var_0_11) do
		var_0_0.setColor(iter_8_1.color, var_0_0.clamp(iter_8_1.life / iter_8_1.maxLife * 1.5, 0, 1))
		love.graphics.push()
		love.graphics.translate(iter_8_1.x, iter_8_1.y)
		love.graphics.rotate(iter_8_1.rot)
		love.graphics.rectangle("fill", -2.5, -1.5, 5, 3)
		love.graphics.pop()
	end
end

local function var_0_16(arg_9_0, arg_9_1, arg_9_2, arg_9_3, arg_9_4, arg_9_5)
	local var_9_0 = arg_9_0.critBands

	if not var_9_0 then
		return
	end

	for iter_9_0 = #var_9_0, 1, -1 do
		local var_9_1 = var_9_0[iter_9_0]
		local var_9_2 = math.min(var_9_1.hi, arg_9_5)

		if var_9_2 <= var_9_1.lo + 0.0005 then
			table.remove(var_9_0, iter_9_0)
		else
			local var_9_3 = math.max(var_9_1.lo, 0)

			var_0_0.setColor(var_0_0.GOLD, 0.95)
			love.graphics.rectangle("fill", arg_9_1 + 3 + (arg_9_3 - 6) * var_9_3, arg_9_2 + 3, (arg_9_3 - 6) * (var_9_2 - var_9_3), arg_9_4 - 6)
		end
	end
end

local function var_0_17(arg_10_0, arg_10_1, arg_10_2, arg_10_3, arg_10_4, arg_10_5, arg_10_6)
	if arg_10_5 <= 0.001 then
		return
	end

	local var_10_0 = (arg_10_3 - 6) * arg_10_5

	var_0_0.setColor(arg_10_0 and arg_10_0.barColor or var_0_0.GOOD, 0.97)
	love.graphics.rectangle("fill", arg_10_1 + 3, arg_10_2 + 3, var_10_0, arg_10_4 - 6)

	if arg_10_6 > 0.01 then
		love.graphics.setColor(1, 1, 1, arg_10_6 * 0.3)
		love.graphics.rectangle("fill", arg_10_1 + 3, arg_10_2 + 3, var_10_0, arg_10_4 - 6)
	end

	local var_10_1 = math.min(5, var_10_0)

	love.graphics.setColor(1, 1, 1, 0.45 + arg_10_6 * 0.5)
	love.graphics.rectangle("fill", arg_10_1 + 3 + var_10_0 - var_10_1, arg_10_2 + 3, var_10_1, arg_10_4 - 6)
end

local function var_0_18(arg_11_0, arg_11_1, arg_11_2, arg_11_3, arg_11_4, arg_11_5, arg_11_6)
	local var_11_0 = var_0_0.clamp(arg_11_0.barFill or 1, 0, 1)
	local var_11_1 = var_0_0.clamp(arg_11_0.barChunk or 1, 0, 1)
	local var_11_2 = var_0_0.clamp(arg_11_0.barPop or 0, 0, 1.4)
	local var_11_3 = arg_11_2 + arg_11_4 / 2
	local var_11_4 = arg_11_3 + arg_11_5 / 2
	local var_11_5 = math.sin(love.timer.getTime() * 90) * var_11_2 * 3

	love.graphics.push()
	love.graphics.translate(var_11_3 + var_11_5, var_11_4)
	love.graphics.scale(1 + var_11_2 * 0.04, 1 + var_11_2 * 0.28)
	love.graphics.translate(-var_11_3, -var_11_4)
	var_0_0.setColor(var_0_0.INK_FILL, 0.92)
	love.graphics.rectangle("fill", arg_11_2, arg_11_3, arg_11_4, arg_11_5)

	if var_11_1 > 0.001 then
		love.graphics.setColor(1, 1, 1, 0.9)
		love.graphics.rectangle("fill", arg_11_2 + 3, arg_11_3 + 3, (arg_11_4 - 6) * var_11_1, arg_11_5 - 6)
	end

	var_0_16(arg_11_0, arg_11_2, arg_11_3, arg_11_4, arg_11_5, var_11_1)
	var_0_17(arg_11_1, arg_11_2, arg_11_3, arg_11_4, arg_11_5, var_11_0, var_11_2)
	math.randomseed(909)
	var_0_0.setInk(0.7)
	love.graphics.setLineWidth(2)
	var_0_2.sketchRect(arg_11_2, arg_11_3, arg_11_4, arg_11_5, 0.5, 2)
	love.graphics.setLineWidth(1.6)
	love.graphics.pop()

	if arg_11_6 then
		var_0_14(arg_11_0, arg_11_2 + 3 + (arg_11_4 - 6) * var_11_0, arg_11_3, arg_11_5)
	end

	local var_11_6 = arg_11_0.clicksToPrime or 1
	local var_11_7 = math.min(math.floor((arg_11_0.primeProgress or 0) + 0.5), var_11_6)

	love.graphics.setFont(var_0_1.fonts.small)
	var_0_0.setInk(0.95)
	love.graphics.printf(var_11_6 - var_11_7 .. " / " .. var_11_6, arg_11_2, arg_11_3 + arg_11_5 + 7, arg_11_4, "center")
end

function var_0_4.draw()
	local var_12_0 = var_0_10.getTin()
	local var_12_1 = var_0_10.getKey()

	if var_0_10.getPhase() == "idle" and var_12_0 and var_12_1 and not var_12_1.primed then
		local var_12_2 = require("upgrades").autoTapRate() > 0 and not require("coop").assistActive()
		local var_12_3, var_12_4, var_12_5, var_12_6 = var_0_4.rect()

		var_0_18(var_12_1, var_0_10.getCase(), var_12_3, var_12_4, var_12_5, var_12_6, var_12_2)
	end

	var_0_15()
end

function var_0_4.drawAt(arg_13_0, arg_13_1, arg_13_2, arg_13_3)
	var_0_18(arg_13_0, arg_13_1, arg_13_2 - var_0_5 / 2, arg_13_3, var_0_5, var_0_6, false)
end

local function var_0_19(arg_14_0)
	for iter_14_0 = #var_0_11, 1, -1 do
		local var_14_0 = var_0_11[iter_14_0]

		var_14_0.life = var_14_0.life - arg_14_0

		if var_14_0.life <= 0 then
			table.remove(var_0_11, iter_14_0)
		else
			var_14_0.vy = var_14_0.vy + var_0_9 * arg_14_0
			var_14_0.x = var_14_0.x + var_14_0.vx * arg_14_0
			var_14_0.y = var_14_0.y + var_14_0.vy * arg_14_0
			var_14_0.rot = var_14_0.rot + var_14_0.vrot * arg_14_0
		end
	end
end

local function var_0_20(arg_15_0, arg_15_1, arg_15_2)
	for iter_15_0 = 1, 4 do
		table.insert(var_0_11, {
			maxLife = 0.55,
			life = 0.55,
			x = arg_15_0,
			y = arg_15_1 + var_0_0.rand(4, 18),
			vx = var_0_0.rand(20, 140),
			vy = var_0_0.rand(-160, -40),
			rot = var_0_0.rand(0, 6.28),
			vrot = var_0_0.rand(-14, 14),
			color = arg_15_2
		})
	end
end

local function var_0_21(arg_16_0, arg_16_1, arg_16_2)
	if arg_16_0 <= 0 or var_0_10.getPhase() ~= "idle" or not arg_16_1 or not arg_16_2 or arg_16_2.primed then
		return false
	end

	if require("barnacles").blocking(arg_16_2) then
		return false
	end

	return not require("coop").assistActive()
end

function var_0_4.autoTapTick(arg_17_0)
	var_0_19(arg_17_0)

	local var_17_0 = var_0_10.getTin()
	local var_17_1 = var_0_10.getKey()

	if var_17_1 then
		var_17_1.autoHit = math.max(0, (var_17_1.autoHit or 0) - arg_17_0 * 5)
		var_17_1.cogSpin = (var_17_1.cogSpin or 0) + arg_17_0 * (2 + 26 * var_17_1.autoHit)
	end

	local var_17_2 = require("upgrades").autoTapRate()

	if not var_0_21(var_17_2, var_17_0, var_17_1) then
		var_0_12 = 0

		return
	end

	var_0_12 = var_0_12 + arg_17_0

	local var_17_3 = 1 / var_17_2

	if var_17_3 <= var_0_12 then
		var_0_12 = var_0_12 - var_17_3
		var_17_1.autoHit = 1

		local var_17_4, var_17_5 = var_0_4.front()
		local var_17_6 = var_0_10.getCase()

		var_0_20(var_17_4, var_17_5, var_17_6 and var_17_6.barColor or var_0_0.GOOD)

		local var_17_7 = var_0_10.applyWhack(1, 0.5, false, true)

		require("coop").onWhack(1, false)

		if var_17_7 then
			var_0_10.snapFx(var_0_3.gripWorldPos(var_17_0, var_17_1))
		end
	end
end

return var_0_4
