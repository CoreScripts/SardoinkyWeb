local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("resources")
local var_0_3 = require("scenes")
local var_0_4 = require("viewport")
local var_0_5 = require("button")
local var_0_6 = require("input")
local var_0_7 = require("gamble")
local var_0_8 = require("floatingtext")
local var_0_9 = require("felt")
local var_0_10 = require("background")
local var_0_11 = require("tin")
local var_0_12 = require("leaderboard")
local var_0_13 = require("i18n").t
local var_0_14 = {}
local var_0_15
local var_0_16
local var_0_17 = 0
local var_0_18 = {
	y = 0,
	x = 0
}
local var_0_19 = "game"
local var_0_20
local var_0_21 = false
local var_0_22 = {
	TOP = 46,
	SIDE = 24,
	BOTTOM = require("glyphs").BAND,
	PANEL = {
		0.5,
		0.19,
		0.22
	},
	LIP = {
		0.25,
		0.07,
		0.09
	},
	TABLE = {
		0.14,
		0.31,
		0.29
	},
	pat = {},
	feltPat = {}
}
local var_0_23 = {
	PAD = 16,
	MIN_K = 0.45,
	LIFT = 2.5,
	GROW = 0.05,
	GAP = 14,
	R = 8,
	DIM = 0.48,
	PRICE_GAP = 4,
	CAN_GAP = 14,
	SLIDE = 12,
	W = var_0_12.W
}

local function var_0_24()
	return var_0_22.SIDE, var_0_22.TOP, var_0_15 - 2 * var_0_22.SIDE - var_0_23.W - var_0_23.GAP, var_0_16 - var_0_22.TOP - var_0_22.BOTTOM
end

local function var_0_25()
	return var_0_15 - var_0_22.SIDE - var_0_12.W, var_0_22.TOP
end

local var_0_26 = {
	PUNCH = 0.5,
	CAN = 0.21,
	SHAKE = 0.35,
	HIT_W = 106,
	HIT_H = 64
}
local var_0_27 = {
	DECEL = 2400,
	HEAVY = 0.3,
	BOUNCE = 0.4,
	MAX_LEAN = 0.3,
	SPIN_DECEL = 9,
	SPIN = 0.004,
	MOVE = 5,
	LIFT_RATE = 14,
	MAX_SPIN = 7,
	LEAN = 0.00035,
	MAX_THROW = 1700,
	SMOOTH = 0.4,
	LIFT = 0.1
}
local var_0_28 = {
	SPREAD = 14,
	SHADOW = 0.3,
	MAX = 60,
	PER = 8,
	W = 88,
	SPOT = {
		0.3,
		0.8
	}
}
local var_0_29 = {
	rainbow = true
}
local var_0_30 = {
	H = 50,
	GAP = 14
}
local var_0_31 = {}
local var_0_32 = {}
local var_0_33 = {}
local var_0_34 = {}
local var_0_35
local var_0_36
local var_0_37
local var_0_38
local var_0_39 = 0
local var_0_40 = 1
local var_0_41 = {}
local var_0_42 = require("locker")
local var_0_43 = require("fish")
local var_0_44 = require("fishbend")
local var_0_45 = require("grab")
local var_0_46 = {
	SEALED_W = 150,
	MAX_COPIES = 48,
	MAX_SEALED = 24,
	CAN_W = 190
}
local var_0_47 = {
	HOLD_DOWN = 6,
	TILT = 12,
	HOLD_UP = 10
}

local function var_0_48(arg_3_0)
	return arg_3_0 * 0.63 / 2, arg_3_0 * var_0_42.CAN_ART_H / var_0_42.CAN_ART_W * 0.89 / 2
end

local var_0_49 = false
local var_0_50 = {}

for iter_0_0, iter_0_1 in ipairs(var_0_42.CANS) do
	local var_0_51, var_0_52 = var_0_48(var_0_46.CAN_W)

	var_0_50[iter_0_0] = {
		tilt = 0,
		item = "lockercan",
		lockerCan = iter_0_1,
		voucherCost = var_0_42.VOUCHER_PRICE,
		name = function()
			return var_0_42.canName(iter_0_1)
		end,
		desc = function()
			return var_0_13("wheel.locker_desc", var_0_42.caseOf(iter_0_1).name)
		end,
		owned = function()
			return false
		end,
		hw = var_0_51,
		hh = var_0_52,
		draw = function(arg_7_0)
			var_0_42.drawCan(iter_0_1, 0, 0, var_0_46.CAN_W, arg_7_0)
		end
	}
end

local function var_0_53(arg_8_0)
	var_0_2.playSfx(var_0_2.sounds.btnClick, true)
	var_0_3.switch("locker", {
		back = "gamble",
		can = arg_8_0,
		backArgs = {
			back = var_0_19
		}
	})
end

local var_0_54 = {}
local var_0_55

local function var_0_56(arg_9_0, arg_9_1)
	local var_9_0 = (arg_9_1 - 1) % 3
	local var_9_1 = math.floor((arg_9_1 - 1) / 3)

	return {
		0.5 + (arg_9_0 - 1) * 0.17 + (var_9_0 - 1) * 0.05,
		0.68 - var_9_1 * 0.12 + var_9_0 * 0.02
	}
end

local function var_0_57(arg_10_0, arg_10_1)
	local var_10_0, var_10_1 = var_0_48(var_0_46.SEALED_W)
	local var_10_2

	var_10_2 = {
		item = "lockercan",
		landed = "wheel.locker_landed",
		tilt = 0,
		sealed = true,
		lockerCan = arg_10_0,
		name = function()
			return var_0_42.canName(arg_10_0)
		end,
		desc = function()
			return var_0_13("wheel.locker_desc", var_0_42.caseOf(arg_10_0).name)
		end,
		badge = function()
			return var_0_13("wheel.locker_landed"), var_0_0.GOLD
		end,
		owned = function()
			return true
		end,
		spot = arg_10_1,
		hw = var_10_0,
		hh = var_10_1,
		open = function()
			var_0_55 = var_10_2

			var_0_53(arg_10_0.id)
		end,
		draw = function(arg_16_0)
			var_0_42.drawCan(arg_10_0, 0, 0, var_0_46.SEALED_W, arg_16_0)
		end
	}

	return var_10_2
end

local function var_0_58(arg_17_0, arg_17_1)
	local var_17_0 = arg_17_0.serial

	return {
		mode = "atSlot",
		tiltT = 0,
		dragDY = 0,
		dragDX = 0,
		faceDown = false,
		tiltPointerY = 0.5,
		tiltPointerX = 0.5,
		atSlotTime = 1,
		spinV = 0,
		dragRot = 0,
		y = 0,
		x = 0,
		flipT = 1,
		flipping = false,
		flipSign = 1,
		showHalo = true,
		holdT = 0,
		type = arg_17_1,
		affixes = {},
		stickers = {},
		seed = var_17_0 * 7919 % 100000,
		facing = arg_17_1.facing or var_0_0.hash01(var_17_0, 41) < 0.5 and -1 or 1
	}
end

local var_0_59 = setmetatable({}, {
	__mode = "k"
})

local function var_0_60(arg_18_0)
	local var_18_0 = var_0_59[arg_18_0]

	if var_18_0 then
		return var_18_0
	end

	local var_18_1 = var_0_42.typeOf(arg_18_0)
	local var_18_2 = var_0_58(arg_18_0, var_18_1)
	local var_18_3, var_18_4 = var_0_43.artHalf(var_18_2)
	local var_18_5 = arg_18_0.serial
	local var_18_6, var_18_7 = var_0_0.moneyText(arg_18_0.value)
	local var_18_8 = {
		item = "exclusive",
		copy = arg_18_0,
		fish = var_18_2,
		name = function()
			return var_18_1.name
		end,
		desc = function()
			return (var_18_1.desc or "") .. "\n" .. var_18_7
		end,
		badge = function()
			local var_21_0 = var_0_43.rarities[var_18_1.rarity]

			return var_0_13("locker.tier_line", var_21_0 and var_21_0.name or var_18_1.rarity), var_0_42.tierColor(var_18_1.rarity)
		end,
		owned = function()
			return true
		end,
		spot = {
			0.06 + 0.88 * var_0_0.hash01(var_18_5, 11),
			0.1 + 0.8 * var_0_0.hash01(var_18_5, 23)
		},
		hw = var_18_3,
		hh = var_18_4,
		tilt = (var_0_0.hash01(var_18_5, 37) - 0.5) * 0.6,
		fresh = var_0_49
	}

	var_0_59[arg_18_0] = var_18_8

	return var_18_8
end

local function var_0_61(arg_23_0)
	if type(arg_23_0.name) == "function" then
		return arg_23_0.name()
	end

	return arg_23_0.name
end

local function var_0_62(arg_24_0)
	if type(arg_24_0.desc) == "function" then
		return arg_24_0.desc()
	end

	return arg_24_0.description or ""
end

local function var_0_63(arg_25_0)
	return arg_25_0.hw or var_0_26.HIT_W / 2, arg_25_0.hh or var_0_26.HIT_H / 2
end

local var_0_64 = {}

local function var_0_65()
	for iter_26_0 = #var_0_64, 1, -1 do
		var_0_64[iter_26_0] = nil
	end

	for iter_26_1, iter_26_2 in ipairs(var_0_50) do
		var_0_64[#var_0_64 + 1] = iter_26_2
	end

	for iter_26_3, iter_26_4 in ipairs(require("cases").fairCans) do
		var_0_64[#var_0_64 + 1] = iter_26_4
	end

	return var_0_64
end

local function var_0_66(arg_27_0)
	local var_27_0 = 0

	for iter_27_0, iter_27_1 in ipairs(var_0_34) do
		if iter_27_1.can == arg_27_0 then
			var_27_0 = var_27_0 + 1
		end
	end

	return var_27_0
end

local function var_0_67()
	for iter_28_0, iter_28_1 in ipairs(var_0_42.CANS) do
		local var_28_0 = var_0_54[iter_28_1.id] or {}

		var_0_54[iter_28_1.id] = var_28_0

		local var_28_1 = math.min(var_0_42.canCount(iter_28_1.id) - var_0_66(iter_28_1), var_0_46.MAX_SEALED)

		while var_28_1 < #var_28_0 do
			local var_28_2 = 1

			for iter_28_2, iter_28_3 in ipairs(var_28_0) do
				if iter_28_3 == var_0_55 then
					var_28_2 = iter_28_2
				end
			end

			local var_28_3 = table.remove(var_28_0, var_28_2)

			var_0_32[var_28_3] = nil

			if var_28_3 == var_0_35 then
				var_0_35 = nil
			end

			if var_28_3 == var_0_55 then
				var_0_55 = nil
			end
		end

		while var_28_1 > #var_28_0 do
			var_28_0[#var_28_0 + 1] = var_0_57(iter_28_1, var_0_56(iter_28_0, #var_28_0 + 1))
		end
	end
end

local var_0_68 = {}

local function var_0_69()
	var_0_67()

	for iter_29_0 = #var_0_68, 1, -1 do
		var_0_68[iter_29_0] = nil
	end

	for iter_29_1, iter_29_2 in ipairs(var_0_42.CANS) do
		for iter_29_3, iter_29_4 in ipairs(var_0_54[iter_29_2.id]) do
			var_0_68[#var_0_68 + 1] = iter_29_4
		end
	end

	local var_29_0 = var_0_42.items()

	for iter_29_5 = math.max(1, #var_29_0 - var_0_46.MAX_COPIES + 1), #var_29_0 do
		var_0_68[#var_0_68 + 1] = var_0_60(var_29_0[iter_29_5])
	end

	return var_0_68
end

local function var_0_70(arg_30_0)
	return arg_30_0.item ~= nil and arg_30_0.owned()
end

local function var_0_71(arg_31_0)
	if arg_31_0.item then
		return (require("state").tickets or 0) >= arg_31_0.voucherCost
	end

	return require("cases").canBuy(arg_31_0)
end

local function var_0_72()
	return var_0_15 - var_0_22.SIDE - var_0_23.W, var_0_16 - var_0_22.BOTTOM - var_0_30.H, var_0_23.W, var_0_30.H
end

local function var_0_73()
	if var_0_6.mode() == "focus" then
		return
	end

	local var_33_0 = var_0_2.fonts.tiny

	love.graphics.setFont(var_33_0)
	var_0_0.setInk(0.55)
	love.graphics.printf(var_0_0.fitText(var_33_0, var_0_13("wheel.help_mouse"), var_0_15 - 2 * var_0_22.SIDE), 0, math.floor(var_0_16 - var_0_22.BOTTOM / 2 - var_33_0:getHeight() / 2), var_0_15, "center")
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_74()
	local var_34_0, var_34_1, var_34_2, var_34_3 = var_0_24()

	love.graphics.stencil(function()
		love.graphics.rectangle("fill", var_34_0, var_34_1, var_34_2, var_34_3)
	end, "replace", 1)
	love.graphics.setStencilTest("equal", 0)
	var_0_0.setColor(var_0_22.PANEL, 1)
	love.graphics.rectangle("fill", 0, 0, var_0_15, var_0_16)
	require("patternfill").draw(var_0_2.images.cashPattern, var_0_22.pat, "frame", 0, 0, var_0_15, var_0_16, 0.4)
	love.graphics.setStencilTest()
	love.graphics.setColor(0, 0, 0, 0.14)
	love.graphics.rectangle("fill", var_34_0, var_34_1, var_34_2, 12)
	love.graphics.rectangle("fill", var_34_0, var_34_1 + 12, 10, var_34_3 - 22)
	love.graphics.rectangle("fill", var_34_0 + var_34_2 - 10, var_34_1 + 12, 10, var_34_3 - 22)
	love.graphics.rectangle("fill", var_34_0, var_34_1 + var_34_3 - 10, var_34_2, 10)
	math.randomseed(661)
	var_0_0.setColor(var_0_22.LIP, 1)
	love.graphics.setLineWidth(2)
	var_0_1.sketchRect(var_34_0, var_34_1, var_34_2, var_34_3, 0.5, 2)
	love.graphics.setLineWidth(1.6)
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_75(arg_36_0, arg_36_1, arg_36_2, arg_36_3, arg_36_4)
	return {
		vy = 0,
		vx = 0,
		lean = 0,
		lift = 0,
		vrot = 0,
		x = arg_36_0,
		y = arg_36_1,
		rot = arg_36_2 or 0,
		hw = arg_36_3,
		hh = arg_36_4
	}
end

local function var_0_76(arg_37_0, arg_37_1, arg_37_2)
	local var_37_0, var_37_1, var_37_2, var_37_3 = var_0_24()
	local var_37_4 = math.abs(math.cos(arg_37_0.rot))
	local var_37_5 = math.abs(math.sin(arg_37_0.rot))
	local var_37_6 = math.min(arg_37_0.hw * var_37_4 + arg_37_0.hh * var_37_5, var_37_2 / 2)
	local var_37_7 = math.min(arg_37_0.hw * var_37_5 + arg_37_0.hh * var_37_4, var_37_3 / 2)

	return var_0_0.clamp(arg_37_1, var_37_0 + var_37_6, var_37_0 + var_37_2 - var_37_6), var_0_0.clamp(arg_37_2, var_37_1 + var_37_7, var_37_1 + var_37_3 - var_37_7)
end

local function var_0_77(arg_38_0, arg_38_1, arg_38_2)
	local var_38_0 = arg_38_1 - arg_38_0.x
	local var_38_1 = arg_38_2 - arg_38_0.y
	local var_38_2 = math.cos(-arg_38_0.rot)
	local var_38_3 = math.sin(-arg_38_0.rot)

	return math.abs(var_38_0 * var_38_2 - var_38_1 * var_38_3) <= arg_38_0.hw and math.abs(var_38_0 * var_38_3 + var_38_1 * var_38_2) <= arg_38_0.hh
end

local function var_0_78(arg_39_0, arg_39_1, arg_39_2)
	if arg_39_2 then
		local var_39_0, var_39_1 = var_0_76(arg_39_0, var_0_18.x + var_0_36.dx, var_0_18.y + var_0_36.dy)

		if arg_39_1 > 0 then
			arg_39_0.vx = var_0_0.lerp(arg_39_0.vx, (var_39_0 - arg_39_0.x) / arg_39_1, var_0_27.SMOOTH)
			arg_39_0.vy = var_0_0.lerp(arg_39_0.vy, (var_39_1 - arg_39_0.y) / arg_39_1, var_0_27.SMOOTH)
		end

		arg_39_0.x, arg_39_0.y = var_39_0, var_39_1
	else
		local var_39_2 = math.sqrt(arg_39_0.vx * arg_39_0.vx + arg_39_0.vy * arg_39_0.vy)

		if var_39_2 > 0 then
			local var_39_3 = math.max(0, var_39_2 - var_0_27.DECEL * arg_39_1) / var_39_2

			arg_39_0.vx, arg_39_0.vy = arg_39_0.vx * var_39_3, arg_39_0.vy * var_39_3
			arg_39_0.x, arg_39_0.y = arg_39_0.x + arg_39_0.vx * arg_39_1, arg_39_0.y + arg_39_0.vy * arg_39_1
		end

		if arg_39_0.vrot ~= 0 then
			local var_39_4 = math.abs(arg_39_0.vrot)

			arg_39_0.vrot = arg_39_0.vrot * math.max(0, var_39_4 - var_0_27.SPIN_DECEL * arg_39_1) / var_39_4
			arg_39_0.rot = arg_39_0.rot + arg_39_0.vrot * arg_39_1
		end

		local var_39_5, var_39_6 = var_0_76(arg_39_0, arg_39_0.x, arg_39_0.y)

		if var_39_5 ~= arg_39_0.x then
			arg_39_0.x, arg_39_0.vx = var_39_5, -arg_39_0.vx * var_0_27.BOUNCE
		end

		if var_39_6 ~= arg_39_0.y then
			arg_39_0.y, arg_39_0.vy = var_39_6, -arg_39_0.vy * var_0_27.BOUNCE
		end
	end

	local var_39_7 = 1 - math.exp(-var_0_27.LIFT_RATE * arg_39_1)

	arg_39_0.lift = var_0_0.lerp(arg_39_0.lift, arg_39_2 and 1 or 0, var_39_7)
	arg_39_0.lean = var_0_0.lerp(arg_39_0.lean, arg_39_2 and var_0_0.clamp(arg_39_0.vx * var_0_27.LEAN, -var_0_27.MAX_LEAN, var_0_27.MAX_LEAN) or 0, var_39_7)
end

local function var_0_79(arg_40_0, arg_40_1)
	local var_40_0 = arg_40_0.fish

	var_40_0.x, var_40_0.y, var_40_0.dragDX, var_40_0.dragDY, var_40_0.dragRot = arg_40_1.x, arg_40_1.y, 0, 0, arg_40_1.rot
end

local function var_0_80(arg_41_0, arg_41_1, arg_41_2, arg_41_3)
	local var_41_0 = arg_41_0.fish

	if not var_41_0.homing then
		var_0_79(arg_41_0, arg_41_1)

		var_41_0.spinV = 0
	end

	var_41_0.homing, var_41_0.restRot = nil, arg_41_1.rot
	var_41_0.grabLX, var_41_0.grabLY = var_0_45.fishLocal(var_41_0, arg_41_2, arg_41_3)
	var_41_0.pinX, var_41_0.pinY, var_41_0.pinVX, var_41_0.pinVY = arg_41_2, arg_41_3, 0, 0
end

local function var_0_81(arg_42_0)
	if arg_42_0.flipping then
		return
	end

	arg_42_0.flipping, arg_42_0.flipT = true, 0
end

local function var_0_82(arg_43_0, arg_43_1, arg_43_2)
	local var_43_0 = arg_43_0.vx * arg_43_1
	local var_43_1 = arg_43_0.vy * arg_43_1
	local var_43_2 = math.sqrt(var_43_0 * var_43_0 + var_43_1 * var_43_1)

	if var_43_2 > var_0_27.MAX_THROW then
		var_43_0, var_43_1 = var_43_0 * var_0_27.MAX_THROW / var_43_2, var_43_1 * var_0_27.MAX_THROW / var_43_2
	end

	arg_43_0.vx, arg_43_0.vy = var_43_0, var_43_1
	arg_43_0.vrot = arg_43_2 and var_0_0.clamp(var_43_0 * var_0_27.SPIN, -var_0_27.MAX_SPIN, var_0_27.MAX_SPIN) or 0
end

local function var_0_83()
	local var_44_0 = var_0_2.images.prestigeTicket
	local var_44_1 = var_0_2.spriteBounds[var_44_0] or {
		y = 0,
		x = 0,
		w = var_44_0:getWidth(),
		h = var_44_0:getHeight()
	}

	return var_44_0, var_44_1, var_0_28.W / var_44_1.w
end

local function var_0_84()
	local var_45_0, var_45_1, var_45_2, var_45_3 = var_0_24()

	return var_45_0 + var_0_28.SPOT[1] * var_45_2, var_45_1 + var_0_28.SPOT[2] * var_45_3
end

local function var_0_85()
	local var_46_0 = math.min(require("state").tickets or 0, var_0_28.MAX)

	while var_46_0 < #var_0_31 do
		local var_46_1 = table.remove(var_0_31, 1)

		if var_0_36 and var_0_36.body == var_46_1 then
			var_0_36 = nil
		end
	end

	if var_46_0 <= #var_0_31 then
		return
	end

	local var_46_2, var_46_3 = var_0_84()
	local var_46_4 = var_0_28.SPREAD + var_0_28.PER * math.sqrt(var_46_0)
	local var_46_5 = var_0_28.W * 0.34

	while var_46_0 > #var_0_31 do
		local var_46_6 = var_0_0.rand(0, 2 * math.pi)
		local var_46_7 = var_46_4 * math.sqrt(love.math.random())
		local var_46_8 = var_0_75(var_46_2 + math.cos(var_46_6) * var_46_7, var_46_3 + math.sin(var_46_6) * var_46_7 * 0.7, var_0_0.rand(-1.2, 1.2), var_46_5, var_46_5)

		var_46_8.x, var_46_8.y = var_0_76(var_46_8, var_46_8.x, var_46_8.y)
		var_0_31[#var_0_31 + 1] = var_46_8
	end
end

local function var_0_86(arg_47_0, arg_47_1)
	local var_47_0, var_47_1, var_47_2 = var_0_83()
	local var_47_3 = var_47_1.w * var_47_2 / 2 + 3
	local var_47_4 = var_47_1.h * var_47_2 / 2 + 4

	for iter_47_0 = #var_0_31, 1, -1 do
		local var_47_5 = var_0_31[iter_47_0]
		local var_47_6 = arg_47_0 - var_47_5.x
		local var_47_7 = arg_47_1 - var_47_5.y
		local var_47_8 = math.cos(-var_47_5.rot)
		local var_47_9 = math.sin(-var_47_5.rot)

		if var_47_3 >= math.abs(var_47_6 * var_47_8 - var_47_7 * var_47_9) and var_47_4 >= math.abs(var_47_6 * var_47_9 + var_47_7 * var_47_8) then
			return iter_47_0
		end
	end

	return nil
end

local function var_0_87(arg_48_0)
	for iter_48_0, iter_48_1 in ipairs(var_0_31) do
		if iter_48_1 == arg_48_0 then
			table.remove(var_0_31, iter_48_0)

			break
		end
	end

	var_0_85()
end

local function var_0_88(arg_49_0, arg_49_1, arg_49_2, arg_49_3, arg_49_4, arg_49_5, arg_49_6, arg_49_7, arg_49_8)
	local var_49_0 = arg_49_3.x + arg_49_3.w / 2
	local var_49_1 = arg_49_3.y + arg_49_3.h / 2

	love.graphics.setShader()
	love.graphics.setColor(0, 0, 0, var_0_28.SHADOW)
	love.graphics.draw(arg_49_0, arg_49_5 + 2 + 5 * arg_49_8, arg_49_6 + 3 + 9 * arg_49_8, arg_49_7, arg_49_4, arg_49_4, var_49_0, var_49_1)

	if arg_49_2 then
		love.graphics.setShader(arg_49_2)
	end

	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(arg_49_1, arg_49_5, arg_49_6 - 2 * arg_49_8, arg_49_7, arg_49_4, arg_49_4, var_49_0, var_49_1)
end

local function var_0_89()
	if #var_0_31 == 0 then
		return
	end

	local var_50_0, var_50_1, var_50_2 = var_0_83()
	local var_50_3, var_50_4 = var_0_43.treatedSource(var_50_0, var_0_29, 0)

	for iter_50_0, iter_50_1 in ipairs(var_0_31) do
		var_0_88(var_50_0, var_50_3, var_50_4, var_50_1, var_50_2 * (1 + var_0_27.LIFT * iter_50_1.lift), iter_50_1.x, iter_50_1.y, iter_50_1.rot + iter_50_1.lean, iter_50_1.lift)
	end

	love.graphics.setShader()
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_90(arg_51_0, arg_51_1)
	local var_51_0, var_51_1, var_51_2, var_51_3 = var_0_24()
	local var_51_4 = arg_51_0.spot or {
		0.5,
		0.4
	}

	return var_0_76(arg_51_1, var_51_0 + var_51_4[1] * var_51_2, var_51_1 + var_51_4[2] * var_51_3)
end

local function var_0_91(arg_52_0)
	local var_52_0 = var_0_32[arg_52_0]

	if not var_52_0 then
		local var_52_1, var_52_2 = var_0_63(arg_52_0)

		var_52_0 = var_0_75(0, 0, arg_52_0.tilt or 0, var_52_1, var_52_2)
		var_52_0.x, var_52_0.y = var_0_90(arg_52_0, var_52_0)
		var_52_0.spring, var_52_0.punchAt, var_52_0.shakeAt = var_0_5.newSpring(), -99, -99

		if arg_52_0.fresh then
			arg_52_0.fresh = nil
			var_52_0.punchAt = var_0_17
		end

		if arg_52_0.fish then
			var_0_79(arg_52_0, var_52_0)
		end

		var_0_32[arg_52_0] = var_52_0
	end

	return var_52_0
end

local function var_0_92(arg_53_0, arg_53_1)
	local var_53_0 = var_0_69()
	local var_53_1

	for iter_53_0 = #var_53_0, 1, -1 do
		local var_53_2 = var_53_0[iter_53_0]
		local var_53_3

		if var_53_2.fish then
			var_53_3 = var_0_45.isOver(var_53_2.fish, arg_53_0, arg_53_1)
		else
			var_53_3 = var_0_77(var_0_91(var_53_2), arg_53_0, arg_53_1)
		end

		if var_53_3 then
			if var_53_2 == var_0_35 then
				return var_53_2
			end

			var_53_1 = var_53_1 or var_53_2
		end
	end

	return var_53_1
end

local function var_0_93(arg_54_0)
	local var_54_0 = var_0_33[arg_54_0]

	if not var_54_0 then
		var_54_0 = {
			hh = 0,
			hw = 0,
			shakeAt = -99,
			fit = 1,
			x = 0,
			punchAt = -99,
			spring = var_0_5.newSpring()
		}
		var_0_33[arg_54_0] = var_54_0
	end

	return var_54_0
end

local function var_0_94(arg_55_0)
	local var_55_0 = require("tinshop").TIN_SCALE

	if arg_55_0.lockerCan then
		return var_0_11.BENCH_W * var_55_0 / var_0_46.CAN_W
	end

	return var_55_0 / var_0_26.CAN
end

local function var_0_95(arg_56_0)
	local var_56_0 = 0
	local var_56_1 = 0

	for iter_56_0, iter_56_1 in ipairs(arg_56_0) do
		local var_56_2, var_56_3 = var_0_63(iter_56_1)
		local var_56_4 = var_0_94(iter_56_1)

		var_56_0 = var_56_0 + 2 * var_56_2 * var_56_4
		var_56_1 = math.max(var_56_1, 2 * var_56_3 * var_56_4)
	end

	local var_56_5 = var_0_23.W - 2 * var_0_23.PAD - (#arg_56_0 - 1) * var_0_23.CAN_GAP
	local var_56_6 = var_56_0 > 0 and var_0_0.clamp(var_56_5 / var_56_0, var_0_23.MIN_K, 1) or 1

	return var_56_6, var_56_0 * var_56_6, var_56_1 * var_56_6
end

local function var_0_96()
	local var_57_0, var_57_1, var_57_2 = var_0_95(var_0_65())
	local var_57_3 = 2 * var_0_23.PAD + var_57_2 + var_0_23.PRICE_GAP + var_0_2.fonts.small:getHeight()

	return var_0_15 - var_0_22.SIDE - var_0_23.W, var_0_16 - var_0_22.BOTTOM - var_0_30.H - var_0_30.GAP - var_57_3, var_0_23.W, var_57_3
end

local var_0_97 = {
	GAP = 14,
	chip = {
		track = "worth",
		label = "wheel.worth"
	}
}

local function var_0_98()
	local var_58_0 = require("cashchip")
	local var_58_1, var_58_2, var_58_3 = var_0_96()
	local var_58_4, var_58_5 = var_0_25()
	local var_58_6 = var_58_5 + var_0_12.H + var_0_97.GAP + var_58_0.TAB_H / 2

	var_0_97.chip.value = var_0_42.totalWorth()

	var_58_0.draw(var_58_1, var_58_6, var_58_3, var_58_2 - var_0_97.GAP - var_58_6, var_0_97.chip)
end

local function var_0_99(arg_59_0)
	local var_59_0 = var_0_65()

	if #var_59_0 == 0 then
		return var_59_0
	end

	local var_59_1, var_59_2, var_59_3 = var_0_96()
	local var_59_4, var_59_5, var_59_6 = var_0_95(var_59_0)
	local var_59_7 = var_59_1 + (var_59_3 - var_59_5 - (#var_59_0 - 1) * var_0_23.CAN_GAP) / 2
	local var_59_8 = var_59_2 + var_0_23.PAD + var_59_6

	for iter_59_0, iter_59_1 in ipairs(var_59_0) do
		local var_59_9 = var_0_93(iter_59_1)
		local var_59_10, var_59_11 = var_0_63(iter_59_1)

		var_59_9.fit = var_0_94(iter_59_1) * var_59_4
		var_59_9.hw, var_59_9.hh = var_59_10 * var_59_9.fit, var_59_11 * var_59_9.fit
		var_59_9.x = var_59_7 + var_59_9.hw

		local var_59_12 = var_59_8 - var_59_9.hh

		var_59_9.y = var_59_9.y and var_0_0.approach(var_59_9.y, var_59_12, var_0_23.SLIDE, arg_59_0) or var_59_12
		var_59_7 = var_59_7 + 2 * var_59_9.hw + var_0_23.CAN_GAP
	end

	return var_59_0
end

local function var_0_100(arg_60_0, arg_60_1)
	local var_60_0 = var_0_65()
	local var_60_1 = var_0_2.fonts.small:getHeight()

	for iter_60_0 = #var_60_0, 1, -1 do
		local var_60_2 = var_0_93(var_60_0[iter_60_0])

		if var_60_2.y and math.abs(arg_60_0 - var_60_2.x) <= var_60_2.hw + var_0_23.CAN_GAP / 2 and arg_60_1 >= var_60_2.y - var_60_2.hh and arg_60_1 <= var_60_2.y + var_60_2.hh + var_0_23.PRICE_GAP + var_60_1 then
			return var_60_0[iter_60_0]
		end
	end

	return nil
end

local function var_0_101(arg_61_0)
	local var_61_0 = 1

	for iter_61_0, iter_61_1 in ipairs(var_0_42.CANS) do
		if iter_61_1 == arg_61_0 then
			var_61_0 = iter_61_0
		end
	end

	local var_61_1, var_61_2 = var_0_48(var_0_46.SEALED_W)
	local var_61_3 = var_0_75(0, 0, 0, var_61_1, var_61_2)
	local var_61_4, var_61_5 = var_0_90({
		spot = var_0_56(var_61_0, #var_0_54[arg_61_0.id] + var_0_66(arg_61_0) + 1)
	}, var_61_3)
	local var_61_6 = {
		can = arg_61_0,
		targetX = var_61_4,
		targetY = var_61_5
	}

	var_0_9.tossIn(var_61_6, var_0_16)

	var_0_34[#var_0_34 + 1] = var_61_6
end

local function var_0_102(arg_62_0)
	local var_62_0 = var_0_57(arg_62_0.can)

	table.insert(var_0_54[arg_62_0.can.id], var_62_0)

	local var_62_1 = var_0_91(var_62_0)

	var_62_1.rot = arg_62_0.rotation
	var_62_1.x, var_62_1.y = var_0_76(var_62_1, arg_62_0.x, arg_62_0.y)
	var_62_1.punchAt = var_0_17
	var_0_35 = var_62_0

	var_0_2.playVoice(var_0_2.sounds.tinSeat, var_0_0.rand(0.9, 1), 0.7)

	var_0_41[#var_0_41 + 1] = {
		ok = true,
		t = 0,
		text = var_0_13(var_62_0.landed),
		x = var_62_1.x,
		y = var_62_1.y - var_62_1.hh
	}
end

local var_0_103 = 0

local function var_0_104(arg_63_0)
	var_0_103 = math.min(var_0_103 + arg_63_0, 0.1)

	while var_0_103 >= var_0_45.FIXED do
		var_0_103 = var_0_103 - var_0_45.FIXED

		for iter_63_0, iter_63_1 in ipairs(var_0_34) do
			var_0_9.coast(iter_63_1, var_0_45.FIXED)
		end
	end

	for iter_63_2 = #var_0_34, 1, -1 do
		local var_63_0 = var_0_34[iter_63_2]

		if var_63_0.vx == 0 and var_63_0.vy == 0 and var_63_0.vrot == 0 then
			table.remove(var_0_34, iter_63_2)
			var_0_102(var_63_0)
		end
	end
end

local function var_0_105()
	for iter_64_0, iter_64_1 in ipairs(var_0_34) do
		love.graphics.push()
		love.graphics.translate(iter_64_1.x, iter_64_1.y)
		love.graphics.rotate(iter_64_1.rotation)
		var_0_42.drawCan(iter_64_1.can, 0, 0, var_0_46.SEALED_W)
		love.graphics.pop()
	end
end

local function var_0_106(arg_65_0, arg_65_1)
	if not arg_65_0 or var_0_7.coopLocked() then
		return
	end

	local var_65_0 = var_0_93(arg_65_0)
	local var_65_1
	local var_65_2

	if arg_65_0.lockerCan then
		local var_65_3 = require("state")

		if (var_65_3.tickets or 0) < arg_65_0.voucherCost then
			var_65_1 = "poor"
		else
			for iter_65_0 = 1, arg_65_0.voucherCost do
				var_65_3.spendTicket()
			end

			var_0_42.grantCan(arg_65_0.lockerCan.id, 1)
			require("save").snapshot()

			var_65_2, var_65_1 = arg_65_0.lockerCan, "ok"
		end
	else
		var_65_1 = require("scenes.game").buyFairCan(arg_65_0)
	end

	if var_65_1 == "ok" then
		require("achievements").emit({
			type = "fair_bought"
		})
		var_0_87(arg_65_1)

		var_65_0.punchAt = var_0_17

		if var_65_2 then
			var_0_2.playSfx(var_0_2.sounds.buyTin, true)
			var_0_101(var_65_2)
		else
			var_0_41[#var_0_41 + 1] = {
				ok = true,
				t = 0,
				text = var_0_13("wheel.to_bench"),
				x = var_65_0.x,
				y = var_65_0.y - var_65_0.hh
			}
		end
	else
		var_65_0.shakeAt = var_0_17

		var_0_2.playSfx(var_0_2.sounds.tabFail, true)

		if var_65_1 == "full" then
			var_0_41[#var_0_41 + 1] = {
				t = 0,
				text = var_0_13("bench.table_full"),
				x = var_65_0.x,
				y = var_65_0.y - var_65_0.hh
			}
		end

		if arg_65_1 then
			local var_65_4, var_65_5 = var_0_84()
			local var_65_6 = var_65_4 - arg_65_1.x
			local var_65_7 = var_65_5 - arg_65_1.y
			local var_65_8 = math.sqrt(var_65_6 * var_65_6 + var_65_7 * var_65_7)

			if var_65_8 > 1 then
				local var_65_9 = math.sqrt(2 * var_0_27.DECEL * math.min(var_65_8, 120))

				arg_65_1.vx, arg_65_1.vy = var_65_6 / var_65_8 * var_65_9, var_65_7 / var_65_8 * var_65_9
				arg_65_1.vrot = var_0_0.rand(-3, 3)
			end
		end
	end
end

local function var_0_107(arg_66_0)
	arg_66_0.punchAt = var_0_17

	var_0_2.playVoice(var_0_2.sounds.tinSeat, var_0_0.rand(0.9, 1.05), 0.5)
end

local function var_0_108(arg_67_0, arg_67_1, arg_67_2)
	local var_67_0 = var_0_2.fonts.small
	local var_67_1 = var_0_2.images.prestigeTicket
	local var_67_2 = var_0_2.spriteBounds[var_67_1] or {
		y = 0,
		x = 0,
		w = var_67_1:getWidth(),
		h = var_67_1:getHeight()
	}
	local var_67_3 = var_67_0:getHeight() * 1.3 / math.max(var_67_2.w, var_67_2.h)
	local var_67_4 = 4

	love.graphics.setFont(var_67_0)
	love.graphics.print(arg_67_0, arg_67_1 - var_67_2.w * var_67_3 / 2 - var_67_4 - var_67_0:getWidth(arg_67_0), arg_67_2)
	love.graphics.setColor(1, 1, 1, 1)
	require("fish").drawTreatedArt(var_67_1, var_0_29, 0, arg_67_1, arg_67_2 + var_67_0:getHeight() / 2, 0, var_67_3, var_67_3, var_67_2.x + var_67_2.w / 2, var_67_2.y + var_67_2.h / 2)
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_109(arg_68_0, arg_68_1, arg_68_2)
	if arg_68_0.item then
		arg_68_0.draw(arg_68_1, arg_68_2)

		return
	end

	local var_68_0 = require("tinshop").tinFor(arg_68_0, 0, 0, var_0_26.CAN)

	if arg_68_1 then
		var_0_11.drawShadow(var_68_0, 0, 0, arg_68_1)
	else
		love.graphics.setColor(1, 1, 1, 1)
		var_0_11.draw(var_68_0, var_68_0.key, 0, 0)
	end
end

local function var_0_110(arg_69_0)
	if arg_69_0 < 0 or arg_69_0 >= var_0_26.SHAKE then
		return 0
	end

	return math.exp(-arg_69_0 / var_0_26.SHAKE * 6) * math.sin(arg_69_0 * 62) * 6
end

local function var_0_111(arg_70_0, arg_70_1)
	local var_70_0 = arg_70_1.spring.hoverT
	local var_70_1 = var_0_0.punch(var_0_17 - arg_70_1.punchAt, var_0_26.PUNCH)
	local var_70_2 = var_0_110(var_0_17 - arg_70_1.shakeAt)
	local var_70_3 = math.max(var_70_0, arg_70_1.lift)
	local var_70_4 = 1 + var_0_27.LIFT * arg_70_1.lift
	local var_70_5 = arg_70_1.rot + arg_70_1.lean

	if var_70_3 > 0.01 then
		love.graphics.push()
		love.graphics.translate(arg_70_1.x + 3 * var_70_0 + 8 * arg_70_1.lift, arg_70_1.y + 4 * var_70_0 + 12 * arg_70_1.lift)
		love.graphics.rotate(var_70_5)
		love.graphics.scale(var_70_4, var_70_4)
		var_0_109(arg_70_0, 0.3 * var_70_3, true)
		love.graphics.pop()
	end

	local var_70_6 = var_70_4 * (1 - var_70_1 * 0.24) * (1 + var_70_0 * var_0_23.GROW)

	love.graphics.push()
	love.graphics.translate(arg_70_1.x + var_70_2, arg_70_1.y - var_70_0 * var_0_23.LIFT - 3 * arg_70_1.lift)
	love.graphics.rotate(var_70_5 + var_70_1 * 0.12)
	love.graphics.scale(var_70_6, var_70_6)
	love.graphics.setColor(1, 1, 1, 1)
	var_0_109(arg_70_0, nil, true)
	love.graphics.pop()
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_112(arg_71_0, arg_71_1)
	local var_71_0 = var_0_0.punch(var_0_17 - arg_71_1.punchAt, var_0_26.PUNCH)
	local var_71_1 = arg_71_0.fish
	local var_71_2 = var_71_1.x + var_71_1.dragDX
	local var_71_3 = var_71_1.y + var_71_1.dragDY

	love.graphics.push()
	love.graphics.translate(var_71_2 + var_0_110(var_0_17 - arg_71_1.shakeAt), var_71_3)
	love.graphics.rotate(var_71_0 * 0.1)
	love.graphics.scale(1 - var_71_0 * 0.2, 1 - var_71_0 * 0.2)
	love.graphics.translate(-var_71_2, -var_71_3)
	love.graphics.setColor(1, 1, 1, 1)
	var_0_43.drawSlot(var_71_1)
	love.graphics.pop()
	love.graphics.setShader()
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_113(arg_72_0)
	local var_72_0 = var_0_91(arg_72_0)

	if arg_72_0.fish then
		var_0_112(arg_72_0, var_72_0)
	else
		var_0_111(arg_72_0, var_72_0)
	end
end

local function var_0_114()
	return var_0_36 and var_0_36.kind == "item" and var_0_36.c or nil
end

local var_0_115 = 0

local function var_0_116(arg_74_0)
	local var_74_0 = var_0_69()
	local var_74_1 = var_0_114()
	local var_74_2 = var_74_1 and var_74_1.fish and var_74_1 or nil
	local var_74_3, var_74_4, var_74_5, var_74_6 = var_0_24()
	local var_74_7 = var_0_0.clamp(var_0_18.x, var_74_3, var_74_3 + var_74_5)
	local var_74_8 = var_0_0.clamp(var_0_18.y, var_74_4, var_74_4 + var_74_6)
	local var_74_9, var_74_10 = var_0_45.halfExtents()
	local var_74_11 = var_0_45.FIXED

	var_0_115 = math.min(var_0_115 + arg_74_0, 0.1)

	while var_74_11 <= var_0_115 do
		var_0_115 = var_0_115 - var_74_11

		for iter_74_0, iter_74_1 in ipairs(var_74_0) do
			local var_74_12 = iter_74_1.fish

			if var_74_12 then
				if iter_74_1 == var_74_1 then
					var_74_12.holdT = math.min(1, var_74_12.holdT + var_74_11 * var_0_47.HOLD_UP)
				else
					var_74_12.holdT = math.max(0, var_74_12.holdT - var_74_11 * var_0_47.HOLD_DOWN)
				end

				var_0_43.stepPuff(var_74_12, var_74_11, iter_74_1 == var_74_2)

				if iter_74_1 == var_74_2 then
					var_0_45.swing(var_74_12, var_74_9, var_74_10, var_74_7, var_74_8)
				elseif var_74_12.homing then
					var_0_45.springHome(var_74_12, var_74_12.homing)

					if var_74_12.dragDX == 0 and var_74_12.dragDY == 0 and var_74_12.dragRot == var_74_12.homing then
						var_74_12.homing = nil
					end
				end

				if var_74_12.type.bendy and (iter_74_1 == var_74_2 or var_74_12.bendL) then
					var_0_44.step(var_74_12, iter_74_1 == var_74_2, var_74_11)
				end

				var_0_43.stepFlip(var_74_12, var_74_11)
			end
		end
	end

	for iter_74_2, iter_74_3 in ipairs(var_74_0) do
		if iter_74_3.fish then
			local var_74_13 = var_0_91(iter_74_3)
			local var_74_14 = iter_74_3.fish

			if iter_74_3 == var_74_2 then
				var_74_13.x, var_74_13.y, var_74_13.rot = var_74_14.x + var_74_14.dragDX, var_74_14.y + var_74_14.dragDY, var_74_14.dragRot
			elseif not var_74_14.homing then
				var_0_79(iter_74_3, var_74_13)
			end
		end
	end
end

local function var_0_117()
	local var_75_0 = var_0_69()
	local var_75_1 = var_0_114()

	for iter_75_0, iter_75_1 in ipairs(var_75_0) do
		if iter_75_1 ~= var_0_35 and iter_75_1 ~= var_75_1 then
			var_0_113(iter_75_1)
		end
	end

	if var_0_35 and var_0_35 ~= var_75_1 then
		for iter_75_2, iter_75_3 in ipairs(var_75_0) do
			if iter_75_3 == var_0_35 then
				var_0_113(iter_75_3)
			end
		end
	end
end

local function var_0_118(arg_76_0)
	local var_76_0 = var_0_93(arg_76_0)

	if not var_76_0.y then
		return
	end

	local var_76_1 = var_0_70(arg_76_0)
	local var_76_2 = arg_76_0.item and var_76_1
	local var_76_3 = var_76_2 or not var_76_1 and var_0_71(arg_76_0) and not var_0_7.coopLocked()
	local var_76_4 = var_76_0.spring.hoverT
	local var_76_5 = var_0_0.punch(var_0_17 - var_76_0.punchAt, var_0_26.PUNCH)
	local var_76_6 = var_0_110(var_0_17 - var_76_0.shakeAt)
	local var_76_7 = var_76_4 * var_0_23.LIFT
	local var_76_8 = arg_76_0.tilt or 0

	if var_76_4 > 0.01 then
		love.graphics.push()
		love.graphics.translate(var_76_0.x + 3 * var_76_4, var_76_0.y + 4 * var_76_4)
		love.graphics.rotate(var_76_8)
		love.graphics.scale(var_76_0.fit, var_76_0.fit)
		var_0_109(arg_76_0, 0.3 * var_76_4, false)
		love.graphics.pop()
	end

	local var_76_9 = var_76_0.fit * (1 - var_76_5 * 0.24) * (1 + var_76_4 * var_0_23.GROW)

	love.graphics.push()
	love.graphics.translate(var_76_0.x + var_76_6, var_76_0.y - var_76_7)
	love.graphics.rotate(var_76_8 + var_76_5 * 0.12)
	love.graphics.scale(var_76_9, var_76_9)
	love.graphics.setColor(1, 1, 1, 1)
	var_0_109(arg_76_0, nil, false)

	if not var_76_3 then
		var_0_109(arg_76_0, var_0_23.DIM, false)
	end

	love.graphics.pop()

	local var_76_10 = var_76_0.y + var_76_0.hh + var_0_23.PRICE_GAP

	if var_76_1 and not arg_76_0.item then
		love.graphics.setFont(var_0_2.fonts.small)
		var_0_0.setInk(0.7)
		love.graphics.printf(var_0_13("wheel.sold_out"), var_76_0.x - 80, var_76_10, 160, "center")
	elseif not var_76_2 then
		var_0_0.setColor(var_76_3 and var_0_0.INK or var_0_0.BAD, 1)
		var_0_108(tostring(arg_76_0.voucherCost or 1), var_76_0.x, var_76_10)
	end

	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_119()
	local var_77_0, var_77_1, var_77_2, var_77_3 = var_0_96()
	local var_77_4, var_77_5, var_77_6 = require("keyart").wallColors()

	var_0_10.drawPanel(var_77_0, var_77_1, var_77_2, var_77_3, var_77_4, var_77_5, var_0_23.R, var_0_23.R)
	var_0_4.setLogicalScissor(var_77_0 + 2, var_77_1 + 2, var_77_2 - 4, var_77_3 - 4)
	var_0_10.drawPanelDiamonds(var_77_0, var_77_1, var_77_2, var_77_3, var_77_6, 0, var_0_4.scale())
	var_0_4.clearLogicalScissor()

	local var_77_7 = var_0_65()
	local var_77_8

	for iter_77_0, iter_77_1 in ipairs(var_77_7) do
		if var_0_93(iter_77_1).spring.hoverT > 0.5 then
			var_77_8 = iter_77_1
		end
	end

	for iter_77_2, iter_77_3 in ipairs(var_77_7) do
		if iter_77_3 ~= var_77_8 then
			var_0_118(iter_77_3)
		end
	end

	if var_77_8 then
		var_0_118(var_77_8)
	end

	if #var_77_7 == 0 then
		local var_77_9 = var_0_2.fonts.small

		love.graphics.setFont(var_77_9)
		var_0_0.setInk(0.5)
		love.graphics.printf(var_0_13("wheel.sold_out"), var_77_0, var_77_1 + var_77_3 / 2 - var_77_9:getHeight() / 2, var_77_2, "center")
	end

	math.randomseed(731)
	love.graphics.setColor(var_77_5[1] * 1.35, var_77_5[2] * 1.35, var_77_5[3] * 1.35, 1)
	love.graphics.setLineWidth(2)
	var_0_1.sketchRect(var_77_0, var_77_1, var_77_2, var_77_3, 0.6, 2)
	love.graphics.setLineWidth(1.6)
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_120()
	local var_78_0 = var_0_2.fonts

	for iter_78_0, iter_78_1 in ipairs(var_0_41) do
		local var_78_1 = math.min(1, (1.2 - iter_78_1.t) / 0.4)

		love.graphics.setFont(var_78_0.small)
		var_0_0.setColor(iter_78_1.ok and var_0_0.GOLD or var_0_0.BAD, var_78_1)
		love.graphics.printf(iter_78_1.text, iter_78_1.x - 140, iter_78_1.y - 22 - iter_78_1.t * 30, 280, "center")
	end

	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_121()
	local var_79_0 = var_0_65()
	local var_79_1 = var_0_69()
	local var_79_2 = #var_79_0 + #var_79_1

	if var_79_2 == 0 then
		return nil
	end

	var_0_40 = var_0_0.clamp(var_0_40, 1, var_79_2)

	if var_0_40 <= #var_79_0 then
		return var_79_0[var_0_40], "shelf"
	end

	return var_79_1[var_0_40 - #var_79_0], "table"
end

local function var_0_122(arg_80_0)
	local var_80_0
	local var_80_1
	local var_80_2

	if var_0_7.coopLocked() then
		var_80_0 = nil
	elseif var_0_36 then
		if var_0_36.kind == "voucher" then
			local var_80_3 = var_0_100(var_0_18.x, var_0_18.y)

			if var_80_3 and not var_0_70(var_80_3) then
				var_80_2 = var_80_3
			end
		else
			var_80_2 = var_0_36.c
		end
	elseif var_0_6.mode() == "mouse" then
		if not var_0_86(var_0_18.x, var_0_18.y) then
			var_80_0 = var_0_100(var_0_18.x, var_0_18.y)
			var_80_1 = var_80_0 and "shelf"

			if not var_80_0 then
				var_80_0 = var_0_92(var_0_18.x, var_0_18.y)
				var_80_1 = var_80_0 and "table"
			end
		end
	else
		var_80_0, var_80_1 = var_0_121()
	end

	if var_80_0 ~= var_0_37 or var_80_1 ~= var_0_38 then
		var_0_37, var_0_38, var_0_39 = var_80_0, var_80_1, 0
	elseif var_0_37 then
		var_0_39 = var_0_39 + arg_80_0
	end

	for iter_80_0, iter_80_1 in ipairs(var_0_65()) do
		var_0_5.updateSpring(var_0_93(iter_80_1).spring, arg_80_0, iter_80_1 == var_80_2 or var_80_1 == "shelf" and iter_80_1 == var_80_0)
	end

	for iter_80_2, iter_80_3 in ipairs(var_0_69()) do
		local var_80_4 = var_0_91(iter_80_3)
		local var_80_5 = iter_80_3 == var_80_2 or var_80_1 == "table" and iter_80_3 == var_80_0

		var_0_5.updateSpring(var_80_4.spring, arg_80_0, var_80_5)

		if iter_80_3.fish then
			local var_80_6 = iter_80_3.fish

			var_80_6.tiltT = var_0_0.approach(var_80_6.tiltT, var_80_5 and 1 or 0, var_0_47.TILT, arg_80_0)

			if var_80_5 and var_0_6.mode() == "mouse" then
				var_80_6.tiltPointerX = var_0_0.clamp((var_0_18.x - var_80_4.x) / (2 * var_80_4.hw) + 0.5, 0, 1)
				var_80_6.tiltPointerY = var_0_0.clamp((var_0_18.y - var_80_4.y) / (2 * var_80_4.hh) + 0.5, 0, 1)
			end
		end
	end

	for iter_80_4 = #var_0_41, 1, -1 do
		local var_80_7 = var_0_41[iter_80_4]

		var_80_7.t = var_80_7.t + arg_80_0

		if var_80_7.t > 1.2 then
			table.remove(var_0_41, iter_80_4)
		end
	end
end

local var_0_123 = {
	POP = 0.22,
	PAD = 12,
	MIN_W = 204,
	TITLE_COL = {
		0.5,
		0.84,
		0.62
	},
	TITLE_INK = {
		1,
		1,
		1
	},
	TITLE_SHADOW = {
		0.06,
		0.09,
		0.12
	}
}

local function var_0_124()
	local var_81_0 = var_0_37

	if not var_81_0 or var_0_7.coopLocked() then
		return
	end

	local var_81_1 = var_0_38 == "shelf"
	local var_81_2 = #var_0_61(var_81_0) * 47 + (var_81_1 and 5 or 0)
	local var_81_3 = var_0_2.fonts.small
	local var_81_4 = var_81_3:getHeight()
	local var_81_5 = var_0_61(var_81_0)
	local var_81_6 = var_0_62(var_81_0)
	local var_81_7 = var_81_4 + 10
	local var_81_8 = var_81_3:getWidth(var_81_5) + 24
	local var_81_9 = math.max(var_0_123.MIN_W, var_81_8 + var_0_123.PAD * 2)
	local var_81_10 = var_81_9 - var_0_123.PAD * 2
	local var_81_11, var_81_12 = var_81_3:getWrap(var_81_6, var_81_10)
	local var_81_13 = var_81_7 / 2 + 8 + math.max(1, #var_81_12) * var_81_4 + (var_0_123.PAD + 8)
	local var_81_14
	local var_81_15

	if var_81_0.badge and not var_81_1 then
		var_81_14, var_81_15 = var_81_0.badge()
	elseif var_0_70(var_81_0) then
		var_81_14, var_81_15 = var_0_13(var_81_0.item and "tree.owned" or "wheel.sold_out"), var_0_0.GOOD
	else
		local var_81_16 = var_81_0.voucherCost or 1

		var_81_14 = var_0_13(var_81_16 == 1 and "wheel.price_one" or "wheel.price", var_81_16)
		var_81_15 = var_0_71(var_81_0) and var_0_0.GOLD or var_0_0.BAD
	end

	local var_81_17 = var_81_4 + 12
	local var_81_18 = var_81_3:getWidth(var_81_14) + 28
	local var_81_19
	local var_81_20
	local var_81_21

	if var_0_6.mode() == "mouse" then
		local var_81_22 = 22
		local var_81_23 = 20

		var_81_19 = var_0_18.x + var_81_22

		if var_81_19 + var_81_9 > var_0_15 - 24 then
			var_81_19 = var_0_18.x - var_81_22 - var_81_9
		end

		var_81_20 = var_0_18.y + var_81_23 + var_81_7 / 2

		if var_81_20 + var_81_13 + var_81_17 / 2 > var_0_16 - 70 then
			var_81_20, var_81_21 = var_0_18.y - var_81_23 - var_81_13, true
		end
	elseif var_81_1 then
		local var_81_24 = var_0_93(var_81_0)

		var_81_19 = var_81_24.x - var_81_9 / 2
		var_81_20, var_81_21 = (var_81_24.y or 0) - var_81_24.hh - 8 - var_81_13 - var_81_17 / 2, true
	else
		local var_81_25 = var_0_91(var_81_0)

		var_81_19 = var_81_25.x - var_81_9 / 2
		var_81_20 = var_81_25.y + var_81_25.hh + 14 + var_81_7 / 2

		if var_81_20 + var_81_13 + var_81_17 / 2 > var_0_16 - 70 then
			var_81_20, var_81_21 = var_81_25.y - var_81_25.hh - 14 - var_81_13, true
		end
	end

	local var_81_26 = var_0_0.clamp(var_81_19, 24, var_0_15 - var_81_9 - 24)
	local var_81_27 = var_0_0.clamp(var_81_20, var_81_7 / 2 + 8, var_0_16 - var_81_13 - var_81_17)
	local var_81_28 = var_0_0.clamp(var_0_39 / var_0_123.POP, 0, 1)
	local var_81_29 = var_0_0.easeOutBack(var_81_28, 1.9)
	local var_81_30 = var_81_26 + var_81_9 / 2
	local var_81_31 = var_81_27 + var_81_13 / 2

	love.graphics.push()
	love.graphics.translate(var_81_30, var_81_31 + (1 - var_81_28) * (var_81_21 and 8 or -8))
	love.graphics.scale(var_81_29, var_81_29)
	love.graphics.translate(-var_81_30, -var_81_31)
	var_0_0.setColor(var_0_0.INK_FILL, 0.97)
	love.graphics.rectangle("fill", var_81_26, var_81_27, var_81_9, var_81_13)
	math.randomseed(var_81_2 + 11)
	var_0_0.setInk(0.7)
	love.graphics.setLineWidth(2)
	var_0_1.sketchRect(var_81_26, var_81_27, var_81_9, var_81_13, 0.45, 2)
	love.graphics.setLineWidth(1.6)
	love.graphics.setFont(var_81_3)
	var_0_0.setInk(0.85)
	love.graphics.printf(var_81_6, var_81_26 + var_0_123.PAD, var_81_27 + var_81_7 / 2 + 8, var_81_10, "center")

	local var_81_32 = var_81_26 + var_0_123.PAD
	local var_81_33 = var_81_27 - var_81_7 / 2

	var_0_0.setColor(var_0_123.TITLE_COL, 1)
	love.graphics.rectangle("fill", var_81_32, var_81_33, var_81_8, var_81_7)
	math.randomseed(var_81_2 + 7)
	love.graphics.setLineWidth(1.8)
	var_0_1.sketchRect(var_81_32, var_81_33, var_81_8, var_81_7, 0.35, 2)
	love.graphics.setLineWidth(1.6)

	local var_81_34 = var_81_32 + (var_81_8 - var_81_3:getWidth(var_81_5)) / 2

	var_0_8.draw(var_81_5, var_81_3, var_81_34 + 1, var_81_33 + var_81_7 / 2 + 1, var_0_123.TITLE_SHADOW, 0.55, 0.7)
	var_0_8.draw(var_81_5, var_81_3, var_81_34, var_81_33 + var_81_7 / 2, var_0_123.TITLE_INK, 1, 0.7)

	local var_81_35 = var_81_26 + var_81_9 - 12 - var_81_18
	local var_81_36 = var_81_27 + var_81_13 - var_81_17 / 2

	var_0_0.setColor(var_0_0.INK_FILL, 1)
	love.graphics.rectangle("fill", var_81_35, var_81_36, var_81_18, var_81_17)
	math.randomseed(var_81_2 + 3)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.setLineWidth(2)
	var_0_1.sketchRect(var_81_35, var_81_36, var_81_18, var_81_17, 0.4, 2)
	love.graphics.setLineWidth(1.6)
	var_0_0.setColor(var_81_15, 1)
	love.graphics.printf(var_81_14, var_81_35, var_81_36 + var_81_17 / 2 - var_81_4 / 2, var_81_18, "center")
	love.graphics.pop()
	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_14.enter(arg_82_0)
	var_0_15, var_0_16 = var_0_4.dims()
	var_0_19 = arg_82_0 and arg_82_0.back or "game"
	var_0_17 = 0
	var_0_21 = false
	var_0_36 = nil
	var_0_20 = var_0_5.new(var_0_13("common.back"), function()
		var_0_3.back(var_0_19)
	end)
	var_0_20.pattern = var_0_2.images.cashPattern

	for iter_82_0, iter_82_1 in pairs(var_0_32) do
		iter_82_1.punchAt, iter_82_1.shakeAt = -99, -99
	end

	for iter_82_2, iter_82_3 in pairs(var_0_33) do
		iter_82_3.punchAt, iter_82_3.shakeAt, iter_82_3.y = -99, -99
	end

	for iter_82_4 = #var_0_34, 1, -1 do
		var_0_34[iter_82_4] = nil
	end

	for iter_82_5 = #var_0_41, 1, -1 do
		var_0_41[iter_82_5] = nil
	end

	var_0_85()
	var_0_99(0)
	var_0_69()

	var_0_55 = nil
	var_0_49 = true
end

function var_0_14.leave()
	if var_0_36 and var_0_36.body then
		var_0_36.body.vx, var_0_36.body.vy = 0, 0
	end

	var_0_36 = nil
end

function var_0_14.update(arg_85_0)
	var_0_15, var_0_16 = var_0_4.dims()
	arg_85_0 = arg_85_0 or 0
	var_0_17 = var_0_17 + arg_85_0
	var_0_18.x, var_0_18.y = var_0_4.mouse()

	local var_85_0 = math.min(arg_85_0, 0.05)

	var_0_99(var_85_0)
	var_0_85()

	local var_85_1 = var_0_36 and var_0_36.c and var_0_36.c.fish

	if var_0_36 and not var_0_36.moved and (math.abs(var_0_18.x - var_0_36.sx) > var_0_27.MOVE or math.abs(var_0_18.y - var_0_36.sy) > var_0_27.MOVE or var_85_1 and var_0_17 - var_0_36.at > var_0_45.CLICK_T) then
		var_0_36.moved = true
	end

	local var_85_2 = var_0_36 and var_0_36.moved and var_0_36.body or nil

	for iter_85_0, iter_85_1 in ipairs(var_0_31) do
		var_0_78(iter_85_1, var_85_0, iter_85_1 == var_85_2)
	end

	local var_85_3 = var_0_114()

	for iter_85_2, iter_85_3 in ipairs(var_0_69()) do
		local var_85_4 = var_0_91(iter_85_3)

		if not iter_85_3.fish or iter_85_3 ~= var_85_3 then
			var_0_78(var_85_4, var_85_0, var_85_4 == var_85_2)
		end
	end

	var_0_116(var_85_0)
	var_0_104(var_85_0)
	var_0_122(arg_85_0)

	local var_85_5 = not var_0_7.coopLocked() and var_0_6.mode() == "mouse"
	local var_85_6 = var_85_5 and not var_0_36 and var_0_86(var_0_18.x, var_0_18.y) ~= nil
	local var_85_7 = var_85_5 and var_0_100(var_0_18.x, var_0_18.y) ~= nil
	local var_85_8 = var_85_5 and var_0_92(var_0_18.x, var_0_18.y) ~= nil

	var_0_12.update()

	local var_85_9, var_85_10 = var_0_25()
	local var_85_11 = var_0_6.mode() == "mouse" and var_0_12.visible() and var_0_12.hovers(var_0_18.x - var_85_9, var_0_18.y - var_85_10)
	local var_85_12, var_85_13, var_85_14, var_85_15 = var_0_72()
	local var_85_16 = var_0_5.hit(var_0_18.x, var_0_18.y, var_85_12, var_85_13, var_85_14, var_85_15)

	var_0_5.update(var_0_20, arg_85_0, var_85_16, var_0_21)

	local var_85_17, var_85_18 = var_0_121()
	local var_85_19 = var_85_18 == "shelf" and "wheel.buy" or var_85_17 and var_85_17.open and "locker.open" or var_85_17 and var_85_17.fish and "wheel.flip" or nil

	if var_0_7.coopLocked() or not var_85_19 then
		require("glyphs").setHints({
			{
				"b",
				var_0_13("hint.back")
			}
		})
	else
		require("glyphs").setHints({
			{
				"dpad",
				var_0_13("hint.navigate")
			},
			{
				"a",
				var_0_13(var_85_19)
			},
			{
				"b",
				var_0_13("hint.back")
			}
		})
	end

	var_0_6.setHoverCursor(var_85_16 or var_85_6 or var_85_7 or var_85_8 or var_85_11 or var_0_36 ~= nil, var_0_36 ~= nil)
end

function var_0_14.draw()
	var_0_9.drawCloseUp(0, 0, var_0_15, var_0_16, var_0_22.feltPat, "breakroom", var_0_22.TABLE)
	var_0_74()
	var_0_119()
	var_0_98()

	local var_86_0, var_86_1 = var_0_25()

	var_0_12.draw(var_86_0, var_86_1, var_0_17, false)
	var_0_117()
	var_0_89()

	if var_0_114() then
		var_0_113(var_0_114())
	end

	var_0_105()
	var_0_120()

	if var_0_7.coopLocked() then
		local var_86_2, var_86_3, var_86_4, var_86_5 = var_0_24()

		love.graphics.setFont(var_0_2.fonts.body)
		love.graphics.setColor(1, 1, 1, 1)
		love.graphics.printf(var_0_13("wheel.coop_closed"), var_86_2, var_86_3 + var_86_5 / 2 - 10, var_86_4, "center")
	end

	local var_86_6, var_86_7, var_86_8, var_86_9 = var_0_72()

	var_0_5.draw(var_0_20, var_86_6, var_86_7, var_86_8, var_86_9, 977)
	var_0_73()
	var_0_124()
end

function var_0_14.mousepressed(arg_87_0, arg_87_1, arg_87_2)
	if arg_87_2 ~= 1 then
		return
	end

	local var_87_0, var_87_1, var_87_2, var_87_3 = var_0_72()

	if var_0_5.hit(arg_87_0, arg_87_1, var_87_0, var_87_1, var_87_2, var_87_3) then
		var_0_21 = true

		return
	end

	local var_87_4, var_87_5 = var_0_25()

	if var_0_12.visible() and var_0_12.click(arg_87_0 - var_87_4, arg_87_1 - var_87_5) then
		return
	end

	if var_0_7.coopLocked() then
		return
	end

	local var_87_6 = var_0_100(arg_87_0, arg_87_1)

	if var_87_6 then
		if not var_87_6.item or not var_0_70(var_87_6) then
			var_0_106(var_87_6)
		end

		return
	end

	local var_87_7 = var_0_86(arg_87_0, arg_87_1)

	if var_87_7 then
		local var_87_8 = table.remove(var_0_31, var_87_7)

		var_0_31[#var_0_31 + 1] = var_87_8
		var_87_8.vx, var_87_8.vy, var_87_8.vrot = 0, 0, 0
		var_0_36 = {
			moved = true,
			kind = "voucher",
			body = var_87_8,
			dx = var_87_8.x - arg_87_0,
			dy = var_87_8.y - arg_87_1,
			sx = arg_87_0,
			sy = arg_87_1
		}

		var_0_2.playVoice(var_0_2.sounds.dragClick, var_0_0.rand(1.1, 1.3), 0.4)

		return
	end

	local var_87_9 = var_0_92(arg_87_0, arg_87_1)

	if var_87_9 then
		local var_87_10 = var_0_91(var_87_9)

		var_87_10.vx, var_87_10.vy, var_87_10.vrot = 0, 0, 0
		var_0_35 = var_87_9
		var_0_36 = {
			moved = false,
			kind = "item",
			body = var_87_10,
			c = var_87_9,
			dx = var_87_10.x - arg_87_0,
			dy = var_87_10.y - arg_87_1,
			sx = arg_87_0,
			sy = arg_87_1,
			at = var_0_17
		}

		if var_87_9.fish then
			var_0_80(var_87_9, var_87_10, arg_87_0, arg_87_1)
		end
	end
end

function var_0_14.mousereleased(arg_88_0, arg_88_1, arg_88_2)
	if arg_88_2 ~= 1 then
		return
	end

	if var_0_36 then
		local var_88_0 = var_0_36

		var_0_36 = nil

		if var_88_0.kind == "voucher" then
			var_0_82(var_88_0.body, 1, true)

			local var_88_1 = var_0_100(arg_88_0, arg_88_1)

			if var_88_1 and not var_0_70(var_88_1) then
				var_88_0.body.vx, var_88_0.body.vy, var_88_0.body.vrot = 0, 0, 0

				var_0_106(var_88_1, var_88_0.body)
			end
		elseif not var_88_0.moved then
			if var_88_0.c.open then
				var_88_0.c.open()
			elseif var_88_0.c.fish then
				local var_88_2 = var_88_0.c.fish

				var_88_0.body.x, var_88_0.body.y, var_88_0.body.rot = var_88_2.x, var_88_2.y, var_88_2.restRot
				var_88_2.homing = var_88_2.restRot

				var_0_81(var_88_2)
			else
				var_0_107(var_88_0.body)
			end
		elseif var_88_0.c.fish then
			var_88_0.body.vx, var_88_0.body.vy = var_0_45.throwOf(var_88_0.c.fish)

			var_0_82(var_88_0.body, var_0_27.HEAVY, false)

			var_88_0.body.vrot = var_0_0.clamp(var_88_0.c.fish.spinV, -var_0_27.MAX_SPIN, var_0_27.MAX_SPIN)

			var_0_2.playSfx(var_0_2.sounds.fishPlop, true, 0.3)
		else
			var_0_82(var_88_0.body, var_0_27.HEAVY, false)
			var_0_2.playVoice(var_0_2.sounds.tinSeat, var_0_0.rand(0.85, 0.95), 0.5)
		end
	end

	if not var_0_21 then
		return
	end

	local var_88_3, var_88_4, var_88_5, var_88_6 = var_0_72()

	var_0_21 = false

	if var_0_5.hit(arg_88_0, arg_88_1, var_88_3, var_88_4, var_88_5, var_88_6) or var_0_20.hover then
		var_0_20.action()
	end
end

function var_0_14.keypressed(arg_89_0)
	if var_0_12.visible() and var_0_12.keypressed(arg_89_0) then
		return
	end

	if arg_89_0 == "escape" then
		var_0_3.back(var_0_19)
	end
end

function var_0_14.gamepadpressed(arg_90_0, arg_90_1)
	if arg_90_1 == "b" then
		var_0_3.back(var_0_19)

		return true
	end

	if var_0_12.visible() and var_0_12.gamepadpressed(arg_90_1) then
		return true
	end

	local var_90_0 = #var_0_65() + #var_0_69()
	local var_90_1 = (arg_90_1 == "dpleft" or arg_90_1 == "dpup") and -1 or (arg_90_1 == "dpright" or arg_90_1 == "dpdown") and 1 or nil

	if var_90_1 and var_90_0 == 0 then
		return true
	elseif var_90_1 then
		var_0_40 = (var_0_0.clamp(var_0_40, 1, var_90_0) - 1 + var_90_1) % var_90_0 + 1

		var_0_2.playSfx(var_0_2.sounds.dragClick, true)

		return true
	elseif arg_90_1 == "a" then
		local var_90_2, var_90_3 = var_0_121()

		if var_90_2 and var_90_3 == "table" then
			if var_90_2.open then
				var_90_2.open()
			elseif var_90_2.fish then
				var_0_81(var_90_2.fish)
			else
				var_0_107(var_0_91(var_90_2))
			end
		elseif var_90_2 and (not var_90_2.item or not var_0_70(var_90_2)) then
			var_0_106(var_90_2)
		end

		return true
	end

	return false
end

return var_0_14
