local var_0_0 = require("util")
local var_0_1 = {}
local var_0_2 = 730
local var_0_3 = 320
local var_0_4 = 365
local var_0_5 = 160
local var_0_6 = 126
local var_0_7 = 139.5
local var_0_8 = 0.47
local var_0_9 = 0.605
local var_0_10 = 0.85
local var_0_11 = 164
local var_0_12 = 120
local var_0_13 = 0.45
local var_0_14 = 0.36
local var_0_15 = var_0_5 + 100

var_0_1.W, var_0_1.H, var_0_1.CX, var_0_1.CY = var_0_2, var_0_3, var_0_4, var_0_5
var_0_1.MAX_R, var_0_1.RIM_R, var_0_1.SARDUUN_EYE_Y = var_0_6, var_0_7, var_0_15
var_0_1.LUM_LO, var_0_1.LUM_HI, var_0_1.KEEP_ABOVE = var_0_8, var_0_9, var_0_10

local function var_0_16(arg_1_0)
	return 0.299 * arg_1_0[1] + 0.587 * arg_1_0[2] + 0.114 * arg_1_0[3]
end

local function var_0_17(arg_2_0)
	local var_2_0 = 5381

	for iter_2_0 = 1, #arg_2_0 do
		var_2_0 = (var_2_0 * 33 + arg_2_0:byte(iter_2_0)) % 2147483647
	end

	return var_2_0 % 10007 / 10007
end

function var_0_1.emblemSpecies(arg_3_0)
	local var_3_0
	local var_3_1

	for iter_3_0, iter_3_1 in ipairs(arg_3_0.fishPool or {}) do
		local var_3_2 = iter_3_1.species

		if var_3_2 and (not var_3_1 or var_3_1 < (iter_3_1.weight or 0)) then
			var_3_0, var_3_1 = var_3_2, iter_3_1.weight or 0
		end
	end

	return var_3_0
end

function var_0_1.inks(arg_4_0)
	local var_4_0 = arg_4_0.barColor or {
		0.51,
		0.6,
		0.72
	}
	local var_4_1 = arg_4_0.seamColor or var_4_0
	local var_4_2 = var_0_16(var_4_0)
	local var_4_3 = math.max(0.001, var_0_16(var_4_1))

	if var_4_2 >= 0.45 then
		local var_4_4 = var_0_0.clamp((var_4_2 - var_0_13) / var_4_3, 0.15, 0.75)

		return {
			var_4_1[1] * var_4_4,
			var_4_1[2] * var_4_4,
			var_4_1[3] * var_4_4,
			1
		}, {
			var_4_0[1] + (1 - var_4_0[1]) * 0.5,
			var_4_0[2] + (1 - var_4_0[2]) * 0.5,
			var_4_0[3] + (1 - var_4_0[3]) * 0.5,
			0.75
		}, false
	end

	local var_4_5 = var_0_0.clamp((var_4_2 + var_0_14 - var_4_3) / math.max(0.001, 1 - var_4_3), 0.25, 0.85)

	return {
		var_4_1[1] + (1 - var_4_1[1]) * var_4_5,
		var_4_1[2] + (1 - var_4_1[2]) * var_4_5,
		var_4_1[3] + (1 - var_4_1[3]) * var_4_5,
		1
	}, {
		var_4_0[1] * 0.35,
		var_4_0[2] * 0.35,
		var_4_0[3] * 0.35,
		0.8
	}, true
end

function var_0_1.layout(arg_5_0, arg_5_1, arg_5_2)
	local var_5_0 = {
		x = var_0_4,
		y = var_0_5,
		eyes = arg_5_0.mystery and true or false,
		sarduunEye = arg_5_0.sarduun and true or false
	}
	local var_5_1 = var_0_17(arg_5_0.id or "")

	var_5_0.tilt = (var_5_1 < 0.5 and -1 or 1) * (0.05 + 0.12 * (var_5_1 * 2 % 1))
	var_5_0.ink, var_5_0.relief, var_5_0.dark = var_0_1.inks(arg_5_0)
	var_5_0.rdx, var_5_0.rdy = 1.5, 2.5

	if var_5_0.sarduunEye then
		var_5_0.y = var_0_5 - 12
	end

	arg_5_1, arg_5_2 = math.max(1, arg_5_1 or 1), math.max(1, arg_5_2 or 1)

	local var_5_2 = math.min(var_0_11 / arg_5_1, var_0_12 / arg_5_2)
	local var_5_3 = arg_5_1 * var_5_2 / 2
	local var_5_4 = arg_5_2 * var_5_2 / 2
	local var_5_5 = math.abs(var_5_0.y - var_0_5) + math.sqrt(var_5_3 * var_5_3 + var_5_4 * var_5_4) + 3

	if var_5_5 > var_0_6 then
		var_5_2 = var_5_2 * (var_0_6 - math.abs(var_5_0.y - var_0_5) - 3) / (var_5_5 - math.abs(var_5_0.y - var_0_5) - 3)
	end

	if var_5_0.sarduunEye then
		local var_5_6 = math.abs(math.cos(var_5_0.tilt))
		local var_5_7 = math.abs(math.sin(var_5_0.tilt))
		local var_5_8 = arg_5_1 * var_5_2 / 2 * var_5_7 + arg_5_2 * var_5_2 / 2 * var_5_6 + var_5_0.rdy
		local var_5_9 = var_0_15 - 14 - var_5_0.y

		if var_5_9 < var_5_8 then
			var_5_2 = var_5_2 * var_5_9 / var_5_8
		end
	end

	var_5_0.scale = var_5_2

	return var_5_0
end

local function var_0_18(arg_6_0, arg_6_1)
	love.graphics.setColor(arg_6_0[1], arg_6_0[2], arg_6_0[3], (arg_6_0[4] or 1) * (arg_6_1 or 1))
end

local function var_0_19(arg_7_0, arg_7_1, arg_7_2)
	local var_7_0 = {}

	for iter_7_0 = 0, arg_7_2 do
		local var_7_1 = iter_7_0 / arg_7_2

		var_7_0[#var_7_0 + 1] = -arg_7_0 / 2 + arg_7_0 * var_7_1
		var_7_0[#var_7_0 + 1] = -(arg_7_1 / 2) * math.sin(math.pi * var_7_1)^0.85
	end

	for iter_7_1 = arg_7_2 - 1, 1, -1 do
		local var_7_2 = iter_7_1 / arg_7_2

		var_7_0[#var_7_0 + 1] = -arg_7_0 / 2 + arg_7_0 * var_7_2
		var_7_0[#var_7_0 + 1] = arg_7_1 / 2 * math.sin(math.pi * var_7_2)^0.85
	end

	return var_7_0
end

local function var_0_20(arg_8_0, arg_8_1, arg_8_2, arg_8_3, arg_8_4, arg_8_5)
	love.graphics.setBlendMode("add")

	for iter_8_0 = arg_8_5, 1, -1 do
		local var_8_0 = iter_8_0 / arg_8_5

		love.graphics.setColor(arg_8_3[1], arg_8_3[2], arg_8_3[3], arg_8_4 / arg_8_5 * (1.15 - var_8_0))
		love.graphics.circle("fill", arg_8_0, arg_8_1, arg_8_2 * var_8_0)
	end

	love.graphics.setBlendMode("alpha")
end

local function var_0_21(arg_9_0, arg_9_1, arg_9_2, arg_9_3, arg_9_4, arg_9_5, arg_9_6, arg_9_7, arg_9_8)
	love.graphics.push()
	love.graphics.translate(arg_9_0, arg_9_1)
	love.graphics.rotate(arg_9_4)

	local var_9_0 = var_0_19(arg_9_2, arg_9_3, 14)

	var_0_18(arg_9_5)
	love.graphics.polygon("fill", var_9_0)
	love.graphics.stencil(function()
		love.graphics.polygon("fill", var_9_0)
	end, "replace", 1)
	love.graphics.setStencilTest("equal", 1)
	var_0_18(arg_9_6)
	love.graphics.circle("fill", 0, 0, arg_9_3 * 0.46)
	var_0_18(arg_9_7)
	love.graphics.ellipse("fill", 0, 0, arg_9_3 * 0.09, arg_9_3 * 0.42)
	love.graphics.setStencilTest()
	var_0_18(arg_9_8)
	love.graphics.setLineWidth(1.4)
	love.graphics.polygon("line", var_9_0)
	love.graphics.setColor(1, 1, 1, 0.85)
	love.graphics.circle("fill", arg_9_3 * 0.16, -arg_9_3 * 0.16, arg_9_3 * 0.08)
	love.graphics.pop()
end

local function var_0_22()
	love.graphics.setBlendMode("alpha")

	for iter_11_0 = 10, 1, -1 do
		love.graphics.setColor(0.02, 0.03, 0.08, 0.1)
		love.graphics.circle("fill", var_0_4, var_0_5, 104 * iter_11_0 / 10)
	end

	local var_11_0 = {
		0.8,
		1,
		0.45
	}

	for iter_11_1 = -1, 1, 2 do
		var_0_20(var_0_4 + iter_11_1 * 40, var_0_5 - 4, 44, var_11_0, 0.9, 12)
	end

	for iter_11_2 = -1, 1, 2 do
		var_0_21(var_0_4 + iter_11_2 * 40, var_0_5 - 4, 48, 22, iter_11_2 * 0.2, {
			0.92,
			1,
			0.55,
			1
		}, {
			0.7,
			0.95,
			0.25,
			1
		}, {
			0.03,
			0.04,
			0.1,
			1
		}, {
			0.4,
			0.6,
			0.15,
			0.9
		})
	end
end

local function var_0_23()
	var_0_20(var_0_4, var_0_15, 24, {
		1,
		0.15,
		0.1
	}, 0.55, 8)
	var_0_21(var_0_4, var_0_15, 36, 17, 0, {
		0.86,
		0.1,
		0.1,
		1
	}, {
		0.55,
		0.02,
		0.04,
		1
	}, {
		0.04,
		0,
		0,
		1
	}, {
		0.3,
		0,
		0.02,
		1
	})
end

local function var_0_24(arg_13_0)
	if not arg_13_0 then
		return nil
	end

	local var_13_0 = require("resources")
	local var_13_1, var_13_2 = pcall(require("fish").spriteForId, arg_13_0)
	local var_13_3 = var_13_1 and var_13_2 or nil

	if not var_13_3 or not var_13_3.getWidth then
		return nil
	end

	local var_13_4 = var_13_0.spriteBounds[var_13_3] or {
		y = 0,
		x = 0,
		w = var_13_3:getWidth(),
		h = var_13_3:getHeight()
	}

	return var_13_3, var_13_4
end

local function var_0_25(arg_14_0, arg_14_1, arg_14_2, arg_14_3, arg_14_4)
	local var_14_0 = not arg_14_0.mystery and var_0_1.emblemSpecies(arg_14_0) or nil
	local var_14_1, var_14_2 = var_0_24(var_14_0)
	local var_14_3 = var_0_1.layout(arg_14_0, var_14_2 and var_14_2.w, var_14_2 and var_14_2.h)
	local var_14_4 = arg_14_1:getWidth() / var_0_2

	love.graphics.setCanvas({
		arg_14_1,
		stencil = true
	})
	love.graphics.clear(0, 0, 0, 0)
	love.graphics.origin()
	love.graphics.scale(var_14_4, var_14_4)
	love.graphics.setColor(1, 1, 1, 1)

	local var_14_5 = arg_14_0.seamColor or {
		0.4,
		0.4,
		0.45
	}
	local var_14_6 = arg_14_0.barColor or {
		0.51,
		0.6,
		0.72
	}

	arg_14_2:send("darkColor", {
		var_14_5[1],
		var_14_5[2],
		var_14_5[3]
	})
	arg_14_2:send("lightColor", {
		var_14_6[1],
		var_14_6[2],
		var_14_6[3]
	})
	love.graphics.setShader(arg_14_2)
	love.graphics.setBlendMode("replace", "premultiplied")
	love.graphics.draw(arg_14_4, 0, 0, 0, var_0_2 / arg_14_4:getWidth(), var_0_3 / arg_14_4:getHeight())
	love.graphics.setBlendMode("alpha")
	love.graphics.setShader()

	if var_14_1 and not var_14_3.eyes then
		local var_14_7 = var_14_2.x + var_14_2.w / 2
		local var_14_8 = var_14_2.y + var_14_2.h / 2

		love.graphics.setShader(arg_14_3)
		var_0_18(var_14_3.relief)
		love.graphics.draw(var_14_1, var_14_3.x + var_14_3.rdx, var_14_3.y + var_14_3.rdy, var_14_3.tilt, var_14_3.scale, var_14_3.scale, var_14_7, var_14_8)
		var_0_18(var_14_3.ink)
		love.graphics.draw(var_14_1, var_14_3.x, var_14_3.y, var_14_3.tilt, var_14_3.scale, var_14_3.scale, var_14_7, var_14_8)
		love.graphics.setShader()
	end

	love.graphics.setLineStyle("smooth")

	if var_14_3.eyes then
		var_0_22()
	end

	if var_14_3.sarduunEye then
		var_0_23()
	end

	love.graphics.setCanvas()

	local var_14_9 = arg_14_1:newImageData()
	local var_14_10 = love.graphics.newImage(var_14_9)

	var_14_9:release()

	return var_14_10
end

function var_0_1.init()
	local var_15_0 = require("cases")
	local var_15_1 = require("resources")
	local var_15_2 = var_15_1.images.caseCovers and var_15_1.images.caseCovers.scraps

	if not var_15_2 then
		return
	end

	local var_15_3 = require("platform").isWeb and 0.5 or 1
	local var_15_4, var_15_5, var_15_6 = pcall(function()
		local var_16_0 = love.graphics.newShader("assets/shaders/labelmap.glsl")

		var_16_0:send("lumRange", {
			var_0_8,
			var_0_9
		})
		var_16_0:send("keepAbove", var_0_10)
		var_16_0:send("texSize", {
			var_15_2:getWidth(),
			var_15_2:getHeight()
		})
		var_16_0:send("disc", {
			var_0_4 * var_15_2:getWidth() / var_0_2,
			var_0_5 * var_15_2:getHeight() / var_0_3,
			var_0_7 * var_15_2:getWidth() / var_0_2
		})

		return var_16_0, require("fish").outlineShader()
	end)

	if not var_15_4 then
		print("[canlabel] no labels: " .. tostring(var_15_5))

		return
	end

	local var_15_7 = love.graphics.newCanvas(math.floor(var_0_2 * var_15_3), math.floor(var_0_3 * var_15_3), {
		dpiscale = 1
	})

	love.graphics.push("all")

	local var_15_8 = {}
	local var_15_9 = {}

	for iter_15_0, iter_15_1 in pairs(var_15_0) do
		if type(iter_15_1) == "table" and iter_15_1.placeholderArt and not var_15_9[iter_15_1] then
			var_15_9[iter_15_1] = true

			local var_15_10, var_15_11 = pcall(var_0_25, iter_15_1, var_15_7, var_15_5, var_15_6, var_15_2)

			if var_15_10 then
				iter_15_1.coverImage = var_15_11
			else
				love.graphics.setCanvas()
				love.graphics.setShader()
				love.graphics.setStencilTest()
				love.graphics.setBlendMode("alpha")

				var_15_8[#var_15_8 + 1] = tostring(iter_15_1.id) .. ": " .. tostring(var_15_11)
			end
		end
	end

	love.graphics.pop()
	var_15_7:release()
	var_15_5:release()

	for iter_15_2, iter_15_3 in ipairs(var_15_8) do
		print("[canlabel] bake failed: " .. iter_15_3)
	end
end

return var_0_1
