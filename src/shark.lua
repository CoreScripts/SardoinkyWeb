local var_0_0 = require("resources")
local var_0_1 = require("util")
local var_0_2 = require("leap")
local var_0_3 = require("sketch")
local var_0_4 = require("viewport")
local var_0_5 = require("i18n").t
local var_0_6 = require("tipcard").new()
local var_0_7 = {}
local var_0_8 = 64
local var_0_9 = 300
local var_0_10 = 72
local var_0_11 = 0.62
local var_0_12 = 0.5
local var_0_13 = 0.08
local var_0_14 = 780
local var_0_15 = 0.35
local var_0_16 = 0.25
local var_0_17 = 0.36
local var_0_18 = 0.06
local var_0_19 = 0.14
local var_0_20 = 0.16
local var_0_21 = 26
local var_0_22 = 0.012
local var_0_23 = 1500
local var_0_24 = {
	0.62,
	0.83,
	0.9
}
local var_0_25 = 0.6
local var_0_26 = 0.4
local var_0_27 = 0.4
local var_0_28 = 9301
local var_0_29 = 0.4
local var_0_30 = {
	0.02,
	0.09,
	0.18,
	0.3
}
local var_0_31 = 2
local var_0_32 = 160
local var_0_33 = 0.12
local var_0_34 = 0.5
local var_0_35 = 12
local var_0_36 = 0.35
local var_0_37
local var_0_38 = 0
local var_0_39 = 1
local var_0_40
local var_0_41 = 0
local var_0_42
local var_0_43
local var_0_44
local var_0_45
local var_0_46
local var_0_47
local var_0_48
local var_0_49 = 0
local var_0_50 = {}
local var_0_51 = 0
local var_0_52
local var_0_53
local var_0_54
local var_0_55
local var_0_56 = false
local var_0_57 = false
local var_0_58 = false
local var_0_59
local var_0_60
local var_0_61
local var_0_62 = require("button").newSpring()
local var_0_63 = {}

function var_0_7.configure(arg_1_0)
	var_0_63 = arg_1_0 or {}
end

local function var_0_64()
	local var_2_0, var_2_1 = var_0_4.dims()

	return math.floor(var_2_0 / 2 + var_0_9 - var_0_8 / 2), math.floor(var_2_1 - var_0_10 - var_0_8 / 2), var_0_8, var_0_8
end

local function var_0_65()
	return var_0_38 <= 0 and not var_0_40
end

local function var_0_66(arg_4_0, arg_4_1, arg_4_2, arg_4_3)
	for iter_4_0 = 1, arg_4_2 do
		local var_4_0 = var_0_1.rand(-math.pi * 0.95, -math.pi * 0.05)
		local var_4_1 = var_0_1.rand(0.35, 1) * arg_4_3

		var_0_50[#var_0_50 + 1] = {
			life = 0.8,
			maxLife = 0.8,
			x = arg_4_0 + var_0_1.rand(-20, 20),
			y = arg_4_1,
			vx = math.cos(var_4_0) * var_4_1,
			vy = math.sin(var_4_0) * var_4_1,
			r = var_0_1.rand(3, 8)
		}
	end
end

local function var_0_67(arg_5_0)
	return var_0_2.along(var_0_43, var_0_44, var_0_45, var_0_46, var_0_47, var_0_48, arg_5_0)
end

local function var_0_68(arg_6_0, arg_6_1)
	return (arg_6_0 * var_0_17 - arg_6_1 * var_0_18) * var_0_14, (arg_6_1 * var_0_17 + arg_6_0 * var_0_18) * var_0_14
end

local function var_0_69(arg_7_0, arg_7_1, arg_7_2, arg_7_3)
	var_0_43, var_0_44 = -var_0_14 * var_0_15, arg_7_1 + var_0_14 * var_0_16
	var_0_47, var_0_48 = arg_7_0 + var_0_14 * var_0_15, -var_0_14 * var_0_16

	local var_7_0 = var_0_47 - var_0_43
	local var_7_1 = var_0_48 - var_0_44
	local var_7_2 = math.sqrt(var_7_0 * var_7_0 + var_7_1 * var_7_1)
	local var_7_3, var_7_4 = var_7_0 / var_7_2, var_7_1 / var_7_2
	local var_7_5, var_7_6 = var_0_68(var_7_3, var_7_4)

	var_0_45, var_0_46 = arg_7_2 - var_7_5, arg_7_3 - var_7_6
	var_0_54, var_0_55 = var_0_45 + var_7_5, var_0_46 + var_7_6
end

local function var_0_70(arg_8_0)
	var_0_40, var_0_41, var_0_42, var_0_49 = 0, 0, false, 0
	var_0_51, var_0_52, var_0_53 = 0
	var_0_39 = require("upgrades").sharkCooldown()
	var_0_38 = var_0_39
	var_0_59 = love.timer.getTime()

	var_0_0.playSfx(var_0_0.sounds.buyTin, true)
	var_0_66(40, arg_8_0, var_0_21, 900)
	var_0_0.playVoice(var_0_0.sounds.megaSplash, 0.9 + love.math.random() * 0.1, 0.9)
	var_0_0.playVoice(var_0_0.sounds.megaWhoosh, 1, 0.8)
end

function var_0_7.trigger()
	if not var_0_56 then
		return false
	end

	if not var_0_65() or not var_0_57 then
		var_0_60 = love.timer.getTime()

		var_0_0.playSfx(var_0_0.sounds.tabFail, true)

		return true
	end

	local var_9_0, var_9_1 = var_0_4.dims()
	local var_9_2 = var_9_0 / 2
	local var_9_3 = var_9_1 / 2

	if var_0_63.target then
		var_9_2, var_9_3 = var_0_63.target()
	end

	var_0_69(var_9_0, var_9_1, var_9_2, var_9_3)
	var_0_70(var_9_1)

	return true
end

function var_0_7.press(arg_10_0, arg_10_1)
	if not var_0_56 or not var_0_1.pointIn(arg_10_0, arg_10_1, var_0_64()) then
		return false
	end

	return var_0_7.trigger()
end

function var_0_7.hover()
	return var_0_58
end

function var_0_7.leaping()
	return var_0_40 ~= nil
end

local function var_0_71(arg_13_0)
	local var_13_0 = var_0_38

	var_0_38 = math.max(0, var_0_38 - arg_13_0)

	if var_13_0 > 0 and var_0_38 == 0 and var_0_56 then
		var_0_61 = love.timer.getTime()

		var_0_0.playVoice(var_0_0.sounds.sweetSpot, 1.4, 0.4)
	end
end

local function var_0_72(arg_14_0, arg_14_1, arg_14_2)
	var_0_58 = var_0_56 and var_0_1.pointIn(arg_14_1, arg_14_2, var_0_64())

	require("button").updateSpring(var_0_62, arg_14_0, var_0_58)

	if var_0_58 then
		local var_14_0, var_14_1, var_14_2 = var_0_64()
		local var_14_3 = var_0_38 > 0 and var_0_5("bench.shark_wait", math.ceil(var_0_38)) or var_0_5("bench.shark_ready")

		var_0_6:show("shark", var_0_5("node.auto_shark.name") .. "\n" .. var_0_5("node.auto_shark.desc") .. "\n" .. var_14_3, var_14_0 + var_14_2 / 2, var_14_1, true)
	else
		var_0_6:hide()
	end
end

local function var_0_73(arg_15_0)
	if not var_0_52 then
		return
	end

	var_0_52 = var_0_52 + arg_15_0

	if var_0_52 >= var_0_29 then
		var_0_52 = nil
	end
end

local function var_0_74()
	var_0_42, var_0_41, var_0_53 = true, var_0_13, love.timer.getTime()

	var_0_0.playVoice(var_0_0.sounds.megaChomp, 0.95 + love.math.random() * 0.1, 1)
	var_0_0.playVoice(var_0_0.sounds.canOpen, 0.8, 0.5)

	if var_0_63.bite then
		var_0_63.bite()
	end
end

local function var_0_75(arg_17_0, arg_17_1)
	var_0_49 = var_0_49 + arg_17_1

	while var_0_49 >= var_0_22 and arg_17_0 < var_0_12 do
		var_0_49 = var_0_49 - var_0_22

		local var_17_0, var_17_1, var_17_2 = var_0_67(math.min(arg_17_0, 1))
		local var_17_3 = var_0_14 * 0.42

		var_0_50[#var_0_50 + 1] = {
			life = 0.5,
			maxLife = 0.5,
			x = var_17_0 - math.cos(var_17_2) * var_17_3 + var_0_1.rand(-10, 10),
			y = var_17_1 - math.sin(var_17_2) * var_17_3 + var_0_1.rand(-10, 10),
			vx = var_0_1.rand(-80, 80),
			vy = var_0_1.rand(-60, 60),
			r = var_0_1.rand(3, 7)
		}
	end
end

local function var_0_76(arg_18_0)
	var_0_51 = var_0_51 + arg_18_0

	if var_0_41 > 0 then
		var_0_41 = var_0_41 - arg_18_0
	else
		var_0_40 = var_0_40 + arg_18_0
	end

	local var_18_0 = var_0_40 / var_0_11

	if not var_0_42 and var_18_0 >= var_0_12 then
		var_0_74()
	end

	var_0_75(var_18_0, arg_18_0)

	if var_18_0 >= 1 then
		var_0_40, var_0_52 = nil, 0
	end
end

local function var_0_77(arg_19_0)
	for iter_19_0 = #var_0_50, 1, -1 do
		local var_19_0 = var_0_50[iter_19_0]

		var_19_0.life = var_19_0.life - arg_19_0

		if var_19_0.life <= 0 then
			table.remove(var_0_50, iter_19_0)
		else
			var_19_0.vy = var_19_0.vy + var_0_23 * arg_19_0
			var_19_0.x, var_19_0.y = var_19_0.x + var_19_0.vx * arg_19_0, var_19_0.y + var_19_0.vy * arg_19_0
		end
	end
end

function var_0_7.update(arg_20_0, arg_20_1, arg_20_2, arg_20_3, arg_20_4)
	var_0_56, var_0_57 = arg_20_3, arg_20_4

	var_0_71(arg_20_0)
	var_0_72(arg_20_0, arg_20_1, arg_20_2)
	var_0_73(arg_20_0)

	if var_0_40 then
		var_0_76(arg_20_0)
	end

	var_0_77(arg_20_0)
end

function var_0_7.reset()
	var_0_38, var_0_40, var_0_41, var_0_42 = 0, nil, 0
	var_0_52, var_0_53 = nil
	var_0_50 = {}
end

local function var_0_78()
	if var_0_40 then
		return math.min(1, var_0_51 / var_0_33)
	end

	if var_0_52 then
		return 1 - var_0_52 / var_0_29
	end

	return 0
end

local function var_0_79()
	if not var_0_53 then
		return 0
	end

	return math.exp(-(love.timer.getTime() - var_0_53) * 8)
end

local function var_0_80(arg_24_0, arg_24_1, arg_24_2)
	local var_24_0 = var_0_0.images.megaJaw
	local var_24_1, var_24_2 = var_24_0:getDimensions()
	local var_24_3 = var_0_4.scale()
	local var_24_4 = var_24_3 / var_0_31
	local var_24_5 = var_0_79()
	local var_24_6 = var_24_4 * (1 + var_0_34 * var_24_5)
	local var_24_7 = var_24_2 * var_24_6 * (1 - arg_24_0) - var_0_35 * var_24_3 * var_24_5
	local var_24_8 = love.timer.getTime() * var_0_32 * var_0_31

	var_0_37 = var_0_37 or love.graphics.newQuad(0, 0, 1, 1, var_24_1, var_24_2)

	love.graphics.setColor(1, 1, 1, 1)
	var_0_37:setViewport(-var_24_8 % var_24_1, 0, arg_24_1 / var_24_4, var_24_2, var_24_1, var_24_2)
	love.graphics.draw(var_24_0, var_0_37, 0, -var_24_7, 0, var_24_4, var_24_6)
	var_0_37:setViewport(var_24_8 % var_24_1, 0, arg_24_1 / var_24_4, var_24_2, var_24_1, var_24_2)
	love.graphics.draw(var_24_0, var_0_37, 0, arg_24_2 + var_24_7, 0, var_24_4, -var_24_6)
end

local function var_0_81(arg_25_0)
	local var_25_0, var_25_1, var_25_2, var_25_3 = love.graphics.getScissor()

	love.graphics.setScissor()
	love.graphics.push()
	love.graphics.origin()

	local var_25_4, var_25_5 = love.graphics.getDimensions()

	love.graphics.setColor(var_0_30[1], var_0_30[2], var_0_30[3], var_0_30[4] * arg_25_0)
	love.graphics.rectangle("fill", 0, 0, var_25_4, var_25_5)
	var_0_80(arg_25_0, var_25_4, var_25_5)
	love.graphics.pop()

	if var_25_0 then
		love.graphics.setScissor(var_25_0, var_25_1, var_25_2, var_25_3)
	end
end

local function var_0_82()
	if not var_0_53 then
		return
	end

	local var_26_0 = love.timer.getTime() - var_0_53

	if var_26_0 >= var_0_36 then
		return
	end

	local var_26_1 = var_26_0 / var_0_36
	local var_26_2 = var_0_1.easeOutBack(math.min(1, var_26_1 * 2.5))
	local var_26_3 = var_0_0.images.megaBurst

	love.graphics.setColor(1, 1, 1, 1 - var_26_1)
	love.graphics.draw(var_26_3, var_0_54, var_0_55, 0, var_26_2, var_26_2, var_26_3:getWidth() / 2, var_26_3:getHeight() / 2)
end

local function var_0_83()
	love.graphics.rectangle("fill", -var_0_8 / 2, -var_0_8 / 2, var_0_8, var_0_8, 5, 5)
end

local function var_0_84(arg_28_0)
	local var_28_0 = 1
	local var_28_1 = 0

	if var_0_59 and arg_28_0 - var_0_59 < var_0_25 then
		var_28_0 = 1 + 0.18 * (1 - (arg_28_0 - var_0_59) / var_0_25)
	end

	if var_0_61 and arg_28_0 - var_0_61 < var_0_27 then
		var_28_0 = var_28_0 * (1 + 0.15 * math.sin((arg_28_0 - var_0_61) / var_0_27 * math.pi))
	end

	if var_0_60 and arg_28_0 - var_0_60 < var_0_26 then
		local var_28_2 = 1 - (arg_28_0 - var_0_60) / var_0_26

		var_28_1 = math.sin((1 - var_28_2) * math.pi * 6) * 7 * var_28_2
	end

	return var_28_0 * (1 + var_0_62.hoverT * 0.08), var_28_1
end

local function var_0_85(arg_29_0, arg_29_1, arg_29_2)
	var_0_1.setColor(var_0_1.INK_FILL, 1)
	love.graphics.rectangle("fill", -arg_29_0 / 2, -arg_29_1 / 2, arg_29_0, arg_29_1, 5, 5)

	local var_29_0 = var_0_0.images.upgradeIcons.shark

	love.graphics.stencil(var_0_83, "replace", 1)
	love.graphics.setStencilTest("greater", 0)
	love.graphics.setColor(1, 1, 1, arg_29_2 and 1 or 0.6)
	love.graphics.draw(var_29_0, -arg_29_0 / 2, -arg_29_1 / 2, 0, arg_29_0 / var_29_0:getWidth(), arg_29_1 / var_29_0:getHeight())

	if var_0_38 > 0 then
		local var_29_1 = var_0_38 / math.max(var_0_39, 0.001)

		love.graphics.setColor(0, 0, 0, 0.55)
		love.graphics.rectangle("fill", -arg_29_0 / 2, -arg_29_1 / 2, arg_29_0, arg_29_1 * var_29_1)
	end

	love.graphics.setStencilTest()
end

local function var_0_86(arg_30_0, arg_30_1, arg_30_2)
	math.randomseed(var_0_28)

	if arg_30_2 then
		var_0_1.setInk(var_0_58 and 1 or 0.9)
		love.graphics.setLineWidth(2.4)
	else
		var_0_1.setInk(var_0_58 and 0.8 or 0.6)
		love.graphics.setLineWidth(1.8)
	end

	var_0_3.sketchRect(-arg_30_0 / 2, -arg_30_1 / 2, arg_30_0, arg_30_1, 0.4, 2)
	love.graphics.setLineWidth(1.6)
end

local function var_0_87()
	local var_31_0, var_31_1, var_31_2, var_31_3 = var_0_64()
	local var_31_4, var_31_5 = var_0_84(love.timer.getTime())
	local var_31_6 = var_0_65() and var_0_57

	love.graphics.push()
	love.graphics.translate(var_31_0 + var_31_2 / 2 + var_31_5, var_31_1 + var_31_3 / 2 - var_0_62.hoverT * 6)
	love.graphics.rotate(var_0_62.tilt)
	love.graphics.scale(var_31_4, var_31_4)
	var_0_85(var_31_2, var_31_3, var_31_6)
	var_0_86(var_31_2, var_31_3, var_31_6)
	love.graphics.pop()

	local var_31_7 = require("input")

	if var_31_7.mode() ~= "mouse" and var_31_7.padActive() then
		require("glyphs").draw("y", var_31_0 + var_31_2, var_31_1, 22, var_31_6 and 1 or 0.5)
	end
end

local function var_0_88()
	for iter_32_0, iter_32_1 in ipairs(var_0_50) do
		love.graphics.setColor(var_0_24[1], var_0_24[2], var_0_24[3], 0.85 * iter_32_1.life / iter_32_1.maxLife)
		love.graphics.circle("fill", iter_32_1.x, iter_32_1.y, iter_32_1.r)
	end
end

local function var_0_89()
	local var_33_0, var_33_1, var_33_2 = var_0_67(var_0_1.clamp(var_0_40 / var_0_11, 0, 1))
	local var_33_3, var_33_4 = var_0_2.stretch(var_0_19, var_0_20, var_0_41 > 0)
	local var_33_5 = var_0_0.images.shark
	local var_33_6 = var_0_14 / var_33_5:getWidth()

	var_0_2.drawWithShadow(var_33_5, var_33_0, var_33_1, var_33_2, var_33_6 * var_33_3, var_33_6 * var_33_4, var_33_5:getWidth() / 2, var_33_5:getHeight() / 2)
end

function var_0_7.draw()
	if var_0_56 then
		var_0_87()
	end

	local var_34_0 = var_0_78()

	if var_34_0 > 0 then
		var_0_81(var_34_0)
		var_0_82()
	end

	var_0_88()

	if var_0_40 then
		var_0_89()
	end

	var_0_6:draw()
	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_7
