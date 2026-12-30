local var_0_0 = require("util")
local var_0_1 = require("input")
local var_0_2 = require("viewport")
local var_0_3 = require("resources")
local var_0_4 = {}
local var_0_5 = {
	rs = 18,
	lt = 8,
	lb = 4,
	ls = 12,
	y = 3,
	x = 2,
	back = 7,
	b = 1,
	a = 0,
	dpad = 24,
	start = 6,
	rb = 5,
	rt = 10
}
local var_0_6 = {
	xbox = {
		a = "A",
		x = "X",
		y = "Y",
		b = "B"
	},
	deck = {
		a = "A",
		x = "X",
		y = "Y",
		b = "B"
	},
	switch = {
		a = "B",
		x = "Y",
		y = "X",
		b = "A"
	}
}
local var_0_7 = {
	xbox = {
		lb = "LB",
		lt = "LT",
		rb = "RB",
		rt = "RT"
	},
	deck = {
		lb = "L1",
		lt = "L2",
		rb = "R1",
		rt = "R2"
	},
	ps = {
		lb = "L1",
		lt = "L2",
		rb = "R1",
		rt = "R2"
	},
	switch = {
		lb = "L",
		lt = "ZL",
		rb = "R",
		rt = "ZR"
	}
}
local var_0_8 = {
	a = "panel.key_enter",
	dpad = "panel.key_arrows",
	start = "panel.key_esc",
	ls = "panel.key_arrows",
	y = "panel.key_tab",
	x = "panel.key_space",
	rs = "panel.key_updown",
	b = "panel.key_esc"
}
local var_0_9 = {
	0.1,
	0.15,
	0.22
}
local var_0_10 = 22
local var_0_11 = 18
local var_0_12 = 20
local var_0_13 = 16
local var_0_14 = 6
local var_0_15 = 12

var_0_4.BAND = 34

local var_0_16 = {}
local var_0_17
local var_0_18 = 0

local function var_0_19(arg_1_0)
	local var_1_0 = require("steam")
	local var_1_1 = var_1_0.inputType()

	if not var_1_1 then
		return nil
	end

	local var_1_2 = arg_1_0 .. "|" .. tostring(var_1_1)
	local var_1_3 = var_0_16[var_1_2]

	if var_1_3 ~= nil then
		return var_1_3 or nil
	end

	local var_1_4
	local var_1_5 = var_0_5[arg_1_0]
	local var_1_6 = var_1_5 and var_1_0.glyphPath(var_1_5, 1)

	if var_1_6 then
		local var_1_7, var_1_8 = pcall(function()
			local var_2_0 = assert(io.open(var_1_6, "rb"))
			local var_2_1 = var_2_0:read("*a")

			var_2_0:close()

			local var_2_2 = love.filesystem.newFileData(var_2_1, "steamglyph.png")

			return love.graphics.newImage(love.image.newImageData(var_2_2))
		end)

		if var_1_7 then
			var_1_4 = var_1_8
		end
	end

	var_0_16[var_1_2] = var_1_4 or false

	return var_1_4
end

local function var_0_20(arg_3_0, arg_3_1)
	for iter_3_0, iter_3_1 in ipairs(arg_3_1) do
		if arg_3_0:find(iter_3_1) then
			return true
		end
	end

	return false
end

function var_0_4.style()
	local var_4_0 = require("steam").inputType()

	if var_4_0 == 14 then
		return "deck"
	end

	if var_4_0 == 5 or var_4_0 == 12 or var_4_0 == 13 then
		return "ps"
	end

	if var_4_0 == 10 then
		return "switch"
	end

	if var_4_0 and var_4_0 ~= 0 then
		return "xbox"
	end

	if require("platform").isSteamDeck then
		return "deck"
	end

	local var_4_1 = var_0_1.gamepad()
	local var_4_2 = var_4_1 and var_4_1:getName():lower() or ""

	if var_0_20(var_4_2, {
		"dualsense",
		"dualshock",
		"ps5",
		"ps4",
		"ps3",
		"sony",
		"playstation"
	}) then
		return "ps"
	end

	if var_0_20(var_4_2, {
		"nintendo",
		"switch",
		"joy%-con"
	}) then
		return "switch"
	end

	if var_4_2:find("steam deck") then
		return "deck"
	end

	return "xbox"
end

local function var_0_21(arg_5_0)
	love.graphics.setColor(var_0_9[1], var_0_9[2], var_0_9[3], 1)
	love.graphics.circle("fill", 0, 0, arg_5_0)
	var_0_0.setInk(0.9)
	love.graphics.setLineWidth(1.5)
	love.graphics.circle("line", 0, 0, arg_5_0)
end

local function var_0_22(arg_6_0, arg_6_1)
	love.graphics.setFont(arg_6_1)
	var_0_0.setInk(1)
	love.graphics.print(arg_6_0, -arg_6_1:getWidth(arg_6_0) / 2, -arg_6_1:getHeight() / 2)
end

local function var_0_23(arg_7_0, arg_7_1, arg_7_2)
	var_0_21(arg_7_2)

	if arg_7_1 ~= "ps" then
		var_0_22((var_0_6[arg_7_1] or var_0_6.xbox)[arg_7_0], var_0_3.fonts.tiny)

		return
	end

	love.graphics.setLineWidth(1.8)
	var_0_0.setInk(1)

	local var_7_0 = arg_7_2 * 0.46

	if arg_7_0 == "a" then
		love.graphics.line(-var_7_0, -var_7_0, var_7_0, var_7_0)
		love.graphics.line(-var_7_0, var_7_0, var_7_0, -var_7_0)
	elseif arg_7_0 == "b" then
		love.graphics.circle("line", 0, 0, var_7_0)
	elseif arg_7_0 == "x" then
		love.graphics.rectangle("line", -var_7_0, -var_7_0, var_7_0 * 2, var_7_0 * 2)
	else
		love.graphics.polygon("line", 0, -var_7_0, var_7_0, var_7_0 * 0.85, -var_7_0, var_7_0 * 0.85)
	end
end

local function var_0_24(arg_8_0, arg_8_1)
	local var_8_0 = var_0_10 * 1.5
	local var_8_1 = var_0_10 * (arg_8_0:sub(2) == "b" and 0.72 or 0.9)

	love.graphics.setColor(var_0_9[1], var_0_9[2], var_0_9[3], 1)
	love.graphics.rectangle("fill", -var_8_0 / 2, -var_8_1 / 2, var_8_0, var_8_1, var_8_1 * 0.35)
	var_0_0.setInk(0.9)
	love.graphics.setLineWidth(1.5)
	love.graphics.rectangle("line", -var_8_0 / 2, -var_8_1 / 2, var_8_0, var_8_1, var_8_1 * 0.35)
	var_0_22((var_0_7[arg_8_1] or var_0_7.xbox)[arg_8_0], var_0_3.fonts.tiny)
end

local function var_0_25(arg_9_0, arg_9_1)
	var_0_0.setInk(0.55)
	love.graphics.setLineWidth(1.2)
	love.graphics.circle("line", 0, 0, arg_9_1)
	love.graphics.setColor(var_0_9[1], var_0_9[2], var_0_9[3], 1)
	love.graphics.circle("fill", 0, 0, arg_9_1 * 0.55)
	var_0_0.setInk(0.9)
	love.graphics.setLineWidth(1.5)
	love.graphics.circle("line", 0, 0, arg_9_1 * 0.55)
	var_0_22(arg_9_0 == "ls" and "L" or "R", var_0_3.fonts.tiny)
end

local function var_0_26(arg_10_0)
	local var_10_0 = arg_10_0 * 0.62

	love.graphics.setColor(var_0_9[1], var_0_9[2], var_0_9[3], 1)
	love.graphics.rectangle("fill", -var_10_0 / 2, -arg_10_0, var_10_0, arg_10_0 * 2, 2)
	love.graphics.rectangle("fill", -arg_10_0, -var_10_0 / 2, arg_10_0 * 2, var_10_0, 2)
	var_0_0.setInk(0.9)
	love.graphics.setLineWidth(1.2)
	love.graphics.rectangle("line", -var_10_0 / 2, -arg_10_0, var_10_0, arg_10_0 * 2, 2)
	love.graphics.rectangle("line", -arg_10_0, -var_10_0 / 2, arg_10_0 * 2, var_10_0, 2)
end

local function var_0_27(arg_11_0)
	var_0_21(arg_11_0)
	var_0_0.setInk(1)
	love.graphics.setLineWidth(1.6)

	local var_11_0 = arg_11_0 * 0.42

	for iter_11_0 = -1, 1 do
		love.graphics.line(-var_11_0, iter_11_0 * var_11_0 * 0.85, var_11_0, iter_11_0 * var_11_0 * 0.85)
	end
end

local function var_0_28(arg_12_0)
	local var_12_0 = var_0_4.style()
	local var_12_1 = var_0_10 / 2

	if arg_12_0 == "a" or arg_12_0 == "b" or arg_12_0 == "x" or arg_12_0 == "y" then
		var_0_23(arg_12_0, var_12_0, var_12_1)
	elseif arg_12_0 == "lb" or arg_12_0 == "rb" or arg_12_0 == "lt" or arg_12_0 == "rt" then
		var_0_24(arg_12_0, var_12_0)
	elseif arg_12_0 == "ls" or arg_12_0 == "rs" then
		var_0_25(arg_12_0, var_12_1)
	elseif arg_12_0 == "dpad" then
		var_0_26(var_12_1)
	elseif arg_12_0 == "start" then
		var_0_27(var_12_1)
	else
		var_0_21(var_12_1)
		var_0_22("?", var_0_3.fonts.tiny)
	end
end

function var_0_4.width(arg_13_0, arg_13_1)
	return arg_13_1 * ((arg_13_0 == "lb" or arg_13_0 == "rb" or arg_13_0 == "lt" or arg_13_0 == "rt") and 1.5 or 1)
end

function var_0_4.draw(arg_14_0, arg_14_1, arg_14_2, arg_14_3, arg_14_4)
	love.graphics.push()
	love.graphics.translate(arg_14_1, arg_14_2)

	local var_14_0 = var_0_19(arg_14_0)

	if var_14_0 then
		local var_14_1 = arg_14_3 / var_14_0:getHeight()

		love.graphics.setColor(1, 1, 1, arg_14_4 or 1)
		love.graphics.draw(var_14_0, -var_14_0:getWidth() * var_14_1 / 2, -arg_14_3 / 2, 0, var_14_1, var_14_1)
	else
		love.graphics.scale(arg_14_3 / var_0_10, arg_14_3 / var_0_10)
		var_0_28(arg_14_0)
	end

	love.graphics.pop()
	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_4.setHints(arg_15_0)
	var_0_17 = arg_15_0
	var_0_18 = 2
end

local function var_0_29(arg_16_0)
	local var_16_0 = var_0_8[arg_16_0]

	return var_16_0 and require("i18n").t(var_16_0) or "?"
end

local function var_0_30(arg_17_0, arg_17_1)
	return arg_17_1:getWidth(arg_17_0) + 12
end

local function var_0_31(arg_18_0, arg_18_1, arg_18_2, arg_18_3)
	local var_18_0 = var_0_30(arg_18_0, arg_18_3)

	love.graphics.setColor(var_0_9[1], var_0_9[2], var_0_9[3], 1)
	love.graphics.rectangle("fill", arg_18_1, arg_18_2 - var_0_11 / 2, var_18_0, var_0_11, 4)
	var_0_0.setInk(0.9)
	love.graphics.setLineWidth(1.2)
	love.graphics.rectangle("line", arg_18_1, arg_18_2 - var_0_11 / 2, var_18_0, var_0_11, 4)
	love.graphics.setFont(arg_18_3)
	var_0_0.setInk(1)
	love.graphics.print(arg_18_0, arg_18_1 + 6, arg_18_2 - arg_18_3:getHeight() / 2)

	return var_18_0
end

local function var_0_32(arg_19_0, arg_19_1, arg_19_2)
	if arg_19_1 then
		return var_0_30(arg_19_0[3] or var_0_29(arg_19_0[1]), arg_19_2)
	end

	return var_0_4.width(arg_19_0[1], var_0_12)
end

local function var_0_33(arg_20_0, arg_20_1)
	local var_20_0 = 0

	for iter_20_0, iter_20_1 in ipairs(var_0_17) do
		var_20_0 = var_20_0 + var_0_32(iter_20_1, arg_20_0, arg_20_1) + var_0_14 + arg_20_1:getWidth(iter_20_1[2])

		if iter_20_0 < #var_0_17 then
			var_20_0 = var_20_0 + var_0_13
		end
	end

	return var_20_0
end

function var_0_4.drawHints()
	if var_0_18 <= 0 or not var_0_17 or #var_0_17 == 0 then
		return
	end

	var_0_18 = var_0_18 - 1

	if var_0_1.mode() ~= "focus" then
		return
	end

	local var_21_0 = not var_0_1.padActive()

	if not var_21_0 and not var_0_1.gamepad() then
		return
	end

	local var_21_1, var_21_2 = var_0_2.dims()
	local var_21_3 = var_0_3.fonts.tiny
	local var_21_4 = var_0_33(var_21_0, var_21_3)
	local var_21_5 = math.min(var_0_12 + 12, var_0_4.BAND - 4)
	local var_21_6 = math.floor(var_21_1 / 2 - (var_21_4 + var_0_15 * 2) / 2)
	local var_21_7 = math.floor(var_21_2 - var_0_4.BAND / 2 - var_21_5 / 2)

	love.graphics.setColor(var_0_0.DARK_BG[1], var_0_0.DARK_BG[2], var_0_0.DARK_BG[3], 0.78)
	love.graphics.rectangle("fill", var_21_6, var_21_7, var_21_4 + var_0_15 * 2, var_21_5, 8)

	local var_21_8 = var_21_6 + var_0_15
	local var_21_9 = var_21_7 + var_21_5 / 2

	for iter_21_0, iter_21_1 in ipairs(var_0_17) do
		local var_21_10

		if var_21_0 then
			var_21_10 = var_0_31(iter_21_1[3] or var_0_29(iter_21_1[1]), var_21_8, var_21_9, var_21_3)
		else
			var_21_10 = var_0_4.width(iter_21_1[1], var_0_12)

			var_0_4.draw(iter_21_1[1], var_21_8 + var_21_10 / 2, var_21_9, var_0_12)
		end

		var_21_8 = var_21_8 + var_21_10 + var_0_14

		love.graphics.setFont(var_21_3)
		var_0_0.setInk(0.85)
		love.graphics.print(iter_21_1[2], var_21_8, var_21_9 - var_21_3:getHeight() / 2)

		var_21_8 = var_21_8 + var_21_3:getWidth(iter_21_1[2]) + var_0_13
	end

	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_4
