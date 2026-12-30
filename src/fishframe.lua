local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = {}
local var_0_3 = {
	UNDER = {
		"fishFrameBack"
	},
	OVER = {
		"fishFrameGlass",
		"fishFrame",
		"fishFramePlate"
	},
	SHADOW = {
		"fishFrameBack",
		"fishFrame"
	},
	WINDOW = {
		0.07045454545454545,
		0.09696969696969697,
		0.9295454545454546,
		0.6787878787878788
	},
	PLATE = {
		0.32272727272727275,
		0.693939393939394,
		0.6772727272727272,
		0.796969696969697
	},
	PLATE_INK = {
		0.24,
		0.16,
		0.05
	}
}
local var_0_4 = {
	MIN = 0.7,
	CLEAR = 80,
	BOTTOM = 18,
	LEFT = 22,
	TILT = -0.03,
	HIT_PAD = 8,
	H = 172,
	W = 230
}
local var_0_5 = {
	H = 0.78,
	W = 0.86
}
local var_0_6 = {
	KNOCK = 4.5,
	K = 260,
	D = 9,
	HOLD = 0.8,
	FLY = 0.22,
	FROM = 2,
	FLY_BACK = 1.6
}

var_0_2.HOLD = var_0_6.HOLD

local var_0_7 = {
	RATE = 12,
	SCALE = 1.06
}
local var_0_8 = {
	Y = 7,
	X = 5,
	A = 0.35
}
local var_0_9 = {
	RATE = 14,
	SCALE = 1.05,
	LIFT = 1.8,
	SWING = 0.04,
	MOVE = 5
}
local var_0_10 = {
	PAST = 160,
	SIDE = 140,
	UP = 260,
	SPIN = 5,
	G = 2600
}
local var_0_11
local var_0_12
local var_0_13
local var_0_14
local var_0_15 = 0
local var_0_16 = 0
local var_0_17 = 0
local var_0_18 = 0
local var_0_19
local var_0_20 = {}

function var_0_2.owned()
	return require("state").frameOwned == true
end

function var_0_2.active()
	return var_0_2.owned() and not require("net").started
end

function var_0_2.grant()
	if var_0_2.owned() then
		return
	end

	require("state").frameOwned = true

	require("save").snapshot()
end

function var_0_2.layout()
	local var_4_0, var_4_1 = require("viewport").dims()
	local var_4_2 = require("mussel").closeUpPivot(var_4_0, var_4_1)
	local var_4_3 = var_0_0.clamp((var_4_2 - var_0_4.CLEAR - var_0_4.LEFT) / var_0_4.W, var_0_4.MIN, 1)
	local var_4_4 = var_0_4.W * var_4_3
	local var_4_5 = var_0_4.H * var_4_3
	local var_4_6 = var_0_4.LEFT + var_4_4 / 2
	local var_4_7 = var_4_1 - var_0_4.BOTTOM - var_4_5 / 2
	local var_4_8 = require("state").framePos

	if var_0_14 and var_0_14.moved then
		var_4_6, var_4_7 = var_0_14.x, var_0_14.y
	elseif var_4_8 then
		var_4_6, var_4_7 = var_4_8[1] * var_4_0, var_4_8[2] * var_4_1
	end

	return var_0_0.clamp(var_4_6, var_4_4 / 2, var_4_0 - var_4_4 / 2), var_0_0.clamp(var_4_7, var_4_5 / 2, var_4_1 - var_4_5 / 2), var_4_4, var_4_5
end

var_0_2.target = var_0_2.layout

function var_0_2.over(arg_5_0, arg_5_1)
	if not var_0_2.active() then
		return false
	end

	local var_5_0, var_5_1, var_5_2, var_5_3 = var_0_2.layout()

	return math.abs(arg_5_0 - var_5_0) <= var_5_2 / 2 + var_0_4.HIT_PAD and math.abs(arg_5_1 - var_5_1) <= var_5_3 / 2 + var_0_4.HIT_PAD
end

function var_0_2.canTake(arg_6_0)
	return var_0_2.active() and not var_0_11 and arg_6_0 ~= nil and arg_6_0.type ~= nil and arg_6_0.type.id ~= nil and not arg_6_0.isEmpty and not arg_6_0.isTicket and not arg_6_0.isPickle and not arg_6_0.isSarduun
end

local function var_0_21()
	local var_7_0 = require("state").framed

	if var_7_0 ~= var_0_20.row then
		var_0_20.row, var_0_20.f = var_7_0

		if var_7_0 and var_7_0.species then
			local var_7_1 = {
				opened = true
			}

			for iter_7_0, iter_7_1 in pairs(var_7_0) do
				var_7_1[iter_7_0] = iter_7_1
			end

			var_0_20.f = require("fishsave").toFish(var_7_1, var_7_0.caseId and require("cases").byId[var_7_0.caseId])
		end
	end

	return var_0_20.f
end

local function var_0_22(arg_8_0, arg_8_1, arg_8_2)
	var_0_1.playVoice(var_0_1.sounds.tinSeat, var_0_0.rand(arg_8_0, arg_8_1), arg_8_2)
end

function var_0_2.hang(arg_9_0, arg_9_1, arg_9_2, arg_9_3)
	local var_9_0, var_9_1, var_9_2, var_9_3 = var_0_2.layout()
	local var_9_4 = var_0_21()

	if var_9_4 then
		local var_9_5 = love.math.random() < 0.5 and -1 or 1

		var_0_12 = {
			rot = 0,
			f = var_9_4,
			x = var_9_0 + ((var_0_3.WINDOW[1] + var_0_3.WINDOW[3]) / 2 - 0.5) * var_9_2,
			y = var_9_1 + ((var_0_3.WINDOW[2] + var_0_3.WINDOW[4]) / 2 - 0.5) * var_9_3,
			vx = var_9_5 * var_0_10.SIDE,
			vy = -var_0_10.UP,
			spin = var_9_5 * var_0_10.SPIN,
			w = (var_0_3.WINDOW[3] - var_0_3.WINDOW[1]) * var_9_2 * var_0_5.W,
			h = (var_0_3.WINDOW[4] - var_0_3.WINDOW[2]) * var_9_3 * var_0_5.H
		}
	end

	var_0_11 = {
		f = arg_9_0,
		at = love.timer.getTime(),
		x = arg_9_1 or var_9_0,
		y = arg_9_2 or var_9_1,
		rot = arg_9_3 or 0
	}

	var_0_1.playSfx(var_0_1.sounds.fishPlop, true, 0.5)
end

function var_0_2.commit(arg_10_0, arg_10_1)
	local var_10_0 = require("fishsave")
	local var_10_1 = var_10_0.toRow(arg_10_0)

	if var_10_1 and not var_10_0.sentinelOf(var_10_1.species) then
		var_10_1.caseId = arg_10_1
		require("state").framed = var_10_1

		require("save").markDirty()
	end

	var_0_11 = nil
end

function var_0_2.cancel()
	var_0_11, var_0_12 = nil
end

function var_0_2.grab(arg_12_0, arg_12_1)
	local var_12_0, var_12_1 = var_0_2.layout()

	var_0_14 = {
		moved = false,
		offsetX = var_12_0 - arg_12_0,
		offsetY = var_12_1 - arg_12_1,
		pressX = arg_12_0,
		pressY = arg_12_1,
		x = var_12_0,
		y = var_12_1
	}
end

function var_0_2.held()
	return var_0_14 ~= nil
end

function var_0_2.release()
	if not var_0_14 then
		return false
	end

	if var_0_14.moved then
		local var_14_0, var_14_1 = require("viewport").dims()
		local var_14_2, var_14_3 = var_0_2.layout()

		require("state").framePos = {
			var_14_2 / var_14_0,
			var_14_3 / var_14_1
		}

		require("save").markDirty()

		var_0_14 = nil

		var_0_22(0.85, 0.95, 0.6)
	else
		var_0_14 = nil

		var_0_2.knock()
	end

	return true
end

function var_0_2.knock()
	var_0_18 = var_0_18 + (love.math.random() < 0.5 and -1 or 1) * var_0_6.KNOCK * 0.6

	var_0_22(0.9, 1.05, 0.5)
end

local function var_0_23(arg_16_0, arg_16_1, arg_16_2, arg_16_3, arg_16_4)
	for iter_16_0, iter_16_1 in ipairs(arg_16_0) do
		local var_16_0 = var_0_1.images[iter_16_1]

		if var_16_0 then
			love.graphics.draw(var_16_0, arg_16_1, arg_16_2, 0, arg_16_3 / var_16_0:getWidth(), arg_16_4 / var_16_0:getHeight())
		end
	end
end

local function var_0_24(arg_17_0, arg_17_1)
	local var_17_0 = -arg_17_0 / 2 + var_0_3.WINDOW[1] * arg_17_0
	local var_17_1 = -arg_17_1 / 2 + var_0_3.WINDOW[2] * arg_17_1
	local var_17_2 = -arg_17_0 / 2 + var_0_3.WINDOW[3] * arg_17_0
	local var_17_3 = -arg_17_1 / 2 + var_0_3.WINDOW[4] * arg_17_1

	return (var_17_0 + var_17_2) / 2, (var_17_1 + var_17_3) / 2, var_17_2 - var_17_0, var_17_3 - var_17_1
end

local var_0_25 = {
	"dragDX",
	"dragDY",
	"dragRot",
	"tiltT",
	"holdT",
	"priceTag",
	"puffS",
	"puffArt",
	"heldArt",
	"bendL",
	"bendR",
	"recoil"
}
local var_0_26 = {}

local function var_0_27(arg_18_0)
	for iter_18_0, iter_18_1 in ipairs(var_0_25) do
		var_0_26[iter_18_0], arg_18_0[iter_18_1] = arg_18_0[iter_18_1]
	end
end

local function var_0_28(arg_19_0)
	for iter_19_0, iter_19_1 in ipairs(var_0_25) do
		arg_19_0[iter_19_1] = var_0_26[iter_19_0]
	end
end

local function var_0_29(arg_20_0, arg_20_1, arg_20_2, arg_20_3, arg_20_4, arg_20_5, arg_20_6)
	local var_20_0 = require("fish")
	local var_20_1 = var_20_0.spriteForId(arg_20_0.type.id)

	if not var_20_1 then
		return
	end

	local var_20_2, var_20_3 = var_20_1:getDimensions()
	local var_20_4 = var_0_1.spriteBounds[var_20_1] or {
		y = 0,
		x = 0,
		w = var_20_2,
		h = var_20_3
	}
	local var_20_5 = var_20_0.SLOT_SIZE * 0.96 / var_20_3 * var_20_0.HORIZONTAL_SCALE * (arg_20_0.type.size or 1)
	local var_20_6 = math.min(arg_20_3 / (var_20_4.w * var_20_5), arg_20_4 / (var_20_4.h * var_20_5)) * arg_20_6
	local var_20_7 = arg_20_0.facing == 1 and -1 or 1
	local var_20_8 = (var_20_4.x + var_20_4.w / 2 - var_20_2 / 2) * var_20_5 * var_20_7
	local var_20_9 = (var_20_4.y + var_20_4.h / 2 - var_20_3 / 2) * var_20_5 * var_20_7 * (arg_20_0.flipSign or 1)

	var_0_27(arg_20_0)

	local var_20_10 = arg_20_0.x
	local var_20_11 = arg_20_0.y

	arg_20_0.x, arg_20_0.y = -var_20_8, -var_20_9

	love.graphics.push()
	love.graphics.translate(arg_20_1, arg_20_2)
	love.graphics.rotate(arg_20_5)
	love.graphics.scale(var_20_6, var_20_6)
	var_20_0.drawSlot(arg_20_0)
	love.graphics.pop()

	arg_20_0.x, arg_20_0.y = var_20_10, var_20_11

	var_0_28(arg_20_0)
	love.graphics.setShader()
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_30(arg_21_0, arg_21_1, arg_21_2)
	local var_21_0 = var_0_1.fonts.tiny
	local var_21_1 = arg_21_0.type.name or ""
	local var_21_2 = -arg_21_1 / 2 + var_0_3.PLATE[1] * arg_21_1
	local var_21_3 = -arg_21_2 / 2 + var_0_3.PLATE[2] * arg_21_2
	local var_21_4 = (var_0_3.PLATE[3] - var_0_3.PLATE[1]) * arg_21_1
	local var_21_5 = (var_0_3.PLATE[4] - var_0_3.PLATE[2]) * arg_21_2
	local var_21_6 = var_21_0:getWidth(var_21_1)
	local var_21_7 = var_21_0:getHeight()
	local var_21_8 = math.min(1, (var_21_4 - 10) / math.max(1, var_21_6), (var_21_5 - 2) / var_21_7)

	love.graphics.setFont(var_21_0)
	var_0_0.setColor(var_0_3.PLATE_INK, 1)
	love.graphics.print(var_21_1, var_21_2 + var_21_4 / 2, var_21_3 + var_21_5 / 2, 0, var_21_8, var_21_8, var_21_6 / 2, var_21_7 / 2)
end

local function var_0_31(arg_22_0, arg_22_1)
	if not var_0_14 then
		return
	end

	if not var_0_14.moved and (math.abs(arg_22_0 - var_0_14.pressX) > var_0_9.MOVE or math.abs(arg_22_1 - var_0_14.pressY) > var_0_9.MOVE) then
		var_0_14.moved = true
	end

	if var_0_14.moved then
		local var_22_0 = arg_22_0 + var_0_14.offsetX

		var_0_18 = var_0_18 + (var_22_0 - var_0_14.x) * var_0_9.SWING
		var_0_14.x, var_0_14.y = var_22_0, arg_22_1 + var_0_14.offsetY
	end
end

local function var_0_32()
	var_0_11.landed = true
	var_0_18 = var_0_18 - var_0_6.KNOCK

	var_0_22(0.8, 0.9, 0.8)
end

local function var_0_33(arg_24_0)
	var_0_18 = var_0_18 + (-var_0_6.K * var_0_17 - var_0_6.D * var_0_18) * arg_24_0
	var_0_17 = var_0_17 + var_0_18 * arg_24_0
end

local function var_0_34(arg_25_0, arg_25_1, arg_25_2, arg_25_3, arg_25_4, arg_25_5)
	local var_25_0 = 1 + (var_0_9.LIFT - 1) * var_0_15
	local var_25_1, var_25_2, var_25_3, var_25_4 = var_0_24(arg_25_2, arg_25_3)

	love.graphics.push()
	love.graphics.translate(arg_25_0, arg_25_1)
	love.graphics.rotate(arg_25_4)
	love.graphics.scale(arg_25_5, arg_25_5)
	love.graphics.setColor(0, 0, 0, var_0_8.A)
	var_0_23(var_0_3.SHADOW, -arg_25_2 / 2 + var_0_8.X * var_25_0, -arg_25_3 / 2 + var_0_8.Y * var_25_0, arg_25_2, arg_25_3)
	love.graphics.setColor(1, 1, 1, 1)
	var_0_23(var_0_3.UNDER, -arg_25_2 / 2, -arg_25_3 / 2, arg_25_2, arg_25_3)

	local var_25_5 = var_0_21()

	if var_0_11 then
		var_25_5 = var_0_11.landed and var_0_11.f or nil
	end

	if var_25_5 then
		var_0_29(var_25_5, var_25_1, var_25_2, var_25_3 * var_0_5.W, var_25_4 * var_0_5.H, 0, 1)
	end

	love.graphics.setColor(1, 1, 1, 1)
	var_0_23(var_0_3.OVER, -arg_25_2 / 2, -arg_25_3 / 2, arg_25_2, arg_25_3)

	if var_25_5 then
		var_0_30(var_25_5, arg_25_2, arg_25_3)
	end

	love.graphics.pop()
end

local function var_0_35(arg_26_0)
	local var_26_0 = var_0_12

	var_26_0.vy = var_26_0.vy + var_0_10.G * arg_26_0
	var_26_0.x, var_26_0.y, var_26_0.rot = var_26_0.x + var_26_0.vx * arg_26_0, var_26_0.y + var_26_0.vy * arg_26_0, var_26_0.rot + var_26_0.spin * arg_26_0

	var_0_29(var_26_0.f, var_26_0.x, var_26_0.y, var_26_0.w, var_26_0.h, var_26_0.rot, 1)

	local var_26_1, var_26_2 = require("viewport").dims()

	if var_26_0.y > var_26_2 + var_0_10.PAST then
		var_0_12 = nil
	end
end

local function var_0_36(arg_27_0, arg_27_1, arg_27_2, arg_27_3, arg_27_4, arg_27_5, arg_27_6)
	local var_27_0, var_27_1, var_27_2, var_27_3 = var_0_24(arg_27_3, arg_27_4)
	local var_27_4 = var_0_0.clamp(arg_27_0, 0, 1)
	local var_27_5 = var_0_0.easeOutBack(var_27_4, var_0_6.FLY_BACK)
	local var_27_6 = math.cos(arg_27_5)
	local var_27_7 = math.sin(arg_27_5)
	local var_27_8 = arg_27_1 + (var_27_0 * var_27_6 - var_27_1 * var_27_7) * arg_27_6
	local var_27_9 = arg_27_2 + (var_27_0 * var_27_7 + var_27_1 * var_27_6) * arg_27_6

	var_0_13 = {
		f = var_0_11.f,
		x = var_0_0.lerp(var_0_11.x, var_27_8, var_27_5),
		y = var_0_0.lerp(var_0_11.y, var_27_9, var_27_5),
		w = var_27_2 * var_0_5.W * arg_27_6,
		h = var_27_3 * var_0_5.H * arg_27_6,
		rot = var_0_0.lerp(var_0_11.rot, arg_27_5, var_27_4),
		mult = var_0_0.lerp(var_0_6.FROM, 1, var_27_5)
	}
end

function var_0_2.draw(arg_28_0, arg_28_1, arg_28_2)
	var_0_13 = nil

	if not var_0_2.active() then
		return
	end

	local var_28_0 = love.timer.getTime()
	local var_28_1 = var_0_19 and math.min(0.05, var_28_0 - var_0_19) or 0

	var_0_19 = var_28_0

	var_0_31(arg_28_1, arg_28_2)

	var_0_15 = var_0_0.lerp(var_0_15, var_0_14 and var_0_14.moved and 1 or 0, 1 - math.exp(-var_0_9.RATE * var_28_1))

	local var_28_2 = arg_28_0 ~= nil and var_0_2.canTake(arg_28_0) and var_0_2.over(arg_28_1, arg_28_2)

	var_0_16 = var_0_0.lerp(var_0_16, var_28_2 and 1 or 0, 1 - math.exp(-var_0_7.RATE * var_28_1))

	local var_28_3 = var_0_11 and (var_28_0 - var_0_11.at) / var_0_6.FLY or 1

	if var_0_11 and var_28_3 >= 1 and not var_0_11.landed then
		var_0_32()
	end

	var_0_33(var_28_1)

	local var_28_4, var_28_5, var_28_6, var_28_7 = var_0_2.layout()
	local var_28_8 = var_0_4.TILT + var_0_17
	local var_28_9 = (1 + (var_0_7.SCALE - 1) * var_0_16) * (1 + (var_0_9.SCALE - 1) * var_0_15)

	var_0_34(var_28_4, var_28_5, var_28_6, var_28_7, var_28_8, var_28_9)

	if var_0_12 then
		var_0_35(var_28_1)
	end

	if var_0_11 and not var_0_11.landed then
		var_0_36(var_28_3, var_28_4, var_28_5, var_28_6, var_28_7, var_28_8, var_28_9)
	end

	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_2.drawOver()
	if not var_0_13 then
		return
	end

	var_0_29(var_0_13.f, var_0_13.x, var_0_13.y, var_0_13.w, var_0_13.h, var_0_13.rot, var_0_13.mult)
end

return var_0_2
