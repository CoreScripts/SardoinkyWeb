local var_0_0 = require("resources")
local var_0_1 = require("viewport")
local var_0_2 = {}
local var_0_3 = {
	[var_0_0.images.caseCovers.glowdines] = {
		lid = var_0_0.images.caseFoils.glowdines,
		body = var_0_0.images.caseFoils.glowdinesBody
	}
}
local var_0_4 = 0.55
local var_0_5 = 0.35
local var_0_6 = 0.45
local var_0_7 = 8
local var_0_8 = 2.5
local var_0_9 = 0.5
local var_0_10 = 1.1
local var_0_11

local function var_0_12()
	if var_0_11 == nil then
		local var_1_0, var_1_1 = pcall(love.graphics.newShader, "assets/shaders/lidfoil.glsl")

		var_0_11 = var_1_0 and var_1_1 or false
	end

	return var_0_11 or nil
end

local function var_0_13()
	local var_2_0, var_2_1 = var_0_1.mouse()
	local var_2_2 = var_0_1.scale()
	local var_2_3, var_2_4 = var_0_1.contentRect()

	return love.graphics.inverseTransformPoint(var_2_3 + var_2_0 * var_2_2, var_2_4 + var_2_1 * var_2_2)
end

local function var_0_14(arg_3_0)
	local var_3_0 = arg_3_0.foilSweepAt

	if not var_3_0 then
		return -10
	end

	local var_3_1 = (love.timer.getTime() - var_3_0) / (arg_3_0.foilSweepDur or var_0_6)

	if var_3_1 > 1 then
		arg_3_0.foilSweepAt = nil

		return -10
	end

	local var_3_2 = var_0_4 * (arg_3_0.h / arg_3_0.w)

	return -var_3_2 + var_3_1 * (1 + 2 * var_3_2)
end

local function var_0_15(arg_4_0, arg_4_1, arg_4_2)
	return arg_4_0 < arg_4_1 and math.min(arg_4_1, arg_4_0 + arg_4_2) or math.max(arg_4_1, arg_4_0 - arg_4_2)
end

local function var_0_16(arg_5_0, arg_5_1)
	local var_5_0 = love.timer.getTime()

	if arg_5_0.foilCursorAt ~= var_5_0 then
		local var_5_1 = math.min(0.1, math.max(0, var_5_0 - (arg_5_0.foilCursorAt or var_5_0)))

		arg_5_0.foilCursorAt = var_5_0

		local var_5_2 = arg_5_1 and arg_5_1.onGrip and 0 or 1

		arg_5_0.foilCursor = var_0_15(arg_5_0.foilCursor or var_5_2, var_5_2, var_5_1 * var_0_7)

		local var_5_3 = arg_5_1 and arg_5_1.primed and 1 or 0

		arg_5_0.foilLit = var_0_15(arg_5_0.foilLit or var_5_3, var_5_3, var_5_1 * var_0_8)
	end

	return arg_5_0.foilCursor, arg_5_0.foilLit
end

local function var_0_17(arg_6_0, arg_6_1, arg_6_2, arg_6_3)
	local var_6_0 = var_0_12()

	if not var_6_0 then
		return false
	end

	local var_6_1 = 0
	local var_6_2 = 1

	if arg_6_0 then
		var_6_1, var_6_2 = var_0_16(arg_6_0, arg_6_1)
	end

	local var_6_3, var_6_4 = var_0_13()

	var_6_0:send("cursorK", var_6_1)
	var_6_0:send("lit", var_6_2)
	var_6_0:send("cursor", {
		var_6_3 / arg_6_2,
		var_6_4 / arg_6_3
	})
	var_6_0:send("aspect", arg_6_2 / arg_6_3)
	var_6_0:send("radius", var_0_4)
	var_6_0:send("inner", var_0_5)
	var_6_0:send("time", love.timer.getTime())
	var_6_0:send("sweep", arg_6_0 and var_0_14(arg_6_0) or -10)

	local var_6_5 = love.graphics.getShader()

	love.graphics.setShader(var_6_0)

	return var_6_5
end

local function var_0_18(arg_7_0, arg_7_1, arg_7_2, arg_7_3, arg_7_4)
	local var_7_0 = var_0_17(arg_7_0, arg_7_1, arg_7_3, arg_7_4)

	if var_7_0 == false then
		return
	end

	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(arg_7_2, 0, 0, 0, arg_7_3 / arg_7_2:getWidth(), arg_7_4 / arg_7_2:getHeight())
	love.graphics.setShader(var_7_0)
end

function var_0_2.lidImage(arg_8_0)
	local var_8_0 = var_0_3[arg_8_0]

	return var_8_0 and var_8_0.lid
end

var_0_2.begin = var_0_17

function var_0_2.finish(arg_9_0)
	if arg_9_0 ~= false then
		love.graphics.setShader(arg_9_0)
	end
end

function var_0_2.drawDetached(arg_10_0, arg_10_1, arg_10_2)
	local var_10_0 = var_0_2.lidImage(arg_10_0)

	if not var_10_0 then
		return
	end

	local var_10_1 = var_0_17(nil, nil, arg_10_1, arg_10_2)

	if var_10_1 == false then
		return
	end

	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_10_0, 0, 0, 0, arg_10_1 / var_10_0:getWidth(), arg_10_2 / var_10_0:getHeight(), var_10_0:getWidth() / 2, var_10_0:getHeight() / 2)
	love.graphics.setShader(var_10_1)
end

function var_0_2.hit(arg_11_0, arg_11_1)
	if not arg_11_0 or not var_0_3[arg_11_0.lidImage] then
		return
	end

	local var_11_0 = love.timer.getTime()

	if arg_11_1 then
		arg_11_0.foilSweepAt, arg_11_0.foilSweepDur = var_11_0, math.min(var_0_6, arg_11_1 * var_0_10)

		return
	end

	local var_11_1 = arg_11_0.foilSweepAt

	if var_11_1 and (var_11_0 - var_11_1) / (arg_11_0.foilSweepDur or var_0_6) < var_0_9 then
		return
	end

	arg_11_0.foilSweepAt, arg_11_0.foilSweepDur = var_11_0, var_0_6
end

function var_0_2.overlayFor(arg_12_0, arg_12_1)
	local var_12_0 = arg_12_0 and var_0_3[arg_12_0.lidImage]
	local var_12_1 = var_12_0 and var_12_0.lid

	if not var_12_1 then
		return nil
	end

	return function(arg_13_0, arg_13_1)
		var_0_18(arg_12_0, arg_12_1, var_12_1, arg_13_0, arg_13_1)
	end
end

function var_0_2.drawBody(arg_14_0, arg_14_1)
	local var_14_0 = arg_14_0 and var_0_3[arg_14_0.lidImage]

	if var_14_0 and var_14_0.body then
		var_0_18(arg_14_0, arg_14_1, var_14_0.body, arg_14_0.w, arg_14_0.h)
	end
end

return var_0_2
