local var_0_0 = require("resources")
local var_0_1 = require("viewport")
local var_0_2 = require("prefs")
local var_0_3 = require("fish")
local var_0_4 = {}
local var_0_5 = 2800
local var_0_6 = 1250
local var_0_7 = 2250
local var_0_8 = 300
local var_0_9 = 1050
local var_0_10 = 250
local var_0_11 = 10
local var_0_12 = 24
local var_0_13 = 0.32
local var_0_14 = 0.35
local var_0_15 = 0.4
local var_0_16 = 0.12
local var_0_17 = love.math.newRandomGenerator(os.time())
local var_0_18 = {}
local var_0_19
local var_0_20
local var_0_21

local function var_0_22(arg_1_0, arg_1_1)
	return arg_1_0 + var_0_17:random() * (arg_1_1 - arg_1_0)
end

local function var_0_23()
	if not var_0_19 then
		var_0_19 = {}

		for iter_2_0, iter_2_1 in ipairs(var_0_0.sounds.tentacleSlimes or {}) do
			var_0_19[iter_2_0] = iter_2_1:clone()
		end
	end

	return var_0_19
end

local function var_0_24(arg_3_0)
	local var_3_0 = var_0_17:random(#arg_3_0)

	if var_3_0 == var_0_20 and #arg_3_0 > 1 then
		var_3_0 = var_3_0 % #arg_3_0 + 1
	end

	var_0_20 = var_3_0

	return arg_3_0[var_3_0]
end

local function var_0_25()
	local var_4_0 = var_0_23()

	if #var_4_0 == 0 then
		return
	end

	local var_4_1 = var_0_24(var_4_0)

	var_0_0.playSfx(var_4_1, 0.15, var_0_14)

	var_0_21 = {
		time = 0,
		source = var_4_1
	}
end

local function var_0_26(arg_5_0)
	if not var_0_21 then
		return
	end

	var_0_21.time = var_0_21.time + arg_5_0

	if var_0_21.time < var_0_15 then
		return
	end

	local var_5_0 = 1 - (var_0_21.time - var_0_15) / var_0_16

	if var_5_0 <= 0 then
		var_0_21.source:stop()

		var_0_21 = nil

		return
	end

	local var_5_1 = var_0_2.get("sfxVolume") or 1

	var_0_21.source:setVolume(var_5_1 * var_0_14 * var_5_0)
end

local function var_0_27(arg_6_0, arg_6_1, arg_6_2)
	local var_6_0, var_6_1 = var_0_1.dims()
	local var_6_2 = {
		img = arg_6_0,
		scale = arg_6_1,
		x = var_0_22(var_6_0 + 40, var_6_0 + 100),
		y = var_0_22(var_6_1 + 20, var_6_1 + 80),
		vx = -var_0_22(var_0_8, var_0_9),
		vy = -var_0_22(var_0_6, var_0_7),
		angle = var_0_22(0, math.pi * 2),
		spin = -var_0_22(6, 14)
	}

	if arg_6_2 then
		var_6_2.x, var_6_2.vx, var_6_2.spin = var_6_0 - var_6_2.x, -var_6_2.vx, -var_6_2.spin
	end

	return var_6_2
end

local function var_0_28()
	return var_0_10 / var_0_0.images.sardine:getWidth()
end

local function var_0_29(arg_8_0, arg_8_1)
	local var_8_0 = var_0_0.images.sardine

	return var_0_28() * (var_8_0:getHeight() / arg_8_1:getHeight()) * (arg_8_0.size or 1) / var_0_3.byId.sardine.size
end

local function var_0_30(arg_9_0, arg_9_1)
	arg_9_0.vy = arg_9_0.vy + var_0_5 * arg_9_1
	arg_9_0.x = arg_9_0.x + arg_9_0.vx * arg_9_1
	arg_9_0.y = arg_9_0.y + arg_9_0.vy * arg_9_1
	arg_9_0.angle = arg_9_0.angle + arg_9_0.spin * arg_9_1
end

local function var_0_31(arg_10_0, arg_10_1)
	return arg_10_0.vy > 0 and arg_10_0.y > arg_10_1 + 200
end

local function var_0_32(arg_11_0, arg_11_1, arg_11_2)
	local var_11_0, var_11_1 = arg_11_0.img:getDimensions()

	love.graphics.draw(arg_11_0.img, arg_11_0.x + arg_11_1, arg_11_0.y + arg_11_2, arg_11_0.angle, arg_11_0.scale, arg_11_0.scale, var_11_0 / 2, var_11_1 / 2)
end

local function var_0_33()
	love.graphics.setShader(var_0_3.outlineShader())
	love.graphics.setColor(0, 0, 0, var_0_13)

	for iter_12_0, iter_12_1 in ipairs(var_0_18) do
		var_0_32(iter_12_1, var_0_11, var_0_12)
	end

	love.graphics.setShader()
	love.graphics.setColor(1, 1, 1, 1)

	for iter_12_2, iter_12_3 in ipairs(var_0_18) do
		var_0_32(iter_12_3, 0, 0)
	end
end

local function var_0_34()
	love.graphics.origin()
	love.graphics.setShader()
	love.graphics.setBlendMode("alpha")
	love.graphics.setColorMask()
	love.graphics.setStencilTest()
end

function var_0_4.keypressed(arg_14_0)
	if arg_14_0 ~= "f" or not var_0_0.images.sardine then
		return
	end

	table.insert(var_0_18, var_0_27(var_0_0.images.sardine, var_0_28()))
	var_0_25()
end

function var_0_4.throw(arg_15_0)
	local var_15_0 = var_0_3.spriteForId(arg_15_0.id)

	if not var_15_0 or not var_0_0.images.sardine then
		return
	end

	table.insert(var_0_18, var_0_27(var_15_0, var_0_29(arg_15_0, var_15_0), var_0_17:random() < 0.5))
	var_0_25()
end

function var_0_4.update(arg_16_0)
	local var_16_0, var_16_1 = var_0_1.dims()

	for iter_16_0 = #var_0_18, 1, -1 do
		local var_16_2 = var_0_18[iter_16_0]

		var_0_30(var_16_2, arg_16_0)

		if var_0_31(var_16_2, var_16_1) then
			table.remove(var_0_18, iter_16_0)
		end
	end

	var_0_26(arg_16_0)
end

function var_0_4.draw()
	if #var_0_18 == 0 then
		return
	end

	love.graphics.push("all")
	var_0_34()
	var_0_1.apply()
	var_0_33()
	var_0_1.unapply()
	love.graphics.pop()
end

return var_0_4
