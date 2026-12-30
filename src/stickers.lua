local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("decal")
local var_0_3 = {}
local var_0_4

local function var_0_5()
	if not var_0_4 then
		var_0_4 = love.graphics.newShader("assets/shaders/outline.glsl")
	end

	return var_0_4
end

local var_0_6

local function var_0_7()
	if not var_0_6 then
		var_0_6 = love.graphics.newShader("assets/shaders/sticker.glsl")
	end

	return var_0_6
end

local var_0_8

local function var_0_9()
	if not var_0_8 then
		var_0_8 = love.graphics.newShader("assets/shaders/sticker_chrome.glsl")
	end

	return var_0_8
end

var_0_3.shaderWarmers = {
	var_0_5,
	var_0_7,
	var_0_9
}

local var_0_10

local function var_0_11()
	if not var_0_10 then
		var_0_10 = love.graphics.newImage(love.image.newImageData(1, 1))
	end

	return var_0_10
end

local var_0_12 = 4
local var_0_13 = {}

for iter_0_0 = 0, 15 do
	local var_0_14 = iter_0_0 * math.pi * 2 / 16

	var_0_13[iter_0_0 + 1] = {
		math.cos(var_0_14) * var_0_12,
		math.sin(var_0_14) * var_0_12
	}
end

function var_0_3.slots()
	return require("upgrades").stickerSlots()
end

local var_0_15 = 3

var_0_3.stickers = {
	{
		name = "STAR",
		id = "star",
		share = 0.1,
		weight = 6,
		bg = {
			0.96,
			0.92,
			0.3
		},
		fg = {
			0.2,
			0.16,
			0.04
		}
	},
	{
		name = "MUSHROOM",
		id = "mushroom",
		share = 0.15,
		weight = 4,
		bg = {
			0.93,
			0.32,
			0.38
		},
		fg = {
			0.96,
			0.92,
			0.84
		}
	},
	{
		name = "SMILEY",
		id = "smiley",
		share = 0.2,
		weight = 3,
		bg = {
			0.3,
			0.74,
			0.42
		},
		fg = {
			0.06,
			0.12,
			0.04
		}
	},
	{
		name = "DAISY",
		id = "daisy",
		share = 0.3,
		weight = 2,
		bg = {
			0.98,
			0.96,
			0.9
		},
		fg = {
			0.96,
			0.74,
			0.16
		}
	},
	{
		name = "A+",
		id = "a_plus",
		share = 0.4,
		weight = 1,
		bg = {
			0.96,
			0.96,
			0.96
		},
		fg = {
			0.86,
			0.16,
			0.24
		}
	},
	{
		name = "FISH",
		id = "fish",
		share = 0.1,
		weight = 5,
		bg = {
			0.4,
			0.72,
			0.92
		},
		fg = {
			0.06,
			0.16,
			0.26
		}
	},
	{
		name = "ZORP",
		id = "zorp",
		share = 1.5,
		chrome = true,
		weight = 0.2,
		bg = {
			0.58,
			0.8,
			0.72
		},
		fg = {
			0.1,
			0.22,
			0.18
		}
	},
	{
		name = "SUN",
		id = "sun",
		share = 0.2,
		weight = 3,
		bg = {
			1,
			0.8,
			0.2
		},
		fg = {
			0.4,
			0.24,
			0.02
		}
	},
	{
		name = "CLOUD",
		id = "cloud",
		share = 0.25,
		weight = 2,
		bg = {
			0.97,
			0.97,
			1
		},
		fg = {
			0.3,
			0.34,
			0.5
		}
	},
	{
		name = "SPARKLE",
		id = "sparkle",
		share = 0.35,
		weight = 1,
		bg = {
			0.84,
			0.66,
			1
		},
		fg = {
			0.26,
			0.12,
			0.42
		}
	},
	{
		name = "HEART",
		id = "heart",
		pack = true,
		packShare = 0.2,
		share = 0.3,
		bg = {
			0.88,
			0.18,
			0.26
		},
		fg = {
			1,
			0.92,
			0.92
		}
	},
	{
		name = "MUSTACHE",
		id = "mustache",
		pack = true,
		packShare = 0.12,
		share = 0.45,
		bg = {
			0.8,
			0.54,
			0.33
		},
		fg = {
			0.31,
			0.21,
			0.17
		}
	},
	{
		name = "PICKLE",
		id = "pickle",
		pack = true,
		packShare = 0.1,
		share = 0.6,
		bg = {
			0.47,
			0.82,
			0.52
		},
		fg = {
			0.1,
			0.28,
			0.14
		}
	},
	{
		name = "MOON",
		id = "moon",
		pack = true,
		packShare = 0.06,
		share = 0.8,
		bg = {
			0.8,
			0.82,
			0.98
		},
		fg = {
			0.16,
			0.18,
			0.4
		}
	},
	{
		name = "CROWN",
		id = "crown",
		pack = true,
		packShare = 0.05,
		share = 1,
		bg = {
			0.98,
			0.78,
			0.22
		},
		fg = {
			0.4,
			0.24,
			0.04
		}
	}
}

local var_0_16 = {}

var_0_3.PACK = {}

for iter_0_1, iter_0_2 in ipairs(var_0_3.stickers) do
	local var_0_17 = iter_0_2.pack and var_0_3.PACK or var_0_16

	var_0_17[#var_0_17 + 1] = iter_0_2
end

var_0_3.byId = {}

for iter_0_3, iter_0_4 in ipairs(var_0_3.stickers) do
	var_0_3.byId[iter_0_4.id] = iter_0_4
end

require("i18n").bindList(var_0_3.stickers, "sticker", {
	"name"
})

function var_0_3.unlocked()
	return require("upgrades").stickerBaseChance() > 0
end

function var_0_3.caseChance(arg_7_0)
	local var_7_0 = require("upgrades")

	return math.max(arg_7_0 and arg_7_0.stickerChance or 0, var_7_0.stickerBaseChance()) * var_7_0.stickerChanceMult()
end

function var_0_3.casePool(arg_8_0)
	local var_8_0 = arg_8_0 and arg_8_0.stickerPool or var_0_16

	if not require("upgrades").hasStickerPack() then
		return var_8_0
	end

	local var_8_1 = 0

	for iter_8_0, iter_8_1 in ipairs(var_8_0) do
		var_8_1 = var_8_1 + (iter_8_1.weight or 1)
	end

	local var_8_2 = {}

	for iter_8_2, iter_8_3 in ipairs(var_8_0) do
		var_8_2[iter_8_2] = iter_8_3
	end

	for iter_8_4, iter_8_5 in ipairs(var_0_3.PACK) do
		var_8_2[#var_8_2 + 1] = {
			id = iter_8_5.id,
			weight = iter_8_5.packShare * var_8_1
		}
	end

	return var_8_2
end

function var_0_3.idOf(arg_9_0)
	if not arg_9_0 then
		return nil
	end

	if var_0_3.byId[arg_9_0] then
		return arg_9_0
	end

	return require("legacyids").sticker[arg_9_0]
end

function var_0_3.worth(arg_10_0, arg_10_1)
	local var_10_0 = (arg_10_0 and arg_10_0.share or 0) * require("upgrades").stickerPayMult()

	return var_0_0.roundValue(var_10_0 * (arg_10_1 or 0))
end

local var_0_18 = {
	a_plus = "aplus",
	smiley = "green_smiley"
}

function var_0_3.init()
	local var_11_0 = var_0_1.images.stickers

	if var_11_0 then
		var_0_3.byId.star.image = var_11_0.star
		var_0_3.byId.smiley.image = var_11_0.smiley
		var_0_3.byId.a_plus.image = var_11_0.aplus
	end

	for iter_11_0, iter_11_1 in ipairs(var_0_3.stickers) do
		if not iter_11_1.image then
			local var_11_1 = "assets/sprites/stickers/" .. (var_0_18[iter_11_1.id] or iter_11_1.id) .. "_sticker.png"

			if love.filesystem.getInfo(var_11_1) then
				iter_11_1.image = love.graphics.newImage(var_11_1)
			end
		end
	end
end

function var_0_3.roll(arg_12_0, arg_12_1, arg_12_2)
	local var_12_0 = {}
	local var_12_1 = {}

	if not arg_12_1 or not arg_12_0 or arg_12_0 <= 0 or not var_0_3.unlocked() then
		return var_12_0
	end

	for iter_12_0 = 1, arg_12_2 or var_0_15 do
		if arg_12_0 > love.math.random() then
			local var_12_2 = var_0_0.weightedPick(arg_12_1)
			local var_12_3 = var_12_2 and var_0_3.byId[var_12_2.id]

			if var_12_3 and not var_12_1[var_12_3.id] then
				var_12_1[var_12_3.id] = true

				table.insert(var_12_0, var_12_3)
			end
		end
	end

	return var_12_0
end

local var_0_19 = {
	0,
	0
}

local function var_0_20(arg_13_0, arg_13_1, arg_13_2, arg_13_3, arg_13_4, arg_13_5, arg_13_6, arg_13_7)
	love.graphics.push()
	love.graphics.translate(arg_13_1, arg_13_2)
	love.graphics.rotate(arg_13_4)

	if arg_13_0.image then
		local var_13_0 = arg_13_0.image:getWidth()
		local var_13_1 = arg_13_0.image:getHeight()
		local var_13_2 = arg_13_3 * 2 / math.max(var_13_0, var_13_1)

		love.graphics.setShader(var_0_5())

		if arg_13_5 then
			var_0_0.setColor(arg_13_5, arg_13_5[4] or 1)
		else
			love.graphics.setColor(1, 1, 1, 1)
		end

		if not arg_13_6 then
			for iter_13_0, iter_13_1 in ipairs(var_0_13) do
				love.graphics.draw(arg_13_0.image, iter_13_1[1], iter_13_1[2], 0, var_13_2, var_13_2, var_13_0 / 2, var_13_1 / 2)
			end
		end

		if not arg_13_5 then
			if arg_13_0.chrome and arg_13_7 ~= false then
				local var_13_3 = var_0_9()
				local var_13_4, var_13_5 = love.graphics.getDimensions()
				local var_13_6, var_13_7 = love.mouse.getPosition()

				var_0_19[1], var_0_19[2] = (var_13_6 / var_13_4 - 0.5) * 2, (var_13_7 / var_13_5 - 0.5) * 2

				var_13_3:send("view", var_0_19)
				var_13_3:send("time", love.timer.getTime() % 3600)
				var_13_3:send("foilPattern", var_0_1.images.cashPattern)
				love.graphics.setShader(var_13_3)
			else
				love.graphics.setShader()
			end
		end

		if arg_13_5 then
			var_0_0.setColor(arg_13_5, arg_13_5[4] or 1)
		else
			love.graphics.setColor(1, 1, 1, 1)
		end

		love.graphics.draw(arg_13_0.image, 0, 0, 0, var_13_2, var_13_2, var_13_0 / 2, var_13_1 / 2)
		love.graphics.setShader()
	end

	love.graphics.pop()
end

var_0_3.drawBadge = var_0_20

local var_0_21 = {
	1,
	1,
	1,
	1
}
local var_0_22 = {
	0,
	0,
	0,
	1
}

local function var_0_23(arg_14_0, arg_14_1, arg_14_2, arg_14_3)
	local var_14_0, var_14_1, var_14_2 = var_0_2.beginBake(arg_14_1, arg_14_0.stickerCanvas, false)

	arg_14_0.stickerCanvas = var_14_0

	local var_14_3 = love.math.newRandomGenerator((arg_14_0.seed or 0) * 53 + 11)
	local var_14_4 = #arg_14_0.stickers
	local var_14_5 = 0.16 * math.min(var_14_2, 160)
	local var_14_6 = var_0_1.spriteBounds[arg_14_1]
	local var_14_7 = var_14_6 and var_14_6.x or 0
	local var_14_8 = var_14_6 and var_14_6.w or var_14_1
	local var_14_9 = var_14_7 + var_14_8 * 0.3
	local var_14_10 = var_14_7 + var_14_8 * 0.7
	local var_14_11 = var_14_6 and var_14_6.y + var_14_6.h / 2 or var_14_2 * 0.5
	local var_14_12 = var_14_4 > 3

	if var_14_12 then
		var_14_5 = var_14_5 * 0.82
		var_14_9, var_14_10 = var_14_7 + var_14_8 * 0.22, var_14_7 + var_14_8 * 0.78
	end

	local var_14_13 = {
		var_14_1,
		var_14_2,
		0,
		0
	}
	local var_14_14 = var_14_5 * 1.45 + 4
	local var_14_15 = {}
	local var_14_16 = false
	local var_14_17 = arg_14_0.stickerHidden

	for iter_14_0, iter_14_1 in ipairs(arg_14_0.stickers) do
		local var_14_18 = var_14_4 == 1 and 0.5 or (iter_14_0 - 1) / (var_14_4 - 1)
		local var_14_19 = (var_14_3:random() * 2 - 1) * var_14_8 * 0.04
		local var_14_20 = (var_14_3:random() * 2 - 1) * var_14_5 * 0.19
		local var_14_21 = var_14_9 + var_14_18 * (var_14_10 - var_14_9) + var_14_19
		local var_14_22 = var_14_11 + var_14_20 + (var_14_12 and (iter_14_0 % 2 == 0 and 1 or -1) * var_14_5 * 0.55 or 0)
		local var_14_23 = -arg_14_2 + (var_14_3:random() * 2 - 1) * 0.3
		local var_14_24 = not var_14_17 or not var_14_17[iter_14_0]

		love.graphics.push()

		if (arg_14_3 or 1) < 0 then
			love.graphics.translate(var_14_21, var_14_22)
			love.graphics.scale(1, -1)
			love.graphics.translate(-var_14_21, -var_14_22)
		end

		if var_14_24 then
			var_0_20(iter_14_1, var_14_21, var_14_22, var_14_5, var_14_23, nil, false, false)
		end

		love.graphics.pop()

		var_14_13[1], var_14_13[2] = math.min(var_14_13[1], var_14_21 - var_14_14), math.min(var_14_13[2], var_14_22 - var_14_14)
		var_14_13[3], var_14_13[4] = math.max(var_14_13[3], var_14_21 + var_14_14), math.max(var_14_13[4], var_14_22 + var_14_14)
		var_14_15[iter_14_0] = {
			var_14_21,
			var_14_22,
			var_14_23
		}
		var_14_16 = var_14_16 or var_14_24 and iter_14_1.chrome
	end

	arg_14_0.stickerSpan = var_14_13

	var_0_2.endBake()

	if not var_14_16 then
		if arg_14_0.stickerChrome then
			arg_14_0.stickerChrome:release()
		end

		arg_14_0.stickerChrome = nil

		return
	end

	arg_14_0.stickerChrome = var_0_2.beginBake(arg_14_1, arg_14_0.stickerChrome, false)

	for iter_14_2, iter_14_3 in ipairs(arg_14_0.stickers) do
		local var_14_25 = var_14_15[iter_14_2]

		love.graphics.push()

		if (arg_14_3 or 1) < 0 then
			love.graphics.translate(var_14_25[1], var_14_25[2])
			love.graphics.scale(1, -1)
			love.graphics.translate(-var_14_25[1], -var_14_25[2])
		end

		if not var_14_17 or not var_14_17[iter_14_2] then
			var_0_20(iter_14_3, var_14_25[1], var_14_25[2], var_14_5, var_14_25[3], iter_14_3.chrome and var_0_21 or var_0_22, iter_14_3.chrome)
		end

		love.graphics.pop()
	end

	var_0_2.endBake()
end

local var_0_24 = {
	0.5,
	0.5
}
local var_0_25 = {
	0,
	0
}

function var_0_3.drawOverlay(arg_15_0, arg_15_1, arg_15_2, arg_15_3, arg_15_4, arg_15_5, arg_15_6)
	if not arg_15_0.stickers or #arg_15_0.stickers == 0 then
		return
	end

	local var_15_0 = var_0_2.contentFlip(arg_15_0)

	if not arg_15_0.stickerCanvas or arg_15_0.stickerFlip ~= var_15_0 then
		var_0_23(arg_15_0, arg_15_1, arg_15_2, var_15_0)

		arg_15_0.stickerFlip = var_15_0
	end

	local var_15_1 = var_0_7()

	var_15_1:send("time", love.timer.getTime() % 3600)

	var_0_24[1], var_0_24[2] = arg_15_0.tiltPointerX or 0.5, arg_15_0.tiltPointerY or 0.5
	var_0_25[1], var_0_25[2] = arg_15_0.stickerCanvas:getWidth(), arg_15_0.stickerCanvas:getHeight()

	var_15_1:send("pointer", var_0_24)
	var_15_1:send("hoverT", arg_15_0.tiltT or 0)
	var_15_1:send("canvasSize", var_0_25)
	var_15_1:send("chromeMask", arg_15_0.stickerChrome or var_0_11())
	var_15_1:send("foilPattern", var_0_1.images.cashPattern)
	love.graphics.setShader(var_15_1)
	var_0_2.drawCanvas(arg_15_0.stickerCanvas, arg_15_1, arg_15_3, arg_15_4, arg_15_5, arg_15_6, arg_15_0, arg_15_0.stickerSpan)
	love.graphics.setShader()
end

return var_0_3
