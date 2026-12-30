local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("resources")
local var_0_3 = require("button")
local var_0_4 = require("stickers")
local var_0_5 = require("fishlevels")
local var_0_6 = require("i18n").t
local var_0_7 = {}
local var_0_8 = {
	0,
	0,
	0
}
local var_0_9 = {}
local var_0_10

local function var_0_11(arg_1_0)
	return var_0_5.stickerCount(arg_1_0.id) > 0
end

local function var_0_12(arg_2_0)
	var_0_9[arg_2_0] = var_0_9[arg_2_0] or var_0_3.newSpring()

	return var_0_9[arg_2_0]
end

function var_0_7.found()
	local var_3_0 = 0

	for iter_3_0, iter_3_1 in ipairs(var_0_4.stickers) do
		if var_0_11(iter_3_1) then
			var_3_0 = var_3_0 + 1
		end
	end

	return var_3_0, #var_0_4.stickers
end

function var_0_7.update(arg_4_0, arg_4_1, arg_4_2, arg_4_3, arg_4_4)
	var_0_10 = nil

	if arg_4_4 then
		for iter_4_0, iter_4_1 in ipairs(arg_4_3) do
			local var_4_0 = arg_4_1 - iter_4_1.cx
			local var_4_1 = arg_4_2 - iter_4_1.cy

			if var_4_0 * var_4_0 + var_4_1 * var_4_1 <= iter_4_1.r * iter_4_1.r then
				var_0_10 = iter_4_0
			end
		end
	end

	for iter_4_2 = 1, #arg_4_3 do
		var_0_3.updateSpring(var_0_12(iter_4_2), arg_4_0, var_0_10 == iter_4_2)
	end

	return var_0_10 ~= nil
end

function var_0_7.targets(arg_5_0, arg_5_1)
	for iter_5_0, iter_5_1 in ipairs(arg_5_0) do
		table.insert(arg_5_1, {
			id = "sticker_" .. var_0_4.stickers[iter_5_0].id,
			x = iter_5_1.cx,
			y = iter_5_1.cy,
			w = iter_5_1.r * 2,
			h = iter_5_1.r * 2
		})
	end
end

local function var_0_13(arg_6_0, arg_6_1)
	if not arg_6_1 then
		return "???"
	end

	local var_6_0 = math.floor((arg_6_0.share or 0) * require("upgrades").stickerPayMult() * 100 + 0.5)

	return arg_6_0.name .. "  " .. var_0_6("catalog.sticker_share", var_6_0) .. "  " .. var_0_6("catalog.sticker_count", var_0_5.stickerCount(arg_6_0.id))
end

local function var_0_14(arg_7_0, arg_7_1, arg_7_2, arg_7_3, arg_7_4)
	local var_7_0 = var_0_9[arg_7_0].hoverT

	if var_7_0 <= 0.02 then
		return
	end

	local var_7_1 = var_0_2.fonts.tiny
	local var_7_2 = var_0_13(arg_7_1, arg_7_3)

	love.graphics.setFont(var_7_1)

	local var_7_3 = var_7_1:getWidth(var_7_2) + 16
	local var_7_4 = var_7_1:getHeight() + 8
	local var_7_5 = arg_7_2.cx
	local var_7_6 = arg_7_2.cy - arg_7_2.r - 10 - var_7_4 / 2

	if var_7_6 - var_7_4 / 2 < arg_7_4 + 2 then
		var_7_6 = arg_7_2.cy + arg_7_2.r + 10 + var_7_4 / 2
	end

	local var_7_7 = var_0_0.easeOutBack(var_0_0.clamp(var_7_0, 0, 1), 2.2)

	love.graphics.push()
	love.graphics.translate(var_7_5, var_7_6)
	love.graphics.scale(var_7_7, var_7_7)
	love.graphics.translate(-var_7_5, -var_7_6)

	local var_7_8 = var_7_5 - var_7_3 / 2
	local var_7_9 = var_7_6 - var_7_4 / 2

	var_0_0.setColor(var_0_0.INK_FILL, 1)
	love.graphics.rectangle("fill", var_7_8, var_7_9, var_7_3, var_7_4)
	math.randomseed(6300 + arg_7_0)

	if arg_7_3 then
		var_0_0.setColor(arg_7_1.bg, 0.9)
	else
		var_0_0.setInk(0.45)
	end

	love.graphics.setLineWidth(1.6)
	var_0_1.sketchRect(var_7_8, var_7_9, var_7_3, var_7_4, 0.35, 1)
	var_0_0.setInk(arg_7_3 and 0.95 or 0.55)
	love.graphics.printf(var_7_2, var_7_8, var_7_9 + 4, var_7_3, "center")
	love.graphics.pop()
end

local function var_0_15(arg_8_0, arg_8_1, arg_8_2)
	local var_8_0 = var_0_4.stickers[arg_8_0]
	local var_8_1 = var_0_9[arg_8_0].hoverT
	local var_8_2 = var_0_11(var_8_0)
	local var_8_3 = var_8_1 * 6
	local var_8_4 = arg_8_1.rot * (1 - var_8_1 * 0.8)

	if var_8_2 then
		var_0_8[4] = 0.3 * (1 - var_8_1 * 0.25)

		var_0_4.drawBadge(var_8_0, arg_8_1.cx + 2.5, arg_8_1.cy + 4, arg_8_1.r, arg_8_1.rot, var_0_8)
	end

	var_0_4.drawBadge(var_8_0, arg_8_1.cx, arg_8_1.cy - var_8_3, arg_8_1.r, var_8_4, not var_8_2 and arg_8_2 or nil)
end

function var_0_7.draw(arg_9_0, arg_9_1, arg_9_2)
	local var_9_0

	for iter_9_0, iter_9_1 in ipairs(arg_9_0) do
		if var_0_12(iter_9_0).hoverT > 0.02 then
			var_9_0 = var_9_0 or {}

			table.insert(var_9_0, iter_9_0)
		else
			var_0_15(iter_9_0, iter_9_1, arg_9_1)
		end
	end

	for iter_9_2, iter_9_3 in ipairs(var_9_0 or {}) do
		var_0_15(iter_9_3, arg_9_0[iter_9_3], arg_9_1)
	end

	local var_9_1 = var_0_10 and arg_9_0[var_0_10]

	if var_9_1 then
		local var_9_2 = var_0_4.stickers[var_0_10]

		var_0_14(var_0_10, var_9_2, var_9_1, var_0_11(var_9_2), arg_9_2)
	end

	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_7
