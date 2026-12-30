local var_0_0 = require("resources")
local var_0_1 = require("viewport")
local var_0_2 = require("util")
local var_0_3 = require("i18n").t
local var_0_4 = {}
local var_0_5 = 0.6
local var_0_6 = 0.4
local var_0_7 = 0.8
local var_0_8 = 6
local var_0_9 = 620
local var_0_10 = 24
local var_0_11 = 0
local var_0_12

function var_0_4.enter()
	var_0_11, var_0_12 = 0
end

local function var_0_13()
	if not var_0_12 then
		var_0_12 = 0
	end
end

local function var_0_14()
	if var_0_11 >= var_0_7 then
		var_0_13()
	end
end

function var_0_4.update(arg_4_0)
	var_0_11 = var_0_11 + arg_4_0

	if var_0_11 >= var_0_8 then
		var_0_13()
	end

	if var_0_12 then
		var_0_12 = var_0_12 + arg_4_0

		if var_0_12 >= var_0_6 then
			require("scenes").switch("menu")
		end
	end
end

local function var_0_15()
	local var_5_0 = var_0_2.clamp(var_0_11 / var_0_5, 0, 1)

	if var_0_12 then
		var_5_0 = var_5_0 * (1 - var_0_2.clamp(var_0_12 / var_0_6, 0, 1))
	end

	return var_5_0
end

function var_0_4.draw()
	var_0_1.fullscreenFill(0, 0, 0, 1)

	local var_6_0 = var_0_15()
	local var_6_1, var_6_2 = var_0_1.dims()
	local var_6_3 = var_0_0.plainFonts()
	local var_6_4 = var_0_3("warning.title")
	local var_6_5 = var_0_3("warning.body") .. "\n\n" .. var_0_3("warning.settings_hint")
	local var_6_6, var_6_7 = var_6_3.body:getWrap(var_6_5, var_0_9)
	local var_6_8 = var_6_3.header:getHeight()
	local var_6_9 = #var_6_7 * var_6_3.body:getHeight()
	local var_6_10 = (var_6_1 - var_0_9) / 2
	local var_6_11 = (var_6_2 - var_6_8 - var_0_10 - var_6_9) / 2

	love.graphics.setFont(var_6_3.header)
	love.graphics.setColor(1, 0.82, 0.3, var_6_0)
	love.graphics.printf(var_6_4, var_6_10, var_6_11, var_0_9, "center")
	love.graphics.setFont(var_6_3.body)
	var_0_2.setInk(var_6_0)
	love.graphics.printf(var_6_5, var_6_10, var_6_11 + var_6_8 + var_0_10, var_0_9, "center")
end

function var_0_4.keypressed()
	var_0_14()
end

function var_0_4.mousepressed()
	var_0_14()
end

function var_0_4.gamepadpressed()
	var_0_14()

	return true
end

return var_0_4
