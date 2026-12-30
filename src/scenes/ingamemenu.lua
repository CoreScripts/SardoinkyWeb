local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("scenes")
local var_0_3 = require("viewport")
local var_0_4 = require("button")
local var_0_5 = require("dialog")
local var_0_6 = require("fishdancers")
local var_0_7 = require("transition")
local var_0_8 = require("input")
local var_0_9 = require("focus")
local var_0_10 = require("subscene")
local var_0_11 = require("i18n").t
local var_0_12 = {}
local var_0_13 = 240
local var_0_14 = 52
local var_0_15 = 14
local var_0_16
local var_0_17
local var_0_18
local var_0_19
local var_0_20
local var_0_21
local var_0_22
local var_0_23 = var_0_9.new()
local var_0_24 = "game"

function var_0_12.returnsTo()
	return var_0_24
end

local function var_0_25()
	local var_2_0 = var_0_24

	var_0_24 = "game"

	var_0_2.back(var_2_0, {
		resume = true
	})
end

local function var_0_26(arg_3_0)
	var_0_24 = "game"

	require("save").snapshot()
	var_0_7.start()
	var_0_2.switch(arg_3_0)
end

local function var_0_27(arg_4_0, arg_4_1)
	local var_4_0 = arg_4_1 * var_0_14 + (arg_4_1 - 1) * var_0_15
	local var_4_1 = var_0_17 / 2 - var_4_0 / 2

	return var_0_16 / 2 - var_0_13 / 2, var_4_1 + (arg_4_0 - 1) * (var_0_14 + var_0_15), var_0_13, var_0_14
end

local function var_0_28(arg_5_0, arg_5_1, arg_5_2)
	return var_0_4.hit(arg_5_1, arg_5_2, var_0_27(arg_5_0, #var_0_19))
end

local function var_0_29()
	return var_0_4.new(var_0_11("pause.invite"), function()
		if not require("net").invite() then
			var_0_5.open(var_0_11("pause.no_overlay_title"), var_0_11("pause.no_overlay_body", var_0_11("coop.invite_fallback")), {
				{
					label = var_0_11("pause.got_it")
				}
			})
		end
	end)
end

local function var_0_30()
	local var_8_0 = {
		var_0_4.new(var_0_11("pause.resume"), var_0_25),
		var_0_4.new(var_0_11("pause.settings"), function()
			var_0_2.switch("settings", {
				back = "ingamemenu"
			})
		end),
		var_0_4.new(var_0_11("pause.main_menu"), function()
			var_0_26("menu")
		end)
	}

	if require("net").started then
		table.insert(var_8_0, 2, var_0_29())
	end

	for iter_8_0, iter_8_1 in ipairs(var_8_0) do
		iter_8_1.pattern = var_0_1.images.cashPattern
	end

	return var_8_0
end

local function var_0_31()
	local var_11_0 = {}

	for iter_11_0, iter_11_1 in ipairs(var_0_19) do
		var_11_0[iter_11_0] = {
			isHit = function(arg_12_0, arg_12_1)
				return var_0_28(iter_11_0, arg_12_0, arg_12_1)
			end,
			action = function()
				iter_11_1.action()
			end
		}
	end

	return var_11_0
end

function var_0_12.enter(arg_14_0)
	if arg_14_0 and arg_14_0.from then
		var_0_24 = arg_14_0.from
	end

	var_0_16, var_0_17 = var_0_3.dims()
	var_0_18 = {
		y = 0,
		x = 0
	}
	var_0_20 = 0
	var_0_21 = nil
	var_0_22 = var_0_6.new()

	var_0_5.close()

	var_0_19 = var_0_30()

	var_0_23:setItems(var_0_31(), 1)
end

local function var_0_32(arg_15_0, arg_15_1)
	for iter_15_0, iter_15_1 in ipairs(var_0_19) do
		var_0_4.update(iter_15_1, arg_15_0, false, false)
	end

	if var_0_8.mode() == "mouse" then
		var_0_8.setCursor(arg_15_1 and var_0_1.cursors.hand or var_0_1.cursors.arrow)
	end
end

function var_0_12.update(arg_16_0)
	var_0_16, var_0_17 = var_0_3.dims()
	var_0_20 = var_0_20 + arg_16_0
	var_0_18.x, var_0_18.y = var_0_3.mouse()

	require("glyphs").setHints({
		{
			"dpad",
			var_0_11("hint.navigate")
		},
		{
			"a",
			var_0_11("hint.select")
		},
		{
			"b",
			var_0_11("pause.resume")
		}
	})

	local var_16_0, var_16_1 = var_0_5.update(arg_16_0)

	if var_16_0 then
		var_0_32(arg_16_0, var_16_1)

		return
	end

	var_0_6.update(var_0_22, arg_16_0, var_0_16, var_0_20)
	var_0_23:update()

	local var_16_2 = var_0_23:hoveredIndex() ~= nil

	for iter_16_0, iter_16_1 in ipairs(var_0_19) do
		var_0_4.update(iter_16_1, arg_16_0, var_0_23:isHovered(iter_16_0), iter_16_1 == var_0_21)
	end

	if var_0_6.hovering(var_0_22, var_0_16, var_0_17, var_0_18.x, var_0_18.y) then
		var_16_2 = true
	end

	var_0_8.setHoverCursor(var_16_2, var_0_21)
end

function var_0_12.draw()
	local var_17_0 = var_0_1.fonts

	require("scenes." .. var_0_24).draw()
	love.graphics.setColor(0, 0, 0, 0.55)
	love.graphics.rectangle("fill", 0, 0, var_0_16, var_0_17)
	var_0_10.drawFrame(403)
	love.graphics.setFont(var_17_0.big)
	var_0_0.setInk()
	love.graphics.printf(var_0_11("pause.title"), 0, var_0_17 / 2 - #var_0_19 * (var_0_14 + var_0_15) / 2 - 70, var_0_16, "center")

	for iter_17_0, iter_17_1 in ipairs(var_0_19) do
		local var_17_1, var_17_2, var_17_3, var_17_4 = var_0_27(iter_17_0, #var_0_19)

		var_0_4.draw(iter_17_1, var_17_1, var_17_2, var_17_3, var_17_4, iter_17_0 * 53)
	end

	var_0_6.draw(var_0_22, var_0_16, var_0_17, var_0_20)
	var_0_0.setInk(0.25)
	love.graphics.setFont(var_17_0.tiny)
	love.graphics.printf(var_0_11("pause.esc_resume"), 0, var_0_17 - 22, var_0_16, "center")
	var_0_5.draw()
end

function var_0_12.mousepressed(arg_18_0, arg_18_1, arg_18_2)
	if var_0_5.mousepressed(arg_18_0, arg_18_1, arg_18_2) then
		return
	end

	if arg_18_2 ~= 1 then
		return
	end

	for iter_18_0, iter_18_1 in ipairs(var_0_19) do
		if var_0_28(iter_18_0, arg_18_0, arg_18_1) then
			var_0_21 = iter_18_1

			return
		end
	end

	if var_0_6.mousepressed(var_0_22, arg_18_0, arg_18_1, arg_18_2, var_0_16, var_0_17) then
		var_0_21 = "fish"
	end
end

function var_0_12.mousereleased(arg_19_0, arg_19_1, arg_19_2)
	if var_0_5.mousereleased(arg_19_0, arg_19_1, arg_19_2) then
		return
	end

	if arg_19_2 ~= 1 then
		return
	end

	local var_19_0

	if var_0_21 then
		for iter_19_0, iter_19_1 in ipairs(var_0_19) do
			if iter_19_1 == var_0_21 then
				if var_0_28(iter_19_0, arg_19_0, arg_19_1) or iter_19_1.hover then
					var_19_0 = iter_19_1.action
				end

				break
			end
		end
	end

	var_0_21 = nil

	if var_19_0 then
		var_19_0()
	end
end

function var_0_12.keypressed(arg_20_0)
	if var_0_5.keypressed(arg_20_0) then
		return
	end

	if var_0_23:keypressed(arg_20_0) then
		return
	end

	if arg_20_0 == "escape" then
		var_0_25()
	end
end

function var_0_12.gamepadpressed(arg_21_0, arg_21_1)
	if var_0_5.gamepadpressed(arg_21_0, arg_21_1) then
		return true
	end

	if var_0_23:gamepadpressed(arg_21_0, arg_21_1) then
		return true
	end

	if arg_21_1 == "b" or arg_21_1 == "start" then
		var_0_25()

		return true
	end
end

function var_0_12.gamepadaxis(arg_22_0, arg_22_1, arg_22_2)
	if var_0_5.gamepadaxis(arg_22_0, arg_22_1, arg_22_2) then
		return
	end

	var_0_23:gamepadaxis(arg_22_0, arg_22_1, arg_22_2)
end

return var_0_12
