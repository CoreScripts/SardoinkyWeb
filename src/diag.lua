local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("input")
local var_0_3 = require("pointer")
local var_0_4 = require("steam")
local var_0_5 = require("net")
local var_0_6 = require("platform")
local var_0_7 = {}
local var_0_8 = {
	y = 14,
	x = 380,
	w = 150,
	h = 26
}
local var_0_9 = false
local var_0_10 = 0

function var_0_7.visible()
	return var_0_9
end

function var_0_7.toggle()
	var_0_9 = not var_0_9
end

function var_0_7.copyLog()
	local var_3_0 = var_0_4.netlogAll()

	if var_3_0 == "" then
		var_3_0 = "(net log empty)"
	end

	love.system.setClipboardText(var_3_0)

	var_0_10 = love.timer.getTime() + 2
end

function var_0_7.keypressed(arg_4_0)
	if arg_4_0 == "f3" then
		var_0_7.toggle()
	end

	if arg_4_0 == "f4" and var_0_9 then
		var_0_7.copyLog()
	end
end

function var_0_7.mousepressed(arg_5_0, arg_5_1, arg_5_2)
	if not var_0_9 or arg_5_2 ~= 1 then
		return false
	end

	local var_5_0 = var_0_8

	if not var_0_0.pointIn(arg_5_0, arg_5_1, var_5_0.x, var_5_0.y, var_5_0.w, var_5_0.h) then
		return false
	end

	var_0_7.copyLog()

	return true
end

function var_0_7.padChord(arg_6_0, arg_6_1)
	if not arg_6_0:isGamepadDown("back") then
		return false
	end

	if arg_6_1 == "y" then
		var_0_7.toggle()

		return true
	end

	if arg_6_1 == "x" and var_0_9 then
		var_0_7.copyLog()

		return true
	end

	return false
end

local function var_0_11(arg_7_0)
	local var_7_0 = love.graphics.getStats()
	local var_7_1 = require("frameloop").stats.gcMs

	table.insert(arg_7_0, string.format("PERF: %d fps  %.1f ms  lua %.1f MB  gc %.2f ms", love.timer.getFPS(), love.timer.getAverageDelta() * 1000, collectgarbage("count") / 1024, var_7_1))
	table.insert(arg_7_0, string.format("GPU: %d draws  %d canvas sw  %d shader sw  tex %.1f MB", var_7_0.drawcalls, var_7_0.canvasswitches, var_7_0.shaderswitches, var_7_0.texturememory / 1048576))
end

local function var_0_12(arg_8_0)
	table.insert(arg_8_0, "INPUT src=" .. var_0_2.source() .. " mode=" .. var_0_2.mode() .. (var_0_3.active() and " [pointer]" or "") .. "  deck-env=" .. tostring(var_0_6.isSteamDeck))
	table.insert(arg_8_0, "LAST PAD EVENT: " .. (var_0_2.lastPadEvent() or "(none yet)"))

	local var_8_0 = love.joystick.getJoysticks()

	table.insert(arg_8_0, "JOYSTICKS: " .. #var_8_0)

	for iter_8_0, iter_8_1 in ipairs(var_8_0) do
		table.insert(arg_8_0, string.format("  %d. %s %s%s", iter_8_0, iter_8_1:getName(), iter_8_1:isGamepad() and "[gamepad]" or "[raw]", var_0_2.gamepad() == iter_8_1 and " *active*" or ""))
	end
end

local function var_0_13(arg_9_0)
	table.insert(arg_9_0, "STEAM: " .. (var_0_4.available and "OK" or "off (" .. tostring(var_0_4.error) .. ")"))
	table.insert(arg_9_0, "STEAM INPUT: ns=" .. tostring(var_0_4.available and var_0_4.lib.Input ~= nil) .. "  devicetype=" .. tostring(var_0_4.inputType()))

	local var_9_0 = var_0_4.glyphPath(0, 1)

	table.insert(arg_9_0, "GLYPH(A): " .. (var_9_0 and "…" .. var_9_0:sub(-48) or "nil (fallback art)"))
end

local function var_0_14()
	local var_10_0 = 0

	for iter_10_0 in pairs(var_0_5.peers) do
		var_10_0 = var_10_0 + 1
	end

	return var_10_0
end

local function var_0_15(arg_11_0)
	table.insert(arg_11_0, string.format("NET: avail=%s active=%s started=%s pending=%s host=%s peers=%d", tostring(var_0_5.available()), tostring(var_0_5.active), tostring(var_0_5.started), tostring(var_0_5.pending), tostring(var_0_5.hosting), var_0_14()))

	if var_0_5.failed then
		table.insert(arg_11_0, "  failed: " .. tostring(var_0_5.failed))
	end

	if var_0_4.netlogTail then
		for iter_11_0, iter_11_1 in ipairs(var_0_4.netlogTail()) do
			table.insert(arg_11_0, "  " .. iter_11_1)
		end
	end
end

local function var_0_16()
	local var_12_0 = var_0_8
	local var_12_1 = love.timer.getTime() < var_0_10

	love.graphics.setColor(0.1, 0.16, 0.12, 0.9)
	love.graphics.rectangle("fill", var_12_0.x, var_12_0.y, var_12_0.w, var_12_0.h, 4, 4)
	love.graphics.setColor(0.6, 1, 0.7, 0.95)
	love.graphics.rectangle("line", var_12_0.x, var_12_0.y, var_12_0.w, var_12_0.h, 4, 4)
	love.graphics.printf(var_12_1 and "COPIED!" or "COPY LOG  (F4 / View+X)", var_12_0.x, var_12_0.y + 7, var_12_0.w, "center")
end

function var_0_7.draw()
	if not var_0_9 then
		return
	end

	local var_13_0 = {}

	var_0_11(var_13_0)
	var_0_12(var_13_0)
	var_0_13(var_13_0)
	var_0_15(var_13_0)
	love.graphics.setFont(var_0_1.fonts.tiny)
	love.graphics.setColor(0.6, 1, 0.7, 0.95)

	for iter_13_0, iter_13_1 in ipairs(var_13_0) do
		love.graphics.print(iter_13_1, 6, 20 + (iter_13_0 - 1) * 13)
	end

	var_0_16()
end

return var_0_7
