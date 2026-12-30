local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("resources")
local var_0_3 = require("scenes")
local var_0_4 = require("prefs")
local var_0_5 = require("viewport")
local var_0_6 = require("button")
local var_0_7 = require("dialog")
local var_0_8 = require("input")
local var_0_9 = require("focus")
local var_0_10 = require("subscene")
local var_0_11 = require("keyart")
local var_0_12 = require("i18n")
local var_0_13 = require("tipcard")
local var_0_14 = require("platform").isWeb
local var_0_15 = require("patternfill")
local var_0_16 = var_0_12.t
local var_0_17 = {}
local var_0_18 = 60
local var_0_19 = 155
local var_0_20 = 31
local var_0_21 = 24
local var_0_22 = 210
local var_0_23 = 1.12
local var_0_24 = 18
local var_0_25 = 26
local var_0_26 = 180
local var_0_27 = 12
local var_0_28 = 0.05
local var_0_29 = 26
local var_0_30 = 150
local var_0_31 = 8
local var_0_32 = 200
local var_0_33 = 50
local var_0_34 = 540
local var_0_35 = 135
local var_0_36 = 130
local var_0_37 = 0.4
local var_0_38 = 1
local var_0_39 = 2
local var_0_40 = 3
local var_0_41 = 4
local var_0_42 = 5
local var_0_43 = 6
local var_0_44 = 7
local var_0_45 = 8
local var_0_46 = 9
local var_0_47 = 10
local var_0_48 = 10

if var_0_14 then
	var_0_38, var_0_39, var_0_45 = nil
	var_0_40, var_0_41, var_0_42, var_0_43, var_0_44, var_0_46, var_0_47 = 1, 2, 3, 4, 5, 6, 7
	var_0_48 = 7
end

local var_0_49 = var_0_14 and {
	"master",
	"music",
	"sfx",
	"crt",
	"crtStrength",
	"popFlash",
	"language"
} or {
	"fullscreen",
	"resolution",
	"master",
	"music",
	"sfx",
	"crt",
	"crtStrength",
	"vsync",
	"popFlash",
	"language"
}
local var_0_50 = #var_0_49 + 1
local var_0_51 = {
	fullscreen = var_0_38,
	resolution = var_0_39,
	master = var_0_40,
	music = var_0_41,
	sfx = var_0_42,
	crt = var_0_43,
	crtStrength = var_0_44,
	vsync = var_0_45,
	popFlash = var_0_46,
	language = var_0_47
}
local var_0_52 = {
	sfx = "settings.sfx",
	resolution = "settings.resolution",
	language = "settings.language",
	master = "settings.master",
	fullscreen = "settings.fullscreen",
	vsync = "settings.vsync",
	popFlash = "settings.pop_flash",
	music = "settings.music",
	crtStrength = "settings.crt_strength",
	crt = "settings.crt"
}
local var_0_53 = {
	master = {
		pref = "masterVolume",
		row = var_0_40
	},
	music = {
		pref = "musicVolume",
		row = var_0_41
	},
	sfx = {
		pref = "sfxVolume",
		row = var_0_42
	},
	crtStrength = {
		pref = "crtStrength",
		row = var_0_44
	}
}
local var_0_54 = {
	"master",
	"music",
	"sfx",
	"crtStrength"
}
local var_0_55 = {
	{
		2560,
		1440
	},
	{
		1920,
		1080
	},
	{
		1600,
		900
	},
	{
		1280,
		720
	},
	{
		1920,
		1200
	},
	{
		1680,
		1050
	},
	{
		1440,
		900
	},
	{
		1280,
		800
	}
}
local var_0_56 = var_0_12.LANGUAGES
local var_0_57 = var_0_0.pointIn
local var_0_58 = var_0_13.new()
local var_0_59 = var_0_9.new()
local var_0_60 = {}
local var_0_61
local var_0_62
local var_0_63
local var_0_64
local var_0_65
local var_0_66
local var_0_67
local var_0_68
local var_0_69
local var_0_70
local var_0_71 = {}
local var_0_72
local var_0_73

local function var_0_74(arg_1_0)
	return var_0_19 + (arg_1_0 - 1) * var_0_20
end

local function var_0_75()
	return var_0_61 / 2 - var_0_21 - var_0_22
end

local function var_0_76()
	return var_0_61 / 2 + var_0_21
end

local function var_0_77(arg_4_0)
	return var_0_76(), var_0_74(arg_4_0) + 4, var_0_25, var_0_25
end

local function var_0_78(arg_5_0)
	return var_0_76(), var_0_74(arg_5_0) + 4, var_0_29, var_0_25
end

local function var_0_79(arg_6_0)
	return var_0_76() + var_0_29 + var_0_31, var_0_74(arg_6_0) + 4, var_0_30, var_0_25
end

local function var_0_80(arg_7_0)
	return var_0_76() + var_0_29 + var_0_31 + var_0_30 + var_0_31, var_0_74(arg_7_0) + 4, var_0_29, var_0_25
end

local function var_0_81(arg_8_0)
	return var_0_76(), var_0_74(arg_8_0) + 4, var_0_29 * 2 + var_0_31 * 2 + var_0_30, var_0_25
end

local function var_0_82(arg_9_0)
	return var_0_76(), var_0_74(arg_9_0) + 14, var_0_26, var_0_27
end

local function var_0_83(arg_10_0)
	local var_10_0, var_10_1, var_10_2, var_10_3 = var_0_82(arg_10_0)

	return var_10_0 - 6, var_10_1 - 10, var_10_2 + 12, var_10_3 + 20
end

local function var_0_84()
	return var_0_61 / 2 - var_0_32 / 2, var_0_62 - 110, var_0_32, var_0_33
end

local function var_0_85()
	local var_12_0 = math.min(var_0_62 - var_0_36 - var_0_35, var_0_19 + (var_0_48 - 1) * var_0_20 + 51 - var_0_35)

	return var_0_61 / 2 - var_0_34 / 2, var_0_35, var_0_34, var_12_0
end

local function var_0_86()
	var_0_7.open(var_0_16("settings.crt_off_title"), var_0_16("settings.crt_off_body"), {
		{
			label = var_0_16("settings.crt_off_confirm"),
			action = function()
				var_0_4.set("crt", false)
			end
		},
		{
			label = var_0_16("common.nevermind")
		}
	})
end

local function var_0_87()
	var_0_7.open(var_0_16("settings.crt_on_title"), var_0_16("settings.crt_on_body"), {
		{
			label = var_0_16("settings.crt_on_confirm")
		}
	})
end

local function var_0_88()
	if var_0_66 then
		var_0_66.label = var_0_16("common.back")
	end
end

local function var_0_89(arg_17_0)
	local var_17_0 = math.floor(arg_17_0 / var_0_28 + 0.5)

	if var_17_0 == var_0_72 then
		return
	end

	var_0_72 = var_17_0

	var_0_2.playSfx(var_0_2.voice(var_0_2.sounds.dragClick), 0.1, 0.45)
end

local function var_0_90(arg_18_0)
	var_0_4.set(arg_18_0, not var_0_4.get(arg_18_0))
	var_0_2.playSfx(var_0_2.sounds.btnClick, true)
end

local function var_0_91(arg_19_0, arg_19_1)
	local var_19_0 = var_0_53[arg_19_0]
	local var_19_1, var_19_2, var_19_3 = var_0_82(var_19_0.row)
	local var_19_4 = var_0_0.clamp((arg_19_1 - var_19_1) / var_19_3, 0, 1)

	var_0_4.set(var_19_0.pref, var_19_4, true)
	var_0_89(var_19_4)
end

local function var_0_92(arg_20_0, arg_20_1)
	local var_20_0 = var_0_0.clamp((var_0_4.get(arg_20_0) or 1) + arg_20_1 * var_0_28, 0, 1)

	var_0_4.set(arg_20_0, var_20_0)
	var_0_89(var_20_0)
end

local function var_0_93()
	if var_0_68 then
		var_0_4.save()
	end

	var_0_68 = nil
end

local function var_0_94()
	local var_22_0, var_22_1 = love.window.getDesktopDimensions()

	if not var_22_0 or not var_22_1 or not (var_22_0 > 0) or not (var_22_1 > 0) then
		return nil, nil
	end

	return var_22_0, var_22_1
end

local function var_0_95()
	if var_0_73 then
		return
	end

	local var_23_0, var_23_1 = var_0_94()
	local var_23_2 = var_23_0 and var_23_1 and var_23_0 / var_23_1 or 1.7777777777777777
	local var_23_3 = {}
	local var_23_4 = {}

	local function var_23_5(arg_24_0)
		local var_24_0 = arg_24_0[1] .. "x" .. arg_24_0[2]

		if not var_23_3[var_24_0] then
			var_23_3[var_24_0] = true
			var_23_4[#var_23_4 + 1] = arg_24_0
		end
	end

	if var_23_0 and var_23_1 then
		var_23_5({
			math.floor(720 * var_23_2 + 0.5),
			720
		})
		var_23_5({
			var_23_0,
			var_23_1
		})
	end

	for iter_23_0, iter_23_1 in ipairs(var_0_55) do
		local var_23_6 = not var_23_0 or var_23_0 >= iter_23_1[1] and var_23_1 >= iter_23_1[2]
		local var_23_7 = iter_23_1[1] / iter_23_1[2] <= var_23_2 + 0.01

		if var_23_6 and var_23_7 then
			var_23_5(iter_23_1)
		end
	end

	if #var_23_4 == 0 then
		var_23_5({
			1280,
			720
		})
	end

	table.sort(var_23_4, function(arg_25_0, arg_25_1)
		return arg_25_0[1] * arg_25_0[2] < arg_25_1[1] * arg_25_1[2]
	end)

	var_0_73 = var_23_4
end

local function var_0_96()
	local var_26_0 = var_0_4.get("resW")
	local var_26_1 = var_0_4.get("resH")

	for iter_26_0, iter_26_1 in ipairs(var_0_73) do
		if iter_26_1[1] == var_26_0 and iter_26_1[2] == var_26_1 then
			return iter_26_0
		end
	end

	return 1
end

local function var_0_97(arg_27_0)
	var_0_95()

	local var_27_0 = (var_0_96() - 1 + arg_27_0) % #var_0_73 + 1
	local var_27_1 = var_0_73[var_27_0]

	var_0_4.setResolution(var_27_1[1], var_27_1[2])
	var_0_2.playSfx(var_0_2.sounds.btnClick, true)
end

local function var_0_98()
	local var_28_0 = var_0_12.current()

	for iter_28_0, iter_28_1 in ipairs(var_0_56) do
		if iter_28_1.id == var_28_0 then
			return iter_28_0
		end
	end

	return 1
end

local function var_0_99(arg_29_0)
	local var_29_0 = (var_0_98() - 1 + arg_29_0) % #var_0_56 + 1

	var_0_4.set("language", var_0_56[var_29_0].id)
	var_0_88()
	var_0_2.playSfx(var_0_2.sounds.btnClick, true)
end

local function var_0_100()
	var_0_2.playSfx(var_0_2.sounds.btnClick, true)

	if var_0_4.get("crt") then
		var_0_86()
	else
		var_0_4.set("crt", true)
		var_0_87()
	end
end

local function var_0_101(arg_31_0, arg_31_1)
	return {
		isHit = function(arg_32_0, arg_32_1)
			return var_0_57(arg_32_0, arg_32_1, var_0_77(arg_31_0))
		end,
		action = arg_31_1
	}
end

local function var_0_102(arg_33_0, arg_33_1)
	return {
		isHit = function(arg_34_0, arg_34_1)
			return var_0_57(arg_34_0, arg_34_1, var_0_83(arg_33_0))
		end,
		action = function()
			var_0_92(arg_33_1, 1)
		end,
		adjust = function(arg_36_0)
			var_0_92(arg_33_1, arg_36_0)
		end
	}
end

local function var_0_103(arg_37_0, arg_37_1)
	return {
		isHit = function(arg_38_0, arg_38_1)
			return var_0_57(arg_38_0, arg_38_1, var_0_81(arg_37_0))
		end,
		action = function()
			arg_37_1(1)
		end,
		adjust = function(arg_40_0)
			arg_37_1(arg_40_0)
		end
	}
end

local function var_0_104()
	local var_41_0 = {}

	if not var_0_14 then
		var_41_0[#var_41_0 + 1] = var_0_101(var_0_38, function()
			var_0_90("fullscreen")
		end)
		var_41_0[#var_41_0 + 1] = var_0_103(var_0_39, var_0_97)
	end

	var_41_0[#var_41_0 + 1] = var_0_102(var_0_40, "masterVolume")
	var_41_0[#var_41_0 + 1] = var_0_102(var_0_41, "musicVolume")
	var_41_0[#var_41_0 + 1] = var_0_102(var_0_42, "sfxVolume")
	var_41_0[#var_41_0 + 1] = var_0_101(var_0_43, function()
		var_0_100()
	end)
	var_41_0[#var_41_0 + 1] = var_0_102(var_0_44, "crtStrength")

	if not var_0_14 then
		var_41_0[#var_41_0 + 1] = var_0_101(var_0_45, function()
			var_0_90("vsync")
		end)
	end

	var_41_0[#var_41_0 + 1] = var_0_101(var_0_46, function()
		var_0_90("popFlash")
	end)
	var_41_0[#var_41_0 + 1] = var_0_103(var_0_47, var_0_99)
	var_41_0[#var_41_0 + 1] = {
		isHit = function(arg_46_0, arg_46_1)
			return var_0_6.hit(arg_46_0, arg_46_1, var_0_84())
		end,
		action = function()
			var_0_66.action()
		end
	}

	return var_41_0
end

local function var_0_105()
	local var_48_0 = var_0_6.new(var_0_16("common.back"), function()
		var_0_3.switch(var_0_65)
	end)

	var_48_0.pattern = var_0_2.images.cashPattern

	return var_48_0
end

function var_0_17.enter(arg_50_0)
	var_0_61, var_0_62 = var_0_5.dims()

	var_0_95()

	var_0_63 = {
		y = 0,
		x = 0
	}
	var_0_65 = arg_50_0 and arg_50_0.back or "menu"

	var_0_11.enter()

	var_0_68 = nil
	var_0_69 = nil

	var_0_58:hide()

	var_0_70, var_0_71 = false, {}
	var_0_72 = nil
	var_0_64 = 0
	var_0_67 = false

	var_0_7.close()

	var_0_66 = var_0_105()

	var_0_59:setItems(var_0_104(), 1)
end

local function var_0_106(arg_51_0, arg_51_1)
	var_0_6.update(var_0_66, arg_51_0, false, false)

	var_0_69 = nil

	var_0_58:hide()

	if var_0_8.mode() == "mouse" then
		var_0_8.setCursor(arg_51_1 and var_0_2.cursors.hand or var_0_2.cursors.arrow)
	end
end

local function var_0_107()
	local var_52_0 = var_0_2.fonts.med
	local var_52_1 = var_0_75() + var_0_22
	local var_52_2

	for iter_52_0, iter_52_1 in pairs(var_0_51) do
		local var_52_3 = var_52_0:getWidth(var_0_16(var_0_52[iter_52_0]))
		local var_52_4 = var_0_74(iter_52_1) + 4

		if var_0_63.x >= var_52_1 - var_52_3 - 6 and var_0_63.x <= var_52_1 + 6 and var_0_63.y >= var_52_4 - 2 and var_0_63.y <= var_52_4 + var_52_0:getHeight() + 2 then
			var_52_2 = iter_52_0
		end
	end

	return var_52_2
end

local function var_0_108()
	if var_0_8.mode() == "mouse" then
		local var_53_0 = var_0_107()

		if var_53_0 then
			return var_53_0, var_0_63.x, var_0_63.y
		end
	elseif var_0_69 and var_0_51[var_0_69] then
		return var_0_69, var_0_61 / 2, var_0_74(var_0_51[var_0_69]) + var_0_20 - 6
	end

	return nil
end

local function var_0_109(arg_54_0, arg_54_1)
	for iter_54_0 in pairs(var_0_51) do
		var_0_71[iter_54_0] = var_0_0.approach(var_0_71[iter_54_0] or 0, iter_54_0 == arg_54_0 and 1 or 0, var_0_24, math.min(0.05, arg_54_1 or 0))
	end
end

local function var_0_110(arg_55_0)
	local var_55_0, var_55_1, var_55_2 = var_0_108()

	if var_0_70 ~= false and var_55_0 and var_55_0 ~= var_0_70 then
		var_0_2.playSfx(var_0_2.sounds.btnHover, true)
	end

	var_0_70 = var_55_0

	var_0_109(var_55_0, arg_55_0)

	if var_55_0 and not var_0_68 then
		var_0_58:show(var_55_0, var_0_16("settings.tip." .. var_55_0), var_55_1, var_55_2)
	else
		var_0_58:hide()
	end
end

function var_0_17.update(arg_56_0)
	var_0_61, var_0_62 = var_0_5.dims()

	var_0_11.update(arg_56_0)

	var_0_64 = var_0_64 + (arg_56_0 or 0)
	var_0_63.x, var_0_63.y = var_0_5.mouse()

	require("glyphs").setHints({
		{
			"dpad",
			var_0_16("hint.navigate_adjust")
		},
		{
			"a",
			var_0_16("hint.select")
		},
		{
			"b",
			var_0_16("hint.back")
		}
	})

	local var_56_0, var_56_1 = var_0_7.update(arg_56_0)

	if var_56_0 then
		var_0_106(arg_56_0, var_56_1)

		return
	end

	var_0_59:update()

	local var_56_2 = var_0_59:hoveredIndex()

	var_0_69 = var_56_2 and var_0_49[var_56_2] or nil

	local var_56_3 = var_0_59:isHovered(var_0_50)

	var_0_6.update(var_0_66, arg_56_0, var_56_3, var_0_67)

	if var_0_68 then
		var_0_91(var_0_68, var_0_63.x)
	end

	if var_0_8.mode() == "mouse" then
		local var_56_4 = var_56_3 or var_0_69 ~= nil

		var_0_8.setCursor(var_56_4 and var_0_2.cursors.hand or var_0_2.cursors.arrow)
	end

	var_0_110(arg_56_0)
end

local function var_0_111(arg_57_0, arg_57_1, arg_57_2)
	local var_57_0 = var_0_2.fonts.med

	love.graphics.setFont(var_57_0)

	local var_57_1 = var_0_71[arg_57_2] or 0
	local var_57_2 = var_0_0.lerp(1, var_0_23, var_0_0.easeOutBack(var_57_1, 2.5))
	local var_57_3 = var_0_75() + var_0_22
	local var_57_4 = var_0_74(arg_57_0) + 4 + var_57_0:getHeight() / 2

	love.graphics.push()
	love.graphics.translate(var_57_3, var_57_4)
	love.graphics.scale(var_57_2, var_57_2)
	love.graphics.translate(-var_57_3, -var_57_4)
	var_0_0.setInk(0.92 + 0.08 * var_57_1)
	love.graphics.printf(arg_57_1, var_0_75(), var_0_74(arg_57_0) + 4, var_0_22, "right")
	love.graphics.pop()
end

local function var_0_112(arg_58_0, arg_58_1, arg_58_2, arg_58_3, arg_58_4)
	var_0_111(arg_58_0, arg_58_1, arg_58_3)

	local var_58_0, var_58_1, var_58_2, var_58_3 = var_0_77(arg_58_0)
	local var_58_4 = var_0_69 == arg_58_3

	var_0_0.setColor(var_0_0.INK_FILL)
	love.graphics.rectangle("fill", var_58_0, var_58_1, var_58_2, var_58_3)
	var_0_15.draw(var_0_2.images.cashPattern, var_0_60, "cb" .. arg_58_4, var_58_0 + 2, var_58_1 + 2, var_58_2 - 4, var_58_3 - 4, 0.4, nil, true)
	math.randomseed(arg_58_4)
	var_0_0.setInk(var_58_4 and 0.98 or 0.7)
	love.graphics.setLineWidth(var_58_4 and 2.6 or 2)
	var_0_1.sketchRect(var_58_0, var_58_1, var_58_2, var_58_3, 0.4, 2)
	love.graphics.setLineWidth(1.6)

	if var_0_4.get(arg_58_2) then
		var_0_0.setInk()
		love.graphics.setLineWidth(3)
		love.graphics.line(var_58_0 + 5, var_58_1 + 13, var_58_0 + 11, var_58_1 + 19, var_58_0 + 21, var_58_1 + 7)
		love.graphics.setLineWidth(1.6)
	end
end

local function var_0_113(arg_59_0, arg_59_1, arg_59_2, arg_59_3, arg_59_4)
	var_0_111(arg_59_0, arg_59_1, arg_59_3)

	local var_59_0, var_59_1, var_59_2, var_59_3 = var_0_82(arg_59_0)

	var_0_0.setColor(var_0_0.INK_FILL)
	love.graphics.rectangle("fill", var_59_0, var_59_1, var_59_2, var_59_3)
	var_0_15.draw(var_0_2.images.cashPattern, var_0_60, "sl" .. arg_59_4, var_59_0 + 2, var_59_1 + 2, var_59_2 - 4, var_59_3 - 4, 0.4, nil, true)
	math.randomseed(arg_59_4)
	var_0_0.setInk(var_0_69 == arg_59_3 and 0.85 or 0.55)
	var_0_1.sketchRect(var_59_0, var_59_1, var_59_2, var_59_3, 0.3, 2)

	local var_59_4 = var_0_4.get(arg_59_2) or 1

	var_0_0.setInk(0.55)
	love.graphics.rectangle("fill", var_59_0, var_59_1, var_59_2 * var_59_4, var_59_3)
	var_0_0.setInk()
	love.graphics.rectangle("fill", var_59_0 + var_59_2 * var_59_4 - 6, var_59_1 - 6, 12, var_59_3 + 12, 3, 3)
	love.graphics.setFont(var_0_2.fonts.small)
	var_0_0.setInk(0.7)
	love.graphics.print(string.format("%d%%", math.floor(var_59_4 * 100 + 0.5)), var_59_0 + var_59_2 + 14, var_59_1 - 4)
end

local function var_0_114(arg_60_0, arg_60_1, arg_60_2, arg_60_3, arg_60_4, arg_60_5)
	var_0_0.setColor(var_0_0.INK_FILL)
	love.graphics.rectangle("fill", arg_60_0, arg_60_1, arg_60_2, arg_60_3)
	var_0_15.draw(var_0_2.images.cashPattern, var_0_60, "pick" .. arg_60_4, arg_60_0 + 3, arg_60_1 + 3, arg_60_2 - 6, arg_60_3 - 6, 0.4, nil, true)
	math.randomseed(arg_60_4)
	var_0_0.setInk(arg_60_5 and 0.95 or 0.55)
	love.graphics.setLineWidth(arg_60_5 and 2.4 or 2)
	var_0_1.sketchRect(arg_60_0, arg_60_1, arg_60_2, arg_60_3, 0.35, 2)
	love.graphics.setLineWidth(1.6)
end

local function var_0_115(arg_61_0, arg_61_1, arg_61_2, arg_61_3, arg_61_4)
	var_0_0.setInk(0.9)
	love.graphics.setFont(var_0_2.fonts.med)
	love.graphics.printf(arg_61_0, arg_61_1, arg_61_2 + (arg_61_4 - var_0_2.fonts.med:getHeight()) / 2, arg_61_3, "center")
end

local function var_0_116(arg_62_0, arg_62_1, arg_62_2, arg_62_3, arg_62_4)
	local var_62_0 = var_0_69 == arg_62_3

	var_0_111(arg_62_0, arg_62_1, arg_62_3)

	local var_62_1, var_62_2, var_62_3, var_62_4 = var_0_78(arg_62_0)

	var_0_114(var_62_1, var_62_2, var_62_3, var_62_4, arg_62_4 + 1, var_62_0)
	var_0_115("<", var_62_1, var_62_2, var_62_3, var_62_4)

	local var_62_5, var_62_6, var_62_7, var_62_8 = var_0_79(arg_62_0)

	var_0_114(var_62_5, var_62_6, var_62_7, var_62_8, arg_62_4 + 2, var_62_0)
	var_0_0.setInk(0.92)
	love.graphics.setFont(var_0_2.fonts.small)
	love.graphics.printf(arg_62_2, var_62_5, var_62_6 + (var_62_8 - var_0_2.fonts.small:getHeight()) / 2, var_62_7, "center")

	local var_62_9, var_62_10, var_62_11, var_62_12 = var_0_80(arg_62_0)

	var_0_114(var_62_9, var_62_10, var_62_11, var_62_12, arg_62_4 + 3, var_62_0)
	var_0_115(">", var_62_9, var_62_10, var_62_11, var_62_12)
end

local function var_0_117(arg_63_0)
	local var_63_0, var_63_1, var_63_2, var_63_3 = var_0_85()

	var_0_0.setColor(var_0_0.INK_FILL)
	love.graphics.rectangle("fill", var_63_0, var_63_1, var_63_2, var_63_3)
	var_0_15.draw(var_0_2.images.cashPattern, var_0_60, "panel", var_63_0, var_63_1, var_63_2, var_63_3, var_0_37)
	math.randomseed(arg_63_0)
	var_0_0.setInk(0.55)
	love.graphics.setLineWidth(2.2)
	var_0_1.sketchRect(var_63_0, var_63_1, var_63_2, var_63_3, 0.4, 2)
	love.graphics.setLineWidth(1.6)
end

local function var_0_118()
	if not var_0_14 then
		var_0_112(var_0_38, var_0_16("settings.fullscreen"), "fullscreen", "fullscreen", 311)
		var_0_116(var_0_39, var_0_16("settings.resolution"), string.format("%d x %d", var_0_4.get("resW"), var_0_4.get("resH")), "resolution", 316)
	end

	var_0_113(var_0_40, var_0_16("settings.master"), "masterVolume", "master", 318)
	var_0_113(var_0_41, var_0_16("settings.music"), "musicVolume", "music", 317)
	var_0_113(var_0_42, var_0_16("settings.sfx"), "sfxVolume", "sfx", 319)
	var_0_112(var_0_43, var_0_16("settings.crt"), "crt", "crt", 313)
	var_0_113(var_0_44, var_0_16("settings.crt_strength"), "crtStrength", "crtStrength", 314)

	if not var_0_14 then
		var_0_112(var_0_45, var_0_16("settings.vsync"), "vsync", "vsync", 315)
	end

	var_0_112(var_0_46, var_0_16("settings.pop_flash"), "popFlash", "popFlash", 321)
	var_0_116(var_0_47, var_0_16("settings.language"), var_0_56[var_0_98()].name, "language", 325)
end

function var_0_17.draw()
	var_0_11.draw()
	var_0_10.drawFrame(405)
	var_0_10.drawTitle(var_0_16("settings.title"), var_0_18, var_0_64)
	var_0_117(823)
	var_0_118()

	local var_65_0, var_65_1, var_65_2, var_65_3 = var_0_84()

	var_0_6.draw(var_0_66, var_65_0, var_65_1, var_65_2, var_65_3, 991)
	var_0_10.drawFooter(var_0_61, var_0_62)
	var_0_58:draw()
	var_0_7.draw()
end

local function var_0_119(arg_66_0, arg_66_1, arg_66_2, arg_66_3)
	if var_0_57(arg_66_0, arg_66_1, var_0_78(arg_66_2)) then
		arg_66_3(-1)

		return true
	end

	if var_0_57(arg_66_0, arg_66_1, var_0_80(arg_66_2)) or var_0_57(arg_66_0, arg_66_1, var_0_79(arg_66_2)) then
		arg_66_3(1)

		return true
	end

	return false
end

local function var_0_120(arg_67_0, arg_67_1)
	for iter_67_0, iter_67_1 in ipairs(var_0_54) do
		if var_0_57(arg_67_0, arg_67_1, var_0_83(var_0_53[iter_67_1].row)) then
			var_0_72 = nil

			var_0_91(iter_67_1, arg_67_0)

			var_0_68 = iter_67_1

			return true
		end
	end

	return false
end

function var_0_17.mousepressed(arg_68_0, arg_68_1, arg_68_2)
	if var_0_7.mousepressed(arg_68_0, arg_68_1, arg_68_2) then
		return
	end

	if arg_68_2 ~= 1 then
		return
	end

	if not var_0_14 then
		if var_0_57(arg_68_0, arg_68_1, var_0_77(var_0_38)) then
			var_0_90("fullscreen")

			return
		end

		if var_0_119(arg_68_0, arg_68_1, var_0_39, var_0_97) then
			return
		end
	end

	if var_0_119(arg_68_0, arg_68_1, var_0_47, var_0_99) then
		return
	end

	if var_0_57(arg_68_0, arg_68_1, var_0_77(var_0_43)) then
		var_0_100()

		return
	end

	if not var_0_14 and var_0_57(arg_68_0, arg_68_1, var_0_77(var_0_45)) then
		var_0_90("vsync")

		return
	end

	if var_0_57(arg_68_0, arg_68_1, var_0_77(var_0_46)) then
		var_0_90("popFlash")

		return
	end

	if var_0_120(arg_68_0, arg_68_1) then
		return
	end

	if var_0_6.hit(arg_68_0, arg_68_1, var_0_84()) then
		var_0_67 = true
	end
end

function var_0_17.leave()
	var_0_93()
end

function var_0_17.mousereleased(arg_70_0, arg_70_1, arg_70_2)
	if var_0_7.mousereleased(arg_70_0, arg_70_1, arg_70_2) then
		return
	end

	if arg_70_2 ~= 1 then
		return
	end

	var_0_93()

	if var_0_67 then
		local var_70_0 = var_0_6.hit(arg_70_0, arg_70_1, var_0_84()) or var_0_66.hover

		var_0_67 = false

		if var_70_0 then
			var_0_66.action()
		end
	end
end

function var_0_17.keypressed(arg_71_0)
	if var_0_7.keypressed(arg_71_0) then
		return
	end

	if var_0_59:keypressed(arg_71_0) then
		return
	end

	if arg_71_0 == "escape" then
		var_0_3.switch(var_0_65)
	end
end

function var_0_17.gamepadpressed(arg_72_0, arg_72_1)
	if var_0_7.gamepadpressed(arg_72_0, arg_72_1) then
		return true
	end

	if var_0_59:gamepadpressed(arg_72_0, arg_72_1) then
		return true
	end

	if arg_72_1 == "b" then
		var_0_3.switch(var_0_65)

		return true
	end
end

function var_0_17.gamepadaxis(arg_73_0, arg_73_1, arg_73_2)
	if var_0_7.gamepadaxis(arg_73_0, arg_73_1, arg_73_2) then
		return
	end

	var_0_59:gamepadaxis(arg_73_0, arg_73_1, arg_73_2)
end

return var_0_17
