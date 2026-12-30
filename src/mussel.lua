local var_0_0 = require("util")
local var_0_1 = require("typewriter")
local var_0_2 = require("resources")
local var_0_3 = require("i18n").t
local var_0_4 = {}
local var_0_5 = 0.008333333333333333
local var_0_6 = 0.1
local var_0_7 = 0.1
local var_0_8 = 1.6
local var_0_9 = -0.12
local var_0_10 = {
	D = 9,
	TILT = 0.5,
	MAX_TILT = 0.4,
	POKE = 5,
	SHOW_W = 60,
	K = 220,
	PIVOT = {
		0.5,
		0.5
	},
	MOUTH = {
		0.65,
		0.775
	}
}
local var_0_11 = {
	bench = {
		DAMP = 1.5,
		ROT = 0,
		BUBBLE = 1,
		LAY = 0,
		FROM_RIGHT = 236,
		PIVOT_UP = 12,
		SCALE = 1,
		G = 1500,
		TIP = {
			10,
			-44
		}
	},
	closeUp = {
		DAMP = 6,
		IN_Y = 5,
		FROM_MID = -300,
		ROT = -1.92,
		BUBBLE = -1,
		LAY = 900,
		SCALE = 2.4,
		G = 0,
		TIP = {
			20,
			-78
		}
	}
}
local var_0_12 = {
	KICK_MAX = 7,
	TILT_K = 1800,
	POP_K = 1200,
	KICK_MIN = 5,
	TILT_D = 10,
	POP = 0.3,
	SNAP = 0.5,
	PUSH = 16,
	MAX_POP = 2,
	MIN_POP = -0.5,
	POP_D = 32,
	MAX_TILT = 0.5
}
local var_0_13 = {
	HIT_R = 18,
	ALONG = 4,
	SHOW_W = 24,
	TIE = {
		0.5,
		0.07
	},
	HIT = {
		0.5,
		0.59
	}
}
local var_0_14 = {
	RATTLE = 1.6,
	RETRACT = 1400,
	TRIGGER = 24,
	MAX_PULL = 80,
	REST = 8,
	POINTS = 12,
	RING_INV = 0.25,
	WIDTH = 2,
	MAX_THROW = 2400,
	TICK_PX = 9,
	ITERS = 12,
	COL = {
		0.1,
		0.09,
		0.08
	}
}
local var_0_15 = {
	MAX_W = 210,
	RATE = 26,
	SLANT = 6,
	DELAY = 0.2,
	FADE = 0.35,
	PER = 0.035,
	MARGIN = 8,
	PAD = 10,
	COUNT = 14,
	HOLD = 1.8,
	POP = 0.18,
	MOODS = {
		trench = {
			prefix = "mussel.scared",
			count = 2
		},
		uglymugs = {
			open = true,
			count = 6,
			prefix = "mussel.ew"
		},
		still_life = {
			open = true,
			count = 3,
			prefix = "mussel.art"
		}
	},
	TAIL = {
		4,
		20
	}
}
local var_0_16 = {
	voice = {
		key = "shrimpVoice",
		pitch = 2,
		spread = 0.4,
		vol = 0.35
	},
	snap = {
		key = "musselSnap",
		pitch = 1,
		spread = 0.1,
		vol = 0.6
	},
	tick = {
		key = "dragClick",
		pitch = 1.3,
		spread = 0.2,
		vol = 0.35
	},
	poke = {
		key = "tinHandle",
		pitch = 1.4,
		spread = 0.2,
		vol = 0.5
	}
}
local var_0_17 = {
	rot = 0,
	handY = 0,
	handX = 0,
	wound = 0,
	held = false,
	pulled = 0,
	jigglePopV = 0,
	leftover = 0,
	pivY = 0,
	pivX = 0,
	jigglePop = 0,
	jiggleTiltV = 0,
	jiggleTilt = 0,
	rotV = 0,
	place = var_0_11.bench,
	len = var_0_14.REST
}
local var_0_18 = {}

local function var_0_19()
	return require("upgrades").hasMussel()
end

local function var_0_20(arg_2_0)
	local var_2_0 = var_0_16[arg_2_0]

	var_0_2.playVoice(var_0_2.sounds[var_2_0.key], var_2_0.pitch + love.math.random() * var_2_0.spread, var_2_0.vol)
end

local var_0_21 = var_0_1.new({
	speed = var_0_15.RATE,
	width = var_0_15.MAX_W,
	onLetter = function()
		var_0_20("voice")
	end
})

local function var_0_22(arg_4_0, arg_4_1)
	local var_4_0 = var_0_17.place
	local var_4_1 = arg_4_0 - var_0_17.pivX
	local var_4_2 = arg_4_1 - var_0_17.pivY
	local var_4_3 = math.cos(var_4_0.ROT)
	local var_4_4 = math.sin(var_4_0.ROT)

	return (var_4_1 * var_4_3 + var_4_2 * var_4_4) / var_4_0.SCALE, (-var_4_1 * var_4_4 + var_4_2 * var_4_3) / var_4_0.SCALE
end

local function var_0_23()
	return var_0_10.SHOW_W / var_0_2.images.mussel:getWidth()
end

local function var_0_24()
	return var_0_17.rot + var_0_17.jiggleTilt
end

local function var_0_25()
	return var_0_23() * (1 + var_0_17.jigglePop * var_0_12.POP)
end

local function var_0_26(arg_8_0)
	local var_8_0 = love.math.random() < 0.5 and -1 or 1

	var_0_17.jiggleTiltV = var_0_17.jiggleTiltV + var_8_0 * var_0_0.lerp(var_0_12.KICK_MIN, var_0_12.KICK_MAX, love.math.random()) * arg_8_0
	var_0_17.jigglePopV = var_0_17.jigglePopV - var_0_12.PUSH * arg_8_0
end

local function var_0_27(arg_9_0, arg_9_1)
	local var_9_0 = var_0_2.images.mussel
	local var_9_1 = var_0_25()
	local var_9_2 = (arg_9_0 - var_0_10.PIVOT[1]) * var_9_0:getWidth() * var_9_1
	local var_9_3 = (arg_9_1 - var_0_10.PIVOT[2]) * var_9_0:getHeight() * var_9_1
	local var_9_4 = var_0_24()
	local var_9_5 = math.cos(var_9_4)
	local var_9_6 = math.sin(var_9_4)

	return var_9_2 * var_9_5 - var_9_3 * var_9_6, var_9_2 * var_9_6 + var_9_3 * var_9_5
end

local function var_0_28()
	return var_0_27(var_0_10.MOUTH[1], var_0_10.MOUTH[2])
end

local function var_0_29()
	local var_11_0, var_11_1 = var_0_28()

	var_0_17.pts = {}

	for iter_11_0 = 1, var_0_14.POINTS do
		local var_11_2 = var_11_1 + var_0_14.REST * (iter_11_0 - 1) / (var_0_14.POINTS - 1)

		var_0_17.pts[iter_11_0] = {
			x = var_11_0,
			y = var_11_2,
			px = var_11_0,
			py = var_11_2
		}
	end
end

local function var_0_30()
	return var_0_17.pts[#var_0_17.pts]
end

local function var_0_31()
	local var_13_0 = #var_0_17.pts
	local var_13_1 = var_0_17.pts[math.max(1, var_13_0 - var_0_13.ALONG)]
	local var_13_2 = var_0_17.pts[var_13_0]
	local var_13_3 = var_13_2.x - var_13_1.x
	local var_13_4 = var_13_2.y - var_13_1.y

	if var_13_3 * var_13_3 + var_13_4 * var_13_4 < 0.0001 then
		return var_0_17.ringAng or 0
	end

	var_0_17.ringAng = math.atan2(var_13_4, var_13_3) - math.pi / 2

	return var_0_17.ringAng
end

local function var_0_32()
	local var_14_0 = var_0_2.images.musselRing
	local var_14_1 = var_0_30()
	local var_14_2 = var_0_13.SHOW_W / var_14_0:getWidth()
	local var_14_3 = (var_0_13.HIT[1] - var_0_13.TIE[1]) * var_14_0:getWidth() * var_14_2
	local var_14_4 = (var_0_13.HIT[2] - var_0_13.TIE[2]) * var_14_0:getHeight() * var_14_2
	local var_14_5 = var_0_31()
	local var_14_6 = math.cos(var_14_5)
	local var_14_7 = math.sin(var_14_5)

	return var_14_1.x + var_14_3 * var_14_6 - var_14_4 * var_14_7, var_14_1.y + var_14_3 * var_14_7 + var_14_4 * var_14_6
end

local function var_0_33()
	local var_15_0 = var_0_17.caseId and var_0_15.MOODS[var_0_17.caseId]

	if var_15_0 and var_15_0.open and not var_0_17.canOpen then
		var_15_0 = nil
	end

	return var_15_0 and var_15_0.prefix or "mussel.a", var_15_0 and var_15_0.count or var_0_15.COUNT
end

local function var_0_34()
	local var_16_0, var_16_1 = var_0_33()

	var_0_21:open(var_0_3(var_16_0 .. love.math.random(var_16_1)))

	var_0_17.answer = {
		held = 0,
		t = -var_0_15.DELAY,
		life = var_0_15.HOLD + var_0_15.PER * #var_0_21:layout().glyphs
	}
end

local function var_0_35(arg_17_0)
	local var_17_0 = var_0_17.answer

	if not var_17_0 then
		return
	end

	var_17_0.t = var_17_0.t + arg_17_0

	if var_17_0.t < 0 then
		return
	end

	var_0_21:update(arg_17_0)

	if var_0_21.done then
		var_17_0.held = var_17_0.held + arg_17_0

		if var_17_0.held > var_17_0.life + var_0_15.FADE then
			var_0_17.answer = nil
		end
	end
end

local function var_0_36(arg_18_0)
	local var_18_0 = var_0_0.clamp((var_0_17.len - var_0_14.REST) / (var_0_14.MAX_PULL * 0.5), 0, 1)
	local var_18_1 = math.atan2(arg_18_0.x, arg_18_0.y)
	local var_18_2 = var_0_0.clamp(-var_18_1 * var_0_10.TILT * var_18_0, -var_0_10.MAX_TILT, var_0_10.MAX_TILT)

	var_0_17.rot, var_0_17.rotV = var_0_0.spring(var_0_17.rot, var_0_17.rotV, var_18_2, var_0_10.K, var_0_10.D, var_0_5)
end

local function var_0_37()
	local var_19_0 = var_0_12

	var_0_17.jiggleTilt, var_0_17.jiggleTiltV = var_0_0.spring(var_0_17.jiggleTilt, var_0_17.jiggleTiltV, 0, var_19_0.TILT_K, var_19_0.TILT_D, var_0_5)
	var_0_17.jiggleTilt = var_0_0.clamp(var_0_17.jiggleTilt, -var_19_0.MAX_TILT, var_19_0.MAX_TILT)
	var_0_17.jigglePop, var_0_17.jigglePopV = var_0_0.spring(var_0_17.jigglePop, var_0_17.jigglePopV, 0, var_19_0.POP_K, var_19_0.POP_D, var_0_5)
	var_0_17.jigglePop = var_0_0.clamp(var_0_17.jigglePop, var_19_0.MIN_POP, var_19_0.MAX_POP)
end

local function var_0_38(arg_20_0)
	local var_20_0 = var_0_17.place
	local var_20_1 = #arg_20_0
	local var_20_2 = 1 - var_20_0.DAMP * var_0_5
	local var_20_3 = var_20_0.G / var_20_0.SCALE * var_0_5 * var_0_5
	local var_20_4 = var_20_0.LAY * var_0_5 * var_0_5
	local var_20_5 = var_0_24()
	local var_20_6 = var_20_3 * math.sin(var_20_0.ROT) - var_20_4 * math.sin(var_20_5)
	local var_20_7 = var_20_3 * math.cos(var_20_0.ROT) + var_20_4 * math.cos(var_20_5)

	for iter_20_0 = 2, var_20_1 do
		local var_20_8 = arg_20_0[iter_20_0]

		if iter_20_0 ~= var_20_1 or not var_0_17.held then
			local var_20_9 = (var_20_8.x - var_20_8.px) * var_20_2
			local var_20_10 = (var_20_8.y - var_20_8.py) * var_20_2

			var_20_8.px, var_20_8.py = var_20_8.x, var_20_8.y
			var_20_8.x, var_20_8.y = var_20_8.x + var_20_9 + var_20_6, var_20_8.y + var_20_10 + var_20_7
		end
	end
end

local function var_0_39(arg_21_0, arg_21_1, arg_21_2)
	local var_21_0 = arg_21_0[#arg_21_0]

	arg_21_0[1].x, arg_21_0[1].y, arg_21_0[1].px, arg_21_0[1].py = arg_21_1, arg_21_2, arg_21_1, arg_21_2

	if var_0_17.held then
		var_21_0.px, var_21_0.py = var_21_0.x, var_21_0.y
		var_21_0.x, var_21_0.y = var_0_17.handX, var_0_17.handY
	end
end

local function var_0_40(arg_22_0, arg_22_1)
	local var_22_0 = #arg_22_0

	for iter_22_0 = 1, var_0_14.ITERS do
		for iter_22_1 = 1, var_22_0 - 1 do
			local var_22_1 = arg_22_0[iter_22_1]
			local var_22_2 = arg_22_0[iter_22_1 + 1]
			local var_22_3 = iter_22_1 == 1 and 0 or 1
			local var_22_4 = iter_22_1 + 1 == var_22_0 and (var_0_17.held and 0 or var_0_14.RING_INV) or 1
			local var_22_5 = var_22_3 + var_22_4

			if var_22_5 > 0 then
				local var_22_6 = var_22_2.x - var_22_1.x
				local var_22_7 = var_22_2.y - var_22_1.y
				local var_22_8 = math.sqrt(var_22_6 * var_22_6 + var_22_7 * var_22_7)

				if var_22_8 > 1e-06 then
					local var_22_9 = (var_22_8 - arg_22_1) / var_22_8 / var_22_5

					var_22_1.x, var_22_1.y = var_22_1.x + var_22_6 * var_22_9 * var_22_3, var_22_1.y + var_22_7 * var_22_9 * var_22_3
					var_22_2.x, var_22_2.y = var_22_2.x - var_22_6 * var_22_9 * var_22_4, var_22_2.y - var_22_7 * var_22_9 * var_22_4
				end
			end
		end
	end
end

local function var_0_41(arg_23_0, arg_23_1)
	if var_0_17.held then
		local var_23_0 = var_0_17.handX - arg_23_0
		local var_23_1 = var_0_17.handY - arg_23_1

		var_0_17.len = var_0_0.clamp(math.sqrt(var_23_0 * var_23_0 + var_23_1 * var_23_1), var_0_14.REST, var_0_14.REST + var_0_14.MAX_PULL)
		var_0_17.pulled = math.max(var_0_17.pulled, var_0_17.len - var_0_14.REST)
	elseif var_0_17.len > var_0_14.REST then
		var_0_17.len = var_0_17.len - math.min(var_0_17.len - var_0_14.REST, var_0_14.RETRACT * var_0_5)

		if var_0_17.len <= var_0_14.REST then
			var_0_26(var_0_12.SNAP)
			var_0_20("snap")
		end
	end
end

local function var_0_42(arg_24_0)
	var_0_17.wound = math.min(var_0_17.wound + math.abs(var_0_17.len - arg_24_0), var_0_14.TICK_PX * 2)

	if var_0_17.wound >= var_0_14.TICK_PX then
		var_0_17.wound = var_0_17.wound - var_0_14.TICK_PX
		var_0_17.rotV = var_0_17.rotV + (love.math.random() * 2 - 1) * var_0_14.RATTLE

		var_0_20("tick")
	end
end

local function var_0_43()
	local var_25_0 = var_0_17.pts
	local var_25_1 = var_0_17.len / (#var_25_0 - 1)

	var_0_36(var_25_0[#var_25_0])
	var_0_37()
	var_0_38(var_25_0)

	local var_25_2, var_25_3 = var_0_28()

	var_0_39(var_25_0, var_25_2, var_25_3)
	var_0_40(var_25_0, var_25_1)

	local var_25_4 = var_0_17.len

	var_0_41(var_25_2, var_25_3)
	var_0_42(var_25_4)
end

local function var_0_44(arg_26_0, arg_26_1)
	local var_26_0, var_26_1 = var_0_28()
	local var_26_2 = arg_26_0 - var_26_0
	local var_26_3 = arg_26_1 - var_26_1
	local var_26_4 = math.sqrt(var_26_2 * var_26_2 + var_26_3 * var_26_3)
	local var_26_5 = var_0_14.REST + var_0_14.MAX_PULL

	if var_26_5 < var_26_4 then
		arg_26_0, arg_26_1 = var_26_0 + var_26_2 / var_26_4 * var_26_5, var_26_1 + var_26_3 / var_26_4 * var_26_5
	end

	return arg_26_0, arg_26_1
end

local function var_0_45()
	var_0_17.held, var_0_17.answer, var_0_17.pts = false
	var_0_17.len, var_0_17.rot, var_0_17.rotV = var_0_14.REST, 0, 0
	var_0_17.jiggleTilt, var_0_17.jiggleTiltV, var_0_17.jigglePop, var_0_17.jigglePopV = 0, 0, 0, 0
end

local function var_0_46()
	return var_0_17.pts ~= nil and var_0_19() and var_0_17.seenAt ~= nil and love.timer.getTime() - var_0_17.seenAt < var_0_7
end

local function var_0_47(arg_29_0, arg_29_1, arg_29_2, arg_29_3, arg_29_4, arg_29_5)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(arg_29_0, arg_29_1, arg_29_2, arg_29_3, arg_29_4, arg_29_4, arg_29_5[1] * arg_29_0:getWidth(), arg_29_5[2] * arg_29_0:getHeight())
end

local function var_0_48(arg_30_0)
	local var_30_0 = var_0_17.answer

	if not var_30_0 or var_30_0.t < 0 then
		return
	end

	local var_30_1 = var_0_15
	local var_30_2 = var_0_17.place
	local var_30_3, var_30_4 = var_0_21:size()
	local var_30_5 = var_30_1.PAD
	local var_30_6 = var_30_1.SLANT
	local var_30_7 = var_30_3 + var_30_5 * 2
	local var_30_8 = var_30_4 + var_30_5 * 2
	local var_30_9 = var_0_17.pivX + var_30_2.TIP[1]
	local var_30_10 = var_0_17.pivY + var_30_2.TIP[2]
	local var_30_11 = var_30_2.BUBBLE > 0 and var_30_9 - 6 or var_30_9 - var_30_7 + 6
	local var_30_12 = var_0_0.clamp(var_30_11, var_30_1.MARGIN, arg_30_0 - var_30_7 - var_30_1.MARGIN - var_30_6)
	local var_30_13 = math.max(var_30_1.MARGIN, var_30_10 - 10 - var_30_8)
	local var_30_14 = 1 - var_0_0.clamp((var_30_0.held - var_30_0.life) / var_30_1.FADE, 0, 1)
	local var_30_15 = var_0_0.easeOutBack(math.min(1, var_30_0.t / var_30_1.POP))

	love.graphics.push()
	love.graphics.translate(var_30_9, var_30_10)
	love.graphics.scale(var_30_15, var_30_15)
	love.graphics.translate(-var_30_9, -var_30_10)
	love.graphics.setColor(0, 0, 0, var_30_14)
	love.graphics.polygon("fill", var_30_12, var_30_13 + var_30_8, var_30_12 + var_30_7, var_30_13 + var_30_8, var_30_12 + var_30_7 + var_30_6, var_30_13, var_30_12 + var_30_6, var_30_13)

	local var_30_16 = var_30_1.TAIL[1] * var_30_2.BUBBLE
	local var_30_17 = var_30_1.TAIL[2] * var_30_2.BUBBLE

	love.graphics.polygon("fill", var_30_9 + var_30_16, var_30_13 + var_30_8 - 1, var_30_9 + var_30_17, var_30_13 + var_30_8 - 1, var_30_9, var_30_10)
	var_0_21:draw(var_30_12 + var_30_6 / 2 + var_30_5, var_30_13 + var_30_5, var_30_14)
	love.graphics.pop()
end

local function var_0_49(arg_31_0, arg_31_1, arg_31_2)
	if var_0_17.place ~= arg_31_0 then
		var_0_17.place = arg_31_0

		var_0_45()
	end

	var_0_17.pivX, var_0_17.pivY = arg_31_1, arg_31_2

	if not var_0_17.pts then
		var_0_29()
	end
end

local function var_0_50(arg_32_0)
	local var_32_0 = var_0_17.handX
	local var_32_1 = var_0_17.handY
	local var_32_2 = var_0_17.handX
	local var_32_3 = var_0_17.handY

	if var_0_17.held then
		local var_32_4, var_32_5 = require("viewport").mouse()

		if var_32_4 then
			var_32_2, var_32_3 = var_0_44(var_0_22(var_32_4, var_32_5))
		end
	end

	var_0_17.leftover = math.min(var_0_17.leftover + arg_32_0, var_0_6)

	local var_32_6 = math.floor(var_0_17.leftover / var_0_5)

	var_0_17.leftover = math.max(0, var_0_17.leftover - var_32_6 * var_0_5)

	for iter_32_0 = 1, var_32_6 do
		if var_0_17.held then
			var_0_17.handX, var_0_17.handY = var_0_0.lerp(var_32_0, var_32_2, iter_32_0 / var_32_6), var_0_0.lerp(var_32_1, var_32_3, iter_32_0 / var_32_6)
		end

		var_0_43()
	end
end

local function var_0_51()
	for iter_33_0, iter_33_1 in ipairs(var_0_17.pts) do
		var_0_18[iter_33_0 * 2 - 1], var_0_18[iter_33_0 * 2] = iter_33_1.x, iter_33_1.y
	end

	var_0_0.setColor(var_0_14.COL, 1)
	love.graphics.setLineWidth(var_0_14.WIDTH)
	love.graphics.setLineJoin("bevel")
	love.graphics.line(var_0_18)
	love.graphics.setLineJoin("miter")
	love.graphics.setLineWidth(var_0_8)
end

local function var_0_52(arg_34_0, arg_34_1, arg_34_2)
	love.graphics.push()
	love.graphics.translate(arg_34_1, arg_34_2)
	love.graphics.rotate(arg_34_0.ROT)
	love.graphics.scale(arg_34_0.SCALE, arg_34_0.SCALE)
	var_0_47(var_0_2.images.mussel, 0, 0, var_0_24(), var_0_25(), var_0_10.PIVOT)
	var_0_51()

	local var_34_0 = var_0_30()
	local var_34_1 = var_0_2.images.musselRing

	var_0_47(var_34_1, var_34_0.x, var_34_0.y, var_0_31(), var_0_13.SHOW_W / var_34_1:getWidth(), var_0_13.TIE)
	love.graphics.pop()
end

local function var_0_53(arg_35_0, arg_35_1, arg_35_2, arg_35_3)
	if not var_0_19() then
		var_0_45()

		return
	end

	var_0_49(arg_35_0, arg_35_1, arg_35_2)

	local var_35_0 = love.timer.getDelta()

	var_0_50(var_35_0)
	var_0_35(var_35_0)

	var_0_17.seenAt = love.timer.getTime()

	var_0_52(arg_35_0, arg_35_1, arg_35_2)
	var_0_48(arg_35_3)
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_54(arg_36_0, arg_36_1)
	if not var_0_46() then
		return false
	end

	local var_36_0, var_36_1 = var_0_32()
	local var_36_2 = arg_36_0 - var_36_0
	local var_36_3 = arg_36_1 - var_36_1

	return var_36_2 * var_36_2 + var_36_3 * var_36_3 <= var_0_13.HIT_R * var_0_13.HIT_R
end

local function var_0_55(arg_37_0, arg_37_1)
	local var_37_0 = var_0_2.images.mussel

	if not var_0_46() then
		return false
	end

	local var_37_1 = var_0_23()
	local var_37_2 = -var_0_24()
	local var_37_3 = math.cos(var_37_2)
	local var_37_4 = math.sin(var_37_2)
	local var_37_5 = arg_37_0 * var_37_3 - arg_37_1 * var_37_4 + var_0_10.PIVOT[1] * var_37_0:getWidth() * var_37_1
	local var_37_6 = arg_37_0 * var_37_4 + arg_37_1 * var_37_3 + var_0_10.PIVOT[2] * var_37_0:getHeight() * var_37_1

	return var_37_5 >= 0 and var_37_6 >= 0 and var_37_5 <= var_37_0:getWidth() * var_37_1 and var_37_6 <= var_37_0:getHeight() * var_37_1
end

local function var_0_56(arg_38_0)
	local var_38_0 = (arg_38_0.x - arg_38_0.px) / var_0_5
	local var_38_1 = (arg_38_0.y - arg_38_0.py) / var_0_5
	local var_38_2 = math.sqrt(var_38_0 * var_38_0 + var_38_1 * var_38_1)

	if var_38_2 > var_0_14.MAX_THROW then
		arg_38_0.px = arg_38_0.x - var_38_0 / var_38_2 * var_0_14.MAX_THROW * var_0_5
		arg_38_0.py = arg_38_0.y - var_38_1 / var_38_2 * var_0_14.MAX_THROW * var_0_5
	end
end

function var_0_4.grant()
	if var_0_19() then
		return
	end

	require("state").musselOwned = true

	require("save").snapshot()
	require("mrshrimp").queueTalk("mussel")
end

function var_0_4.drawIcon(arg_40_0, arg_40_1, arg_40_2, arg_40_3)
	local var_40_0 = var_0_2.images.mussel
	local var_40_1 = arg_40_2 / var_40_0:getWidth()

	if arg_40_3 then
		love.graphics.setColor(0, 0, 0, arg_40_3)
	else
		love.graphics.setColor(1, 1, 1, 1)
	end

	love.graphics.draw(var_40_0, arg_40_0, arg_40_1, var_0_9, var_40_1, var_40_1, var_40_0:getWidth() / 2, var_40_0:getHeight() / 2)
end

function var_0_4.draw(arg_41_0, arg_41_1)
	local var_41_0 = var_0_11.bench

	var_0_17.caseId, var_0_17.canOpen = nil

	var_0_53(var_41_0, arg_41_0 - var_41_0.FROM_RIGHT, arg_41_1 - var_41_0.PIVOT_UP, arg_41_0)
end

function var_0_4.drawCloseUp(arg_42_0, arg_42_1, arg_42_2, arg_42_3)
	local var_42_0 = var_0_11.closeUp

	var_0_17.caseId, var_0_17.canOpen = arg_42_2, arg_42_3

	var_0_53(var_42_0, arg_42_0 / 2 + var_42_0.FROM_MID, arg_42_1 - var_42_0.IN_Y, arg_42_0)
end

function var_0_4.closeUpPivot(arg_43_0, arg_43_1)
	local var_43_0 = var_0_11.closeUp

	return arg_43_0 / 2 + var_43_0.FROM_MID, arg_43_1 - var_43_0.IN_Y
end

function var_0_4.hit(arg_44_0, arg_44_1)
	local var_44_0, var_44_1 = var_0_22(arg_44_0, arg_44_1)

	return var_0_54(var_44_0, var_44_1) or var_0_55(var_44_0, var_44_1)
end

function var_0_4.press(arg_45_0, arg_45_1)
	local var_45_0, var_45_1 = var_0_22(arg_45_0, arg_45_1)

	if var_0_54(var_45_0, var_45_1) then
		local var_45_2 = var_0_30()

		var_0_17.held, var_0_17.pulled, var_0_17.wound = true, 0, 0
		var_0_17.handX, var_0_17.handY = var_45_2.x, var_45_2.y

		return true
	end

	if var_0_55(var_45_0, var_45_1) then
		var_0_17.rotV = var_0_17.rotV + (var_45_0 < 0 and 1 or -1) * var_0_10.POKE

		var_0_20("poke")

		return true
	end

	return false
end

function var_0_4.held()
	return var_0_17.held
end

function var_0_4.release()
	if not var_0_17.held then
		return false
	end

	var_0_17.held = false

	var_0_56(var_0_30())

	if var_0_17.pulled > 2 then
		var_0_26(1)
	end

	if var_0_17.pulled >= var_0_14.TRIGGER then
		var_0_34()
	end

	return true
end

return var_0_4
