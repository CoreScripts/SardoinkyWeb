local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("resources")
local var_0_3 = require("scenes")
local var_0_4 = require("viewport")
local var_0_5 = require("button")
local var_0_6 = require("floatingtext")
local var_0_7 = require("upgrades")
local var_0_8 = require("keyart")
local var_0_9 = require("i18n")
local var_0_10 = var_0_9.t
local var_0_11 = {}

var_0_11.pointerScene = true

local var_0_12 = var_0_7.parentMet
local var_0_13 = var_0_7.WORLD
local var_0_14 = 0.085
local var_0_15 = 0.8
local var_0_16 = 3

for iter_0_0, iter_0_1 in ipairs(var_0_7.nodes) do
	iter_0_1._idlePhase = iter_0_0 * 1.7
	iter_0_1._idleSpeed = var_0_15 * (0.75 + iter_0_0 * 37 % 50 / 100)
end

local var_0_17
local var_0_18
local var_0_19
local var_0_20
local var_0_21
local var_0_22
local var_0_23
local var_0_24
local var_0_25
local var_0_26 = 0.22
local var_0_27
local var_0_28
local var_0_29
local var_0_30 = {
	y = 0,
	x = 0,
	zoom = 1
}
local var_0_31 = {
	camY = 0,
	camX = 0,
	active = false,
	candidate = false,
	sy = 0,
	sx = 0
}
local var_0_32 = 52
local var_0_33 = 1.2
local var_0_34 = 6
local var_0_35 = 1.75

local function var_0_36(arg_1_0)
	return arg_1_0.ladder and var_0_32 * var_0_33 or var_0_32
end

local var_0_37 = {
	early = 0.62,
	costly = 0.62,
	buy = 1,
	locked = 0.26,
	owned = 1
}
local var_0_38 = var_0_0.GOOD
local var_0_39 = 0.34
local var_0_40 = 200
local var_0_41 = 50
local var_0_42 = 49
local var_0_43 = 640
local var_0_44 = 240
local var_0_45 = 0.4
local var_0_46 = 1.5
local var_0_47 = 1.12
local var_0_48 = 1.4
local var_0_49 = 0.5
local var_0_50 = 3.4
local var_0_51 = 3.4
local var_0_52 = 0.055
local var_0_53 = 0.4
local var_0_54 = {
	MAX_TILT = 7,
	MAX_POP = 0.3,
	SHAKE = 5,
	POUR = 0.35,
	POP_TIME = 0.5,
	CHILD_DELAY = 0.25,
	LINK = 0.32,
	GOLD = 0.9,
	PITCH_MAX = 1.5,
	TILT = 4,
	SHAKE_TIME = 0.35,
	PITCH = 0.05,
	POP = 0.16
}
local var_0_55
local var_0_56 = {
	GAP = 3,
	TRACK_W = 3,
	FLASH = 0.6,
	TRACK = {
		0.05,
		0.06,
		0.1
	}
}
local var_0_57 = {
	TOP = 78,
	SIDE = 24,
	BOTTOM = require("glyphs").BAND
}

local function var_0_58()
	return var_0_57.SIDE, var_0_57.TOP, var_0_17 - 2 * var_0_57.SIDE, var_0_18 - var_0_57.TOP - var_0_57.BOTTOM
end

local function var_0_59(arg_3_0, arg_3_1)
	return arg_3_0 >= var_0_57.SIDE and arg_3_0 <= var_0_17 - var_0_57.SIDE and arg_3_1 >= var_0_57.TOP and arg_3_1 <= var_0_18 - var_0_57.BOTTOM
end

local var_0_60 = 24

local function var_0_61()
	return var_0_17 - var_0_57.SIDE - var_0_60 - var_0_40, var_0_18 - var_0_57.BOTTOM - var_0_60 - var_0_41, var_0_40, var_0_41
end

local var_0_62 = 0.8
local var_0_63 = {
	{
		a = 0.26,
		n = 64,
		r = 2.4,
		f = 0.22
	},
	{
		a = 0.4,
		n = 34,
		r = 4,
		f = 0.48
	}
}
local var_0_64

local function var_0_65()
	var_0_64 = {}

	local var_5_0 = 520
	local var_5_1 = var_0_13.minX - var_5_0
	local var_5_2 = var_0_13.maxX + var_5_0
	local var_5_3 = var_0_13.minY - var_5_0
	local var_5_4 = var_0_13.maxY + var_5_0

	for iter_5_0, iter_5_1 in ipairs(var_0_63) do
		local var_5_5 = {}

		for iter_5_2 = 1, iter_5_1.n do
			var_5_5[iter_5_2] = {
				x = var_5_1 + var_0_0.hash01(iter_5_2, iter_5_0 * 3.7) * (var_5_2 - var_5_1),
				y = var_5_3 + var_0_0.hash01(iter_5_2, iter_5_0 * 9.1 + 41) * (var_5_4 - var_5_3),
				s = 0.65 + var_0_0.hash01(iter_5_2, iter_5_0 * 5.3 + 77) * 0.7,
				p = var_0_0.hash01(iter_5_2, iter_5_0 * 2.9 + 13) * math.pi * 2
			}
		end

		var_0_64[iter_5_0] = var_5_5
	end
end

local function var_0_66()
	if not var_0_64 then
		var_0_65()
	end

	local var_6_0 = var_0_17 / 2
	local var_6_1 = var_0_18 / 2

	for iter_6_0, iter_6_1 in ipairs(var_0_63) do
		local var_6_2 = 1 + (var_0_30.zoom - 1) * iter_6_1.f

		for iter_6_2, iter_6_3 in ipairs(var_0_64[iter_6_0]) do
			local var_6_3 = var_6_0 + (iter_6_3.x - var_0_30.x * iter_6_1.f) * var_6_2
			local var_6_4 = var_6_1 + (iter_6_3.y - var_0_30.y * iter_6_1.f) * var_6_2

			if var_6_3 > -8 and var_6_3 < var_0_17 + 8 and var_6_4 > -8 and var_6_4 < var_0_18 + 8 then
				local var_6_5 = 0.75 + 0.25 * math.sin(var_0_21 * 0.7 + iter_6_3.p)

				var_0_0.setInk(iter_6_1.a * var_6_5)
				love.graphics.circle("fill", var_6_3, var_6_4, iter_6_1.r * iter_6_3.s * var_6_2, 8)
			end
		end
	end

	love.graphics.setColor(1, 1, 1, 1)
end

local var_0_67 = {
	diamonds = 0.08,
	dark = {
		0.11,
		0.12,
		0.27
	},
	pale = {
		0.15,
		0.17,
		0.35
	}
}

local function var_0_68()
	require("background").setWall(var_0_67.dark, var_0_67.pale, var_0_67.diamonds)
end

local function var_0_69(arg_8_0)
	local var_8_0 = (var_0_13.maxX - var_0_13.minX) * 0.5 + var_0_44
	local var_8_1 = (var_0_13.maxY - var_0_13.minY) * 0.5 + var_0_44
	local var_8_2 = var_8_0 > 0 and var_0_0.clamp(var_0_30.x / var_8_0, -1, 1) or 0
	local var_8_3 = var_8_1 > 0 and var_0_0.clamp(var_0_30.y / var_8_1, -1, 1) or 0

	require("background").setParallax(-var_8_2 * var_0_62, -var_8_3 * var_0_62, arg_8_0)
end

local function var_0_70()
	var_0_30.x = var_0_0.clamp(var_0_30.x, var_0_13.minX - var_0_44, var_0_13.maxX + var_0_44)
	var_0_30.y = var_0_0.clamp(var_0_30.y, var_0_13.minY - var_0_44, var_0_13.maxY + var_0_44)
end

local function var_0_71()
	local var_10_0 = var_0_30.zoom
	local var_10_1 = var_0_17 / 2
	local var_10_2 = var_0_18 / 2

	for iter_10_0, iter_10_1 in ipairs(var_0_7.nodes) do
		iter_10_1.x = var_10_1 + (iter_10_1.wx - var_0_30.x) * var_10_0
		iter_10_1.y = var_10_2 + (iter_10_1.wy - var_0_30.y) * var_10_0
	end
end

local function var_0_72(arg_11_0, arg_11_1, arg_11_2)
	arg_11_0 = var_0_0.clamp(arg_11_0, var_0_45, var_0_46)

	if arg_11_0 == var_0_30.zoom then
		return
	end

	var_0_30.x = var_0_30.x + (arg_11_1 - var_0_17 / 2) * (1 / var_0_30.zoom - 1 / arg_11_0)
	var_0_30.y = var_0_30.y + (arg_11_2 - var_0_18 / 2) * (1 / var_0_30.zoom - 1 / arg_11_0)
	var_0_30.zoom = arg_11_0

	var_0_70()
	var_0_71()
end

local function var_0_73(arg_12_0)
	return arg_12_0.notInDemo or var_0_7.isOwned(arg_12_0.id) or var_0_12(arg_12_0)
end

local function var_0_74(arg_13_0)
	if not arg_13_0._shown then
		return 0
	end

	if not arg_13_0._revealStart then
		return 1
	end

	local var_13_0 = (var_0_21 - arg_13_0._revealStart) / var_0_49

	if var_13_0 <= 0 then
		return 0
	end

	if var_13_0 >= 1 then
		return 1
	end

	return var_13_0
end

local function var_0_75(arg_14_0, arg_14_1)
	arg_14_0._shown = true
	arg_14_0._revealStart = var_0_21 + (arg_14_1 or 0)
	arg_14_0._spring = arg_14_0._spring or var_0_5.newSpring()

	local var_14_0 = love.math.random() < 0.5 and -1 or 1

	arg_14_0._spring.tiltV = arg_14_0._spring.tiltV + var_14_0 * var_0_51
end

local function var_0_76(arg_15_0, arg_15_1)
	if not arg_15_0 then
		return
	end

	local var_15_0 = var_0_7.isMaxed(arg_15_0)

	arg_15_0._buyAt, arg_15_0._buyMax = var_0_21, var_15_0

	if not arg_15_1 then
		arg_15_0._linkAt = var_0_21
	end

	arg_15_0._spring = arg_15_0._spring or var_0_5.newSpring()

	local var_15_1 = love.math.random() < 0.5 and -1 or 1

	arg_15_0._spring.tiltV = arg_15_0._spring.tiltV + var_15_1 * (var_15_0 and var_0_54.MAX_TILT or var_0_54.TILT)

	var_0_2.playVoice(var_0_2.sounds.buyTin, math.min(var_0_54.PITCH_MAX, 1 + (var_0_7.rungs(arg_15_0.id) - 1) * var_0_54.PITCH))

	if var_15_0 then
		var_0_55 = var_0_21

		var_0_2.playVoice(var_0_2.sounds.revealBeat, 1.05, 0.8)
	end
end

local function var_0_77(arg_16_0, arg_16_1)
	if not var_0_59(arg_16_0, arg_16_1) then
		return nil
	end

	for iter_16_0, iter_16_1 in ipairs(var_0_7.nodes) do
		local var_16_0 = var_0_36(iter_16_1) / 2 * var_0_30.zoom + var_0_34

		if iter_16_1._shown and var_0_74(iter_16_1) >= 0.6 and arg_16_0 >= iter_16_1.x - var_16_0 and arg_16_0 <= iter_16_1.x + var_16_0 and arg_16_1 >= iter_16_1.y - var_16_0 and arg_16_1 <= iter_16_1.y + var_16_0 then
			return iter_16_1.id
		end
	end

	return nil
end

function var_0_11.enter(arg_17_0)
	var_0_17, var_0_18 = var_0_4.dims()

	var_0_8.enter()
	var_0_68()

	if not var_0_30.seen then
		var_0_30.x, var_0_30.y, var_0_30.zoom = 0, 0, 1
		var_0_30.seen = true
	end

	var_0_70()
	var_0_69(true)
	var_0_71()

	var_0_19 = {
		y = 0,
		x = 0
	}
	var_0_20 = arg_17_0 and arg_17_0.back or "menu"
	var_0_21 = 0
	var_0_55 = nil

	for iter_17_0, iter_17_1 in ipairs(var_0_7.nodes) do
		iter_17_1._buyAt, iter_17_1._buyMax, iter_17_1._linkAt = nil
	end

	var_0_28 = 0
	var_0_29 = nil
	var_0_22 = var_0_5.new(var_0_10("common.back"), function()
		var_0_3.back(var_0_20)
	end)
	var_0_22.pattern = var_0_2.images.cashPattern
	var_0_23 = false
	var_0_24 = nil
	var_0_25 = nil
	var_0_27 = nil
	var_0_31.candidate, var_0_31.active, var_0_31.id = false, false

	local var_17_0 = {}

	for iter_17_2, iter_17_3 in ipairs(var_0_7.nodes) do
		if var_0_73(iter_17_3) then
			local var_17_1 = iter_17_3.gx or 0
			local var_17_2 = iter_17_3.gy or 0

			var_17_0[#var_17_0 + 1] = {
				n = iter_17_3,
				d = math.sqrt(var_17_1 * var_17_1 + var_17_2 * var_17_2),
				i = iter_17_2
			}
		else
			iter_17_3._shown = false
			iter_17_3._revealStart = nil
		end
	end

	table.sort(var_17_0, function(arg_19_0, arg_19_1)
		if arg_19_0.d ~= arg_19_1.d then
			return arg_19_0.d < arg_19_1.d
		end

		return arg_19_0.i < arg_19_1.i
	end)

	for iter_17_4, iter_17_5 in ipairs(var_17_0) do
		var_0_75(iter_17_5.n, (iter_17_4 - 1) * var_0_52)
	end
end

function var_0_11.leave()
	var_0_7.saveSeen()
end

function var_0_11.update(arg_21_0)
	var_0_17, var_0_18 = var_0_4.dims()

	var_0_8.update(arg_21_0)
	var_0_68()

	var_0_21 = var_0_21 + (arg_21_0 or 0)
	var_0_19.x, var_0_19.y = var_0_4.mouse()

	require("lvlpanel").tick(arg_21_0)

	if var_0_31.candidate and require("input").isPrimaryDown() then
		local var_21_0 = var_0_19.x - var_0_31.sx
		local var_21_1 = var_0_19.y - var_0_31.sy

		if not var_0_31.active and var_21_0 * var_21_0 + var_21_1 * var_21_1 > var_0_42 then
			var_0_31.active = true
		end

		if var_0_31.active then
			var_0_30.x = var_0_31.camX - var_21_0 / var_0_30.zoom
			var_0_30.y = var_0_31.camY - var_21_1 / var_0_30.zoom
		end
	end

	local var_21_2 = var_0_43 * (arg_21_0 or 0) / var_0_30.zoom
	local var_21_3 = require("chevron").active()

	if love.keyboard.isDown("a") or not var_21_3 and love.keyboard.isDown("left") then
		var_0_30.x = var_0_30.x - var_21_2
	end

	if love.keyboard.isDown("d") or not var_21_3 and love.keyboard.isDown("right") then
		var_0_30.x = var_0_30.x + var_21_2
	end

	if love.keyboard.isDown("w") or not var_21_3 and love.keyboard.isDown("up") then
		var_0_30.y = var_0_30.y - var_21_2
	end

	if love.keyboard.isDown("s") or not var_21_3 and love.keyboard.isDown("down") then
		var_0_30.y = var_0_30.y + var_21_2
	end

	local var_21_4 = 1 + var_0_48 * (arg_21_0 or 0)

	if love.keyboard.isDown("-", "kp-") then
		var_0_72(var_0_30.zoom / var_21_4, var_0_17 / 2, var_0_18 / 2)
	elseif love.keyboard.isDown("=", "kp+") then
		var_0_72(var_0_30.zoom * var_21_4, var_0_17 / 2, var_0_18 / 2)
	end

	local var_21_5 = require("input").padActive() and require("input").gamepad()

	if var_21_5 then
		local var_21_6 = var_21_5:getGamepadAxis("triggerright") or 0
		local var_21_7 = var_21_5:getGamepadAxis("triggerleft") or 0

		if var_21_6 > 0.15 or var_21_7 > 0.15 then
			var_0_72(var_0_30.zoom * (1 + var_0_48 * (arg_21_0 or 0) * (var_21_6 - var_21_7)), var_0_17 / 2, var_0_18 / 2)
		end
	end

	require("glyphs").setHints({
		{
			"dpad",
			var_0_10("hint.select")
		},
		{
			"a",
			var_0_10("tree.hint_buy")
		},
		{
			"rt",
			var_0_10("tree.hint_zoom"),
			"- / ="
		},
		{
			"b",
			var_0_10("hint.back")
		}
	})

	if require("input").mode() == "focus" then
		var_0_71()

		local var_21_8 = {}

		for iter_21_0, iter_21_1 in ipairs(var_0_7.nodes) do
			if iter_21_1._shown and var_0_74(iter_21_1) >= 0.6 then
				local var_21_9 = var_0_36(iter_21_1) * var_0_30.zoom

				var_21_8[#var_21_8 + 1] = {
					id = iter_21_1.id,
					x = iter_21_1.x,
					y = iter_21_1.y,
					w = var_21_9,
					h = var_21_9
				}
			end
		end

		local var_21_10, var_21_11, var_21_12, var_21_13 = var_0_61()

		var_21_8[#var_21_8 + 1] = {
			id = "back",
			x = var_21_10 + var_21_12 / 2,
			y = var_21_11 + var_21_13 / 2,
			w = var_21_12,
			h = var_21_13
		}

		require("chevron").setTargets(var_21_8)

		local var_21_14 = not var_0_31.active and require("chevron").currentId() or nil

		for iter_21_2, iter_21_3 in ipairs(var_0_7.nodes) do
			if iter_21_3.id == var_21_14 then
				local var_21_15 = 66
				local var_21_16, var_21_17, var_21_18, var_21_19 = var_0_58()
				local var_21_20 = var_21_16 + var_21_15
				local var_21_21 = var_21_16 + var_21_18 - var_21_15
				local var_21_22 = var_21_17 + var_21_15
				local var_21_23 = var_21_17 + var_21_19 - var_21_15
				local var_21_24 = var_21_20 > iter_21_3.x and iter_21_3.x - var_21_20 or var_21_21 < iter_21_3.x and iter_21_3.x - var_21_21 or 0
				local var_21_25 = var_21_22 > iter_21_3.y and iter_21_3.y - var_21_22 or var_21_23 < iter_21_3.y and iter_21_3.y - var_21_23 or 0

				if var_21_24 ~= 0 or var_21_25 ~= 0 then
					var_0_30.x = var_0_30.x + var_21_24 / var_0_30.zoom * 0.25
					var_0_30.y = var_0_30.y + var_21_25 / var_0_30.zoom * 0.25
				end

				break
			end
		end
	end

	var_0_70()
	var_0_71()

	for iter_21_4, iter_21_5 in ipairs(var_0_7.nodes) do
		if var_0_73(iter_21_5) and not iter_21_5._shown then
			local var_21_26 = var_0_7.byId[iter_21_5.parent]
			local var_21_27 = var_21_26 and var_21_26._buyAt and var_21_26._buyAt + var_0_54.CHILD_DELAY - var_0_21 or 0

			var_0_75(iter_21_5, math.max(0, var_21_27))

			if var_21_27 <= 0 then
				var_0_2.playSfx(var_0_2.sounds.btnHover, true)
			end
		end
	end

	local var_21_28, var_21_29, var_21_30, var_21_31 = var_0_61()
	local var_21_32 = var_0_5.hit(var_0_19.x, var_0_19.y, var_21_28, var_21_29, var_21_30, var_21_31)

	var_0_5.update(var_0_22, arg_21_0, var_21_32, var_0_23)

	local var_21_33 = var_0_24

	var_0_24 = not var_0_31.active and var_0_77(var_0_19.x, var_0_19.y) or nil

	if var_0_24 ~= var_21_33 then
		var_0_25 = var_0_24 and love.timer.getTime() or nil
	end

	if var_0_24 then
		var_0_7.markSeen(var_0_7.byId[var_0_24])
	end

	if require("input").mode() == "focus" then
		var_0_7.markSeen(var_0_7.byId[require("chevron").currentId() or ""])
	end

	for iter_21_6, iter_21_7 in ipairs(var_0_7.nodes) do
		iter_21_7._spring = iter_21_7._spring or var_0_5.newSpring()

		var_0_5.updateSpring(iter_21_7._spring, arg_21_0, var_0_24 == iter_21_7.id)
	end

	if var_0_31.active then
		require("input").setCursor(var_0_2.cursors.hand)
	else
		local var_21_34 = var_21_32 or var_0_24 ~= nil

		require("input").setCursor(var_21_34 and var_0_2.cursors.hand or var_0_2.cursors.arrow)
	end
end

local var_0_78 = {
	grip = {
		0.92,
		0.78,
		0.42
	},
	inst = {
		0.48,
		0.86,
		0.66
	},
	show = {
		0.78,
		0.62,
		0.94
	},
	pantry = {
		0.9,
		0.58,
		0.34
	},
	deep = {
		0.36,
		0.56,
		0.96
	},
	stick = {
		0.96,
		0.52,
		0.7
	},
	voucher = var_0_0.VOUCHER,
	auto = var_0_0.STEEL,
	root = {
		0.86,
		0.83,
		0.72
	},
	line = {
		0.58,
		0.66,
		0.82
	}
}

local function var_0_79(arg_22_0)
	return var_0_78[arg_22_0] or var_0_0.INK
end

local function var_0_80(arg_23_0, arg_23_1)
	return arg_23_0:byte(1) * arg_23_1 + arg_23_0:byte(-1) * 7 + #arg_23_0 * 13
end

local function var_0_81(arg_24_0, arg_24_1)
	local var_24_0 = arg_24_0 * 2
	local var_24_1 = arg_24_1.tl or 0
	local var_24_2 = arg_24_1.tr or 0
	local var_24_3 = arg_24_1.br or 0
	local var_24_4 = arg_24_1.bl or 0
	local var_24_5 = {}

	local function var_24_6(arg_25_0, arg_25_1)
		var_24_5[#var_24_5 + 1] = arg_25_0 - arg_24_0
		var_24_5[#var_24_5 + 1] = arg_25_1 - arg_24_0
	end

	if var_24_1 > 0 then
		var_24_6(var_24_1, 0)
	else
		var_24_6(0, 0)
	end

	if var_24_2 > 0 then
		var_24_6(var_24_0 - var_24_2, 0)
		var_24_6(var_24_0, var_24_2)
	else
		var_24_6(var_24_0, 0)
	end

	if var_24_3 > 0 then
		var_24_6(var_24_0, var_24_0 - var_24_3)
		var_24_6(var_24_0 - var_24_3, var_24_0)
	else
		var_24_6(var_24_0, var_24_0)
	end

	if var_24_4 > 0 then
		var_24_6(var_24_4, var_24_0)
		var_24_6(0, var_24_0 - var_24_4)
	else
		var_24_6(0, var_24_0)
	end

	if var_24_1 > 0 then
		var_24_6(0, var_24_1)
	end

	return var_24_5
end

local function var_0_82(arg_26_0, arg_26_1)
	arg_26_1 = arg_26_1 or var_0_74(arg_26_0)

	local var_26_0 = love.timer.getTime()
	local var_26_1 = var_0_29 == arg_26_0.id and var_26_0 < var_0_28 and (var_0_28 - var_26_0) / var_0_53 or 0
	local var_26_2 = 0

	if var_26_1 > 0 then
		var_26_2 = math.sin((1 - var_26_1) * math.pi * 6) * 7 * var_26_1
	end

	local var_26_3 = arg_26_1 < 1 and var_0_0.easeOutBack(arg_26_1, var_0_50) or 1
	local var_26_4 = 1
	local var_26_5 = 1
	local var_26_6 = arg_26_0._buyAt and (var_0_21 - arg_26_0._buyAt) / var_0_54.POP_TIME

	if var_26_6 and var_26_6 < 1 then
		local var_26_7 = (arg_26_0._buyMax and var_0_54.MAX_POP or var_0_54.POP) * (1 - var_26_6)^2 * math.cos(var_26_6 * 9)

		var_26_4, var_26_5 = 1 + var_26_7, 1 - var_26_7 * 0.5
	end

	local var_26_8 = arg_26_0._spring and arg_26_0._spring.hoverT or 0
	local var_26_9 = arg_26_0._spring and arg_26_0._spring.tilt or 0
	local var_26_10 = (1 - var_26_8) * arg_26_1
	local var_26_11 = var_26_9 + var_0_14 * math.sin(var_0_21 * arg_26_0._idleSpeed + arg_26_0._idlePhase) * var_26_10
	local var_26_12 = var_0_16 * math.sin(var_0_21 * arg_26_0._idleSpeed * 0.7 + arg_26_0._idlePhase * 1.3) * var_26_10 * var_0_30.zoom
	local var_26_13 = var_26_3 * (1 + var_26_8 * 0.08) * var_0_30.zoom

	return arg_26_0.x + var_26_2, arg_26_0.y + var_26_12, var_26_11, var_26_13 * var_26_4, var_26_13 * var_26_5
end

local var_0_83 = {
	GAP = 5,
	TUCK = 2,
	DASH = 8
}

local function var_0_84(arg_27_0, arg_27_1, arg_27_2)
	local var_27_0 = var_0_36(arg_27_0) / 2

	if arg_27_0.chamfer then
		local var_27_1 = arg_27_0._chamferPoly

		if not var_27_1 then
			var_27_1 = var_0_81(var_27_0, arg_27_0.chamfer)
			arg_27_0._chamferPoly = var_27_1
		end

		local var_27_2 = math.huge
		local var_27_3 = #var_27_1

		for iter_27_0 = 1, var_27_3, 2 do
			local var_27_4 = var_27_3 < iter_27_0 + 2 and 1 or iter_27_0 + 2
			local var_27_5 = var_27_1[iter_27_0]
			local var_27_6 = var_27_1[iter_27_0 + 1]
			local var_27_7 = var_27_1[var_27_4 + 1] - var_27_6
			local var_27_8 = var_27_5 - var_27_1[var_27_4]
			local var_27_9 = var_27_7 * var_27_5 + var_27_8 * var_27_6

			if var_27_9 < 0 then
				var_27_7, var_27_8, var_27_9 = -var_27_7, -var_27_8, -var_27_9
			end

			local var_27_10 = var_27_7 * arg_27_1 + var_27_8 * arg_27_2

			if var_27_10 > 1e-09 and var_27_2 > var_27_9 / var_27_10 then
				var_27_2 = var_27_9 / var_27_10
			end
		end

		if var_27_2 < math.huge then
			return var_27_2
		end
	end

	return var_27_0 / math.max(math.abs(arg_27_1), math.abs(arg_27_2))
end

local function var_0_85(arg_28_0, arg_28_1, arg_28_2, arg_28_3, arg_28_4, arg_28_5, arg_28_6, arg_28_7)
	local var_28_0 = arg_28_6 - arg_28_1
	local var_28_1 = arg_28_7 - arg_28_2
	local var_28_2 = math.sqrt(var_28_0 * var_28_0 + var_28_1 * var_28_1)

	if var_28_2 < 0.001 or arg_28_4 < 0.0001 or arg_28_5 < 0.0001 then
		return arg_28_1, arg_28_2
	end

	local var_28_3 = var_28_0 / var_28_2
	local var_28_4 = var_28_1 / var_28_2
	local var_28_5 = math.cos(arg_28_3)
	local var_28_6 = math.sin(arg_28_3)
	local var_28_7 = var_0_84(arg_28_0, (var_28_3 * var_28_5 + var_28_4 * var_28_6) / arg_28_4, (var_28_4 * var_28_5 - var_28_3 * var_28_6) / arg_28_5)
	local var_28_8 = math.max(0, var_28_7 - var_0_83.TUCK * var_0_30.zoom)

	return arg_28_1 + var_28_3 * var_28_8, arg_28_2 + var_28_4 * var_28_8
end

local function var_0_86(arg_29_0, arg_29_1, arg_29_2, arg_29_3)
	local var_29_0, var_29_1, var_29_2, var_29_3, var_29_4 = var_0_82(arg_29_0)
	local var_29_5, var_29_6, var_29_7, var_29_8, var_29_9 = var_0_82(arg_29_1)
	local var_29_10, var_29_11 = var_0_85(arg_29_0, var_29_0, var_29_1, var_29_2, var_29_3, var_29_4, var_29_5, var_29_6)
	local var_29_12, var_29_13 = var_0_85(arg_29_1, var_29_5, var_29_6, var_29_7, var_29_8, var_29_9, var_29_0, var_29_1)
	local var_29_14 = var_29_12 - var_29_10
	local var_29_15 = var_29_13 - var_29_11
	local var_29_16 = math.sqrt(var_29_14 * var_29_14 + var_29_15 * var_29_15)

	if var_29_16 < 0.5 then
		return
	end

	local var_29_17 = arg_29_3 and arg_29_3 < 1 and var_0_0.easeOutQuad(arg_29_3) or 1

	math.randomseed(math.floor(arg_29_0.wx) * 7 + math.floor(arg_29_1.wy) + 13)

	if arg_29_2 then
		var_0_0.setColor(var_0_38, 0.72)
		love.graphics.setLineWidth(2.4)
		var_0_1.sketchLine(var_29_10, var_29_11, var_29_10 + var_29_14 * var_29_17, var_29_11 + var_29_15 * var_29_17, 0.4, 2)
	else
		local var_29_18 = var_0_7.nextCost(arg_29_1)
		local var_29_19 = (arg_29_1.notInDemo or not var_0_12(arg_29_1)) and "locked" or not var_0_7.levelOk(arg_29_1) and "early" or var_29_18 and not var_0_7.affordable(arg_29_1, var_29_18) and "costly" or "buy"
		local var_29_20 = var_0_37[var_29_19]

		if var_29_19 == "costly" then
			var_0_0.setColor(var_0_0.BAD, 0.92 * var_29_20)
			love.graphics.setLineWidth(1.8)
		elseif var_29_19 == "buy" then
			var_0_0.setInk(0.6 * var_29_20)
			love.graphics.setLineWidth(1.6)
		else
			var_0_0.setInk(0.8 * var_29_20)
			love.graphics.setLineWidth(1.4)
		end

		local var_29_21 = var_0_30.zoom
		local var_29_22, var_29_23 = var_0_85(arg_29_0, arg_29_0.x, arg_29_0.y, 0, var_29_21, var_29_21, arg_29_1.x, arg_29_1.y)
		local var_29_24, var_29_25 = var_0_85(arg_29_1, arg_29_1.x, arg_29_1.y, 0, var_29_21, var_29_21, arg_29_0.x, arg_29_0.y)
		local var_29_26 = math.sqrt((var_29_24 - var_29_22)^2 + (var_29_25 - var_29_23)^2)
		local var_29_27 = math.max(1, math.floor((var_29_26 + var_0_83.GAP) / (var_0_83.DASH + var_0_83.GAP) + 0.5))
		local var_29_28 = var_29_16 / (var_29_27 * var_0_83.DASH + (var_29_27 - 1) * var_0_83.GAP)
		local var_29_29 = var_0_83.DASH * var_29_28
		local var_29_30 = (var_0_83.DASH + var_0_83.GAP) * var_29_28
		local var_29_31 = var_29_14 / var_29_16
		local var_29_32 = var_29_15 / var_29_16
		local var_29_33 = var_29_16 * var_29_17
		local var_29_34 = 0

		while var_29_34 < var_29_33 do
			local var_29_35 = math.min(var_29_34 + var_29_29, var_29_33)

			var_0_1.roughLine(var_29_10 + var_29_31 * var_29_34, var_29_11 + var_29_32 * var_29_34, var_29_10 + var_29_31 * var_29_35, var_29_11 + var_29_32 * var_29_35, 0.4)

			var_29_34 = var_29_34 + var_29_30
		end
	end

	love.graphics.setLineWidth(1.6)
end

local function var_0_87(arg_30_0)
	if arg_30_0.notInDemo then
		return true
	end

	if var_0_7.isOwned(arg_30_0.id) then
		return false
	end

	return not var_0_12(arg_30_0) or not var_0_7.levelOk(arg_30_0)
end

local function var_0_88(arg_31_0, arg_31_1)
	love.graphics.setColor(var_0_38[1] + (var_0_0.GOLD[1] - var_0_38[1]) * arg_31_0, var_0_38[2] + (var_0_0.GOLD[2] - var_0_38[2]) * arg_31_0, var_0_38[3] + (var_0_0.GOLD[3] - var_0_38[3]) * arg_31_0, arg_31_1)
end

local function var_0_89(arg_32_0, arg_32_1, arg_32_2, arg_32_3)
	if arg_32_1 == "owned" then
		local var_32_0 = arg_32_0._buyMax and arg_32_0._buyAt and (var_0_21 - arg_32_0._buyAt) / var_0_54.GOLD
		local var_32_1 = var_32_0 and var_32_0 < 1 and (1 - var_32_0)^2 or 0

		var_0_88(var_32_1, arg_32_3)
		love.graphics.setLineWidth(2.6 + 2 * var_32_1)
	elseif arg_32_1 == "buy" then
		var_0_0.setInk((arg_32_2 and 1 or 0.9) * arg_32_3)
		love.graphics.setLineWidth(2.4)
	elseif arg_32_1 == "costly" then
		var_0_0.setColor(var_0_0.BAD, (arg_32_2 and 1 or 0.92) * arg_32_3)
		love.graphics.setLineWidth(2)
	else
		var_0_0.setInk((arg_32_2 and 0.8 or 0.6) * arg_32_3)
		love.graphics.setLineWidth(1.8)
	end
end

local function var_0_90(arg_33_0, arg_33_1, arg_33_2)
	if arg_33_0._rungPath then
		return arg_33_0._rungPath
	end

	local var_33_0 = arg_33_1 or {
		-arg_33_2,
		-arg_33_2,
		arg_33_2,
		-arg_33_2,
		arg_33_2,
		arg_33_2,
		-arg_33_2,
		arg_33_2
	}
	local var_33_1 = {
		0
	}
	local var_33_2 = 0

	for iter_33_0 = 1, #var_33_0, 2 do
		local var_33_3 = iter_33_0 + 2 > #var_33_0 and 1 or iter_33_0 + 2

		var_33_2 = var_33_2 + math.sqrt((var_33_0[var_33_3] - var_33_0[iter_33_0])^2 + (var_33_0[var_33_3 + 1] - var_33_0[iter_33_0 + 1])^2)
		var_33_1[#var_33_1 + 1] = var_33_2
	end

	arg_33_0._rungPath = {
		pts = var_33_0,
		cum = var_33_1,
		total = var_33_2,
		top = -var_33_0[1]
	}

	return arg_33_0._rungPath
end

local function var_0_91(arg_34_0, arg_34_1)
	arg_34_1 = arg_34_1 % arg_34_0.total

	local var_34_0 = 1

	while arg_34_1 >= arg_34_0.cum[var_34_0 + 1] do
		var_34_0 = var_34_0 + 1
	end

	local var_34_1 = 2 * var_34_0 - 1
	local var_34_2 = var_34_1 + 2 > #arg_34_0.pts and 1 or var_34_1 + 2
	local var_34_3 = (arg_34_1 - arg_34_0.cum[var_34_0]) / (arg_34_0.cum[var_34_0 + 1] - arg_34_0.cum[var_34_0])

	return arg_34_0.pts[var_34_1] + (arg_34_0.pts[var_34_2] - arg_34_0.pts[var_34_1]) * var_34_3, arg_34_0.pts[var_34_1 + 1] + (arg_34_0.pts[var_34_2 + 1] - arg_34_0.pts[var_34_1 + 1]) * var_34_3, var_34_0
end

local function var_0_92(arg_35_0, arg_35_1, arg_35_2, arg_35_3)
	local var_35_0 = arg_35_1

	for iter_35_0 = 1, #arg_35_0.pts / 2 + 2 do
		if var_35_0 >= arg_35_2 - 1e-06 then
			break
		end

		local var_35_1, var_35_2, var_35_3 = var_0_91(arg_35_0, var_35_0)
		local var_35_4 = math.min(arg_35_2, var_35_0 - var_35_0 % arg_35_0.total + arg_35_0.cum[var_35_3 + 1])
		local var_35_5, var_35_6 = var_0_91(arg_35_0, var_35_4)

		var_0_1.roughLine(var_35_1, var_35_2, var_35_5, var_35_6, arg_35_3)

		var_35_0 = var_35_4
	end
end

local function var_0_93(arg_36_0, arg_36_1, arg_36_2, arg_36_3, arg_36_4, arg_36_5)
	local var_36_0 = var_0_90(arg_36_0, arg_36_1, arg_36_2)
	local var_36_1 = var_36_0.total / arg_36_0.rungs
	local var_36_2 = var_36_1 - math.min(var_0_56.GAP, var_36_1 * 0.3)
	local var_36_3 = var_0_7.rungs(arg_36_0.id)
	local var_36_4 = arg_36_0._buyAt and var_0_21 - arg_36_0._buyAt or math.huge

	var_0_0.setColor(var_0_56.TRACK, arg_36_5)
	love.graphics.setLineWidth(var_0_56.TRACK_W)
	var_0_92(var_36_0, 0, var_36_0.total, 0)

	for iter_36_0 = 1, arg_36_0.rungs do
		local var_36_5 = (var_36_0.top + (iter_36_0 - 1) * var_36_1 - var_36_2 / 2) % var_36_0.total

		if iter_36_0 <= var_36_3 then
			local var_36_6 = arg_36_0._buyMax and var_0_54.GOLD or iter_36_0 == var_36_3 and var_0_56.FLASH or 0
			local var_36_7 = var_36_4 < var_36_6 and (1 - var_36_4 / var_36_6)^2 or 0

			var_0_88(var_36_7, arg_36_5)
			love.graphics.setLineWidth(2.6 + 2 * var_36_7)
		else
			var_0_89(arg_36_0, arg_36_3, arg_36_4, arg_36_5)
		end

		var_0_92(var_36_0, var_36_5, var_36_5 + var_36_2, 0.4)
		var_0_92(var_36_0, var_36_5, var_36_5 + var_36_2, 0.4)
	end
end

local function var_0_94(arg_37_0)
	local var_37_0 = var_0_74(arg_37_0)

	if var_37_0 <= 0 then
		return
	end

	local var_37_1 = var_0_7.isMaxed(arg_37_0)
	local var_37_2 = var_0_7.nextCost(arg_37_0)
	local var_37_3 = var_37_1 or var_37_2 and var_0_7.affordable(arg_37_0, var_37_2)
	local var_37_4 = var_0_24 == arg_37_0.id and var_37_0 >= 1
	local var_37_5 = var_37_1 and "owned" or (arg_37_0.notInDemo or not var_0_12(arg_37_0)) and "locked" or not var_0_7.levelOk(arg_37_0) and "early" or not var_37_3 and "costly" or "buy"
	local var_37_6 = var_0_87(arg_37_0)
	local var_37_7 = var_0_37[var_37_5]
	local var_37_8, var_37_9, var_37_10, var_37_11, var_37_12 = var_0_82(arg_37_0, var_37_0)

	love.graphics.push()
	love.graphics.translate(var_37_8, var_37_9)
	love.graphics.rotate(var_37_10)
	love.graphics.scale(var_37_11, var_37_12)

	local var_37_13 = var_0_36(arg_37_0)
	local var_37_14 = var_37_13 / 2
	local var_37_15

	if arg_37_0.chamfer then
		var_37_15 = arg_37_0._chamferPoly

		if not var_37_15 then
			var_37_15 = var_0_81(var_37_14, arg_37_0.chamfer)
			arg_37_0._chamferPoly = var_37_15
		end
	end

	if not var_37_6 and var_0_7.isFresh(arg_37_0) then
		local var_37_16 = var_0_2.images.newFish

		if var_37_16 then
			local var_37_17, var_37_18 = var_37_16:getDimensions()
			local var_37_19 = var_37_13 * var_0_35 / math.max(var_37_17, var_37_18) * (1 + 0.05 * math.sin(var_0_21 * 4))

			love.graphics.setColor(1, 1, 1, var_37_7)
			love.graphics.draw(var_37_16, 0, 0, var_0_21 * 0.6 - var_37_10, var_37_19, var_37_19, var_37_17 / 2, var_37_18 / 2)
		end
	end

	local var_37_20 = var_0_79(arg_37_0.arm)

	local function var_37_21()
		if var_37_15 then
			love.graphics.polygon("fill", var_37_15)
		else
			love.graphics.rectangle("fill", -var_37_14, -var_37_14, var_37_13, var_37_13, 5, 5)
		end
	end

	local function var_37_22()
		love.graphics.setColor(var_37_20[1] * var_0_39, var_37_20[2] * var_0_39, var_37_20[3] * var_0_39, var_37_7)
	end

	local var_37_23 = var_37_5 == "owned" and arg_37_0._buyMax and arg_37_0._buyAt and (var_0_21 - arg_37_0._buyAt) / var_0_54.POUR
	local var_37_24 = var_37_23 and var_37_23 < 1

	if var_37_5 == "owned" and not var_37_24 then
		var_37_22()
	else
		var_0_0.setColor(var_0_0.INK_FILL, var_37_7)
	end

	var_37_21()

	if var_37_24 then
		local var_37_25 = var_37_13 * var_0_0.easeOutQuad(math.max(0, var_37_23))

		love.graphics.stencil(function()
			love.graphics.rectangle("fill", -var_37_14, var_37_14 - var_37_25, var_37_13, var_37_25)
		end, "replace", 1)
		love.graphics.setStencilTest("greater", 0)
		var_37_22()
		var_37_21()
		love.graphics.setStencilTest()
	end

	if arg_37_0.icon and not var_37_6 then
		local var_37_26 = var_0_2.images.upgradeIcons[arg_37_0.icon]

		if var_37_26 then
			love.graphics.stencil(function()
				if var_37_15 then
					love.graphics.polygon("fill", var_37_15)
				else
					love.graphics.rectangle("fill", -var_37_14, -var_37_14, var_37_13, var_37_13, 5, 5)
				end
			end, "replace", 1)
			love.graphics.setStencilTest("greater", 0)
			love.graphics.setColor(1, 1, 1, var_37_7)
			love.graphics.draw(var_37_26, -var_37_14, -var_37_14, 0, var_37_13 / var_37_26:getWidth(), var_37_13 / var_37_26:getHeight())
			love.graphics.setStencilTest()
		end
	end

	math.randomseed(var_0_80(arg_37_0.id, 31) + (var_37_1 and 2 or 1))

	if arg_37_0.ladder and not var_37_6 then
		var_0_93(arg_37_0, var_37_15, var_37_14, var_37_5, var_37_4, var_37_7)
	else
		var_0_89(arg_37_0, var_37_5, var_37_4, var_37_7)

		if var_37_15 then
			for iter_37_0 = 1, 2 do
				for iter_37_1 = 1, #var_37_15 - 2, 2 do
					var_0_1.roughLine(var_37_15[iter_37_1], var_37_15[iter_37_1 + 1], var_37_15[iter_37_1 + 2], var_37_15[iter_37_1 + 3], 0.4)
				end

				var_0_1.roughLine(var_37_15[#var_37_15 - 1], var_37_15[#var_37_15], var_37_15[1], var_37_15[2], 0.4)
			end
		else
			var_0_1.sketchRect(-var_37_14, -var_37_14, var_37_13, var_37_13, 0.4, 2)
		end
	end

	love.graphics.setLineWidth(1.6)

	local var_37_27 = var_0_2.fonts

	if var_37_6 then
		local var_37_28 = var_0_2.images.lock
		local var_37_29 = var_37_13 * 0.5 / var_37_28:getHeight()

		love.graphics.setColor(1, 1, 1, math.min(1, var_37_7 * 1.6))
		love.graphics.draw(var_37_28, 0, 0, 0, var_37_29, var_37_29, var_37_28:getWidth() / 2, var_37_28:getHeight() / 2)
		love.graphics.pop()

		return
	elseif not arg_37_0.icon then
		love.graphics.setFont(var_37_27.tiny)

		if var_37_5 == "owned" then
			love.graphics.setColor(var_37_20[1], var_37_20[2], var_37_20[3], var_37_7)
		else
			var_0_0.setInk(0.95 * var_37_7)
		end

		local var_37_30 = arg_37_0.short or arg_37_0.name
		local var_37_31 = var_37_27.tiny:getWidth(var_37_30)

		love.graphics.print(var_37_30, -var_37_31 / 2, -var_37_27.tiny:getHeight() / 2)
	end

	love.graphics.pop()
end

local var_0_95 = {
	LABEL_GAP = 40,
	STRIP_Y = 24
}

local function var_0_96()
	return require("scenes.game").cashPanelRect()
end

local function var_0_97()
	local var_43_0, var_43_1, var_43_2 = var_0_96()
	local var_43_3 = var_43_0 + var_43_2 + var_0_95.LABEL_GAP

	return var_43_3, var_0_95.STRIP_Y, var_0_17 - 32 - var_43_3, var_0_57.TOP - var_0_95.STRIP_Y
end

local function var_0_98()
	require("cashchip").draw(var_0_96())
end

local var_0_99 = {
	0.5,
	0.84,
	0.62
}
local var_0_100 = {
	1,
	1,
	1
}
local var_0_101 = {
	0.06,
	0.09,
	0.12
}
local var_0_102 = {
	var_0_0.INK[1],
	var_0_0.INK[2],
	var_0_0.INK[3],
	0.85
}
local var_0_103 = {
	var_0_0.COUNT[1],
	var_0_0.COUNT[2],
	var_0_0.COUNT[3],
	1
}
local var_0_104 = {
	var_0_0.LUCK[1],
	var_0_0.LUCK[2],
	var_0_0.LUCK[3],
	1
}
local var_0_105 = {
	voucher = {
		name = "tree.voucher_name",
		ink = {
			var_0_0.VOUCHER[1],
			var_0_0.VOUCHER[2],
			var_0_0.VOUCHER[3],
			1
		},
		tab = var_0_0.VOUCHER,
		desc = function()
			return var_0_10("tree.voucher_desc")
		end
	},
	gilded = {
		name = "odds.gilded_title",
		ink = {
			var_0_0.GOLD[1],
			var_0_0.GOLD[2],
			var_0_0.GOLD[3],
			1
		},
		tab = {
			0.9,
			0.68,
			0.2
		},
		desc = function()
			return var_0_10("tree.gilded_desc", string.format("%gx", require("gilding").PREMIUM_JACKPOT_MULT))
		end
	},
	lucky = {
		name = "tree.lucky_name",
		ink = {
			1,
			0.62,
			0.22,
			1
		},
		tab = {
			0.92,
			0.5,
			0.16
		},
		desc = function()
			return var_0_10("tree.lucky_desc", math.floor(var_0_7.DOUBLE_FLIP_ODDS * 100 + 0.5) .. "%")
		end
	}
}
local var_0_106 = {}

local function var_0_107(arg_48_0)
	local var_48_0 = var_0_106[arg_48_0]

	if var_48_0 then
		return var_48_0[1], var_48_0[2]
	end

	local var_48_1 = {}
	local var_48_2 = {}
	local var_48_3 = 1

	while var_48_3 <= #arg_48_0 do
		local var_48_4 = arg_48_0:find("{", var_48_3, true)
		local var_48_5 = var_48_4 and arg_48_0:find("}", var_48_4 + 1, true)

		if not var_48_4 or not var_48_5 then
			var_48_1[#var_48_1 + 1], var_48_1[#var_48_1 + 2] = var_0_102, arg_48_0:sub(var_48_3)
			var_48_2[#var_48_2 + 1] = arg_48_0:sub(var_48_3)

			break
		end

		if var_48_3 < var_48_4 then
			var_48_1[#var_48_1 + 1], var_48_1[#var_48_1 + 2] = var_0_102, arg_48_0:sub(var_48_3, var_48_4 - 1)
			var_48_2[#var_48_2 + 1] = arg_48_0:sub(var_48_3, var_48_4 - 1)
		end

		local var_48_6 = arg_48_0:sub(var_48_4 + 1, var_48_5 - 1)
		local var_48_7 = var_0_103
		local var_48_8, var_48_9 = var_48_6:match("^(%a+):(.*)$")

		if var_48_8 == "luck" then
			var_48_7, var_48_6 = var_0_104, var_48_9
		elseif var_48_8 and var_0_105[var_48_8] then
			var_48_7, var_48_6 = var_0_105[var_48_8].ink, var_48_9
		end

		var_48_1[#var_48_1 + 1], var_48_1[#var_48_1 + 2] = var_48_7, var_48_6
		var_48_2[#var_48_2 + 1] = var_48_6
		var_48_3 = var_48_5 + 1
	end

	local var_48_10 = table.concat(var_48_2)

	var_0_106[arg_48_0] = {
		var_48_1,
		var_48_10
	}

	return var_48_1, var_48_10
end

local var_0_108 = {}
local var_0_109 = {}
local var_0_110 = {}

var_0_9.onChange(function()
	var_0_109, var_0_110 = {}, {}
end)

local var_0_111 = {
	GAP = 4,
	H = 1.3,
	SHINE = {
		rainbow = true
	}
}

local function var_0_112()
	if not var_0_24 then
		return
	end

	local var_50_0 = var_0_7.byId[var_0_24]

	if not var_50_0 then
		return
	end

	local var_50_1 = var_0_2.fonts
	local var_50_2 = 12
	local var_50_3 = var_0_87(var_50_0)
	local var_50_4 = var_50_0.desc

	if var_50_0.fmt then
		local var_50_5, var_50_6 = var_0_7.effectPair(var_50_0)
		local var_50_7 = var_0_7.rungs(var_50_0.id)

		if var_0_7.isMaxed(var_50_0) then
			var_50_4 = var_50_0.fmt(var_50_5)
		elseif var_50_7 == 0 then
			var_50_4 = var_50_0.fmt(var_50_6)
		else
			local var_50_8 = var_50_0.fmt(var_50_5):match("{(.-)}")

			var_50_4 = var_50_0.fmt(var_50_6)

			if var_50_8 then
				var_50_4 = var_50_4:gsub("{(.-)}", function(arg_51_0)
					return "{" .. var_50_8 .. " › " .. arg_51_0 .. "}"
				end, 1)
			end
		end
	end

	local var_50_9 = var_50_0.name
	local var_50_10 = var_50_0.ladder and var_0_7.rungs(var_50_0.id) or 0

	if var_50_10 > 0 then
		local var_50_11 = {
			"I",
			"II",
			"III",
			"IV",
			"V",
			"VI",
			"VII",
			"VIII",
			"IX",
			"X"
		}

		var_50_9 = var_50_9 .. " " .. (var_50_11[var_50_10] or tostring(var_50_10))
	end

	if var_50_3 then
		var_50_9 = var_0_10("tree.locked")

		if var_50_0.notInDemo then
			var_50_4 = var_0_10("tree.locked_demo")
		elseif var_0_12(var_50_0) then
			var_50_4 = var_0_10("tree.locked_level", var_0_7.nextLevel(var_50_0))
		else
			var_50_4 = var_0_10("tree.locked_parent")
		end
	end

	local var_50_12 = var_50_1.small:getHeight() + 10
	local var_50_13 = var_50_1.small:getWidth(var_50_9) + 24
	local var_50_14 = math.max(204, var_50_13 + var_50_2 * 2)
	local var_50_15 = var_0_7.isMaxed(var_50_0)
	local var_50_16 = var_0_7.nextCost(var_50_0)
	local var_50_17 = var_50_14 - var_50_2 * 2
	local var_50_18 = var_0_108[var_50_4]

	if not var_50_18 then
		local var_50_19, var_50_20 = var_0_107(var_50_4)
		local var_50_21, var_50_22 = var_50_1.small:getWrap(var_50_20, var_50_17)

		var_50_18 = math.max(1, #var_50_22) * var_50_1.small:getHeight()
		var_0_108[var_50_4] = var_50_18
	end

	local var_50_23 = var_50_12 / 2 + 8 + var_50_18 + (var_50_2 + 8)
	local var_50_24
	local var_50_25
	local var_50_26

	if var_50_0.notInDemo then
		var_50_24, var_50_25 = var_0_10("tree.not_in_demo"), var_0_0.BAD
	elseif var_50_3 and var_0_12(var_50_0) then
		var_50_24, var_50_25 = var_0_10("tree.need_level", var_0_7.nextLevel(var_50_0)), var_0_0.BAD
	elseif var_50_3 then
		var_50_24, var_50_25 = var_0_10("tree.locked"), var_0_0.BAD
	elseif var_50_15 then
		var_50_24, var_50_25 = var_0_10(var_50_0.rungs > 1 and "tree.maxed" or "tree.owned"), var_0_0.GOOD
	elseif not var_0_7.levelOk(var_50_0) then
		var_50_24, var_50_25 = var_0_10("tree.need_level", var_0_7.nextLevel(var_50_0)), var_0_0.BAD
	elseif var_50_16 == 0 then
		var_50_24, var_50_25 = var_0_10("tree.free"), var_0_0.GOOD
	else
		local var_50_27 = var_0_7.isVoucherPriced(var_50_0)

		if var_50_27 then
			var_50_24, var_50_26 = tostring(var_50_16), var_0_2.images.prestigeTicket
		else
			local var_50_28 = var_0_7.isPearlPriced(var_50_0) and var_0_110 or var_0_109

			var_50_24 = var_50_28[var_50_16]

			if not var_50_24 then
				var_50_24 = var_0_7.priceLabel(var_50_0, var_50_16)
				var_50_28[var_50_16] = var_50_24
			end
		end

		var_50_25 = var_0_7.affordable(var_50_0, var_50_16) and (var_50_27 and var_0_0.VOUCHER or var_0_0.GOLD) or var_0_0.BAD
	end

	love.graphics.setFont(var_50_1.small)

	local var_50_29 = var_50_1.small:getHeight() + 12
	local var_50_30
	local var_50_31 = 1
	local var_50_32 = 0

	if var_50_26 then
		var_50_30 = var_0_2.spriteBounds[var_50_26] or {
			y = 0,
			x = 0,
			w = var_50_26:getWidth(),
			h = var_50_26:getHeight()
		}
		var_50_31 = var_50_1.small:getHeight() * var_0_111.H / math.max(var_50_30.w, var_50_30.h)
		var_50_32 = var_0_111.GAP + var_50_30.w * var_50_31
	end

	local var_50_33 = var_50_1.small:getWidth(var_50_24) + var_50_32 + 28
	local var_50_34 = 10
	local var_50_35
	local var_50_36
	local var_50_37 = 0

	for iter_50_0 in var_50_4:gmatch("{(%a+):") do
		if var_0_105[iter_50_0] then
			var_50_35 = var_0_105[iter_50_0]

			break
		end
	end

	if var_50_35 then
		var_50_36 = var_50_35.desc()

		local var_50_38, var_50_39 = var_0_107(var_50_36)
		local var_50_40, var_50_41 = var_50_1.small:getWrap(var_50_39, var_50_17)

		var_50_37 = var_50_12 / 2 + 8 + math.max(1, #var_50_41) * var_50_1.small:getHeight() + var_50_2
	end

	local var_50_42 = var_50_14 + (var_50_36 and var_50_34 + var_50_14 or 0)
	local var_50_43 = math.max(var_50_23 + var_50_29 / 2, var_50_37)
	local var_50_44 = 22
	local var_50_45 = 20
	local var_50_46 = var_0_19.x + var_50_44

	if var_50_46 + var_50_42 > var_0_17 - 24 then
		var_50_46 = var_0_19.x - var_50_44 - var_50_42
	end

	local var_50_47 = var_0_0.clamp(var_50_46, 24, var_0_17 - var_50_42 - 24)
	local var_50_48 = var_0_19.y + var_50_45 + var_50_12 / 2
	local var_50_49 = false

	if var_50_48 + var_50_43 > var_0_18 - 70 then
		var_50_48 = var_0_19.y - var_50_45 - var_50_43 + var_50_29 / 2
		var_50_49 = true
	end

	local var_50_50 = math.max(var_50_12 / 2 + 8, var_50_48)
	local var_50_51 = var_0_0.clamp((love.timer.getTime() - (var_0_25 or 0)) / var_0_26, 0, 1)
	local var_50_52 = var_0_0.easeOutBack(var_50_51, 1.9)
	local var_50_53 = (1 - var_50_51) * (var_50_49 and 8 or -8)
	local var_50_54 = var_50_47 + var_50_14 / 2
	local var_50_55 = var_50_50 + var_50_23 / 2

	love.graphics.push()
	love.graphics.translate(var_50_54, var_50_55 + var_50_53)
	love.graphics.scale(var_50_52, var_50_52)
	love.graphics.translate(-var_50_54, -var_50_55)
	var_0_0.setColor(var_0_0.INK_FILL, 0.97)
	love.graphics.rectangle("fill", var_50_47, var_50_50, var_50_14, var_50_23)
	math.randomseed(var_0_80(var_50_0.id, 47))
	var_0_0.setInk(0.7)
	love.graphics.setLineWidth(2)
	var_0_1.sketchRect(var_50_47, var_50_50, var_50_14, var_50_23, 0.45, 2)
	love.graphics.setLineWidth(1.6)
	love.graphics.setFont(var_50_1.small)
	love.graphics.setColor(1, 1, 1, 1)

	local var_50_56 = var_50_50 + var_50_12 / 2 + 8

	love.graphics.printf(var_0_107(var_50_4), var_50_47 + var_50_2, var_50_56, var_50_17, "center")

	local var_50_57 = var_50_47 + var_50_2
	local var_50_58 = var_50_50 - var_50_12 / 2

	var_0_0.setColor(var_0_99, 1)
	love.graphics.rectangle("fill", var_50_57, var_50_58, var_50_13, var_50_12)
	math.randomseed(var_0_80(var_50_0.id, 61))
	var_0_0.setColor(var_0_99, 1)
	love.graphics.setLineWidth(1.8)
	var_0_1.sketchRect(var_50_57, var_50_58, var_50_13, var_50_12, 0.35, 2)
	love.graphics.setLineWidth(1.6)

	local var_50_59 = var_50_57 + (var_50_13 - var_50_1.small:getWidth(var_50_9)) / 2

	var_0_6.draw(var_50_9, var_50_1.small, var_50_59 + 1, var_50_58 + var_50_12 / 2 + 1, var_0_101, 0.55, 0.7)
	var_0_6.draw(var_50_9, var_50_1.small, var_50_59, var_50_58 + var_50_12 / 2, var_0_100, 1, 0.7)

	local var_50_60 = 12
	local var_50_61 = var_50_47 + var_50_14 - var_50_60 - var_50_33
	local var_50_62 = var_50_50 + var_50_23 - var_50_29 / 2

	var_0_0.setColor(var_0_0.INK_FILL, 1)
	love.graphics.rectangle("fill", var_50_61, var_50_62, var_50_33, var_50_29)
	math.randomseed(var_0_80(var_50_0.id, 53))
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.setLineWidth(2)
	var_0_1.sketchRect(var_50_61, var_50_62, var_50_33, var_50_29, 0.4, 2)
	love.graphics.setLineWidth(1.6)
	love.graphics.setFont(var_50_1.small)
	love.graphics.setColor(var_50_25[1], var_50_25[2], var_50_25[3], 1)

	if var_50_26 then
		local var_50_63 = var_50_1.small:getWidth(var_50_24)
		local var_50_64 = var_50_61 + (var_50_33 - var_50_63 - var_50_32) / 2
		local var_50_65 = var_50_62 + var_50_29 / 2

		love.graphics.print(var_50_24, var_50_64, var_50_65 - var_50_1.small:getHeight() / 2)
		love.graphics.setColor(1, 1, 1, 1)
		require("fish").drawTreatedArt(var_50_26, var_0_111.SHINE, 0, var_50_64 + var_50_63 + var_0_111.GAP + var_50_30.w * var_50_31 / 2, var_50_65, 0, var_50_31, var_50_31, var_50_30.x + var_50_30.w / 2, var_50_30.y + var_50_30.h / 2)
	else
		love.graphics.printf(var_50_24, var_50_61, var_50_62 + var_50_29 / 2 - var_50_1.small:getHeight() / 2, var_50_33, "center")
	end

	if var_50_35 then
		local var_50_66 = var_50_47 + var_50_14 + var_50_34
		local var_50_67 = var_50_50

		var_0_0.setColor(var_0_0.INK_FILL, 0.97)
		love.graphics.rectangle("fill", var_50_66, var_50_67, var_50_14, var_50_37)
		math.randomseed(var_0_80(var_50_0.id, 67))
		var_0_0.setInk(0.7)
		love.graphics.setLineWidth(2)
		var_0_1.sketchRect(var_50_66, var_50_67, var_50_14, var_50_37, 0.45, 2)
		love.graphics.setLineWidth(1.6)
		love.graphics.setFont(var_50_1.small)
		love.graphics.setColor(1, 1, 1, 1)
		love.graphics.printf(var_0_107(var_50_36), var_50_66 + var_50_2, var_50_67 + var_50_12 / 2 + 8, var_50_17, "center")

		local var_50_68 = var_0_10(var_50_35.name)
		local var_50_69 = var_50_1.small:getWidth(var_50_68) + 24
		local var_50_70 = var_50_66 + var_50_2
		local var_50_71 = var_50_67 - var_50_12 / 2

		var_0_0.setColor(var_50_35.tab, 1)
		love.graphics.rectangle("fill", var_50_70, var_50_71, var_50_69, var_50_12)
		math.randomseed(var_0_80(var_50_0.id, 73))
		love.graphics.setLineWidth(1.8)
		var_0_1.sketchRect(var_50_70, var_50_71, var_50_69, var_50_12, 0.35, 2)
		love.graphics.setLineWidth(1.6)
		var_0_6.draw(var_50_68, var_50_1.small, var_50_70 + 13, var_50_71 + var_50_12 / 2 + 1, var_0_101, 0.55, 0.7)
		var_0_6.draw(var_50_68, var_50_1.small, var_50_70 + 12, var_50_71 + var_50_12 / 2, var_0_100, 1, 0.7)
	end

	love.graphics.pop()
end

local var_0_113 = {}

local function var_0_114()
	local var_52_0, var_52_1, var_52_2, var_52_3 = var_0_58()
	local var_52_4 = require("deco")

	love.graphics.stencil(function()
		love.graphics.rectangle("fill", var_52_0, var_52_1, var_52_2, var_52_3)
	end, "replace", 1)
	love.graphics.setStencilTest("equal", 0)
	var_0_0.setColor(var_52_4.tableColor(), 1)
	love.graphics.rectangle("fill", 0, 0, var_0_17, var_0_18)
	require("patternfill").draw(var_0_2.images.cashPattern, var_0_113, "frame", 0, 0, var_0_17, var_0_18, 0.4)
	love.graphics.setStencilTest()
	love.graphics.setColor(0, 0, 0, 0.1)
	love.graphics.rectangle("fill", var_52_0, var_52_1, var_52_2, 10)
	love.graphics.rectangle("fill", var_52_0, var_52_1 + 10, 10, var_52_3 - 20)
	love.graphics.rectangle("fill", var_52_0 + var_52_2 - 10, var_52_1 + 10, 10, var_52_3 - 20)
	love.graphics.rectangle("fill", var_52_0, var_52_1 + var_52_3 - 10, var_52_2, 10)
	math.randomseed(817)
	var_0_0.setColor(var_52_4.edgeColor(), 1)
	love.graphics.setLineWidth(2)
	var_0_1.sketchRect(var_52_0, var_52_1, var_52_2, var_52_3, 0.5, 2)
	love.graphics.setLineWidth(1.6)
	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_11.wallWindow()
	if not var_0_17 then
		return nil
	end

	return var_0_58()
end

function var_0_11.draw()
	local var_55_0 = var_0_2.fonts

	var_0_71()
	var_0_69()
	var_0_4.setLogicalScissor(var_0_58())
	var_0_66()

	local var_55_1 = var_0_55 and (var_0_21 - var_0_55) / var_0_54.SHAKE_TIME
	local var_55_2 = var_55_1 and var_55_1 < 1

	if var_55_2 then
		local var_55_3 = var_0_54.SHAKE * (1 - var_55_1)^2

		love.graphics.push()
		love.graphics.translate(math.sin(var_0_21 * 70) * var_55_3, math.cos(var_0_21 * 83) * var_55_3 * 0.6)
	end

	for iter_55_0, iter_55_1 in ipairs(var_0_7.nodes) do
		local var_55_4 = var_0_74(iter_55_1)

		if var_55_4 > 0 then
			local var_55_5 = var_0_7.byId[iter_55_1.parent]

			if var_55_5 and var_55_5._shown then
				local var_55_6 = iter_55_1._linkAt and (var_0_21 - iter_55_1._linkAt) / var_0_54.LINK

				if var_55_6 and var_55_6 < 1 then
					var_0_86(var_55_5, iter_55_1, false, var_55_4)
					var_0_86(var_55_5, iter_55_1, true, math.max(0.001, var_55_6))
				else
					var_0_86(var_55_5, iter_55_1, var_0_7.isOwned(iter_55_1.id), var_55_4)
				end
			end

			local var_55_7 = iter_55_1.parent2 and var_0_7.byId[iter_55_1.parent2]

			if var_55_7 and var_55_7._shown then
				var_0_86(var_55_7, iter_55_1, var_0_7.isOwned(iter_55_1.id), var_55_4)
			end
		end
	end

	for iter_55_2, iter_55_3 in ipairs(var_0_7.nodes) do
		var_0_94(iter_55_3)
	end

	if var_55_2 then
		love.graphics.pop()
	end

	var_0_4.clearLogicalScissor()
	var_0_114()
	require("lvlpanel").drawContent(var_0_97())
	var_0_98()

	local var_55_8, var_55_9, var_55_10, var_55_11 = var_0_96()

	require("sellfeed").draw(var_55_8, var_55_9 + var_55_11 + 10)
	var_0_112()

	local var_55_12, var_55_13, var_55_14, var_55_15 = var_0_61()

	var_0_5.draw(var_0_22, var_55_12, var_55_13, var_55_14, var_55_15, 977)

	if require("input").mode() ~= "focus" then
		var_0_0.setInk(0.55)
		love.graphics.setFont(var_55_0.tiny)
		love.graphics.printf(var_0_10("tree.help_mouse"), 0, math.floor(var_0_18 - var_0_57.BOTTOM / 2 - var_55_0.tiny:getHeight() / 2), var_0_17, "center")
	end
end

function var_0_11.mousepressed(arg_56_0, arg_56_1, arg_56_2)
	if arg_56_2 ~= 1 then
		return
	end

	var_0_71()

	local var_56_0, var_56_1, var_56_2, var_56_3 = var_0_61()

	if var_0_5.hit(arg_56_0, arg_56_1, var_56_0, var_56_1, var_56_2, var_56_3) then
		var_0_23 = true

		return
	end

	var_0_31.candidate = true
	var_0_31.active = false
	var_0_31.id = var_0_77(arg_56_0, arg_56_1)
	var_0_31.sx, var_0_31.sy = arg_56_0, arg_56_1
	var_0_31.camX, var_0_31.camY = var_0_30.x, var_0_30.y
end

function var_0_11.mousereleased(arg_57_0, arg_57_1, arg_57_2)
	if arg_57_2 ~= 1 then
		return
	end

	if var_0_23 then
		local var_57_0, var_57_1, var_57_2, var_57_3 = var_0_61()
		local var_57_4 = var_0_5.hit(arg_57_0, arg_57_1, var_57_0, var_57_1, var_57_2, var_57_3) or var_0_22.hover

		var_0_23 = false

		if var_57_4 then
			var_0_22.action()
		end

		return
	end

	if var_0_31.candidate then
		local var_57_5 = not var_0_31.active
		local var_57_6 = var_0_31.id

		var_0_31.candidate, var_0_31.active, var_0_31.id = false, false

		var_0_71()

		if var_57_5 and var_57_6 and var_0_77(arg_57_0, arg_57_1) == var_57_6 then
			if var_0_7.canBuy(var_57_6) then
				local var_57_7 = var_0_7.isOwned(var_57_6)

				var_0_7.buy(var_57_6)
				var_0_76(var_0_7.byId[var_57_6], var_57_7)
			elseif not var_0_7.isMaxed(var_0_7.byId[var_57_6]) then
				var_0_28 = love.timer.getTime() + var_0_53
				var_0_29 = var_57_6

				var_0_2.playSfx(var_0_2.sounds.tabFail, true)
			end
		end
	end
end

function var_0_11.keypressed(arg_58_0)
	if arg_58_0 == "escape" then
		var_0_22.action()

		return
	end

	require("chevron").keypressed(arg_58_0)
end

function var_0_11.gamepadpressed(arg_59_0, arg_59_1)
	if arg_59_1 == "b" or arg_59_1 == "start" then
		var_0_22.action()

		return true
	end

	if arg_59_1 == "lt" or arg_59_1 == "rt" then
		return true
	end

	return false
end

function var_0_11.wheelmoved(arg_60_0, arg_60_1)
	if arg_60_1 == 0 then
		return
	end

	local var_60_0, var_60_1 = var_0_4.mouse()

	var_0_72(var_0_30.zoom * var_0_47^arg_60_1, var_60_0, var_60_1)
end

return var_0_11
