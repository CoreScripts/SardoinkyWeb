local var_0_0 = {}
local var_0_1 = require("version")
local var_0_2 = "https://discord.gg/Jy8tv6Tfrw"
local var_0_3 = "discord.gg/Jy8tv6Tfrw"
local var_0_4 = "crash.txt"
local var_0_5 = "ESC / B   QUIT        CTRL+C / X   COPY REPORT        D / Y   OPEN DISCORD"

local function var_0_6(arg_1_0, ...)
	local var_1_0, var_1_1, var_1_2, var_1_3, var_1_4 = pcall(arg_1_0, ...)

	if var_1_0 then
		return var_1_1, var_1_2, var_1_3, var_1_4
	end
end

local function var_0_7(arg_2_0)
	local var_2_0 = package.loaded[arg_2_0]

	return type(var_2_0) == "table" and var_2_0 or nil
end

local function var_0_8(arg_3_0)
	local var_3_0 = var_0_6(require, "utf8")

	if not var_3_0 then
		return (arg_3_0:gsub("[\x80-\xFF]", "?"))
	end

	local var_3_1 = {}

	for iter_3_0 in arg_3_0:gmatch(var_3_0.charpattern) do
		table.insert(var_3_1, iter_3_0)
	end

	return table.concat(var_3_1)
end

local function var_0_9(arg_4_0)
	local var_4_0 = {}

	for iter_4_0 in arg_4_0:gmatch("[^\n]+") do
		if not iter_4_0:find("boot.lua", 1, true) and iter_4_0 ~= "" then
			table.insert(var_4_0, iter_4_0)
		end
	end

	return (table.concat(var_4_0, "\n"):gsub("\t", "  "):gsub("%[string \"(.-)\"%]", "%1"))
end

local function var_0_10(arg_5_0)
	local var_5_0 = {}

	if arg_5_0.isSteamDeck then
		table.insert(var_5_0, "steamdeck")
	end

	if arg_5_0.isWeb then
		table.insert(var_5_0, "web")
	end

	if arg_5_0.isDev then
		table.insert(var_5_0, "dev")
	end

	return #var_5_0 > 0 and table.concat(var_5_0, " ") or "desktop"
end

local function var_0_11(arg_6_0, arg_6_1)
	local var_6_0 = {}

	local function var_6_1(arg_7_0, arg_7_1)
		table.insert(var_6_0, ("%-8s %s"):format(arg_7_0, tostring(arg_7_1)))
	end

	var_6_0[1] = ("SARDOINKY %s %s crash report"):format(var_0_1.number, var_0_1.stage)

	var_6_1("time", os.date("%Y-%m-%d %H:%M:%S"))
	var_6_1("os", love.system and var_0_6(love.system.getOS) or "?")

	local var_6_2, var_6_3, var_6_4 = var_0_6(love.getVersion)

	var_6_1("love", ("%s.%s.%s  (%s)"):format(var_6_2 or "?", var_6_3 or "?", var_6_4 or "?", jit and jit.version or _VERSION))

	local var_6_5
	local var_6_6
	local var_6_7
	local var_6_8

	if love.graphics then
		var_6_5, var_6_6, var_6_7, var_6_8 = var_0_6(love.graphics.getRendererInfo)
	end

	if var_6_5 then
		var_6_1("gpu", ("%s %s | %s | %s"):format(var_6_5, var_6_6, var_6_7, var_6_8))
	end

	local var_6_9 = var_0_7("platform")

	if var_6_9 then
		var_6_1("build", var_0_10(var_6_9))
	end

	local var_6_10 = var_0_7("steam")

	if var_6_10 then
		var_6_1("steam", var_6_10.available and "on" or "off")
	end

	local var_6_11 = var_0_7("net")

	if var_6_11 then
		var_6_1("coop", not var_6_11.active and "off" or var_6_11.hosting and "host" or "guest")
	end

	local var_6_12 = var_0_7("scenes")

	if var_6_12 and var_6_12.currentName then
		var_6_1("scene", var_0_6(var_6_12.currentName) or "?")
	end

	table.insert(var_6_0, "")
	table.insert(var_6_0, "Error: " .. arg_6_0)
	table.insert(var_6_0, arg_6_1)

	return table.concat(var_6_0, "\n")
end

local function var_0_12(arg_8_0)
	if not love.filesystem then
		return nil
	end

	if not var_0_6(love.filesystem.write, var_0_4, arg_8_0) then
		return nil
	end

	local var_8_0 = var_0_6(love.filesystem.getSaveDirectory)

	return var_8_0 and var_8_0 .. "/" .. var_0_4 or var_0_4
end

local function var_0_13()
	if love.mouse then
		var_0_6(love.mouse.setVisible, true)
		var_0_6(love.mouse.setGrabbed, false)
		var_0_6(love.mouse.setRelativeMode, false)

		if var_0_6(love.mouse.isCursorSupported) then
			var_0_6(love.mouse.setCursor)
		end
	end

	if love.joystick then
		for iter_9_0, iter_9_1 in ipairs(var_0_6(love.joystick.getJoysticks) or {}) do
			var_0_6(iter_9_1.setVibration, iter_9_1)
		end
	end

	if love.audio then
		var_0_6(love.audio.stop)
	end
end

function var_0_0.handler(arg_10_0)
	arg_10_0 = tostring(arg_10_0)

	local var_10_0 = var_0_9(debug.traceback("", 2))

	print("Error: " .. arg_10_0 .. "\n" .. var_10_0)

	local var_10_1 = var_0_11(arg_10_0, var_10_0)
	local var_10_2 = var_0_12(var_10_1)

	if not love.window or not love.graphics or not love.event then
		return
	end

	if not love.graphics.isCreated() or not love.window.isOpen() then
		local var_10_3, var_10_4 = pcall(love.window.setMode, 800, 600)

		if not var_10_3 or not var_10_4 then
			return
		end
	end

	var_0_13()
	love.graphics.reset()
	love.graphics.origin()

	local var_10_5 = var_0_7("resources")
	local var_10_6 = var_10_5 and var_10_5.fonts or nil
	local var_10_7 = var_10_6 and var_10_6.big or love.graphics.newFont(30)
	local var_10_8 = var_10_6 and var_10_6.body or love.graphics.newFont(16)
	local var_10_9 = love.graphics.newFont(12)
	local var_10_10 = (var_10_2 and "A crash report was saved to:\n" .. var_10_2 .. "\n\n" or "The crash report couldn't be saved. Press COPY and send it to us.\n\n") .. "Please send it to us on Discord so we can fix this:  " .. var_0_3
	local var_10_11 = var_0_8(var_10_10)
	local var_10_12 = var_0_8("Error: " .. arg_10_0 .. "\n\n" .. var_10_0)
	local var_10_13 = 0

	local function var_10_14()
		if love.system and pcall(love.system.setClipboardText, var_10_1) then
			var_10_13 = (love.timer and love.timer.getTime() or 0) + 2
		end
	end

	local function var_10_15()
		if love.system then
			var_0_6(love.system.openURL, var_0_2)
		end
	end

	local function var_10_16()
		local var_13_0 = var_0_7("steam")

		if var_13_0 and var_13_0.shutdown then
			var_0_6(var_13_0.shutdown)
		end

		return 1
	end

	local function var_10_17()
		if not love.graphics.isActive() then
			return
		end

		local var_14_0, var_14_1 = love.graphics.getDimensions()
		local var_14_2 = 60
		local var_14_3 = var_14_0 - 120
		local var_14_4 = 50

		love.graphics.clear(0.07, 0.1, 0.14)
		love.graphics.setFont(var_10_7)
		love.graphics.setColor(1, 0.86, 0.4)
		love.graphics.printf("SARDOINKY CRASHED", var_14_2, var_14_4, var_14_3)

		local var_14_5 = var_14_4 + var_10_7:getHeight() + 18

		love.graphics.setFont(var_10_8)
		love.graphics.setColor(0.92, 0.92, 0.92)
		love.graphics.printf(var_10_11, var_14_2, var_14_5, var_14_3)

		local var_14_6, var_14_7 = var_10_8:getWrap(var_10_11, var_14_3)
		local var_14_8 = var_14_5 + #var_14_7 * var_10_8:getHeight() + 18
		local var_14_9 = love.timer and love.timer.getTime() or 0

		love.graphics.setColor(1, 0.86, 0.4)
		love.graphics.printf(var_14_9 < var_10_13 and "COPIED TO CLIPBOARD" or var_0_5, var_14_2, var_14_8, var_14_3)

		local var_14_10 = var_14_8 + var_10_8:getHeight() + 24

		love.graphics.setColor(1, 1, 1, 0.15)
		love.graphics.rectangle("fill", var_14_2, var_14_10, var_14_3, 1)

		local var_14_11 = var_14_10 + 16

		love.graphics.setScissor(var_14_2, var_14_11, var_14_3, math.max(0, var_14_1 - var_14_11 - 30))
		love.graphics.setFont(var_10_9)
		love.graphics.setColor(0.7, 0.74, 0.8)
		love.graphics.printf(var_10_12, var_14_2, var_14_11, var_14_3)
		love.graphics.setScissor()
		love.graphics.present()
	end

	return function()
		love.event.pump()

		for iter_15_0, iter_15_1, iter_15_2 in love.event.poll() do
			if iter_15_0 == "quit" then
				return var_10_16()
			elseif iter_15_0 == "keypressed" then
				if iter_15_1 == "escape" then
					return var_10_16()
				end

				if iter_15_1 == "c" and love.keyboard.isDown("lctrl", "rctrl") then
					var_10_14()
				end

				if iter_15_1 == "d" then
					var_10_15()
				end
			elseif iter_15_0 == "gamepadpressed" then
				if iter_15_2 == "b" or iter_15_2 == "start" or iter_15_2 == "back" then
					return var_10_16()
				end

				if iter_15_2 == "x" then
					var_10_14()
				end

				if iter_15_2 == "y" then
					var_10_15()
				end
			end
		end

		var_10_17()

		if love.timer then
			love.timer.sleep(0.1)
		end
	end
end

return var_0_0
