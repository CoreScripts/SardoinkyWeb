local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("typewriter")
local var_0_3 = require("shrimpface")
local var_0_4 = require("camera")
local var_0_5 = require("i18n").t
local var_0_6 = {}
local var_0_7 = {
	talk = 5.2,
	face = 3.2,
	eyes = 1.8
}
local var_0_8 = 1.6
local var_0_9 = 2.8
local var_0_10 = {
	HOLD = 1.4,
	AFTER = 1.5,
	LINGER = 1.1
}
local var_0_11 = 0.62
local var_0_12 = 0.45
local var_0_13 = 0.5
local var_0_14 = {
	GLINT = 0.6,
	BOOST = 1.3
}
local var_0_15 = {
	0.68,
	0.72,
	0.95
}
local var_0_16 = {
	0.85,
	0.05
}
local var_0_17 = {
	BREATH = 0.006,
	X = 0.4,
	SPAN = 0.6,
	PUSH = 0.1,
	PUSH_EASE = 0.5,
	SWAY = 3,
	SIZE = 0.85
}
local var_0_18 = 18
local var_0_19 = 420
local var_0_20 = 3
local var_0_21 = {
	QUIET = 0.12,
	CYCLE = 0.28,
	OPEN = 0.16
}
local var_0_22 = {}

for iter_0_0, iter_0_1 in ipairs({
	" ",
	".",
	",",
	"!",
	"?",
	":",
	";",
	"-",
	"'",
	"\"",
	"…",
	"。",
	"，",
	"？",
	"！",
	"、",
	"—"
}) do
	var_0_22[iter_0_1] = true
end

local var_0_23 = {
	TIME = 0.7,
	WORD = 0.05
}
local var_0_24 = {
	PITCH = 0.5,
	EASE = 0.6,
	VOL = 0.35
}
local var_0_25 = "shrimpend"
local var_0_26 = {
	"shrimpend.line1",
	"shrimpend.line2",
	"shrimpend.line3",
	"shrimpend.line4",
	"shrimpend.line5",
	"shrimpend.line6",
	"shrimpend.line7",
	"shrimpend.line8",
	{
		line = "shrimpend.ask",
		choices = {
			{
				"shrimpend.re_a",
				"shrimpend.ans_a"
			},
			{
				"shrimpend.re_b",
				"shrimpend.ans_b"
			}
		}
	},
	"shrimpend.line9",
	"shrimpend.line10",
	"shrimpend.line11"
}
local var_0_27 = 230
local var_0_28 = 10
local var_0_29 = 6
local var_0_30 = 236
local var_0_31 = 26
local var_0_32 = 4
local var_0_33 = 10
local var_0_34 = var_0_4.CINEMA_MAX + 12
local var_0_35 = 0.18
local var_0_36 = 170
local var_0_37 = 8
local var_0_38 = 12
local var_0_39 = 6
local var_0_40 = 0.2
local var_0_41 = 0.07
local var_0_42 = 40
local var_0_43 = 0.4
local var_0_44 = {
	ellipsisDot = 0.32,
	pauseMark = 0.5,
	ellipsisEnd = 0.8,
	speed = 26
}
local var_0_45 = 0.8
local var_0_46 = 0.16
local var_0_47 = 0
local var_0_48
local var_0_49
local var_0_50
local var_0_51
local var_0_52
local var_0_53
local var_0_54
local var_0_55 = {}
local var_0_56
local var_0_57 = false
local var_0_58 = 0
local var_0_59 = 0
local var_0_60 = 0
local var_0_61
local var_0_62 = false
local var_0_63
local var_0_64 = 0
local var_0_65 = false
local var_0_66 = false
local var_0_67 = 0
local var_0_68
local var_0_69

var_0_44.width = var_0_27 - var_0_28 * 2

function var_0_44.onLetter(arg_1_0, arg_1_1)
	if arg_1_0 == 1 or arg_1_1.ch == " " then
		var_0_62 = false
	end

	if var_0_22[arg_1_1.ch] then
		return
	end

	if not var_0_62 then
		var_0_62, var_0_61 = true, 0
	end

	if not var_0_63 then
		var_0_64 = 0
	end

	var_0_63 = 0

	if arg_1_0 % 2 ~= 0 then
		return
	end

	local var_1_0 = (0.88 + arg_1_1.ch:byte(1) % 9 * 0.035) * var_0_45

	if arg_1_1.fx == "sad" then
		var_1_0 = var_1_0 * 0.85
	elseif var_0_2.EMPH[arg_1_1.fx] then
		var_1_0 = var_1_0 * 0.92
	elseif arg_1_1.fx == "shake" or arg_1_1.fx == "tremble" then
		var_1_0 = var_1_0 * (0.95 + love.math.random() * 0.15)
	end

	var_0_1.playVoice(var_0_1.sounds.shrimpVoice, var_1_0, var_0_46)
end

local var_0_70 = var_0_2.new(var_0_44)

local function var_0_71(arg_2_0)
	var_0_49, var_0_50, var_0_51 = arg_2_0, nil, 0

	var_0_70:open(function()
		return var_0_5(var_0_49)
	end)

	var_0_52, var_0_53, var_0_54 = nil
end

local function var_0_72()
	local var_4_0 = var_0_26[var_0_48]

	return type(var_4_0) == "table" and var_0_49 == var_4_0.line and var_4_0.choices or nil
end

local function var_0_73()
	return var_0_50 ~= nil and var_0_72() ~= nil and not var_0_53
end

local function var_0_74()
	var_0_48 = (var_0_48 or 0) + 1

	local var_6_0 = var_0_26[var_0_48]

	if var_6_0 then
		var_0_71(type(var_6_0) == "table" and var_6_0.line or var_6_0)

		return
	end

	var_0_49, var_0_56 = nil, var_0_47

	var_0_1.playVoice(var_0_1.sounds.tinHandle, 0.5, 1)
end

local function var_0_75(arg_7_0)
	var_0_53, var_0_54, var_0_52 = arg_7_0, 0, arg_7_0

	var_0_1.playVoice(var_0_1.sounds.typeBlip, 1.2, 0.3)
end

local function var_0_76()
	if not var_0_49 then
		return
	end

	if not var_0_50 then
		var_0_70:finish()

		var_0_50 = 0
	elseif var_0_53 then
		return
	elseif var_0_72() then
		var_0_75(var_0_52 or 1)
	else
		var_0_74()
	end
end

local function var_0_77(arg_9_0)
	if not var_0_73() then
		return
	end

	local var_9_0 = #var_0_72()

	var_0_52 = var_0_52 and (var_0_52 - 1 + arg_9_0) % var_9_0 + 1 or arg_9_0 > 0 and 1 or var_9_0
end

local function var_0_78(arg_10_0)
	if not var_0_49 then
		return
	end

	var_0_51 = math.min(var_0_35, var_0_51 + arg_10_0)

	var_0_70:update(arg_10_0)

	if not var_0_50 then
		if var_0_70.done then
			var_0_50 = 0
		end

		return
	end

	var_0_50 = var_0_50 + arg_10_0

	if var_0_53 then
		var_0_54 = var_0_54 + arg_10_0

		if var_0_54 >= var_0_43 then
			var_0_71(var_0_72()[var_0_53][2])
		end
	end
end

local function var_0_79(arg_11_0, arg_11_1)
	local var_11_0 = var_0_1.sounds.shrimpDrone

	if not arg_11_1 then
		if var_0_66 then
			var_11_0:stop()
		end

		var_0_66, var_0_67 = false, 0

		return
	end

	if not var_0_66 then
		var_0_66 = true

		var_11_0:setPitch(var_0_24.PITCH)
		var_0_1.playSfx(var_11_0, false, 0)
	end

	var_0_67 = var_0_67 + (var_0_24.VOL - var_0_67) * math.min(1, arg_11_0 * var_0_24.EASE)

	var_11_0:setVolume(var_0_1.sfxMuted and 0 or (require("prefs").get("sfxVolume") or 1) * var_0_67)
end

local var_0_80 = {}

local function var_0_81(arg_12_0, arg_12_1)
	local var_12_0 = var_0_3.EYES
	local var_12_1 = var_0_1.images.shrimpBody:getHeight()
	local var_12_2 = (var_12_0[1][1] + var_12_0[2][1]) / 2
	local var_12_3 = (var_12_0[1][2] + var_12_0[2][2]) / 2

	var_0_80.s = math.min(arg_12_1 * var_0_17.SIZE / var_12_1, arg_12_0 * var_0_17.SPAN / (var_12_0[2][1] - var_12_0[1][1]))
	var_0_80.cx = arg_12_0 * var_0_17.X
	var_0_80.x0, var_0_80.y0 = var_0_80.cx - var_12_2 * var_0_80.s, arg_12_1 - var_0_4.CINEMA_MAX + 10 - var_12_1 * var_0_80.s
	var_0_80.cy, var_0_80.bottom = var_0_80.y0 + var_12_3 * var_0_80.s, var_0_80.y0 + var_12_1 * var_0_80.s
	var_0_80.ox, var_0_80.oy = math.sin(var_0_47 * 0.37) * var_0_17.SWAY, math.sin(var_0_47 * 0.29 + 1) * var_0_17.SWAY * 0.6
	var_0_80.z = (1 + var_0_17.PUSH * var_0_0.smoothstep(var_0_58)) * (1 + var_0_17.BREATH * math.sin(var_0_47 * 1.2))

	local var_12_4 = var_0_61 and var_0_23.WORD * math.exp(-var_0_61 * 6) * math.cos(var_0_61 * 24) or 0

	var_0_80.sx, var_0_80.sy = 1 + var_12_4, 1 - var_12_4
end

local function var_0_82()
	love.graphics.push()
	love.graphics.translate(var_0_80.cx + var_0_80.ox, var_0_80.cy + var_0_80.oy)
	love.graphics.scale(var_0_80.z, var_0_80.z)
	love.graphics.translate(-var_0_80.cx, -var_0_80.cy)
	love.graphics.translate(var_0_80.cx, var_0_80.bottom)
	love.graphics.scale(var_0_80.sx, var_0_80.sy)
	love.graphics.translate(-var_0_80.cx, -var_0_80.bottom)
end

local function var_0_83(arg_14_0)
	local var_14_0 = var_0_80.x0 + arg_14_0[1] * var_0_80.s
	local var_14_1 = var_0_80.y0 + arg_14_0[2] * var_0_80.s

	return var_0_80.cx + var_0_80.ox + (var_14_0 - var_0_80.cx) * var_0_80.z, var_0_80.cy + var_0_80.oy + (var_14_1 - var_0_80.cy) * var_0_80.z
end

local function var_0_84(arg_15_0, arg_15_1, arg_15_2)
	local var_15_0 = 0
	local var_15_1 = 0

	if arg_15_1 and arg_15_2 then
		local var_15_2 = arg_15_1 - (var_0_80.cx + var_0_80.ox)
		local var_15_3 = arg_15_2 - (var_0_80.cy + var_0_80.oy)
		local var_15_4 = math.sqrt(var_15_2 * var_15_2 + var_15_3 * var_15_3)

		if var_15_4 > 0.5 then
			local var_15_5 = math.min(var_15_4 / var_0_19, 1) * var_0_18

			var_15_0, var_15_1 = var_15_2 / var_15_4 * var_15_5, var_15_3 / var_15_4 * var_15_5 * 0.6
		end
	end

	local var_15_6 = math.min(1, arg_15_0 * var_0_20)

	var_0_59, var_0_60 = var_0_59 + (var_15_0 - var_0_59) * var_15_6, var_0_60 + (var_15_1 - var_0_60) * var_15_6
end

local function var_0_85(arg_16_0, arg_16_1)
	if not var_0_68 then
		local var_16_0 = var_0_16[1]
		local var_16_1 = var_0_16[2]

		var_0_68 = love.graphics.newMesh({
			{
				0,
				0,
				0,
				0,
				0,
				0,
				0,
				var_16_0
			},
			{
				1,
				0,
				1,
				0,
				0,
				0,
				0,
				var_16_0
			},
			{
				1,
				1,
				1,
				1,
				0,
				0,
				0,
				var_16_1
			},
			{
				0,
				1,
				0,
				1,
				0,
				0,
				0,
				var_16_1
			}
		}, "fan", "static")
	end

	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_0_68, 0, 0, 0, arg_16_0, arg_16_1)
end

local function var_0_86(arg_17_0)
	love.graphics.setColor(arg_17_0 * var_0_15[1], arg_17_0 * var_0_15[2], arg_17_0 * var_0_15[3], 1)
end

local var_0_87 = {}

local function var_0_88(arg_18_0, arg_18_1, arg_18_2, arg_18_3, arg_18_4)
	var_0_86(arg_18_2 * var_0_13)
	love.graphics.rectangle("fill", -2, -2, arg_18_0 + 4, arg_18_1 + 4)
	var_0_82()
	var_0_86(arg_18_2)

	var_0_87[1], var_0_87[2], var_0_87[3] = arg_18_3 * var_0_15[1], arg_18_3 * var_0_15[2], arg_18_3 * var_0_15[3]

	var_0_3.drawFace(var_0_80.x0, var_0_80.y0, var_0_80.s, arg_18_4, var_0_59, var_0_60, var_0_87)
	love.graphics.pop()
	var_0_85(arg_18_0, arg_18_1)

	local var_18_0 = var_0_1.images.sarduunVignette

	love.graphics.draw(var_18_0, -2, -2, 0, (arg_18_0 + 4) / var_18_0:getWidth(), (arg_18_1 + 4) / var_18_0:getHeight())
end

local function var_0_89(arg_19_0, arg_19_1, arg_19_2, arg_19_3)
	local var_19_0 = arg_19_1 + math.sin(love.timer.getTime() * 6) * arg_19_2 * 0.35

	love.graphics.setColor(1, 1, 1, 0.85 * math.min(1, arg_19_3 / 0.25))
	love.graphics.polygon("fill", arg_19_0 - arg_19_2, var_19_0 - arg_19_2, arg_19_0 + arg_19_2, var_19_0 - arg_19_2, arg_19_0, var_19_0 + arg_19_2 * 0.3)
end

local var_0_90
local var_0_91
local var_0_92

require("i18n").onChange(function()
	var_0_90 = nil
end)

local function var_0_93(arg_21_0)
	local var_21_0 = var_0_1.fonts.small

	if var_0_90 ~= arg_21_0 or var_0_91 ~= var_21_0 then
		local var_21_1 = var_21_0:getHeight() + 2

		var_0_92, var_0_90, var_0_91 = {
			w = 0,
			h = -var_0_39
		}, arg_21_0, var_21_0

		for iter_21_0, iter_21_1 in ipairs(arg_21_0) do
			local var_21_2 = var_0_5(iter_21_1[1])
			local var_21_3, var_21_4 = var_21_0:getWrap(var_21_2, var_0_36)
			local var_21_5 = {
				text = var_21_2,
				w = var_21_3 + var_0_37 * 2,
				h = #var_21_4 * var_21_1 + var_0_37 * 2
			}

			var_0_92[iter_21_0] = var_21_5
			var_0_92.w, var_0_92.h = math.max(var_0_92.w, var_21_5.w), var_0_92.h + var_21_5.h + var_0_39
		end
	end

	return var_0_92
end

local function var_0_94(arg_22_0, arg_22_1, arg_22_2)
	love.graphics.setFont(var_0_1.fonts.small)

	for iter_22_0, iter_22_1 in ipairs(arg_22_0) do
		local var_22_0 = var_0_55[iter_22_0] or {}

		var_22_0.x, var_22_0.y, var_22_0.w, var_22_0.h = arg_22_1, arg_22_2, iter_22_1.w, iter_22_1.h
		var_0_55[iter_22_0] = var_22_0

		local var_22_1 = var_0_0.clamp((var_0_50 - (iter_22_0 - 1) * var_0_41) / var_0_40, 0, 1)
		local var_22_2 = var_22_1

		if var_0_53 and var_0_53 ~= iter_22_0 then
			var_22_2 = var_22_2 * math.max(0, 1 - var_0_54 / 0.15)
		end

		local var_22_3 = (var_0_53 or var_0_52) == iter_22_0
		local var_22_4 = arg_22_1 + (1 - var_0_0.easeOutCubic(var_22_1)) * var_0_42 - (var_22_3 and 6 or 0)

		if var_22_2 > 0 then
			love.graphics.setColor(1, 1, 1, var_22_2)
			love.graphics.polygon("fill", var_22_4, arg_22_2 + iter_22_1.h, var_22_4 + iter_22_1.w, arg_22_2 + iter_22_1.h, var_22_4 + iter_22_1.w + var_0_29, arg_22_2, var_22_4 + var_0_29, arg_22_2)

			if var_22_3 then
				love.graphics.setColor(0, 0, 0, var_22_2)
				love.graphics.setLineWidth(2)
				love.graphics.polygon("line", var_22_4 + 2, arg_22_2 + iter_22_1.h - 2, var_22_4 + iter_22_1.w - 2, arg_22_2 + iter_22_1.h - 2, var_22_4 + iter_22_1.w + var_0_29 - 2, arg_22_2 + 2, var_22_4 + var_0_29 + 2, arg_22_2 + 2)
				love.graphics.setLineWidth(1)
			end

			love.graphics.setColor(0, 0, 0, var_22_2)
			love.graphics.printf(iter_22_1.text, var_22_4 + var_0_29 / 2 + var_0_37, arg_22_2 + var_0_37, var_0_36, "left")
		end

		arg_22_2 = arg_22_2 + iter_22_1.h + var_0_39
	end
end

local function var_0_95(arg_23_0, arg_23_1, arg_23_2, arg_23_3, arg_23_4)
	if not var_0_49 then
		return
	end

	local var_23_0, var_23_1 = var_0_70:size()
	local var_23_2 = math.max(60, var_23_0 + var_0_28 * 2)
	local var_23_3 = var_0_28 + var_23_1 + var_0_28
	local var_23_4 = var_0_72()
	local var_23_5 = var_23_4 and var_0_93(var_23_4)
	local var_23_6 = arg_23_2 + arg_23_4 + var_0_32
	local var_23_7 = arg_23_3 - 6
	local var_23_8 = var_23_6 + var_0_31
	local var_23_9 = var_23_5 and var_23_8 + var_23_2 + var_0_29 + var_0_38 + var_23_5.w + var_0_29 <= arg_23_0 - var_0_33
	local var_23_10 = math.floor(math.min(var_23_8, arg_23_0 - var_0_33 - var_23_2 - var_0_29))
	local var_23_11 = var_23_5 and not var_23_9 and var_0_39 + var_23_5.h or 0
	local var_23_12 = math.floor(math.max(var_0_34, math.min(arg_23_3 - var_23_3 * 0.7, arg_23_1 - var_0_4.CINEMA_MAX - 8 - var_23_3 - var_23_11)))
	local var_23_13 = var_23_12 + var_23_3
	local var_23_14 = var_0_0.clamp(var_23_7, var_23_12 + 10, var_23_13 - 10)
	local var_23_15 = var_23_10 + var_0_29 * (var_23_13 - var_23_14) / var_23_3 + 2
	local var_23_16 = var_0_0.easeOutBack(var_0_51 / var_0_35)

	love.graphics.push()
	love.graphics.translate(var_23_6, var_23_7)
	love.graphics.scale(var_23_16, var_23_16)
	love.graphics.translate(-var_23_6, -var_23_7)
	love.graphics.setColor(0, 0, 0, 1)
	love.graphics.polygon("fill", var_23_10, var_23_13, var_23_10 + var_23_2, var_23_13, var_23_10 + var_23_2 + var_0_29, var_23_12, var_23_10 + var_0_29, var_23_12)
	love.graphics.polygon("fill", var_23_15, var_23_14 - 8, var_23_15, var_23_14 + 8, var_23_6, var_23_7)
	var_0_70:draw(var_23_10 + var_0_29 / 2 + var_0_28, var_23_12 + var_0_28)

	if var_0_50 and not var_23_4 then
		var_0_89(var_23_10 + var_23_2 - 9, var_23_13 - 6, 4, var_0_50)
	end

	love.graphics.pop()

	if var_23_5 and var_0_50 then
		if var_23_9 then
			var_0_94(var_23_5, var_23_10 + var_23_2 + var_0_29 + var_0_38, math.max(var_0_34, var_23_13 - var_23_5.h))
		else
			var_0_94(var_23_5, var_23_10, var_23_13 + var_0_39)
		end
	end

	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_6.suspend()
	if var_0_66 then
		var_0_1.sounds.shrimpDrone:stop()
	end

	var_0_66, var_0_67 = false, 0

	var_0_4.holdBars(false, var_0_25)
end

function var_0_6.reset()
	var_0_6.suspend()

	var_0_47, var_0_48, var_0_49, var_0_50, var_0_51 = 0, nil, nil, nil, 0
	var_0_52, var_0_53, var_0_54, var_0_55 = nil, nil, nil, {}
	var_0_56, var_0_57, var_0_58, var_0_65 = nil, false, 0, false
	var_0_59, var_0_60, var_0_61 = 0, 0
	var_0_62, var_0_63, var_0_64 = false, nil, 0

	var_0_70:open("")
end

function var_0_6.draw(arg_26_0, arg_26_1, arg_26_2, arg_26_3, arg_26_4)
	if var_0_57 then
		return true
	end

	var_0_47 = var_0_47 + arg_26_2

	local var_26_0 = var_0_56 and var_0_47 - var_0_56

	if var_26_0 and var_26_0 >= var_0_10.LINGER + var_0_10.AFTER then
		var_0_57 = true

		var_0_6.suspend()

		return true
	end

	if var_0_47 < var_0_7.eyes then
		return false
	end

	if not var_0_65 then
		var_0_65 = true

		var_0_3.resetBlink()
		var_0_1.playVoice(var_0_1.sounds.subDrop, 0.55, 0.6)
	end

	var_0_79(arg_26_2, not var_0_56)
	var_0_4.holdBars(true, var_0_25)

	if not var_0_48 and var_0_47 >= var_0_7.talk then
		var_0_74()
	end

	var_0_78(arg_26_2)

	if var_0_48 == #var_0_26 and var_0_50 and var_0_50 >= var_0_10.HOLD then
		var_0_74()
	end

	var_0_58 = var_0_58 + (math.min(1, (var_0_48 or 0) / #var_0_26) - var_0_58) * math.min(1, arg_26_2 * var_0_17.PUSH_EASE)

	if var_0_61 then
		var_0_61 = var_0_61 + arg_26_2

		if var_0_61 >= var_0_23.TIME then
			var_0_61 = nil
		end
	end

	var_0_81(arg_26_0, arg_26_1)
	var_0_84(arg_26_2, arg_26_3, arg_26_4)

	local var_26_1 = var_0_14.GLINT * var_0_0.smoothstep(var_0_0.clamp((var_0_47 - var_0_7.eyes) / var_0_8, 0, 1))

	var_0_3.updateBlink(arg_26_2, var_26_0 ~= nil and var_26_0 >= var_0_10.LINGER)

	local var_26_2 = 0

	if not var_26_0 then
		var_26_2 = var_0_11 * var_0_0.smoothstep(var_0_0.clamp((var_0_47 - var_0_7.face) / var_0_9, 0, 1)) * (1 - var_0_12 * var_0_58)
	end

	if var_0_63 then
		var_0_63, var_0_64 = var_0_63 + arg_26_2, var_0_64 + arg_26_2

		if var_0_63 >= var_0_21.QUIET then
			var_0_63 = nil
		end
	end

	local var_26_3 = var_0_63 ~= nil and var_0_64 % var_0_21.CYCLE < var_0_21.OPEN

	var_0_88(arg_26_0, arg_26_1, var_26_2, math.max(var_26_2 * var_0_14.BOOST, var_26_1), var_26_3)

	if not var_26_0 then
		local var_26_4, var_26_5 = var_0_83(var_0_3.MOUTH)

		var_0_95(arg_26_0, arg_26_1, var_26_4, var_26_5, var_0_30 * var_0_80.s * var_0_80.z)
	end

	return false
end

local function var_0_96(arg_27_0, arg_27_1)
	if not var_0_73() then
		return nil
	end

	for iter_27_0, iter_27_1 in ipairs(var_0_55) do
		if arg_27_0 >= iter_27_1.x and arg_27_0 <= iter_27_1.x + iter_27_1.w + var_0_29 and arg_27_1 >= iter_27_1.y and arg_27_1 <= iter_27_1.y + iter_27_1.h then
			return iter_27_0
		end
	end
end

function var_0_6.press(arg_28_0, arg_28_1)
	if var_0_73() then
		local var_28_0 = var_0_96(arg_28_0, arg_28_1)

		if var_28_0 then
			var_0_75(var_28_0)
		end
	else
		var_0_76()
	end
end

function var_0_6.hover(arg_29_0, arg_29_1)
	local var_29_0 = var_0_96(arg_29_0, arg_29_1)

	if var_29_0 then
		var_0_52 = var_29_0
	end

	return var_29_0 ~= nil
end

function var_0_6.keypressed(arg_30_0)
	if arg_30_0 == "space" or arg_30_0 == "return" or arg_30_0 == "kpenter" then
		var_0_76()
	elseif arg_30_0 == "up" then
		var_0_77(-1)
	elseif arg_30_0 == "down" then
		var_0_77(1)
	end
end

function var_0_6.gamepadpressed(arg_31_0)
	if arg_31_0 == "a" or arg_31_0 == "x" then
		var_0_76()
	elseif arg_31_0 == "dpup" then
		var_0_77(-1)
	elseif arg_31_0 == "dpdown" then
		var_0_77(1)
	end
end

return var_0_6
