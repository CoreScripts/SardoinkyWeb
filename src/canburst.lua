local var_0_0 = require("resources")
local var_0_1 = {}
local var_0_2 = 60
local var_0_3 = {
	bubbles = {
		JIGGLE = 0.08,
		DRAG = 3,
		MOUTH = 0.18,
		SPREAD = 0.6,
		BURST = 0.7,
		SOUND = 0.9,
		STRETCH = 0.45,
		ALPHA = 0.92,
		SPRING_IN = 0.18,
		image = function()
			return var_0_0.images.bubble
		end,
		sound = function()
			return var_0_0.sounds.bubbles
		end,
		COUNT = {
			34,
			44
		},
		SIZE = {
			10,
			40
		},
		SPEED = {
			380,
			900
		},
		CRUISE = {
			150,
			300
		},
		WOBBLE = {
			3,
			9
		},
		WOB_HZ = {
			1.5,
			3
		}
	},
	brislings = {
		DRAG = 3,
		MOUTH = 0.18,
		SPREAD = 0.5,
		BURST = 0.75,
		SOUND = 0.9,
		WAG = 0.2,
		FACES = "left",
		ALPHA = 1,
		SPRING_IN = 0.14,
		image = function()
			return var_0_0.images.brisling
		end,
		sound = function()
			return var_0_0.sounds.bubbles
		end,
		COUNT = {
			24,
			32
		},
		SIZE = {
			60,
			105
		},
		SPEED = {
			420,
			950
		},
		CRUISE = {
			180,
			320
		},
		WOBBLE = {
			4,
			10
		},
		WOB_HZ = {
			1.5,
			2.5
		},
		WAG_HZ = {
			7,
			11
		}
	},
	bones = {
		LAUNCH = 1.45,
		DRAG = 0.3,
		MOUTH = 0.18,
		SPREAD = 0.4,
		BURST = 0.75,
		SOUND = 1,
		GRAVITY = 2200,
		ALPHA = 1,
		SPRING_IN = 0.1,
		image = function()
			return var_0_0.images.bone
		end,
		sound = function()
			return var_0_0.sounds.pockClick
		end,
		COUNT = {
			22,
			30
		},
		SIZE = {
			20,
			38
		},
		SPEED = {
			500,
			1050
		},
		CRUISE = {
			0,
			0
		},
		WOBBLE = {
			0,
			0
		},
		WOB_HZ = {
			0,
			0
		},
		SPIN = {
			5,
			12
		}
	},
	pickles = {
		LAUNCH = 1.45,
		DRAG = 0.3,
		MOUTH = 0.18,
		SPREAD = 0.4,
		BURST = 0.75,
		SOUND = 1,
		GRAVITY = 2200,
		ALPHA = 1,
		SPRING_IN = 0.1,
		image = function()
			return var_0_0.images.pickle
		end,
		sound = function(arg_8_0)
			return arg_8_0 and arg_8_0.clickSound and var_0_0.sounds[arg_8_0.clickSound] or var_0_0.sounds.honkClick
		end,
		COUNT = {
			18,
			26
		},
		SIZE = {
			48,
			80
		},
		SPEED = {
			500,
			1050
		},
		CRUISE = {
			0,
			0
		},
		WOBBLE = {
			0,
			0
		},
		WOB_HZ = {
			0,
			0
		},
		SPIN = {
			4,
			10
		}
	},
	snow = {
		FADE_TAIL = 0.4,
		DRAG = 3.5,
		MOUTH = 0.18,
		SPREAD = 0.5,
		BURST = 0.7,
		SOUND = 1,
		WITH = "frost",
		ALPHA = 1,
		SPRING_IN = 0.14,
		image = function()
			return var_0_0.images.snowflake
		end,
		sound = function()
			return var_0_0.sounds.frostClick
		end,
		COUNT = {
			14,
			20
		},
		SIZE = {
			12,
			30
		},
		SPEED = {
			340,
			780
		},
		CRUISE = {
			50,
			120
		},
		WOBBLE = {
			6,
			14
		},
		WOB_HZ = {
			0.5,
			1.2
		},
		SPIN = {
			0.6,
			2
		},
		FADE = {
			1.8,
			3
		}
	},
	frost = {
		BURST = 0.85,
		DRAG = 4,
		MOUTH = 0.25,
		SPREAD = 0.25,
		DOT = true,
		FADE_TAIL = 1,
		ALPHA = 0.85,
		SPRING_IN = 0.08,
		COLORS = {
			{
				1,
				1,
				1
			},
			{
				1,
				1,
				1
			},
			{
				0.86,
				0.95,
				1
			}
		},
		COUNT = {
			30,
			40
		},
		SIZE = {
			4,
			12
		},
		SPEED = {
			220,
			640
		},
		CRUISE = {
			20,
			60
		},
		WOBBLE = {
			2,
			6
		},
		WOB_HZ = {
			0.8,
			2
		},
		FADE = {
			0.6,
			1.3
		}
	},
	sardines = {
		DRAG = 0.6,
		CONE = 0.35,
		SOUND_P = 0.6,
		SHADOW = true,
		SOUND = 0.5,
		WAG = 0.25,
		FACES = "left",
		GRAVITY = 2200,
		ALPHA = 1,
		SPRING_IN = 0.12,
		image = function()
			return var_0_0.images.sardine
		end,
		sound = function()
			return var_0_0.sounds.fishPlop
		end,
		SIZE = {
			100,
			140
		},
		SPEED = {
			220,
			480
		},
		CRUISE = {
			0,
			0
		},
		WOBBLE = {
			0,
			0
		},
		WOB_HZ = {
			0,
			0
		},
		WAG_HZ = {
			8,
			12
		}
	}
}

var_0_1.KINDS = var_0_3

local var_0_4 = 8
local var_0_5 = 10
local var_0_6 = 24
local var_0_7 = 0.32
local var_0_8 = {}

local function var_0_9(arg_13_0)
	return arg_13_0[1] + love.math.random() * (arg_13_0[2] - arg_13_0[1])
end

local function var_0_10(arg_14_0, arg_14_1)
	local var_14_0 = love.math.random()
	local var_14_1 = arg_14_0.SIZE[1] + var_14_0 * var_14_0 * (arg_14_0.SIZE[2] - arg_14_0.SIZE[1])
	local var_14_2 = love.math.random() * math.pi * 2

	if arg_14_0.LAUNCH then
		var_14_2 = -math.pi / 2 + (love.math.random() * 2 - 1) * arg_14_0.LAUNCH
	end

	local var_14_3 = math.cos(var_14_2)
	local var_14_4 = math.sin(var_14_2)
	local var_14_5 = 1 - (var_14_1 - arg_14_0.SIZE[1]) / (arg_14_0.SIZE[2] - arg_14_0.SIZE[1])
	local var_14_6 = arg_14_0.SPEED[1] + (arg_14_0.SPEED[2] - arg_14_0.SPEED[1]) * (0.35 + 0.65 * var_14_5) * (0.7 + 0.3 * love.math.random())
	local var_14_7 = love.math.random() * arg_14_1.w * arg_14_0.MOUTH

	return {
		age = 0,
		kind = arg_14_0,
		x = arg_14_1.x + var_14_3 * var_14_7,
		y = arg_14_1.y + var_14_4 * var_14_7,
		vx = var_14_3 * var_14_6,
		vy = var_14_4 * var_14_6,
		cruise = var_0_9(arg_14_0.CRUISE),
		size = var_14_1,
		wob = var_0_9(arg_14_0.WOBBLE),
		hz = var_0_9(arg_14_0.WOB_HZ),
		wagHz = arg_14_0.WAG_HZ and var_0_9(arg_14_0.WAG_HZ) or 0,
		spin = arg_14_0.SPIN and var_0_9(arg_14_0.SPIN) * (love.math.random() < 0.5 and -1 or 1) or 0,
		ang = love.math.random() * math.pi * 2,
		phase = love.math.random() * math.pi * 2,
		delay = love.math.random() < arg_14_0.BURST and 0 or love.math.random() * arg_14_0.SPREAD,
		life = arg_14_0.FADE and var_0_9(arg_14_0.FADE),
		color = arg_14_0.COLORS and arg_14_0.COLORS[love.math.random(#arg_14_0.COLORS)]
	}
end

local function var_0_11(arg_15_0, arg_15_1)
	local var_15_0 = math.min(math.floor(var_0_9(arg_15_0.COUNT) + 0.5), var_0_2 - #var_0_8)

	for iter_15_0 = 1, var_15_0 do
		var_0_8[#var_0_8 + 1] = var_0_10(arg_15_0, arg_15_1)
	end
end

local function var_0_12(arg_16_0)
	for iter_16_0, iter_16_1 in ipairs(arg_16_0.affixPool or {}) do
		if iter_16_1.id == "pickled" then
			return true
		end
	end

	return false
end

function var_0_1.atPop(arg_17_0, arg_17_1)
	if not arg_17_0 or not arg_17_1 then
		return
	end

	local var_17_0 = {}

	if var_0_3[arg_17_0.burst] then
		var_17_0[1] = var_0_3[arg_17_0.burst]
	end

	if var_0_12(arg_17_0) and var_17_0[1] ~= var_0_3.pickles then
		var_17_0[#var_17_0 + 1] = var_0_3.pickles
	end

	for iter_17_0, iter_17_1 in ipairs(var_17_0) do
		if iter_17_0 == 1 then
			local var_17_1 = iter_17_1.sound(arg_17_0)

			if var_17_1 then
				var_0_0.playSfx(var_17_1, 0.08, iter_17_1.SOUND)
			end
		end

		var_0_11(iter_17_1, arg_17_1)

		if iter_17_1.WITH and var_0_3[iter_17_1.WITH] then
			var_0_11(var_0_3[iter_17_1.WITH], arg_17_1)
		end
	end
end

function var_0_1.spit(arg_18_0, arg_18_1, arg_18_2, arg_18_3, arg_18_4)
	local var_18_0 = var_0_3[arg_18_0]

	if not var_18_0 or #var_0_8 >= var_0_2 then
		return
	end

	if love.math.random() < (var_18_0.SOUND_P or 1) then
		local var_18_1 = var_18_0.sound()

		if var_18_1 then
			var_0_0.playSfx(var_18_1, 0.15, var_18_0.SOUND)
		end
	end

	local var_18_2 = math.atan2(arg_18_4, arg_18_3) + (love.math.random() * 2 - 1) * (var_18_0.CONE or 0)
	local var_18_3 = var_0_9(var_18_0.SPEED)

	var_0_8[#var_0_8 + 1] = {
		cruise = 0,
		spin = 0,
		hz = 0,
		wob = 0,
		ang = 0,
		age = 0,
		delay = 0,
		kind = var_18_0,
		x = arg_18_1,
		y = arg_18_2,
		vx = math.cos(var_18_2) * var_18_3,
		vy = math.sin(var_18_2) * var_18_3,
		size = var_0_9(var_18_0.SIZE),
		wagHz = var_18_0.WAG_HZ and var_0_9(var_18_0.WAG_HZ) or 0,
		phase = love.math.random() * math.pi * 2
	}
end

function var_0_1.alive()
	return #var_0_8 > 0
end

function var_0_1.clear()
	var_0_8 = {}
end

function var_0_1.clearKind(arg_21_0)
	local var_21_0 = var_0_3[arg_21_0]

	if not var_21_0 or #var_0_8 == 0 then
		return
	end

	local var_21_1 = var_21_0.WITH and var_0_3[var_21_0.WITH]

	for iter_21_0 = #var_0_8, 1, -1 do
		if var_0_8[iter_21_0].kind == var_21_0 or var_0_8[iter_21_0].kind == var_21_1 then
			table.remove(var_0_8, iter_21_0)
		end
	end
end

local function var_0_13(arg_22_0, arg_22_1)
	if arg_22_0.kind.GRAVITY then
		arg_22_0.vx = arg_22_0.vx * math.exp(-arg_22_0.kind.DRAG * arg_22_1)
		arg_22_0.vy = arg_22_0.vy + arg_22_0.kind.GRAVITY * arg_22_1

		return
	end

	local var_22_0 = 1 - math.exp(-arg_22_0.kind.DRAG * arg_22_1)
	local var_22_1 = math.sqrt(arg_22_0.vx * arg_22_0.vx + arg_22_0.vy * arg_22_0.vy)

	if var_22_1 > 0 then
		local var_22_2 = var_22_1 + (arg_22_0.cruise - var_22_1) * var_22_0

		arg_22_0.vx, arg_22_0.vy = arg_22_0.vx / var_22_1 * var_22_2, arg_22_0.vy / var_22_1 * var_22_2
	end
end

function var_0_1.update(arg_23_0)
	for iter_23_0 = #var_0_8, 1, -1 do
		local var_23_0 = var_0_8[iter_23_0]

		if var_23_0.delay > 0 then
			var_23_0.delay = var_23_0.delay - arg_23_0
		else
			var_23_0.age = var_23_0.age + arg_23_0

			var_0_13(var_23_0, arg_23_0)

			var_23_0.x = var_23_0.x + var_23_0.vx * arg_23_0
			var_23_0.y = var_23_0.y + var_23_0.vy * arg_23_0

			if var_23_0.spin ~= 0 then
				var_23_0.ang = var_23_0.ang + var_23_0.spin * arg_23_0
			end

			if var_23_0.out or var_23_0.age >= (var_23_0.life or var_0_4) then
				table.remove(var_0_8, iter_23_0)
			end
		end
	end
end

local function var_0_14(arg_24_0, arg_24_1)
	local var_24_0 = arg_24_1.ALPHA

	if arg_24_0.life then
		var_24_0 = var_24_0 * math.max(0, math.min(1, (arg_24_0.life - arg_24_0.age) / (arg_24_0.life * (arg_24_1.FADE_TAIL or 1))))
	end

	return var_24_0
end

local function var_0_15(arg_25_0, arg_25_1, arg_25_2, arg_25_3, arg_25_4)
	local var_25_0 = arg_25_4 > 0 and math.atan2(arg_25_0.vy, arg_25_0.vx) or 0

	if arg_25_1.DOT then
		return 0, arg_25_2 * arg_25_3, arg_25_2 * arg_25_3
	elseif arg_25_1.SPIN then
		return arg_25_0.ang, arg_25_2 * arg_25_3, arg_25_2 * arg_25_3
	elseif arg_25_1.FACES then
		local var_25_1 = arg_25_0.vx >= 0 == (arg_25_1.FACES == "left")

		return (var_25_1 and var_25_0 or var_25_0 + math.pi) + math.sin(arg_25_0.phase + arg_25_0.age * arg_25_0.wagHz * math.pi * 2) * (arg_25_1.WAG or 0), arg_25_2 * arg_25_3 * (var_25_1 and -1 or 1), arg_25_2 * arg_25_3
	end

	local var_25_2 = 1 + (arg_25_1.STRETCH or 0) * math.min(1, math.max(0, arg_25_4 - arg_25_0.cruise) / (arg_25_1.SPEED[2] - arg_25_1.CRUISE[1]))
	local var_25_3 = (arg_25_1.JIGGLE or 0) * math.sin(arg_25_0.phase * 2 + arg_25_0.age * 11)

	return var_25_0, arg_25_2 * arg_25_3 * var_25_2 * (1 + var_25_3), arg_25_2 * arg_25_3 / math.sqrt(var_25_2) * (1 - var_25_3)
end

local function var_0_16(arg_26_0, arg_26_1, arg_26_2, arg_26_3, arg_26_4, arg_26_5)
	local var_26_0, var_26_1 = love.graphics.transformPoint(arg_26_2, arg_26_3)
	local var_26_2, var_26_3 = love.graphics.transformPoint(0, arg_26_0.size)
	local var_26_4, var_26_5 = love.graphics.transformPoint(0, 0)
	local var_26_6 = math.abs(var_26_3 - var_26_5)

	if var_26_0 < -var_26_6 or var_26_0 > arg_26_4 + var_26_6 or var_26_1 > arg_26_5 + var_26_6 or var_26_1 < -var_26_6 and not arg_26_1.GRAVITY then
		arg_26_0.out = true
	end
end

local function var_0_17(arg_27_0, arg_27_1, arg_27_2, arg_27_3)
	local var_27_0 = arg_27_0.kind
	local var_27_1 = 1
	local var_27_2 = 1

	if not var_27_0.DOT then
		var_27_1, var_27_2 = arg_27_1:getWidth(), arg_27_1:getHeight()
	end

	local var_27_3 = var_0_14(arg_27_0, var_27_0)
	local var_27_4 = math.sqrt(arg_27_0.vx * arg_27_0.vx + arg_27_0.vy * arg_27_0.vy)
	local var_27_5 = math.sin(arg_27_0.phase + arg_27_0.age * arg_27_0.hz * math.pi * 2) * arg_27_0.wob * math.min(1, arg_27_0.age * 2)
	local var_27_6 = 0
	local var_27_7 = 0

	if var_27_4 > 0 then
		var_27_6, var_27_7 = -arg_27_0.vy / var_27_4, arg_27_0.vx / var_27_4
	end

	local var_27_8 = arg_27_0.x + var_27_6 * var_27_5
	local var_27_9 = arg_27_0.y + var_27_7 * var_27_5
	local var_27_10 = math.min(1, arg_27_0.age / var_27_0.SPRING_IN)
	local var_27_11 = 1 - (1 - var_27_10)^3 + math.sin(var_27_10 * math.pi) * 0.25
	local var_27_12, var_27_13, var_27_14 = var_0_15(arg_27_0, var_27_0, arg_27_0.size / var_27_1, var_27_11, var_27_4)

	if var_27_0.SHADOW then
		love.graphics.setShader(require("fish").outlineShader())
		love.graphics.setColor(0, 0, 0, var_0_7 * var_27_0.ALPHA)
		love.graphics.draw(arg_27_1, var_27_8 + var_0_5, var_27_9 + var_0_6, var_27_12, var_27_13, var_27_14, var_27_1 / 2, var_27_2 / 2)
		love.graphics.setShader()
	end

	if var_27_0.DOT then
		local var_27_15 = arg_27_0.color or {
			1,
			1,
			1
		}

		love.graphics.setColor(var_27_15[1], var_27_15[2], var_27_15[3], var_27_3)
		love.graphics.circle("fill", var_27_8, var_27_9, arg_27_0.size * var_27_11 / 2)
	else
		love.graphics.setColor(1, 1, 1, var_27_3)
		love.graphics.draw(arg_27_1, var_27_8, var_27_9, var_27_12, var_27_13, var_27_14, var_27_1 / 2, var_27_2 / 2)
	end

	var_0_16(arg_27_0, var_27_0, var_27_8, var_27_9, arg_27_2, arg_27_3)
end

function var_0_1.draw()
	if #var_0_8 == 0 then
		return
	end

	local var_28_0 = love.graphics.getCanvas()
	local var_28_1
	local var_28_2

	if var_28_0 and var_28_0.getDimensions then
		var_28_1, var_28_2 = var_28_0:getDimensions()
	else
		var_28_1, var_28_2 = love.graphics.getDimensions()
	end

	for iter_28_0, iter_28_1 in ipairs(var_0_8) do
		local var_28_3 = iter_28_1.delay <= 0 and (iter_28_1.kind.DOT or iter_28_1.kind.image())

		if var_28_3 then
			var_0_17(iter_28_1, var_28_3, var_28_1, var_28_2)
		end
	end

	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_1
