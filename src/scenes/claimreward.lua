local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("resources")
local var_0_3 = require("scenes")
local var_0_4 = require("viewport")
local var_0_5 = require("button")
local var_0_6 = require("floatingtext")
local var_0_7 = require("scenes.game")
local var_0_8 = require("i18n").t
local var_0_9 = {}
local var_0_10 = {
	upgrades = {
		height = 150,
		shrimp = "upgrades",
		scene = "upgrades",
		image = "upgradeLicense"
	},
	collection = {
		height = 125,
		scene = "catchlog",
		image = "catalogSymbol"
	}
}
local var_0_11 = 16
local var_0_12 = 10
local var_0_13 = 150
local var_0_14 = 38
local var_0_15 = {
	1,
	0.82,
	0.36
}
local var_0_16 = {
	0.97,
	0.92,
	0.74
}
local var_0_17
local var_0_18
local var_0_19
local var_0_20
local var_0_21
local var_0_22
local var_0_23
local var_0_24 = {}

local function var_0_25(arg_1_0)
	return ((arg_1_0.blurb or ""):gsub("{luck:(.-)}", "%1"))
end

local function var_0_26(arg_2_0)
	local var_2_0 = var_0_2.fonts.med
	local var_2_1 = var_0_8("claim.title")

	var_0_6.draw(var_2_1, var_2_0, (var_0_17 - var_2_0:getWidth(var_2_1)) / 2, arg_2_0, var_0_15, 1, 0, var_0_19)
end

local var_0_27

local function var_0_28(arg_3_0, arg_3_1, arg_3_2, arg_3_3)
	local var_3_0 = var_0_16

	arg_3_0[#arg_3_0 + 1] = {
		math.cos(arg_3_1) * arg_3_2,
		math.sin(arg_3_1) * arg_3_2,
		0,
		0,
		var_3_0[1],
		var_3_0[2],
		var_3_0[3],
		arg_3_3
	}
end

local function var_0_29(arg_4_0, arg_4_1)
	local var_4_0 = {}

	var_0_28(var_4_0, 0, 0, arg_4_1)

	for iter_4_0 = 0, 48 do
		var_0_28(var_4_0, iter_4_0 / 48 * math.pi * 2, arg_4_0, 0)
	end

	return love.graphics.newMesh(var_4_0, "fan", "static")
end

local function var_0_30()
	local var_5_0 = love.math.newRandomGenerator(4242)
	local var_5_1 = {}
	local var_5_2 = math.pi * 2 / 9

	for iter_5_0 = 0, 8 do
		local var_5_3 = (iter_5_0 + (var_5_0:random() - 0.5) * 0.35) * var_5_2
		local var_5_4 = var_5_2 * (0.14 + var_5_0:random() * 0.12)
		local var_5_5 = var_5_3 - var_5_4
		local var_5_6 = var_5_3 + var_5_4

		var_0_28(var_5_1, 0, 0, 0.16)
		var_0_28(var_5_1, var_5_5, 170, 0.096)
		var_0_28(var_5_1, var_5_6, 170, 0.096)
		var_0_28(var_5_1, var_5_5, 170, 0.096)
		var_0_28(var_5_1, var_5_5, 520, 0)
		var_0_28(var_5_1, var_5_6, 520, 0)
		var_0_28(var_5_1, var_5_5, 170, 0.096)
		var_0_28(var_5_1, var_5_6, 520, 0)
		var_0_28(var_5_1, var_5_6, 170, 0.096)
	end

	return love.graphics.newMesh(var_5_1, "triangles", "static")
end

local function var_0_31(arg_6_0, arg_6_1)
	var_0_27 = var_0_27 or {
		beams = var_0_30(),
		glow = var_0_29(230, 0.3),
		core = var_0_29(110, 0.22)
	}

	local var_6_0 = var_0_0.easeOutCubic(var_0_19 / 0.5)

	var_0_4.fullscreenFill(0, 0, 0, 0.5 * var_6_0)
	love.graphics.push("all")
	love.graphics.setBlendMode("add")
	love.graphics.translate(arg_6_0, arg_6_1)
	love.graphics.setColor(1, 1, 1, var_6_0)
	love.graphics.draw(var_0_27.glow)
	love.graphics.draw(var_0_27.core)
	love.graphics.rotate(var_0_19 * 0.06)
	love.graphics.scale(0.85 + 0.15 * var_6_0)
	love.graphics.draw(var_0_27.beams)
	love.graphics.pop()
end

local function var_0_32()
	local var_7_0 = var_0_2.fonts
	local var_7_1, var_7_2 = var_0_7.revealLayout()
	local var_7_3 = var_0_20[1] or {}
	local var_7_4 = var_0_25(var_7_3)
	local var_7_5 = math.min(420, var_7_0.small:getWidth(var_7_4))
	local var_7_6, var_7_7 = var_7_0.small:getWrap(var_7_4, var_7_5)
	local var_7_8 = math.max(var_7_0.header:getWidth(var_7_3.name or var_0_8("rail.upgrades")), var_7_5) + 56
	local var_7_9 = 20 + var_7_0.header:getHeight() + 4 + math.max(1, #var_7_7) * var_7_0.small:getHeight()

	return math.floor(var_0_17 / 2 - var_7_8 / 2), math.floor(var_7_1 - var_7_2 / 2 - 24 - var_7_9), var_7_8, var_7_9, var_7_5
end

local function var_0_33()
	local var_8_0 = var_0_2.fonts
	local var_8_1 = var_0_17 / 2
	local var_8_2 = var_0_7.revealLayout()

	var_0_31(var_8_1, var_8_2)
	var_0_26(54)

	local var_8_3 = var_0_2.images[var_0_21.image]
	local var_8_4 = var_0_2.spriteBounds[var_8_3]
	local var_8_5 = var_8_4 and var_8_4.h or var_8_3:getHeight()
	local var_8_6 = var_8_4 and var_8_4.x + var_8_4.w / 2 or var_8_3:getWidth() / 2
	local var_8_7 = var_8_4 and var_8_4.y + var_8_4.h / 2 or var_8_3:getHeight() / 2
	local var_8_8 = var_0_0.easeOutBack(var_0_0.clamp(var_0_19 / 0.35, 0, 1), 2)
	local var_8_9 = var_0_21.height / var_8_5 * var_8_8 * (1 + 0.02 * math.sin(var_0_19 * 2.9))

	love.graphics.setColor(1, 1, 1)
	love.graphics.draw(var_8_3, var_8_1, var_8_2 + 4 * math.sin(var_0_19 * 2.3), 0.05 * math.sin(var_0_19 * 1.8), var_8_9, var_8_9, var_8_6, var_8_7)

	local var_8_10, var_8_11, var_8_12, var_8_13, var_8_14 = var_0_32()
	local var_8_15 = require("fish").rarities.uncommon.color

	var_0_0.setColor(var_0_0.INK_FILL, 0.95)
	love.graphics.rectangle("fill", var_8_10, var_8_11, var_8_12, var_8_13)
	var_0_0.setColor(var_8_15, 0.11)
	love.graphics.rectangle("fill", var_8_10, var_8_11, var_8_12, var_8_13)
	require("patternfill").draw(var_0_2.images.cashPattern, var_0_24, "licence", var_8_10 + 6, var_8_11 + 6, var_8_12 - 12, var_8_13 - 12, 0.4)
	math.randomseed(2461)
	love.graphics.setColor(var_8_15[1], var_8_15[2], var_8_15[3], 0.85)
	love.graphics.setLineWidth(2)
	var_0_1.sketchRect(var_8_10, var_8_11, var_8_12, var_8_13, 0.5, 2)
	love.graphics.setLineWidth(1.6)

	local var_8_16 = var_0_20[1] or {}
	local var_8_17 = var_8_16.name or var_0_8("rail.upgrades")
	local var_8_18 = var_8_11 + 10

	var_0_6.draw(var_8_17, var_8_0.header, var_0_17 / 2 - var_8_0.header:getWidth(var_8_17) / 2, var_8_18 + var_8_0.header:getHeight() / 2, var_8_15, 1, 1.1, var_0_19)

	local var_8_19 = var_8_18 + var_8_0.header:getHeight() + 4

	love.graphics.setFont(var_8_0.small)
	var_0_0.setInk(0.8)
	love.graphics.printf(var_0_25(var_8_16), math.floor(var_0_17 / 2 - var_8_14 / 2), var_8_19, var_8_14, "center")
end

local function var_0_34(arg_9_0, arg_9_1)
	local var_9_0 = var_0_2.fonts

	if arg_9_0.type ~= "feature" then
		return var_9_0.body:getHeight()
	end

	local var_9_1, var_9_2 = var_9_0.small:getWrap(var_0_25(arg_9_0), arg_9_1 - 24)

	return var_9_0.header:getHeight() + 6 + math.max(1, #var_9_2) * var_9_0.small:getHeight() + 10 + var_9_0.small:getHeight()
end

local function var_0_35()
	local var_10_0 = math.min(380, var_0_17 - 80)
	local var_10_1 = var_10_0 - var_0_11 * 2
	local var_10_2 = var_0_2.fonts.med:getHeight() + var_0_12
	local var_10_3 = math.max(1, #var_0_20)

	for iter_10_0 = 1, var_10_3 do
		var_10_2 = var_10_2 + var_0_34(var_0_20[iter_10_0] or {}, var_10_1)

		if iter_10_0 < var_10_3 then
			var_10_2 = var_10_2 + var_0_12
		end
	end

	local var_10_4 = math.min(var_0_11 * 2 + var_10_2, var_0_18 - 150)

	return math.floor(var_0_17 / 2 - var_10_0 / 2), math.floor(var_0_18 / 2 - var_10_4 / 2 - 20), var_10_0, var_10_4
end

local function var_0_36(arg_11_0, arg_11_1, arg_11_2, arg_11_3)
	local var_11_0 = var_0_2.fonts

	if arg_11_0.type ~= "feature" then
		love.graphics.setFont(var_11_0.body)
		var_0_0.setInk(0.6)
		love.graphics.printf(var_0_8("claim.unknown"), arg_11_1, arg_11_2, arg_11_3, "center")

		return
	end

	love.graphics.setFont(var_11_0.header)
	var_0_0.setInk(0.95)
	love.graphics.printf(arg_11_0.name or var_0_8("claim.feature"), arg_11_1, arg_11_2, arg_11_3, "center")

	arg_11_2 = arg_11_2 + var_11_0.header:getHeight() + 6

	local var_11_1 = var_0_25(arg_11_0)

	love.graphics.setFont(var_11_0.small)
	var_0_0.setInk(0.65)
	love.graphics.printf(var_11_1, arg_11_1 + 12, arg_11_2, arg_11_3 - 24, "center")

	local var_11_2, var_11_3 = var_11_0.small:getWrap(var_11_1, arg_11_3 - 24)

	arg_11_2 = arg_11_2 + math.max(1, #var_11_3) * var_11_0.small:getHeight() + 10

	var_0_0.setColor(var_0_0.GOOD)
	love.graphics.printf(var_0_8("claim.unlocked"), arg_11_1, arg_11_2, arg_11_3, "center")
end

local function var_0_37()
	local var_12_0 = var_0_2.fonts
	local var_12_1, var_12_2, var_12_3, var_12_4 = var_0_35()

	var_0_0.setColor(var_0_0.INK_FILL, 0.98)
	love.graphics.rectangle("fill", var_12_1, var_12_2, var_12_3, var_12_4)
	math.randomseed(2451)
	var_0_0.setInk(0.65)
	love.graphics.setLineWidth(2.4)
	var_0_1.sketchRect(var_12_1, var_12_2, var_12_3, var_12_4, 0.5, 2)
	math.randomseed(2453)
	var_0_0.setInk(0.3)
	love.graphics.setLineWidth(1.2)
	var_0_1.sketchRect(var_12_1 + 6, var_12_2 + 6, var_12_3 - 12, var_12_4 - 12, 0.4, 2)
	love.graphics.setLineWidth(1.6)
	var_0_26(var_12_2 + var_0_11 + var_12_0.med:getHeight() / 2)

	local var_12_5 = var_12_3 - var_0_11 * 2
	local var_12_6 = var_12_2 + var_0_11 + var_12_0.med:getHeight() + var_0_12

	for iter_12_0, iter_12_1 in ipairs(var_0_20) do
		var_0_36(iter_12_1, var_12_1 + var_0_11, var_12_6, var_12_5)

		var_12_6 = var_12_6 + var_0_34(iter_12_1, var_12_5) + var_0_12
	end
end

local function var_0_38()
	if var_0_21 then
		local var_13_0, var_13_1, var_13_2, var_13_3, var_13_4, var_13_5 = var_0_7.revealLayout()

		return math.floor(var_13_2), math.floor(var_13_3), var_13_4, var_13_5
	end

	local var_13_6, var_13_7, var_13_8, var_13_9 = var_0_35()

	return math.floor(var_0_17 / 2 - var_0_13 / 2), var_13_7 + var_13_9 + 14, var_0_13, var_0_14
end

local function var_0_39()
	return var_0_8(var_0_21 and var_0_21.shrimp and "claim.claim" or "claim.continue")
end

local function var_0_40()
	if var_0_21 and var_0_21.shrimp and require("mrshrimp").available() then
		require("mrshrimp").queueTalk(var_0_21.shrimp)
		var_0_3.back("game")
	elseif var_0_21 then
		var_0_3.switch(var_0_21.scene, {
			back = "game"
		})
	else
		var_0_3.back("game")
	end
end

function var_0_9.enter(arg_16_0)
	var_0_17, var_0_18 = var_0_4.dims()
	var_0_19 = 0
	var_0_20 = arg_16_0 and arg_16_0.rewards or {}
	var_0_21 = var_0_20[1] and var_0_10[var_0_20[1].feature] or nil
	var_0_23 = false
	var_0_22 = var_0_5.new(var_0_39(), var_0_40)

	var_0_2.playSfx(var_0_2.sounds.rareReveal, true)
end

function var_0_9.leave()
	return
end

function var_0_9.update(arg_18_0)
	var_0_17, var_0_18 = var_0_4.dims()
	var_0_19 = var_0_19 + arg_18_0

	local var_18_0, var_18_1 = var_0_4.mouse()
	local var_18_2, var_18_3, var_18_4, var_18_5 = var_0_38()
	local var_18_6 = var_0_5.hit(var_18_0, var_18_1, var_18_2, var_18_3, var_18_4, var_18_5)

	var_0_5.update(var_0_22, arg_18_0, var_18_6, var_0_23)
	require("input").setCursor(var_18_6 and var_0_2.cursors.hand or var_0_2.cursors.arrow)
	require("glyphs").setHints({
		{
			"a",
			var_0_39()
		}
	})
end

function var_0_9.draw()
	var_0_7.draw()
	var_0_4.fullscreenFill(0, 0, 0, 0.72)

	if var_0_21 then
		var_0_33()
	else
		var_0_37()
	end

	local var_19_0, var_19_1, var_19_2, var_19_3 = var_0_38()

	var_0_5.draw(var_0_22, var_19_0, var_19_1, var_19_2, var_19_3, 5571)

	if not require("input").padActive() then
		var_0_0.setInk(0.25)
		love.graphics.setFont(var_0_2.fonts.tiny)
		love.graphics.printf(var_0_8("claim.keys_continue"), 0, var_19_1 + var_19_3 + 10, var_0_17, "center")
	end

	love.graphics.setColor(1, 1, 1)
end

function var_0_9.mousepressed(arg_20_0, arg_20_1, arg_20_2)
	if arg_20_2 ~= 1 then
		return
	end

	local var_20_0, var_20_1, var_20_2, var_20_3 = var_0_38()

	if var_0_5.hit(arg_20_0, arg_20_1, var_20_0, var_20_1, var_20_2, var_20_3) then
		var_0_23 = true
	end
end

function var_0_9.mousereleased(arg_21_0, arg_21_1, arg_21_2)
	if arg_21_2 ~= 1 or not var_0_23 then
		return
	end

	var_0_23 = false

	local var_21_0, var_21_1, var_21_2, var_21_3 = var_0_38()

	if var_0_5.hit(arg_21_0, arg_21_1, var_21_0, var_21_1, var_21_2, var_21_3) or var_0_22.hover then
		var_0_22.action()
	end
end

function var_0_9.keypressed(arg_22_0)
	if arg_22_0 == "escape" or arg_22_0 == "return" or arg_22_0 == "space" then
		var_0_22.action()
	end
end

function var_0_9.gamepadpressed(arg_23_0, arg_23_1)
	if arg_23_1 == "a" or arg_23_1 == "b" or arg_23_1 == "start" then
		var_0_22.action()
	end

	return true
end

return var_0_9
