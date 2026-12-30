local var_0_0 = require("platform")
local var_0_1 = {}
local var_0_2 = 0.0005
local var_0_3 = 240
local var_0_4 = var_0_0.isWeb and 1.25 or 1.5
local var_0_5 = (var_0_0.isWeb and 64 or 512) * 1024
local var_0_6 = love.timer and love.timer.getTime

var_0_1.stats = {
	gcMs = 0,
	heapKB = 0
}

local var_0_7 = 0
local var_0_8 = 0
local var_0_9 = false

local function var_0_10(arg_1_0)
	collectgarbage("collect")

	var_0_9 = false
	var_0_7 = collectgarbage("count")
	var_0_8 = var_0_7
	var_0_1.stats.gcMs, var_0_1.stats.heapKB = (var_0_6() - arg_1_0) * 1000, var_0_7
end

local function var_0_11(arg_2_0)
	var_0_9 = true

	local var_2_0 = 0

	repeat
		if collectgarbage("step", 1) then
			var_0_9 = false
			var_0_7 = collectgarbage("count")

			break
		end

		var_2_0 = var_2_0 + 1
	until var_2_0 >= 200 or var_0_6() - arg_2_0 >= var_0_2

	var_0_8 = collectgarbage("count")
	var_0_1.stats.gcMs = (var_0_6() - arg_2_0) * 1000
	var_0_1.stats.heapKB = var_0_8
end

local function var_0_12()
	local var_3_0 = var_0_6()
	local var_3_1 = collectgarbage("count")

	if var_0_9 and var_3_1 < var_0_8 then
		var_0_9, var_0_7 = false, var_3_1
	end

	if var_3_1 >= var_0_5 and var_3_1 >= var_0_7 * var_0_4 then
		var_0_10(var_3_0)
	elseif not var_0_9 and var_3_1 < var_0_7 * var_0_4 then
		var_0_8 = var_3_1
		var_0_1.stats.gcMs, var_0_1.stats.heapKB = 0, var_3_1
	else
		var_0_11(var_3_0)
	end
end

local function var_0_13()
	love.event.pump()

	for iter_4_0, iter_4_1, iter_4_2, iter_4_3, iter_4_4, iter_4_5, iter_4_6 in love.event.poll() do
		if iter_4_0 == "quit" and (not love.quit or not love.quit()) then
			return iter_4_1 or 0
		end

		love.handlers[iter_4_0](iter_4_1, iter_4_2, iter_4_3, iter_4_4, iter_4_5, iter_4_6)
	end
end

local function var_0_14()
	love.graphics.origin()
	love.graphics.clear(love.graphics.getBackgroundColor())

	if love.draw then
		love.draw()
	end

	love.graphics.present()
end

local function var_0_15(arg_6_0, arg_6_1)
	local var_6_0 = 0

	if arg_6_1 and arg_6_0 and love.window and love.window.getVSync() == 0 then
		var_6_0 = 1 / var_0_3 - (var_0_6() - arg_6_0)
	end

	love.timer.sleep(var_6_0 > 0.001 and var_6_0 or 0.001)
end

function var_0_1.install()
	function love.run()
		if love.load then
			love.load(love.arg.parseGameArguments(arg), arg)
		end

		collectgarbage("collect")

		var_0_7 = collectgarbage("count")
		var_0_8 = var_0_7

		if love.timer then
			love.timer.step()
		end

		local var_8_0 = 0
		local var_8_1 = not var_0_0.isWeb

		return function()
			local var_9_0 = var_0_6 and var_0_6()

			if love.event then
				local var_9_1 = var_0_13()

				if var_9_1 then
					return var_9_1
				end
			end

			if love.timer then
				var_8_0 = love.timer.step()
			end

			if love.update then
				love.update(var_8_0)
			end

			if love.graphics and love.graphics.isActive() then
				var_0_14()
			end

			if var_0_6 then
				var_0_12()
			end

			if love.timer then
				var_0_15(var_9_0, var_8_1)
			end
		end
	end
end

return var_0_1
