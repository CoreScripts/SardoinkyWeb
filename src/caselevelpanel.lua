local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("resources")
local var_0_3 = require("caselevels")
local var_0_4 = require("i18n").t
local var_0_5 = {}

var_0_5.WIDTH = 150

local var_0_6 = 10
local var_0_7 = 7
local var_0_8 = 7
local var_0_9 = 8
local var_0_10 = 8
local var_0_11 = 0.45
local var_0_12 = 0.4
local var_0_13 = 1.1
local var_0_14 = 9
local var_0_15 = {
	MAX_W = 230,
	FOLLOW = 22,
	POP = 0.22
}
local var_0_16
local var_0_17
local var_0_18
local var_0_19
local var_0_20
local var_0_21
local var_0_22

function var_0_5.height()
	if not var_0_3.unlocked() then
		return 0
	end

	return var_0_7 * 2 + var_0_2.fonts.small:getHeight()
end

local function var_0_23(arg_2_0)
	return math.floor(arg_2_0 * 100 + 0.5)
end

local function var_0_24(arg_3_0, arg_3_1, arg_3_2, arg_3_3, arg_3_4, arg_3_5)
	var_0_0.setColor(var_0_0.INK_FILL, 1)
	love.graphics.rectangle("fill", arg_3_0, arg_3_1, arg_3_2, arg_3_3)
	love.graphics.rectangle("fill", arg_3_0, arg_3_1 + arg_3_3 - 6, arg_3_2, 6 + var_0_10)

	if arg_3_4 then
		local var_3_0 = arg_3_1 + arg_3_3 + var_0_10

		require("caseodds").rainbowPath({
			arg_3_0,
			var_3_0,
			arg_3_0,
			arg_3_1,
			arg_3_0 + arg_3_2,
			arg_3_1,
			arg_3_0 + arg_3_2,
			var_3_0
		}, arg_3_5, arg_3_4, 2 * (arg_3_2 + arg_3_3))

		return
	end

	math.randomseed(887)
	var_0_0.setInk(0.7)
	love.graphics.setLineWidth(2.2)

	for iter_3_0 = 1, 2 do
		var_0_1.roughLine(arg_3_0, arg_3_1 + arg_3_3 + var_0_10, arg_3_0, arg_3_1, 0.5)
		var_0_1.roughLine(arg_3_0, arg_3_1, arg_3_0 + arg_3_2, arg_3_1, 0.5)
		var_0_1.roughLine(arg_3_0 + arg_3_2, arg_3_1, arg_3_0 + arg_3_2, arg_3_1 + arg_3_3 + var_0_10, 0.5)
	end

	love.graphics.setLineWidth(1.6)
end

local function var_0_25(arg_4_0, arg_4_1, arg_4_2, arg_4_3, arg_4_4)
	if var_0_19 ~= arg_4_0 then
		var_0_19, var_0_20, var_0_21, var_0_22 = arg_4_0, arg_4_1, arg_4_2
	elseif arg_4_1 > var_0_20 then
		var_0_20, var_0_21, var_0_22 = arg_4_1, 0, arg_4_3
	end

	var_0_21 = var_0_0.approach(var_0_21, arg_4_2, var_0_14, arg_4_4)
end

local function var_0_26(arg_5_0)
	local var_5_0 = var_0_22 and (arg_5_0 - var_0_22) / var_0_11 or 1

	if var_5_0 >= 1 then
		return 1
	end

	return (0.6 + 0.4 * var_0_0.easeOutBack(var_5_0, 3)) * (1 + 0.25 * (1 - var_5_0))
end

local function var_0_27(arg_6_0, arg_6_1, arg_6_2, arg_6_3, arg_6_4)
	love.graphics.setColor(0, 0, 0, 0.35)
	love.graphics.rectangle("fill", arg_6_0, arg_6_1, arg_6_2, var_0_9)

	if var_0_21 > 0.002 then
		love.graphics.setColor(var_0_0.GOLD[1], var_0_0.GOLD[2], var_0_0.GOLD[3], 0.9)
		love.graphics.rectangle("fill", arg_6_0, arg_6_1, math.max(2, arg_6_2 * var_0_21), var_0_9)
	end

	local var_6_0 = var_0_22 and (arg_6_4 - var_0_22) / (arg_6_3 and var_0_13 or var_0_12) or 1

	if var_6_0 < 1 then
		love.graphics.setColor(1, 1, 1, 0.75 * (1 - var_6_0))
		love.graphics.rectangle("fill", arg_6_0, arg_6_1, arg_6_2, var_0_9)
	end

	math.randomseed(541)
	var_0_0.setInk(0.8)
	var_0_1.sketchRect(arg_6_0, arg_6_1, arg_6_2, var_0_9, 0.3, 2)
end

local function var_0_28(arg_7_0, arg_7_1, arg_7_2, arg_7_3, arg_7_4)
	local var_7_0 = var_0_3.VALUE_STEP
	local var_7_1 = var_0_23(var_0_3.mult(arg_7_0.id) - 1)
	local var_7_2

	if arg_7_4 then
		var_7_2 = var_0_4("panel.lvl_tip_max", var_7_1)
	else
		var_7_2 = var_0_4("panel.lvl_tip", var_0_23(var_7_0), var_7_1, var_0_23(arg_7_1 * var_7_0), math.max(0, arg_7_3 - arg_7_2))
	end

	if require("upgrades").hasMuscleMemory() and not arg_7_0.upgradeScaled then
		local function var_7_3(arg_8_0)
			return var_0_23(1 - (1 - var_0_3.CLICK_STEP)^(arg_8_0 - 1))
		end

		var_7_2 = var_7_2 .. ". " .. (arg_7_4 and var_0_4("panel.lvl_tip_clicks_max", var_7_3(arg_7_1)) or var_0_4("panel.lvl_tip_clicks", var_7_3(arg_7_1), var_7_3(arg_7_1 + 1)))
	end

	if var_0_3.setLuckMult(arg_7_0.id) > 1 then
		local function var_7_4(arg_9_0)
			return var_0_23(var_0_3.SET_LUCK * arg_9_0)
		end

		var_7_2 = var_7_2 .. ". " .. (arg_7_4 and var_0_4("panel.lvl_tip_set_max", var_7_4(arg_7_1)) or var_0_4("panel.lvl_tip_set", var_7_4(arg_7_1), var_7_4(arg_7_1 + 1)))
	end

	return var_7_2
end

local function var_0_29(arg_10_0, arg_10_1)
	if arg_10_0 and not var_0_16 then
		var_0_16, var_0_17, var_0_18 = arg_10_1

		var_0_2.playSfx(var_0_2.sounds.btnHover, true)
	elseif not arg_10_0 then
		var_0_16 = nil
	end
end

local function var_0_30(arg_11_0, arg_11_1, arg_11_2, arg_11_3, arg_11_4)
	local var_11_0, var_11_1 = require("caseodds").inkedTip(arg_11_0)
	local var_11_2 = var_0_2.fonts.tiny
	local var_11_3 = math.min(var_0_15.MAX_W, var_11_2:getWidth(var_11_1) + 20)
	local var_11_4, var_11_5 = var_11_2:getWrap(var_11_1, var_11_3 - 16)
	local var_11_6 = math.max(1, #var_11_5) * var_11_2:getHeight() + 12
	local var_11_7 = arg_11_1 - var_11_3 / 2
	local var_11_8 = arg_11_2 - var_11_6 - 14

	if not var_0_17 then
		var_0_17, var_0_18 = var_11_7, var_11_8
	end

	var_0_17 = var_0_0.approach(var_0_17, var_11_7, var_0_15.FOLLOW, arg_11_4)
	var_0_18 = var_0_0.approach(var_0_18, var_11_8, var_0_15.FOLLOW, arg_11_4)

	local var_11_9 = math.floor(var_0_17)
	local var_11_10 = math.floor(var_0_18)
	local var_11_11 = var_0_0.clamp((arg_11_3 - var_0_16) / var_0_15.POP, 0, 1)
	local var_11_12 = var_0_0.easeOutBack(var_11_11, 1.9)
	local var_11_13 = var_11_9 + var_11_3 / 2
	local var_11_14 = var_11_10 + var_11_6 / 2

	love.graphics.push()
	love.graphics.translate(var_11_13, var_11_14 + (1 - var_11_11) * 6)
	love.graphics.scale(var_11_12, var_11_12)
	love.graphics.translate(-var_11_13, -var_11_14)
	var_0_0.setColor(var_0_0.INK_FILL, var_11_11)
	love.graphics.rectangle("fill", var_11_9, var_11_10, var_11_3, var_11_6)
	math.randomseed(1741)
	var_0_0.setInk(0.6 * var_11_11)
	love.graphics.setLineWidth(1.6)
	var_0_1.sketchRect(var_11_9, var_11_10, var_11_3, var_11_6, 0.35, 1)
	love.graphics.setFont(var_11_2)
	love.graphics.setColor(1, 1, 1, var_11_11)
	love.graphics.printf(var_11_0, var_11_9 + 8, var_11_10 + 6, var_11_3 - 16, "center")
	love.graphics.pop()
end

function var_0_5.draw(arg_12_0, arg_12_1, arg_12_2)
	if not arg_12_2 or not arg_12_2.id or not var_0_3.unlocked() then
		return 0
	end

	local var_12_0 = var_0_2.fonts

	arg_12_0, arg_12_1 = math.floor(arg_12_0), math.floor(arg_12_1)

	local var_12_1 = var_0_5.WIDTH
	local var_12_2 = var_0_5.height()
	local var_12_3 = love.timer.getTime()
	local var_12_4 = math.min(0.05, love.timer.getDelta())
	local var_12_5, var_12_6 = var_0_3.progress(arg_12_2.id)
	local var_12_7 = var_0_3.xpForLevel(var_12_5)
	local var_12_8 = var_12_5 >= var_0_3.MAX_LEVEL
	local var_12_9 = var_12_8 and 1 or var_0_0.clamp(var_12_6 / math.max(1, var_12_7), 0, 1)

	var_0_25(arg_12_2.id, var_12_5, var_12_9, var_12_3, var_12_4)

	local var_12_10 = var_12_8 and (var_0_22 and math.max(0, 1 - (var_12_3 - var_0_22) / var_0_13) or 0) or nil

	var_0_24(arg_12_0, arg_12_1, var_12_1, var_12_2, var_12_10, var_12_3)

	local var_12_11 = arg_12_1 + var_12_2 / 2
	local var_12_12 = var_0_26(var_12_3)
	local var_12_13 = var_0_4("panel.lv", var_12_5)

	love.graphics.setFont(var_12_0.small)

	local var_12_14 = var_12_0.small:getWidth(var_12_13)

	love.graphics.push()
	love.graphics.translate(arg_12_0 + var_0_6 + var_12_14 / 2, var_12_11)
	love.graphics.scale(var_12_12, var_12_12)
	love.graphics.setColor(var_0_0.GOLD[1], var_0_0.GOLD[2], var_0_0.GOLD[3], 1)
	love.graphics.print(var_12_13, math.floor(-var_12_14 / 2), math.floor(-var_12_0.small:getHeight() / 2))
	love.graphics.pop()

	local var_12_15 = var_12_8 and var_0_4("panel.max") or var_12_6 .. "/" .. var_12_7
	local var_12_16 = var_12_0.tiny:getWidth(var_12_15)

	love.graphics.setFont(var_12_0.tiny)

	if var_12_8 then
		love.graphics.setColor(var_0_0.GOLD[1], var_0_0.GOLD[2], var_0_0.GOLD[3], 1)
	else
		var_0_0.setColor(var_0_0.MUTED, 0.95)
	end

	love.graphics.push()
	love.graphics.translate(math.floor(arg_12_0 + var_12_1 - var_0_6 - var_12_16 / 2), math.floor(var_12_11))

	if var_12_8 then
		love.graphics.scale(var_12_12, var_12_12)
	end

	love.graphics.print(var_12_15, math.floor(-var_12_16 / 2), math.floor(-var_12_0.tiny:getHeight() / 2))
	love.graphics.pop()

	local var_12_17 = arg_12_0 + var_0_6 + var_12_14 + var_0_8
	local var_12_18 = math.max(16, arg_12_0 + var_12_1 - var_0_6 - var_12_16 - var_0_8 - var_12_17)

	var_0_27(var_12_17, math.floor(var_12_11 - var_0_9 / 2), var_12_18, var_12_8, var_12_3)

	local var_12_19, var_12_20 = require("viewport").mouse()
	local var_12_21 = var_12_19 and arg_12_0 <= var_12_19 and var_12_19 <= arg_12_0 + var_12_1 and arg_12_1 <= var_12_20 and var_12_20 <= arg_12_1 + var_12_2

	var_0_29(var_12_21, var_12_3)

	if var_12_21 then
		var_0_30(var_0_28(arg_12_2, var_12_5, var_12_6, var_12_7, var_12_8), var_12_19, var_12_20, var_12_3, var_12_4)
	end

	love.graphics.setFont(var_12_0.small)
	love.graphics.setColor(1, 1, 1, 1)

	return var_12_2
end

return var_0_5
