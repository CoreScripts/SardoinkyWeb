local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("resources")
local var_0_3 = require("floatingtext")
local var_0_4 = require("state")
local var_0_5 = require("patternfill")
local var_0_6 = {}

var_0_6.TAB_H = 11

local var_0_7 = 30
local var_0_8 = 8
local var_0_9 = 2
local var_0_10 = 0.07
local var_0_11 = {
	rainbow = true
}
local var_0_12 = {}
local var_0_13 = {}

local function var_0_14(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	var_0_0.setColor(var_0_0.INK_FILL, 0.95)
	love.graphics.rectangle("fill", arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	var_0_5.draw(var_0_2.images.cashPattern, var_0_13, "vouch", arg_1_0 + 6, arg_1_1 + 6, arg_1_2 - 12, arg_1_3 - 12, 0.4)
	math.randomseed(709)
	var_0_0.setInk(0.65)
	love.graphics.setLineWidth(2)
	var_0_1.sketchRect(arg_1_0, arg_1_1, arg_1_2, arg_1_3, 0.5, 2)
	love.graphics.setLineWidth(1.6)
end

local function var_0_15(arg_2_0, arg_2_1, arg_2_2, arg_2_3)
	local var_2_0 = var_0_2.fonts.small
	local var_2_1 = arg_2_2 - 28
	local var_2_2 = 22
	local var_2_3 = arg_2_0 + (arg_2_2 - var_2_1) / 2
	local var_2_4 = arg_2_1 - var_2_2 / 2

	var_0_0.setColor(var_0_0.INK_FILL, 1)
	love.graphics.rectangle("fill", var_2_3, var_2_4, var_2_1, var_2_2)
	math.randomseed(729)
	var_0_0.setInk(0.6)
	love.graphics.setLineWidth(1.8)
	var_0_1.sketchRect(var_2_3, var_2_4, var_2_1, var_2_2, 0.35, 2)
	love.graphics.setLineWidth(1.6)
	love.graphics.setFont(var_2_0)
	var_0_0.setInk(0.9)
	love.graphics.printf(var_0_0.fitText(var_2_0, arg_2_3, var_2_1 - 8), var_2_3, var_2_4 + (var_2_2 - var_2_0:getHeight()) / 2, var_2_1, "center")
end

local function var_0_16(arg_3_0, arg_3_1)
	if not var_0_12[arg_3_0] then
		var_0_12[arg_3_0] = love.graphics.newQuad(arg_3_1.x, arg_3_1.y, arg_3_1.w, arg_3_1.h, arg_3_0:getDimensions())
	end

	return var_0_12[arg_3_0]
end

local function var_0_17(arg_4_0, arg_4_1, arg_4_2, arg_4_3, arg_4_4, arg_4_5)
	local var_4_0 = var_0_2.spriteBounds[arg_4_0] or {
		y = 0,
		x = 0,
		w = arg_4_0:getWidth(),
		h = arg_4_0:getHeight()
	}
	local var_4_1 = var_0_7 / math.max(var_4_0.w, var_4_0.h)
	local var_4_2 = arg_4_3 + math.sin(arg_4_5 * 2.2) * var_0_9
	local var_4_3 = math.sin(arg_4_5 * 1.5) * var_0_10

	love.graphics.setColor(1, 1, 1, arg_4_4)

	if arg_4_1 then
		require("fish").drawTreatedArt(arg_4_0, var_0_11, 0, arg_4_2, var_4_2, var_4_3, var_4_1, var_4_1, var_4_0.x + var_4_0.w / 2, var_4_0.y + var_4_0.h / 2)
	else
		love.graphics.draw(arg_4_0, var_0_16(arg_4_0, var_4_0), arg_4_2, var_4_2, var_4_3, var_4_1, var_4_1, var_4_0.w / 2, var_4_0.h / 2)
	end
end

function var_0_6.draw(arg_5_0, arg_5_1, arg_5_2, arg_5_3, arg_5_4)
	arg_5_4 = arg_5_4 or {}

	var_0_14(arg_5_0, arg_5_1, arg_5_2, arg_5_3)
	var_0_15(arg_5_0, arg_5_1, arg_5_2, arg_5_4.label or require("i18n").t("bench.vouchers"))

	local var_5_0 = arg_5_4.count or var_0_4.tickets or 0
	local var_5_1 = tostring(var_5_0)
	local var_5_2 = var_5_0 > 0 and 1 or 0.45
	local var_5_3 = var_0_2.fonts.med
	local var_5_4 = arg_5_0 + (arg_5_2 - (var_0_7 + var_0_8 + var_5_3:getWidth(var_5_1))) / 2
	local var_5_5 = arg_5_1 + arg_5_3 / 2 + 4
	local var_5_6 = arg_5_4.img or var_0_2.images.prestigeTicket

	var_0_17(var_5_6, not arg_5_4.img, var_5_4 + var_0_7 / 2, var_5_5, var_5_2, love.timer.getTime())
	var_0_3.draw(var_5_1, var_5_3, var_5_4 + var_0_7 + var_0_8, var_5_5, var_0_0.GOLD, var_5_2, 0.9)
	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_6
