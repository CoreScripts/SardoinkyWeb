local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("resources")
local var_0_3 = require("scenes")
local var_0_4 = require("state")
local var_0_5 = require("viewport")
local var_0_6 = require("button")
local var_0_7 = require("dialog")
local var_0_8 = require("fishdancers")
local var_0_9 = require("version")
local var_0_10 = require("input")
local var_0_11 = require("focus")
local var_0_12 = require("subscene")
local var_0_13 = require("steam")
local var_0_14 = require("floatingtext")
local var_0_15 = require("keyart")
local var_0_16 = require("patternfill")
local var_0_17 = require("i18n").t
local var_0_18 = "SARDOINKY v" .. var_0_9.number .. (var_0_9.stage ~= "release" and " " .. var_0_9.stage or "")
local var_0_19 = 188
local var_0_20 = 64
local var_0_21 = 16
local var_0_22 = {
	discord = {
		sub = "menu.discord_sub",
		title = "DISCORD",
		bob = 1.7,
		y = 96,
		seed = 20260522,
		fill = {
			0.345,
			0.396,
			0.949
		}
	},
	steam = {
		sub = "menu.steam_sub",
		title = "STEAM",
		bob = 0.9,
		seed = 20260521,
		y = 96 + var_0_20 + var_0_21,
		fill = var_0_0.ROYALE
	}
}
local var_0_23 = 220
local var_0_24 = 56
local var_0_25 = 16
local var_0_26 = 100
local var_0_27 = 560
local var_0_28 = 132
local var_0_29 = 40
local var_0_30 = 36
local var_0_31 = 3
local var_0_32 = {
	fade = {
		0,
		0.45
	},
	rays = {
		0.4,
		0.95
	},
	logo = {
		0.75,
		1.03
	},
	button = {
		0.85,
		1.09
	},
	drawer = {
		0.92,
		1.16
	},
	corner = {
		1.04,
		1.26
	},
	fish = {
		1.06,
		1.4
	}
}
local var_0_33 = 0.05
local var_0_34 = 1.4
local var_0_35 = {}
local var_0_36 = {}
local var_0_37
local var_0_38
local var_0_39
local var_0_40
local var_0_41
local var_0_42
local var_0_43
local var_0_44
local var_0_45
local var_0_46
local var_0_47 = var_0_11.new()
local var_0_48 = false
local var_0_49

local function var_0_50(arg_1_0, arg_1_1)
	if not var_0_49 then
		return 1
	end

	local var_1_0 = arg_1_0[1] + (arg_1_1 or 0)
	local var_1_1 = arg_1_0[2] + (arg_1_1 or 0)

	return var_0_0.clamp((var_0_49 - var_1_0) / (var_1_1 - var_1_0), 0, 1)
end

local function var_0_51()
	if not var_0_49 then
		return false
	end

	var_0_49 = nil

	return true
end

function var_0_35.musicHeld()
	return var_0_49 ~= nil and var_0_49 < var_0_32.rays[1]
end

local function var_0_52(arg_4_0, arg_4_1, arg_4_2)
	return arg_4_0 >= 0 and arg_4_0 <= var_0_19 and arg_4_2 <= arg_4_1 and arg_4_1 <= arg_4_2 + var_0_20
end

local function var_0_53(arg_5_0, arg_5_1, arg_5_2)
	math.randomseed(arg_5_1)
	var_0_0.setInk(0.95)
	love.graphics.setLineWidth(2 + arg_5_2 * 0.6)

	for iter_5_0 = 1, 2 do
		for iter_5_1 = 1, #arg_5_0 - 2, 2 do
			var_0_1.roughLine(arg_5_0[iter_5_1], arg_5_0[iter_5_1 + 1], arg_5_0[iter_5_1 + 2], arg_5_0[iter_5_1 + 3], 0.6)
		end
	end

	love.graphics.setLineWidth(1.6)
end

local function var_0_54(arg_6_0, arg_6_1)
	local var_6_0 = var_0_22[arg_6_1]
	local var_6_1 = var_0_19
	local var_6_2 = var_0_20
	local var_6_3 = {
		0,
		0,
		var_6_1,
		0,
		var_6_1,
		var_6_2,
		0,
		var_6_2
	}
	local var_6_4 = arg_6_0.hoverT

	love.graphics.push()
	love.graphics.translate(0, var_6_0.y)
	var_0_6.pushBannerSpring(arg_6_0, var_6_1, var_6_2)

	local var_6_5 = var_6_4 * 0.08

	love.graphics.setColor(var_6_0.fill[1] + var_6_5, var_6_0.fill[2] + var_6_5, var_6_0.fill[3] + var_6_5, 1)
	love.graphics.polygon("fill", var_6_3)
	var_0_16.draw(var_0_2.images.cashPattern, var_0_36, arg_6_1, 4, 4, var_6_1 - 8, var_6_2 - 8, 0.4, nil, true)
	var_0_53(var_6_3, var_6_0.seed, var_6_4)
	var_0_0.setInk()
	var_0_14.bannerLine(var_6_0.title, var_0_2.fonts.med, 6, var_6_1, var_0_41, var_6_0.bob)
	var_0_0.setInk(0.88)
	love.graphics.setFont(var_0_2.fonts.small)
	love.graphics.printf(var_0_17(var_6_0.sub), 0, 36, var_6_1, "center")
	love.graphics.pop()
	love.graphics.pop()
end

local function var_0_55()
	return var_0_30, var_0_38 - var_0_30 - var_0_29 - 18, var_0_28, var_0_29
end

local function var_0_56(arg_8_0)
	local var_8_0 = var_0_38 / 2 - 20 - math.max(0, (var_0_40 and #var_0_40 or 3) - 3) * (var_0_24 + var_0_25) / 2

	return var_0_37 / 2 - var_0_23 / 2, var_8_0 + (arg_8_0 - 1) * (var_0_24 + var_0_25), var_0_23, var_0_24
end

local function var_0_57(arg_9_0, arg_9_1, arg_9_2)
	return var_0_6.hit(arg_9_1, arg_9_2, var_0_56(arg_9_0))
end

local function var_0_58()
	require("transition").start(1.6, nil, {
		black = true,
		onCovered = function()
			love.event.quit()
		end
	})
end

local function var_0_59()
	var_0_7.open(var_0_17("menu.quit_title"), var_0_17("menu.quit_body"), {
		{
			label = var_0_17("menu.quit_confirm"),
			fill = var_0_0.ROYALE,
			action = var_0_58
		},
		{
			label = var_0_17("common.nevermind")
		}
	})
end

local function var_0_60()
	local var_13_0 = require("slots")
	local var_13_1 = require("net").available()

	for iter_13_0 = 1, var_13_0.MAX do
		var_13_1 = var_13_1 or var_13_0.summary(iter_13_0).exists
	end

	return var_13_1
end

local function var_0_61()
	if var_0_60() then
		var_0_3.switch("saves", {
			back = "menu"
		})

		return
	end

	local var_14_0 = require("slots")

	var_14_0.makeLive(var_14_0.current())
	require("save").markInRun()
	require("transition").start()
	var_0_3.switch("game")
end

local function var_0_62()
	local var_15_0 = {
		var_0_6.new(var_0_17("menu.play"), var_0_61),
		var_0_6.new(var_0_17("rail.badges"), function()
			var_0_3.switch("achievements", {
				back = "menu"
			})
		end),
		var_0_6.new(var_0_17("menu.settings"), function()
			var_0_3.switch("settings", {
				back = "menu"
			})
		end),
		var_0_6.new(var_0_17("menu.quit"), function()
			var_0_59()
		end)
	}

	var_15_0[1].chamfer = {
		tl = 10,
		br = 10
	}
	var_15_0[2].chamfer = {
		bl = 10
	}

	for iter_15_0, iter_15_1 in ipairs(var_15_0) do
		iter_15_1.pattern = var_0_2.images.cashPattern
	end

	return var_15_0
end

local function var_0_63()
	local var_19_0 = {
		{
			isHit = function(arg_20_0, arg_20_1)
				return var_0_52(arg_20_0, arg_20_1, var_0_22.discord.y)
			end,
			action = function()
				var_0_45.action()
			end
		},
		{
			isHit = function(arg_22_0, arg_22_1)
				return var_0_52(arg_22_0, arg_22_1, var_0_22.steam.y)
			end,
			action = function()
				var_0_44.action()
			end
		}
	}

	for iter_19_0 = 1, #var_0_40 do
		var_19_0[#var_19_0 + 1] = {
			isHit = function(arg_24_0, arg_24_1)
				return var_0_57(iter_19_0, arg_24_0, arg_24_1)
			end,
			action = function()
				var_0_40[iter_19_0].action()
			end
		}
	end

	var_19_0[#var_19_0 + 1] = {
		isHit = function(arg_26_0, arg_26_1)
			return var_0_6.hit(arg_26_0, arg_26_1, var_0_55())
		end,
		action = function()
			var_0_46.action()
		end
	}

	return var_19_0
end

function var_0_35.enter()
	var_0_37, var_0_38 = var_0_5.dims()

	var_0_15.enter()

	var_0_39 = {
		y = 0,
		x = 0
	}
	var_0_41 = 0
	var_0_42 = nil

	if var_0_48 then
		var_0_49 = nil
	else
		var_0_48, var_0_49 = true, 0
	end

	var_0_43 = var_0_8.new()

	var_0_7.close()

	var_0_45 = var_0_6.new("", function()
		love.system.openURL("https://discord.gg/Jy8tv6Tfrw")
	end)
	var_0_44 = var_0_6.new("", function()
		var_0_13.openStorePage()
	end)
	var_0_46 = var_0_6.new(var_0_17("menu.credits"), function()
		var_0_3.switch("credits", {
			back = "menu"
		})
	end)
	var_0_40 = var_0_62()
	var_0_46.pattern = var_0_2.images.cashPattern

	var_0_47:setItems(var_0_63(), var_0_31)
end

local function var_0_64(arg_32_0)
	if not var_0_49 then
		return false
	end

	var_0_49 = var_0_49 + arg_32_0

	if var_0_49 >= var_0_34 then
		var_0_49 = nil

		return false
	end

	var_0_8.update(var_0_43, arg_32_0, var_0_37, var_0_41)
	var_0_10.setHoverCursor(false, nil)

	return true
end

local function var_0_65(arg_33_0, arg_33_1)
	for iter_33_0, iter_33_1 in ipairs(var_0_40) do
		var_0_6.update(iter_33_1, arg_33_0, false, false)
	end

	var_0_6.update(var_0_45, arg_33_0, false, false)
	var_0_6.update(var_0_44, arg_33_0, false, false)
	var_0_6.update(var_0_46, arg_33_0, false, false)

	if var_0_10.mode() == "mouse" then
		var_0_10.setCursor(arg_33_1 and var_0_2.cursors.hand or var_0_2.cursors.arrow)
	end
end

local function var_0_66(arg_34_0)
	var_0_6.update(var_0_45, arg_34_0, var_0_47:isHovered(1), var_0_45 == var_0_42)
	var_0_6.update(var_0_44, arg_34_0, var_0_47:isHovered(2), var_0_44 == var_0_42)

	for iter_34_0, iter_34_1 in ipairs(var_0_40) do
		var_0_6.update(iter_34_1, arg_34_0, var_0_47:isHovered(2 + iter_34_0), iter_34_1 == var_0_42)
	end

	var_0_6.update(var_0_46, arg_34_0, var_0_47:isHovered(2 + #var_0_40 + 1), var_0_46 == var_0_42)
end

local function var_0_67()
	local var_35_0 = false

	if var_0_47:hoveredIndex() then
		var_35_0 = true
	end

	if var_0_8.hovering(var_0_43, var_0_37, var_0_38, var_0_39.x, var_0_39.y) then
		var_35_0 = true
	end

	return var_35_0
end

function var_0_35.update(arg_36_0)
	var_0_37, var_0_38 = var_0_5.dims()

	var_0_15.update(arg_36_0)

	var_0_41 = var_0_41 + arg_36_0
	var_0_39.x, var_0_39.y = var_0_5.mouse()

	require("glyphs").setHints({
		{
			"dpad",
			var_0_17("hint.navigate")
		},
		{
			"a",
			var_0_17("hint.select")
		},
		{
			"b",
			var_0_17("hint.quit")
		}
	})

	if var_0_64(arg_36_0) then
		return
	end

	local var_36_0, var_36_1 = var_0_7.update(arg_36_0)

	if var_36_0 then
		var_0_65(arg_36_0, var_36_1)

		return
	end

	var_0_8.update(var_0_43, arg_36_0, var_0_37, var_0_41)
	var_0_47:update()
	var_0_66(arg_36_0)
	var_0_10.setHoverCursor(var_0_67(), var_0_42)
end

local function var_0_68()
	local var_37_0 = var_0_50(var_0_32.logo)

	if var_37_0 <= 0 then
		return
	end

	local var_37_1 = math.sin(var_0_41 * 1.4) * 2
	local var_37_2 = math.sin(var_0_41 * 0.9) * 0.012 - (1 - var_37_0) * 0.25
	local var_37_3 = var_0_2.images.titleLogo
	local var_37_4 = var_0_27 / var_37_3:getWidth() * var_0_0.easeOutBack(var_37_0)

	love.graphics.push()
	love.graphics.translate(var_0_37 / 2, var_0_26 + 28 + var_37_1)
	love.graphics.rotate(var_37_2)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_37_3, 0, 0, 0, var_37_4, var_37_4, var_37_3:getWidth() / 2, var_37_3:getHeight() / 2)
	love.graphics.pop()
end

local function var_0_69()
	local var_38_0 = var_0_50(var_0_32.fish)

	if var_38_0 <= 0 then
		return
	end

	love.graphics.push()
	love.graphics.translate(0, (1 - var_0_0.easeOutCubic(var_38_0)) * 90)
	var_0_8.draw(var_0_43, var_0_37, var_0_38, var_0_41)
	love.graphics.pop()
end

local function var_0_70()
	for iter_39_0, iter_39_1 in ipairs(var_0_40) do
		local var_39_0, var_39_1, var_39_2, var_39_3 = var_0_56(iter_39_0)
		local var_39_4 = var_0_50(var_0_32.button, (iter_39_0 - 1) * var_0_33)

		if var_39_4 >= 1 then
			var_0_6.draw(iter_39_1, var_39_0, var_39_1, var_39_2, var_39_3, iter_39_0 * 47)
		elseif var_39_4 > 0 then
			local var_39_5 = var_39_0 + var_39_2 / 2
			local var_39_6 = var_39_1 + var_39_3 / 2
			local var_39_7 = var_0_0.easeOutBack(var_39_4)

			love.graphics.push()
			love.graphics.translate(var_39_5, var_39_6 + (1 - var_0_0.easeOutCubic(var_39_4)) * 28)
			love.graphics.scale(var_39_7, var_39_7)
			love.graphics.translate(-var_39_5, -var_39_6)
			var_0_6.draw(iter_39_1, var_39_0, var_39_1, var_39_2, var_39_3, iter_39_0 * 47)
			love.graphics.pop()
		end
	end
end

local function var_0_71()
	for iter_40_0, iter_40_1 in ipairs({
		{
			var_0_45,
			"discord"
		},
		{
			var_0_44,
			"steam"
		}
	}) do
		local var_40_0 = var_0_50(var_0_32.drawer, (iter_40_0 - 1) * var_0_33)

		if var_40_0 > 0 then
			love.graphics.push()
			love.graphics.translate(-(1 - var_0_0.easeOutCubic(var_40_0)) * (var_0_19 + 24), 0)
			var_0_54(iter_40_1[1], iter_40_1[2])
			love.graphics.pop()
		end
	end
end

local function var_0_72()
	local var_41_0 = var_0_50(var_0_32.corner)

	if var_41_0 <= 0 then
		return
	end

	var_0_0.setInk(var_41_0)
	love.graphics.setFont(var_0_2.fonts.tiny)
	love.graphics.print(var_0_18, 28, 26)

	local var_41_1, var_41_2, var_41_3, var_41_4 = var_0_55()

	love.graphics.push()
	love.graphics.translate(0, (1 - var_0_0.easeOutCubic(var_41_0)) * (var_41_4 + var_0_30 + 24))
	var_0_6.draw(var_0_46, var_41_1, var_41_2, var_41_3, var_41_4, 911)
	love.graphics.pop()
end

local function var_0_73()
	local var_42_0 = var_0_50(var_0_32.fade)

	if var_42_0 >= 1 then
		return
	end

	local var_42_1 = var_42_0 * var_42_0 * (3 - 2 * var_42_0)

	var_0_5.fullscreenFill(0, 0, 0, 1 - var_42_1)
end

function var_0_35.draw()
	var_0_15.draw(var_0_50(var_0_32.rays))
	var_0_12.drawFrame(401)
	var_0_68()
	var_0_69()
	var_0_70()
	var_0_71()
	var_0_72()
	var_0_73()
	var_0_7.draw()
end

function var_0_35.mousepressed(arg_44_0, arg_44_1, arg_44_2)
	if var_0_51() then
		return
	end

	if var_0_7.mousepressed(arg_44_0, arg_44_1, arg_44_2) then
		return
	end

	if arg_44_2 ~= 1 then
		return
	end

	if var_0_6.hit(arg_44_0, arg_44_1, var_0_55()) then
		var_0_42 = var_0_46

		return
	end

	if var_0_52(arg_44_0, arg_44_1, var_0_22.discord.y) then
		var_0_42 = var_0_45

		return
	end

	if var_0_52(arg_44_0, arg_44_1, var_0_22.steam.y) then
		var_0_42 = var_0_44

		return
	end

	for iter_44_0, iter_44_1 in ipairs(var_0_40) do
		if var_0_57(iter_44_0, arg_44_0, arg_44_1) then
			var_0_42 = iter_44_1

			return
		end
	end

	if var_0_8.mousepressed(var_0_43, arg_44_0, arg_44_1, arg_44_2, var_0_37, var_0_38) then
		var_0_42 = "fish"

		return
	end
end

local function var_0_74(arg_45_0, arg_45_1)
	local var_45_0

	if var_0_42 == var_0_46 then
		if var_0_6.hit(arg_45_0, arg_45_1, var_0_55()) or var_0_46.hover then
			var_45_0 = var_0_46.action
		end
	elseif var_0_42 == var_0_45 then
		if var_0_52(arg_45_0, arg_45_1, var_0_22.discord.y) or var_0_45.hover then
			var_45_0 = var_0_45.action
		end
	elseif var_0_42 == var_0_44 then
		if var_0_52(arg_45_0, arg_45_1, var_0_22.steam.y) or var_0_44.hover then
			var_45_0 = var_0_44.action
		end
	elseif var_0_42 then
		for iter_45_0, iter_45_1 in ipairs(var_0_40) do
			if iter_45_1 == var_0_42 then
				if var_0_57(iter_45_0, arg_45_0, arg_45_1) or iter_45_1.hover then
					var_45_0 = iter_45_1.action
				end

				break
			end
		end
	end

	return var_45_0
end

function var_0_35.mousereleased(arg_46_0, arg_46_1, arg_46_2)
	if var_0_7.mousereleased(arg_46_0, arg_46_1, arg_46_2) then
		return
	end

	if arg_46_2 ~= 1 then
		return
	end

	local var_46_0 = var_0_74(arg_46_0, arg_46_1)

	var_0_42 = nil

	if var_46_0 then
		var_46_0()
	end
end

function var_0_35.keypressed(arg_47_0)
	if var_0_51() then
		return
	end

	if var_0_7.keypressed(arg_47_0) then
		return
	end

	if var_0_47:keypressed(arg_47_0) then
		return
	end

	if arg_47_0 == "escape" then
		var_0_59()
	end
end

function var_0_35.gamepadpressed(arg_48_0, arg_48_1)
	if var_0_51() then
		return true
	end

	if var_0_7.gamepadpressed(arg_48_0, arg_48_1) then
		return true
	end

	if var_0_47:gamepadpressed(arg_48_0, arg_48_1) then
		return true
	end

	if arg_48_1 == "b" or arg_48_1 == "start" then
		var_0_59()

		return true
	end
end

function var_0_35.gamepadaxis(arg_49_0, arg_49_1, arg_49_2)
	if var_0_7.gamepadaxis(arg_49_0, arg_49_1, arg_49_2) then
		return
	end

	var_0_47:gamepadaxis(arg_49_0, arg_49_1, arg_49_2)
end

return var_0_35
