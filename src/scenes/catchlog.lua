local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("resources")
local var_0_3 = require("scenes")
local var_0_4 = require("viewport")
local var_0_5 = require("button")
local var_0_6 = require("subscene")
local var_0_7 = require("keyart")
local var_0_8 = require("fish")
local var_0_9 = require("fishlevels")
local var_0_10 = require("logbook")
local var_0_11 = require("patternfill")
local var_0_12 = require("stickerbook")
local var_0_13 = require("i18n").t
local var_0_14 = {}

var_0_14.pointerScene = true

local var_0_15
local var_0_16
local var_0_17
local var_0_18
local var_0_19
local var_0_20
local var_0_21
local var_0_22
local var_0_23
local var_0_24
local var_0_25
local var_0_26 = 1
local var_0_27
local var_0_28
local var_0_29
local var_0_30
local var_0_31
local var_0_32 = {}
local var_0_33
local var_0_34 = 0
local var_0_35 = 0.22
local var_0_36 = var_0_0.GOLD

local function var_0_37()
	return var_0_7.wallColor()
end

local var_0_38 = 46
local var_0_39 = 36
local var_0_40 = require("glyphs").BAND + 12
local var_0_41 = 36
local var_0_42 = 210
local var_0_43 = 18
local var_0_44 = 24
local var_0_45 = 80
local var_0_46 = 5
local var_0_47 = 0.09
local var_0_48 = 0
local var_0_49 = math.pi / 2
local var_0_50 = 12
local var_0_51 = {
	BAND = 24,
	BOTTOM = require("glyphs").BAND,
	FACE = {
		0.25,
		0.17,
		0.11
	},
	LIP = {
		0.12,
		0.08,
		0.05
	},
	pat = {}
}

function var_0_51.window()
	local var_2_0 = var_0_51.BAND
	local var_2_1 = var_0_41 + var_0_42 + var_0_43

	return var_2_1, var_2_0, var_0_15 - var_2_1 - var_2_0, var_0_16 - var_2_0 - var_0_51.BOTTOM
end

function var_0_51.drawHelp(arg_3_0)
	if require("input").mode() == "focus" then
		return
	end

	local var_3_0 = "catalog.help_mouse" .. (arg_3_0 and "_" .. arg_3_0 or "")
	local var_3_1 = var_0_2.fonts.tiny

	love.graphics.setFont(var_3_1)
	var_0_0.setInk(0.55)
	love.graphics.printf(var_0_0.fitText(var_3_1, var_0_13(var_3_0), var_0_15 - 2 * var_0_51.BAND), 0, math.floor(var_0_16 - var_0_51.BOTTOM / 2 - var_3_1:getHeight() / 2), var_0_15, "center")
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_52()
	local var_4_0, var_4_1, var_4_2 = var_0_51.window()

	return var_4_0 + var_4_2 / 2 - var_0_6.BACK_W / 2, var_0_16 - var_0_51.BOTTOM - 24 - var_0_6.BACK_H, var_0_6.BACK_W, var_0_6.BACK_H
end

function var_0_51.draw()
	local var_5_0, var_5_1, var_5_2, var_5_3 = var_0_51.window()

	love.graphics.stencil(function()
		love.graphics.rectangle("fill", var_5_0, var_5_1, var_5_2, var_5_3)
	end, "replace", 1)
	love.graphics.setStencilTest("equal", 0)
	var_0_0.setColor(var_0_51.FACE, 1)
	love.graphics.rectangle("fill", 0, 0, var_0_15, var_0_16)
	require("patternfill").draw(var_0_2.images.cashPattern, var_0_51.pat, "frame", 0, 0, var_0_15, var_0_16, 0.4)
	love.graphics.setStencilTest()
	love.graphics.setColor(0, 0, 0, 0.12)
	love.graphics.rectangle("fill", var_5_0, var_5_1, var_5_2, 10)
	love.graphics.rectangle("fill", var_5_0, var_5_1 + 10, 10, var_5_3 - 20)
	love.graphics.rectangle("fill", var_5_0 + var_5_2 - 10, var_5_1 + 10, 10, var_5_3 - 20)
	love.graphics.rectangle("fill", var_5_0, var_5_1 + var_5_3 - 10, var_5_2, 10)
	math.randomseed(829)
	var_0_0.setColor(var_0_51.LIP, 1)
	love.graphics.setLineWidth(2)
	var_0_1.sketchRect(var_5_0, var_5_1, var_5_2, var_5_3, 0.5, 2)
	love.graphics.setLineWidth(1.6)
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_53()
	local var_7_0, var_7_1, var_7_2 = var_0_51.window()

	return var_7_0 + var_0_44, var_0_39, var_7_2 - 2 * var_0_44, var_0_16 - var_0_40 - var_0_39
end

local function var_0_54(arg_8_0)
	return arg_8_0 + var_0_39
end

local var_0_55 = 56

local function var_0_56(arg_9_0)
	local var_9_0, var_9_1, var_9_2, var_9_3 = var_0_52()

	if arg_9_0 < 0 then
		return var_9_0 - 12 - var_0_55, var_9_1, var_0_55, var_9_3
	end

	return var_9_0 + var_9_2 + 12, var_9_1, var_0_55, var_9_3
end

local function var_0_57()
	return var_0_22 and var_0_22.pages or 1
end

local function var_0_58(arg_11_0, arg_11_1)
	local var_11_0 = var_0_0.clamp(var_0_26 + arg_11_0, 1, var_0_57())

	if var_11_0 == var_0_26 then
		return false
	end

	var_0_26, var_0_25 = var_11_0

	if not arg_11_1 then
		var_0_2.playSfx(var_0_2.sounds.btnClick, true, 0.8)
	end

	return true
end

local var_0_59 = {
	W = 52,
	R = 9,
	GAP = 6,
	H = 42,
	view = "fish",
	SEL = 40,
	OPEN = 6,
	ids = {
		"fish",
		"stickers"
	},
	pat = {},
	SPRING = {
		D = 22,
		K = 520
	},
	open = {}
}

function var_0_59.tabRect(arg_12_0)
	local var_12_0, var_12_1 = var_0_51.window()

	return var_12_0 + var_0_44 + (arg_12_0 - 1) * (var_0_59.W + var_0_59.GAP), var_12_1, var_0_59.W, var_0_59.H
end

var_0_59.AIR = 10

function var_0_59.newSky(arg_13_0, arg_13_1)
	local var_13_0, var_13_1, var_13_2, var_13_3 = var_0_59.tabRect(#var_0_59.ids)
	local var_13_4 = math.min(arg_13_1, var_13_0 + var_13_2 + var_0_59.AIR - arg_13_0)
	local var_13_5 = math.max(var_0_50, var_13_1 + var_13_3 + var_0_59.OPEN + var_0_59.AIR - var_0_39)

	return {
		{
			x = 0,
			y = var_13_5,
			w = var_13_4
		},
		{
			x = var_13_4,
			y = var_0_50,
			w = arg_13_1 - var_13_4
		}
	}
end

function var_0_59.floorFn(arg_14_0, arg_14_1)
	local var_14_0 = var_0_56(-1)
	local var_14_1, var_14_2, var_14_3 = var_0_56(1)
	local var_14_4, var_14_5 = var_0_52()
	local var_14_6 = var_14_0 - var_0_59.AIR - arg_14_0
	local var_14_7 = var_14_1 + var_14_3 + var_0_59.AIR - arg_14_0
	local var_14_8 = var_14_5 - var_0_59.AIR - var_0_39

	return function(arg_15_0, arg_15_1)
		if arg_15_0 < var_14_7 and arg_15_0 + arg_15_1 > var_14_6 then
			return math.min(arg_14_1, var_14_8)
		end

		return arg_14_1
	end
end

function var_0_59.boardRect()
	local var_16_0, var_16_1, var_16_2 = var_0_53()
	local var_16_3, var_16_4, var_16_5, var_16_6 = var_0_59.tabRect(1)
	local var_16_7, var_16_8 = var_0_52()
	local var_16_9 = var_16_4 + var_16_6 + var_0_59.OPEN + var_0_59.AIR

	return var_16_0, var_16_9, var_16_2, var_16_8 - var_0_59.AIR - var_16_9
end

function var_0_59.drawIcon(arg_17_0, arg_17_1, arg_17_2, arg_17_3)
	local var_17_0
	local var_17_1
	local var_17_2

	if arg_17_0 == "fish" then
		var_17_0, var_17_1, var_17_2 = var_0_2.images.fishSymbol, 32, 32
	else
		var_17_0, var_17_1, var_17_2 = var_0_2.images.stickers.star, 28, 28
	end

	local var_17_3 = var_0_2.spriteBounds[var_17_0]
	local var_17_4 = var_17_3 and var_17_3.w or var_17_0:getWidth()
	local var_17_5 = var_17_3 and var_17_3.h or var_17_0:getHeight()
	local var_17_6 = math.min(var_17_1 / var_17_4, var_17_2 / var_17_5)

	love.graphics.setColor(1, 1, 1, arg_17_3)
	love.graphics.draw(var_17_0, arg_17_1, arg_17_2, 0, var_17_6, var_17_6, var_17_3 and var_17_3.x + var_17_3.w / 2 or var_17_0:getWidth() / 2, var_17_3 and var_17_3.y + var_17_3.h / 2 or var_17_0:getHeight() / 2)
end

function var_0_59.nextId()
	for iter_18_0, iter_18_1 in ipairs(var_0_59.ids) do
		if iter_18_1 == var_0_59.view then
			return var_0_59.ids[iter_18_0 % #var_0_59.ids + 1]
		end
	end

	return var_0_59.ids[1]
end

function var_0_59.set(arg_19_0)
	if arg_19_0 == var_0_59.view then
		return
	end

	var_0_59.view = arg_19_0
	var_0_33, var_0_34, var_0_25 = nil, 0

	var_0_2.playSfx(var_0_2.sounds.btnClick, true)
end

function var_0_59.toggle()
	var_0_59.set(var_0_59.nextId())
end

function var_0_59.step(arg_21_0, arg_21_1)
	local var_21_0 = var_0_59.open[arg_21_0]

	if not var_21_0 then
		var_21_0 = {
			v = 0,
			p = arg_21_1
		}
		var_0_59.open[arg_21_0] = var_21_0
	end

	local var_21_1 = math.min(love.timer.getDelta(), 0.03333333333333333)

	while var_21_1 > 0 do
		local var_21_2 = math.min(0.004166666666666667, var_21_1)

		var_21_1 = var_21_1 - var_21_2
		var_21_0.v = var_21_0.v + ((arg_21_1 - var_21_0.p) * var_0_59.SPRING.K - var_21_0.v * var_0_59.SPRING.D) * var_21_2
		var_21_0.p = var_21_0.p + var_21_0.v * var_21_2
	end

	return var_21_0.p
end

function var_0_59.draw()
	local var_22_0 = require("patternfill")
	local var_22_1 = var_0_59.R

	for iter_22_0, iter_22_1 in ipairs(var_0_59.ids) do
		local var_22_2, var_22_3, var_22_4, var_22_5 = var_0_59.tabRect(iter_22_0)
		local var_22_6 = var_0_59.hover == iter_22_0
		local var_22_7 = var_0_59.step(iter_22_0, iter_22_1 == var_0_59.view and 1 or 0)
		local var_22_8 = math.max(0, math.min(1, var_22_7))
		local var_22_9 = var_22_5 + var_0_59.OPEN * var_22_7
		local var_22_10 = var_22_3 - var_22_1
		local var_22_11 = var_22_9 + var_22_1

		love.graphics.setColor(0, 0, 0, 0.18)
		love.graphics.rectangle("fill", var_22_2 + 2, var_22_10 + 4, var_22_4, var_22_11, var_22_1, var_22_1)
		var_0_0.setColor(var_0_51.FACE, 1)
		love.graphics.rectangle("fill", var_22_2, var_22_10, var_22_4, var_22_11, var_22_1, var_22_1)
		love.graphics.stencil(function()
			love.graphics.rectangle("fill", var_22_2, var_22_10, var_22_4, var_22_11, var_22_1, var_22_1)
		end, "replace", 1)
		love.graphics.setStencilTest("greater", 0)
		var_22_0.draw(var_0_2.images.cashPattern, var_0_59.pat, "tab" .. iter_22_0, var_22_2, var_22_10, var_22_4, var_22_11, 0.4, nil, nil, nil, nil, var_22_2 / 0.4, var_22_10 / 0.4)
		love.graphics.setStencilTest()
		math.randomseed(7300 + iter_22_0)
		var_0_0.setColor(var_0_51.LIP, 1)
		love.graphics.setLineWidth(2)
		var_0_1.sketchLine(var_22_2, var_22_3, var_22_2, var_22_3 + var_22_9 - var_22_1, 0.4, 2)
		var_0_1.sketchLine(var_22_2 + var_22_4, var_22_3, var_22_2 + var_22_4, var_22_3 + var_22_9 - var_22_1, 0.4, 2)
		var_0_1.sketchLine(var_22_2 + var_22_1, var_22_3 + var_22_9, var_22_2 + var_22_4 - var_22_1, var_22_3 + var_22_9, 0.4, 2)
		love.graphics.arc("line", "open", var_22_2 + var_22_1, var_22_3 + var_22_9 - var_22_1, var_22_1, math.pi / 2, math.pi, 8)
		love.graphics.arc("line", "open", var_22_2 + var_22_4 - var_22_1, var_22_3 + var_22_9 - var_22_1, var_22_1, 0, math.pi / 2, 8)
		love.graphics.setLineWidth(1.6)

		if var_22_8 > 0.01 then
			local var_22_12 = var_0_59.SEL

			love.graphics.setColor(1, 1, 1, 0.08 * var_22_8)
			love.graphics.rectangle("fill", var_22_2 + var_22_4 / 2 - var_22_12 / 2, var_22_3 + var_22_9 / 2 - var_22_12 / 2, var_22_12, var_22_12, 7, 7)
		end

		local var_22_13 = var_22_6 and 0.9 or 0.5

		var_0_59.drawIcon(iter_22_1, var_22_2 + var_22_4 / 2, var_22_3 + var_22_9 / 2, var_22_13 + (1 - var_22_13) * var_22_8)
	end

	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_59.drawHoverName()
	if not var_0_59.hover then
		return
	end

	local var_24_0, var_24_1, var_24_2, var_24_3 = var_0_59.tabRect(var_0_59.hover)
	local var_24_4 = var_0_59.open[var_0_59.hover]
	local var_24_5 = var_24_3 + var_0_59.OPEN * (var_24_4 and var_24_4.p or 0)

	require("tinshop").drawHoverChip(var_0_13("catalog.tab_" .. var_0_59.ids[var_0_59.hover]), var_24_0 + var_24_2 / 2, var_24_1 + var_24_5 + 18, 1, 0, nil)
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_60()
	local var_25_0 = {}

	for iter_25_0, iter_25_1 in ipairs(var_0_10.order()) do
		var_25_0[#var_25_0 + 1] = iter_25_1
	end

	return var_25_0
end

local function var_0_61(arg_26_0, arg_26_1, arg_26_2)
	local var_26_0 = var_0_8.spriteForId(arg_26_0.id)

	if not var_26_0 then
		return nil
	end

	local var_26_1 = var_0_2.spriteBounds[var_26_0]
	local var_26_2 = var_26_1 and var_26_1.w or var_26_0:getWidth()
	local var_26_3 = var_26_1 and var_26_1.h or var_26_0:getHeight()
	local var_26_4

	if arg_26_1 and arg_26_2 then
		var_26_4 = math.min(arg_26_1 / var_26_2, arg_26_2 / var_26_3)
	elseif arg_26_1 then
		var_26_4 = arg_26_1 / math.max(var_26_2, var_26_3)
	else
		var_26_4 = var_0_45 * 0.96 / var_26_0:getHeight() * (arg_26_0.size or 1)
	end

	local var_26_5 = var_26_1 and var_26_1.x + var_26_1.w / 2 or var_26_0:getWidth() / 2
	local var_26_6 = var_26_1 and var_26_1.y + var_26_1.h / 2 or var_26_0:getHeight() / 2

	return var_26_0, var_26_4, var_26_5, var_26_6, var_26_2 * var_26_4, var_26_3 * var_26_4
end

local function var_0_62(arg_27_0, arg_27_1, arg_27_2, arg_27_3)
	if arg_27_3 < arg_27_0[arg_27_1].x + arg_27_2 then
		return nil
	end

	local var_27_0 = arg_27_2
	local var_27_1 = arg_27_0[arg_27_1].y
	local var_27_2 = arg_27_1
	local var_27_3 = 0
	local var_27_4 = {}
	local var_27_5 = {}

	while var_27_0 > 0 do
		if var_27_2 > #arg_27_0 then
			return nil
		end

		var_27_3 = var_27_3 + 1
		var_27_4[var_27_3] = arg_27_0[var_27_2].y
		var_27_5[var_27_3] = math.min(var_27_0, arg_27_0[var_27_2].w)

		if var_27_1 < arg_27_0[var_27_2].y then
			var_27_1 = arg_27_0[var_27_2].y
		end

		var_27_0 = var_27_0 - arg_27_0[var_27_2].w
		var_27_2 = var_27_2 + 1
	end

	local var_27_6 = 0

	for iter_27_0 = 1, var_27_3 do
		var_27_6 = var_27_6 + (var_27_1 - var_27_4[iter_27_0]) * var_27_5[iter_27_0]
	end

	return var_27_1, var_27_6
end

local function var_0_63(arg_28_0, arg_28_1, arg_28_2, arg_28_3, arg_28_4, arg_28_5)
	table.insert(arg_28_0, arg_28_1, {
		x = arg_28_2,
		y = arg_28_3 + arg_28_5,
		w = arg_28_4
	})

	local var_28_0 = arg_28_1 + 1

	while var_28_0 <= #arg_28_0 do
		local var_28_1 = arg_28_0[var_28_0 - 1].x + arg_28_0[var_28_0 - 1].w

		if var_28_1 > arg_28_0[var_28_0].x then
			local var_28_2 = var_28_1 - arg_28_0[var_28_0].x

			arg_28_0[var_28_0].x = arg_28_0[var_28_0].x + var_28_2
			arg_28_0[var_28_0].w = arg_28_0[var_28_0].w - var_28_2

			if arg_28_0[var_28_0].w <= 0 then
				table.remove(arg_28_0, var_28_0)
			else
				break
			end
		else
			break
		end
	end

	local var_28_3 = 1

	while var_28_3 < #arg_28_0 do
		if arg_28_0[var_28_3].y == arg_28_0[var_28_3 + 1].y then
			arg_28_0[var_28_3].w = arg_28_0[var_28_3].w + arg_28_0[var_28_3 + 1].w

			table.remove(arg_28_0, var_28_3 + 1)
		else
			var_28_3 = var_28_3 + 1
		end
	end
end

local var_0_64 = 1
local var_0_65 = 25

local function var_0_66(arg_29_0, arg_29_1, arg_29_2, arg_29_3, arg_29_4)
	local var_29_0
	local var_29_1
	local var_29_2
	local var_29_3
	local var_29_4

	for iter_29_0 = 1, #arg_29_0 do
		local var_29_5, var_29_6 = var_0_62(arg_29_0, iter_29_0, arg_29_1, arg_29_3)
		local var_29_7 = type(arg_29_4) == "function" and arg_29_4(arg_29_0[iter_29_0].x, arg_29_1) or arg_29_4

		if var_29_5 and var_29_7 >= var_29_5 + arg_29_2 then
			local var_29_8 = var_29_5 + arg_29_2 + var_0_64 * (var_29_6 / arg_29_1)

			if not var_29_4 or var_29_8 < var_29_4 then
				var_29_0, var_29_1, var_29_2, var_29_3, var_29_4 = arg_29_0[iter_29_0].x, var_29_5, iter_29_0, var_29_5 + arg_29_2, var_29_8
			end
		end
	end

	return var_29_0, var_29_1, var_29_2, var_29_3, var_29_4
end

local function var_0_67(arg_30_0, arg_30_1, arg_30_2, arg_30_3, arg_30_4, arg_30_5)
	local var_30_0

	for iter_30_0, iter_30_1 in ipairs({
		var_0_48,
		var_0_49
	}) do
		local var_30_1 = iter_30_1 + arg_30_3
		local var_30_2 = math.abs(math.cos(var_30_1))
		local var_30_3 = math.abs(math.sin(var_30_1))
		local var_30_4 = arg_30_1 * var_30_2 + arg_30_2 * var_30_3
		local var_30_5 = arg_30_1 * var_30_3 + arg_30_2 * var_30_2
		local var_30_6, var_30_7, var_30_8, var_30_9, var_30_10 = var_0_66(arg_30_0, var_30_4 + var_0_46, var_30_5 + var_0_46, arg_30_4, arg_30_5)

		if var_30_8 then
			local var_30_11 = var_30_10 - (iter_30_1 == var_0_49 and var_0_65 or 0)

			if not var_30_0 or var_30_11 < var_30_0.eff then
				var_30_0 = {
					x = var_30_6,
					y = var_30_7,
					idx = var_30_8,
					top = var_30_9,
					eff = var_30_11,
					aw = var_30_4,
					ah = var_30_5,
					base = iter_30_1,
					wob = arg_30_3
				}
			end
		end
	end

	return var_30_0
end

local function var_0_68()
	local var_31_0, var_31_1, var_31_2, var_31_3 = var_0_53()
	local var_31_4 = ("%d|%d|%d"):format(var_31_2, var_31_3, #var_0_21)

	if var_0_22 and var_0_23 == var_31_4 then
		return
	end

	local var_31_5 = var_0_59.floorFn(var_31_0, var_31_3 - var_0_50)
	local var_31_6 = {
		var_0_59.newSky(var_31_0, var_31_2)
	}
	local var_31_7 = {}

	for iter_31_0, iter_31_1 in ipairs(var_0_21) do
		local var_31_8, var_31_9, var_31_10, var_31_11, var_31_12, var_31_13 = var_0_61(iter_31_1)
		local var_31_14

		var_31_14, var_31_13 = var_31_12 or var_0_45, var_31_13 or var_0_45

		local var_31_15 = (var_0_0.hash01str(iter_31_1.id, 17) * 2 - 1) * var_0_47
		local var_31_16
		local var_31_17

		for iter_31_2, iter_31_3 in ipairs(var_31_6) do
			var_31_16 = var_0_67(iter_31_3, var_31_14, var_31_13, var_31_15, var_31_2, var_31_5)

			if var_31_16 then
				var_31_17 = iter_31_2

				break
			end
		end

		if not var_31_16 then
			var_31_6[#var_31_6 + 1] = var_0_59.newSky(var_31_0, var_31_2)
			var_31_17 = #var_31_6
			var_31_16 = var_0_67(var_31_6[var_31_17], var_31_14, var_31_13, var_31_15, var_31_2, var_31_5)
		end

		if not var_31_16 then
			local var_31_18 = var_0_48 + var_31_15
			local var_31_19 = math.abs(math.cos(var_31_18))
			local var_31_20 = math.abs(math.sin(var_31_18))

			var_31_16 = {
				eff = 0,
				idx = 1,
				x = 0,
				y = var_0_50,
				aw = var_31_14 * var_31_19 + var_31_13 * var_31_20,
				ah = var_31_14 * var_31_20 + var_31_13 * var_31_19,
				base = var_0_48,
				wob = var_31_15
			}
		end

		var_0_63(var_31_6[var_31_17], var_31_16.idx, var_31_16.x, var_31_16.y, var_31_16.aw + var_0_46, var_31_16.ah + var_0_46)

		var_31_7[iter_31_0] = {
			cx = var_31_0 + var_31_16.x + (var_31_16.aw + var_0_46) / 2,
			cy = var_31_16.y + (var_31_16.ah + var_0_46) / 2,
			base = var_31_16.base,
			wob = var_31_16.wob,
			aw = var_31_16.aw,
			ah = var_31_16.ah,
			page = var_31_17
		}
	end

	local var_31_21 = #var_31_6

	var_0_22 = {
		spots = var_31_7,
		pages = var_31_21
	}
	var_0_23 = var_31_4

	if var_31_21 < var_0_26 then
		var_0_26 = var_31_21
	end
end

var_0_59.STICKER = {
	MAX = 84,
	SPREAD = 1.55,
	FILL = 0.7,
	NUDGE = 0.07
}

function var_0_59.stickerSpots()
	local var_32_0, var_32_1, var_32_2, var_32_3 = var_0_59.boardRect()
	local var_32_4 = ("%.1f|%.1f|%.1f|%.1f"):format(var_32_0, var_32_1, var_32_2, var_32_3)

	if var_0_59.spots and var_0_59.spotsKey == var_32_4 then
		return var_0_59.spots
	end

	local var_32_5 = var_0_59.STICKER
	local var_32_6 = require("stickers").stickers
	local var_32_7 = #var_32_6
	local var_32_8 = 1
	local var_32_9 = 0

	for iter_32_0 = 1, math.max(1, var_32_7) do
		local var_32_10 = math.min(var_32_2 / iter_32_0, var_32_3 / math.ceil(var_32_7 / iter_32_0))

		if var_32_9 < var_32_10 then
			var_32_8, var_32_9 = iter_32_0, var_32_10
		end
	end

	local var_32_11 = math.ceil(var_32_7 / var_32_8)
	local var_32_12 = math.min(var_32_5.MAX, var_32_9 * var_32_5.FILL)
	local var_32_13 = math.min(var_32_2 / var_32_8, var_32_12 * var_32_5.SPREAD)
	local var_32_14 = math.min(var_32_3 / var_32_11, var_32_12 * var_32_5.SPREAD)
	local var_32_15 = var_32_1 + var_32_3 / 2 - var_32_14 * var_32_11 / 2
	local var_32_16 = {}

	for iter_32_1, iter_32_2 in ipairs(var_32_6) do
		local var_32_17 = math.floor((iter_32_1 - 1) / var_32_8)
		local var_32_18 = (iter_32_1 - 1) % var_32_8
		local var_32_19 = var_32_17 == var_32_11 - 1 and var_32_7 - var_32_17 * var_32_8 or var_32_8
		local var_32_20 = var_32_0 + var_32_2 / 2 - var_32_13 * var_32_19 / 2
		local var_32_21 = (var_0_0.hash01str(iter_32_2.id, 41) * 2 - 1) * var_32_13 * var_32_5.NUDGE
		local var_32_22 = (var_0_0.hash01str(iter_32_2.id, 43) * 2 - 1) * var_32_14 * var_32_5.NUDGE

		var_32_16[iter_32_1] = {
			cx = var_32_20 + (var_32_18 + 0.5) * var_32_13 + var_32_21,
			cy = var_32_15 + (var_32_17 + 0.5) * var_32_14 + var_32_22,
			r = var_32_12 / 2,
			rot = (var_0_0.hash01str(iter_32_2.id, 23) * 2 - 1) * var_0_47
		}
	end

	var_0_59.spots, var_0_59.spotsKey = var_32_16, var_32_4

	return var_32_16
end

local function var_0_69(arg_33_0)
	if arg_33_0.look then
		return var_0_8.rarityLook(arg_33_0)
	end

	return var_0_8.rarities[var_0_10.tierOf(arg_33_0.id)] or var_0_8.rarities[arg_33_0.rarity] or var_0_8.rarities.common
end

local var_0_70

local function var_0_71()
	if not var_0_70 then
		var_0_70 = love.graphics.newShader("assets/shaders/outline.glsl")
	end

	return var_0_70
end

local var_0_72 = {
	0,
	0,
	0
}

local function var_0_73()
	local var_35_0 = var_0_37()
	local var_35_1 = var_0_72

	if 0.299 * var_35_0[1] + 0.587 * var_35_0[2] + 0.114 * var_35_0[3] < 0.11 then
		var_35_1[1], var_35_1[2], var_35_1[3] = var_35_0[1] + 0.1, var_35_0[2] + 0.11, var_35_0[3] + 0.13
	else
		var_35_1[1], var_35_1[2], var_35_1[3] = var_35_0[1] * 0.22, var_35_0[2] * 0.22, var_35_0[3] * 0.24
	end

	return var_35_1
end

local var_0_74 = {
	0,
	0,
	0
}
local var_0_75 = {}

local function var_0_76()
	var_0_75 = {}

	for iter_36_0, iter_36_1 in ipairs(var_0_21) do
		local var_36_0 = var_0_9.isCaught(iter_36_1.id) and var_0_9.bestTags(iter_36_1.id)

		if type(var_36_0) == "string" then
			local var_36_1

			for iter_36_2 in var_36_0:gmatch("[^+]+") do
				local var_36_2 = iter_36_2:match("^%s*(.-)%s*$")

				if var_0_8.affixById[var_36_2] then
					var_36_1 = var_36_1 or {}
					var_36_1[var_36_2] = true
				end
			end

			var_0_75[iter_36_1.id] = var_36_1
		end
	end
end

local function var_0_77(arg_37_0, arg_37_1, arg_37_2, arg_37_3, arg_37_4, arg_37_5, arg_37_6, arg_37_7, arg_37_8)
	local var_37_0, var_37_1, var_37_2, var_37_3 = var_0_61(arg_37_0, arg_37_6, arg_37_7)

	if not var_37_0 then
		return
	end

	if arg_37_5 then
		love.graphics.setShader(var_0_71())
		love.graphics.setColor(arg_37_5[1], arg_37_5[2], arg_37_5[3], arg_37_4)
		love.graphics.draw(var_37_0, arg_37_1, arg_37_2, arg_37_3, var_37_1, var_37_1, var_37_2, var_37_3)
		love.graphics.setShader()
	else
		love.graphics.setColor(1, 1, 1, arg_37_4)

		local var_37_4 = arg_37_8 and var_0_75[arg_37_0.id]

		if var_37_4 then
			var_0_8.drawTreatedArt(var_37_0, var_37_4, math.floor(var_0_0.hash01str(arg_37_0.id, 31) * 100000), arg_37_1, arg_37_2, arg_37_3, var_37_1, var_37_1, var_37_2, var_37_3)
		else
			love.graphics.draw(var_37_0, arg_37_1, arg_37_2, arg_37_3, var_37_1, var_37_1, var_37_2, var_37_3)
		end
	end

	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_78(arg_38_0, arg_38_1)
	local var_38_0 = var_0_22.spots[arg_38_0]
	local var_38_1 = var_0_54(var_38_0.cy)
	local var_38_2 = var_0_9.isCaught(arg_38_1.id)
	local var_38_3 = var_0_24[arg_38_0] and var_0_24[arg_38_0].hoverT or 0
	local var_38_4 = var_38_3 * 6
	local var_38_5 = var_38_0.base + var_38_0.wob
	local var_38_6 = var_38_0.base + var_38_0.wob * (1 - var_38_3 * 0.8)

	if var_38_2 then
		love.graphics.push()
		love.graphics.translate(2.5, 4)
		var_0_77(arg_38_1, var_38_0.cx, var_38_1, var_38_5, 0.3 * (1 - var_38_3 * 0.25), var_0_74)
		love.graphics.pop()
	end

	var_0_77(arg_38_1, var_38_0.cx, var_38_1 - var_38_4, var_38_6, 1, not var_38_2 and var_0_73() or nil, nil, nil, true)

	if var_38_2 and var_38_3 > 0.01 then
		local var_38_7 = var_0_69(arg_38_1).color

		love.graphics.setBlendMode("add")
		love.graphics.setColor(var_38_7[1], var_38_7[2], var_38_7[3], var_38_3 * 0.22)
		var_0_77(arg_38_1, var_38_0.cx, var_38_1 - var_38_4, var_38_6, var_38_3 * 0.22, nil)
		love.graphics.setBlendMode("alpha")
	end

	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_79(arg_39_0)
	local var_39_0 = var_0_10.cansFor(arg_39_0.id)[1]

	if not var_39_0 then
		return nil
	end

	local var_39_1 = require("magazines")
	local var_39_2 = require("cases").magazineOf[var_39_0.id]

	if var_39_2 and not var_39_1.isOwned(var_39_2) then
		return var_39_1.nameOf(var_39_2), false
	end

	return var_39_0.name, true
end

local function var_0_80(arg_40_0, arg_40_1)
	local var_40_0 = var_0_2.fonts
	local var_40_1 = var_0_22.spots[arg_40_0]
	local var_40_2 = var_0_24[arg_40_0] and var_0_24[arg_40_0].hoverT or 0

	if var_40_2 <= 0.02 then
		return
	end

	local var_40_3 = var_0_9.isCaught(arg_40_1.id)
	local var_40_4 = var_40_3 and arg_40_1.name or "???"

	if not var_40_3 then
		local var_40_5, var_40_6 = var_0_79(arg_40_1)

		if var_40_5 then
			var_40_4 = var_0_13(var_40_6 and "catalog.hint_in" or "catalog.hint_rank", var_40_5)
		end
	end

	love.graphics.setFont(var_40_0.tiny)

	local var_40_7 = var_40_0.tiny:getWidth(var_40_4) + 16
	local var_40_8 = var_40_0.tiny:getHeight() + 8
	local var_40_9 = var_40_1.cx
	local var_40_10 = var_0_54(var_40_1.cy)
	local var_40_11 = var_40_10 - var_40_1.ah / 2 - 10 - var_40_8 / 2

	if var_40_11 - var_40_8 / 2 < var_0_39 + 2 then
		var_40_11 = var_40_10 + var_40_1.ah / 2 + 10 + var_40_8 / 2
	end

	local var_40_12 = var_0_0.easeOutBack(var_0_0.clamp(var_40_2, 0, 1), 2.2)

	love.graphics.push()
	love.graphics.translate(var_40_9, var_40_11)
	love.graphics.scale(var_40_12, var_40_12)
	love.graphics.translate(-var_40_9, -var_40_11)

	local var_40_13 = var_40_9 - var_40_7 / 2
	local var_40_14 = var_40_11 - var_40_8 / 2

	var_0_0.setColor(var_0_0.INK_FILL, 1)
	love.graphics.rectangle("fill", var_40_13, var_40_14, var_40_7, var_40_8)
	math.randomseed(6200 + arg_40_0)

	local var_40_15 = var_40_3 and var_0_69(arg_40_1).color or nil

	if var_40_15 then
		love.graphics.setColor(var_40_15[1], var_40_15[2], var_40_15[3], 0.9)
	else
		var_0_0.setInk(0.45)
	end

	love.graphics.setLineWidth(1.6)
	var_0_1.sketchRect(var_40_13, var_40_14, var_40_7, var_40_8, 0.35, 1)

	if var_40_3 then
		var_0_0.setInk(0.95)
	else
		var_0_0.setInk(0.55)
	end

	love.graphics.printf(var_40_4, var_40_13, var_40_14 + 4, var_40_7, "center")
	love.graphics.pop()
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_81(arg_41_0, arg_41_1)
	if not var_0_9.isNew(arg_41_1.id) then
		return
	end

	local var_41_0 = var_0_2.images.newFish

	if not var_41_0 then
		return
	end

	local var_41_1 = var_0_2.fonts
	local var_41_2 = var_0_22.spots[arg_41_0]
	local var_41_3 = var_0_24[arg_41_0] and var_0_24[arg_41_0].hoverT or 0
	local var_41_4 = 40
	local var_41_5 = var_41_2.cx + var_41_2.aw / 2 - 6
	local var_41_6 = math.max(var_0_54(var_41_2.cy) - var_41_3 * 6 - var_41_2.ah / 2 + 4, var_0_39 + var_41_4 / 2 + 2)
	local var_41_7 = 1 + 0.06 * math.sin(var_0_20 * 4 + arg_41_0)
	local var_41_8, var_41_9 = var_41_0:getDimensions()
	local var_41_10 = var_41_4 / math.max(var_41_8, var_41_9) * var_41_7

	love.graphics.push()
	love.graphics.translate(math.floor(var_41_5), math.floor(var_41_6))
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_41_0, 0, 0, var_0_20 * 0.6 + arg_41_0, var_41_10, var_41_10, var_41_8 / 2, var_41_9 / 2)

	local var_41_11 = var_0_13("catalog.new")

	love.graphics.rotate(0.18)
	love.graphics.scale(var_41_7, var_41_7)
	love.graphics.setFont(var_41_1.tiny)
	love.graphics.setColor(0.1, 0.08, 0.04, 1)
	love.graphics.print(var_41_11, math.floor(-var_41_1.tiny:getWidth(var_41_11) / 2), math.floor(-var_41_1.tiny:getHeight() / 2))
	love.graphics.pop()
	love.graphics.setColor(1, 1, 1, 1)
end

local var_0_82 = 24
local var_0_83 = 10
local var_0_84 = 6
local var_0_85 = 6
local var_0_86 = " + "
local var_0_87 = 0.38
local var_0_88 = var_0_0.MUTED

local function var_0_89(arg_42_0)
	local var_42_0 = {}

	if not arg_42_0 then
		return var_42_0
	end

	arg_42_0 = tostring(arg_42_0)

	local var_42_1 = require("stickers")
	local var_42_2 = require("signatures")
	local var_42_3 = var_0_2.fonts.small
	local var_42_4 = 1
	local var_42_5 = 0

	while true do
		local var_42_6, var_42_7 = arg_42_0:find(var_0_86, var_42_4, true)
		local var_42_8 = var_42_6 and arg_42_0:sub(var_42_4, var_42_6 - 1) or arg_42_0:sub(var_42_4)

		if var_42_8 ~= "" then
			local var_42_9 = var_0_8.affixById[var_42_8]
			local var_42_10 = not var_42_9 and var_42_1.byId[var_42_8] or nil
			local var_42_11 = not var_42_9 and not var_42_10 and var_42_2.byId[var_42_8] or nil
			local var_42_12 = var_42_9 and var_42_9.name or var_42_10 and var_42_10.name or var_42_11 and var_42_11.name or var_42_8

			if var_42_10 then
				var_42_5 = var_42_5 + 1
			end

			var_42_0[#var_42_0 + 1] = {
				name = var_42_12,
				col = var_42_9 and var_42_9.color or var_42_10 and var_42_10.bg or var_42_11 and var_42_11.color or var_0_88,
				w = var_42_3:getWidth(var_42_12) + var_0_83 * 2,
				affix = var_42_9,
				sticker = var_42_10,
				signer = var_42_11,
				slot = var_42_10 and var_42_5 or nil
			}
		end

		if not var_42_6 then
			break
		end

		var_42_4 = var_42_7 + 1
	end

	return var_42_0
end

local function var_0_90(arg_43_0, arg_43_1)
	local var_43_0 = {}
	local var_43_1 = {}
	local var_43_2 = 0

	for iter_43_0, iter_43_1 in ipairs(arg_43_0) do
		local var_43_3 = iter_43_1.w + (#var_43_1 > 0 and var_0_84 or 0)

		if #var_43_1 > 0 and arg_43_1 < var_43_2 + var_43_3 then
			var_43_0[#var_43_0 + 1] = {
				items = var_43_1,
				w = var_43_2
			}
			var_43_1, var_43_2, var_43_3 = {}, 0, iter_43_1.w
		end

		var_43_1[#var_43_1 + 1] = iter_43_1
		var_43_2 = var_43_2 + var_43_3
	end

	if #var_43_1 > 0 then
		var_43_0[#var_43_0 + 1] = {
			items = var_43_1,
			w = var_43_2
		}
	end

	return var_43_0
end

local var_0_91 = 30
local var_0_92 = 26
local var_0_93 = 22
local var_0_94 = {}
local var_0_95 = {
	MAX_W = 880,
	SIDE = 96,
	STAGE_H = 300,
	INFO_GAP = 14,
	INFO_PAD = 14,
	INFO_W = 290,
	MIN_W = 560,
	L = {},
	desc = function(arg_44_0)
		return var_0_9.isCaught(arg_44_0.id) and (arg_44_0.desc or "") or var_0_13("catalog.not_landed")
	end,
	foundLine = function(arg_45_0)
		local var_45_0, var_45_1 = var_0_79(arg_45_0)

		if not var_45_0 then
			return nil
		end

		return var_0_13(var_45_1 and "catalog.found_in" or "catalog.found_rank", var_45_0)
	end,
	canSize = function(arg_46_0)
		local var_46_0 = var_0_8.spriteForId(arg_46_0.id)

		if not var_46_0 then
			return nil
		end

		local var_46_1, var_46_2 = var_46_0:getDimensions()
		local var_46_3 = var_0_2.spriteBounds[var_46_0] or {
			y = 0,
			x = 0,
			w = var_46_1,
			h = var_46_2
		}
		local var_46_4 = var_0_8.SLOT_SIZE * 0.96 / var_46_2 * var_0_8.HORIZONTAL_SCALE * (arg_46_0.size or 1)

		return math.max(1, var_46_3.w * var_46_4), math.max(1, var_46_3.h * var_46_4)
	end,
	textH = function(arg_47_0, arg_47_1, arg_47_2)
		local var_47_0, var_47_1 = arg_47_0:getWrap(arg_47_1, arg_47_2)

		return math.max(1, #var_47_1) * arg_47_0:getHeight()
	end
}

function var_0_95.marks(arg_48_0)
	if var_0_95.markId ~= arg_48_0.id then
		var_0_95.markId = arg_48_0.id
		var_0_95.markList = var_0_89(var_0_9.isCaught(arg_48_0.id) and var_0_9.bestTags(arg_48_0.id) or nil)
	end

	return var_0_95.markList
end

function var_0_95.markAt(arg_49_0, arg_49_1, arg_49_2)
	for iter_49_0, iter_49_1 in ipairs(var_0_95.marks(arg_49_0)) do
		if iter_49_1.x and (iter_49_1.affix or iter_49_1.sticker or iter_49_1.signer) and var_0_0.pointIn(arg_49_1, arg_49_2, iter_49_1.x, iter_49_1.y, iter_49_1.w, var_0_82) then
			return iter_49_1
		end
	end

	return nil
end

function var_0_95.drawChip(arg_50_0)
	local var_50_0 = var_0_2.fonts.small
	local var_50_1 = arg_50_0.col
	local var_50_2 = arg_50_0.x
	local var_50_3 = arg_50_0.y
	local var_50_4 = arg_50_0.w
	local var_50_5 = arg_50_0.hv or 0
	local var_50_6 = arg_50_0.pop or 0
	local var_50_7 = 1 + 0.05 * var_50_5 + 0.16 * var_50_6
	local var_50_8 = var_50_2 + var_50_4 / 2
	local var_50_9 = var_50_3 + var_0_82 / 2

	love.graphics.push()
	love.graphics.translate(var_50_8, var_50_9)
	love.graphics.scale(var_50_7, var_50_7)
	love.graphics.translate(-var_50_8, -var_50_9)
	love.graphics.setFont(var_50_0)
	love.graphics.setLineWidth(1.4)

	local var_50_10 = math.floor(var_50_3 + (var_0_82 - var_50_0:getHeight()) / 2 + 0.5)

	if arg_50_0.off then
		love.graphics.setColor(0, 0, 0, 0.3)
		love.graphics.rectangle("fill", var_50_2, var_50_3, var_50_4, var_0_82, 6, 6)
		var_0_0.setColor(var_0_0.readable(var_50_1), 0.25 + 0.3 * var_50_5)
		love.graphics.rectangle("line", var_50_2 + 0.5, var_50_3 + 0.5, var_50_4 - 1, var_0_82 - 1, 6, 6)
		var_0_0.setInk(0.34 + 0.22 * var_50_5)
		love.graphics.printf(arg_50_0.name, var_50_2, var_50_10, var_50_4, "center")
	else
		local var_50_11 = var_0_87 + 0.12 * var_50_5

		love.graphics.setColor(var_0_0.lerp(var_0_0.INK_FILL[1], var_50_1[1], var_50_11), var_0_0.lerp(var_0_0.INK_FILL[2], var_50_1[2], var_50_11), var_0_0.lerp(var_0_0.INK_FILL[3], var_50_1[3], var_50_11), 1)
		love.graphics.rectangle("fill", var_50_2, var_50_3, var_50_4, var_0_82, 6, 6)
		var_0_0.setColor(var_0_0.readable(var_50_1), 0.55 + 0.4 * var_50_5)
		love.graphics.rectangle("line", var_50_2 + 0.5, var_50_3 + 0.5, var_50_4 - 1, var_0_82 - 1, 6, 6)
		var_0_0.setInk(0.96)
		love.graphics.printf(arg_50_0.name, var_50_2, var_50_10, var_50_4, "center")
	end

	love.graphics.setLineWidth(1.6)
	love.graphics.pop()
end

function var_0_95.statRow(arg_51_0, arg_51_1, arg_51_2, arg_51_3, arg_51_4, arg_51_5)
	local var_51_0 = var_0_2.fonts.small
	local var_51_1 = var_51_0:getHeight() + 8

	love.graphics.setColor(0, 0, 0, 0.26)
	love.graphics.rectangle("fill", arg_51_0, arg_51_1, arg_51_2, var_51_1, 5, 5)
	love.graphics.setFont(var_51_0)
	var_0_0.setInk(0.62)
	love.graphics.print(arg_51_3, arg_51_0 + 9, arg_51_1 + 4)
	var_0_0.setColor(arg_51_5, 1)
	love.graphics.print(arg_51_4, arg_51_0 + arg_51_2 - 9 - var_51_0:getWidth(arg_51_4), arg_51_1 + 4)

	return arg_51_1 + var_51_1
end

function var_0_95.infoH(arg_52_0, arg_52_1)
	local var_52_0 = var_0_2.fonts
	local var_52_1 = var_0_95.textH(var_52_0.body, var_0_95.desc(arg_52_0), arg_52_1) + 8

	if not var_0_9.isCaught(arg_52_0.id) then
		return var_52_1
	end

	local var_52_2 = var_0_95.marks(arg_52_0)

	return var_52_1 + 10 + 2 * (var_52_0.small:getHeight() + 8) + 4 + 12 + var_52_0.tiny:getHeight() + 6 + var_52_0.med:getHeight() + 8 + math.max(1, #var_0_90(var_52_2, arg_52_1)) * (var_0_82 + var_0_85)
end

function var_0_95.layout(arg_53_0)
	local var_53_0 = var_0_95.L
	local var_53_1 = var_0_0.clamp(var_0_15 - 2 * var_0_95.SIDE, var_0_95.MIN_W, var_0_95.MAX_W)
	local var_53_2 = var_0_95.INFO_W
	local var_53_3 = var_53_2 - var_0_95.INFO_PAD * 2
	local var_53_4 = math.max(var_0_95.STAGE_H, var_0_95.infoH(arg_53_0, var_53_3) + var_0_95.INFO_PAD * 2)
	local var_53_5 = var_0_91 / 2 + 12 + var_53_4 + var_0_92 / 2 + 14

	var_53_0.px, var_53_0.py, var_53_0.pw, var_53_0.ph = (var_0_15 - var_53_1) / 2, (var_0_16 - var_53_5) / 2 - 6, var_53_1, var_53_5
	var_53_0.sx, var_53_0.sy = var_53_0.px + var_0_93, var_53_0.py + var_0_91 / 2 + 12
	var_53_0.sw, var_53_0.sh = var_53_1 - var_0_93 * 2 - var_0_95.INFO_GAP - var_53_2, var_53_4
	var_53_0.cx, var_53_0.cw = var_53_0.sx + var_53_0.sw + var_0_95.INFO_GAP, var_53_2
	var_53_0.ix, var_53_0.iw = var_53_0.cx + var_0_95.INFO_PAD, var_53_3

	return var_53_0
end

local function var_0_96(arg_54_0)
	local var_54_0 = var_0_95.layout(arg_54_0)

	return var_54_0.px, var_54_0.py, var_54_0.pw, var_54_0.ph
end

local var_0_97 = {
	GAP = 8,
	D = 28,
	NAMES = {
		"catalog.medal_bronze",
		"catalog.medal_silver",
		"catalog.medal_gold"
	},
	COL = {
		{
			0.85,
			0.55,
			0.34
		},
		{
			0.8,
			0.84,
			0.89
		},
		{
			0.98,
			0.76,
			0.32
		}
	},
	hv = {
		0,
		0,
		0
	}
}

function var_0_97.centre(arg_55_0, arg_55_1)
	local var_55_0 = var_0_95.layout(arg_55_0)
	local var_55_1 = var_0_97.D + var_0_97.GAP

	return var_55_0.cx + var_55_0.cw / 2 + (arg_55_1 - 2) * var_55_1, var_55_0.py + var_55_0.ph
end

function var_0_97.update(arg_56_0, arg_56_1)
	local var_56_0 = var_0_97.hover

	var_0_97.hover = nil

	if arg_56_1 and var_0_9.isCaught(arg_56_1.id) and var_0_10.hasMedals(arg_56_1.id) and var_0_34 >= var_0_35 then
		local var_56_1 = var_0_97.D / 2 + 2

		for iter_56_0 = 1, 3 do
			local var_56_2, var_56_3 = var_0_97.centre(arg_56_1, iter_56_0)

			if (var_0_17.x - var_56_2)^2 + (var_0_17.y - var_56_3)^2 <= var_56_1 * var_56_1 then
				var_0_97.hover = iter_56_0
			end
		end
	end

	if var_0_97.hover and var_0_97.hover ~= var_56_0 then
		var_0_2.playSfx(var_0_2.sounds.btnHover, true)
	end

	for iter_56_1 = 1, 3 do
		var_0_97.hv[iter_56_1] = var_0_0.approach(var_0_97.hv[iter_56_1], var_0_97.hover == iter_56_1 and 1 or 0, 16, arg_56_0)
	end
end

function var_0_97.draw(arg_57_0)
	local var_57_0 = var_0_10.mastery(arg_57_0.id)
	local var_57_1 = var_0_97.D / 2

	love.graphics.setLineWidth(1.6)

	for iter_57_0 = 1, 3 do
		local var_57_2, var_57_3 = var_0_97.centre(arg_57_0, iter_57_0)
		local var_57_4 = var_0_97.hv[iter_57_0]
		local var_57_5 = 1 + 0.14 * var_0_0.easeOutBack(var_57_4, 2)

		love.graphics.push()
		love.graphics.translate(var_57_2, var_57_3)
		love.graphics.scale(var_57_5, var_57_5)
		love.graphics.setColor(0, 0, 0, 0.3)
		love.graphics.circle("fill", 1.5, 2.5, var_57_1)

		if iter_57_0 <= var_57_0 then
			local var_57_6 = var_0_2.images.masteryMedals[iter_57_0]
			local var_57_7 = var_0_2.spriteBounds[var_57_6]
			local var_57_8 = var_0_97.D / (var_57_7 and var_57_7.h or var_57_6:getHeight())

			love.graphics.setColor(1, 1, 1, 1)
			love.graphics.draw(var_57_6, 0, 0, 0, var_57_8, var_57_8, var_57_7 and var_57_7.x + var_57_7.w / 2 or var_57_6:getWidth() / 2, var_57_7 and var_57_7.y + var_57_7.h / 2 or var_57_6:getHeight() / 2)
		else
			var_0_0.setColor(var_0_0.INK_FILL, 1)
			love.graphics.circle("fill", 0, 0, var_57_1)
			love.graphics.setColor(0, 0, 0, 0.3)
			love.graphics.circle("fill", 0, 0, var_57_1 - 4)
			var_0_0.setInk(0.28 + 0.3 * var_57_4)
			love.graphics.circle("line", 0, 0, var_57_1 - 0.8)
		end

		love.graphics.pop()
	end

	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_97.drawTip(arg_58_0)
	local var_58_0 = var_0_97.hover

	if not var_58_0 then
		return
	end

	local var_58_1 = var_0_10.thresholds(arg_58_0.id)[var_58_0]
	local var_58_2 = var_0_9.caught(arg_58_0.id)
	local var_58_3 = var_0_13("catalog.medal_tip", var_0_13(var_0_97.NAMES[var_58_0]), math.min(var_58_2, var_58_1), var_58_1)
	local var_58_4, var_58_5 = var_0_97.centre(arg_58_0, var_58_0)
	local var_58_6 = var_0_97.D / 2 + 20
	local var_58_7 = var_58_5 + var_58_6

	if var_58_7 + 16 > var_0_16 - var_0_51.BOTTOM then
		var_58_7 = var_58_5 - var_58_6
	end

	require("tinshop").drawHoverChip(var_58_3, var_58_4, var_58_7, var_0_97.hv[var_58_0], var_58_0, var_58_0 <= var_0_10.mastery(arg_58_0.id) and var_0_97.COL[var_58_0] or nil)
	love.graphics.setColor(1, 1, 1, 1)
end

local var_0_98 = {
	FIT_W = 0.86,
	ZOOM_MAX = 1,
	held = false,
	accum = 0,
	THROW = 0.7,
	FIT_H = 0.7
}

function var_0_98.clear()
	if not var_0_98.id then
		return
	end

	var_0_98.f, var_0_98.id, var_0_98.list, var_0_98.held = nil, nil, nil, false
	var_0_98.hoverMark, var_0_95.markId = nil

	require("fishloop").stop()
	require("fishbend").hush()
end

function var_0_98.make(arg_60_0)
	var_0_98.clear()

	var_0_98.id = arg_60_0.id

	local var_60_0 = var_0_8.spriteForId(arg_60_0.id)

	if not var_60_0 then
		return
	end

	local var_60_1 = {}

	for iter_60_0, iter_60_1 in ipairs(var_0_95.marks(arg_60_0)) do
		if iter_60_1.sticker then
			var_60_1[#var_60_1 + 1] = iter_60_1.sticker
		end
	end

	local var_60_2, var_60_3 = var_60_0:getDimensions()
	local var_60_4 = var_0_2.spriteBounds[var_60_0] or {
		y = 0,
		x = 0,
		w = var_60_2,
		h = var_60_3
	}
	local var_60_5 = var_0_8.SLOT_SIZE * 0.96 / var_60_3 * var_0_8.HORIZONTAL_SCALE * (arg_60_0.size or 1)

	var_0_98.halfW, var_0_98.halfH = math.max(1, var_60_4.w / 2 * var_60_5), math.max(1, var_60_4.h / 2 * var_60_5)
	var_0_98.f = {
		faceDown = false,
		mode = "atSlot",
		dragDY = 0,
		dragDX = 0,
		flipped = true,
		tiltPointerX = 0.5,
		tiltT = 0,
		tiltPointerY = 0.5,
		atSlotTime = 1,
		spinV = 0,
		dragRot = 0,
		flipT = 1,
		flipping = false,
		flipSign = 1,
		facing = -1,
		showHalo = true,
		type = arg_60_0,
		affixes = {},
		stickers = var_60_1,
		value = var_0_9.best(arg_60_0.id) or 0,
		seed = math.floor(var_0_0.hash01str(arg_60_0.id, 31) * 100000),
		openedAt = love.timer.getTime() - 1,
		x = -(var_60_4.x + var_60_4.w / 2 - var_60_2 / 2) * var_60_5,
		y = -(var_60_4.y + var_60_4.h / 2 - var_60_3 / 2) * var_60_5
	}
	var_0_98.list = {
		var_0_98.f
	}
	var_0_98.accum, var_0_98.held = 0, false

	var_0_98.dress()
end

function var_0_98.dress()
	local var_61_0 = var_0_98.f

	if not var_61_0 then
		return
	end

	local var_61_1 = {}
	local var_61_2 = {}
	local var_61_3

	for iter_61_0, iter_61_1 in ipairs(var_0_95.marks(var_61_0.type)) do
		if iter_61_1.affix then
			if not iter_61_1.off then
				var_61_1[iter_61_1.affix.id] = true
			end
		elseif iter_61_1.sticker then
			if iter_61_1.off then
				var_61_2[iter_61_1.slot] = true
			end
		elseif iter_61_1.signer and not iter_61_1.off then
			var_61_3 = iter_61_1.signer
		end
	end

	local var_61_4 = {}

	for iter_61_2, iter_61_3 in ipairs(var_0_8.affixes) do
		if var_61_1[iter_61_3.id] then
			var_61_4[#var_61_4 + 1] = iter_61_3
		end
	end

	var_61_0.affixes = var_0_8.indexAffixes(var_61_4)
	var_61_0.signature = var_61_3
	var_61_0.stickerHidden = var_61_2
	var_61_0.stickerFlip = nil
end

function var_0_98.markAt(arg_62_0, arg_62_1)
	if not var_0_98.f or require("input").mode() ~= "mouse" then
		return nil
	end

	return var_0_95.markAt(var_0_98.f.type, arg_62_0, arg_62_1)
end

function var_0_98.toggle(arg_63_0)
	arg_63_0.off = not arg_63_0.off or nil
	arg_63_0.pop = 1

	var_0_98.dress()
	var_0_2.playSfx(var_0_2.sounds.btnClick, true, arg_63_0.off and 0.5 or 0.8)
end

function var_0_98.place(arg_64_0)
	var_0_98.cx, var_0_98.cy = arg_64_0.sx + arg_64_0.sw / 2, arg_64_0.sy + arg_64_0.sh / 2
	var_0_98.k = math.min(arg_64_0.sw * var_0_98.FIT_W / (2 * var_0_98.halfW), arg_64_0.sh * var_0_98.FIT_H / (2 * var_0_98.halfH), var_0_98.ZOOM_MAX)
end

function var_0_98.toWorld(arg_65_0, arg_65_1)
	return (arg_65_0 - var_0_98.cx) / var_0_98.k, (arg_65_1 - var_0_98.cy) / var_0_98.k
end

function var_0_98.over(arg_66_0, arg_66_1)
	if not var_0_98.f or not var_0_98.k or require("input").mode() ~= "mouse" then
		return false
	end

	return require("grab").isOver(var_0_98.f, var_0_98.toWorld(arg_66_0, arg_66_1))
end

function var_0_98.grab(arg_67_0, arg_67_1)
	local var_67_0 = var_0_98.f
	local var_67_1, var_67_2 = var_0_98.toWorld(arg_67_0, arg_67_1)

	var_67_0.grabLX, var_67_0.grabLY = require("grab").fishLocal(var_67_0, var_67_1, var_67_2)
	var_67_0.pinX, var_67_0.pinY = var_67_1, var_67_2
	var_67_0.pinVX, var_67_0.pinVY = 0, 0
	var_67_0.grabSX, var_67_0.grabSY = arg_67_0, arg_67_1
	var_67_0.grabT, var_67_0.grabMoved = 0, false
	var_0_98.held = true
end

function var_0_98.release()
	local var_68_0 = var_0_98.f
	local var_68_1 = var_0_98.held

	var_0_98.held = false

	if not var_68_0 or not var_68_1 then
		return
	end

	if not var_68_0.grabMoved then
		if not var_68_0.flipping then
			var_68_0.flipping, var_68_0.flipT = true, 0
		end

		return
	end

	local var_68_2, var_68_3 = require("grab").throwOf(var_68_0)

	var_68_0.dragVX, var_68_0.dragVY = var_68_2 * var_0_98.THROW, var_68_3 * var_0_98.THROW

	var_0_2.playSfx(var_0_2.sounds.fishPlop, true, 0.3)
end

function var_0_98.update(arg_69_0)
	var_0_98.hoverMark = nil

	local var_69_0 = var_0_33 and var_0_21[var_0_33]

	if not var_69_0 or not var_0_9.isCaught(var_69_0.id) then
		var_0_98.clear()

		return
	end

	if var_0_98.id ~= var_69_0.id then
		var_0_98.make(var_69_0)
	end

	local var_69_1 = var_0_98.f

	if not var_69_1 then
		return
	end

	local var_69_2 = var_0_95.layout(var_69_0)

	var_0_98.place(var_69_2)

	local var_69_3 = not var_0_98.held and var_0_98.markAt(var_0_17.x, var_0_17.y) or nil

	var_0_98.hoverMark = var_69_3

	for iter_69_0, iter_69_1 in ipairs(var_0_95.marks(var_69_0)) do
		iter_69_1.hv = var_0_0.approach(iter_69_1.hv or 0, iter_69_1 == var_69_3 and 1 or 0, 16, arg_69_0)
		iter_69_1.pop = math.max(0, (iter_69_1.pop or 0) - arg_69_0 * 7)
	end

	local var_69_4 = var_0_0.pointIn(var_0_17.x, var_0_17.y, var_69_2.sx, var_69_2.sy, var_69_2.sw, var_69_2.sh)

	if var_69_4 then
		var_69_1.tiltPointerX = var_0_0.clamp((var_0_17.x - var_69_2.sx) / var_69_2.sw, 0, 1)
		var_69_1.tiltPointerY = var_0_0.clamp((var_0_17.y - var_69_2.sy) / var_69_2.sh, 0, 1)
	end

	if var_0_98.held and (not love.mouse.isDown(1) or require("input").mode() ~= "mouse") then
		var_0_98.release()
	end

	var_69_1.tiltT = var_0_0.approach(var_69_1.tiltT or 0, (var_0_98.held or var_69_4) and 1 or 0, 12, arg_69_0)

	local var_69_5 = require("grab")
	local var_69_6 = require("fishbend")
	local var_69_7 = var_69_5.FIXED
	local var_69_8, var_69_9 = var_69_5.halfExtents()
	local var_69_10, var_69_11 = var_0_98.toWorld(var_0_17.x, var_0_17.y)

	var_0_98.accum = math.min(var_0_98.accum + arg_69_0, 0.1)

	while var_69_7 <= var_0_98.accum do
		var_0_98.accum = var_0_98.accum - var_69_7

		var_0_8.stepPuff(var_69_1, var_69_7, var_0_98.held)

		if var_0_98.held then
			var_69_5.clickTick(var_69_1, var_0_17.x, var_0_17.y)

			var_69_1.holdT = math.min(1, (var_69_1.holdT or 0) + var_69_7 * 10)

			var_69_5.swing(var_69_1, var_69_8, var_69_9, var_69_10, var_69_11)

			if var_69_0.bendy then
				var_69_6.step(var_69_1, true, var_69_7)
			end
		else
			var_69_1.holdT = math.max(0, (var_69_1.holdT or 0) - var_69_7 * 6)

			if var_69_0.bendy and var_69_1.bendL then
				var_69_6.step(var_69_1, false, var_69_7)
			end

			if var_69_1.dragDX ~= 0 or var_69_1.dragDY ~= 0 or var_69_1.dragRot ~= 0 then
				var_69_5.springHome(var_69_1)
			end
		end

		var_69_1.atSlotTime = var_69_1.atSlotTime + var_69_7

		var_0_8.stepFlip(var_69_1, var_69_7)
	end

	require("fishloop").update(arg_69_0, var_0_98.list, true, var_0_98.held and var_69_1 or nil)
end

function var_0_98.draw(arg_70_0, arg_70_1)
	local var_70_0 = var_0_98.f

	if not var_70_0 or not var_0_98.k or var_0_98.id ~= arg_70_0.id then
		return
	end

	local var_70_1 = var_0_95.layout(arg_70_0)
	local var_70_2 = var_70_1.px + var_70_1.pw / 2
	local var_70_3 = var_70_1.py + var_70_1.ph / 2

	love.graphics.push()
	love.graphics.translate(var_70_2, var_70_3)
	love.graphics.scale(arg_70_1, arg_70_1)
	love.graphics.translate(var_0_98.cx - var_70_2, var_0_98.cy - var_70_3)
	love.graphics.scale(var_0_98.k, var_0_98.k)
	var_0_8.drawSlot(var_70_0)
	love.graphics.pop()
	love.graphics.setShader()
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_99(arg_71_0, arg_71_1, arg_71_2, arg_71_3, arg_71_4, arg_71_5, arg_71_6)
	local var_71_0 = arg_71_0 - arg_71_2 / 2
	local var_71_1 = arg_71_1 - arg_71_3 / 2

	if arg_71_5 then
		var_0_0.setColor(arg_71_4, 1)
	else
		var_0_0.setColor(var_0_0.INK_FILL, 1)
	end

	love.graphics.rectangle("fill", var_71_0, var_71_1, arg_71_2, arg_71_3)
	math.randomseed(arg_71_6)

	if arg_71_5 then
		var_0_0.setColor(arg_71_4, 1)
	else
		var_0_0.setColor(arg_71_4, 0.85)
	end

	love.graphics.setLineWidth(2)
	var_0_1.sketchRect(var_71_0, var_71_1, arg_71_2, arg_71_3, 0.4, 2)
	love.graphics.setLineWidth(1.6)

	return var_71_0, var_71_1
end

local function var_0_100(arg_72_0, arg_72_1, arg_72_2, arg_72_3, arg_72_4, arg_72_5)
	local var_72_0 = var_0_2.fonts

	love.graphics.setFont(var_72_0.tiny)
	var_0_0.setInk(0.45)
	love.graphics.printf(arg_72_3, arg_72_0, arg_72_1, arg_72_2, "center")

	local var_72_1 = arg_72_1 + var_72_0.tiny:getHeight() + 3
	local var_72_2 = var_72_0.small:getHeight() + 7

	love.graphics.setColor(0, 0, 0, 0.28)
	love.graphics.rectangle("fill", arg_72_0, var_72_1, arg_72_2, var_72_2, 5, 5)
	love.graphics.setFont(var_72_0.small)
	var_0_0.setColor(arg_72_5 or var_0_36, 1)
	love.graphics.printf(arg_72_4, arg_72_0, var_72_1 + 4, arg_72_2, "center")

	return var_72_1 + var_72_2
end

local function var_0_101(arg_73_0, arg_73_1, arg_73_2, arg_73_3, arg_73_4)
	local var_73_0 = var_0_2.fonts

	love.graphics.setFont(var_73_0.tiny)
	var_0_0.setInk(0.45)
	love.graphics.print(arg_73_0, arg_73_1, arg_73_2)

	local var_73_1 = arg_73_1 + var_73_0.tiny:getWidth(arg_73_0) + 8
	local var_73_2 = arg_73_2 + var_73_0.tiny:getHeight() / 2

	var_0_0.setInk(0.14)
	love.graphics.setLineWidth(1.4)
	math.randomseed(arg_73_4)
	var_0_1.sketchLine(var_73_1, var_73_2, arg_73_1 + arg_73_3, var_73_2, 0.4, 1)
	love.graphics.setLineWidth(1.6)

	return arg_73_2 + var_73_0.tiny:getHeight() + 6
end

local function var_0_102(arg_74_0, arg_74_1, arg_74_2, arg_74_3)
	local var_74_0 = var_0_2.fonts

	var_0_0.setInk(0.14)
	love.graphics.setLineWidth(1.4)
	math.randomseed(5199)
	var_0_1.sketchLine(arg_74_1, arg_74_3, arg_74_1 + arg_74_2, arg_74_3, 0.4, 1)
	love.graphics.setLineWidth(1.6)

	arg_74_3 = arg_74_3 + 10
	arg_74_3 = var_0_95.statRow(arg_74_1, arg_74_3, arg_74_2, var_0_13("catalog.base_value"), var_0_0.money(arg_74_0.value) .. "¢", var_0_36) + 4
	arg_74_3 = var_0_95.statRow(arg_74_1, arg_74_3, arg_74_2, var_0_13("catalog.landed"), tostring(var_0_9.caught(arg_74_0.id)), var_0_0.INK) + 12

	local var_74_1 = var_0_9.best(arg_74_0.id)

	arg_74_3 = var_0_101(var_0_13("catalog.best_pull"), arg_74_1, arg_74_3, arg_74_2, 5201)

	if not var_74_1 or not (var_74_1 > 0) then
		love.graphics.setFont(var_74_0.small)
		var_0_0.setInk(0.45)
		love.graphics.print(var_0_13("catalog.not_landed"), arg_74_1, arg_74_3 + 4)

		return
	end

	love.graphics.setFont(var_74_0.med)
	var_0_0.setColor(var_0_36, 1)
	love.graphics.print(var_0_0.money(var_74_1) .. "¢", arg_74_1, arg_74_3)

	arg_74_3 = arg_74_3 + var_74_0.med:getHeight() + 8

	local var_74_2 = var_0_95.marks(arg_74_0)

	if #var_74_2 == 0 then
		love.graphics.setFont(var_74_0.small)
		var_0_0.setInk(0.5)
		love.graphics.print(var_0_13("catalog.clean_fish"), arg_74_1, arg_74_3 + 2)

		return
	end

	for iter_74_0, iter_74_1 in ipairs(var_0_90(var_74_2, arg_74_2)) do
		local var_74_3 = arg_74_1

		for iter_74_2, iter_74_3 in ipairs(iter_74_1.items) do
			iter_74_3.x, iter_74_3.y = var_74_3, arg_74_3

			var_0_95.drawChip(iter_74_3)

			var_74_3 = var_74_3 + iter_74_3.w + var_0_84
		end

		arg_74_3 = arg_74_3 + var_0_82 + var_0_85
	end
end

local function var_0_103(arg_75_0)
	local var_75_0 = var_0_2.fonts
	local var_75_1 = var_0_0.easeOutBack(var_0_0.clamp(var_0_34 / var_0_35, 0, 1), 1.9)
	local var_75_2, var_75_3, var_75_4, var_75_5 = var_0_96(arg_75_0)
	local var_75_6 = var_75_2 + var_75_4 / 2
	local var_75_7 = var_75_3 + var_75_5 / 2
	local var_75_8 = var_0_69(arg_75_0)
	local var_75_9 = var_0_9.isCaught(arg_75_0.id)

	love.graphics.setColor(0, 0, 0, 0.66 * math.min(1, var_0_34 / var_0_35))
	love.graphics.rectangle("fill", 0, 0, var_0_15, var_0_16)
	love.graphics.push()
	love.graphics.translate(var_75_6, var_75_7)
	love.graphics.scale(var_75_1, var_75_1)
	love.graphics.translate(-var_75_6, -var_75_7)
	var_0_0.setColor(var_0_0.INK_FILL, 0.97)
	love.graphics.rectangle("fill", var_75_2, var_75_3, var_75_4, var_75_5)
	var_0_11.draw(var_0_2.images.cashPattern, var_0_94, "specimen", var_75_2 + 8, var_75_3 + 8, var_75_4 - 16, var_75_5 - 16, 0.4, nil, true)
	math.randomseed(5150)
	var_0_0.setColor(var_75_8.color, 0.7)
	love.graphics.setLineWidth(2.2)
	var_0_1.sketchRect(var_75_2, var_75_3, var_75_4, var_75_5, 0.5, 2)
	love.graphics.setLineWidth(1.6)

	local var_75_10 = var_0_95.layout(arg_75_0)
	local var_75_11 = var_75_10.ix
	local var_75_12 = var_75_10.iw
	local var_75_13 = var_75_10.sy

	love.graphics.setColor(0, 0, 0, 0.3)
	love.graphics.rectangle("fill", var_75_10.sx, var_75_10.sy, var_75_10.sw, var_75_10.sh)
	math.randomseed(5177)
	var_0_0.setInk(0.13)
	love.graphics.setLineWidth(1.6)
	var_0_1.sketchRect(var_75_10.sx, var_75_10.sy, var_75_10.sw, var_75_10.sh, 0.45, 1)

	if not var_75_9 then
		local var_75_14, var_75_15 = var_0_95.canSize(arg_75_0)

		if var_75_14 then
			local var_75_16 = math.min(var_0_98.ZOOM_MAX, var_75_10.sw * var_0_98.FIT_W / var_75_14, var_75_10.sh * var_0_98.FIT_H / var_75_15)

			var_0_77(arg_75_0, var_75_10.sx + var_75_10.sw / 2, var_75_10.sy + var_75_10.sh / 2, 0.045 * math.sin(var_0_20 * 0.9), 1, var_0_73(), var_75_14 * var_75_16, var_75_15 * var_75_16)
		end
	end

	local var_75_17 = var_0_95.foundLine(arg_75_0)

	if var_75_17 then
		local var_75_18 = var_75_10.sw - 24

		love.graphics.setFont(var_75_0.tiny)
		var_0_0.setInk(0.5)
		love.graphics.printf(var_75_17, var_75_10.sx + 12, var_75_10.sy + var_75_10.sh - 10 - var_0_95.textH(var_75_0.tiny, var_75_17, var_75_18), var_75_18, "center")
	end

	love.graphics.setColor(0, 0, 0, 0.3)
	love.graphics.rectangle("fill", var_75_10.cx, var_75_10.sy, var_75_10.cw, var_75_10.sh)
	math.randomseed(5178)
	var_0_0.setInk(0.13)
	love.graphics.setLineWidth(1.6)
	var_0_1.sketchRect(var_75_10.cx, var_75_10.sy, var_75_10.cw, var_75_10.sh, 0.45, 1)

	local var_75_19 = var_75_13 + var_0_95.INFO_PAD
	local var_75_20 = var_0_95.desc(arg_75_0)

	love.graphics.setFont(var_75_0.body)
	var_0_0.setInk(var_75_9 and 0.94 or 0.5)
	love.graphics.printf(var_75_20, var_75_11, var_75_19, var_75_12, "center")

	local var_75_21 = var_75_19 + var_0_95.textH(var_75_0.body, var_75_20, var_75_12) + 8

	if var_75_9 then
		var_0_102(arg_75_0, var_75_11, var_75_12, var_75_21)
	end

	local var_75_22 = var_75_9 and arg_75_0.name or "???"

	love.graphics.setFont(var_75_0.body)

	local var_75_23 = var_75_0.body:getWidth(var_75_22) + 34
	local var_75_24 = var_0_99(var_75_2 + var_75_4 / 2, var_75_3, var_75_23, var_0_91, var_75_8.color, false, 5220)

	require("floatingtext").draw(var_75_22, var_75_0.body, var_75_24 + 17, var_75_3, var_75_8.color, 1, 2.3, nil, var_75_8.gradient)
	love.graphics.setFont(var_75_0.tiny)

	local var_75_25 = var_75_0.tiny:getWidth(var_75_8.name) + 30
	local var_75_26 = var_0_99(var_75_2 + var_75_4 / 2, var_75_3 + var_75_5, var_75_25, var_0_92, var_75_8.color, true, 5240)
	local var_75_27 = require("floatingtext")
	local var_75_28 = var_75_26 + (var_75_25 - var_75_0.tiny:getWidth(var_75_8.name)) / 2

	var_75_27.draw(var_75_8.name, var_75_0.tiny, var_75_28 + 1, var_75_3 + var_75_5 + 1, {
		0.06,
		0.09,
		0.12
	}, 0.55, 0.7)
	var_75_27.draw(var_75_8.name, var_75_0.tiny, var_75_28, var_75_3 + var_75_5, {
		1,
		1,
		1
	}, 1, 0.7)

	if var_75_9 and var_0_10.hasMedals(arg_75_0.id) then
		var_0_97.draw(arg_75_0)
	end

	love.graphics.pop()
	love.graphics.setColor(1, 1, 1, 1)
end

local var_0_104
local var_0_105 = {}
local var_0_106 = 14
local var_0_107 = 3
local var_0_108 = 14
local var_0_109 = 28
local var_0_110 = 5

local function var_0_111()
	local var_76_0 = require("cases")
	local var_76_1 = require("caselevels")
	local var_76_2 = {}
	local var_76_3 = 0
	local var_76_4 = 0

	for iter_76_0, iter_76_1 in ipairs(var_76_0.byMagazine) do
		for iter_76_2, iter_76_3 in ipairs(iter_76_1) do
			if not var_76_2[iter_76_3.id] then
				var_76_2[iter_76_3.id] = true
				var_76_4 = var_76_4 + 1

				if var_76_1.opened(iter_76_3.id) > 0 then
					var_76_3 = var_76_3 + 1
				end
			end
		end
	end

	local var_76_5 = require("upgrades")
	local var_76_6 = 0
	local var_76_7 = 0

	for iter_76_4, iter_76_5 in ipairs(var_76_5.nodes) do
		if not iter_76_5.notInDemo then
			var_76_7 = var_76_7 + 1

			if var_76_5.isOwned(iter_76_5.id) then
				var_76_6 = var_76_6 + 1
			end
		end
	end

	local var_76_8, var_76_9 = var_0_10.count()
	local var_76_10, var_76_11 = var_0_10.setsDone()
	local var_76_12 = {
		{
			var_0_13("catalog.part_drops"),
			var_76_8,
			var_76_9
		},
		{
			var_0_13("catalog.part_sets"),
			var_76_10,
			var_76_11
		},
		{
			var_0_13("catalog.part_cans"),
			var_76_3,
			var_76_4
		},
		{
			var_0_13("catalog.part_upgrades"),
			var_76_6,
			var_76_7,
			info = true
		}
	}
	local var_76_13, var_76_14 = var_0_12.found()

	var_76_12[#var_76_12 + 1] = {
		var_0_13("catalog.part_stickers"),
		var_76_13,
		var_76_14,
		info = true
	}

	return var_76_12, math.floor(var_0_0.clamp(var_76_8 / math.max(1, var_76_9), 0, 1) * 100)
end

local function var_0_112()
	local var_77_0 = {
		landed = 0,
		tiers = {}
	}
	local var_77_1 = {}

	for iter_77_0, iter_77_1 in ipairs(var_0_21) do
		local var_77_2 = var_0_9.caught(iter_77_1.id)

		var_77_0.landed = var_77_0.landed + var_77_2

		local var_77_3 = var_0_10.tierOf(iter_77_1.id)
		local var_77_4 = var_77_1[var_77_3]

		if not var_77_4 then
			var_77_4 = {
				got = 0,
				total = 0
			}
			var_77_1[var_77_3] = var_77_4
		end

		var_77_4.total = var_77_4.total + 1

		if var_77_2 > 0 then
			var_77_4.got = var_77_4.got + 1
		end
	end

	for iter_77_2, iter_77_3 in ipairs(require("cases").RARITY_BY_RANK) do
		local var_77_5 = var_77_1[iter_77_3]

		if var_77_5 and var_0_8.rarities[iter_77_3] then
			var_77_5.rar = var_0_8.rarities[iter_77_3]
			var_77_0.tiers[#var_77_0.tiers + 1] = var_77_5
		end
	end

	var_77_0.progress, var_77_0.progressPct = var_0_111()
	var_0_104 = var_77_0
end

local function var_0_113()
	local var_78_0 = var_0_2.fonts
	local var_78_1 = var_78_0.tiny:getHeight() + 3 + var_78_0.small:getHeight() + 7
	local var_78_2 = var_0_91 / 2 + 10 + var_0_107 * var_78_1 + (var_0_107 - 1) * 8 + 12

	return var_0_41, var_0_38 + var_0_91 / 2, var_0_42, var_78_2
end

local function var_0_114()
	local var_79_0, var_79_1, var_79_2, var_79_3 = var_0_113()
	local var_79_4 = var_0_91 / 2 + 8 + #var_0_104.tiers * (var_0_2.fonts.small:getHeight() + 2) + 6

	return var_79_0, var_79_1 + var_79_3 + var_0_108 + var_0_91 / 2, var_79_2, var_79_4
end

local function var_0_115()
	local var_80_0, var_80_1, var_80_2, var_80_3 = var_0_114()
	local var_80_4 = var_0_2.fonts
	local var_80_5 = var_0_91 / 2 + 8 + var_80_4.med:getHeight() + 6 + #var_0_104.progress * (var_80_4.tiny:getHeight() + 3) + var_0_110 + 6

	return var_80_0, var_80_1 + var_80_3 + var_0_108 + var_0_91 / 2, var_80_2, var_80_5
end

local function var_0_116(arg_81_0, arg_81_1, arg_81_2, arg_81_3, arg_81_4, arg_81_5)
	var_0_0.setColor(var_0_0.INK_FILL, 0.97)
	love.graphics.rectangle("fill", arg_81_0, arg_81_1, arg_81_2, arg_81_3)
	var_0_11.draw(var_0_2.images.cashPattern, var_0_105, arg_81_4, arg_81_0 + 8, arg_81_1 + 8, arg_81_2 - 16, arg_81_3 - 16, 0.4, nil, true)
	math.randomseed(arg_81_5)
	var_0_0.setInk(0.7)
	love.graphics.setLineWidth(2.2)
	var_0_1.sketchRect(arg_81_0, arg_81_1, arg_81_2, arg_81_3, 0.5, 2)
	love.graphics.setLineWidth(1.6)
end

local function var_0_117(arg_82_0, arg_82_1, arg_82_2, arg_82_3, arg_82_4)
	local var_82_0 = var_0_2.fonts

	love.graphics.setFont(var_82_0.body)

	local var_82_1 = var_82_0.body:getWidth(arg_82_3) + 34
	local var_82_2 = var_0_99(arg_82_0 + arg_82_2 / 2, arg_82_1, var_82_1, var_0_91, var_0_0.INK, false, arg_82_4)

	require("floatingtext").draw(arg_82_3, var_82_0.body, var_82_2 + 17, arg_82_1, var_0_0.INK, 1, 1.7)
end

local function var_0_118()
	local var_83_0 = var_0_2.fonts
	local var_83_1, var_83_2, var_83_3, var_83_4 = var_0_113()
	local var_83_5 = var_83_2 - var_0_91 / 2
	local var_83_6, var_83_7, var_83_8, var_83_9 = var_0_115()
	local var_83_10 = var_0_16 - var_0_109 - var_83_5
	local var_83_11 = math.min(1, var_83_10 / math.max(1, var_83_7 + var_83_9 - var_83_5))

	love.graphics.push()

	if var_83_11 < 1 then
		love.graphics.translate(var_83_1, var_83_5)
		love.graphics.scale(var_83_11, var_83_11)
		love.graphics.translate(-var_83_1, -var_83_5)
	end

	var_0_116(var_83_1, var_83_2, var_83_3, var_83_4, "stats", 5310)

	local var_83_12 = var_83_1 + var_0_106
	local var_83_13 = var_83_3 - var_0_106 * 2
	local var_83_14 = var_83_2 + var_0_91 / 2 + 10
	local var_83_15 = var_83_0.small:getHeight()
	local var_83_16 = var_0_100(var_83_12, var_83_14, var_83_13, var_0_13("catalog.fish_landed"), var_0_0.money(var_0_104.landed), var_0_0.INK) + 8
	local var_83_17 = var_0_100(var_83_12, var_83_16, var_83_13, var_0_13("catalog.time_played"), var_0_0.duration(require("state").playSeconds or 0), var_0_0.INK) + 8

	var_0_100(var_83_12, var_83_17, var_83_13, var_0_13("catalog.cans_opened"), var_0_0.money(require("caselevels").totalOpened()), var_0_0.INK)
	var_0_117(var_83_1, var_83_2, var_83_3, var_0_13("catalog.tab_stats"), 5350)

	local var_83_18, var_83_19, var_83_20, var_83_21 = var_0_114()

	var_0_116(var_83_18, var_83_19, var_83_20, var_83_21, "rarity", 5360)

	local var_83_22 = var_83_19 + var_0_91 / 2 + 8

	love.graphics.setFont(var_83_0.small)

	for iter_83_0, iter_83_1 in ipairs(var_0_104.tiers) do
		local var_83_23 = iter_83_1.rar.color

		love.graphics.setColor(var_83_23[1], var_83_23[2], var_83_23[3], iter_83_1.got > 0 and 1 or 0.55)
		love.graphics.print(iter_83_1.rar.name, var_83_12, var_83_22)

		local var_83_24 = iter_83_1.got .. " / " .. iter_83_1.total

		if iter_83_1.got >= iter_83_1.total then
			var_0_0.setColor(var_0_36, 1)
		else
			var_0_0.setInk(iter_83_1.got > 0 and 0.9 or 0.5)
		end

		love.graphics.print(var_83_24, var_83_12 + var_83_13 - var_83_0.small:getWidth(var_83_24), var_83_22)

		var_83_22 = var_83_22 + var_83_15 + 2
	end

	var_0_117(var_83_18, var_83_19, var_83_20, var_0_13("catalog.tab_rarity"), 5370)

	local var_83_25, var_83_26, var_83_27, var_83_28 = var_0_115()

	var_0_116(var_83_25, var_83_26, var_83_27, var_83_28, "progress", 5380)

	local var_83_29 = var_83_26 + var_0_91 / 2 + 8
	local var_83_30 = var_0_104.progressPct
	local var_83_31 = var_83_30 .. "%"
	local var_83_32 = var_83_0.med:getHeight()
	local var_83_33 = var_83_30 >= 100

	love.graphics.setFont(var_83_0.med)

	if var_83_33 then
		var_0_0.rainbowText(var_83_31, var_83_0.med, var_83_12, var_83_29)
	else
		var_0_0.setColor(var_0_36, 1)
		love.graphics.print(var_83_31, var_83_12, var_83_29)
	end

	local var_83_34 = var_83_12 + var_83_0.med:getWidth("100%") + 10
	local var_83_35 = var_83_12 + var_83_13 - var_83_34
	local var_83_36 = math.floor(var_83_29 + var_83_32 / 2 - 5)

	love.graphics.setColor(0, 0, 0, 0.35)
	love.graphics.rectangle("fill", var_83_34, var_83_36, var_83_35, 10)

	if var_83_33 then
		var_0_0.rainbowBar(var_83_34, var_83_36, var_83_35, 10, 0.95)
	elseif var_83_30 > 0 then
		var_0_0.setColor(var_0_36, 0.9)
		love.graphics.rectangle("fill", var_83_34, var_83_36, math.max(2, var_83_35 * var_83_30 / 100), 10)
	end

	math.randomseed(5385)
	var_0_0.setInk(0.8)
	var_0_1.sketchRect(var_83_34, var_83_36, var_83_35, 10, 0.3, 2)

	local var_83_37 = var_83_29 + var_83_32 + 6

	love.graphics.setFont(var_83_0.tiny)

	local var_83_38 = var_83_0.tiny:getHeight()
	local var_83_39 = false

	for iter_83_2, iter_83_3 in ipairs(var_0_104.progress) do
		local var_83_40 = iter_83_3[1]
		local var_83_41 = iter_83_3[2]
		local var_83_42 = iter_83_3[3]

		if iter_83_3.info and not var_83_39 then
			var_83_37, var_83_39 = var_83_37 + var_0_110, true
		end

		var_0_0.setInk(iter_83_3.info and 0.45 or 0.6)
		love.graphics.print(var_83_40, var_83_12, var_83_37)

		local var_83_43 = var_83_41 .. " / " .. var_83_42

		if var_83_42 <= var_83_41 then
			var_0_0.setColor(var_0_36, iter_83_3.info and 0.8 or 1)
		else
			var_0_0.setInk(iter_83_3.info and 0.6 or 0.9)
		end

		love.graphics.print(var_83_43, var_83_12 + var_83_13 - var_83_0.tiny:getWidth(var_83_43), var_83_37)

		var_83_37 = var_83_37 + var_83_38 + 3
	end

	var_0_117(var_83_25, var_83_26, var_83_27, var_0_13("catalog.tab_progress"), 5390)
	love.graphics.pop()
	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_14.enter(arg_84_0)
	var_0_15, var_0_16 = var_0_4.dims()

	var_0_7.enter()

	var_0_17 = {
		y = 0,
		x = 0
	}
	var_0_18 = arg_84_0 and arg_84_0.back or "game"
	var_0_20 = 0
	var_0_24, var_0_25 = {}
	var_0_26 = 1
	var_0_32 = {}
	var_0_33, var_0_34 = nil, 0

	var_0_98.clear()

	var_0_95.markId = nil
	var_0_21 = var_0_60()

	var_0_112()
	var_0_76()

	var_0_22, var_0_23 = nil

	var_0_68()

	var_0_27 = var_0_5.new("<", function()
		var_0_58(-1, true)
	end)
	var_0_28 = var_0_5.new(">", function()
		var_0_58(1, true)
	end)
	var_0_29 = var_0_5.new("<", function()
		var_0_31(-1, true)
	end)
	var_0_30 = var_0_5.new(">", function()
		var_0_31(1, true)
	end)

	for iter_84_0, iter_84_1 in ipairs({
		var_0_27,
		var_0_28,
		var_0_29,
		var_0_30
	}) do
		iter_84_1.pattern = var_0_2.images.cashPattern
	end

	var_0_19 = var_0_5.new(var_0_13("common.back"), function()
		var_0_3.back(var_0_18)
	end)
	var_0_19.pattern = var_0_2.images.cashPattern
end

function var_0_14.leave()
	var_0_98.clear()
end

local function var_0_119()
	if var_0_33 then
		var_0_33, var_0_34 = nil, 0

		var_0_2.playSfx(var_0_2.sounds.btnClick, true, 0.7)

		return
	end

	var_0_19.action()
end

local var_0_120 = 56
local var_0_121 = 56

local function var_0_122(arg_92_0)
	local var_92_0, var_92_1, var_92_2, var_92_3 = var_0_96(var_0_21[var_0_33])
	local var_92_4 = var_92_1 + var_92_3 / 2 - var_0_121 / 2

	if arg_92_0 < 0 then
		return math.max(8, var_92_0 - 14 - var_0_120), var_92_4, var_0_120, var_0_121
	end

	return math.min(var_0_15 - 8 - var_0_120, var_92_0 + var_92_2 + 14), var_92_4, var_0_120, var_0_121
end

local function var_0_123()
	for iter_93_0 = 1, #var_0_21 do
		if iter_93_0 ~= var_0_33 and var_0_9.isCaught(var_0_21[iter_93_0].id) then
			return true
		end
	end

	return false
end

function var_0_31(arg_94_0, arg_94_1)
	if not var_0_33 then
		return
	end

	local var_94_0 = #var_0_21
	local var_94_1 = var_0_33

	for iter_94_0 = 1, var_94_0 - 1 do
		var_94_1 = (var_94_1 - 1 + arg_94_0) % var_94_0 + 1

		if var_0_9.isCaught(var_0_21[var_94_1].id) then
			var_0_33, var_0_34 = var_94_1, var_0_35
			var_0_26 = var_0_22.spots[var_94_1].page

			var_0_9.acknowledge(var_0_21[var_94_1].id)

			if not arg_94_1 then
				var_0_2.playSfx(var_0_2.sounds.btnClick, true, 0.8)
			end

			return
		end
	end
end

function var_0_14.update(arg_95_0)
	var_0_15, var_0_16 = var_0_4.dims()

	var_0_7.update(arg_95_0)

	var_0_20 = var_0_20 + (arg_95_0 or 0)
	var_0_17.x, var_0_17.y = var_0_4.mouse()

	var_0_68()

	if var_0_33 then
		var_0_34 = var_0_34 + (arg_95_0 or 0)
	end

	var_0_98.update(arg_95_0 or 0)
	var_0_97.update(arg_95_0 or 0, var_0_33 and not var_0_98.held and var_0_21[var_0_33] or nil)

	local var_95_0, var_95_1, var_95_2, var_95_3 = var_0_52()

	var_0_5.update(var_0_19, arg_95_0, var_0_5.hit(var_0_17.x, var_0_17.y, var_95_0, var_95_1, var_95_2, var_95_3), var_0_32.back)

	local var_95_4 = var_0_59.view == "fish"

	for iter_95_0, iter_95_1 in ipairs({
		{
			-1,
			var_0_27,
			"prev",
			var_0_26 > 1
		},
		{
			1,
			var_0_28,
			"next",
			var_0_26 < var_0_57()
		}
	}) do
		local var_95_5, var_95_6, var_95_7, var_95_8 = var_0_56(iter_95_1[1])

		var_0_5.update(iter_95_1[2], arg_95_0, var_95_4 and iter_95_1[4] and not var_0_33 and var_0_5.hit(var_0_17.x, var_0_17.y, var_95_5, var_95_6, var_95_7, var_95_8), var_0_32[iter_95_1[3]])
	end

	var_0_59.hover = nil

	if not var_0_33 then
		for iter_95_2 = 1, #var_0_59.ids do
			if var_0_5.hit(var_0_17.x, var_0_17.y, var_0_59.tabRect(iter_95_2)) then
				var_0_59.hover = iter_95_2
			end
		end
	end

	local var_95_9 = var_0_33 ~= nil and var_0_123()

	for iter_95_3, iter_95_4 in ipairs({
		{
			-1,
			var_0_29,
			"cardPrev"
		},
		{
			1,
			var_0_30,
			"cardNext"
		}
	}) do
		var_0_5.update(iter_95_4[2], arg_95_0, var_95_9 and var_0_5.hit(var_0_17.x, var_0_17.y, var_0_122(iter_95_4[1])), var_0_32[iter_95_4[3]])
	end

	local var_95_10 = {
		"x",
		var_0_13("catalog.tab_" .. var_0_59.nextId())
	}

	if var_0_33 then
		require("glyphs").setHints({
			{
				"dpad",
				var_0_13("catalog.hint_next_fish")
			},
			{
				"b",
				var_0_13("catalog.hint_close")
			}
		})
	elseif not var_95_4 then
		require("glyphs").setHints({
			var_95_10,
			{
				"b",
				var_0_13("hint.back")
			}
		})
	else
		require("glyphs").setHints({
			{
				"dpad",
				var_0_13("catalog.hint_browse")
			},
			{
				"a",
				var_0_13("catalog.hint_inspect")
			},
			{
				"lb",
				var_0_13("catalog.hint_page")
			},
			{
				"rb",
				var_0_13("catalog.hint_page")
			},
			var_95_10,
			{
				"b",
				var_0_13("hint.back")
			}
		})
	end

	local var_95_11, var_95_12, var_95_13, var_95_14 = var_0_53()
	local var_95_15 = var_0_12.update(arg_95_0, var_0_17.x, var_0_17.y, var_0_59.stickerSpots(), var_0_59.view == "stickers" and not var_0_33)

	var_0_25 = nil

	if not var_0_33 and var_95_4 and var_95_11 <= var_0_17.x and var_0_17.x <= var_95_11 + var_95_13 and var_95_12 <= var_0_17.y and var_0_17.y <= var_95_12 + var_95_14 then
		for iter_95_5 = 1, #var_0_21 do
			local var_95_16 = var_0_22.spots[iter_95_5]

			if var_95_16.page == var_0_26 then
				local var_95_17 = var_0_54(var_95_16.cy)

				if var_0_0.pointIn(var_0_17.x, var_0_17.y, var_95_16.cx - var_95_16.aw / 2, var_95_17 - var_95_16.ah / 2, var_95_16.aw, var_95_16.ah) then
					var_0_25 = iter_95_5
				end
			end
		end
	end

	local var_95_18 = var_0_25 and var_0_21[var_0_25]

	if var_95_18 and var_0_9.isCaught(var_95_18.id) then
		var_0_9.acknowledge(var_95_18.id)
	end

	for iter_95_6 = 1, #var_0_21 do
		var_0_24[iter_95_6] = var_0_24[iter_95_6] or var_0_5.newSpring()

		var_0_5.updateSpring(var_0_24[iter_95_6], arg_95_0, var_0_25 == iter_95_6)
	end

	require("input").setHoverCursor(var_0_25 ~= nil or var_0_19.hover or var_0_27.hover or var_0_28.hover or var_0_29.hover or var_0_30.hover or var_0_59.hover ~= nil or var_95_15 or var_0_98.held or var_0_98.hoverMark ~= nil or var_0_98.over(var_0_17.x, var_0_17.y), var_0_32.back or var_0_32.wall or var_0_32.prev or var_0_32.next or var_0_32.cardPrev or var_0_32.cardNext or var_0_32.viewTab ~= nil or var_0_98.held or var_0_32.mark ~= nil)

	if require("input").mode() == "focus" then
		local var_95_19 = {}

		if not var_0_33 then
			for iter_95_7, iter_95_8 in ipairs(var_0_59.ids) do
				local var_95_20, var_95_21, var_95_22, var_95_23 = var_0_59.tabRect(iter_95_7)

				var_95_19[#var_95_19 + 1] = {
					id = "tab_" .. iter_95_8,
					x = var_95_20 + var_95_22 / 2,
					y = var_95_21 + var_95_23 / 2,
					w = var_95_22,
					h = var_95_23
				}
			end
		end

		if not var_0_33 and var_0_59.view == "stickers" then
			var_0_12.targets(var_0_59.stickerSpots(), var_95_19)
		elseif not var_0_33 then
			for iter_95_9 = 1, #var_0_21 do
				local var_95_24 = var_0_22.spots[iter_95_9]

				if var_95_24.page == var_0_26 then
					var_95_19[#var_95_19 + 1] = {
						id = var_0_21[iter_95_9],
						x = var_95_24.cx,
						y = var_0_54(var_95_24.cy),
						w = var_95_24.aw,
						h = var_95_24.ah
					}
				end
			end

			for iter_95_10, iter_95_11 in ipairs({
				{
					-1,
					"pageprev",
					var_0_26 > 1
				},
				{
					1,
					"pagenext",
					var_0_26 < var_0_57()
				}
			}) do
				if iter_95_11[3] then
					local var_95_25, var_95_26, var_95_27, var_95_28 = var_0_56(iter_95_11[1])

					var_95_19[#var_95_19 + 1] = {
						id = iter_95_11[2],
						x = var_95_25 + var_95_27 / 2,
						y = var_95_26 + var_95_28 / 2,
						w = var_95_27,
						h = var_95_28
					}
				end
			end
		end

		var_95_19[#var_95_19 + 1] = {
			id = "back",
			x = var_95_0 + var_95_2 / 2,
			y = var_95_1 + var_95_3 / 2,
			w = var_95_2,
			h = var_95_3
		}

		require("chevron").setTargets(var_95_19)
	end
end

function var_0_14.wallWindow()
	if not var_0_15 then
		return nil
	end

	return var_0_51.window()
end

function var_0_14.draw()
	local var_97_0 = var_0_2.fonts

	var_0_51.draw()
	var_0_59.draw()

	local var_97_1, var_97_2, var_97_3, var_97_4 = var_0_53()
	local var_97_5 = var_0_59.view == "fish"
	local var_97_6

	if var_97_5 and var_0_57() > 1 then
		var_97_6 = var_0_13("catalog.page", var_0_26, var_0_57())
	elseif var_0_59.view == "stickers" then
		var_97_6 = var_0_13("catalog.stickers_found", var_0_12.found())
	end

	if var_97_6 then
		love.graphics.setFont(var_97_0.small)
		var_0_0.setInk(0.7)
		love.graphics.printf(var_97_6, 0, math.floor(var_0_16 - var_0_51.BOTTOM / 2 - var_97_0.small:getHeight() / 2), var_0_15 - var_0_51.BAND - 14, "right")
	end

	if var_0_59.view == "stickers" then
		var_0_12.draw(var_0_59.stickerSpots(), var_0_73(), var_97_2)
		var_0_118()
	else
		var_0_4.setLogicalScissor(var_97_1, var_97_2, var_97_3, var_97_4)

		for iter_97_0 = 1, #var_0_21 do
			if var_0_22.spots[iter_97_0].page == var_0_26 then
				var_0_78(iter_97_0, var_0_21[iter_97_0])
			end
		end

		var_0_4.clearLogicalScissor()
		var_0_118()

		for iter_97_1 = 1, #var_0_21 do
			if var_0_22.spots[iter_97_1].page == var_0_26 then
				var_0_81(iter_97_1, var_0_21[iter_97_1])
			end
		end

		if var_0_25 and var_0_21[var_0_25] then
			var_0_80(var_0_25, var_0_21[var_0_25])
		end
	end

	var_0_59.drawHoverName()

	local var_97_7, var_97_8, var_97_9, var_97_10 = var_0_52()

	var_0_5.draw(var_0_19, var_97_7, var_97_8, var_97_9, var_97_10, 977)

	if var_97_5 and var_0_57() > 1 then
		for iter_97_2, iter_97_3 in ipairs({
			{
				-1,
				var_0_27,
				var_0_26 > 1,
				983
			},
			{
				1,
				var_0_28,
				var_0_26 < var_0_57(),
				991
			}
		}) do
			local var_97_11, var_97_12, var_97_13, var_97_14 = var_0_56(iter_97_3[1])

			if iter_97_3[3] then
				var_0_5.draw(iter_97_3[2], var_97_11, var_97_12, var_97_13, var_97_14, iter_97_3[4])
			else
				love.graphics.setColor(0, 0, 0, 0.35)
				love.graphics.rectangle("fill", var_97_11, var_97_12, var_97_13, var_97_14)
				math.randomseed(iter_97_3[4])
				var_0_0.setInk(0.16)
				love.graphics.setLineWidth(1.6)
				var_0_1.sketchRect(var_97_11, var_97_12, var_97_13, var_97_14, 0.4, 1)
				love.graphics.setFont(var_0_2.fonts.med)
				var_0_0.setInk(0.2)
				love.graphics.printf(iter_97_3[1] < 0 and "<" or ">", var_97_11, var_97_12 + var_97_14 / 2 - var_0_2.fonts.med:getHeight() / 2, var_97_13, "center")
			end
		end
	end

	if var_0_33 and var_0_21[var_0_33] then
		var_0_103(var_0_21[var_0_33])

		if var_0_123() then
			local var_97_15, var_97_16, var_97_17, var_97_18 = var_0_122(-1)

			var_0_5.draw(var_0_29, var_97_15, var_97_16, var_97_17, var_97_18, 1183)

			local var_97_19, var_97_20, var_97_21, var_97_22 = var_0_122(1)

			var_0_5.draw(var_0_30, var_97_19, var_97_20, var_97_21, var_97_22, 1191)
		end

		var_0_98.draw(var_0_21[var_0_33], var_0_0.easeOutBack(var_0_0.clamp(var_0_34 / var_0_35, 0, 1), 1.9))
		var_0_97.drawTip(var_0_21[var_0_33])
	end

	var_0_51.drawHelp(var_0_33 and var_0_21[var_0_33] and (var_0_98.f and "live" or "card") or not var_97_5 and "side" or nil)
	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_14.mousepressed(arg_98_0, arg_98_1, arg_98_2)
	if arg_98_2 ~= 1 then
		return
	end

	if var_0_33 then
		local var_98_0 = var_0_123()

		if var_98_0 and var_0_5.hit(arg_98_0, arg_98_1, var_0_122(-1)) then
			var_0_32.cardPrev = true
		elseif var_98_0 and var_0_5.hit(arg_98_0, arg_98_1, var_0_122(1)) then
			var_0_32.cardNext = true
		elseif var_0_98.over(arg_98_0, arg_98_1) then
			var_0_98.grab(arg_98_0, arg_98_1)
		elseif var_0_98.markAt(arg_98_0, arg_98_1) then
			var_0_32.mark = var_0_98.markAt(arg_98_0, arg_98_1)
		elseif var_0_97.hover then
			-- block empty
		elseif not var_0_0.pointIn(arg_98_0, arg_98_1, var_0_96(var_0_21[var_0_33])) then
			var_0_32.backdrop = true
		end

		return
	end

	for iter_98_0 = 1, #var_0_59.ids do
		if var_0_5.hit(arg_98_0, arg_98_1, var_0_59.tabRect(iter_98_0)) then
			var_0_32.viewTab = iter_98_0

			return
		end
	end

	local var_98_1, var_98_2, var_98_3, var_98_4 = var_0_52()

	if var_0_5.hit(arg_98_0, arg_98_1, var_98_1, var_98_2, var_98_3, var_98_4) then
		var_0_32.back = true

		return
	end

	if var_0_59.view ~= "fish" then
		return
	end

	if var_0_26 > 1 and var_0_5.hit(arg_98_0, arg_98_1, var_0_56(-1)) then
		var_0_32.prev = true

		return
	end

	if var_0_26 < var_0_57() and var_0_5.hit(arg_98_0, arg_98_1, var_0_56(1)) then
		var_0_32.next = true

		return
	end

	var_0_32.wall = true
end

function var_0_14.mousereleased(arg_99_0, arg_99_1, arg_99_2)
	if arg_99_2 ~= 1 then
		return
	end

	if var_0_33 then
		for iter_99_0, iter_99_1 in ipairs({
			{
				"cardPrev",
				var_0_29,
				-1
			},
			{
				"cardNext",
				var_0_30,
				1
			}
		}) do
			if var_0_32[iter_99_1[1]] then
				var_0_32[iter_99_1[1]] = false

				if var_0_5.hit(arg_99_0, arg_99_1, var_0_122(iter_99_1[3])) or iter_99_1[2].hover then
					iter_99_1[2].action()
				end

				return
			end
		end

		if var_0_98.held then
			var_0_98.release()

			return
		end

		if var_0_32.mark then
			local var_99_0 = var_0_32.mark

			var_0_32.mark = nil

			if var_0_98.markAt(arg_99_0, arg_99_1) == var_99_0 then
				var_0_98.toggle(var_99_0)
			end

			return
		end

		if var_0_32.backdrop then
			var_0_32.backdrop = false

			if not var_0_0.pointIn(arg_99_0, arg_99_1, var_0_96(var_0_21[var_0_33])) then
				var_0_119()
			end
		end

		return
	end

	if var_0_32.viewTab then
		local var_99_1 = var_0_32.viewTab

		var_0_32.viewTab = nil

		if var_0_5.hit(arg_99_0, arg_99_1, var_0_59.tabRect(var_99_1)) then
			var_0_59.set(var_0_59.ids[var_99_1])
		end

		return
	end

	if var_0_32.back then
		local var_99_2, var_99_3, var_99_4, var_99_5 = var_0_52()
		local var_99_6 = var_0_5.hit(arg_99_0, arg_99_1, var_99_2, var_99_3, var_99_4, var_99_5) or var_0_19.hover

		var_0_32.back = false

		if var_99_6 then
			var_0_19.action()
		end

		return
	end

	for iter_99_2, iter_99_3 in ipairs({
		{
			"prev",
			var_0_27,
			-1
		},
		{
			"next",
			var_0_28,
			1
		}
	}) do
		if var_0_32[iter_99_3[1]] then
			local var_99_7 = var_0_5.hit(arg_99_0, arg_99_1, var_0_56(iter_99_3[3])) or iter_99_3[2].hover

			var_0_32[iter_99_3[1]] = false

			if var_99_7 then
				iter_99_3[2].action()
			end

			return
		end
	end

	if not var_0_32.wall then
		return
	end

	var_0_32.wall = false

	local var_99_8 = var_0_25 and var_0_21[var_0_25]

	if var_99_8 then
		local var_99_9 = var_0_9.isCaught(var_99_8.id)

		var_0_33, var_0_34 = var_0_25, 0

		if var_99_9 then
			var_0_9.acknowledge(var_99_8.id)
		end

		var_0_2.playSfx(var_0_2.sounds.btnClick, true)
	end
end

function var_0_14.wheelmoved(arg_100_0, arg_100_1)
	if var_0_33 or var_0_59.view ~= "fish" or not arg_100_1 or arg_100_1 == 0 then
		return
	end

	var_0_58(arg_100_1 > 0 and -1 or 1)
end

function var_0_14.keypressed(arg_101_0)
	if arg_101_0 == "escape" then
		var_0_119()

		return
	end

	if var_0_33 then
		if arg_101_0 == "left" or arg_101_0 == "a" then
			var_0_31(-1)
		elseif arg_101_0 == "right" or arg_101_0 == "d" then
			var_0_31(1)
		elseif arg_101_0 == "return" or arg_101_0 == "space" then
			var_0_119()
		end

		return
	end

	if arg_101_0 == "tab" then
		var_0_59.toggle()

		return
	end

	if var_0_59.view ~= "fish" then
		require("chevron").keypressed(arg_101_0)

		return
	end

	if arg_101_0 == "pageup" or arg_101_0 == "home" then
		var_0_58(-1)

		return
	end

	if arg_101_0 == "pagedown" or arg_101_0 == "end" then
		var_0_58(1)

		return
	end

	if require("input").mode() ~= "focus" then
		if arg_101_0 == "left" then
			var_0_58(-1)

			return
		end

		if arg_101_0 == "right" then
			var_0_58(1)

			return
		end
	end

	require("chevron").keypressed(arg_101_0)
end

function var_0_14.gamepadpressed(arg_102_0, arg_102_1)
	if arg_102_1 == "b" or arg_102_1 == "start" then
		var_0_119()

		return true
	end

	if var_0_33 then
		if arg_102_1 == "a" then
			var_0_119()
		elseif arg_102_1 == "dpleft" or arg_102_1 == "leftshoulder" or arg_102_1 == "lt" then
			var_0_31(-1)
		elseif arg_102_1 == "dpright" or arg_102_1 == "rightshoulder" or arg_102_1 == "rt" then
			var_0_31(1)
		end

		return true
	end

	if arg_102_1 == "x" then
		var_0_59.toggle()

		return true
	end

	if arg_102_1 == "lt" or arg_102_1 == "leftshoulder" then
		if var_0_59.view == "fish" then
			var_0_58(-1)
		end

		return true
	end

	if arg_102_1 == "rt" or arg_102_1 == "rightshoulder" then
		if var_0_59.view == "fish" then
			var_0_58(1)
		end

		return true
	end

	return false
end

return var_0_14
