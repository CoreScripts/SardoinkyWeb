local var_0_0 = require("platform")
local var_0_1 = {}
local var_0_2 = {
	1.5,
	2,
	3
}
local var_0_3 = 4
local var_0_4 = 5
local var_0_5 = false
local var_0_6 = 2
local var_0_7 = 1
local var_0_8
local var_0_9
local var_0_10
local var_0_11

function var_0_1.keypressed(arg_1_0)
	if not var_0_0.isDev then
		return
	end

	if arg_1_0 == "f5" then
		var_0_5 = not var_0_5
	elseif arg_1_0 == "f6" and var_0_5 then
		var_0_6 = var_0_6 % #var_0_2 + 1
	end
end

local function var_0_12(arg_2_0)
	local var_2_0 = var_0_5 and var_0_2[var_0_6] or 1

	var_0_7 = var_0_7 + (var_2_0 - var_0_7) * math.min(1, var_0_4 * arg_2_0)

	if not var_0_5 and math.abs(var_0_7 - 1) < 0.002 then
		var_0_7 = 1
	end
end

local function var_0_13(arg_3_0)
	local var_3_0, var_3_1 = love.mouse.getPosition()

	if not var_0_8 or var_0_7 == 1 then
		var_0_8, var_0_9 = var_3_0, var_3_1
	else
		local var_3_2 = math.min(1, var_0_3 * arg_3_0)

		var_0_8 = var_0_8 + (var_3_0 - var_0_8) * var_3_2
		var_0_9 = var_0_9 + (var_3_1 - var_0_9) * var_3_2
	end
end

function var_0_1.update(arg_4_0)
	if not var_0_0.isDev then
		return
	end

	var_0_12(arg_4_0)
	var_0_13(arg_4_0)
end

local function var_0_14()
	local var_5_0, var_5_1 = love.graphics.getDimensions()

	if not var_0_10 or var_0_10:getWidth() ~= var_5_0 or var_0_10:getHeight() ~= var_5_1 then
		if var_0_10 then
			var_0_10:release()
		end

		var_0_10 = love.graphics.newCanvas(var_5_0, var_5_1)
		var_0_11 = {
			var_0_10,
			stencil = true
		}
	end

	return var_0_11
end

function var_0_1.draw(arg_6_0)
	if var_0_7 == 1 then
		arg_6_0()

		return
	end

	love.graphics.setCanvas(var_0_14())
	love.graphics.clear(0, 0, 0, 1)
	arg_6_0()
	love.graphics.setCanvas()
	love.graphics.push("all")
	love.graphics.origin()
	love.graphics.setScissor()
	love.graphics.setShader()
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.setBlendMode("alpha", "premultiplied")
	love.graphics.translate(var_0_8, var_0_9)
	love.graphics.scale(var_0_7, var_0_7)
	love.graphics.translate(-var_0_8, -var_0_9)
	love.graphics.draw(var_0_10, 0, 0)
	love.graphics.pop()
end

return var_0_1
