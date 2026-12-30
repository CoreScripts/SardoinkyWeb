local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("resources")
local var_0_3 = require("scenes")
local var_0_4 = require("viewport")
local var_0_5 = require("subscene")
local var_0_6 = require("input")
local var_0_7 = require("felt")
local var_0_8 = require("fish")
local var_0_9 = require("fishbend")
local var_0_10 = require("grab")
local var_0_11 = require("locker")
local var_0_12 = require("tin")
local var_0_13 = require("lockertin")
local var_0_14 = require("i18n").t
local var_0_15 = {}
local var_0_16
local var_0_17
local var_0_18 = 0
local var_0_19 = {
	y = 0,
	x = 0
}
local var_0_20 = "game"
local var_0_21
local var_0_22 = {}
local var_0_23 = "idle"
local var_0_24 = var_0_11.DEFAULT_CAN
local var_0_25
local var_0_26 = 0
local var_0_27 = 0
local var_0_28 = false
local var_0_29 = 500
local var_0_30 = var_0_29 * 0.63
local var_0_31 = 0.6
local var_0_32 = 36

local function var_0_33()
	return var_0_16 / 2, math.floor(var_0_17 * 0.44)
end

local function var_0_34()
	return var_0_16 / 2, math.floor(var_0_17 / 2)
end

local function var_0_35()
	return var_0_25.h * var_0_25.size
end

local function var_0_36()
	local var_4_0 = require("caseodds")
	local var_4_1 = var_0_11.caseOf(var_0_24)
	local var_4_2 = var_4_1.mystery or require("caselevels").opened(var_4_1.id) == 0
	local var_4_3 = var_4_2 and var_4_0.introHeight(var_4_1) or var_4_0.height(var_4_1, 1, false, true)
	local var_4_4, var_4_5 = var_0_33()
	local var_4_6 = var_4_4 + var_0_30 / 2
	local var_4_7 = var_0_16 - (var_0_16 - var_4_6) / 2 - var_4_0.PANEL_W / 2

	return var_4_1, var_4_2, math.floor(var_4_7), math.floor(var_4_5 - var_4_3 / 2), var_4_3
end

local function var_0_37(arg_5_0, arg_5_1)
	local var_5_0, var_5_1, var_5_2, var_5_3, var_5_4 = var_0_36()

	return var_0_0.pointIn(arg_5_0, arg_5_1, var_5_2, var_5_3, require("caseodds").PANEL_W, var_5_4)
end

local var_0_38 = 150
local var_0_39 = 140
local var_0_40 = var_0_38
local var_0_41 = var_0_39
local var_0_42 = 6
local var_0_43 = 124
local var_0_44 = 78
local var_0_45 = 5000
local var_0_46 = 0.9
local var_0_47 = 2.5
local var_0_48 = var_0_45 * var_0_47 / 2
local var_0_49 = 0.4
local var_0_50 = 6
local var_0_51 = var_0_50 + 1 + math.floor((var_0_45 * var_0_46 + var_0_48) / var_0_40 + 0.5)
local var_0_52 = var_0_51 + 8
local var_0_53 = 0.35
local var_0_54 = 0.04
local var_0_55 = 0.8
local var_0_56 = 12
local var_0_57 = 8
local var_0_58 = 0
local var_0_59 = 44
local var_0_60 = 0
local var_0_61 = 50
local var_0_62 = 0.08
local var_0_63 = 0
local var_0_64 = 0.35
local var_0_65 = 0.35
local var_0_66 = 0.8
local var_0_67 = 1.1
local var_0_68 = 0.4
local var_0_69 = 0.35
local var_0_70
local var_0_71 = false
local var_0_72 = 0
local var_0_73 = 0
local var_0_74 = 0
local var_0_75 = {}
local var_0_76 = {}
local var_0_77 = love.math.newRandomGenerator(os.time())
local var_0_78

local function var_0_79()
	if var_0_78 then
		var_0_78:stop()
	end
end

local function var_0_80()
	var_0_3.back(var_0_20, var_0_21)
end

local function var_0_81()
	local var_8_0, var_8_1 = var_0_33()

	return var_0_13.new(var_0_11.caseOf(var_0_24), var_8_0, var_8_1, var_0_29 / var_0_12.BENCH_W)
end

local function var_0_82()
	var_0_27 = 0.45

	var_0_2.playSfx(var_0_2.sounds.tabFail, true)
end

local function var_0_83(arg_10_0, arg_10_1)
	local var_10_0, var_10_1 = var_0_33()
	local var_10_2 = var_0_8.rarities.exclusive
	local var_10_3 = {
		{
			id = "exclusive",
			name = var_10_2.name,
			color = var_10_2.color
		}
	}

	return {
		mode = "atSlot",
		tiltT = 0,
		dragDY = 0,
		dragDX = 0,
		faceDown = false,
		flipped = true,
		tiltPointerX = 0.5,
		tiltPointerY = 0.5,
		dragRot = 0,
		notCatch = true,
		flipT = 1,
		flipping = false,
		flipSign = 1,
		showHalo = true,
		type = arg_10_1,
		affixes = var_0_8.indexAffixes(var_10_3),
		stickers = {},
		value = arg_10_0.value,
		seed = arg_10_0.serial * 7919 % 100000,
		facing = arg_10_1.facing or arg_10_0.serial % 2 == 0 and -1 or 1,
		atSlotTime = -var_0_65,
		x = var_10_0,
		y = var_10_1
	}
end

local function var_0_84()
	local var_11_0, var_11_1 = var_0_11.canOpen(var_0_24)

	if not var_11_0 then
		var_0_82()

		return false, var_11_1
	end

	local var_11_2 = var_0_11.count() > 0
	local var_11_3, var_11_4 = var_0_11.open(var_0_24)

	if not var_11_3 then
		var_0_82()

		return false, var_11_4
	end

	var_0_28 = var_11_2

	local var_11_5 = love.math.newRandomGenerator(var_11_3.serial)
	local var_11_6 = {}
	local var_11_7 = var_0_11.caseOf(var_0_24)
	local var_11_8 = var_0_11.rollPool(var_11_7)
	local var_11_9 = require("cases")

	for iter_11_0 = 1, var_0_52 do
		if iter_11_0 == var_0_51 then
			var_11_6[iter_11_0] = {
				id = var_11_3.species,
				tier = var_11_4.rarity
			}
		else
			local var_11_10 = var_0_0.weightedPick(var_11_8, var_11_5:random()).species

			var_11_6[iter_11_0] = {
				id = var_11_10,
				tier = var_11_9.dropRarity(var_11_7, var_11_10)
			}
		end
	end

	local var_11_11 = var_0_50 * var_0_40

	var_0_70 = {
		lastTickAt = 0,
		settleT = 0,
		mode = "hold",
		cells = var_11_6,
		item = var_11_3,
		type = var_11_4,
		fish = var_0_83(var_11_3, var_11_4),
		scroll = var_11_11,
		target = (var_0_51 - 1) * var_0_40 + (var_11_5:random() * 2 - 1) * var_0_53 * var_0_40,
		lastCell = math.floor((var_11_11 + var_0_40 / 2) / var_0_40),
		vel = var_0_45
	}
	var_0_23, var_0_26 = "unlock", 0
	var_0_75, var_0_76 = {}, {}

	require("toast").hold(true)
	var_0_79()
	var_0_2.playSfx(var_0_2.sounds.canLid, true)

	return true
end

local function var_0_85(arg_12_0, arg_12_1, arg_12_2, arg_12_3)
	for iter_12_0 = 1, arg_12_2 do
		local var_12_0 = var_0_77:random() * math.pi * 2
		local var_12_1 = 120 + var_0_77:random() * 360

		var_0_75[#var_0_75 + 1] = {
			t = 0,
			x = arg_12_0,
			y = arg_12_1,
			vx = math.cos(var_12_0) * var_12_1,
			vy = math.sin(var_12_0) * var_12_1,
			life = 0.6 + var_0_77:random() * 0.6,
			size = 4 + var_0_77:random() * 6,
			col = iter_12_0 % 3 == 0 and {
				1,
				1,
				1
			} or arg_12_3
		}
	end
end

local function var_0_86()
	local var_13_0 = var_0_70.type.rarity
	local var_13_1, var_13_2 = var_0_34()

	var_0_70.scroll, var_0_70.vel = var_0_70.target, 0
	var_0_70.fish.openedAt = love.timer.getTime()
	var_0_23, var_0_26 = "result", 0

	require("toast").hold(false)

	var_0_73, var_0_74 = 1, 1

	var_0_2.playSfx(var_0_2.sounds.canLid, true)
	var_0_2.playSfx(var_0_2.sounds.rareReveal, true)
	var_0_85(var_13_1, var_13_2, 34, var_0_11.tierColor(var_13_0))

	if var_13_0 == "legendary" then
		var_0_78 = var_0_78 or var_0_2.sounds.lightraysDrone:clone()

		var_0_78:setLooping(true)
		var_0_78:setVolume(0.35 * (require("prefs").get("sfxVolume") or 1))

		if not var_0_78:isPlaying() then
			var_0_78:play()
		end

		local var_13_3 = {
			var_0_0.GOLD,
			{
				1,
				1,
				1
			},
			var_0_11.tierColor(var_13_0)
		}

		for iter_13_0 = 1, 80 do
			local var_13_4 = var_0_77:random() * math.pi * 2
			local var_13_5 = 220 + var_0_77:random() * 420

			var_0_76[iter_13_0] = {
				x = var_13_1,
				y = var_13_2,
				vx = math.cos(var_13_4) * var_13_5,
				vy = math.sin(var_13_4) * var_13_5 - 260,
				rot = var_0_77:random() * 6,
				vr = (var_0_77:random() - 0.5) * 14,
				w = 6 + var_0_77:random() * 6,
				h = 3 + var_0_77:random() * 4,
				col = var_13_3[iter_13_0 % #var_13_3 + 1]
			}
		end
	end
end

local function var_0_87()
	if var_0_70 then
		var_0_11.markSeen(var_0_70.item.serial)
	end

	var_0_70 = nil

	var_0_79()
	var_0_2.playSfx(var_0_2.sounds.btnClick, true)
	var_0_80()
end

local function var_0_88(arg_15_0, arg_15_1, arg_15_2)
	if not var_0_11.canOpen(var_0_24) then
		return var_0_82()
	end

	if var_0_13.primed(var_0_25) then
		var_0_13.grab(var_0_25, arg_15_2)
	else
		var_0_13.tap(var_0_25, arg_15_0, arg_15_1)
	end
end

local function var_0_89()
	if var_0_25.byMouse then
		return love.mouse.isDown(1)
	end

	local var_16_0 = var_0_6.gamepad()

	return var_16_0 and var_16_0:isGamepadDown("a") or love.keyboard.isDown("return", "kpenter", "space")
end

local function var_0_90()
	if not var_0_70 or not var_0_28 then
		return
	end

	if var_0_70.mode == "settle" and var_0_70.settleT >= var_0_47 - var_0_49 then
		return
	end

	var_0_70.mode = "settle"
	var_0_70.settleT = var_0_47 - var_0_49
	var_0_70.scroll = var_0_70.target - var_0_48 + var_0_48 * var_0_0.easeOutQuad(var_0_70.settleT / var_0_47)
	var_0_70.lastCell = math.floor((var_0_70.scroll + var_0_40 / 2) / var_0_40)
end

function var_0_15.enter(arg_18_0)
	arg_18_0 = arg_18_0 or {}
	var_0_16, var_0_17 = var_0_4.dims()
	var_0_20 = arg_18_0.back or "game"
	var_0_21 = arg_18_0.backArgs
	var_0_24 = arg_18_0.can and var_0_11.canById[arg_18_0.can] and arg_18_0.can or var_0_11.DEFAULT_CAN
	var_0_18, var_0_26, var_0_27 = 0, 0, 0
	var_0_70, var_0_75, var_0_76 = nil, {}, {}
	var_0_73, var_0_74 = 0, 0
	var_0_71, var_0_72 = false, 0
	var_0_23 = require("net").started and "closed" or "idle"
	var_0_25 = var_0_81()
end

function var_0_15.leave()
	require("toast").hold(false)
	var_0_79()
	var_0_13.letGo(var_0_25)

	var_0_71 = false
end

local function var_0_91(arg_20_0)
	local var_20_0 = var_0_70

	if var_20_0.mode == "hold" then
		var_20_0.scroll = var_20_0.scroll + var_0_45 * arg_20_0

		local var_20_1 = var_20_0.target - var_0_48

		if var_20_1 <= var_20_0.scroll then
			var_20_0.mode, var_20_0.settleT = "settle", (var_20_0.scroll - var_20_1) / var_0_45
		end
	else
		var_20_0.settleT = var_20_0.settleT + arg_20_0
	end

	if var_20_0.mode == "settle" then
		local var_20_2 = math.min(1, var_20_0.settleT / var_0_47)

		var_20_0.scroll = var_20_0.target - var_0_48 + var_0_48 * var_0_0.easeOutQuad(var_20_2)
		var_20_0.vel = var_0_45 * (1 - var_20_2)

		if var_20_2 >= 1 then
			var_0_86()

			return
		end
	end

	local var_20_3 = math.floor((var_20_0.scroll + var_0_40 / 2) / var_0_40)

	if var_20_3 > var_20_0.lastCell then
		var_20_0.lastCell = var_20_3

		local var_20_4 = love.timer.getTime()

		if var_20_4 - var_20_0.lastTickAt >= var_0_54 then
			var_20_0.lastTickAt = var_20_4

			local var_20_5 = math.min(1, var_20_0.vel / var_0_45)

			var_0_2.playVoice(var_0_2.sounds.dragClick, 0.78 + 0.5 * var_20_5, math.min(1, 1 + (1 - var_20_5) * 0.35))
		end
	end
end

local function var_0_92(arg_21_0)
	var_0_73 = math.max(0, var_0_73 - arg_21_0 * 1.6)
	var_0_74 = math.max(0, var_0_74 - arg_21_0 * 1.8)
	var_0_27 = math.max(0, var_0_27 - arg_21_0)

	for iter_21_0 = #var_0_75, 1, -1 do
		local var_21_0 = var_0_75[iter_21_0]

		var_21_0.t = var_21_0.t + arg_21_0

		if var_21_0.t >= var_21_0.life then
			table.remove(var_0_75, iter_21_0)
		else
			var_21_0.vx, var_21_0.vy = var_21_0.vx * (1 - 2.5 * arg_21_0), var_21_0.vy * (1 - 2.5 * arg_21_0) + 120 * arg_21_0
			var_21_0.x, var_21_0.y = var_21_0.x + var_21_0.vx * arg_21_0, var_21_0.y + var_21_0.vy * arg_21_0
		end
	end

	for iter_21_1, iter_21_2 in ipairs(var_0_76) do
		iter_21_2.vy = iter_21_2.vy + 700 * arg_21_0
		iter_21_2.vx = iter_21_2.vx * (1 - 1.2 * arg_21_0)
		iter_21_2.x, iter_21_2.y = iter_21_2.x + iter_21_2.vx * arg_21_0, iter_21_2.y + iter_21_2.vy * arg_21_0
		iter_21_2.rot = iter_21_2.rot + iter_21_2.vr * arg_21_0
	end
end

local function var_0_93(arg_22_0, arg_22_1)
	local var_22_0 = var_0_25.size

	return var_0_25.x + (arg_22_0 - var_0_25.x) / var_22_0, var_0_25.y + (arg_22_1 - var_0_25.y) / var_22_0
end

local function var_0_94(arg_23_0, arg_23_1)
	local var_23_0 = var_0_70 and var_0_70.fish

	return var_23_0 ~= nil and var_23_0.atSlotTime > 0 and var_0_10.isOver(var_23_0, var_0_93(arg_23_0, arg_23_1))
end

local function var_0_95(arg_24_0, arg_24_1)
	local var_24_0 = var_0_70.fish
	local var_24_1, var_24_2 = var_0_93(arg_24_0, arg_24_1)

	var_24_0.grabLX, var_24_0.grabLY = var_0_10.fishLocal(var_24_0, var_24_1, var_24_2)
	var_24_0.pinX, var_24_0.pinY = var_24_1, var_24_2
	var_24_0.pinVX, var_24_0.pinVY = 0, 0
	var_24_0.grabSX, var_24_0.grabSY = arg_24_0, arg_24_1
	var_24_0.grabT, var_24_0.grabMoved = 0, false
	var_24_0.spinV = var_24_0.spinV or 0
	var_0_71 = true
end

local function var_0_96()
	local var_25_0 = var_0_70.fish

	var_0_71 = false

	if not var_25_0.grabMoved then
		if not var_25_0.flipping then
			var_25_0.flipping, var_25_0.flipT = true, 0
		end

		return
	end

	var_25_0.dragVX, var_25_0.dragVY = var_0_10.throwOf(var_25_0)

	var_0_2.playSfx(var_0_2.sounds.fishPlop, true, 0.3)
end

local function var_0_97()
	local var_26_0 = var_0_70.fish

	return var_0_71 or (var_26_0.holdT or 0) > 0 or var_26_0.dragDX ~= 0 or var_26_0.dragDY ~= 0 or var_26_0.dragRot ~= 0
end

local function var_0_98(arg_27_0)
	local var_27_0 = var_0_70.fish

	var_27_0.atSlotTime = var_27_0.atSlotTime + arg_27_0
	var_27_0.priceTag = var_0_26 >= var_0_67 or nil

	if var_0_71 and (not love.mouse.isDown(1) or var_0_6.mode() ~= "mouse") then
		var_0_96()
	end

	local var_27_1 = var_0_6.mode() == "mouse" and (var_0_71 or var_0_13.overCan(var_0_25, var_0_19.x, var_0_19.y))

	if var_27_1 then
		var_27_0.tiltPointerX = var_0_0.clamp((var_0_19.x - var_0_25.x) / (var_0_25.w * var_0_25.size) + 0.5, 0, 1)
		var_27_0.tiltPointerY = var_0_0.clamp((var_0_19.y - var_0_25.y) / var_0_35() + 0.5, 0, 1)
	end

	var_27_0.tiltT = var_0_0.approach(var_27_0.tiltT, var_27_1 and 1 or 0, 12, arg_27_0)

	local var_27_2 = var_0_10.FIXED
	local var_27_3, var_27_4 = var_0_93(var_0_19.x, var_0_19.y)
	local var_27_5, var_27_6 = var_0_10.halfExtents()

	var_0_72 = math.min(var_0_72 + arg_27_0, 0.1)

	while var_27_2 <= var_0_72 do
		var_0_72 = var_0_72 - var_27_2

		var_0_8.stepPuff(var_27_0, var_27_2, var_0_71)

		if var_0_71 then
			var_0_10.clickTick(var_27_0, var_0_19.x, var_0_19.y)

			var_27_0.holdT = math.min(1, (var_27_0.holdT or 0) + var_27_2 * 10)

			var_0_10.swing(var_27_0, var_27_5, var_27_6, var_27_3, var_27_4)

			if var_27_0.type.bendy then
				var_0_9.step(var_27_0, true, var_27_2)
			end
		else
			var_27_0.holdT = math.max(0, (var_27_0.holdT or 0) - var_27_2 * 6)

			if var_27_0.type.bendy and var_27_0.bendL then
				var_0_9.step(var_27_0, false, var_27_2)
			end

			if var_27_0.dragDX ~= 0 or var_27_0.dragDY ~= 0 or var_27_0.dragRot ~= 0 then
				var_0_10.springHome(var_27_0)
			end
		end

		var_0_8.stepFlip(var_27_0, var_27_2)
	end

	return var_0_71 or var_0_94(var_0_19.x, var_0_19.y)
end

function var_0_15.update(arg_28_0)
	var_0_16, var_0_17 = var_0_4.dims()
	arg_28_0 = math.min(arg_28_0 or 0, 0.1)
	var_0_18 = var_0_18 + arg_28_0
	var_0_26 = var_0_26 + arg_28_0
	var_0_19.x, var_0_19.y = var_0_4.mouse()

	var_0_92(arg_28_0)
	var_0_13.update(var_0_25, arg_28_0)

	local var_28_0 = var_0_70 and (var_0_70.mode == "hold" and var_0_45 or var_0_70.vel or 0) or 0

	var_0_63 = var_0_63 + arg_28_0 * (var_0_61 + var_28_0 * var_0_62)

	local var_28_1 = require("caseodds")
	local var_28_2 = var_28_1.badgeHit(var_0_19.x, var_0_19.y) or var_28_1.badgeHeld()
	local var_28_3 = require("glyphs")

	if var_0_23 == "closed" then
		var_28_3.setHints({
			{
				"b",
				var_0_14("hint.back")
			}
		})
	elseif var_0_23 == "idle" then
		var_0_25.x, var_0_25.y = var_0_33()

		if var_0_25.dragging and not var_0_89() then
			var_0_13.letGo(var_0_25)
		end

		local var_28_4 = var_0_13.hover(var_0_25, var_0_19.x, var_0_19.y)

		if var_0_25.dragging then
			if var_0_13.drag(var_0_25, arg_28_0) then
				if var_0_84() then
					var_0_13.pop(var_0_25)
				else
					var_0_13.letGo(var_0_25)
				end
			end

			var_28_3.setHints({
				{
					"ls",
					var_0_14("bench.hint_pull"),
					var_0_14("panel.key_hold_arrows")
				}
			})
		elseif var_0_11.canOpen(var_0_24) then
			var_28_2 = var_28_2 or var_28_4

			var_28_3.setHints({
				{
					"a",
					var_0_14("bench.hint_whack_grab")
				},
				{
					"b",
					var_0_14("hint.back")
				}
			})
		else
			var_28_3.setHints({
				{
					"b",
					var_0_14("hint.back")
				}
			})
		end
	elseif var_0_23 == "unlock" then
		if var_0_26 >= var_0_31 then
			var_0_23, var_0_26 = "spin", 0
		end
	elseif var_0_23 == "spin" then
		var_0_91(arg_28_0)

		if var_0_28 and var_0_23 == "spin" then
			var_28_3.setHints({
				{
					"a",
					var_0_14("locker.skip")
				}
			})
		end
	elseif var_0_23 == "result" then
		var_28_2 = var_0_98(arg_28_0) or var_28_2

		var_28_3.setHints({
			{
				"b",
				var_0_14("hint.back")
			}
		})
	end

	var_0_6.setHoverCursor(var_28_2, var_0_13.fisted(var_0_25) or var_0_71)
end

local function var_0_99(arg_29_0, arg_29_1, arg_29_2, arg_29_3, arg_29_4, arg_29_5, arg_29_6)
	love.graphics.setFont(arg_29_1)
	love.graphics.setColor(1, 1, 1, arg_29_6 or 1)
	love.graphics.printf(arg_29_0, arg_29_2, arg_29_3, arg_29_4, arg_29_5 or "left")
end

local function var_0_100(arg_30_0)
	local var_30_0 = require("caseodds")
	local var_30_1, var_30_2, var_30_3, var_30_4 = var_0_36()

	love.graphics.push()
	love.graphics.translate((1 - arg_30_0) * (var_0_16 - var_30_3 + 40), 0)

	if var_30_2 then
		var_30_0.drawIntro(var_30_3, var_30_4, var_30_0.PANEL_W, var_30_1)
	else
		var_30_0.draw(var_30_3, var_30_4, var_30_0.PANEL_W, var_30_1, 1, false, true)
	end

	love.graphics.pop()
end

local function var_0_101()
	local var_31_0 = var_0_2.fonts.header
	local var_31_1 = var_0_11.canName(var_0_24)
	local var_31_2, var_31_3 = var_0_33()

	require("floatingtext").draw(var_31_1, var_31_0, var_0_16 / 2 - var_31_0:getWidth(var_31_1) / 2, var_31_3 - var_0_35() / 2 - var_0_32, var_0_0.INK, 1, 0, var_0_18)
end

local function var_0_102(arg_32_0, arg_32_1, arg_32_2, arg_32_3, arg_32_4)
	local var_32_0 = var_0_2.fonts
	local var_32_1 = var_0_11.tierColor(arg_32_0.tier)
	local var_32_2 = arg_32_2 - var_0_39 / 2

	var_0_0.setColor(var_0_0.INK_FILL, 0.96 * arg_32_3)
	love.graphics.rectangle("fill", arg_32_1 - var_0_38 / 2, var_32_2, var_0_38, var_0_39)
	love.graphics.setColor(var_32_1[1], var_32_1[2], var_32_1[3], 0.07 * arg_32_3)
	love.graphics.rectangle("fill", arg_32_1 - var_0_38 / 2, var_32_2, var_0_38, var_0_39)
	love.graphics.setColor(var_32_1[1], var_32_1[2], var_32_1[3], 0.1 * arg_32_3)
	love.graphics.rectangle("fill", arg_32_1 - var_0_38 / 2, var_32_2 + var_0_39 * 0.5, var_0_38, var_0_39 * 0.5 - var_0_42)
	love.graphics.setColor(var_32_1[1], var_32_1[2], var_32_1[3], arg_32_3)
	love.graphics.rectangle("fill", arg_32_1 - var_0_38 / 2, var_32_2 + var_0_39 - var_0_42, var_0_38, var_0_42)
	love.graphics.setColor(0, 0, 0, 0.45 * arg_32_3)
	love.graphics.rectangle("fill", arg_32_1 - var_0_38 / 2, var_32_2, 2, var_0_39)
	var_0_11.drawFish(arg_32_0.id, arg_32_1, var_32_2 + 10 + var_0_44 / 2, var_0_11.fitScale(arg_32_0.id, var_0_43, var_0_44), arg_32_3)
	love.graphics.setFont(var_32_0.tiny)
	love.graphics.setColor(var_32_1[1], var_32_1[2], var_32_1[3], 0.95 * arg_32_3)

	local var_32_3 = var_0_8.byId[arg_32_0.id].name

	love.graphics.printf(var_0_0.fitText(var_32_0.tiny, var_32_3, var_0_38 - 10), arg_32_1 - var_0_38 / 2 + 5, var_32_2 + var_0_39 - var_0_42 - var_32_0.tiny:getHeight() - 6, var_0_38 - 10, "center")

	if arg_32_4 then
		math.randomseed(5507)
		var_0_0.setColor(var_0_0.GOLD, arg_32_3)
		love.graphics.setLineWidth(3)
		var_0_1.sketchRect(arg_32_1 - var_0_38 / 2, var_32_2, var_0_38, var_0_39, 0.5, 2)
		love.graphics.setLineWidth(1.6)
	end

	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_103(arg_33_0, arg_33_1)
	local var_33_0, var_33_1 = var_0_34()
	local var_33_2 = var_33_1 - var_0_41 / 2

	love.graphics.setColor(0, 0, 0, 0.55 * arg_33_0)
	love.graphics.rectangle("fill", 0, var_33_2, var_0_16, var_0_41)

	local var_33_3 = var_0_70

	var_0_4.setLogicalScissor(0, var_33_2, var_0_16, var_0_41)

	local var_33_4 = math.ceil(var_0_16 / var_0_40 / 2) + 1
	local var_33_5 = math.floor(var_33_3.scroll / var_0_40 + 0.5) + 1

	for iter_33_0 = var_33_5 - var_33_4, var_33_5 + var_33_4 do
		local var_33_6 = var_33_3.cells[iter_33_0]

		if var_33_6 then
			local var_33_7 = var_33_0 + (iter_33_0 - 1) * var_0_40 - var_33_3.scroll
			local var_33_8 = iter_33_0 == var_0_51 and var_0_23 == "result"
			local var_33_9 = var_33_8 and arg_33_0 or arg_33_0 * (arg_33_1 or 1)

			if var_33_9 > 0.01 then
				var_0_102(var_33_6, var_33_7, var_33_1, var_33_9, var_33_8)
			end
		end
	end

	for iter_33_1 = 0, 11 do
		local var_33_10 = (1 - iter_33_1 / 12) * 0.7 * arg_33_0

		love.graphics.setColor(0, 0, 0, var_33_10 * 0.35)
		love.graphics.rectangle("fill", iter_33_1 * 12, var_33_2, 12, var_0_41)
		love.graphics.rectangle("fill", var_0_16 - (iter_33_1 + 1) * 12, var_33_2, 12, var_0_41)
	end

	var_0_4.clearLogicalScissor()

	local var_33_11 = require("rainbowedge")
	local var_33_12 = var_33_2 - var_0_58 - var_0_57
	local var_33_13 = var_33_2 + var_0_41 + var_0_58

	var_33_11.drawBand(0, var_0_16, var_33_12, var_0_57, var_0_59, var_0_63, 0.9 * arg_33_0, var_0_60)
	var_33_11.drawBand(0, var_0_16, var_33_13, var_0_57, var_0_59, -var_0_63, 0.9 * arg_33_0, var_0_60)
	love.graphics.setColor(1, 1, 1, 0.95 * arg_33_0)
	love.graphics.rectangle("fill", math.floor(var_33_0 - 1.5), var_33_12, 3, var_33_13 + var_0_57 - var_33_12)
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_104()
	love.graphics.push()
	love.graphics.translate(var_0_25.x, var_0_25.y)
	love.graphics.scale(var_0_25.size, var_0_25.size)
	love.graphics.translate(-var_0_25.x, -var_0_25.y)
	var_0_8.drawSlot(var_0_70.fish)
	love.graphics.pop()
	love.graphics.setShader()
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_105()
	local var_35_0 = var_0_70.fish
	local var_35_1 = require("lightrays")

	if var_35_0.openedAt then
		var_35_1.draw(var_35_0, nil, "back")
	end

	var_0_13.draw(var_0_25, 0, 1)

	if var_35_0.openedAt then
		var_35_1.draw(var_35_0, nil, "front")
	end

	if not var_0_97() then
		var_0_104()
	end
end

local function var_0_106()
	if var_0_26 < var_0_66 then
		return
	end

	local var_36_0 = var_0_70.fish
	local var_36_1 = require("timers").now() - (var_0_26 - var_0_66)

	var_36_0.revealAnchor = var_36_1

	local var_36_2, var_36_3 = require("revealpanel").draw(var_36_0, var_0_16, var_0_25.y, var_0_35(), var_36_1, var_0_22, var_0_25.y + var_0_35() / 2 + var_0_32)

	if var_36_2 then
		require("artcredit").draw(var_36_0, var_0_16 / 2, var_36_2 + 8, var_36_3)
	end
end

local function var_0_107()
	local var_37_0 = var_0_27 > 0 and math.sin(var_0_27 * 70) * 5 * (var_0_27 / 0.45) or 0

	var_0_13.draw(var_0_25, var_37_0, 1)

	local var_37_1, var_37_2 = var_0_11.canOpen(var_0_24)

	if not var_37_1 then
		love.graphics.setFont(var_0_2.fonts.small)
		var_0_0.setColor(var_0_0.BAD, 0.9)
		love.graphics.printf(var_0_14(var_37_2 or "locker.need_can"), 0, var_0_13.barTop(var_0_25), var_0_16, "center")
	elseif not var_0_13.primed(var_0_25) then
		var_0_13.drawBar(var_0_25)
	end

	var_0_13.drawFx(var_0_25)
end

local function var_0_108()
	if var_0_23 == "idle" or var_0_23 == "closed" then
		return 1
	end

	if var_0_23 == "unlock" then
		return math.max(0, 1 - var_0_26 / 0.25)
	end

	if var_0_23 == "result" then
		return var_0_0.easeOutCubic(var_0_0.clamp((var_0_26 - var_0_68) / var_0_69, 0, 1))
	end

	return 0
end

function var_0_15.draw()
	local var_39_0 = var_0_2.fonts

	var_0_7.drawCloseUp(0, 0, var_0_16, var_0_17, var_0_22, "locker")

	local var_39_1 = 0
	local var_39_2 = 0

	if var_0_74 > 0.01 then
		var_39_1 = (var_0_77:random() * 2 - 1) * var_0_56 * var_0_74
		var_39_2 = (var_0_77:random() * 2 - 1) * var_0_56 * var_0_74
	end

	love.graphics.push()
	love.graphics.translate(var_39_1, var_39_2)

	local var_39_3 = var_0_23 == "unlock" and math.min(1, var_0_26 / 0.25) or var_0_23 == "spin" and 1 or var_0_23 == "result" and 1 - var_0_0.clamp((var_0_26 - 0.3) / 0.3, 0, 1) or 0

	if var_39_3 > 0 then
		love.graphics.setColor(0, 0, 0, var_0_64 * var_39_3)
		love.graphics.rectangle("fill", -var_0_56, -var_0_56, var_0_16 + var_0_56 * 2, var_0_17 + var_0_56 * 2)
		love.graphics.setColor(1, 1, 1, 1)
	end

	if var_0_23 == "closed" then
		var_0_101()
		var_0_99(var_0_14("locker.coop_closed"), var_39_0.body, 0, var_0_17 / 2 - 10, var_0_16, "center")
	else
		local var_39_4 = var_0_108()

		if var_39_4 > 0 then
			var_0_100(var_39_4)
		end

		if var_0_23 == "idle" then
			var_0_101()
			var_0_107()
		elseif var_0_23 == "unlock" then
			var_0_13.draw(var_0_25, 0, 1)
			var_0_13.drawFx(var_0_25)

			local var_39_5 = math.max(0, (math.min(1, var_0_26 / var_0_31) - 0.6) / 0.4)

			if var_39_5 > 0 and var_0_70 then
				var_0_103(var_39_5)
			end
		elseif var_0_23 == "spin" and var_0_70 then
			var_0_13.draw(var_0_25, 0, 1)
			var_0_103(1)
		elseif var_0_23 == "result" and var_0_70 then
			var_0_105()

			local var_39_6 = 1 - var_0_0.clamp((var_0_26 - 0.3) / 0.3, 0, 1)

			if var_39_6 > 0 then
				var_0_103(var_39_6, var_39_6)
			end

			var_0_106()

			if var_0_97() then
				var_0_104()
			end
		end
	end

	for iter_39_0, iter_39_1 in ipairs(var_0_75) do
		var_0_0.sparkle(iter_39_1.x, iter_39_1.y, iter_39_1.size, 1 - iter_39_1.t / iter_39_1.life, iter_39_1.col)
	end

	for iter_39_2, iter_39_3 in ipairs(var_0_76) do
		if iter_39_3.y < var_0_17 + 40 then
			love.graphics.push()
			love.graphics.translate(iter_39_3.x, iter_39_3.y)
			love.graphics.rotate(iter_39_3.rot)
			var_0_0.setColor(iter_39_3.col, 1)
			love.graphics.rectangle("fill", -iter_39_3.w / 2, -iter_39_3.h / 2, iter_39_3.w, iter_39_3.h)
			love.graphics.pop()
		end
	end

	if var_0_23 ~= "unlock" and var_0_23 ~= "spin" then
		var_0_5.drawFooter(var_0_16, var_0_17)
	end

	love.graphics.pop()
	var_0_13.drawHand(var_0_25)

	if var_0_73 > 0.01 then
		love.graphics.setColor(1, 1, 1, var_0_73 * 0.85)
		love.graphics.rectangle("fill", 0, 0, var_0_16, var_0_17)
		love.graphics.setColor(1, 1, 1, 1)
	end
end

local function var_0_109(arg_40_0)
	if var_0_23 == "closed" then
		if arg_40_0 == "b" then
			var_0_80()

			return true
		end

		return false
	elseif var_0_23 == "idle" then
		if arg_40_0 == "a" then
			if not var_0_25.dragging then
				local var_40_0, var_40_1 = var_0_12.gripWorldPos(var_0_25, var_0_25.key)

				var_0_88(var_40_0, var_40_1, false)
			end

			return true
		end

		if arg_40_0 == "b" then
			var_0_80()

			return true
		end

		return false
	elseif var_0_23 == "unlock" then
		return true
	elseif var_0_23 == "spin" then
		if arg_40_0 == "a" then
			var_0_90()
		end

		return true
	elseif var_0_23 == "result" then
		if var_0_26 < var_0_55 then
			return true
		end

		if arg_40_0 == "a" or arg_40_0 == "b" then
			var_0_87()

			return true
		end
	end

	return false
end

function var_0_15.mousepressed(arg_41_0, arg_41_1, arg_41_2)
	if arg_41_2 ~= 1 then
		return
	end

	if require("caseodds").badgePress(arg_41_0, arg_41_1) then
		return
	end

	if var_0_23 == "idle" or var_0_23 == "closed" then
		if var_0_23 == "idle" and (var_0_13.overGrip(var_0_25, arg_41_0, arg_41_1) or var_0_13.overCan(var_0_25, arg_41_0, arg_41_1) and not var_0_11.canOpen(var_0_24)) then
			var_0_88(arg_41_0, arg_41_1, true)
		elseif not var_0_13.overCan(var_0_25, arg_41_0, arg_41_1) and not var_0_37(arg_41_0, arg_41_1) then
			var_0_80()
		end
	elseif var_0_23 == "spin" then
		var_0_90()
	elseif var_0_23 == "result" and var_0_70 then
		if var_0_94(arg_41_0, arg_41_1) then
			var_0_95(arg_41_0, arg_41_1)
		elseif var_0_26 >= var_0_55 and not var_0_13.overCan(var_0_25, arg_41_0, arg_41_1) and not var_0_37(arg_41_0, arg_41_1) then
			var_0_87()
		end
	end
end

function var_0_15.mousereleased(arg_42_0, arg_42_1, arg_42_2)
	if arg_42_2 ~= 1 then
		return
	end

	require("caseodds").badgeRelease()

	if var_0_71 and var_0_70 then
		var_0_96()
	end
end

function var_0_15.keypressed(arg_43_0)
	if arg_43_0 == "escape" then
		var_0_109("b")
	elseif arg_43_0 == "return" or arg_43_0 == "kpenter" or arg_43_0 == "space" then
		var_0_109("a")
	end
end

function var_0_15.gamepadpressed(arg_44_0, arg_44_1)
	if arg_44_1 == "a" or arg_44_1 == "b" then
		return var_0_109(arg_44_1) or true
	end

	return false
end

return var_0_15
