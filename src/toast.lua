local var_0_0 = require("resources")
local var_0_1 = require("util")
local var_0_2 = require("sketch")
local var_0_3 = require("i18n").t
local var_0_4 = {}
local var_0_5 = 3.2
local var_0_6 = 2.2
local var_0_7 = 0.35
local var_0_8 = 14
local var_0_9 = 62
local var_0_10 = 44
local var_0_11 = 12
local var_0_12 = 12
local var_0_13 = {}
local var_0_14
local var_0_15 = 0
local var_0_16 = 0
local var_0_17

function var_0_4.hold(arg_1_0)
	var_0_17 = arg_1_0 and true or nil
end

local function var_0_18()
	return var_0_17 or require("transition").isActive()
end

function var_0_4.push(arg_3_0)
	if type(arg_3_0) ~= "table" then
		return
	end

	table.insert(var_0_13, {
		title = arg_3_0.title or var_0_3("toast.achievement"),
		sub = arg_3_0.sub or arg_3_0.name or "",
		icon = arg_3_0.icon,
		seed = 7100 + #var_0_13 * 13 + math.floor(love.timer.getTime() * 10) % 997
	})

	while #var_0_13 > var_0_12 do
		table.remove(var_0_13, 1)
	end
end

local function var_0_19()
	var_0_0.playVoice(var_0_0.sounds.revealBeat, 1.2, 0.55)
end

function var_0_4.update(arg_5_0)
	if var_0_18() then
		return
	end

	if not var_0_14 then
		if #var_0_13 == 0 then
			return
		end

		var_0_14 = table.remove(var_0_13, 1)
		var_0_15 = 0
		var_0_16 = #var_0_13 > 0 and var_0_6 or var_0_5

		var_0_19()

		return
	end

	var_0_15 = var_0_15 + (arg_5_0 or 0)

	if var_0_15 >= var_0_16 then
		var_0_14 = nil
	end
end

local function var_0_20()
	if var_0_15 < var_0_7 then
		return var_0_1.easeOutCubic(var_0_15 / var_0_7)
	end

	if var_0_15 > var_0_16 - var_0_7 then
		return var_0_1.easeOutCubic((var_0_16 - var_0_15) / var_0_7)
	end

	return 1
end

local function var_0_21()
	local var_7_0 = var_0_0.images.upgradeIcons

	return var_0_14.icon and var_7_0 and var_7_0[var_0_14.icon]
end

local function var_0_22(arg_8_0, arg_8_1, arg_8_2)
	love.graphics.setColor(0, 0, 0, 0.35)
	love.graphics.rectangle("fill", arg_8_0 + 3, arg_8_1 + 4, arg_8_2, var_0_9)
	var_0_1.setColor(var_0_1.INK_FILL, 0.96)
	love.graphics.rectangle("fill", arg_8_0, arg_8_1, arg_8_2, var_0_9)
	math.randomseed(var_0_14.seed)
	love.graphics.setColor(var_0_1.GOLD[1], var_0_1.GOLD[2], var_0_1.GOLD[3], 0.9)
	love.graphics.setLineWidth(2)
	var_0_2.sketchRect(arg_8_0, arg_8_1, arg_8_2, var_0_9, 0.6, 2)
	love.graphics.setLineWidth(1.6)
end

function var_0_4.draw()
	if not var_0_14 or var_0_18() then
		return
	end

	local var_9_0 = var_0_0.fonts
	local var_9_1 = require("viewport").dims()
	local var_9_2 = var_0_21()
	local var_9_3 = var_0_11 + (var_9_2 and var_0_10 + var_0_11 or 0)
	local var_9_4 = math.max(var_9_0.tiny:getWidth(var_0_14.title), var_9_0.med:getWidth(var_0_14.sub))
	local var_9_5 = math.min(var_9_1 - 40, var_9_3 + var_9_4 + var_0_11 + 6)
	local var_9_6 = math.floor(var_9_1 / 2 - var_9_5 / 2)
	local var_9_7 = math.floor(-var_0_9 - 8 + (var_0_9 + 8 + var_0_8) * var_0_20())

	var_0_22(var_9_6, var_9_7, var_9_5)

	if var_9_2 then
		local var_9_8 = var_0_10 / math.max(var_9_2:getWidth(), var_9_2:getHeight())

		love.graphics.setColor(1, 1, 1, 1)
		love.graphics.draw(var_9_2, var_9_6 + var_0_11, var_9_7 + (var_0_9 - var_0_10) / 2, 0, var_9_8, var_9_8)
	end

	local var_9_9 = var_9_6 + var_9_3
	local var_9_10 = var_9_5 - var_9_3 - var_0_11

	love.graphics.setFont(var_9_0.tiny)
	love.graphics.setColor(var_0_1.GOLD[1], var_0_1.GOLD[2], var_0_1.GOLD[3], 1)
	love.graphics.print(var_0_14.title, var_9_9, var_9_7 + 9)
	love.graphics.setFont(var_9_0.med)
	var_0_1.setInk(1)
	love.graphics.print(var_0_1.fitText(var_9_0.med, var_0_14.sub, var_9_10), var_9_9, var_9_7 + 9 + var_9_0.tiny:getHeight() + 1)
	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_4
