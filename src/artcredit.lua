local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("resources")
local var_0_3 = require("patternfill")
local var_0_4 = require("floatingtext")
local var_0_5 = require("i18n").t
local var_0_6 = {}
local var_0_7 = 14
local var_0_8 = 8
local var_0_9 = 2
local var_0_10 = 0.45
local var_0_11 = 0.4
local var_0_12 = 64
local var_0_13 = 5113
local var_0_14 = {}

local function var_0_15(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	love.graphics.setFont(arg_1_1)
	love.graphics.print(arg_1_0, math.floor(arg_1_2 - arg_1_1:getWidth(arg_1_0) / 2), arg_1_3)
end

function var_0_6.draw(arg_2_0, arg_2_1, arg_2_2, arg_2_3)
	local var_2_0 = arg_2_0 and not arg_2_0.isEmpty and arg_2_0.type and arg_2_0.type.artist

	if not var_2_0 or not arg_2_3 then
		return
	end

	arg_2_3 = arg_2_3 - var_0_10

	if arg_2_3 <= 0 then
		return
	end

	local var_2_1 = var_0_2.fonts
	local var_2_2, var_2_3 = require("viewport").dims()
	local var_2_4 = {}

	if arg_2_0.type.artRole then
		var_2_4[#var_2_4 + 1] = var_0_5("bench.art_role_" .. arg_2_0.type.artRole)
	end

	if arg_2_0.type.artFrom then
		var_2_4[#var_2_4 + 1] = var_0_5("bench.art_from_game", arg_2_0.type.artFrom)
	end

	local var_2_5 = var_2_1.body:getWidth(var_2_0)

	for iter_2_0, iter_2_1 in ipairs(var_2_4) do
		var_2_5 = math.max(var_2_5, var_2_1.small:getWidth(iter_2_1))
	end

	local var_2_6 = var_2_5 + var_0_7 * 2
	local var_2_7 = var_2_1.body:getHeight() + #var_2_4 * (var_0_9 + var_2_1.small:getHeight()) + var_0_8 * 2
	local var_2_8 = math.floor(arg_2_1 - var_2_6 / 2)
	local var_2_9 = math.floor(math.min(arg_2_2, var_2_3 - var_0_12 - var_2_7))
	local var_2_10 = var_0_0.clamp(arg_2_3 / var_0_11, 0, 1)
	local var_2_11 = var_0_0.easeOutBack(var_2_10)
	local var_2_12 = math.min(1, var_2_10 * 1.5)

	love.graphics.push()
	love.graphics.translate(arg_2_1, var_2_9)
	love.graphics.scale(var_2_11, var_2_11)
	love.graphics.translate(-arg_2_1, -var_2_9)
	var_0_0.setColor(var_0_0.INK_FILL, 0.95 * var_2_12)
	love.graphics.rectangle("fill", var_2_8, var_2_9, var_2_6, var_2_7)
	var_0_3.draw(var_0_2.images.cashPattern, var_0_14, "card", var_2_8 + 6, var_2_9 + 6, var_2_6 - 12, var_2_7 - 12, 0.4, nil, true)
	math.randomseed(var_0_13)
	var_0_0.setInk(0.7 * var_2_12)
	love.graphics.setLineWidth(2)
	var_0_1.sketchRect(var_2_8, var_2_9, var_2_6, var_2_7, 0.5, 2)
	love.graphics.setLineWidth(1.6)

	local var_2_13 = var_2_9 + var_0_8

	var_0_4.draw(var_2_0, var_2_1.body, math.floor(arg_2_1 - var_2_1.body:getWidth(var_2_0) / 2), var_2_13 + var_2_1.body:getHeight() / 2, var_0_0.INK, var_2_12, 0.6)

	local var_2_14 = var_2_13 + var_2_1.body:getHeight() + var_0_9

	var_0_0.setInk(0.65 * var_2_12)

	for iter_2_2, iter_2_3 in ipairs(var_2_4) do
		var_0_15(iter_2_3, var_2_1.small, arg_2_1, var_2_14)

		var_2_14 = var_2_14 + var_2_1.small:getHeight() + var_0_9
	end

	love.graphics.pop()
	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_6
