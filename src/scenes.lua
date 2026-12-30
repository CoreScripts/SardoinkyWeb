local var_0_0 = require("steam")
local var_0_1 = {}
local var_0_2 = {
	tierlist = "presence.tierlist",
	credits = "presence.credits",
	game = "presence.game",
	menu = {
		"presence.menu_1",
		"presence.menu_2",
		"presence.menu_3"
	}
}
local var_0_3 = {
	game = true
}
local var_0_4 = 200
local var_0_5 = 10
local var_0_6 = {}
local var_0_7
local var_0_8
local var_0_9 = false
local var_0_10
local var_0_11
local var_0_12
local var_0_13 = 0

local function var_0_14(arg_1_0)
	local var_1_0 = var_0_2[arg_1_0]

	if type(var_1_0) == "table" then
		var_1_0 = var_1_0[love.math.random(#var_1_0)]
	end

	return var_1_0 and require("i18n").t(var_1_0) or nil
end

local function var_0_15()
	if not var_0_11 then
		return var_0_10
	end

	local var_2_0, var_2_1 = pcall(function()
		return require("util").moneyWords(require("state").cash)
	end)

	if not var_2_0 or type(var_2_1) ~= "string" then
		return var_0_10
	end

	return var_2_1 .. " ¢"
end

local function var_0_16(arg_4_0, arg_4_1)
	if arg_4_1 >= #arg_4_0 then
		return arg_4_0
	end

	local var_4_0 = arg_4_1 + 1

	while var_4_0 > 1 and arg_4_0:byte(var_4_0) >= 128 and arg_4_0:byte(var_4_0) < 192 do
		var_4_0 = var_4_0 - 1
	end

	return arg_4_0:sub(1, var_4_0 - 1)
end

local function var_0_17()
	if not var_0_10 then
		return
	end

	local var_5_0 = var_0_16(var_0_15(), var_0_4)

	if var_5_0 ~= var_0_12 then
		var_0_12 = var_5_0

		var_0_0.setStatus(var_5_0)
	end
end

function var_0_1.register(arg_6_0, arg_6_1)
	var_0_6[arg_6_0] = arg_6_1
end

function var_0_1.justSwitched()
	return var_0_9
end

function var_0_1.switch(arg_8_0, arg_8_1)
	require("pointer").flush()

	if var_0_7 and var_0_7.leave then
		var_0_7.leave()
	end

	var_0_7 = var_0_6[arg_8_0]
	var_0_8 = arg_8_0

	if not var_0_7 then
		error("scenes.switch: no scene named '" .. arg_8_0 .. "'")
	end

	if var_0_7.enter then
		var_0_7.enter(arg_8_1)
	end

	local var_8_0 = var_0_14(arg_8_0)

	if var_8_0 then
		var_0_10, var_0_11, var_0_13 = var_8_0, var_0_3[arg_8_0], 0

		var_0_17()
	end

	var_0_9 = true
end

function var_0_1.back(arg_9_0, arg_9_1)
	if arg_9_0 == "game" then
		var_0_1.switch("game", {
			resume = true
		})
	else
		var_0_1.switch(arg_9_0, arg_9_1)
	end
end

function var_0_1.currentName()
	return var_0_8
end

function var_0_1.wallWindow()
	if var_0_7 and var_0_7.wallWindow then
		return var_0_7.wallWindow()
	end
end

function var_0_1.isCurrent(arg_12_0)
	return var_0_7 ~= nil and var_0_7 == var_0_6[arg_12_0]
end

function var_0_1.update(arg_13_0)
	var_0_9 = false

	if var_0_7 and var_0_7.update then
		var_0_7.update(arg_13_0)
	end

	if var_0_11 then
		var_0_13 = var_0_13 + (arg_13_0 or 0)

		if var_0_13 >= var_0_5 then
			var_0_13 = 0

			var_0_17()
		end
	end
end

function var_0_1.draw()
	if var_0_7 and var_0_7.draw then
		var_0_7.draw()
	end
end

function var_0_1.mousepressed(arg_15_0, arg_15_1, arg_15_2)
	if var_0_7 and var_0_7.mousepressed then
		var_0_7.mousepressed(arg_15_0, arg_15_1, arg_15_2)
	end
end

function var_0_1.mousereleased(arg_16_0, arg_16_1, arg_16_2)
	if var_0_7 and var_0_7.mousereleased then
		var_0_7.mousereleased(arg_16_0, arg_16_1, arg_16_2)
	end
end

function var_0_1.keypressed(arg_17_0)
	if var_0_7 and var_0_7.keypressed then
		var_0_7.keypressed(arg_17_0)
	end
end

function var_0_1.keyreleased(arg_18_0)
	if var_0_7 and var_0_7.keyreleased then
		var_0_7.keyreleased(arg_18_0)
	end
end

function var_0_1.wheelmoved(arg_19_0, arg_19_1)
	if var_0_7 and var_0_7.wheelmoved then
		var_0_7.wheelmoved(arg_19_0, arg_19_1)
	end
end

function var_0_1.gamepadpressed(arg_20_0, arg_20_1)
	if var_0_7 and var_0_7.gamepadpressed then
		return var_0_7.gamepadpressed(arg_20_0, arg_20_1)
	end
end

function var_0_1.gamepadreleased(arg_21_0, arg_21_1)
	if var_0_7 and var_0_7.gamepadreleased then
		var_0_7.gamepadreleased(arg_21_0, arg_21_1)
	end
end

function var_0_1.gamepadaxis(arg_22_0, arg_22_1, arg_22_2)
	if var_0_7 and var_0_7.gamepadaxis then
		var_0_7.gamepadaxis(arg_22_0, arg_22_1, arg_22_2)
	end
end

function var_0_1.pointerScene()
	return var_0_7 ~= nil and var_0_7.pointerScene == true
end

return var_0_1
