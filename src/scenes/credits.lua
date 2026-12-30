local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("scenes")
local var_0_3 = require("viewport")
local var_0_4 = require("button")
local var_0_5 = require("floatingtext")
local var_0_6 = require("fishdancers")
local var_0_7 = require("subscene")
local var_0_8 = require("keyart")
local var_0_9 = require("input")
local var_0_10 = require("state")
local var_0_11 = require("yeet")
local var_0_12 = require("i18n").t
local var_0_13 = {}
local var_0_14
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
local var_0_25 = 8.7
local var_0_26 = 2.2
local var_0_27 = 4
local var_0_28 = 3.5
local var_0_29
local var_0_30
local var_0_31
local var_0_32
local var_0_33
local var_0_34
local var_0_35 = 45
local var_0_36 = 5
local var_0_37 = 2
local var_0_38 = 1.2

local function var_0_39()
	return require("fish").rarities.legendary.gradient
end

local var_0_40 = 0.9
local var_0_41 = 2
local var_0_42
local var_0_43

local function var_0_44()
	local var_2_0 = require("cases")
	local var_2_1 = require("fish")
	local var_2_2 = {}
	local var_2_3 = {}

	for iter_2_0 = 1, 2 do
		for iter_2_1, iter_2_2 in ipairs(var_2_0.byMagazine[iter_2_0]) do
			for iter_2_3, iter_2_4 in ipairs(iter_2_2.fishPool or {}) do
				local var_2_4 = var_2_1.byId[iter_2_4.species]

				if var_2_4 and not var_2_2[var_2_4] then
					var_2_2[var_2_4] = true
					var_2_3[#var_2_3 + 1] = var_2_4
				end
			end
		end
	end

	return var_2_3
end

local function var_0_45()
	if not var_0_42 or var_0_21 < var_0_42 or #var_0_43 == 0 then
		return
	end

	var_0_42 = var_0_21 + var_0_40 + love.math.random() * (var_0_41 - var_0_40)

	var_0_11.throw(var_0_43[love.math.random(#var_0_43)])
end

local var_0_46 = 50
local var_0_47 = 40
local var_0_48 = 560
local var_0_49 = {
	0.12,
	0.06,
	0.14,
	0.86
}

local function var_0_50()
	local var_4_0 = require("cases").still_life
	local var_4_1 = require("fish")
	local var_4_2 = {
		{
			note = var_4_0.description
		}
	}

	for iter_4_0, iter_4_1 in ipairs(var_4_0.fishPool) do
		local var_4_3 = var_4_1.byId[iter_4_1.species]

		if var_4_3 and var_4_3.artist then
			var_4_2[#var_4_2 + 1] = var_4_3.artist
			var_4_2[#var_4_2 + 1] = {
				note = var_4_3.artFrom and var_0_12("credits.fish_from_game", var_4_3.name, var_4_3.artFrom) or var_4_3.name
			}
		end
	end

	return var_4_2
end

local var_0_51

local function var_0_52(arg_5_0)
	local var_5_0 = {
		{
			header = var_0_12("credits.game_by"),
			lines = {
				{
					text = "Red Slug Games",
					phaseOff = 0
				},
				{
					h = 100,
					image = "redSlugLogo"
				}
			}
		},
		{
			header = var_0_12("credits.cover_art"),
			lines = {
				"Ochoy"
			}
		},
		{
			header = var_0_12("credits.built_with"),
			lines = {
				{
					h = 64,
					image = "loveLogo"
				}
			}
		},
		{
			header = var_0_12("credits.music_by"),
			lines = {
				{
					sideH = 70,
					phaseOff = 0.7,
					text = "Pablo Alegria",
					side = "pabloLogo"
				}
			}
		},
		{
			header = var_0_12("credits.sound_effects"),
			lines = {
				"Ovani Sound",
				"Shapeforms Audio",
				"Andrea Baroni (Cyberleaf Studio)",
				"FilmCow",
				"Function Loops",
				{
					note = var_0_12("credits.sound_libraries")
				}
			}
		},
		{
			header = var_0_12("credits.additional_art"),
			lines = {
				"Beowulf",
				{
					note = var_0_12("credits.additional_art_for", require("cases").bitfish.name)
				}
			}
		},
		{
			header = require("cases").still_life.name,
			lines = var_0_50()
		},
		{
			header = var_0_12("credits.fonts"),
			lines = {
				"Gochi Hand",
				{
					note = "Huerta Tipográfica · OFL"
				},
				"Grenze Gotisch",
				{
					note = "Omnibus-Type · OFL"
				},
				"Open Sans",
				{
					note = "The Open Sans Project Authors · OFL"
				},
				"Pangolin",
				{
					note = "The Pangolin Project Authors · OFL"
				},
				"Gaegu",
				{
					note = "The Gaegu Project Authors · OFL"
				},
				"ZCOOL KuaiLe",
				{
					note = "The ZCOOL KuaiLe Project Authors · OFL"
				}
			}
		},
		{
			header = var_0_12("credits.special_thanks"),
			lines = {
				"*M*",
				"Someone named edu",
				"Gorilla"
			}
		},
		{
			header = "",
			lines = {
				{
					font = "huge",
					phaseOff = 1.7,
					text = var_0_12("credits.thanks")
				}
			}
		}
	}

	if arg_5_0 then
		table.insert(var_5_0, 1, {
			header = "",
			lines = {
				{
					h = 150,
					image = "titleLogo",
					crop = var_0_1.images.titleLogoArt
				}
			}
		})

		var_5_0[#var_5_0] = {
			header = "",
			lines = {
				{
					font = "huge",
					phaseOff = 1.7,
					text = var_0_12("finale.thanks"),
					gradient = var_0_39()
				}
			}
		}
	end

	return var_5_0
end

local var_0_53 = 48
local var_0_54 = 6
local var_0_55 = 10
local var_0_56 = 0
local var_0_57 = 46
local var_0_58 = 140
local var_0_59 = 0.5
local var_0_60 = {
	1,
	1,
	1
}

local function var_0_61(arg_6_0)
	return var_0_1.creditsFonts()[arg_6_0]
end

local function var_0_62()
	return var_0_61("med")
end

local function var_0_63()
	return var_0_61("header")
end

local function var_0_64()
	return var_0_61("body")
end

local function var_0_65(arg_10_0)
	return type(arg_10_0) == "table" and arg_10_0.note ~= nil
end

local function var_0_66(arg_11_0)
	return var_0_65(arg_11_0) and var_0_56 or var_0_55
end

local var_0_67 = {
	1,
	1,
	1
}
local var_0_68 = 0.55
local var_0_69 = 16

local function var_0_70(arg_12_0)
	local var_12_0 = arg_12_0.side and var_0_1.images[arg_12_0.side]

	if not var_12_0 then
		return 0
	end

	return var_12_0:getWidth() * arg_12_0.sideH / var_12_0:getHeight() + var_0_69
end

local var_0_71 = {
	"huge",
	"big",
	"header",
	"med"
}
local var_0_72 = {
	big = true,
	huge = true,
	med = true,
	header = true
}

local function var_0_73(arg_13_0, arg_13_1)
	if var_0_65(arg_13_0) then
		return var_0_64()
	end

	if type(arg_13_0) ~= "table" or not arg_13_0.font then
		return var_0_63()
	end

	local var_13_0
	local var_13_1 = false

	if not var_0_72[arg_13_0.font] then
		var_13_0 = var_0_1.fonts[arg_13_0.font]

		if var_13_0 and (not arg_13_1 or arg_13_1 >= var_13_0:getWidth(arg_13_0.text) + var_0_70(arg_13_0)) then
			return var_13_0
		end

		var_13_1 = true
	end

	for iter_13_0, iter_13_1 in ipairs(var_0_71) do
		var_13_1 = var_13_1 or iter_13_1 == arg_13_0.font

		if var_13_1 then
			var_13_0 = var_0_61(iter_13_1)

			if not arg_13_1 or arg_13_1 >= var_13_0:getWidth(arg_13_0.text) + var_0_70(arg_13_0) then
				break
			end
		end
	end

	return var_13_0 or var_0_63()
end

local var_0_74 = 60
local var_0_75 = 24
local var_0_76 = 40

local function var_0_77()
	local var_14_0 = var_0_7.BACK_W
	local var_14_1 = var_0_7.BACK_H

	return var_0_14 - var_0_74 - var_14_0, var_0_15 - 64 - var_14_1 / 2, var_14_0, var_14_1
end

local function var_0_78()
	local var_15_0 = var_0_32 and var_0_14 or var_0_14 - 2 * (var_0_7.BACK_W + var_0_75 + var_0_74)
	local var_15_1 = math.max(200, math.min(var_0_14 - 120, var_0_48, var_15_0))
	local var_15_2 = (var_0_14 - var_15_1) / 2
	local var_15_3 = var_0_47
	local var_15_4 = var_0_15 - var_0_76 - var_0_47

	return var_15_2, var_15_3, var_15_1, var_15_4
end

local var_0_79 = {}
local var_0_80

local function var_0_81(arg_16_0, arg_16_1, arg_16_2)
	arg_16_2 = arg_16_2 or var_0_63()

	if arg_16_1 ~= var_0_80 then
		var_0_79, var_0_80 = {}, arg_16_1
	end

	local var_16_0 = var_0_79[arg_16_2]

	if not var_16_0 then
		var_16_0 = {}
		var_0_79[arg_16_2] = var_16_0
	end

	local var_16_1 = var_16_0[arg_16_0]

	if not var_16_1 then
		local var_16_2, var_16_3 = arg_16_2:getWrap(arg_16_0, arg_16_1)

		var_16_1 = arg_16_2:getHeight() * math.max(1, #var_16_3)
		var_16_0[arg_16_0] = var_16_1
	end

	return var_16_1
end

local function var_0_82(arg_17_0, arg_17_1)
	if type(arg_17_0) == "table" then
		if arg_17_0.note then
			return var_0_81(arg_17_0.note, arg_17_1, var_0_64())
		end

		if arg_17_0.image and arg_17_0.crop then
			return arg_17_0.crop[4] * math.min(arg_17_0.h / arg_17_0.crop[4], arg_17_1 / arg_17_0.crop[3])
		end

		if arg_17_0.image then
			return arg_17_0.h
		end

		local var_17_0 = arg_17_0.font and var_0_73(arg_17_0, arg_17_1):getHeight() or var_0_81(arg_17_0.text, arg_17_1)

		return math.max(var_17_0, arg_17_0.sideH or 0)
	end

	return var_0_81(arg_17_0, arg_17_1)
end

local function var_0_83(arg_18_0)
	if arg_18_0.header == "" then
		return 0
	end

	return var_0_62():getHeight() + var_0_54
end

local var_0_84 = 22

local function var_0_85(arg_19_0, arg_19_1)
	local var_19_0 = arg_19_0.lines[1]

	return var_0_62():getWidth(arg_19_0.header) + var_0_84 + var_0_70(var_19_0) + var_0_73(var_19_0, arg_19_1):getWidth(var_19_0.text)
end

local function var_0_86(arg_20_0, arg_20_1)
	return arg_20_0.inline and arg_20_1 >= var_0_85(arg_20_0, arg_20_1)
end

local function var_0_87()
	local var_21_0, var_21_1, var_21_2, var_21_3 = var_0_78()
	local var_21_4 = 0

	for iter_21_0, iter_21_1 in ipairs(var_0_51) do
		if iter_21_0 > 1 then
			var_21_4 = var_21_4 + var_0_53
		end

		local var_21_5 = 1

		if var_0_86(iter_21_1, var_21_2) then
			var_21_4 = var_21_4 + math.max(var_0_62():getHeight(), var_0_82(iter_21_1.lines[1], var_21_2))
			var_21_5 = 2
		else
			var_21_4 = var_21_4 + var_0_83(iter_21_1)
		end

		for iter_21_2 = var_21_5, #iter_21_1.lines do
			if iter_21_2 > 1 then
				var_21_4 = var_21_4 + var_0_66(iter_21_1.lines[iter_21_2])
			end

			var_21_4 = var_21_4 + var_0_82(iter_21_1.lines[iter_21_2], var_21_2)
		end
	end

	return var_21_4 + (var_0_32 and math.floor(var_21_3 / 2) or var_0_58)
end

local function var_0_88()
	local var_22_0, var_22_1, var_22_2, var_22_3 = var_0_78()

	return math.max(0, var_0_87() - var_22_3)
end

local function var_0_89()
	if not var_0_32 then
		return 0
	end

	local var_23_0, var_23_1, var_23_2, var_23_3 = var_0_78()

	return -var_23_3
end

local function var_0_90()
	if var_0_31 then
		return
	end

	var_0_31 = true

	if not var_0_10.endingShown then
		var_0_10.markEndingShown()
	end

	require("transition").start(var_0_28, nil, {
		fade = true,
		onDark = function()
			if var_0_2.isCurrent("credits") then
				var_0_2.back(var_0_17, var_0_18)
			end
		end
	})
end

local function var_0_91(arg_26_0)
	var_0_34 = var_0_38 - (arg_26_0 or var_0_38)

	local var_26_0 = var_0_1.voice(var_0_1.sounds.sweetSpot)

	var_0_1.playSfx(var_26_0, false, 0.9)
end

local function var_0_92()
	if var_0_34 then
		var_0_90()

		return
	end

	local var_27_0 = var_0_88()

	var_0_23, var_0_22 = var_27_0, var_27_0

	var_0_91(0.5)
end

local function var_0_93(arg_28_0)
	if not var_0_32 then
		var_0_23 = var_0_0.clamp(var_0_23 + arg_28_0, 0, var_0_88())

		return
	end

	if var_0_34 then
		return
	end

	var_0_23 = var_0_0.clamp(var_0_23 + arg_28_0, var_0_89(), var_0_88())
	var_0_33 = var_0_37
end

local function var_0_94()
	if love.mouse.isDown(1) or love.keyboard.isDown("return", "kpenter", "space") then
		return true
	end

	local var_29_0 = var_0_9.gamepad()

	return var_29_0 ~= nil and var_29_0:isGamepadDown("a")
end

function var_0_13.isEnding()
	return var_0_32 == true
end

local function var_0_95()
	var_0_29, var_0_42, var_0_30 = 0, var_0_27, var_0_27
end

function var_0_13.enter(arg_32_0)
	var_0_14, var_0_15 = var_0_3.dims()

	var_0_8.enter()

	var_0_16 = {
		y = 0,
		x = 0
	}
	var_0_17 = arg_32_0 and arg_32_0.back or "menu"
	var_0_18 = arg_32_0 and arg_32_0.backArgs
	var_0_32 = arg_32_0 and arg_32_0.ending and true or false
	var_0_21 = 0
	var_0_20, var_0_31 = false, false
	var_0_33, var_0_34 = 0
	var_0_29, var_0_42, var_0_30 = nil, nil, var_0_26
	var_0_43 = var_0_32 and not var_0_10.pearlSold and var_0_44() or {}
	var_0_24 = var_0_6.new()
	var_0_51 = var_0_52(var_0_32)
	var_0_22 = var_0_89()
	var_0_23 = var_0_22
	var_0_19 = var_0_4.new(var_0_12("common.back"), function()
		var_0_2.switch(var_0_17)
	end)
	var_0_19.pattern = var_0_1.images.cashPattern

	if var_0_32 and arg_32_0.opened then
		var_0_95()
	end
end

local function var_0_96(arg_34_0)
	if not var_0_29 then
		local var_34_0 = var_0_1.music
		local var_34_1 = var_34_0 and var_34_0.creditsTrack

		if (var_34_1 and var_34_0.bgm == var_34_1 and var_34_1:isPlaying() and var_34_1:tell() or var_0_21) >= var_0_25 then
			var_0_29 = var_0_21
			var_0_42 = var_0_21 + var_0_26
		end
	end

	var_0_45()

	local var_34_2 = var_0_89()
	local var_34_3 = var_0_88()

	if var_0_33 > 0 then
		var_0_33 = var_0_33 - arg_34_0
	elseif not var_0_34 and not require("transition").isActive() and var_0_29 then
		var_0_23 = var_0_23 + var_0_35 * (var_0_94() and var_0_36 or 1) * arg_34_0
	end

	var_0_23 = var_0_0.clamp(var_0_23, var_34_2, var_34_3)
	var_0_22 = var_0_0.approach(var_0_22, var_0_23, 14, arg_34_0)

	if var_0_34 then
		var_0_34 = var_0_34 + arg_34_0

		if var_0_34 >= var_0_38 then
			var_0_90()
		end
	elseif var_34_3 <= var_0_23 and var_0_22 >= var_34_3 - 2 then
		var_0_91()
	end
end

function var_0_13.update(arg_35_0)
	var_0_14, var_0_15 = var_0_3.dims()

	var_0_8.update(arg_35_0)

	var_0_21 = var_0_21 + (arg_35_0 or 0)
	var_0_16.x, var_0_16.y = var_0_3.mouse()

	if var_0_32 then
		var_0_96(arg_35_0 or 0)
	else
		var_0_23 = var_0_0.clamp(var_0_23, 0, var_0_88())
		var_0_22 = var_0_0.approach(var_0_22, var_0_23, 14, arg_35_0)
	end

	var_0_6.update(var_0_24, arg_35_0, var_0_14, var_0_21)

	local var_35_0 = var_0_6.hovering(var_0_24, var_0_14, var_0_15, var_0_16.x, var_0_16.y)
	local var_35_1 = require("glyphs")

	if var_0_32 then
		var_35_1.setHints({
			{
				"a",
				var_0_12("ending.hint_faster")
			},
			{
				"b",
				var_0_12("ending.hint_skip")
			},
			{
				"rs",
				var_0_12("credits.hint_scroll")
			}
		})
		var_0_9.setHoverCursor(var_35_0)

		return
	end

	local var_35_2, var_35_3, var_35_4, var_35_5 = var_0_77()
	local var_35_6 = var_0_4.hit(var_0_16.x, var_0_16.y, var_35_2, var_35_3, var_35_4, var_35_5)

	var_0_4.update(var_0_19, arg_35_0, var_35_6, var_0_20)
	var_35_1.setHints({
		{
			"rs",
			var_0_12("credits.hint_scroll"),
			"UP/DN"
		},
		{
			"b",
			var_0_12("hint.back")
		}
	})
	var_0_9.setHoverCursor(var_35_6 or var_35_0)
end

local function var_0_97(arg_36_0)
	return arg_36_0.align or "center"
end

local function var_0_98(arg_37_0, arg_37_1, arg_37_2, arg_37_3)
	if arg_37_0 == "left" then
		return arg_37_1
	end

	if arg_37_0 == "right" then
		return arg_37_1 + arg_37_2 - arg_37_3
	end

	return arg_37_1 + (arg_37_2 - arg_37_3) / 2
end

local function var_0_99(arg_38_0, arg_38_1, arg_38_2, arg_38_3, arg_38_4, arg_38_5, arg_38_6)
	local var_38_0 = type(arg_38_0) == "table" and arg_38_0 or nil

	if var_38_0 and var_38_0.note then
		love.graphics.setFont(var_0_64())
		var_0_0.setInk(var_0_68 * arg_38_6)
		love.graphics.printf(var_38_0.note, arg_38_1, arg_38_2, arg_38_3, arg_38_5)
	elseif var_38_0 and var_38_0.image then
		local var_38_1 = var_0_1.images[var_38_0.image]

		if var_38_1 and var_38_0.crop then
			local var_38_2 = var_38_0.crop
			local var_38_3 = math.min(var_38_0.h / var_38_2[4], arg_38_3 / var_38_2[3])

			var_38_0.quad = var_38_0.quad or love.graphics.newQuad(var_38_2[1], var_38_2[2], var_38_2[3], var_38_2[4], var_38_1:getDimensions())

			love.graphics.setColor(1, 1, 1, arg_38_6)
			love.graphics.draw(var_38_1, var_38_0.quad, var_0_98(arg_38_5, arg_38_1, arg_38_3, var_38_2[3] * var_38_3), arg_38_2, 0, var_38_3, var_38_3)
		elseif var_38_1 then
			local var_38_4 = var_38_0.h / var_38_1:getHeight()

			love.graphics.setColor(1, 1, 1, arg_38_6)
			love.graphics.draw(var_38_1, var_0_98(arg_38_5, arg_38_1, arg_38_3, var_38_1:getWidth() * var_38_4), arg_38_2, 0, var_38_4, var_38_4)
		end
	else
		local var_38_5 = var_0_73(var_38_0, arg_38_3)
		local var_38_6 = var_38_0 and var_38_0.text or arg_38_0

		love.graphics.setFont(var_38_5)

		if var_38_0 then
			local var_38_7 = var_38_5:getWidth(var_38_6)
			local var_38_8 = var_38_0.side and var_0_1.images[var_38_0.side]
			local var_38_9 = var_0_69
			local var_38_10 = 0
			local var_38_11 = 1

			if var_38_8 then
				var_38_11 = var_38_0.sideH / var_38_8:getHeight()
				var_38_10 = var_38_8:getWidth() * var_38_11
			end

			local var_38_12 = var_0_98(arg_38_5, arg_38_1, arg_38_3, var_38_7 + (var_38_8 and var_38_9 + var_38_10 or 0))
			local var_38_13 = var_38_12
			local var_38_14 = var_38_12 + var_38_7 + var_38_9

			if var_38_8 and var_38_0.sideLeft then
				var_38_13, var_38_14 = var_38_12 + var_38_10 + var_38_9, var_38_12
			end

			var_0_5.draw(var_38_6, var_38_5, var_38_13, arg_38_2 + arg_38_4 / 2, var_0_60, arg_38_6, var_38_0.phaseOff, nil, var_38_0.gradient)

			if var_38_8 then
				love.graphics.setColor(1, 1, 1, arg_38_6)
				love.graphics.draw(var_38_8, var_38_14, arg_38_2 + (arg_38_4 - var_38_0.sideH) / 2, 0, var_38_11, var_38_11)
			end
		else
			love.graphics.setColor(1, 1, 1, arg_38_6)
			love.graphics.printf(var_38_6, arg_38_1, arg_38_2, arg_38_3, arg_38_5)
		end
	end
end

local function var_0_100(arg_39_0, arg_39_1, arg_39_2, arg_39_3, arg_39_4, arg_39_5, arg_39_6)
	local var_39_0 = arg_39_0.lines[1]
	local var_39_1 = var_0_62()
	local var_39_2 = var_0_73(var_39_0, arg_39_3)
	local var_39_3 = var_0_84
	local var_39_4 = var_0_69
	local var_39_5 = var_39_1:getWidth(arg_39_0.header)
	local var_39_6 = var_39_0.side and var_0_1.images[var_39_0.side]
	local var_39_7 = 0
	local var_39_8 = 1

	if var_39_6 then
		var_39_8 = var_39_0.sideH / var_39_6:getHeight()
		var_39_7 = var_39_6:getWidth() * var_39_8
	end

	local var_39_9 = var_0_98(arg_39_5, arg_39_1, arg_39_3, var_0_85(arg_39_0, arg_39_3))

	love.graphics.setFont(var_39_1)
	var_0_0.setColor(var_0_67, arg_39_6)
	love.graphics.print(arg_39_0.header, var_39_9, arg_39_2 + (arg_39_4 - var_39_1:getHeight()) / 2)

	local var_39_10 = var_39_9 + var_39_5 + var_39_3

	if var_39_6 then
		love.graphics.setColor(1, 1, 1, arg_39_6)
		love.graphics.draw(var_39_6, var_39_10, arg_39_2 + (arg_39_4 - var_39_0.sideH) / 2, 0, var_39_8, var_39_8)

		var_39_10 = var_39_10 + var_39_7 + var_39_4
	end

	var_0_5.draw(var_39_0.text, var_39_2, var_39_10, arg_39_2 + arg_39_4 / 2, var_0_60, arg_39_6, var_39_0.phaseOff, nil, var_39_0.gradient)
end

local var_0_101 = 0
local var_0_102 = var_0_57

local function var_0_103(arg_40_0, arg_40_1, arg_40_2, arg_40_3)
	local var_40_0 = (arg_40_0 + arg_40_1) / 2
	local var_40_1 = 1

	if var_0_101 > 0 then
		var_40_1 = math.min(var_40_1, (var_40_0 - arg_40_2) / var_0_101)
	end

	if var_0_102 > 0 then
		var_40_1 = math.min(var_40_1, (arg_40_2 + arg_40_3 - var_40_0) / var_0_102)
	end

	return var_0_0.clamp(var_40_1, 0, 1)
end

function var_0_13.draw()
	var_0_8.draw()
	var_0_3.fullscreenFill(var_0_49[1], var_0_49[2], var_0_49[3], var_0_49[4])
	var_0_7.drawFrame(411)

	if not var_0_32 then
		var_0_7.drawTitle(var_0_12("credits.title"), var_0_46, var_0_21, var_0_74, nil, var_0_61("huge"))
	end

	local var_41_0, var_41_1, var_41_2, var_41_3 = var_0_78()

	var_0_101 = math.min(var_0_57, var_0_22)
	var_0_102 = math.min(var_0_57, var_0_88() - var_0_22)

	var_0_3.setLogicalScissor(var_41_0, var_41_1, var_41_2, var_41_3)

	local var_41_4 = var_0_62()
	local var_41_5 = var_41_4:getHeight()
	local var_41_6 = var_41_1 - var_0_22

	for iter_41_0, iter_41_1 in ipairs(var_0_51) do
		if iter_41_0 > 1 then
			var_41_6 = var_41_6 + var_0_53
		end

		local var_41_7 = var_0_97(iter_41_1)
		local var_41_8 = var_0_86(iter_41_1, var_41_2)

		if var_41_8 then
			local var_41_9 = math.max(var_41_5, var_0_82(iter_41_1.lines[1], var_41_2))

			if var_41_1 <= var_41_6 + var_41_9 and var_41_6 <= var_41_1 + var_41_3 then
				var_0_100(iter_41_1, var_41_0, var_41_6, var_41_2, var_41_9, var_41_7, var_0_103(var_41_6, var_41_6 + var_41_9, var_41_1, var_41_3))
			end

			var_41_6 = var_41_6 + var_41_9
		elseif iter_41_1.header ~= "" then
			if var_41_1 <= var_41_6 + var_41_5 and var_41_6 <= var_41_1 + var_41_3 then
				local var_41_10 = var_0_103(var_41_6, var_41_6 + var_41_5, var_41_1, var_41_3)

				love.graphics.setFont(var_41_4)
				var_0_0.setColor(var_0_67, var_41_10)
				love.graphics.printf(iter_41_1.header, var_41_0, var_41_6, var_41_2, var_41_7)
			end

			var_41_6 = var_41_6 + var_0_83(iter_41_1)
		end

		for iter_41_2 = var_41_8 and 2 or 1, #iter_41_1.lines do
			local var_41_11 = iter_41_1.lines[iter_41_2]

			if iter_41_2 > 1 then
				var_41_6 = var_41_6 + var_0_66(var_41_11)
			end

			local var_41_12 = var_0_82(var_41_11, var_41_2)

			if var_41_1 <= var_41_6 + var_41_12 and var_41_6 <= var_41_1 + var_41_3 then
				var_0_99(var_41_11, var_41_0, var_41_6, var_41_2, var_41_12, var_41_7, var_0_103(var_41_6, var_41_6 + var_41_12, var_41_1, var_41_3))
			end

			var_41_6 = var_41_6 + var_41_12
		end
	end

	var_0_3.clearLogicalScissor()

	if var_0_32 then
		var_0_6.draw(var_0_24, var_0_14, var_0_15, var_0_21)
		var_0_7.drawFooter(var_0_14, var_0_15, var_0_12("ending.footer_roll"))

		local var_41_13 = var_0_29 and 1 - var_0_0.smoothstep(math.min(1, (var_0_21 - var_0_29) / var_0_30)) or 1

		if var_41_13 > 0 then
			love.graphics.setColor(0, 0, 0, var_41_13)
			love.graphics.rectangle("fill", -50, -50, var_0_14 + 100, var_0_15 + 100)
			love.graphics.setColor(1, 1, 1, 1)
		end

		return
	end

	local var_41_14 = math.floor(var_41_3 * var_0_59)

	var_0_0.drawScrollbar(var_41_0 + var_41_2 + 6, var_41_1 + (var_41_3 - var_41_14) / 2, var_41_14, var_0_87() * var_41_14 / var_41_3, var_0_22, var_0_88(), 0.55)
	var_0_6.draw(var_0_24, var_0_14, var_0_15, var_0_21)

	local var_41_15, var_41_16, var_41_17, var_41_18 = var_0_77()

	var_0_4.draw(var_0_19, var_41_15, var_41_16, var_41_17, var_41_18, 977)
	var_0_7.drawFooter(var_0_14, var_0_15)
end

function var_0_13.mousepressed(arg_42_0, arg_42_1, arg_42_2)
	if arg_42_2 ~= 1 then
		return
	end

	if var_0_32 then
		var_0_6.mousepressed(var_0_24, arg_42_0, arg_42_1, arg_42_2, var_0_14, var_0_15)

		return
	end

	local var_42_0, var_42_1, var_42_2, var_42_3 = var_0_77()

	if var_0_4.hit(arg_42_0, arg_42_1, var_42_0, var_42_1, var_42_2, var_42_3) then
		var_0_20 = true

		return
	end

	var_0_6.mousepressed(var_0_24, arg_42_0, arg_42_1, arg_42_2, var_0_14, var_0_15)
end

function var_0_13.mousereleased(arg_43_0, arg_43_1, arg_43_2)
	if arg_43_2 ~= 1 then
		return
	end

	if var_0_20 then
		local var_43_0, var_43_1, var_43_2, var_43_3 = var_0_77()
		local var_43_4 = var_0_4.hit(arg_43_0, arg_43_1, var_43_0, var_43_1, var_43_2, var_43_3) or var_0_19.hover

		var_0_20 = false

		if var_43_4 then
			var_0_19.action()
		end
	end
end

function var_0_13.wheelmoved(arg_44_0, arg_44_1)
	var_0_93(-arg_44_1 * 60)
end

function var_0_13.keypressed(arg_45_0)
	if arg_45_0 == "escape" then
		if var_0_32 then
			var_0_92()
		else
			var_0_2.switch(var_0_17)
		end
	elseif arg_45_0 == "up" or arg_45_0 == "pageup" then
		var_0_93(-60)
	elseif arg_45_0 == "down" or arg_45_0 == "pagedown" then
		var_0_93(60)
	end
end

function var_0_13.gamepadpressed(arg_46_0, arg_46_1)
	if arg_46_1 == "b" or var_0_32 and arg_46_1 == "start" then
		if var_0_32 then
			var_0_92()
		else
			var_0_2.switch(var_0_17)
		end
	elseif arg_46_1 == "dpup" then
		var_0_93(-60)
	elseif arg_46_1 == "dpdown" then
		var_0_93(60)
	elseif var_0_32 and arg_46_1 == "a" then
		-- block empty
	else
		return false
	end

	return true
end

return var_0_13
