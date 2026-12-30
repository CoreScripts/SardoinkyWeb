local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("fish")
local var_0_3 = require("tin")
local var_0_4 = require("particles")
local var_0_5 = require("timers")
local var_0_6 = require("resources")
local var_0_7 = require("state")
local var_0_8 = require("cases")
local var_0_9 = require("scenes")
local var_0_10 = require("viewport")
local var_0_11 = require("lvlpanel")
local var_0_12 = require("spawn")
local var_0_13 = require("fishsave")
local var_0_14 = require("railnav")
local var_0_15 = require("reveal")
local var_0_16 = require("magnet")
local var_0_17 = require("felt")
local var_0_18 = require("camera")
local var_0_19 = {}
local var_0_20 = {}

var_0_19.pointerScene = true

local var_0_21
local var_0_22
local var_0_23 = 0.016666666666666666
local var_0_24 = var_0_3.BENCH_H
local var_0_25 = var_0_3.BENCH_W
local var_0_26 = 0.28
local var_0_27 = 20

var_0_20.QUEUE_SCALE = var_0_26

local var_0_28 = 300
local var_0_29 = 60
local var_0_30 = 10
local var_0_31
local var_0_32
local var_0_33
local var_0_34
local var_0_35
local var_0_36
local var_0_37
local var_0_38
local var_0_39
local var_0_40 = false
local var_0_41 = require("tentacle")
local var_0_42 = 0
local var_0_43
local var_0_44
local var_0_45
local var_0_46
local var_0_47
local var_0_48
local var_0_49
local var_0_50
local var_0_51
local var_0_52
local var_0_53
local var_0_54
local var_0_55
local var_0_56
local var_0_57 = 36
local var_0_58 = {}
local var_0_59 = 0
local var_0_60 = 0.12

local function var_0_61()
	var_0_59 = love.timer.getTime() + var_0_60
end

local var_0_62 = {}

function var_0_20.getPhase()
	return var_0_31
end

function var_0_20.getTin()
	return var_0_32
end

function var_0_20.getKey()
	return var_0_33
end

function var_0_20.getCase()
	return var_0_43
end

function var_0_20.getFishes()
	return var_0_35
end

function var_0_20.getQueue()
	return var_0_45
end

function var_0_20.getMouse()
	return var_0_34
end

function var_0_20.getForce()
	return var_0_62
end

function var_0_20.dims()
	return var_0_21, var_0_22
end

for iter_0_0, iter_0_1 in ipairs({
	"sealbar",
	"benchsave",
	"benchpad",
	"georgeflow"
}) do
	require(iter_0_1).bind(var_0_20, var_0_19)
end

function var_0_20.spawnForce(arg_11_0)
	local var_11_0 = arg_11_0.force or {}

	return {
		affixes = var_11_0.affixes,
		signature = var_11_0.signature,
		stickers = var_11_0.stickers,
		ticket = var_11_0.ticket,
		prestige = var_11_0.prestige,
		jackpot = var_11_0.jackpot,
		species = var_11_0.species,
		premium = arg_11_0.premium,
		printed = arg_11_0.printed
	}
end

local var_0_63 = 200
local var_0_64 = 52

local function var_0_65()
	return var_0_21 / 2 - var_0_63 / 2, var_0_28 + var_0_24 / 2 + 24, var_0_63, var_0_64
end

function var_0_19.revealLayout()
	return var_0_28, var_0_24, var_0_65()
end

local var_0_66 = 28
local var_0_67 = 28

local function var_0_68()
	return 10, 10, var_0_66, var_0_67
end

var_0_20.menuBtnRect = var_0_68

local var_0_69 = 100
local var_0_70 = 700
local var_0_71 = 388
local var_0_72 = 4
local var_0_73 = 592
local var_0_74 = 900

local function var_0_75()
	return math.floor((var_0_21 - var_0_74) / 2)
end

var_0_20.GAMEPLAY_W = var_0_74
var_0_20.gameplayLeft = var_0_75

local function var_0_76()
	return var_0_75() + var_0_69, var_0_71, var_0_70, var_0_73 - var_0_71
end

local var_0_77 = require("devpanel")

function var_0_20.clunk(arg_17_0, arg_17_1)
	if arg_17_1 then
		var_0_6.playVoice(var_0_6.sounds.tinHandle, arg_17_0 + love.math.random() * 0.15)

		return
	end

	local var_17_0 = var_0_6.sounds.tinHandle

	var_17_0:stop()
	var_17_0:setPitch(arg_17_0 + love.math.random() * 0.15)
	var_17_0:setVolume(require("prefs").get("sfxVolume") or 1)
	var_17_0:play()
end

function var_0_20.grabQueueTin(arg_18_0, arg_18_1, arg_18_2)
	for iter_18_0, iter_18_1 in ipairs(var_0_45) do
		if iter_18_1 == arg_18_0 then
			if iter_18_0 ~= #var_0_45 then
				table.remove(var_0_45, iter_18_0)

				var_0_45[#var_0_45 + 1] = arg_18_0
			end

			var_0_51 = #var_0_45
			var_0_52, var_0_53 = arg_18_1, arg_18_2
			var_0_54, var_0_55 = arg_18_0.x - arg_18_1, arg_18_0.y - arg_18_2
			var_0_56 = false
			arg_18_0.held = true
			arg_18_0.vx, arg_18_0.vy, arg_18_0.vrot = 0, 0, 0

			var_0_20.clunk(1.05)

			return true
		end
	end

	return false
end

local var_0_78 = {
	0.42,
	0.306,
	0.216
}
local var_0_79 = 76
local var_0_80 = 48
local var_0_81 = 152
local var_0_82 = 8

local function var_0_83()
	return 40
end

local function var_0_84(arg_20_0)
	return var_0_79 + arg_20_0 * (var_0_80 + var_0_82)
end

local var_0_85 = 44

local function var_0_86()
	return var_0_83(), var_0_85, var_0_81, var_0_80
end

local var_0_87 = {}
local var_0_88 = {
	bottom = true
}
local var_0_89 = 24
local var_0_90 = 352

local function var_0_91()
	local var_22_0 = var_0_83() + var_0_81 + 24 + 16

	return var_22_0, var_0_89, var_0_21 - 32 - var_22_0, var_0_90
end

local var_0_92 = 54
local var_0_93 = 8

local function var_0_94()
	local var_23_0, var_23_1, var_23_2 = var_0_91()

	return var_23_0, var_23_1, var_23_2, var_0_92
end

local function var_0_95()
	local var_24_0, var_24_1, var_24_2, var_24_3 = var_0_91()
	local var_24_4 = var_0_92 + var_0_93

	return var_24_0, var_24_1 + var_24_4, var_24_2, var_24_3 - var_24_4
end

local function var_0_96(arg_25_0)
	return var_0_83(), var_0_84(arg_25_0), var_0_81, var_0_80
end

local function var_0_97(arg_26_0, arg_26_1, arg_26_2, arg_26_3, arg_26_4, arg_26_5)
	return arg_26_2 <= arg_26_0 and arg_26_0 <= arg_26_2 + arg_26_4 and arg_26_3 <= arg_26_1 and arg_26_1 <= arg_26_3 + arg_26_5
end

local function var_0_98(arg_27_0, arg_27_1)
	local var_27_0
	local var_27_1
	local var_27_2

	for iter_27_0, iter_27_1 in ipairs(var_0_45) do
		if not iter_27_1.dragging and var_0_3.isOverBody(iter_27_1, arg_27_0, arg_27_1) then
			local var_27_3 = iter_27_1.zStamp or 0

			if not var_27_1 or var_27_2 <= var_27_3 then
				var_27_0, var_27_1, var_27_2 = iter_27_0, iter_27_1, var_27_3
			end
		end
	end

	return var_27_0, var_27_1, var_27_2
end

local function var_0_99()
	for iter_28_0, iter_28_1 in ipairs(var_0_35) do
		if iter_28_1.mode == "atSlot" and not iter_28_1.flipped then
			return false
		end
	end

	if #var_0_35 ~= 1 then
		return false
	end

	local var_28_0 = var_0_5.now()

	for iter_28_2, iter_28_3 in ipairs(var_0_35) do
		if not var_0_2.revealsDone(iter_28_3, var_28_0) then
			return false
		end
	end

	return true
end

var_0_20.allRevealed = var_0_99

local function var_0_100()
	return #var_0_45 < var_0_27
end

local function var_0_101()
	return var_0_31 == "empty" and not require("jumpscare").pending() and not require("mrshrimp").holdsBench()
end

function var_0_20.newKey(arg_31_0)
	return {
		hover = false,
		tabRotation = 0,
		tabRotVel = 0,
		tabYOffset = 0,
		peel = arg_31_0 and 1 or 0,
		twist = arg_31_0 and 2 * math.pi or 0,
		released = arg_31_0 or false,
		primed = arg_31_0 or nil
	}
end

function var_0_20.restingEntry(arg_32_0, arg_32_1, arg_32_2, arg_32_3, arg_32_4, arg_32_5, arg_32_6, arg_32_7)
	return {
		vy = 0,
		vx = 0,
		vrot = 0,
		case = arg_32_0,
		x = arg_32_1,
		y = arg_32_2,
		targetX = arg_32_1,
		targetY = arg_32_2,
		rotation = arg_32_3,
		restRotation = arg_32_3,
		scale = var_0_26,
		w = arg_32_4,
		h = arg_32_5,
		seed = arg_32_6,
		key = arg_32_7
	}
end

local function var_0_102(arg_33_0, arg_33_1)
	arg_33_1 = arg_33_1 or {}

	if not arg_33_1.free and arg_33_0 then
		var_0_8.pay(arg_33_0)

		if arg_33_0.sarduun then
			var_0_7.trenchBought = true
		end
	end

	if arg_33_1.quiet then
		-- block empty
	elseif arg_33_1.silent then
		var_0_6.playSfx(var_0_6.sounds.tinSeat, true)
	else
		var_0_6.playSfx(var_0_6.sounds.buyTin, true)
	end

	if not arg_33_1.free then
		var_0_61()
	end

	local var_33_0
	local var_33_1

	if arg_33_1.atX and arg_33_1.atY then
		var_33_0, var_33_1 = arg_33_1.atX, arg_33_1.atY
	else
		var_33_0, var_33_1 = var_0_17.pickSpot(var_0_21)
	end

	local var_33_2, var_33_3, var_33_4, var_33_5 = var_0_17.throwFrom(var_33_0, var_33_1, var_0_22)
	local var_33_6 = var_0_0.rand(-2.6, 2.6)
	local var_33_7 = {
		rotation = 0,
		case = arg_33_0,
		x = var_33_2,
		y = var_33_3,
		vx = var_33_4,
		vy = var_33_5,
		targetX = var_33_0,
		targetY = var_33_1,
		vrot = var_33_6,
		scale = var_0_26,
		w = var_0_25,
		h = var_0_24,
		seed = love.math.random(1, 999999),
		zStamp = love.timer.getTime(),
		key = var_0_20.newKey(),
		force = {
			affixes = arg_33_1.forceAffixes,
			signature = arg_33_1.forceSignature,
			stickers = arg_33_1.forceStickers,
			ticket = arg_33_1.forceTicket,
			prestige = arg_33_1.forcePrestige,
			jackpot = arg_33_1.forceJackpot,
			species = arg_33_1.forceSpecies
		}
	}

	var_0_17.applyTinEntryDefaults(var_33_7, arg_33_0)

	var_33_7.premium = arg_33_1.premium

	if var_33_7.premium == nil and not arg_33_1.free and require("gilding").gildable(arg_33_0) and love.math.random() < require("upgrades").gildChance() then
		var_33_7.premium = true
	end

	require("barnacles").roll(var_33_7)

	if var_33_7.key.barnacles and not var_0_7.crustShown then
		var_0_7.crustShown = true

		if not require("upgrades").hasScraper() then
			require("mrshrimp").queueTalk("crust", true)
		end
	end

	table.insert(var_0_45, var_33_7)
	require("coop").onCanAdded(var_33_7)
	require("save").markDirty()

	return var_33_7
end

local function var_0_103(arg_34_0)
	arg_34_0.lidless = true
	arg_34_0.released = true
	arg_34_0.primed = true
	arg_34_0.peel = 1
	arg_34_0.twist = 2 * math.pi
end

var_0_20.stripLid = var_0_103

local function var_0_104(arg_35_0)
	local var_35_0 = var_0_45[arg_35_0]

	table.remove(var_0_45, arg_35_0)
	require("coop").onTake(var_35_0)
	require("save").markDirty()

	var_0_20.activeMachineOut = var_35_0.machineOut or nil
	var_0_20.activePrinted = var_35_0.printed or nil

	if var_35_0.machineOut and var_35_0.key and not var_35_0.key.released and require("upgrades").hasLidPuller() then
		var_0_103(var_35_0.key)
	end

	var_0_35 = {}

	var_0_4.clear()
	var_0_5.clear()

	local function var_35_1(arg_36_0, arg_36_1, arg_36_2)
		var_0_32 = {
			scale = 1,
			rotation = 0,
			x = var_0_21 / 2,
			y = var_0_28,
			startX = arg_36_0,
			startY = arg_36_1,
			targetX = var_0_21 / 2,
			targetY = var_0_28,
			startRotation = arg_36_2,
			w = var_35_0.w,
			h = var_35_0.h,
			seed = var_35_0.seed,
			caseLabelStart = love.timer.getTime()
		}

		var_0_17.applyTinEntryDefaults(var_0_32, var_35_0)

		var_0_33 = var_35_0.key
	end

	var_0_43 = var_35_0.case

	require("caseodds").clearReveal()

	var_0_62 = var_0_20.spawnForce(var_35_0)

	var_0_20.pickleReroll(var_35_0)

	if var_35_0.parkedFishes then
		var_0_44 = var_35_0.totalEarned or 0
		var_0_50 = var_35_0.headlineRevealStart

		var_35_1(var_35_0.targetX or var_35_0.x, var_35_0.targetY or var_35_0.y, var_35_0.restRotation or var_35_0.rotation or 0)

		for iter_35_0, iter_35_1 in ipairs(var_35_0.parkedFishes) do
			iter_35_1.x = var_0_32.x + (iter_35_1.relX or 0)
			iter_35_1.y = var_0_32.y + (iter_35_1.relY or 0)
			iter_35_1.slotX = var_0_32.x + (iter_35_1.relSlotX or iter_35_1.relX or 0)
			iter_35_1.slotY = var_0_32.y + (iter_35_1.relSlotY or iter_35_1.relY or 0)
			iter_35_1.relX, iter_35_1.relY, iter_35_1.relSlotX, iter_35_1.relSlotY = nil

			table.insert(var_0_35, iter_35_1)
		end

		local var_35_2 = var_35_0.tinPhase or "idle"

		if var_35_2 == "growing" or var_35_2 == "dragging" then
			var_35_2 = "idle"
		end

		if var_35_2 == "popped" then
			var_35_2 = "opened"
		end

		var_0_31 = var_35_2

		if var_35_2 == "opened" and not var_0_50 then
			var_0_50 = var_0_5.now()
		end

		if var_35_2 == "opened" then
			local var_35_3 = var_0_5.now()

			for iter_35_2, iter_35_3 in ipairs(var_0_35) do
				if iter_35_3.flipped then
					if iter_35_3.reveals then
						iter_35_3.revealAnchor = var_35_3 - 1000
					else
						iter_35_3.revealAnchor = var_35_3

						var_0_15.build(iter_35_3)
						var_0_15.schedule(iter_35_3)
					end

					if var_0_43 and not iter_35_3.isEmpty and not iter_35_3.isPickle and not iter_35_3.isTicket and iter_35_3.type and iter_35_3.type.id then
						require("caseodds").restoreReveal(var_0_43.id, iter_35_3.type.id)
					end
				end
			end
		end

		return
	end

	var_0_44 = 0

	var_35_1(var_35_0.x, var_35_0.y, var_35_0.rotation or 0)

	var_0_31 = "growing"
end

local function var_0_105()
	var_0_32 = nil
	var_0_33 = nil
	var_0_35 = {}
	var_0_43 = nil
	var_0_62 = {}
	var_0_44 = 0
	var_0_50 = nil
	var_0_31 = "empty"
	var_0_36 = 0
	var_0_37, var_0_38 = 0, 0

	var_0_18.reset()

	var_0_49 = {}
	var_0_47 = nil
	var_0_20.heldFish = nil

	require("fishframe").cancel()
	require("coop").onActiveGone()
	require("save").snapshot()
end

local function var_0_106()
	if not var_0_32 or var_0_31 == "empty" then
		return
	end

	if (var_0_31 == "popped" or var_0_31 == "opened") and var_0_35[1] and var_0_35[1].isSarduun then
		return
	end

	if var_0_35 and require("john").locksCan(var_0_35[1]) then
		return
	end

	var_0_6.sounds.dragTick:stop()

	local var_38_0 = var_0_31

	if var_38_0 == "growing" or var_38_0 == "dragging" then
		var_38_0 = "idle"
	elseif var_38_0 == "popped" then
		var_38_0 = "opened"
	end

	local var_38_1 = {}

	for iter_38_0, iter_38_1 in ipairs(var_0_35) do
		if iter_38_1.flipping then
			iter_38_1.flipping = false
			iter_38_1.flipT = 1
			iter_38_1.midSwap = nil
			iter_38_1.flipSign = -(iter_38_1.flipSign or 1)
		end

		iter_38_1.relX = iter_38_1.x - var_0_32.x
		iter_38_1.relY = iter_38_1.y - var_0_32.y
		iter_38_1.relSlotX = (iter_38_1.slotX or iter_38_1.x) - var_0_32.x
		iter_38_1.relSlotY = (iter_38_1.slotY or iter_38_1.y) - var_0_32.y
		iter_38_1.tiltT = 0
		iter_38_1.tiltPointerX = nil
		iter_38_1.tiltPointerY = nil
		iter_38_1.hover = false
		iter_38_1.dropping = nil

		if iter_38_1.mode == "framed" then
			iter_38_1.mode, iter_38_1.framedT = "atSlot"

			require("fishframe").cancel()
		end

		iter_38_1.dragDX, iter_38_1.dragDY, iter_38_1.dragRot = 0, 0, 0
		iter_38_1.dropVX, iter_38_1.dropVY = 0, 0
		iter_38_1.dragVX, iter_38_1.dragVY, iter_38_1.spinV = 0, 0, 0

		table.insert(var_38_1, iter_38_1)
	end

	local var_38_2 = var_0_32.startX or var_0_32.x
	local var_38_3 = var_0_32.startY or var_0_32.y
	local var_38_4 = var_0_32.startRotation or 0
	local var_38_5 = var_0_20.restingEntry(var_0_43, var_38_2, var_38_3, var_38_4, var_0_32.w, var_0_32.h, var_0_32.seed, {
		hover = false,
		tabYOffset = 0,
		peel = var_0_33 and var_0_33.peel or 0,
		twist = var_0_33 and var_0_33.twist or 0,
		primeProgress = var_0_33 and var_0_33.primeProgress or 0,
		clicksToPrime = var_0_33 and var_0_33.clicksToPrime,
		released = var_0_33 and var_0_33.released or false,
		seen = var_0_33 and var_0_33.seen or nil,
		lidless = var_0_33 and var_0_33.lidless or nil,
		primed = var_0_33 and var_0_33.primed or false,
		barnacles = var_0_33 and var_0_33.barnacles,
		scraped = var_0_33 and var_0_33.scraped,
		tabRotation = var_0_33 and var_0_33.tabRotation or 0,
		tabRotVel = var_0_33 and var_0_33.tabRotVel or 0
	})

	var_38_5.force = var_0_62
	var_38_5.totalEarned = var_0_44 or 0
	var_38_5.headlineRevealStart = var_0_50
	var_38_5.tinPhase = var_38_0

	var_0_17.applyTinEntryDefaults(var_38_5, var_0_32)

	var_38_5.printed = var_0_20.activePrinted

	if #var_38_1 > 0 then
		var_38_5.parkedFishes = var_38_1
	end

	table.insert(var_0_45, var_38_5)
	require("coop").onPutback(var_38_5)
	var_0_20.clunk(0.8)
	var_0_105()
	var_0_4.clear()
	var_0_5.clear()
end

function var_0_19.snapshotQueue()
	return require("benchsave").snapshot()
end

function var_0_19.restoreQueue(arg_40_0)
	return require("benchsave").restore(arg_40_0)
end

local function var_0_107()
	var_0_35 = var_0_12.rollCan(var_0_43, require("john").forceFor(var_0_43, var_0_62), var_0_32, 1)

	if var_0_33 and not var_0_33.clicksToPrime then
		local var_41_0 = var_0_8.clicksFor(var_0_43, var_0_30)
		local var_41_1 = var_0_35[1]
		local var_41_2 = var_41_1 and not var_41_1.isTicket and var_41_1.value or 0
		local var_41_3 = var_41_0 + math.min(6, math.floor(math.log(1 + var_41_2 / 10) * 1.3))

		if var_0_43 and var_0_43.upgradeScaled then
			local var_41_4 = require("upgrades")
			local var_41_5 = 6

			var_41_3 = var_41_3 * var_41_4.tapStrength() + var_41_3 / var_41_5 * var_41_4.autoTapRate()
		end

		var_0_33.clicksToPrime = math.max(1, math.floor(var_41_3 + 0.5))
	end
end

local function var_0_108(arg_42_0)
	var_0_20.pickleReroll(arg_42_0, true)

	if arg_42_0.parkedFishes then
		return
	end

	local var_42_0 = var_0_20.spawnForce(arg_42_0)

	var_42_0.machine = true

	local var_42_1 = var_0_12.rollCan(arg_42_0.case, require("john").forceFor(arg_42_0.case, var_42_0), {
		y = 0,
		scale = 1,
		x = 0,
		w = arg_42_0.w,
		h = arg_42_0.h
	}, 1)

	for iter_42_0, iter_42_1 in ipairs(var_42_1) do
		iter_42_1.relX, iter_42_1.relY = iter_42_1.x, iter_42_1.y
		iter_42_1.relSlotX, iter_42_1.relSlotY = iter_42_1.slotX or iter_42_1.x, iter_42_1.slotY or iter_42_1.y
		iter_42_1.atSlotTime = 1
	end

	arg_42_0.parkedFishes = var_42_1
end

var_0_20.rollContents = var_0_108

function var_0_20.eachHeldCan(arg_43_0)
	for iter_43_0, iter_43_1 in ipairs(var_0_45 or {}) do
		if arg_43_0(iter_43_1) then
			return true
		end
	end

	local var_43_0 = var_0_41.carrying()

	if var_43_0 and arg_43_0(var_43_0) then
		return true
	end

	for iter_43_2, iter_43_3 in ipairs(require("opener").heldEntries()) do
		if arg_43_0(iter_43_3) then
			return true
		end
	end

	for iter_43_4, iter_43_5 in ipairs(require("printer").heldEntries()) do
		if arg_43_0(iter_43_5) then
			return true
		end
	end

	return false
end

function var_0_20.insidesSeen(arg_44_0, arg_44_1)
	return arg_44_0 ~= nil and (arg_44_0.seen or arg_44_0.released or arg_44_1 ~= "twist" and (arg_44_0.peel or 0) >= 0.02)
end

require("pickles").held = function()
	local var_45_0 = var_0_35 and var_0_35[1]
	local var_45_1 = var_45_0 ~= nil and var_45_0.pickleLuck == true
	local var_45_2 = var_45_1 and 1 or 0

	var_0_20.eachHeldCan(function(arg_46_0)
		local var_46_0 = arg_46_0.parkedFishes and arg_46_0.parkedFishes[1]

		if var_46_0 and var_46_0.pickleLuck and var_0_20.insidesSeen(arg_46_0.key, arg_46_0.openType) then
			var_45_2 = var_45_2 + 1
		end
	end)

	return var_45_2, var_45_1, var_45_0 ~= nil
end

function var_0_20.pickleReroll(arg_47_0, arg_47_1)
	local var_47_0 = arg_47_0.parkedFishes and arg_47_0.parkedFishes[1]

	if not var_47_0 or var_0_20.insidesSeen(arg_47_0.key, arg_47_0.openType) or var_0_12.isForcedPull(arg_47_0.force) then
		return
	end

	if var_47_0.isPickle or var_47_0.isTicket or var_47_0.isSarduun or var_47_0.type and var_47_0.type.plain then
		return
	end

	if var_47_0.pickleLuck or not arg_47_1 and require("pickles").free() > 0 then
		arg_47_0.parkedFishes = nil
	end
end

function var_0_20.refuseCans(arg_48_0)
	var_0_6.playSfx(var_0_6.sounds.tabFail, true)
	require("opener").reject()

	local var_48_0, var_48_1, var_48_2 = require("opener").target()

	var_0_20.knockBack(arg_48_0, var_48_0, var_48_1 and var_48_1 + (var_48_2 or 0) * 0.15)
end

function var_0_20.knockBack(arg_49_0, arg_49_1, arg_49_2)
	for iter_49_0, iter_49_1 in ipairs(arg_49_0 or {}) do
		local var_49_0 = iter_49_1.x - (arg_49_1 or iter_49_1.x)
		local var_49_1 = iter_49_1.y - (arg_49_2 or iter_49_1.y)
		local var_49_2 = math.sqrt(var_49_0 * var_49_0 + var_49_1 * var_49_1)

		if var_49_2 < 1 then
			var_49_0, var_49_1, var_49_2 = love.math.random() < 0.5 and -1 or 1, 1, math.sqrt(2)
		end

		local var_49_3 = var_0_0.rand(110, 150)
		local var_49_4 = var_0_17.clampX(iter_49_1.x + var_49_0 / var_49_2 * var_49_3, var_0_21)
		local var_49_5 = var_0_17.clampY(iter_49_1.y + var_49_1 / var_49_2 * var_49_3)

		iter_49_1.vx, iter_49_1.vy = var_0_17.tossToward(iter_49_1.x, iter_49_1.y, var_49_4, var_49_5)
		iter_49_1.targetX, iter_49_1.targetY = var_49_4, var_49_5
		iter_49_1.vrot = var_0_0.rand(2.5, 4.5) * (var_49_0 >= 0 and 1 or -1)
		iter_49_1.squashX, iter_49_1.squashY, iter_49_1.shake = 1.14, 0.86, 6
	end
end

function var_0_20.refuseCrusted(arg_50_0)
	var_0_20.refuseCans(arg_50_0)
	require("mrshrimp").barnacleRefusal()
end

function var_0_20.crustRefused(arg_51_0)
	return require("barnacles").blocking(arg_51_0) and not require("upgrades").hasScraper()
end

function var_0_20.scrapeIn(arg_52_0)
	local var_52_0 = arg_52_0 and arg_52_0.key

	while var_52_0 and var_52_0.barnacles and var_52_0.barnacles[1] do
		local var_52_1 = var_52_0.barnacles[1]
		local var_52_2, var_52_3 = var_0_3.toWorld(arg_52_0, var_52_1.x, var_52_1.y)

		require("barnacles").knockOff(var_52_0, var_52_1, var_52_2, var_52_3, arg_52_0.scale or 1)
	end
end

function var_0_20.openerFinish(arg_53_0, arg_53_1, arg_53_2)
	var_0_108(arg_53_0)

	local var_53_0 = arg_53_0.key and arg_53_0.key.clicksToPrime or var_0_8.clicksFor(arg_53_0.case, var_0_30)

	arg_53_0.key = arg_53_0.key or {}
	arg_53_0.key.clicksToPrime = var_53_0
	arg_53_0.key.primeProgress = var_53_0
	arg_53_0.key.primed = true
	arg_53_0.key.released = false
	arg_53_0.key.peel = math.max(arg_53_0.key.peel or 0, 0.5)
	arg_53_0.key.twist = math.max(arg_53_0.key.twist or 0, 1 * math.pi)
	arg_53_0.key.hover = false
	arg_53_0.key.barnacles = nil

	if require("upgrades").hasLidPuller() then
		var_0_103(arg_53_0.key)
	end

	arg_53_0.tinPhase = "idle"
	arg_53_0.totalEarned = arg_53_0.totalEarned or 0
	arg_53_0.machineOut = true
	arg_53_0.localOut = true

	local var_53_1 = require("georgeflow")
	local var_53_2 = var_53_1.working() and var_53_1.isKeeper(arg_53_0)

	if var_53_2 then
		arg_53_0.setAside, arg_53_0.tentacleSkip = true, true
	end

	local var_53_3 = 0

	for iter_53_0, iter_53_1 in ipairs(var_0_45) do
		if iter_53_1.machineOut and (iter_53_1.setAside and true or false) == var_53_2 then
			var_53_3 = var_53_3 + 1
		end
	end

	local var_53_4 = arg_53_1
	local var_53_5 = arg_53_2 + 120

	if var_53_2 then
		var_53_4, var_53_5 = var_0_17.clampX(var_0_21, var_0_21) - 3, var_0_17.clampY(math.huge) - 30
	end

	local var_53_6 = var_0_17.clampX(var_53_4 + (var_53_3 % 2 == 0 and 3 or -3), var_0_21)
	local var_53_7 = var_0_17.clampY(var_53_5 + var_53_3 * 4)

	arg_53_0.x, arg_53_0.y = arg_53_1, arg_53_2
	arg_53_0.vx, arg_53_0.vy = var_0_17.tossToward(arg_53_1, arg_53_2, var_53_6, var_53_7)
	arg_53_0.vrot = var_0_0.rand(-1.5, 1.5)
	arg_53_0.targetX, arg_53_0.targetY = var_53_6, var_53_7
	arg_53_0.restRotation = var_53_3 % 2 == 0 and 0.05 or -0.05
	arg_53_0.dragging, arg_53_0.held = false, false
	arg_53_0.dragTilt, arg_53_0.dragTiltTarget = 0, 0

	table.insert(var_0_45, arg_53_0)
	require("coop").onCanAdded(arg_53_0)
	require("save").markDirty()
	var_0_6.playSfx(var_0_6.sounds.tinSeat, true)
end

function var_0_20.advanceMachineOut()
	if require("jumpscare").pending() or require("mrshrimp").holdsBench() then
		return false
	end

	for iter_54_0, iter_54_1 in ipairs(var_0_45) do
		if iter_54_1.machineOut then
			var_0_104(iter_54_0)

			return true
		end
	end

	return false
end

local var_0_109 = {
	legendary = 80,
	exclusive = 40,
	common = 6,
	uncommon = 12,
	eldritch = 100,
	rare = 22,
	epic = 40
}

local function var_0_110(arg_55_0)
	local var_55_0 = arg_55_0.type and arg_55_0.type.rarity
	local var_55_1 = var_0_2.rarityLook(arg_55_0.type)
	local var_55_2 = var_0_109[var_55_0] or var_0_109.common

	for iter_55_0 = 1, var_55_2 do
		local var_55_3 = var_0_0.rand(0, math.pi * 2)
		local var_55_4 = var_0_0.rand(2, 8)

		var_0_4.spawn({
			life = 1,
			type = "reveal",
			x = arg_55_0.x,
			y = arg_55_0.y,
			vx = math.cos(var_55_3) * var_55_4,
			vy = math.sin(var_55_3) * var_55_4,
			r = var_0_0.rand(1.5, 3.5),
			decay = var_0_0.rand(0.025, 0.05),
			color = var_55_1.color
		})
	end
end

local function var_0_111(arg_56_0, arg_56_1, arg_56_2)
	require("achievements").emit({
		type = "tin_opened",
		case = arg_56_0,
		gilded = arg_56_1 and true or false,
		byHand = arg_56_2
	})

	if arg_56_0 and arg_56_0.id then
		return require("caselevels").markOpened(arg_56_0.id)
	end

	return 0
end

var_0_20.recordOpen = var_0_111

local function var_0_112(arg_57_0)
	if require("coop").assistActive() then
		if var_0_33 then
			var_0_33.peel = math.min(var_0_33.peel or 0, 0.98)
		end

		return
	end

	var_0_31 = "popped"
	var_0_33.released = true

	if var_0_35[1] and var_0_35[1].pickleLuck then
		require("pickles").used()

		for iter_57_0, iter_57_1 in ipairs(var_0_35) do
			iter_57_1.pickleLuck = nil
		end
	end

	var_0_36 = require("prefs").get("popFlash") and 0.65 or 0
	var_0_32.shake = 18
	var_0_32.squashY = 0.88
	var_0_32.squashX = 1.1

	if var_0_43 and var_0_43.id == "midnight" then
		require("anglerscare").start(var_0_20.nudge)
	end

	local var_57_0 = var_0_111(var_0_43, var_0_62.premium, arg_57_0 == true)

	var_0_20.pendingCaseLevels = (var_0_20.pendingCaseLevels or 0) + var_57_0

	if var_57_0 > 0 and var_0_43 and require("caselevels").isMaxed(var_0_43.id) then
		var_0_20.noteMaxLevel()
	end

	require("coop").onPopped(var_0_35 and var_0_35[1])
	var_0_6.playSfx(var_0_6.sounds.canLid, true)
	var_0_6.sounds.dragTick:stop()

	local var_57_1 = var_0_32.openType == "twist"

	if not var_0_33.lidless then
		var_0_32.lidPiece = {
			sweep = -0.4,
			flash = 1,
			x = var_0_32.x,
			y = var_0_32.y,
			vx = var_0_0.rand(-3, 3),
			vy = var_0_0.rand(-6, -3),
			rotation = var_57_1 and (var_0_33.twist or 0) or 0,
			vrotation = var_57_1 and var_0_0.rand(0.12, 0.3) or var_0_0.rand(-0.22, 0.22)
		}
	end

	local var_57_2 = love.timer.getTime()
	local var_57_3 = false

	for iter_57_2, iter_57_3 in ipairs(var_0_35) do
		iter_57_3.faceDown = false
		iter_57_3.openedAt = var_57_2

		if not iter_57_3.isEmpty and not iter_57_3.flipped then
			iter_57_3.flipped = true
			iter_57_3.showHalo = true
			iter_57_3.revealStaging = true

			var_0_110(iter_57_3)

			if iter_57_3.isPickle then
				iter_57_3.reveals = {}
			elseif iter_57_3.isTicket then
				iter_57_3.reveals = {}

				require("achievements").emit({
					type = "ticket_pulled",
					case = var_0_43
				})
			else
				var_0_44 = var_0_44 + iter_57_3.value

				local var_57_4 = require("upgrades")

				if (not iter_57_3.type or not iter_57_3.type.plain) and (iter_57_3.doubleForced or var_57_4.hasJackpot() and love.math.random() < var_57_4.jackpotChance()) then
					iter_57_3.doubleRoll = "offer"
				end

				require("achievements").emit({
					type = "fish_revealed",
					fish = iter_57_3,
					case = var_0_43
				})

				if var_0_43 and iter_57_3.type and iter_57_3.type.id then
					local var_57_5 = not require("fishlevels").isCaught(iter_57_3.type.id)

					require("caseodds").flagReveal(var_0_43.id, iter_57_3.type.id, var_57_5)

					if require("logbook").isNewCatch(iter_57_3) then
						var_57_3 = true
					end
				end
			end
		end
	end

	local var_57_6 = require("rarestings").atPop(var_0_35)

	require("canburst").atPop(var_0_43, var_0_32)

	if var_57_6 then
		var_0_20.rareFx(var_57_6)
	elseif var_57_3 then
		var_0_6.playVoice(var_0_6.sounds.rareReveal, 1.18, 0.75)
	end

	if not var_0_7.legendShown and require("mrshrimp").available() and not require("net").started then
		for iter_57_4, iter_57_5 in ipairs(var_0_35) do
			if not iter_57_5.isEmpty and not iter_57_5.isTicket and iter_57_5.type and iter_57_5.type.rarity == "legendary" then
				var_0_7.legendShown = true

				require("save").markDirty()
				require("mrshrimp").queueTalk("legendary")

				break
			end
		end
	end

	if var_0_43 and var_0_43.id == "still_life" and not var_0_7.shrimpSaid.sartines and require("mrshrimp").available() and not require("net").started then
		for iter_57_6, iter_57_7 in ipairs(var_0_35) do
			if not iter_57_7.isEmpty and not iter_57_7.isTicket and not iter_57_7.isPickle and iter_57_7.type then
				var_0_7.shrimpSaid.sartines = true

				require("save").markDirty()
				require("mrshrimp").queueTalk("sartines")

				break
			end
		end
	end

	if not var_0_7.emptyShown and var_0_43 and (var_0_43.emptyChance or 0) >= 0.5 and var_0_35[1] then
		local var_57_7 = true

		for iter_57_8, iter_57_9 in ipairs(var_0_35) do
			if not iter_57_9.isEmpty then
				var_57_7 = false
			end
		end

		if var_57_7 then
			var_0_7.emptyShown = true
			var_0_7.firstEmptyShown = true

			require("mrshrimp").queueTalk("luck")
		end
	end

	if not var_0_7.firstEmptyShown and var_0_35[1] and require("mrshrimp").available() and not require("net").started then
		local var_57_8 = true

		for iter_57_10, iter_57_11 in ipairs(var_0_35) do
			if not iter_57_11.isEmpty or iter_57_11.isSarduun then
				var_57_8 = false
			end
		end

		if var_57_8 then
			var_0_7.firstEmptyShown = true

			require("save").markDirty()
			require("mrshrimp").queueTalk(var_0_7.upgradesUnlocked() and "empty" or "empty_early")
		end
	end

	local var_57_9 = var_0_32

	var_0_5.after(var_0_2.REVEAL_POP_WAIT, function()
		if var_0_32 ~= var_57_9 or var_0_31 ~= "popped" then
			return
		end

		var_0_31 = "opened"

		local var_58_0 = var_0_5.now()

		var_0_50 = var_58_0

		for iter_58_0, iter_58_1 in ipairs(var_0_35) do
			iter_58_1.revealAnchor = var_58_0
			iter_58_1.revealStaging = nil

			if not iter_58_1.isEmpty and not iter_58_1.isTicket and not iter_58_1.reveals then
				var_0_15.build(iter_58_1)
				var_0_15.schedule(iter_58_1)
			end
		end
	end)
end

function var_0_20.sharkBite()
	if var_0_31 ~= "idle" or not var_0_32 or not var_0_33 or require("coop").assistActive() then
		return
	end

	local var_59_0 = var_0_35[1]

	require("achievements").emit({
		type = "shark_bite",
		species = var_59_0 and var_59_0.type and var_59_0.type.id
	})
	require("barnacles").biteOff(var_0_32, var_0_33)

	local var_59_1 = var_0_33.clicksToPrime or var_0_8.clicksFor(var_0_43, var_0_30)

	var_0_33.clicksToPrime = var_59_1
	var_0_33.primeProgress = var_59_1
	var_0_33.primed = true
	var_0_33.peel = 1
	var_0_33.twist = 2 * math.pi

	var_0_18.push(3)
	var_0_112()
end

function var_0_20.flipDouble(arg_60_0)
	if arg_60_0.doubleRoll ~= "offer" or not var_0_2.revealsDone(arg_60_0, var_0_5.now()) then
		return
	end

	local var_60_0 = require("upgrades")

	require("save").markDirty()

	if not arg_60_0.doubleForced and not (love.math.random() < var_60_0.DOUBLE_FLIP_ODDS) then
		arg_60_0.doubleRoll = "lost"
		arg_60_0.doubleAt = var_0_5.now()
		var_0_44 = (var_0_44 or 0) - (arg_60_0.value or 0)
		arg_60_0.value = 0

		require("coop").noteActiveValue(0)
		require("doubleoffer").miss()
		var_0_6.playVoice(var_0_6.sounds.tinHandle, var_0_0.rand(0.55, 0.6), 1)

		if var_0_32 then
			var_0_32.shake = math.max(var_0_32.shake or 0, 12)
		end

		var_0_20.nudge(6)

		return
	end

	arg_60_0.doubleRoll = "hit"
	arg_60_0.doubleAt = var_0_5.now()

	local var_60_1 = arg_60_0.value or 0

	arg_60_0.value = var_0_0.roundValue(var_60_1 * var_60_0.JACKPOT_MULT)
	var_0_44 = (var_0_44 or 0) + (arg_60_0.value - var_60_1)

	require("coop").noteActiveValue(arg_60_0.value)
	require("doubleoffer").hit(var_60_1, arg_60_0.value)
	var_0_20.rareFx(require("rarestings").doubleHit())
	var_0_6.playVoice(var_0_6.sounds.revealBeat, 1.35, 1)
	var_0_110(arg_60_0)
	var_0_20.nudge(8)

	arg_60_0.recoil = 1
	arg_60_0.recoilAngle = (love.math.random() * 2 - 1) * 0.3
end

local function var_0_113(arg_61_0)
	if arg_61_0.isEmpty then
		return
	end

	if arg_61_0.mode ~= "atSlot" or arg_61_0.flipping then
		return
	end

	arg_61_0.flipping = true
	arg_61_0.flipT = 0

	var_0_61()
end

local var_0_114 = setmetatable({
	FALL_G = 5000,
	MOUTH_PAD = 16,
	PAD_FLING = 1500,
	STICK = {
		FALL = 0.28,
		TWIST = 0.4,
		BACK = 0.22,
		NUDGE = 5,
		ARC = 90
	}
}, {
	__index = require("grab")
})

function var_0_114.toWorld(arg_62_0, arg_62_1)
	local var_62_0 = var_0_18.zoom()

	if not var_0_32 or var_62_0 == 1 then
		return arg_62_0, arg_62_1
	end

	return var_0_32.x + (arg_62_0 - var_0_32.x) / var_62_0, var_0_32.y + (arg_62_1 - var_0_32.y) / var_62_0
end

function var_0_20.canGrabAt(arg_63_0, arg_63_1)
	if var_0_31 ~= "opened" or var_0_20.heldFish or require("mrshrimp").talking() or require("sarduun").showing() then
		return false
	end

	local var_63_0, var_63_1 = var_0_114.toWorld(arg_63_0, arg_63_1)

	for iter_63_0, iter_63_1 in ipairs(var_0_35) do
		if iter_63_1.mode == "atSlot" and not iter_63_1.isEmpty and not iter_63_1.dropping and var_0_114.isOver(iter_63_1, var_63_0, var_63_1) then
			return true
		end
	end

	local var_63_2 = var_0_35[1]

	if var_63_2 and var_63_2.isEmpty and not var_63_2.isSarduun and var_0_99() and var_0_32 and not var_0_47 and var_0_3.isOverBody(var_0_32, arg_63_0, arg_63_1) then
		return true
	end

	return false
end

function var_0_20.overOpenFish(arg_64_0, arg_64_1)
	if var_0_31 ~= "opened" then
		return false
	end

	local var_64_0, var_64_1 = var_0_114.toWorld(arg_64_0, arg_64_1)

	for iter_64_0, iter_64_1 in ipairs(var_0_35) do
		if iter_64_1.mode == "atSlot" and not iter_64_1.dropping and var_0_2.artHit(iter_64_1, var_0_114.fishLocal(iter_64_1, var_64_0, var_64_1)) then
			return true
		end
	end

	return false
end

function var_0_114.grab(arg_65_0, arg_65_1, arg_65_2)
	local var_65_0, var_65_1 = var_0_114.toWorld(arg_65_1, arg_65_2)

	arg_65_0.grabLX, arg_65_0.grabLY = var_0_114.fishLocal(arg_65_0, var_65_0, var_65_1)
	arg_65_0.pinX, arg_65_0.pinY = var_65_0, var_65_1
	arg_65_0.pinVX, arg_65_0.pinVY = 0, 0
	arg_65_0.grabSX, arg_65_0.grabSY = arg_65_1, arg_65_2
	arg_65_0.grabT, arg_65_0.grabMoved = 0, false
	arg_65_0.dragRot = arg_65_0.dragRot or 0
	arg_65_0.spinV = arg_65_0.spinV or 0
	arg_65_0.boomerang = nil
	arg_65_0.fidX, arg_65_0.fidY = arg_65_1, arg_65_2
	var_0_20.heldFish = arg_65_0
end

local var_0_115 = {
	BACK = 900,
	LEAK = 350,
	LIMIT = 3500,
	FLIP = 900
}

local function var_0_116(arg_66_0)
	if arg_66_0.isEmpty or (arg_66_0.fiddle or 0) < var_0_115.LIMIT then
		return
	end

	require("mrshrimp").fiddleTalk()
end

local function var_0_117(arg_67_0, arg_67_1)
	if not var_0_32 then
		return false
	end

	local var_67_0, var_67_1 = var_0_114.toWorld(arg_67_0, arg_67_1)

	return var_0_3.isOverArt(var_0_32, var_67_0, var_67_1, var_0_114.MOUTH_PAD)
end

function var_0_20.overCan(arg_68_0, arg_68_1)
	return var_0_117(arg_68_0, arg_68_1)
end

function var_0_114.fling(arg_69_0, arg_69_1, arg_69_2)
	if not arg_69_0 or arg_69_0.dropping then
		return
	end

	arg_69_0.dropping = true
	arg_69_0.dropVX, arg_69_0.dropVY = arg_69_1 or 0, arg_69_2 or 0
	arg_69_0.tiltT, arg_69_0.holdT = 0, 0
	arg_69_0.dragDX, arg_69_0.dragDY, arg_69_0.dragRot = arg_69_0.dragDX or 0, arg_69_0.dragDY or 0, arg_69_0.dragRot or 0

	var_0_6.playSfx(var_0_6.sounds.fishPlop, true, 0.5)
end

function var_0_114.release()
	local var_70_0 = var_0_20.heldFish

	var_0_20.heldFish = nil

	if not var_70_0 then
		return
	end

	if var_70_0.isPickle then
		if not var_70_0.grabMoved then
			var_0_20.eatPickle(var_70_0)
		else
			var_70_0.dragVX, var_70_0.dragVY = var_0_114.throwOf(var_70_0)

			var_0_6.playSfx(var_0_6.sounds.fishPlop, true, 0.3)
		end

		return
	end

	if not var_70_0.grabMoved then
		var_70_0.fiddle = (var_70_0.fiddle or 0) + var_0_115.FLIP
	elseif var_0_117(var_0_34.x, var_0_34.y) then
		var_70_0.fiddle = (var_70_0.fiddle or 0) + var_0_115.BACK
	end

	var_0_116(var_70_0)

	if not var_70_0.grabMoved then
		var_0_113(var_70_0)

		return
	end

	if var_0_20.frameFish(var_70_0, var_0_34.x, var_0_34.y) then
		return
	end

	local var_70_1, var_70_2 = var_0_114.throwOf(var_70_0)
	local var_70_3 = var_70_0.type and var_70_0.type.sticky

	if var_70_3 and not var_0_117(var_0_34.x, var_0_34.y) and require("input").mode() == "mouse" and var_70_3 > love.math.random() then
		var_70_0.boomerang = {
			t = 0,
			vx = var_70_1,
			vy = var_70_2
		}

		var_0_6.playSfx(var_0_6.sounds.fishPlop, true, 0.5)

		return
	end

	if var_0_117(var_0_34.x, var_0_34.y) then
		var_70_0.dragVX, var_70_0.dragVY = var_70_1, var_70_2

		var_0_6.playSfx(var_0_6.sounds.fishPlop, true, 0.3)
	else
		var_0_114.fling(var_70_0, var_70_1, var_70_2)
	end
end

function var_0_20.frameFish(arg_71_0, arg_71_1, arg_71_2, arg_71_3)
	local var_71_0 = require("fishframe")

	if var_0_31 ~= "opened" or not var_71_0.canTake(arg_71_0) then
		return false
	end

	if require("john").locksCan(arg_71_0) then
		return false
	end

	if not arg_71_3 and (var_0_20.overCan(arg_71_1, arg_71_2) or not var_71_0.over(arg_71_1, arg_71_2)) then
		return false
	end

	if var_0_20.heldFish == arg_71_0 then
		var_0_20.heldFish = nil
	end

	arg_71_0.mode, arg_71_0.framedT = "framed", 0
	arg_71_0.dropping, arg_71_0.boomerang, arg_71_0.stuck = nil

	var_71_0.hang(arg_71_0, arg_71_1, arg_71_2, arg_71_0.dragRot)

	return true
end

function var_0_20.pressFrame(arg_72_0, arg_72_1)
	local var_72_0 = require("fishframe")

	if var_0_31 == "empty" or require("sarduun").showing() or not var_72_0.over(arg_72_0, arg_72_1) then
		return false
	end

	local var_72_1 = var_0_35[1]

	if require("input").mode() == "focus" and var_72_1 and var_72_1.mode == "atSlot" and var_0_99() then
		local var_72_2 = var_0_18.zoom()
		local var_72_3 = var_0_32 and var_0_32.x + (var_72_1.x - var_0_32.x) * var_72_2 or arg_72_0
		local var_72_4 = var_0_32 and var_0_32.y + (var_72_1.y - var_0_32.y) * var_72_2 or arg_72_1

		if var_0_20.frameFish(var_72_1, var_72_3, var_72_4, true) then
			return true
		end
	end

	if var_0_20.overOpenFish(arg_72_0, arg_72_1) or var_0_20.overCan(arg_72_0, arg_72_1) then
		return false
	end

	var_72_0.grab(arg_72_0, arg_72_1)

	return true
end

function var_0_114.isLifted(arg_73_0)
	return var_0_31 == "opened" and (arg_73_0 == var_0_20.heldFish or (arg_73_0.holdT or 0) > 0 or (arg_73_0.dragDX or 0) ~= 0 or (arg_73_0.dragDY or 0) ~= 0 or (arg_73_0.dragRot or 0) ~= 0)
end

function var_0_114.drawLifted()
	if var_0_31 ~= "opened" then
		return
	end

	local var_74_0 = var_0_18.zoom()
	local var_74_1 = var_0_32 and var_0_32.x or var_0_21 / 2
	local var_74_2 = var_0_32 and var_0_32.y or var_0_28
	local var_74_3 = var_0_20.heldFish

	love.graphics.push()
	love.graphics.translate(var_74_1, var_74_2)
	love.graphics.scale(var_74_0, var_74_0)
	love.graphics.translate(-var_74_1, -var_74_2)
	love.graphics.setColor(1, 1, 1, 1)

	for iter_74_0, iter_74_1 in ipairs(var_0_35) do
		if iter_74_1.mode == "atSlot" and iter_74_1 ~= var_74_3 and var_0_114.isLifted(iter_74_1) then
			var_0_2.drawSlot(iter_74_1)
		end
	end

	if var_74_3 and var_74_3.mode == "atSlot" then
		var_0_2.drawSlot(var_74_3)
	end

	love.graphics.pop()
end

function var_0_114.swing(arg_75_0, arg_75_1, arg_75_2, arg_75_3, arg_75_4)
	if not arg_75_3 then
		arg_75_3, arg_75_4 = var_0_114.toWorld(var_0_34.x, var_0_34.y)
	end

	return require("grab").swing(arg_75_0, arg_75_1, arg_75_2, arg_75_3, arg_75_4)
end

function var_0_114.fall(arg_76_0, arg_76_1, arg_76_2)
	local var_76_0 = var_0_23 * (arg_76_0.slowMo or 1)

	arg_76_2 = arg_76_2 + var_0_114.FALL_G * var_76_0
	arg_76_0.dragDX = (arg_76_0.dragDX or 0) + arg_76_1 * var_76_0
	arg_76_0.dragDY = (arg_76_0.dragDY or 0) + arg_76_2 * var_76_0
	arg_76_0.dragRot = (arg_76_0.dragRot or 0) + (arg_76_0.spinV or 0) * var_76_0

	return arg_76_2
end

function var_0_114.stickBack(arg_77_0)
	local var_77_0 = arg_77_0.boomerang
	local var_77_1 = var_0_114.STICK

	var_77_0.t = var_77_0.t + var_0_23

	if var_77_0.t < var_77_1.FALL then
		var_77_0.vy = var_0_114.fall(arg_77_0, var_77_0.vx, var_77_0.vy)

		return
	end

	if not var_77_0.sx then
		local var_77_2 = math.cos(arg_77_0.dragRot)
		local var_77_3 = math.sin(arg_77_0.dragRot)

		var_77_0.sx = arg_77_0.x + arg_77_0.dragDX + arg_77_0.grabLX * var_77_2 - arg_77_0.grabLY * var_77_3
		var_77_0.sy = arg_77_0.y + arg_77_0.dragDY + arg_77_0.grabLX * var_77_3 + arg_77_0.grabLY * var_77_2
		arg_77_0.pinX, arg_77_0.pinY, arg_77_0.pinVX, arg_77_0.pinVY = var_77_0.sx, var_77_0.sy, var_77_0.vx, var_77_0.vy

		var_0_6.playVoice(var_0_6.sounds.megaWhoosh, var_0_0.rand(1.7, 1.9), 0.3)
	end

	local var_77_4 = math.min(1, (var_77_0.t - var_77_1.FALL) / var_77_1.BACK)
	local var_77_5, var_77_6 = var_0_114.toWorld(var_0_34.x, var_0_34.y)
	local var_77_7 = var_77_5 - var_77_0.sx
	local var_77_8 = var_77_6 - var_77_0.sy
	local var_77_9 = math.sqrt(var_77_7 * var_77_7 + var_77_8 * var_77_8)
	local var_77_10 = 0
	local var_77_11 = -1

	if var_77_9 > 1 then
		var_77_10, var_77_11 = -var_77_8 / var_77_9, var_77_7 / var_77_9
	end

	if var_77_11 > 0 then
		var_77_10, var_77_11 = -var_77_10, -var_77_11
	end

	local var_77_12 = math.sin(math.pi * var_77_4) * math.min(var_77_1.ARC, var_77_9 * 0.5)
	local var_77_13 = var_77_4 * var_77_4

	arg_77_0.holdT = math.min(1, (arg_77_0.holdT or 0) + var_0_23 * 16)

	local var_77_14, var_77_15 = var_0_114.halfExtents()

	var_0_114.swing(arg_77_0, var_77_14, var_77_15, var_77_0.sx + var_77_7 * var_77_13 + var_77_10 * var_77_12, var_77_0.sy + var_77_8 * var_77_13 + var_77_11 * var_77_12)

	if var_77_4 < 1 then
		return
	end

	arg_77_0.boomerang, arg_77_0.stuck, var_0_20.heldFish = nil, true, arg_77_0
	arg_77_0.recoil, arg_77_0.recoilAngle = 1, (love.math.random() < 0.5 and -1 or 1) * var_77_1.TWIST

	var_0_20.nudge(var_77_1.NUDGE)
	var_0_6.playVoice(var_0_6.sounds.trenchClick, var_0_0.rand(1.05, 1.2), 0.8)
end

function var_0_114.step(arg_78_0)
	arg_78_0.slowMo = var_0_43 and var_0_43.slowMo or nil

	var_0_2.stepPuff(arg_78_0, var_0_23, arg_78_0 == var_0_20.heldFish or arg_78_0.dropping or arg_78_0.boomerang)

	if arg_78_0.fiddle then
		arg_78_0.fiddle = math.max(0, math.min(var_0_115.LIMIT * 1.5, arg_78_0.fiddle) - var_0_115.LEAK * var_0_23)
	end

	if arg_78_0 == var_0_20.heldFish then
		if arg_78_0.fidX and not arg_78_0.stuck then
			local var_78_0 = var_0_34.x - arg_78_0.fidX
			local var_78_1 = var_0_34.y - arg_78_0.fidY
			local var_78_2 = math.sqrt(var_78_0 * var_78_0 + var_78_1 * var_78_1)

			if var_78_2 < 150 then
				arg_78_0.fiddle = (arg_78_0.fiddle or 0) + var_78_2
			end
		end

		arg_78_0.fidX, arg_78_0.fidY = var_0_34.x, var_0_34.y
	end

	if arg_78_0 == var_0_20.heldFish then
		var_0_114.clickTick(arg_78_0, var_0_34.x, var_0_34.y)

		arg_78_0.holdT = math.min(1, (arg_78_0.holdT or 0) + var_0_23 * 10)

		var_0_114.swing(arg_78_0, var_0_114.halfExtents())

		if arg_78_0.type and arg_78_0.type.bendy then
			require("fishbend").step(arg_78_0, true, var_0_23 * (arg_78_0.slowMo or 1))
		end

		return
	end

	arg_78_0.holdT = math.max(0, (arg_78_0.holdT or 0) - var_0_23 * 6)

	if arg_78_0.type and arg_78_0.type.bendy and arg_78_0.bendL then
		require("fishbend").step(arg_78_0, false, var_0_23 * (arg_78_0.slowMo or 1))
	end

	if arg_78_0.boomerang then
		if var_0_31 == "opened" then
			return var_0_114.stickBack(arg_78_0)
		end

		arg_78_0.boomerang = nil
	end

	if arg_78_0.dropping then
		arg_78_0.dropVY = var_0_114.fall(arg_78_0, arg_78_0.dropVX, arg_78_0.dropVY)

		return
	end

	if (arg_78_0.dragDX or 0) == 0 and (arg_78_0.dragDY or 0) == 0 and (arg_78_0.dragRot or 0) == 0 then
		return
	end

	var_0_114.springHome(arg_78_0)
end

local var_0_118 = {
	OFF_Y = 130,
	OFF_X = 240
}
local var_0_119

local function var_0_120(arg_79_0, arg_79_1)
	return arg_79_1 > var_0_22 + var_0_118.OFF_Y or arg_79_1 < -var_0_118.OFF_Y or arg_79_0 < -var_0_118.OFF_X or arg_79_0 > var_0_21 + var_0_118.OFF_X
end

local function var_0_121()
	if not var_0_47 then
		return
	end

	var_0_47.slowMo = var_0_43 and var_0_43.slowMo or nil

	if var_0_47.loose then
		var_0_47.vy = var_0_114.fall(var_0_47, var_0_47.vx, var_0_47.vy)

		local var_80_0 = (var_0_32 and var_0_32.x or var_0_21 / 2) + var_0_47.dragDX
		local var_80_1 = (var_0_32 and var_0_32.y or var_0_28) + var_0_47.dragDY

		if var_0_120(var_80_0, var_80_1) then
			local var_80_2 = var_0_35[1]

			var_0_47 = nil

			if var_80_2 then
				var_0_119(var_80_2)
			end
		end
	elseif var_0_47.returning then
		var_0_47.dragDX = var_0_0.lerp(var_0_47.dragDX, 0, 0.25)
		var_0_47.dragDY = var_0_0.lerp(var_0_47.dragDY, 0, 0.25)
		var_0_47.dragRot = var_0_0.lerp(var_0_47.dragRot, 0, 0.25)
		var_0_47.holdT = math.max(0, var_0_47.holdT - var_0_23 * 6)

		if math.abs(var_0_47.dragDX) + math.abs(var_0_47.dragDY) + math.abs(var_0_47.dragRot) * 40 < 0.5 then
			var_0_47 = nil
		end
	elseif not love.mouse.isDown(1) or var_0_31 ~= "opened" or require("input").mode() ~= "mouse" then
		if not var_0_47.moved then
			var_0_20.flingYank(var_0_47)
		elseif var_0_117(var_0_34.x, var_0_34.y) then
			var_0_47.returning = true

			var_0_20.clunk(0.8, true)
		else
			var_0_47.loose = true
			var_0_47.vx, var_0_47.vy = var_0_114.throwOf(var_0_47)

			var_0_6.playSfx(var_0_6.sounds.tinHandle, true, 0.7)
		end
	else
		var_0_47.x, var_0_47.y = var_0_32.x, var_0_32.y
		var_0_47.holdT = math.min(1, var_0_47.holdT + var_0_23 * 10)
		var_0_47.grabT = (var_0_47.grabT or 0) + var_0_23

		if not var_0_47.moved and (math.abs(var_0_34.x - (var_0_47.grabSX or var_0_34.x)) + math.abs(var_0_34.y - (var_0_47.grabSY or var_0_34.y)) > var_0_114.CLICK_PX or var_0_47.grabT > var_0_114.CLICK_T) then
			var_0_47.moved = true
		end

		var_0_114.swing(var_0_47, var_0_32.w / 2, var_0_32.h / 2)
	end
end

function var_0_20.yankHeld()
	return var_0_47 ~= nil and not var_0_47.loose and not var_0_47.returning
end

function var_0_20.flingYank(arg_82_0)
	arg_82_0.loose = true
	arg_82_0.vx, arg_82_0.vy = var_0_114.PAD_FLING * 0.25, var_0_114.PAD_FLING
	arg_82_0.spinV = 2

	var_0_6.playSfx(var_0_6.sounds.tinHandle, true, 0.7)
end

function var_0_20.tossEmpty()
	if var_0_47 or not var_0_32 then
		return
	end

	var_0_47 = var_0_20.yankBody(0, 0, 0, 0)

	var_0_20.flingYank(var_0_47)
end

function var_0_20.yankBody(arg_84_0, arg_84_1, arg_84_2, arg_84_3)
	return {
		pinVY = 0,
		pinVX = 0,
		dragDY = 0,
		dragDX = 0,
		dragRot = 0,
		holdT = 0,
		x = var_0_32.x,
		y = var_0_32.y,
		grabLX = arg_84_0,
		grabLY = arg_84_1,
		pinX = arg_84_2,
		pinY = arg_84_3
	}
end

local function var_0_122()
	if not var_0_47 then
		return 0, 0
	end

	return var_0_47.dragDX, var_0_47.dragDY
end

local function var_0_123()
	return var_0_47 and var_0_47.dragRot or 0
end

local function var_0_124()
	return 1 + (var_0_47 and var_0_47.holdT or 0) * 0.06
end

function var_0_20.snapFx(arg_88_0, arg_88_1)
	for iter_88_0 = 1, love.math.random(2, 3) do
		local var_88_0 = love.math.random() * math.pi * 2
		local var_88_1 = var_0_0.rand(18, 28)
		local var_88_2 = var_0_0.rand(55, 95)

		table.insert(var_0_49, {
			life = 0.55,
			maxLife = 0.55,
			x = arg_88_0 + math.cos(var_88_0) * var_88_1,
			y = arg_88_1 + math.sin(var_88_0) * var_88_1,
			vx = math.cos(var_88_0) * var_88_2,
			vy = math.sin(var_88_0) * var_88_2,
			rot = var_0_0.rand(-0.8, 0.8),
			vrot = var_0_0.rand(-1.3, 1.3)
		})
	end
end

local var_0_125 = {
	GRAVITY = 650,
	SPIN = 0.5,
	LIFE = 1.1
}

function var_0_20.spawnDamageNumber(arg_89_0, arg_89_1, arg_89_2, arg_89_3)
	local var_89_0 = arg_89_3 and var_0_125.LIFE or 0.6
	local var_89_1 = arg_89_3 and var_0_125.SPIN or 1

	table.insert(var_0_49, {
		isDamage = true,
		x = arg_89_0 + var_0_0.rand(-6, 6),
		y = arg_89_1,
		vx = var_0_0.rand(-70, 70) * (arg_89_3 and 0.6 or 1),
		vy = var_0_0.rand(-150, -90),
		rot = var_0_0.rand(-0.25, 0.25) * var_89_1,
		vrot = var_0_0.rand(-2.4, 2.4) * var_89_1,
		life = var_89_0,
		maxLife = var_89_0,
		gravity = arg_89_3 and var_0_125.GRAVITY or 1500,
		text = "-" .. (arg_89_2 % 1 == 0 and tostring(arg_89_2) or string.format("%.1f", arg_89_2)),
		gold = arg_89_3 or nil
	})
end

local function var_0_126()
	for iter_90_0 = #var_0_49, 1, -1 do
		local var_90_0 = var_0_49[iter_90_0]

		var_90_0.x = var_90_0.x + var_90_0.vx * var_0_23
		var_90_0.y = var_90_0.y + var_90_0.vy * var_0_23

		if var_90_0.gravity then
			var_90_0.vy = var_90_0.vy + var_90_0.gravity * var_0_23
			var_90_0.vx = var_90_0.vx * 0.98
		else
			local var_90_1 = math.sqrt(var_90_0.vx * var_90_0.vx + var_90_0.vy * var_90_0.vy)

			if var_90_1 > 0 then
				local var_90_2 = math.max(0, var_90_1 - 140 * var_0_23)
				local var_90_3 = var_90_2 > 0 and var_90_2 / var_90_1 or 0

				var_90_0.vx = var_90_0.vx * var_90_3
				var_90_0.vy = var_90_0.vy * var_90_3
			end

			var_90_0.vrot = var_90_0.vrot * 0.94
		end

		var_90_0.rot = var_90_0.rot + var_90_0.vrot * var_0_23
		var_90_0.life = var_90_0.life - var_0_23

		if var_90_0.life <= 0 then
			table.remove(var_0_49, iter_90_0)
		end
	end
end

local function var_0_127()
	local var_91_0
	local var_91_1

	if var_0_31 == "popped" or var_0_31 == "opened" then
		var_91_0 = "spring"
	elseif var_0_31 == "dragging" then
		var_91_0 = "drag"

		if var_0_33 then
			if var_0_32 and var_0_32.openType == "twist" then
				var_91_1 = var_0_0.clamp((var_0_33.twist or 0) / (2 * math.pi), 0, 1)
			else
				var_91_1 = var_0_33.peel or 0
			end
		end
	else
		var_91_0 = "relax"
	end

	var_0_18.step(var_0_23, var_91_0, var_91_1)
end

local function var_0_128()
	if var_0_31 == "growing" then
		var_0_32.x, var_0_32.y = var_0_32.targetX, var_0_32.targetY
		var_0_32.scale, var_0_32.rotation = 1, 0
		var_0_31 = "idle"

		var_0_107()
	end
end

function var_0_20.lidResistance()
	local var_93_0 = require("cases").resistanceFor(var_0_43) * (var_0_77.turbo and var_0_77.TURBO.PEEL or 1)
	local var_93_1 = require("upgrades").peelMult()

	if var_0_43 and var_0_43.upgradeScaled then
		var_93_0 = var_93_0 * var_93_1
	end

	return var_93_0, var_93_1
end

function var_0_20.dragTicks(arg_94_0, arg_94_1, arg_94_2, arg_94_3)
	local var_94_0 = require("prefs").get("sfxVolume") or 1
	local var_94_1 = var_0_6.sounds.dragTick

	var_94_1:setVolume(var_0_0.clamp(0.5 + arg_94_0 * 0.5, 0, 1) * var_94_0)
	var_94_1:setPitch(var_0_0.lerp(0.7, 1.4, arg_94_0))

	if arg_94_3 > math.abs(arg_94_1 - arg_94_2) then
		return false
	end

	local var_94_2 = var_0_0.lerp(0.9, 1.15, arg_94_0)
	local var_94_3 = 0.95 + love.math.random() * 0.1

	var_0_6.playVoice(var_0_6.sounds.dragClick, var_94_2 * var_94_3)

	return true
end

local function var_0_129()
	if var_0_31 == "dragging" and var_0_32 and var_0_32.openType == "twist" then
		local var_95_0 = var_0_32.x
		local var_95_1 = var_0_32.y
		local var_95_2 = var_0_34.x - var_95_0
		local var_95_3 = var_0_34.y - var_95_1

		if var_95_2 * var_95_2 + var_95_3 * var_95_3 > 256 then
			local var_95_4 = math.atan2(var_95_3, var_95_2)

			if var_0_33.prevAngle then
				local var_95_5 = var_95_4 - var_0_33.prevAngle

				if var_95_5 > math.pi then
					var_95_5 = var_95_5 - 2 * math.pi
				end

				if var_95_5 < -math.pi then
					var_95_5 = var_95_5 + 2 * math.pi
				end

				if math.pi / 3 > math.abs(var_95_5) then
					local var_95_6 = 0.5
					local var_95_7 = var_0_0.clamp(var_95_5, -var_95_6, var_95_6)
					local var_95_8, var_95_9 = var_0_20.lidResistance()

					var_0_33.twist = var_0_0.clamp((var_0_33.twist or 0) + var_95_7 * var_95_9 / var_95_8, 0, 2 * math.pi)
					var_0_33.cursorTotalAngle = (var_0_33.cursorTotalAngle or 0) + var_95_7
				end
			end

			var_0_33.prevAngle = var_95_4

			local var_95_10 = (var_0_33.cursorTotalAngle or 0) - (var_0_33.twist or 0)
			local var_95_11 = 0.5

			var_0_33.tabRotation = var_0_0.clamp(var_95_10, -var_95_11, var_95_11)
		else
			var_0_33.prevAngle = nil
		end

		local var_95_12 = 0.08 * math.pi

		if var_0_20.dragTicks((var_0_33.twist or 0) / (2 * math.pi), var_0_33.twist, var_0_33.lastTickTwist or var_0_33.twist, var_95_12) then
			var_0_33.lastTickTwist = var_0_33.twist
		end

		if var_0_33.twist >= 2 * math.pi * 0.95 then
			var_0_112(true)
		end
	elseif var_0_31 == "dragging" then
		local var_95_13, var_95_14 = var_0_3.lidWorldBounds(var_0_32)
		local var_95_15 = var_95_14 - var_95_13
		local var_95_16 = require("input").consumeMouseDelta() / var_0_10.scale()
		local var_95_17 = var_0_0.clamp(var_95_16, -var_0_29, var_0_29)
		local var_95_18, var_95_19 = var_0_20.lidResistance()

		var_0_33.peel = var_0_0.clamp(var_0_33.peel + var_95_17 / (var_95_15 * var_0_18.zoom() * var_95_18 / var_95_19), 0, 1)
		var_0_33.tabYOffset = 0
		var_0_33.tabRotation = 0

		local var_95_20 = 0.04

		if var_0_20.dragTicks(var_0_33.peel, var_0_33.peel, var_0_33.lastTickPeel or var_0_33.peel, var_95_20) then
			var_0_33.lastTickPeel = var_0_33.peel
		end

		if var_0_33.peel > 0.95 then
			var_0_112(true)
		end
	end
end

local var_0_130 = 0.03
local var_0_131 = 2.4

local function var_0_132()
	if var_0_32 then
		local var_96_0 = 420
		local var_96_1 = 14

		var_0_32.squashX, var_0_32.squashVX = var_0_0.spring(var_0_32.squashX, var_0_32.squashVX or 0, 1, var_96_0, var_96_1, var_0_23)
		var_0_32.squashY, var_0_32.squashVY = var_0_0.spring(var_0_32.squashY, var_0_32.squashVY or 0, 1, var_96_0, var_96_1, var_0_23)

		local var_96_2 = 300
		local var_96_3 = 20

		var_0_32.punchX, var_0_32.punchVX = var_0_0.spring(var_0_32.punchX or 0, var_0_32.punchVX or 0, 0, var_96_2, var_96_3, var_0_23)
		var_0_32.punchY, var_0_32.punchVY = var_0_0.spring(var_0_32.punchY or 0, var_0_32.punchVY or 0, 0, var_96_2, var_96_3, var_0_23)
		var_0_32.kick, var_0_32.kickV = var_0_0.spring(var_0_32.kick or 0, var_0_32.kickV or 0, 0, var_96_2, var_96_3, var_0_23)

		if var_0_31 == "popped" or var_0_31 == "opened" then
			var_0_32.rotation = var_0_130 * var_0_42 * math.sin(love.timer.getTime() * var_0_131) + var_0_32.kick + var_0_123()
			var_0_32.scale = var_0_124()
		elseif var_0_31 == "idle" or var_0_31 == "dragging" then
			var_0_32.rotation = var_0_32.kick
		end

		var_0_32.shake = var_0_32.shake * 0.86
		var_0_37 = (love.math.random() - 0.5) * var_0_32.shake + var_0_32.punchX
		var_0_38 = (love.math.random() - 0.5) * var_0_32.shake + var_0_32.punchY

		if var_0_33 and var_0_33.released and var_0_31 == "idle" then
			var_0_33.lidless = true
		end

		if var_0_33 and var_0_33.lidless and var_0_31 == "idle" then
			var_0_112()
		end

		if var_0_33 and var_0_31 ~= "dragging" then
			var_0_33.tabRotation, var_0_33.tabRotVel = var_0_0.spring(var_0_33.tabRotation or 0, var_0_33.tabRotVel or 0, 0, 200, 8, var_0_23)
		end

		if var_0_33 and var_0_33.tabPop then
			var_0_33.tabPop, var_0_33.tabPopV = var_0_0.spring(var_0_33.tabPop, var_0_33.tabPopV or 0, 0, var_0_20.TAB_HIT.SPRING_K, var_0_20.TAB_HIT.SPRING_D, var_0_23)

			if math.abs(var_0_33.tabPop) < 0.002 and math.abs(var_0_33.tabPopV) < 0.05 then
				var_0_33.tabPop, var_0_33.tabPopV = nil
			end
		end

		if var_0_33 then
			local var_96_4 = var_0_33.clicksToPrime or 1
			local var_96_5 = var_0_0.clamp(1 - (var_0_33.primeProgress or 0) / var_96_4, 0, 1)

			var_0_33.barFill = var_0_33.barFill or 1
			var_0_33.barFill = var_0_33.barFill + (var_96_5 - var_0_33.barFill) * math.min(1, 16 * var_0_23)
			var_0_33.barChunk = var_0_33.barChunk or 1
			var_0_33.barChunk = var_0_33.barChunk + (var_0_33.barFill - var_0_33.barChunk) * math.min(1, 8 * var_0_23)
			var_0_33.barPop = (var_0_33.barPop or 0) * 0.86

			if var_0_33.lidFlash then
				var_0_33.lidFlash = var_0_33.lidFlash * 0.9

				if var_0_33.lidFlash < 0.01 then
					var_0_33.lidFlash = nil
				end
			end

			if var_0_33.lidSweep then
				var_0_33.lidSweep = var_0_33.lidSweep + var_0_23 * 3

				if var_0_33.lidSweep > 1.4 then
					var_0_33.lidSweep = nil
				end
			end

			local var_96_6 = var_0_33.primeProgress or 0

			if var_0_33.shinePrime == nil then
				var_0_33.shinePrime = var_96_6
			end

			if var_0_31 == "dragging" or var_96_6 ~= var_0_33.shinePrime then
				var_0_33.shineWait, var_0_33.shinePrime = 0, var_96_6
			elseif var_0_31 == "idle" then
				var_0_33.shineWait = (var_0_33.shineWait or 2.7) + var_0_23

				if var_0_33.shineWait >= 3.5 then
					var_0_33.shineWait, var_0_33.tabFlash = 0, 0.9
				end
			end

			if var_0_33.tabFlash then
				var_0_33.tabFlash = var_0_33.tabFlash * 0.82

				if var_0_33.tabFlash < 0.01 then
					var_0_33.tabFlash = nil
				end
			end
		end

		if var_0_32.lidPiece then
			local var_96_7 = var_0_32.lidPiece

			var_96_7.flash = (var_96_7.flash or 0) * 0.9

			if var_96_7.sweep then
				var_96_7.sweep = var_96_7.sweep + var_0_23 * 3

				if var_96_7.sweep > 1.4 then
					var_96_7.sweep = nil
				end
			end

			var_96_7.vy = var_96_7.vy + 0.5
			var_96_7.x = var_96_7.x + var_96_7.vx
			var_96_7.y = var_96_7.y + var_96_7.vy
			var_96_7.rotation = var_96_7.rotation + var_96_7.vrotation

			if var_96_7.y > var_0_22 + var_0_32.h then
				var_0_32.lidPiece = nil
			end
		end
	end
end

local function var_0_133()
	local var_97_0 = var_0_20.heldFish

	if var_97_0 and (var_0_31 ~= "opened" or not love.mouse.isDown(1) and not var_97_0.stuck or require("input").mode() ~= "mouse") then
		if var_0_31 ~= "opened" then
			var_0_20.heldFish = nil
		else
			var_0_114.release()
		end
	end

	for iter_97_0, iter_97_1 in ipairs(var_0_35) do
		if iter_97_1.mode == "atSlot" then
			var_0_114.step(iter_97_1)

			iter_97_1.atSlotTime = iter_97_1.atSlotTime + var_0_23

			if iter_97_1.recoil and iter_97_1.recoil > 0 then
				iter_97_1.recoil = math.max(0, iter_97_1.recoil - var_0_23 * 3.3)
			end

			if var_0_2.stepFlip(iter_97_1, var_0_23) then
				var_0_20.flipDouble(iter_97_1)
			end

			if iter_97_1.type and iter_97_1.type.id == "basking_shark" then
				local var_97_1 = 500
				local var_97_2, var_97_3, var_97_4, var_97_5 = var_0_2.sharkMouth(iter_97_1)

				if iter_97_1 == var_0_20.heldFish and var_97_5 > 0.7 then
					iter_97_1.spewLeft = iter_97_1.spewLeft or love.math.random(1, 3)

					local var_97_6 = iter_97_1.pinVY or 0

					if var_97_1 < var_97_6 then
						iter_97_1.shakeDown = true
					elseif var_97_6 < -var_97_1 and iter_97_1.shakeDown then
						iter_97_1.shakeDown = false

						if iter_97_1.spewLeft > 0 then
							iter_97_1.spewLeft = iter_97_1.spewLeft - 1

							require("canburst").spit("sardines", var_97_2, var_97_3, var_97_4, var_97_5)
						end
					end
				elseif var_97_5 < 0.3 then
					iter_97_1.spewLeft, iter_97_1.shakeDown = nil, false
				end
			end
		end
	end

	for iter_97_2, iter_97_3 in ipairs(var_0_35) do
		if iter_97_3.dropping and var_0_120(iter_97_3.x + iter_97_3.dragDX, iter_97_3.y + iter_97_3.dragDY) then
			var_0_119(iter_97_3)

			break
		end

		if iter_97_3.mode == "framed" then
			iter_97_3.framedT = (iter_97_3.framedT or 0) + var_0_23

			if iter_97_3.framedT >= require("fishframe").HOLD then
				var_0_119(iter_97_3)

				break
			end
		end
	end
end

local function var_0_134()
	var_0_5.update(var_0_23)
	var_0_126()
	var_0_127()
	var_0_17.step(var_0_23)
	var_0_128()
	var_0_129()
	var_0_132()

	var_0_36 = var_0_36 * 0.88

	var_0_4.update()
	var_0_133()
	var_0_121()

	local var_98_0, var_98_1 = require("sarduun").swingBody()

	if var_98_0 then
		var_0_114.swing(var_98_0, var_98_1, var_98_1)
	end
end

local function var_0_135(arg_99_0, arg_99_1, arg_99_2)
	arg_99_2 = arg_99_2 or 1

	local var_99_0 = 12 * arg_99_2

	for iter_99_0 = 1, 6 * arg_99_2 do
		var_0_4.spawn({
			life = 0.7,
			type = "puff",
			decay = 0.04,
			x = arg_99_0 + var_0_0.rand(-var_99_0, var_99_0),
			y = arg_99_1 + var_0_0.rand(-var_99_0, var_99_0),
			vx = var_0_0.rand(-2, 2) * arg_99_2,
			vy = var_0_0.rand(-4, -1) * arg_99_2,
			r = var_0_0.rand(2, 3.5) * (1 + (arg_99_2 - 1) * 0.35)
		})
	end
end

local function var_0_136(arg_100_0, arg_100_1, arg_100_2, arg_100_3)
	local var_100_0 = var_0_32 and var_0_32.x or var_0_21 / 2
	local var_100_1 = var_0_32 and var_0_32.y or var_0_28

	var_0_11.burst((arg_100_0 - var_100_0) * var_0_18.zoom() + var_100_0, (arg_100_1 - var_100_1) * var_0_18.zoom() + var_100_1, arg_100_2, arg_100_3)
end

var_0_20.nudgeAt, var_0_20.nudgeAmp = -100, 0

function var_0_20.nudge(arg_101_0)
	var_0_20.nudgeAt, var_0_20.nudgeAmp = love.timer.getTime(), arg_101_0
end

function var_0_20.nudgeOffset()
	local var_102_0 = love.timer.getTime() - var_0_20.nudgeAt

	if var_102_0 < 0 or var_102_0 > 0.4 then
		return 0, 0
	end

	local var_102_1 = var_0_20.nudgeAmp * math.exp(-var_102_0 * 9)

	return math.sin(var_102_0 * 47) * var_102_1 * 0.4, math.sin(var_102_0 * 61 + 1) * var_102_1
end

function var_0_20.voucherChipRect()
	if not require("gamble").roomOpen() then
		return nil
	end

	return var_0_19.voucherSlotRect()
end

var_0_20.vouchTipA = 0
var_0_20.VOUCH_TIP_LINES = {
	{
		"bench.vouch_tip_source",
		0.85
	}
}

if require("gamble").NOT_IN_DEMO then
	var_0_20.VOUCH_TIP_LINES[2] = {
		"bench.vouch_tip_demo",
		0.6
	}
end

function var_0_20.voucherTipTick(arg_104_0)
	local var_104_0, var_104_1, var_104_2, var_104_3 = var_0_20.voucherChipRect()

	if var_0_31 == "empty" and var_104_0 ~= nil and var_104_0 <= var_0_34.x and var_0_34.x <= var_104_0 + var_104_2 and var_0_34.y >= var_104_1 - require("voucherchip").TAB_H and var_0_34.y <= var_104_1 + var_104_3 then
		var_0_20.vouchTipA = math.min(1, var_0_20.vouchTipA + arg_104_0 / 0.12)
	else
		var_0_20.vouchTipA = math.max(0, var_0_20.vouchTipA - arg_104_0 / 0.08)
	end
end

function var_0_20.drawVoucherTip()
	if var_0_20.vouchTipA <= 0 then
		return
	end

	local var_105_0, var_105_1, var_105_2, var_105_3 = var_0_20.voucherChipRect()

	if not var_105_0 then
		return
	end

	local var_105_4 = require("i18n").t

	var_0_20.vouchTipShown = var_0_20.vouchTipShown or {}

	for iter_105_0, iter_105_1 in ipairs(var_0_20.VOUCH_TIP_LINES) do
		local var_105_5 = var_0_20.vouchTipShown[iter_105_0] or {}

		var_105_5[1], var_105_5[2] = var_105_4(iter_105_1[1]), iter_105_1[2]
		var_0_20.vouchTipShown[iter_105_0] = var_105_5
	end

	require("button").drawToggleTip(var_105_4("bench.vouchers"), false, var_0_20.vouchTipShown, var_0_20.vouchTipA, 7310, function(arg_106_0)
		return math.max(8, var_105_0 + var_105_2 / 2 - arg_106_0 / 2), var_105_1 + var_105_3 + 10
	end)
end

var_0_20.nameKinds = {}

function var_0_20.nameSymbolKinds()
	local var_107_0 = var_0_20.nameKinds

	for iter_107_0 = #var_107_0, 1, -1 do
		var_107_0[iter_107_0] = nil
	end

	if var_0_62.premium then
		var_107_0[#var_107_0 + 1] = "gild"
	end

	if var_0_20.activePrinted then
		var_107_0[#var_107_0 + 1] = "printed"
	end

	if var_0_35[1] and var_0_35[1].pickleLuck then
		var_107_0[#var_107_0 + 1] = "pickle"
	end

	return var_107_0
end

var_0_20.NAME_SYMBOL = {
	gild = "gildedSymbol",
	printed = "printedSymbol",
	pickle = "pickleSymbol"
}
var_0_20.NAME_SYMBOL_GAP = 6
var_0_20.NAME_SYMBOL_LAG = 0.15

function var_0_20.nameSymbolsWidth(arg_108_0)
	local var_108_0 = 0

	for iter_108_0, iter_108_1 in ipairs(arg_108_0) do
		var_108_0 = var_108_0 + var_0_20.nameSymbolSize(iter_108_1) + (iter_108_0 > 1 and var_0_20.NAME_SYMBOL_GAP or 0)
	end

	return var_108_0
end

function var_0_20.nameSymbolSize(arg_109_0)
	local var_109_0 = var_0_6.spriteBounds[var_0_6.images[var_0_20.NAME_SYMBOL[arg_109_0] or "gildedSymbol"]]
	local var_109_1 = var_0_6.fonts.header:getHeight() * 0.8

	return var_109_0 and var_109_0.w / var_109_0.h * var_109_1 or var_109_1, var_109_1
end

function var_0_20.nameSymbolTip(arg_110_0)
	if arg_110_0 == "pickle" then
		return require("i18n").t("bench.pickle_tip")
	end

	if arg_110_0 == "printed" then
		return require("i18n").t("bench.printed_tip", string.format("%g%%", require("printer").COPY_VALUE * 100))
	end

	return require("i18n").t("bench.gilded_tip", string.format("%gx", require("gilding").PREMIUM_JACKPOT_MULT))
end

function var_0_20.drawNameSymbols(arg_111_0, arg_111_1, arg_111_2, arg_111_3, arg_111_4)
	if not arg_111_1 or not arg_111_0 or not arg_111_0[1] then
		if var_0_20.nameTip then
			var_0_20.nameTip:hide()
		end

		return
	end

	var_0_20.nameTip = var_0_20.nameTip or require("tipcard").new()

	local var_111_0 = require("floatingtext")
	local var_111_1 = arg_111_4 and arg_111_4 - (require("utf8").len(arg_111_3) or #arg_111_3) * var_111_0.LETTER_INTRO_STAGGER
	local var_111_2, var_111_3 = require("viewport").mouse()
	local var_111_4 = love.timer.getTime()
	local var_111_5
	local var_111_6
	local var_111_7

	for iter_111_0, iter_111_1 in ipairs(arg_111_0) do
		local var_111_8 = var_0_6.images[var_0_20.NAME_SYMBOL[iter_111_1] or "gildedSymbol"]
		local var_111_9 = var_0_6.spriteBounds[var_111_8]
		local var_111_10, var_111_11 = var_0_20.nameSymbolSize(iter_111_1)
		local var_111_12 = var_111_1 and (var_111_1 - (iter_111_0 - 1) * var_0_20.NAME_SYMBOL_LAG) / var_111_0.LETTER_INTRO_DUR or 1

		if var_111_12 > 0 then
			local var_111_13 = math.min(var_111_12, 1)
			local var_111_14 = arg_111_1 + var_111_10 / 2
			local var_111_15 = not var_111_5 and var_111_13 >= 1 and var_111_2 ~= nil and var_0_0.pointIn(var_111_2, var_111_3, arg_111_1 - 3, arg_111_2 - var_111_11 / 2 - 4, var_111_10 + 6, var_111_11 + 8)
			local var_111_16 = var_111_11 / (var_111_9 and var_111_9.h or var_111_8:getHeight()) * (var_111_13 < 1 and var_0_0.easeOutBack(var_111_13) or var_111_15 and 1.15 or 1)
			local var_111_17 = iter_111_0 * 1.7

			love.graphics.setColor(1, 1, 1, math.min(1, var_111_13 * 2.5))
			love.graphics.draw(var_111_8, var_111_14, arg_111_2 + math.sin(var_111_4 * 3.4 + 0.85 + var_111_17) * 1.6 + (1 - var_111_13) * -10, math.sin(var_111_4 * 2.3 + 0.55 + var_111_17) * 0.045, var_111_16, var_111_16, var_111_9 and var_111_9.x + var_111_9.w / 2 or var_111_8:getWidth() / 2, var_111_9 and var_111_9.y + var_111_9.h / 2 or var_111_8:getHeight() / 2)
			love.graphics.setColor(1, 1, 1, 1)

			if var_111_15 then
				var_111_5, var_111_6, var_111_7 = iter_111_1, var_111_14, arg_111_2 + var_111_11 / 2
			end
		end

		arg_111_1 = arg_111_1 + var_111_10 + var_0_20.NAME_SYMBOL_GAP
	end

	if var_111_5 then
		if var_0_20.nameTip.key ~= var_111_5 then
			var_0_6.playSfx(var_0_6.sounds.btnHover, true)
		end

		var_0_20.nameTip:show(var_111_5, var_0_20.nameSymbolTip(var_111_5), var_111_6, var_111_7)
	else
		var_0_20.nameTip:hide()
	end

	var_0_20.nameTip:draw()
end

function var_0_20.noteSale(arg_112_0)
	if arg_112_0.isEmpty or arg_112_0.isTicket or arg_112_0.isPickle or not arg_112_0.type or not arg_112_0.type.id then
		return
	end

	require("sellfeed").push(arg_112_0)
end

function var_0_20.rareFx(arg_113_0)
	if arg_113_0.flash and require("prefs").get("popFlash") then
		var_0_36 = math.max(var_0_36, arg_113_0.flash)
	end

	if arg_113_0.shake and var_0_32 then
		var_0_32.shake = math.max(var_0_32.shake or 0, arg_113_0.shake)
	end

	if arg_113_0.push then
		var_0_18.push(arg_113_0.push)
	end

	if arg_113_0.freeze then
		var_0_20.freezeT = math.max(var_0_20.freezeT or 0, arg_113_0.freeze)
	end
end

function var_0_20.stepDt(arg_114_0)
	local var_114_0 = var_0_20.freezeT

	if var_114_0 and var_114_0 > 0 then
		var_0_20.freezeT = var_114_0 - arg_114_0

		return 0
	end

	return arg_114_0
end

function var_0_20.pushFloater(arg_115_0, arg_115_1, arg_115_2, arg_115_3, arg_115_4, arg_115_5)
	arg_115_5 = arg_115_5 or 2
	var_0_49[#var_0_49 + 1] = {
		rot = 0,
		vy = -70,
		vx = 0,
		vrot = 0,
		x = arg_115_0,
		y = arg_115_1,
		life = arg_115_5,
		maxLife = arg_115_5,
		text = arg_115_2,
		color = arg_115_3,
		font = arg_115_4
	}
end

var_0_20.MAX_LEVEL_DELAY = 0.5

function var_0_20.noteMaxLevel()
	var_0_5.after(var_0_20.MAX_LEVEL_DELAY, function()
		var_0_6.playVoice(var_0_6.sounds.revealBeat, 1.12, 0.9)

		local var_117_0 = var_0_58.lvlX and var_0_58.lvlX + (var_0_58.lvlW or 0) / 2 or var_0_21 / 2
		local var_117_1 = (var_0_58.lvlY or var_0_22 / 2) - 12

		if var_0_32 then
			local var_117_2 = var_0_18.zoom()

			var_117_0, var_117_1 = var_0_32.x + (var_117_0 - var_0_32.x) / var_117_2, var_0_32.y + (var_117_1 - var_0_32.y) / var_117_2
		end

		var_0_20.pushFloater(var_117_0, var_117_1, require("i18n").t("bench.max_level"), var_0_0.GOLD, var_0_6.fonts.med, 2.4)
	end)
end

function var_0_20.noteSetComplete(arg_118_0)
	if not arg_118_0 or require("caseodds").celebrated[arg_118_0.id] then
		return
	end

	var_0_6.playVoice(var_0_6.sounds.rareReveal, 1.1, 0.9)
end

require("caseodds").onSetBurst = function()
	var_0_20.nudge(4)
end

function var_0_20.claimCollection(arg_120_0, arg_120_1)
	local var_120_0 = require("logbook")
	local var_120_1 = require("caselevels")

	local function var_120_2(arg_121_0)
		if var_120_1.claimCompletion(arg_121_0) then
			var_0_20.noteSetComplete(arg_121_0)
		end
	end

	var_120_2(arg_120_0)

	for iter_120_0, iter_120_1 in ipairs(arg_120_1 or {}) do
		for iter_120_2, iter_120_3 in ipairs(var_120_0.cansFor(iter_120_1)) do
			var_120_2(iter_120_3)
		end
	end
end

function var_0_20.noteLogged(arg_122_0, arg_122_1, arg_122_2)
	local var_122_0 = require("achievements")

	if arg_122_1 then
		var_122_0.emit({
			type = "species_logged",
			id = arg_122_0
		})
	end

	local var_122_1 = require("logbook").mastery(arg_122_0)

	if var_122_1 > (arg_122_2 or 0) then
		var_122_0.emit({
			type = "mastery",
			id = arg_122_0,
			level = var_122_1
		})

		return var_122_1
	end

	return nil
end

local function var_0_137(arg_123_0)
	local var_123_0 = require("fishlevels")
	local var_123_1 = require("logbook").mastery(arg_123_0.type.id)
	local var_123_2, var_123_3 = var_123_0.gain(arg_123_0.type.id, 1)

	var_123_0.noteStickers(arg_123_0)

	local var_123_4 = false

	if (arg_123_0.value or 0) > 0 then
		local var_123_5, var_123_6 = var_123_0.recordBest(arg_123_0.type.id, arg_123_0.value, var_123_0.specimenTags(arg_123_0))

		var_123_4 = var_123_5 and (var_123_6 or 0) > 0
	end

	local var_123_7 = var_0_20.noteLogged(arg_123_0.type.id, var_123_3, var_123_1)

	return var_123_3, var_123_4, var_123_7
end

local function var_0_138(arg_124_0)
	if arg_124_0 < 0 then
		var_0_7.spend(math.min(-arg_124_0, var_0_7.cash))
	else
		var_0_7.earn(arg_124_0)
	end
end

var_0_20.logCatch, var_0_20.payOut = var_0_137, var_0_138

function var_0_20.saleKind(arg_125_0, arg_125_1, arg_125_2)
	if arg_125_2 then
		return "empty", 1
	end

	if arg_125_1 <= 0 then
		return "win", 1
	end

	local var_125_0 = arg_125_0 / arg_125_1

	if var_125_0 < 1 then
		return "loss", 1
	end

	return "win", var_125_0 >= 10 and 3 or var_125_0 >= 3 and 2 or 1
end

function var_0_20.saleSound(arg_126_0, arg_126_1)
	if arg_126_0 == "empty" then
		var_0_6.playVoice(var_0_6.sounds.tinHandle, var_0_0.rand(0.68, 0.74), 0.9)
	elseif arg_126_0 == "loss" then
		var_0_6.playVoice(var_0_6.sounds.tinHandle, var_0_0.rand(1.15, 1.25), 0.55)
	else
		var_0_6.playSfx(var_0_6.sounds.sell, true)

		if arg_126_1 > 1 then
			var_0_6.playVoice(var_0_6.sounds.revealBeat, arg_126_1 == 3 and 1.2 or 1, 0.7)
			var_0_20.nudge(arg_126_1 == 3 and 6 or 3.5)
		end
	end
end

local function var_0_139()
	var_0_61()

	local var_127_0 = var_0_20.pendingCaseLevels or 0
	local var_127_1 = false

	var_0_20.pendingCaseLevels = 0

	if var_127_0 > 0 and var_0_43 then
		require("levelstar").spawn(var_0_43.id)
	end

	local var_127_2 = var_0_20.activeMachineOut

	var_0_20.activeMachineOut = nil

	local var_127_3 = false
	local var_127_4 = 0
	local var_127_5 = true
	local var_127_6 = false
	local var_127_7 = false

	for iter_127_0, iter_127_1 in ipairs(var_0_35) do
		if not iter_127_1.isEmpty then
			var_127_5 = false

			if iter_127_1.mode == "framed" or iter_127_1.mode == "exploded" or iter_127_1.mode == "eaten" then
				var_127_7 = true
			elseif iter_127_1.isTicket then
				var_127_6 = true
			else
				var_127_4 = var_127_4 + (iter_127_1.value or 0)
			end
		end
	end

	var_127_7 = var_127_7 and var_127_4 == 0 and not var_127_6

	local var_127_8 = var_0_43 and not var_0_43.notForSale and not var_127_6 and var_0_8.priceFor(var_0_43) or 0

	if var_0_20.activePrinted then
		var_127_8 = var_127_8 * require("printer").COPY_VALUE
	end

	local var_127_9, var_127_10 = var_0_20.saleKind(var_127_4, var_127_8, var_127_5)
	local var_127_11 = var_127_9 == "loss" and 0.5 or var_127_10
	local var_127_12 = {}

	for iter_127_2, iter_127_3 in ipairs(var_0_35) do
		if not iter_127_3.isEmpty then
			if not iter_127_3.isTicket and not iter_127_3.isPickle and iter_127_3.type and iter_127_3.type.id then
				if var_0_137(iter_127_3) then
					var_127_3 = true
				end

				var_127_1 = true
				var_127_12[#var_127_12 + 1] = iter_127_3.type.id
			end

			if iter_127_3.mode == "framed" then
				require("fishframe").commit(iter_127_3, var_0_43 and var_0_43.id)
			elseif iter_127_3.mode == "exploded" or iter_127_3.mode == "eaten" then
				-- block empty
			else
				var_0_138(iter_127_3.value)

				local var_127_13 = var_0_0.clamp(iter_127_3.x + (iter_127_3.dragDX or 0), 24, var_0_21 - 24)
				local var_127_14 = var_0_0.clamp(iter_127_3.y + (iter_127_3.dragDY or 0), 24, var_0_22 - 24)

				var_0_135(var_127_13, var_127_14, var_127_11)

				if iter_127_3.value > 0 then
					var_0_136(var_127_13, var_127_14, iter_127_3.value, var_127_10 == 3 and 2.5 or nil)
				end
			end
		end
	end

	if (var_127_1 or var_127_0 > 0) and var_0_43 then
		var_0_20.claimCollection(var_0_43, var_127_12)
	end

	var_0_105()

	if not var_127_7 then
		var_0_20.saleSound(var_127_9, var_127_10)
	end

	if var_127_3 then
		var_0_6.playVoice(var_0_6.sounds.sweetSpot, 1.25, 0.7)
	end

	require("jumpscare").noteSale()
	require("anglerscare").noteSale()

	if var_127_2 then
		var_0_20.advanceMachineOut()
	end
end

local function var_0_140(arg_128_0)
	local var_128_0 = var_0_43
	local var_128_1 = var_0_20.activeMachineOut

	var_0_20.activeMachineOut = nil
	var_0_20.pendingCaseLevels = 0

	if require("net").started then
		var_0_105()
		var_0_9.switch("prestigepull", {
			fromCase = var_128_0
		})
	else
		var_0_7.earnTickets(1)
		var_0_105()
		var_0_6.playSfx(var_0_6.sounds.revealBeat, false)

		if not var_0_7.wheelShown and not require("gamble").NOT_IN_DEMO then
			var_0_7.wheelShown = true

			require("save").markDirty()
			require("mrshrimp").queueTalk("voucher")
		end

		if var_128_1 then
			var_0_20.advanceMachineOut()
		end
	end
end

function var_0_119(arg_129_0)
	if not arg_129_0 then
		return
	end

	if arg_129_0.isTicket then
		var_0_140(arg_129_0)
	else
		var_0_139()
	end
end

function var_0_20.explodeFish(arg_130_0)
	if not arg_130_0 or var_0_35[1] ~= arg_130_0 or var_0_31 ~= "opened" then
		return false
	end

	if var_0_20.heldFish == arg_130_0 then
		var_0_20.heldFish = nil
	end

	local var_130_0, var_130_1 = require("fishlevels").gain(arg_130_0.type.id, 1)

	var_0_20.noteLogged(arg_130_0.type.id, var_130_1)

	arg_130_0.mode = "exploded"
	arg_130_0.dropping, arg_130_0.boomerang, arg_130_0.stuck = nil

	if var_0_32 then
		var_0_32.shake = math.max(var_0_32.shake or 0, 22)
	end

	return true
end

function var_0_20.finishExploded()
	local var_131_0 = var_0_35 and var_0_35[1]

	if var_131_0 and var_131_0.mode == "exploded" and var_0_31 == "opened" then
		var_0_139()
	end
end

function var_0_20.eatPickle(arg_132_0)
	if not arg_132_0 or not arg_132_0.isPickle or var_0_35[1] ~= arg_132_0 or var_0_31 ~= "opened" or arg_132_0.mode ~= "atSlot" then
		return false
	end

	local var_132_0 = require("pickles")

	arg_132_0.bites = (arg_132_0.bites or 0) + 1

	local var_132_1 = arg_132_0.bites >= var_132_0.BITES
	local var_132_2, var_132_3 = var_0_2.artLocal(arg_132_0, var_132_0.biteSpot(arg_132_0.bites))
	local var_132_4 = arg_132_0.x + (arg_132_0.dragDX or 0) + var_132_2
	local var_132_5 = arg_132_0.y + (arg_132_0.dragDY or 0) + var_132_3

	for iter_132_0 = 1, var_132_1 and 18 or 10 do
		local var_132_6 = var_0_0.rand(0, math.pi * 2)
		local var_132_7 = var_0_0.rand(2, 6)

		var_0_4.spawn({
			life = 1,
			type = "reveal",
			x = var_132_4 + var_0_0.rand(-10, 10),
			y = var_132_5 + var_0_0.rand(-12, 12),
			vx = math.cos(var_132_6) * var_132_7,
			vy = math.sin(var_132_6) * var_132_7 - 2,
			r = var_0_0.rand(1.5, 3.5),
			decay = var_0_0.rand(0.025, 0.045),
			color = {
				0.45,
				0.62,
				0.22
			}
		})
	end

	var_0_6.playVoice(var_0_6.sounds.megaChomp, var_132_1 and var_0_0.rand(1.25, 1.35) or var_0_0.rand(1.5, 1.75), var_132_1 and 0.9 or 0.7)
	var_0_61()

	if not var_132_1 then
		arg_132_0.type.sprite = var_132_0.art(arg_132_0.bites)
		arg_132_0.recoil, arg_132_0.recoilAngle = 0.6, var_0_0.rand(-0.12, 0.12)

		var_0_20.nudge(1.5)

		return true
	end

	var_132_0.eat()

	arg_132_0.mode = "eaten"

	var_0_20.nudge(3)
	var_0_139()

	return true
end

local function var_0_141()
	if var_0_31 ~= "opened" then
		return
	end

	if var_0_47 and var_0_47.loose then
		local var_133_0 = var_0_35[1]

		var_0_47 = nil

		if var_133_0 then
			var_0_119(var_133_0)
		end

		return
	end

	for iter_133_0, iter_133_1 in ipairs(var_0_35) do
		if iter_133_1.dropping or iter_133_1.mode == "framed" then
			var_0_119(iter_133_1)

			return
		end
	end
end

function var_0_20.meetSarduun()
	local var_134_0 = var_0_31 == "opened" and var_0_35[1] or nil

	if not var_134_0 or not var_134_0.isSarduun or not require("sarduun").finished() then
		return false
	end

	var_0_20.activeMachineOut = nil

	local var_134_1 = require("sarduun").soldFor()

	if var_134_1 > 0 then
		var_0_7.earn(var_134_1)

		var_0_7.pearlSold = true
	end

	var_0_105()
	var_0_7.meetSarduun()
	var_0_9.switch("credits", {
		ending = true,
		back = "game",
		opened = var_134_1 > 0
	})

	return true
end

function var_0_20.pityTick()
	if var_0_31 ~= "empty" or #var_0_45 > 0 or var_0_8.canBuy(var_0_8.bycatch) then
		return
	end

	if require("opener").heldCount() > 0 or var_0_41.carrying() then
		return
	end

	if require("printer").busy() then
		return
	end

	var_0_8.refreshDebtPool()
	var_0_102(var_0_8.debt, {
		free = true,
		silent = true
	})
	require("mrshrimp").onTheHouse()
end

function var_0_20.startPunishment(arg_136_0, arg_136_1)
	if require("scenes").isCurrent("disciplinary") then
		return
	end

	var_0_7.shrimpPunished = true

	if not arg_136_0 then
		var_0_7.reviewGoal, var_0_7.reviewTurns = require("scenes.disciplinary").GOAL, 0
	end

	require("mrshrimp").away = true

	require("save").markDirty()

	if not arg_136_1 then
		require("transition").start(require("scenes.disciplinary").FADE, nil, {
			fade = true
		})
	end

	require("scenes").switch("disciplinary", {
		back = "game",
		returned = arg_136_0
	})

	return true
end

function var_0_20.endPunishment(arg_137_0)
	if arg_137_0 then
		require("mrshrimp").away = false

		return
	end

	if require("scenes").isCurrent("disciplinary") then
		require("scenes.disciplinary").finish()
	end
end

function var_0_20.punishTick()
	if require("mrshrimp").takeSentence() then
		return var_0_20.startPunishment()
	end

	if (var_0_7.reviewGoal or 0) > 0 and var_0_31 == "empty" and not require("transition").isActive() and not require("net").started then
		return var_0_20.startPunishment(true)
	end
end

local function var_0_142()
	var_0_31 = "empty"
	var_0_32 = nil
	var_0_33 = nil
	var_0_34 = {
		y = 0,
		x = 0
	}
	var_0_35 = {}

	var_0_20.endPunishment(true)

	var_0_45 = {}
	var_0_36 = 0
	var_0_37, var_0_38 = 0, 0
	var_0_39 = 0
	var_0_44 = 0
	var_0_43 = nil
	var_0_46 = nil
	var_0_58 = {}
	var_0_47 = nil
	var_0_20.heldFish = nil

	var_0_11.reset()

	var_0_49 = {}
	var_0_50 = nil

	var_0_18.reset()

	var_0_51 = nil
	var_0_52, var_0_53 = 0, 0
	var_0_54, var_0_55 = 0, 0
	var_0_56 = false
	var_0_16.riders = {}

	var_0_4.clear()
	var_0_5.clear()
	require("sellfeed").reset()
	require("sarduun").reset()
	require("john").reset()
	require("opener").reset()
	require("printer").reset()
	require("shark").reset()
	var_0_41.reset()
	require("levelstar").reset()
	require("georgeflow").reset()

	var_0_58.shopWasUnlocked = nil
end

function var_0_19.clear()
	var_0_142()
end

function var_0_19.enter(arg_141_0)
	require("dialog").close()

	var_0_40 = false
	var_0_21, var_0_22 = var_0_10.dims()

	require("keyart").enter()
	var_0_11.configure(var_0_94, var_0_86)
	var_0_14.configure(var_0_96)
	var_0_16.configure(function()
		return var_0_45
	end)
	var_0_17.configure(function()
		return var_0_45
	end, var_0_25 * var_0_26 / 2)
	require("john").configure({
		explode = var_0_20.explodeFish,
		finish = var_0_20.finishExploded
	})
	require("shark").configure({
		target = function()
			return var_0_32 and var_0_32.x or var_0_21 / 2, var_0_32 and var_0_32.y or var_0_28
		end,
		bite = var_0_20.sharkBite
	})
	var_0_77.configure({
		spawn = function(arg_145_0, arg_145_1)
			if var_0_100() then
				var_0_102(arg_145_0, arg_145_1)
			end
		end,
		punishing = function()
			return require("scenes").isCurrent("disciplinary")
		end,
		punish = var_0_20.startPunishment,
		unpunish = function()
			var_0_20.endPunishment()
		end,
		sarduun = function()
			if not var_0_100() then
				return
			end

			var_0_102(var_0_8.trench, {
				free = true
			}).key.clicksToPrime = 1
		end
	})
	var_0_15.configure({
		fishes = function()
			return var_0_35
		end,
		shake = function(arg_150_0)
			if var_0_32 then
				var_0_32.shake = math.max(var_0_32.shake or 0, arg_150_0)
			end
		end,
		push = var_0_18.push,
		rareFx = var_0_20.rareFx,
		rewind = function(arg_151_0)
			if var_0_50 then
				var_0_50 = var_0_50 - arg_151_0
			end
		end
	})

	if not arg_141_0 or not arg_141_0.resume then
		var_0_142()

		var_0_20.reviewOnEnter = (var_0_7.reviewGoal or 0) > 0 and not require("net").started

		local var_141_0 = require("save").consumeQueue()

		if var_141_0 then
			var_0_19.restoreQueue(var_141_0)
		end

		local var_141_1 = require("state")

		if var_141_1.lifetimeEarned == 0 and var_141_1.repClaimedTier == 0 and #var_0_45 == 0 and not require("coop").isGuest() then
			local var_141_2, var_141_3, var_141_4, var_141_5 = var_0_76()

			var_0_102(require("cases").bycatch, {
				silent = true,
				free = true,
				atX = var_141_2 + var_141_4 / 2,
				atY = var_141_3 + var_141_5 / 2
			})
		end
	end

	if arg_141_0 and arg_141_0.addTrophy then
		local var_141_6 = arg_141_0.addTrophy
		local var_141_7 = arg_141_0.addTrophyCase
		local var_141_8, var_141_9 = var_0_17.pickSpot(var_0_21)

		var_141_6.relX, var_141_6.relY = 0, 0
		var_141_6.relSlotX, var_141_6.relSlotY = 0, 0
		var_141_6.x, var_141_6.y = var_141_8, var_141_9
		var_141_6.slotX, var_141_6.slotY = var_141_8, var_141_9
		var_141_6.tiltT = 0
		var_141_6.tiltPointerX, var_141_6.tiltPointerY = 0.5, 0.5
		var_141_6.hover = false

		local var_141_10 = (love.math.random() * 2 - 1) * (math.pi / 9)
		local var_141_11 = var_0_20.restingEntry(var_141_7, var_141_8, var_141_9, var_141_10, var_0_25, var_0_24, love.math.random(1, 999999), var_0_20.newKey(true))

		var_141_11.totalEarned = var_141_6.value or 0
		var_141_11.headlineRevealStart = var_0_5.now()
		var_141_11.tinPhase = "opened"
		var_141_11.parkedFishes = {
			var_141_6
		}

		var_0_17.applyTinEntryDefaults(var_141_11, var_141_7)
		table.insert(var_0_45, var_141_11)

		if var_141_11.case then
			require("coop").onCanAdded(var_141_11)
		end

		var_0_6.playSfx(var_0_6.sounds.tinSeat, true)
	end
end

function var_0_19.leave()
	var_0_40 = true

	require("idlepeek").reset()

	var_0_20.holdTap = nil

	require("crt").setFilm(false)
	require("crt").setFrost(false)
	require("frostedge").clear()
	require("glowdark").clear()
	require("spacevoid").clear()
	var_0_6.sounds.dragTick:stop()
	var_0_6.sounds.lightraysDrone:stop()
	require("fishloop").stop()

	var_0_42 = 0

	require("jackpotrain").clear()
	require("doubleoffer").clear()
	require("sarduun").suspend()
	var_0_6.music.bgm:setVolume((require("prefs").get("musicVolume") or 1) * var_0_6.musicFade())
	var_0_14.reset()
	love.mouse.setRelativeMode(false)
	love.mouse.setVisible(require("input").mode() == "mouse")

	if var_0_31 == "dragging" then
		var_0_31 = "idle"

		if var_0_33 then
			var_0_33.tabYOffset = 0
			var_0_33.prevAngle = nil
		end
	end

	if var_0_51 then
		local var_152_0 = var_0_45 and var_0_45[var_0_51]

		if var_152_0 then
			var_152_0.dragging, var_152_0.held, var_152_0.dragTiltTarget = false, false, 0
			var_152_0.fromPrinter = nil
		end

		var_0_51 = nil
		var_0_56 = false

		var_0_20.homeCans({
			var_152_0
		}, true)
		var_0_20.homeCans(var_0_16.riders, true)
		var_0_16.release(false)
	end

	if var_0_16.held() then
		var_0_16.cancel(var_0_21)
		var_0_20.homeCans(var_0_16.riders, true)
		var_0_16.release(false)
	end

	var_0_20.heldFish = nil

	if var_0_47 and not var_0_47.loose then
		var_0_47.returning = true
	end
end

function var_0_19.backgroundTick(arg_153_0)
	if not var_0_40 or not var_0_45 then
		return
	end

	var_0_39 = math.min((var_0_39 or 0) + arg_153_0, 0.1)

	while var_0_39 >= var_0_23 do
		var_0_17.step(var_0_23)

		var_0_39 = var_0_39 - var_0_23
	end

	if require("upgrades").hasOpener() then
		local var_153_0 = require("opener")

		var_153_0.update(arg_153_0, -100000, -100000)

		local var_153_1, var_153_2, var_153_3 = var_153_0.takeFinished()

		if var_153_1 then
			var_0_20.openerFinish(var_153_1, var_153_2, var_153_3)
		end
	end

	var_0_20.printerTick(arg_153_0, -100000, -100000)
	require("georgeflow").tick(arg_153_0, true)
	require("sellfeed").update(arg_153_0)
end

function var_0_19.cashPanelRect()
	return var_0_86()
end

function var_0_19.buyFairCan(arg_155_0)
	if not var_0_100() then
		return "full"
	end

	if not var_0_8.canBuy(arg_155_0) then
		return "poor"
	end

	var_0_102(arg_155_0)
	require("save").markDirty()

	return "ok"
end

function var_0_19.voucherSlotRect()
	local var_156_0, var_156_1, var_156_2, var_156_3 = var_0_86()

	return var_156_0, var_156_1 + var_156_3 + var_0_82 + require("voucherchip").TAB_H + 3, var_156_2, var_156_3
end

function var_0_19.wallWindow()
	if not var_0_21 or not var_0_7.shopUnlocked() then
		return nil
	end

	local var_157_0, var_157_1, var_157_2, var_157_3, var_157_4 = require("tinshop").feltRect()

	if var_157_0 > var_0_83() + var_0_81 + 24 or var_157_1 > 0 or var_157_0 + var_157_2 < var_0_21 or var_157_1 + var_157_3 < var_0_71 then
		return nil
	end

	return var_157_0, var_157_1 + var_157_3 - var_157_4, var_157_4, var_157_4
end

function var_0_19.update(arg_158_0)
	var_0_21, var_0_22 = var_0_10.dims()

	if var_0_20.reviewOnEnter then
		var_0_20.reviewOnEnter = false

		if var_0_20.startPunishment(true, true) then
			return
		end
	end

	require("keyart").update(arg_158_0)

	local var_158_0, var_158_1 = require("dialog").update(arg_158_0)

	if var_158_0 then
		if require("input").mode() == "mouse" then
			require("input").setCursor(var_0_6.cursors[var_158_1 and "hand" or "arrow"])
		end

		return
	end

	if require("jumpscare").tickDue(arg_158_0, var_0_31 == "empty") then
		var_0_20.freezeT = math.max(var_0_20.freezeT or 0, require("jumpscare").fire())
	end

	require("jumpscare").update(arg_158_0)
	require("anglerscare").update(arg_158_0)
	require("idlepeek").update(arg_158_0)
	var_0_15.tick(arg_158_0)

	for iter_158_0, iter_158_1 in ipairs(var_0_45) do
		if not iter_158_1.dragging and not iter_158_1.riding and not iter_158_1.homeX then
			iter_158_1.targetX = var_0_17.clampX(iter_158_1.targetX, var_0_21)
			iter_158_1.x = var_0_17.clampX(iter_158_1.x, var_0_21)
		end
	end

	if var_0_32 and var_0_31 ~= "dragging" then
		var_0_32.targetX = var_0_21 / 2

		local var_158_2 = var_0_32.w * (var_0_32.scale or 1) / 2

		var_0_32.x = var_0_0.clamp(var_0_32.x, var_158_2, var_0_21 - var_158_2)
	end

	var_0_34.x, var_0_34.y = var_0_10.mouse()

	if var_0_31 ~= "dragging" and love.mouse.getRelativeMode() then
		love.mouse.setRelativeMode(false)
	end

	require("benchpad").crankTick(arg_158_0)
	var_0_20.pityTick()

	local var_158_3 = false
	local var_158_4 = var_0_34.x
	local var_158_5 = var_0_34.y

	if require("mrshrimp").talking() or require("john").holds() then
		var_0_34.x, var_0_34.y = -10000, -10000
	end

	var_0_46 = nil

	local var_158_6 = var_0_51 ~= nil and var_0_56

	if var_0_101() and not var_158_6 and not var_0_16.held() then
		local var_158_7 = var_0_98(var_0_34.x, var_0_34.y)

		for iter_158_2, iter_158_3 in ipairs(var_0_45) do
			iter_158_3.hover = iter_158_2 == var_158_7
			iter_158_3.prevHover = iter_158_3.hover
		end

		if var_158_7 then
			var_0_46 = var_158_7
			var_158_3 = true
		end
	else
		for iter_158_4, iter_158_5 in ipairs(var_0_45) do
			iter_158_5.hover = false
			iter_158_5.prevHover = false
		end
	end

	if var_0_51 and var_0_45[var_0_51] then
		local var_158_8 = var_0_45[var_0_51]
		local var_158_9 = var_0_34.x - var_0_52
		local var_158_10 = var_0_34.y - var_0_53

		if not var_0_56 and var_158_9 * var_158_9 + var_158_10 * var_158_10 > var_0_57 then
			var_0_56 = true
			var_158_8.dragging = true
			var_158_8.vx, var_158_8.vy, var_158_8.vrot = 0, 0, 0
			var_158_8.dragTiltTarget = 0
		end

		if var_0_56 then
			var_158_8.dragTargetX = var_0_34.x + var_0_54
			var_158_8.dragTargetY = var_0_34.y + var_0_55
		end

		var_158_3 = true
	elseif var_0_51 and not var_0_45[var_0_51] then
		var_0_51 = nil
		var_0_56 = false

		var_0_16.release(false)
	end

	var_0_16.ensure(var_0_21, var_0_22)
	var_0_16.update(arg_158_0, var_0_34.x, var_0_34.y)

	if var_0_16.held() or var_0_31 == "empty" and var_0_16.hit(var_0_34.x, var_0_34.y) then
		var_158_3 = true
	end

	if var_0_32 and var_0_33 then
		local var_158_11

		if var_0_31 == "idle" and require("barnacles").blocking(var_0_33) then
			var_158_11 = false

			if require("barnacles").at(var_0_32, var_0_33, var_0_34.x, var_0_34.y) then
				var_158_3 = true
			end
		elseif var_0_31 == "idle" then
			var_158_11 = var_0_3.isOverGrip(var_0_32, var_0_34.x, var_0_34.y, var_0_33)
		else
			var_158_11 = false
		end

		if var_158_11 and not var_0_33.hover then
			local var_158_12 = 0.12

			var_0_33.tabRotation = (love.math.random() * 2 - 1) * var_158_12
		end

		var_0_33.hover = var_158_11
		var_0_33.onGrip = var_158_11 or var_0_31 == "dragging"

		if var_0_33.hover or var_0_31 == "dragging" then
			var_158_3 = true
		end
	end

	if var_0_31 == "opened" then
		for iter_158_6, iter_158_7 in ipairs(var_0_35) do
			iter_158_7.hover = false
		end

		local var_158_13 = var_0_32 and math.abs(var_0_34.x - var_0_32.x) < var_0_32.w / 2 and math.abs(var_0_34.y - var_0_32.y) < var_0_32.h / 2
		local var_158_14
		local var_158_15

		if var_158_13 then
			var_158_14 = var_0_0.clamp((var_0_34.x - var_0_32.x) / var_0_32.w + 0.5, 0, 1)
			var_158_15 = var_0_0.clamp((var_0_34.y - var_0_32.y) / var_0_32.h + 0.5, 0, 1)
		end

		local var_158_16 = var_158_13 and 1 or 0

		for iter_158_8, iter_158_9 in ipairs(var_0_35) do
			if var_158_13 and not iter_158_9.dropping then
				iter_158_9.tiltPointerX = var_158_14
				iter_158_9.tiltPointerY = var_158_15
			end

			if not iter_158_9.dropping then
				iter_158_9.tiltT = var_0_0.approach(iter_158_9.tiltT or 0, iter_158_9 == var_0_20.heldFish and 1 or var_158_16, 12, arg_158_0)
			end
		end
	end

	local var_158_17, var_158_18, var_158_19, var_158_20 = var_0_68()

	var_0_48 = not var_0_16.held() and var_0_97(var_0_34.x, var_0_34.y, var_158_17, var_158_18, var_158_19, var_158_20)

	if var_0_48 then
		var_158_3 = true
	end

	if require("caseodds").badgeHit(var_0_34.x, var_0_34.y) then
		var_158_3 = true
	end

	if require("hangdeco").ballHit(var_0_34.x, var_0_34.y) then
		var_158_3 = true
	end

	if require("mussel").hit(var_0_34.x, var_0_34.y) then
		var_158_3 = true
	end

	if var_0_31 ~= "empty" and require("fishframe").over(var_0_34.x, var_0_34.y) and not var_0_20.overCan(var_0_34.x, var_0_34.y) then
		var_158_3 = true
	end

	if require("tierboard").hit(var_0_34.x, var_0_34.y) and var_0_31 == "empty" then
		var_158_3 = true
	end

	if var_0_20.overPrinterCan(var_0_34.x, var_0_34.y) then
		var_158_3 = true
	end

	if require("shark").hover() then
		var_158_3 = true
	end

	if require("sarduun").hover(var_0_34.x, var_0_34.y) then
		var_158_3 = true
	end

	if var_0_20.canGrabAt(var_0_34.x, var_0_34.y) then
		var_158_3 = true
	end

	if var_0_14.update(arg_158_0, var_0_34.x, var_0_34.y, var_0_31 == "empty" and not var_0_16.held()) then
		var_158_3 = true
	end

	if var_0_31 == "empty" and require("mrshrimp").hover(var_158_4, var_158_5, var_0_22) then
		var_158_3 = true
	end

	if require("john").hover(var_158_4, var_158_5) then
		var_158_3 = true
	end

	require("sellfeed").update(arg_158_0)

	if var_0_7.shopUnlocked() then
		if not var_0_58.shopWasUnlocked and not require("transition").isActive() then
			require("tinshop").appear()

			var_0_58.shopWasUnlocked = true
		end

		local var_158_21 = var_0_58.bulkBuy

		if var_158_21 and var_158_21.left > 0 then
			var_158_21.t = var_158_21.t - arg_158_0

			if var_158_21.t <= 0 then
				if var_0_100() and var_158_21.case and var_0_8.canBuy(var_158_21.case) then
					var_0_102(var_158_21.case, {
						quiet = true
					})

					var_158_21.left = var_158_21.left - 1
					var_158_21.t = 0.02
				else
					var_158_21.left = 0
				end
			end

			if var_158_21.left <= 0 then
				var_0_58.bulkBuy = nil
			end
		end

		local var_158_22 = -1
		local var_158_23 = -1

		if var_0_31 == "empty" and not var_0_16.held() then
			var_158_22, var_158_23 = var_0_34.x, var_0_34.y
		end

		local var_158_24 = require("tinshop")

		var_158_24.update(arg_158_0, var_158_22, var_158_23, var_0_31 == "empty")

		if var_0_31 == "empty" and (var_158_24.hit(var_0_34.x, var_0_34.y) or var_158_24.unlockAt(var_0_34.x, var_0_34.y) or var_158_24.qtyAt(var_0_34.x, var_0_34.y) or var_158_24.scrollbarAt(var_0_34.x, var_0_34.y)) then
			var_158_3 = true
		end
	end

	var_0_6.sfxMuted = require("sarduun").showing()

	if require("upgrades").hasOpener() then
		require("opener").update(arg_158_0, var_0_34.x, var_0_34.y)

		local var_158_25, var_158_26, var_158_27 = require("opener").takeFinished()

		if var_158_25 then
			var_0_20.openerFinish(var_158_25, var_158_26, var_158_27)
		end
	end

	var_0_20.printerTick(arg_158_0, var_0_34.x, var_0_34.y)
	var_0_20.voucherTipTick(arg_158_0)
	require("georgeflow").tick(arg_158_0)

	var_0_6.sfxMuted = false

	var_0_11.tick(arg_158_0)
	require("levelstar").update(arg_158_0)
	require("mrshrimp").update(arg_158_0)
	require("john").update(arg_158_0, var_0_32 and var_0_35 and var_0_35[1], var_0_31 == "opened" and var_0_99(), var_0_20.heldFish)

	if var_0_20.meetSarduun() then
		return
	end

	local var_158_28 = var_0_32 ~= nil and var_0_33 ~= nil and (var_0_31 == "idle" or var_0_31 == "dragging") and require("upgrades").hasShark() and (not var_0_43 or not var_0_43.noMachines) and not require("coop").assistActive()

	require("shark").update(arg_158_0, var_0_34.x, var_0_34.y, var_158_28, var_158_28 and var_0_31 == "idle")

	if var_0_20.punishTick() then
		return
	end

	require("rarestings").update(arg_158_0)
	require("barnacles").update(arg_158_0)

	if var_0_31 == "empty" and var_0_11.pending() <= 0 and not require("coop").isGuest() then
		local var_158_29 = require("mrshrimp")
		local var_158_30, var_158_31, var_158_32 = var_0_7.repProgress(var_0_8.list)

		var_158_32 = var_158_32 and not require("jumpscare").holdsLevel() and not var_158_29.holdsBench() and not var_158_29.talking()

		if var_158_32 then
			local var_158_33 = var_0_7.claimRep()

			if var_158_33 and var_158_33.silent then
				var_0_11.levelUp(var_0_7.level())
			end

			if var_158_33 and not var_158_33.silent then
				require("scenes").switch("claimreward", {
					rewards = {
						{
							type = var_158_33.reward or "feature",
							feature = var_158_33.feature,
							name = var_158_33.name,
							blurb = var_158_33.blurb
						}
					}
				})

				return
			end
		end

		if var_0_7.sarduunMet and not var_0_7.endingShown then
			require("scenes").switch("credits", {
				ending = true,
				back = "game"
			})

			return
		end
	end

	var_0_34.x, var_0_34.y = var_158_4, var_158_5

	if var_0_77.hover(var_0_34.x, var_0_34.y) then
		var_158_3 = true
	end

	local var_158_34 = var_0_31 == "dragging" and var_0_32 and var_0_32.openType ~= "twist"
	local var_158_35 = var_0_31 == "dragging" or var_0_51 and var_0_56 or var_0_20.heldFish or var_0_20.yankHeld() or var_0_16.held() or require("caseodds").badgeHeld() or require("hangdeco").ballHeld() or require("mussel").held() or require("sarduun").held()
	local var_158_36 = love.timer.getTime() < var_0_59 or var_0_20.holdTap ~= nil and love.timer.getTime() < (var_0_20.holdFistUntil or 0)

	if var_158_34 then
		love.mouse.setVisible(false)
		require("pointer").setSprite(nil)
	else
		love.mouse.setVisible(require("input").mode() == "mouse")

		local var_158_37
		local var_158_38 = (var_158_35 or var_158_36) and "closed" or var_158_3 and "hand" or "arrow"

		require("input").setCursor(var_0_6.cursors[var_158_38])
		require("pointer").setSprite(var_158_38)
	end

	require("benchpad").buildTargets()
	require("benchpad").setHints()

	if var_0_46 ~= nil and var_0_46 ~= var_0_58.queue then
		var_0_6.playSfx(var_0_6.sounds.btnHover, true)
	end

	if var_0_48 and not var_0_58.menu then
		var_0_6.playSfx(var_0_6.sounds.btnHover, true)
	end

	var_0_58.queue = var_0_46
	var_0_58.menu = var_0_48

	local var_158_39 = false

	if var_0_31 == "popped" or var_0_31 == "opened" then
		local var_158_40 = var_0_5.now()

		for iter_158_10, iter_158_11 in ipairs(var_0_35) do
			if iter_158_11.openedAt and iter_158_11.doubleRoll ~= "offer" and iter_158_11.doubleRoll ~= "lost" and var_0_2.isDoubled(iter_158_11, var_158_40) then
				var_158_39 = true

				break
			end
		end
	end

	require("rainbowedge").update(var_158_39)

	local var_158_41 = false

	if var_0_31 == "opened" and not require("mrshrimp").talking() and not require("sarduun").showing() and not require("john").showing() then
		local var_158_42 = var_0_5.now()

		for iter_158_12, iter_158_13 in ipairs(var_0_35) do
			if iter_158_13.doubleRoll == "offer" and iter_158_13.mode == "atSlot" and not iter_158_13.dropping and var_0_2.revealsDone(iter_158_13, var_158_42) then
				var_158_41 = true

				break
			end
		end
	end

	require("doubleoffer").update(arg_158_0, var_158_41)
	require("crt").setFilm(var_0_31 ~= "empty" and var_0_43 ~= nil and var_0_43.oldFilm == true)

	local var_158_43 = (var_0_31 == "popped" or var_0_31 == "opened") and var_0_43 ~= nil and var_0_43.frosty == true

	require("crt").setFrost(var_158_43)
	require("frostedge").update(arg_158_0, var_158_43)

	if not var_158_43 then
		require("canburst").clearKind("snow")
	end

	local var_158_44 = var_0_31 ~= "empty" and var_0_43 ~= nil
	local var_158_45 = var_158_44 and var_0_43.glowy == true

	require("glowdark").update(arg_158_0, var_158_45 or var_158_44 and var_0_43.dim == true, var_158_45 and (var_0_31 == "popped" or var_0_31 == "opened"), var_0_21, var_0_22)
	require("spacevoid").update(arg_158_0, (var_0_31 == "popped" or var_0_31 == "opened") and var_0_43 ~= nil and var_0_43.space == true, var_0_21, var_0_22)

	local var_158_46 = 0.35
	local var_158_47 = 0.3
	local var_158_48 = 0.6
	local var_158_49 = var_0_6.sounds.lightraysDrone
	local var_158_50 = false
	local var_158_51 = require("john").showing()

	if (var_0_31 == "popped" or var_0_31 == "opened") and not var_158_51 then
		for iter_158_14, iter_158_15 in ipairs(var_0_35) do
			if iter_158_15.mode == "atSlot" and iter_158_15.openedAt and require("lightrays").qualifies(iter_158_15) then
				var_158_50 = true

				break
			end
		end
	end

	if var_158_50 and not var_158_49:isPlaying() then
		var_158_49:play()
	end

	local var_158_52 = var_158_50 and var_158_47 or var_158_48

	var_0_42 = var_158_50 and math.min(1, var_0_42 + arg_158_0 / var_158_52) or math.max(0, var_0_42 - arg_158_0 / var_158_52)

	if var_158_49:isPlaying() then
		if not var_158_50 and var_0_42 <= 0 then
			var_158_49:stop()
		else
			var_158_49:setVolume(var_158_46 * var_0_42 * (require("prefs").get("sfxVolume") or 1))
		end
	end

	local var_158_53 = 0.85

	if var_0_42 > 0.001 and not var_158_51 then
		local var_158_54 = require("prefs").get("musicVolume") or 1

		var_0_6.music.bgm:setVolume(var_158_54 * (1 - var_158_53 * var_0_42) * var_0_6.musicFade())
	end

	require("fishloop").update(arg_158_0, var_0_35, var_0_31 == "popped" or var_0_31 == "opened", var_0_20.heldFish)

	local var_158_55

	if var_0_32 and (var_0_31 == "popped" or var_0_31 == "opened") then
		for iter_158_16, iter_158_17 in ipairs(var_0_35) do
			if iter_158_17.openedAt and (iter_158_17.doubleRoll == "hit" or not iter_158_17.isEmpty and not iter_158_17.isTicket and iter_158_17.type and iter_158_17.type.rarity == "legendary") then
				var_158_55 = var_0_32

				break
			end
		end
	end

	require("jackpotrain").update(arg_158_0, var_158_55)
	require("sealbar").autoTapTick(arg_158_0)
	var_0_20.holdTick(arg_158_0)
	require("canburst").update(arg_158_0)
	require("lightshafts").update(arg_158_0, var_0_32 ~= nil and (var_0_31 == "growing" or var_0_31 == "idle" or var_0_31 == "dragging"))

	var_0_39 = math.min(var_0_39 + var_0_20.stepDt(arg_158_0), 0.1)

	while var_0_39 >= var_0_23 do
		var_0_134()

		var_0_39 = var_0_39 - var_0_23
	end
end

local function var_0_143()
	return var_0_83() + var_0_81 + 24
end

local function var_0_144()
	local var_160_0 = var_0_143()
	local var_160_1 = var_0_78

	love.graphics.setColor(0, 0, 0, 0.1)
	love.graphics.rectangle("fill", var_160_0, -24, 14, var_0_22 + 48)
	var_0_0.setColor(var_160_1, 1)
	love.graphics.rectangle("fill", -24, -24, var_160_0 + 24, var_0_22 + 48)
	require("patternfill").draw(var_0_6.images.cashPattern, var_0_58, "boardPatQuad", 0, 0, var_160_0 - 8, var_0_22, 0.4, nil, nil, nil, math.rad(35))
	math.randomseed(477)
	var_0_0.setInk(0.55)
	love.graphics.setLineWidth(2)
	var_0_1.sketchRect(-24, -24, var_160_0 + 24, var_0_22 + 48, 0.6, 2)
	var_0_0.setInk(0.22)
	love.graphics.setLineWidth(1.2)
	var_0_1.sketchRect(-17, -17, var_160_0 + 10, var_0_22 + 34, 0.4, 1)
	love.graphics.setLineWidth(1.6)
	love.graphics.setColor(1, 1, 1, 1)
end

local var_0_145 = {}

local function var_0_146(arg_161_0, arg_161_1)
	local var_161_0 = arg_161_0.zStamp or 0
	local var_161_1 = arg_161_1.zStamp or 0

	if var_161_0 ~= var_161_1 then
		return var_161_0 < var_161_1
	end

	return arg_161_0._zOrd < arg_161_1._zOrd
end

local function var_0_147(arg_162_0)
	if var_0_7.shopUnlocked() then
		local var_162_0, var_162_1, var_162_2, var_162_3 = var_0_95()

		require("tinshop").configure(var_162_0, var_162_1, var_162_2, var_162_3)
		require("tinshop").draw()
	end

	local var_162_4 = -24
	local var_162_5 = var_0_71
	local var_162_6 = var_0_21 + 48
	local var_162_7 = var_0_22 - var_0_71 + 24
	local var_162_8 = require("deco").tableColor()

	var_0_0.setColor(var_162_8, 1)
	love.graphics.rectangle("fill", var_162_4, var_162_5, var_162_6, var_162_7)
	require("patternfill").draw(var_0_6.images.pattern16, var_0_58, "tablePatQuad", 0, var_162_5, var_0_21, var_162_7, var_0_17.TABLE_PAT_SCALE, var_0_17.TABLE_PAT_ALPHA, nil, nil, math.rad(2))
	var_0_17.drawFlecks(var_162_4, var_162_5, var_162_6, var_162_7, var_162_8)
	love.graphics.setColor(0, 0, 0, 0.1)
	love.graphics.rectangle("fill", var_162_4, var_162_5 - 16 + var_0_72, var_162_6, 16)
	math.randomseed(523)

	local var_162_9 = require("deco").edgeColor()

	var_0_0.setColor(var_162_9, 1)
	love.graphics.setLineWidth(2)
	var_0_1.sketchRect(var_162_4, var_162_5, var_162_6, var_162_7, 0.6, 2)
	var_0_0.setColor(var_162_9, 0.4)
	love.graphics.setLineWidth(1.2)
	var_0_1.sketchRect(var_162_4 + 7, var_162_5 + 7, var_162_6 - 14, var_162_7 - 14, 0.4, 1)
	love.graphics.setLineWidth(1.6)
	love.graphics.setColor(1, 1, 1, 1)
	var_0_11.draw()
	var_0_144()

	if not arg_162_0 then
		local var_162_10
		local var_162_11
		local var_162_12
		local var_162_13
		local var_162_14

		if var_0_7.shopUnlocked() then
			var_162_10, var_162_11, var_162_12, var_162_13, var_162_14 = require("tinshop").feltRect()
		end

		require("hangdeco").dimBench(var_162_10, var_162_11, var_162_12, var_162_13, var_162_14)
	end

	local var_162_15, var_162_16, var_162_17, var_162_18 = var_0_86()

	var_0_87.inFlight = var_0_11.pending()

	require("cashchip").draw(var_162_15, var_162_16, var_162_17, var_162_18, var_0_87)

	local var_162_19, var_162_20, var_162_21, var_162_22 = var_0_20.voucherChipRect()

	if var_162_19 then
		require("voucherchip").draw(var_162_19, var_162_20, var_162_21, var_162_22)
	end

	var_0_14.draw()

	local function var_162_23(arg_163_0, arg_163_1)
		return require("mrshrimp").overCorner(arg_163_0, arg_163_1, var_0_22, 60)
	end

	local var_162_24 = var_0_16.tool ~= nil and var_162_23(var_0_16.tool.x, var_0_16.tool.y)
	local var_162_25 = 0

	for iter_162_0, iter_162_1 in ipairs(var_0_45) do
		if (iter_162_0 ~= var_0_51 or not iter_162_1.dragging) and not iter_162_1.fromPrinter and (not iter_162_1.riding or not var_162_23(iter_162_1.x, iter_162_1.y)) then
			var_162_25 = var_162_25 + 1
			var_0_145[var_162_25] = iter_162_1
			iter_162_1._zOrd = var_162_25
		end
	end

	for iter_162_2 = #var_0_145, var_162_25 + 1, -1 do
		var_0_145[iter_162_2] = nil
	end

	table.sort(var_0_145, var_0_146)

	for iter_162_3 = 1, var_162_25 do
		var_0_17.drawTin(var_0_145[iter_162_3])
	end

	local var_162_26 = var_0_51 and var_0_45[var_0_51]

	if var_162_26 and not var_162_26.dragging then
		var_162_26 = nil
	end

	local var_162_27 = var_162_26 and var_162_23(var_162_26.x, var_162_26.y)

	if var_162_26 and not var_162_27 and not var_162_26.fromPrinter then
		var_0_17.drawTin(var_162_26)
	end

	require("coop").drawCanOverlays(var_0_45)

	if require("upgrades").hasOpener() then
		require("opener").configure(340, var_0_71 + 12, 190, -0.15)
		require("opener").draw()
	end

	if require("upgrades").hasPrinter() then
		require("printer").configure(520, var_0_71 + 12)
		require("printer").draw()
	end

	local var_162_28 = var_0_51 and var_0_45[var_0_51]

	if var_162_28 and var_162_28.fromPrinter and (var_162_26 ~= var_162_28 or not var_162_27) then
		var_0_17.drawTin(var_162_28)
	end

	if not var_162_24 then
		var_0_16.draw()
	end

	require("barnacles").drawLoose()
	var_0_41.draw()
	var_0_20.drawVoucherTip()

	local var_162_29, var_162_30 = require("tinshop").feedAnchor()

	if var_162_29 then
		require("sellfeed").draw(var_162_29, var_162_30)
	end

	require("subscene").drawFrame(409, var_0_88)

	if not arg_162_0 then
		require("hangdeco").drawBack(var_0_21, var_0_22)
		require("stringlights").draw(var_0_21)
		require("hangdeco").drawFront(var_0_21, var_0_22)
		require("mussel").draw(var_0_21, var_0_71)
		require("tierboard").draw(var_0_21, var_0_71)
	end

	require("mrshrimp").draw(var_0_22, arg_162_0)

	if var_162_27 then
		var_0_17.drawTin(var_162_26)
	end

	for iter_162_4 = #var_0_16.riders, 1, -1 do
		local var_162_31 = var_0_16.riders[iter_162_4]

		if var_162_23(var_162_31.x, var_162_31.y) then
			var_0_17.drawTin(var_162_31)
		end
	end

	if var_162_24 then
		var_0_16.draw()
	end

	if arg_162_0 then
		var_0_17.drawCloseUp(0, 0, var_0_21, var_0_22, var_0_58, "focusPatQuad")
		require("hangdeco").drawCloseUp(var_0_21, var_0_22)
	end
end

function var_0_20.pushTinCamera()
	local var_164_0 = var_0_18.zoom()
	local var_164_1 = var_0_32 and var_0_32.x or var_0_21 / 2
	local var_164_2 = var_0_32 and var_0_32.y or var_0_28

	love.graphics.push()
	love.graphics.translate(var_164_1, var_164_2)
	love.graphics.scale(var_164_0, var_164_0)
	love.graphics.translate(-var_164_1, -var_164_2)

	return var_164_1, var_164_2, var_164_0
end

function var_0_20.drawOpenFish()
	local var_165_0 = var_0_31 == "popped" or var_0_31 == "opened"
	local var_165_1 = var_0_32 and var_0_32.lidPiece
	local var_165_2 = require("canburst")

	if not var_165_0 and not var_165_1 and not var_165_2.alive() then
		return
	end

	var_0_20.pushTinCamera()
	love.graphics.setColor(1, 1, 1, 1)

	if var_165_0 then
		for iter_165_0, iter_165_1 in ipairs(var_0_35) do
			if iter_165_1.mode == "atSlot" and not var_0_114.isLifted(iter_165_1) then
				var_0_2.drawSlot(iter_165_1)
			end
		end
	end

	if var_165_1 then
		var_0_3.drawDetachedLid(var_165_1.x, var_165_1.y, var_0_32.w, var_0_32.h, var_165_1.rotation, var_0_32.lidImage, var_165_1.flash, var_165_1.sweep)
	end

	if var_165_0 then
		var_0_4.drawOnly("reveal")
	end

	var_165_2.draw()
	love.graphics.pop()
end

function var_0_20.drawFrame()
	if var_0_31 == "empty" or require("sarduun").showing() then
		return
	end

	local var_166_0 = var_0_31 == "opened" and not var_0_20.overCan(var_0_34.x, var_0_34.y) and var_0_20.heldFish or nil

	require("fishframe").draw(var_166_0, var_0_34.x, var_0_34.y)
end

local function var_0_148()
	local var_167_0 = var_0_6.fonts
	local var_167_1, var_167_2 = var_0_122()
	local var_167_3 = var_0_37 + var_167_1
	local var_167_4 = var_0_38 + var_167_2
	local var_167_5, var_167_6, var_167_7 = var_0_20.pushTinCamera()
	local var_167_8 = var_0_31 == "popped" or var_0_31 == "opened"
	local var_167_9 = require("lightrays")

	if var_167_8 then
		for iter_167_0, iter_167_1 in ipairs(var_0_35) do
			if iter_167_1.mode == "atSlot" or iter_167_1.mode == "exploded" then
				var_167_9.draw(iter_167_1, iter_167_1.isPrestige and 30 or nil, "back")
			end
		end
	end

	love.graphics.pop()
	var_0_20.drawFrame()
	var_0_20.pushTinCamera()

	if var_0_32 then
		local var_167_10 = var_0_3.BENCH_SHADOW

		var_0_3.drawDropShadow(var_0_32, var_167_3 + var_167_10.x, var_167_4 + var_167_10.y, var_167_10.a)
	end

	var_0_4.drawAll()

	if var_0_32 and var_0_32.openType == "twist" then
		var_0_3.drawTwistHandle(var_0_32, var_0_33, var_167_3, var_167_4)
	end

	if var_0_32 then
		var_0_3.drawBack(var_0_32, var_167_3, var_167_4)
	end

	if not var_167_8 and var_0_33 and var_0_32 and var_0_32.openType ~= "twist" and (var_0_33.peel or 0) >= 0.02 then
		var_0_33.seen = true

		for iter_167_2, iter_167_3 in ipairs(var_0_35) do
			if iter_167_3.mode == "atSlot" then
				var_0_2.drawSlot(iter_167_3)
			end
		end
	end

	if var_0_32 then
		if var_0_32.openType == "twist" then
			var_0_3.drawLidTwist(var_0_32, var_0_33, var_167_3, var_167_4)
			var_0_3.drawBody(var_0_32, var_167_3, var_167_4, var_0_33)
		elseif var_0_32.openType == "rollkey" then
			var_0_3.drawLid(var_0_32, var_0_33, var_167_3, var_167_4)
			var_0_3.drawBody(var_0_32, var_167_3, var_167_4, var_0_33)
			var_0_3.drawRollKey(var_0_32, var_0_33, var_167_3, var_167_4)
			var_0_3.drawRollCoil(var_0_32, var_0_33, var_167_3, var_167_4)
		else
			var_0_3.drawLid(var_0_32, var_0_33, var_167_3, var_167_4)
			var_0_3.drawBody(var_0_32, var_167_3, var_167_4, var_0_33)
			var_0_3.drawPeelFlap(var_0_32, var_0_33, var_167_3, var_167_4)
		end
	end

	if var_167_8 then
		for iter_167_4, iter_167_5 in ipairs(var_0_35) do
			if iter_167_5.mode == "atSlot" or iter_167_5.mode == "exploded" then
				var_167_9.draw(iter_167_5, iter_167_5.isPrestige and 30 or nil, "front")
			end
		end

		if var_0_32 and var_0_35[1] and var_0_35[1].isSarduun then
			require("sarduun").drawPearl(var_0_32.x + var_167_3, var_0_32.y + var_167_4, var_0_32.h, var_167_5, var_167_6, var_167_7)
		end
	end

	if var_0_32 and var_0_32.openType ~= "twist" and var_0_32.openType ~= "rollkey" then
		var_0_3.drawTab(var_0_32, var_0_33, var_167_3, var_167_4)
	end

	require("barnacles").drawFlying()

	if var_0_32 and var_0_31 == "dragging" and var_0_32.openType ~= "twist" then
		local var_167_11
		local var_167_12

		if var_0_32.openType == "rollkey" then
			var_167_11, var_167_12 = var_0_3.keyWorldPos(var_0_32, var_0_33.peel)
		else
			var_167_11, var_167_12 = var_0_3.tabGripWorldPos(var_0_32, var_0_33.peel)
		end

		local var_167_13 = require("viewport")
		local var_167_14 = var_167_13.scale()
		local var_167_15, var_167_16 = var_167_13.contentRect()
		local var_167_17 = var_167_5 + (var_167_11 - var_167_5) * var_167_7
		local var_167_18 = var_167_6 + (var_167_12 - var_167_6) * var_167_7

		love.graphics.push()
		love.graphics.origin()
		var_0_6.setCursorTintColor()
		love.graphics.draw(var_0_6.images.handGrab, var_167_15 + var_167_17 * var_167_14, var_167_16 + var_167_18 * var_167_14, 0, 1, 1, 31, 31)
		love.graphics.pop()
	end

	if #var_0_49 > 0 then
		for iter_167_6, iter_167_7 in ipairs(var_0_49) do
			if not iter_167_7.isDamage then
				local var_167_19 = iter_167_7.font or var_167_0.header
				local var_167_20 = iter_167_7.text or require("i18n").t("bench.snap")
				local var_167_21 = iter_167_7.life / iter_167_7.maxLife
				local var_167_22 = var_0_0.clamp(var_167_21 * 1.4, 0, 1)
				local var_167_23 = 1 + (1 - var_167_21) * 0.25
				local var_167_24 = var_167_19:getWidth(var_167_20)
				local var_167_25 = var_167_19:getHeight()

				love.graphics.setFont(var_167_19)
				love.graphics.push()
				love.graphics.translate(iter_167_7.x, iter_167_7.y)
				love.graphics.rotate(iter_167_7.rot)
				love.graphics.scale(var_167_23, var_167_23)

				local var_167_26 = iter_167_7.color

				love.graphics.setColor(var_167_26 and var_167_26[1] or 1, var_167_26 and var_167_26[2] or 1, var_167_26 and var_167_26[3] or 1, var_167_22)
				love.graphics.print(var_167_20, -var_167_24 / 2, -var_167_25 / 2)
				love.graphics.pop()
			end
		end
	end

	if not var_167_8 then
		var_0_4.drawOnly("reveal")
	end

	love.graphics.pop()
end

local function var_0_149()
	local var_168_0 = var_0_31 == "opened" and var_0_99() and not require("john").showing()

	for iter_168_0, iter_168_1 in ipairs(var_0_35) do
		iter_168_1.priceTag = var_168_0 and not iter_168_1.isEmpty and not iter_168_1.isTicket and (not iter_168_1.type or not iter_168_1.type.noTag) or nil
	end
end

function var_0_19.draw()
	local var_169_0 = var_0_6.fonts
	local var_169_1 = var_0_31 ~= "empty"
	local var_169_2 = require("john").showing()
	local var_169_3, var_169_4 = var_0_20.nudgeOffset()
	local var_169_5, var_169_6 = require("sarduun").quake()
	local var_169_7, var_169_8 = var_169_3 + var_169_5, var_169_4 + var_169_6

	love.graphics.push()
	love.graphics.translate(var_169_7, var_169_8)

	local var_169_9 = require("anglerscare").pushCamera(var_0_21, var_0_22)
	local var_169_10 = require("mrshrimp").pushZoom(var_0_22)
	local var_169_11 = require("john").pushZoom(var_0_32 and var_0_32.x or var_0_21 / 2, var_0_32 and var_0_32.y or var_0_28)

	var_0_147(var_169_1)
	require("glowdark").drawDim()
	require("spacevoid").draw(var_0_21, var_0_22)
	require("john").drawDim(var_0_21, var_0_22)
	var_0_149()
	var_0_148()

	if var_169_1 then
		require("lightshafts").draw(var_0_21, var_0_22)
	end

	if var_169_1 then
		require("stringlights").drawCorners(var_0_21, var_0_22)
	end

	require("glowdark").drawFireflies()

	if require("net").started then
		require("coop").drawFeed(var_0_21, var_0_22)
	end

	require("jackpotrain").draw()
	require("sarduun").draw(var_0_21, var_0_22, var_0_34.x, var_0_34.y, var_169_1 and var_0_35[1] ~= nil and var_0_35[1].isSarduun == true and (var_0_31 == "popped" or var_0_31 == "opened"))

	var_0_58.oddsX = nil
	var_0_58.lvlX = nil
	var_0_58.modsX = nil

	if var_169_1 and var_0_43 and not var_169_2 then
		local var_169_12 = var_0_43.mystery
		local var_169_13 = var_0_62.premium and require("gilding").PREMIUM_JACKPOT_MULT or nil
		local var_169_14 = require("caseodds")
		local var_169_15 = var_169_14.PANEL_W
		local var_169_16 = var_169_12 or require("caselevels").opened(var_0_43.id) == 0
		local var_169_17 = var_169_16 and var_169_14.introHeight(var_0_43) or var_169_14.height(var_0_43, var_169_13, var_0_20.activePrinted)

		if (var_169_16 or var_169_17 > 0) and (not var_169_16 or not var_0_43.noIntro) then
			local var_169_18 = require("caselevelpanel")
			local var_169_19 = var_169_18.height()
			local var_169_20 = var_169_19 + var_169_17
			local var_169_21 = math.max(8, math.min(math.floor(var_0_28 - var_169_20 / 2), var_0_22 - 8 - var_169_20))

			var_0_58.oddsX, var_0_58.oddsY = var_0_21 / 2 + 236, var_169_21 + var_169_19
			var_0_58.oddsW, var_0_58.oddsH = var_169_15, var_169_17
			var_0_58.lvlX, var_0_58.lvlY = math.floor(var_0_21 / 2 + 236 + (var_169_15 - var_169_18.WIDTH) / 2), var_169_21
			var_0_58.lvlW, var_0_58.lvlH = var_169_18.WIDTH, var_169_19

			var_169_18.draw(var_0_58.lvlX, var_169_21, var_0_43)

			if var_169_19 <= 0 then
				var_0_58.lvlX = nil
			end

			if var_169_16 then
				var_169_14.drawIntro(var_0_21 / 2 + 236, var_169_21 + var_169_19, var_169_15, var_0_43)
			else
				var_169_14.draw(var_0_21 / 2 + 236, var_169_21 + var_169_19, var_169_15, var_0_43, var_169_13, var_0_20.activePrinted)
			end
		end

		if not var_169_12 and not var_0_43.noMultipliers then
			local var_169_22 = require("casemods")
			local var_169_23, var_169_24 = var_169_22.measure(var_0_43)

			if var_169_23 > 0 and var_169_24 > 0 then
				local var_169_25 = var_0_21 / 2 - 236 - var_169_23
				local var_169_26 = math.max(8, math.min(math.floor(var_0_28 - var_169_24 / 2), var_0_22 - 8 - var_169_24))

				var_0_58.modsX, var_0_58.modsY = var_169_25, var_169_26
				var_0_58.modsW, var_0_58.modsH = var_169_23, var_169_24

				var_169_22.draw(var_169_25, var_169_26, var_0_43)
			end
		end
	end

	if var_169_1 and not require("sarduun").showing() then
		require("fishframe").drawOver()
	end

	var_0_20.drawOpenFish()

	if var_0_32 and var_0_43 and var_0_31 ~= "popped" and var_0_31 ~= "opened" then
		local var_169_27 = var_0_28 - var_0_24 / 2 - 36
		local var_169_28 = var_0_43.name
		local var_169_29 = var_0_6.fonts.header:getWidth(var_169_28)
		local var_169_30 = var_0_32.caseLabelStart and love.timer.getTime() - var_0_32.caseLabelStart or nil
		local var_169_31 = var_0_20.nameSymbolKinds()
		local var_169_32 = var_0_20.nameSymbolsWidth(var_169_31)
		local var_169_33 = var_0_21 / 2 - (var_169_29 + (var_169_32 > 0 and 8 + var_169_32 or 0)) / 2

		require("floatingtext").draw(var_169_28, var_0_6.fonts.header, var_169_33, var_169_27, var_0_0.INK, 1, 0, var_169_30)
		var_0_20.drawNameSymbols(var_169_31, var_169_32 > 0 and var_169_33 + var_169_29 + 8 or nil, var_169_27, var_169_28, var_169_30)
	else
		var_0_20.drawNameSymbols(nil)
	end

	if var_0_31 == "opened" and #var_0_35 == 1 and not var_0_35[1].isSarduun and not var_169_2 then
		local var_169_34, var_169_35 = require("revealpanel").draw(var_0_35[1], var_0_21, var_0_28, var_0_24, var_0_50, var_0_58, var_0_28 + var_0_24 / 2 + 36)

		if var_169_34 then
			require("artcredit").draw(var_0_35[1], var_0_21 / 2, var_169_34 + 8, var_169_35)
		end
	end

	if var_0_31 == "opened" and (not var_169_2 or require("john").selling()) then
		local var_169_36 = var_0_35[1]
		local var_169_37 = var_169_36 and var_169_36.revealAnchor
		local var_169_38 = var_169_37 and math.max(0, var_0_5.now() - var_169_37) or 0
		local var_169_39 = 0.35
		local var_169_40 = math.min(1, math.min(var_169_38 / var_169_39, 1) * 3)
		local var_169_41 = var_0_47 ~= nil or var_0_20.heldFish ~= nil or var_169_36 and (var_169_36.dropping or var_169_36.boomerang or var_169_36.mode == "framed")

		if var_0_99() and not var_169_41 and (not var_169_36 or not var_169_36.isSarduun) then
			local var_169_42 = require("input")
			local var_169_43 = var_169_42.mode() == "mouse" and "" or var_169_42.padActive() and "_pad" or "_key"
			local var_169_44

			if var_169_36 and var_169_36.isEmpty then
				var_169_44 = "bench.prompt_toss" .. var_169_43
			elseif var_169_36 and var_169_36.isTicket then
				var_169_44 = "bench.prompt_claim" .. var_169_43
			elseif var_169_36 and var_169_36.isPickle then
				var_169_44 = "bench.prompt_eat" .. var_169_43
			else
				var_169_44 = "bench.prompt_sell" .. var_169_43
			end

			var_0_0.setInk((0.85 + math.sin(love.timer.getTime() * 2) * 0.15) * var_169_40)
			love.graphics.setFont(var_169_0.med)
			love.graphics.printf(require("i18n").t(var_169_44), 0, var_0_22 - 56, var_0_21, "center")
		end

		if var_0_20.activeMachineOut then
			local var_169_45 = 0

			for iter_169_0, iter_169_1 in ipairs(var_0_45) do
				if iter_169_1.machineOut then
					var_169_45 = var_169_45 + 1
				end
			end

			if var_169_45 > 0 then
				local var_169_46, var_169_47, var_169_48 = var_0_65()
				local var_169_49 = var_169_0.med:getHeight()

				love.graphics.setFont(var_169_0.tiny)
				var_0_0.setInk(0.55 * var_169_40)
				love.graphics.printf(var_169_45 .. "/" .. var_169_45 + 1, var_169_46, var_169_47 + var_169_49 + 20 + var_169_0.small:getHeight(), var_169_48, "center")
			end
		end
	end

	var_0_114.drawLifted()
	require("sealbar").draw()

	if #var_0_49 > 0 then
		love.graphics.setFont(var_169_0.med)

		for iter_169_2, iter_169_3 in ipairs(var_0_49) do
			if iter_169_3.isDamage then
				local var_169_50 = iter_169_3.life / iter_169_3.maxLife
				local var_169_51 = var_0_0.clamp(var_169_50 * 1.5, 0, 1)
				local var_169_52 = (1.1 - (1 - var_169_50) * 0.25) * (iter_169_3.gold and 1.4 or 1)
				local var_169_53 = var_169_0.med:getWidth(iter_169_3.text)
				local var_169_54 = var_169_0.med:getHeight()

				love.graphics.push()
				love.graphics.translate(iter_169_3.x, iter_169_3.y)
				love.graphics.rotate(iter_169_3.rot)
				love.graphics.scale(var_169_52, var_169_52)

				if iter_169_3.gold then
					var_0_0.setColor(var_0_0.GOLD, var_169_51)
				else
					love.graphics.setColor(1, 1, 1, var_169_51)
				end

				love.graphics.print(iter_169_3.text, -var_169_53 / 2, -var_169_54 / 2)
				love.graphics.pop()
			end
		end
	end

	if var_0_36 > 0.01 then
		var_0_10.fullscreenFill(var_0_0.INK[1], var_0_0.INK[2], var_0_0.INK[3], var_0_36)
	end

	local var_169_55 = var_0_32 and var_0_32.openType == "twist"
	local var_169_56 = var_0_32 and var_0_32.openType == "rollkey"
	local var_169_57

	if var_169_55 then
		var_169_57 = (var_0_33 and var_0_33.twist or 0) > 0.1 * math.pi
	else
		var_169_57 = (var_0_33 and var_0_33.peel or 0) > 0.05
	end

	if var_0_31 == "idle" and var_0_33 and not var_169_57 then
		var_0_0.setInk(0.85 + math.sin(love.timer.getTime() * 2) * 0.15)
		love.graphics.setFont(var_169_0.med)

		local var_169_58

		if var_169_55 then
			var_169_58 = var_0_33.primed and "bench.twist_lid" or "bench.click_lid"
		elseif var_169_56 then
			var_169_58 = var_0_33.primed and "bench.slide_key" or "bench.click_key"
		else
			var_169_58 = var_0_33.primed and "bench.pull_tab" or "bench.click_tab"
		end

		local var_169_59 = require("input")

		if var_0_33.primed and var_169_59.mode() ~= "mouse" then
			if var_169_59.padActive() then
				var_169_58 = var_169_55 and "bench.hold_turn_pad" or "bench.hold_push_pad"
			else
				var_169_58 = "bench.hold_push_key"
			end
		end

		love.graphics.printf(require("i18n").t(var_169_58), 0, var_0_22 - 56, var_0_21, "center")
	end

	if not var_169_2 then
		local var_169_60, var_169_61, var_169_62, var_169_63 = var_0_68()

		var_0_0.setColor(var_0_0.INK_FILL, 0.95)
		love.graphics.rectangle("fill", var_169_60, var_169_61, var_169_62, var_169_63)
		math.randomseed(701)
		var_0_0.setInk(var_0_48 and 0.98 or 0.65)
		love.graphics.setLineWidth(var_0_48 and 2.6 or 2)
		var_0_1.sketchRect(var_169_60, var_169_61, var_169_62, var_169_63, 0.5, 2)
		love.graphics.setLineWidth(1.6)
		var_0_0.setInk(var_0_48 and 1 or 0.85)

		local var_169_64 = 4
		local var_169_65 = 13
		local var_169_66 = 5
		local var_169_67 = var_169_60 + var_169_62 / 2
		local var_169_68 = var_169_61 + var_169_63 / 2

		love.graphics.rectangle("fill", var_169_67 - var_169_66 / 2 - var_169_64, var_169_68 - var_169_65 / 2, var_169_64, var_169_65, 1.5, 1.5)
		love.graphics.rectangle("fill", var_169_67 + var_169_66 / 2, var_169_68 - var_169_65 / 2, var_169_64, var_169_65, 1.5, 1.5)
	end

	if var_169_1 and not require("sarduun").showing() and not var_169_2 then
		require("mussel").drawCloseUp(var_0_21, var_0_22, var_0_43 and var_0_43.id, var_0_31 == "popped" or var_0_31 == "opened")
	end

	require("shark").draw()
	var_0_77.draw()

	if not var_169_1 then
		var_0_4.drawOnly("lvlxp")
	end

	var_0_11.drawOverlay()
	require("john").drawOverlay(var_0_21, var_0_22, var_169_11)
	require("mrshrimp").drawOverlay(var_0_21, var_0_22, var_169_10, var_169_1)
	var_0_18.drawBars()
	require("doubleoffer").draw()
	require("rainbowedge").draw()
	require("frostedge").draw()

	if var_169_9 then
		love.graphics.pop()
	end

	love.graphics.pop()
	require("net").drawCursors()
	require("anglerscare").draw(var_0_21, var_0_22)
	require("idlepeek").draw(var_0_21, var_0_22)
	require("jumpscare").draw(var_0_21, var_0_22)
	require("dialog").draw()
end

function var_0_20.pause()
	var_0_6.playSfx(var_0_6.sounds.btnClick, true)
	var_0_9.switch("ingamemenu")
end

function var_0_20.putBack()
	if not var_0_32 or var_0_31 ~= "idle" and var_0_31 ~= "popped" and var_0_31 ~= "opened" then
		return false
	end

	if var_0_31 ~= "opened" or not var_0_15.fastForward() then
		var_0_106()
	end

	return true
end

local function var_0_150(arg_172_0, arg_172_1)
	local var_172_0, var_172_1, var_172_2, var_172_3 = var_0_68()

	if var_0_97(arg_172_0, arg_172_1, var_172_0, var_172_1, var_172_2, var_172_3) then
		var_0_20.pause()

		return true
	end
end

local function var_0_151(arg_173_0, arg_173_1)
	if var_0_31 == "empty" then
		local var_173_0 = var_0_14.hit(arg_173_0, arg_173_1)

		if var_173_0 then
			var_0_6.playSfx(var_0_6.sounds.btnClick, true)
			var_0_9.switch(var_173_0.scene, {
				back = "game"
			})

			return true
		end
	end
end

local function var_0_152(arg_174_0, arg_174_1)
	if var_0_101() then
		local var_174_0, var_174_1 = var_0_98(arg_174_0, arg_174_1)

		if var_174_1 then
			if require("coop").helpCrank(var_174_1) then
				return true
			end

			var_0_20.grabQueueTin(var_174_1, arg_174_0, arg_174_1)

			return true
		end
	end
end

local function var_0_153(arg_175_0, arg_175_1)
	if var_0_31 == "empty" and var_0_7.shopUnlocked() then
		if require("tinshop").scrollbarClick(arg_175_0, arg_175_1) then
			return true
		end

		if require("tinshop").qtyClick(arg_175_0, arg_175_1) then
			return true
		end

		if require("tinshop").armClick(arg_175_0, arg_175_1) then
			return true
		end

		if require("tinshop").unlockClick(arg_175_0, arg_175_1) then
			return true
		end

		local var_175_0 = require("tinshop").hit(arg_175_0, arg_175_1)

		if var_175_0 then
			local var_175_1 = require("tinshop").caseAt(var_175_0)

			if var_175_1 then
				local var_175_2 = require("tinshop")
				local var_175_3 = var_175_2.qtyFor(var_175_1)
				local var_175_4 = var_0_100() and var_175_2.affordable(var_175_1)

				if var_175_4 then
					var_0_102(var_175_1)
					var_175_2.noteBought(var_175_1)

					if var_175_3 > 1 then
						var_0_58.bulkBuy = {
							t = 0.02,
							case = var_175_1,
							left = var_175_3 - 1
						}
					end
				else
					var_0_6.playSfx(var_0_6.sounds.tabFail, true)
				end

				var_175_2.flash(var_175_0, var_175_4)
			end

			return true
		end
	end
end

var_0_20.TAB_HIT = {
	FLASH_RAMP = 0.45,
	SPRING_K = 700,
	SNAP_POP = 0.38,
	POP_RAMP = 0.12,
	FLASH = 0.45,
	HOLD = 0.5,
	SPRING_D = 20,
	POP = 0.12
}

local function var_0_154()
	return var_0_77.turbo and var_0_77.TURBO.EVERY or 1 / require("upgrades").holdRate()
end

local function var_0_155(arg_177_0, arg_177_1, arg_177_2, arg_177_3, arg_177_4, arg_177_5)
	local var_177_0 = arg_177_3 == true
	local var_177_1 = 3
	local var_177_2 = love.math.random() < 0.5 and -1 or 1

	var_0_33.tabRotVel = (var_0_33.tabRotVel or 0) + var_177_2 * var_177_1 * (var_177_0 and 0.4 or arg_177_3 and 0.6 or 1)

	if var_177_0 then
		var_0_32.shake = math.max(var_0_32.shake, 1.5)
	else
		arg_177_1 = (3 - 2 / math.max(1, arg_177_1)) * (arg_177_3 and 0.45 or 1)
		var_0_32.shake = 2 + arg_177_1 * 1.5
		var_0_32.squashX = 1 + 0.05 * arg_177_1
		var_0_32.squashY = 1 - 0.05 * arg_177_1
		var_0_32.squashVX, var_0_32.squashVY = 0, 0

		if not arg_177_4 then
			arg_177_4, arg_177_5 = var_0_3.gripWorldPos(var_0_32, var_0_33)
		end

		local var_177_3 = var_0_32.x - arg_177_4
		local var_177_4 = var_0_32.y - arg_177_5
		local var_177_5 = math.sqrt(var_177_3 * var_177_3 + var_177_4 * var_177_4)

		if var_177_5 > 0.001 then
			var_177_3, var_177_4 = var_177_3 / var_177_5, var_177_4 / var_177_5
		else
			var_177_3, var_177_4 = 1, 0
		end

		local var_177_6 = 5 + arg_177_1 * 2.5

		var_0_32.punchX = (var_0_32.punchX or 0) * 0.4 + var_177_3 * var_177_6
		var_0_32.punchY = (var_0_32.punchY or 0) * 0.4 + var_177_4 * var_177_6
		var_0_32.punchVX, var_0_32.punchVY = 0, 0
		var_0_32.kickV = (var_0_32.kickV or 0) - var_177_2 * (0.6 + arg_177_1 * 0.3)

		require("lidfoil").hit(var_0_32, arg_177_3 == "hold" and var_0_154() or nil)
	end

	local var_177_7 = var_0_33.clicksToPrime or var_0_8.clicksFor(var_0_43, var_0_30)
	local var_177_8 = var_0_33.primeProgress or 0

	var_0_33.primeProgress = var_177_8 + arg_177_0

	if arg_177_2 and not var_177_0 then
		var_0_33.critBands = var_0_33.critBands or {}

		table.insert(var_0_33.critBands, {
			hi = var_0_0.clamp(1 - var_177_8 / var_177_7, 0, 1),
			lo = var_0_0.clamp(1 - var_0_33.primeProgress / var_177_7, 0, 1)
		})
	end

	var_0_33.barPop = math.min(1.6, (var_0_33.barPop or 0) + 0.7 + (arg_177_0 - 1) * 0.3)

	if not var_177_0 then
		require("sealbar").spawnDamage(arg_177_0, arg_177_2)
	end

	local var_177_9 = var_0_0.clamp((var_0_33.primeProgress or 0) / var_177_7, 0, 1)
	local var_177_10 = var_0_43 and var_0_43.clickSound and var_0_6.sounds[var_0_43.clickSound] or var_0_6.sounds.dragClick

	var_0_6.playVoice(var_177_10, var_0_0.lerp(0.9, 1.2, var_177_9) * (0.96 + love.math.random() * 0.08) * (var_177_0 and 0.6 or 1), var_177_0 and 0.55 or arg_177_3 and 0.75 or nil)

	local var_177_11 = var_177_7 <= var_0_33.primeProgress

	if not var_177_0 then
		local var_177_12 = var_0_20.TAB_HIT
		local var_177_13 = arg_177_3 and var_177_12.HOLD or 1

		var_0_33.tabFlash = math.max(var_0_33.tabFlash or 0, (var_177_12.FLASH + var_177_12.FLASH_RAMP * var_177_9) * var_177_13)
		var_0_33.tabPop = math.max(var_0_33.tabPop or 0, var_177_11 and var_177_12.SNAP_POP or (var_177_12.POP + var_177_12.POP_RAMP * var_177_9) * var_177_13)
		var_0_33.tabPopV = 0
	end

	if var_177_11 and not var_0_33.primed then
		var_0_33.primed = true

		var_0_6.playSfx(var_0_6.sounds.canOpen, true)

		var_0_33.lidFlash = 1
		var_0_33.lidSweep = -0.4
	end

	return var_177_11
end

var_0_20.applyWhack = var_0_155

function var_0_20.tapStrength()
	return require("upgrades").tapStrength() * (var_0_77.turbo and var_0_77.TURBO.STRENGTH or 1)
end

function var_0_20.critTap(arg_179_0)
	local var_179_0 = require("upgrades")
	local var_179_1 = var_179_0.critChance()

	if var_179_1 > 0 and var_179_1 > love.math.random() then
		return arg_179_0 * var_179_0.critMult(), true
	end

	return arg_179_0, false
end

function var_0_20.whackGrip(arg_180_0, arg_180_1, arg_180_2, arg_180_3)
	if require("coop").assistSend() then
		var_0_155(arg_180_0, arg_180_0, false, arg_180_1, arg_180_2, arg_180_3)

		return
	end

	local var_180_0
	local var_180_1

	arg_180_0, var_180_1 = var_0_20.critTap(arg_180_0)

	local var_180_2 = var_0_155(arg_180_0, arg_180_0, var_180_1, arg_180_1, arg_180_2, arg_180_3)

	require("coop").onWhack(arg_180_0, var_180_1)

	if var_180_2 then
		var_0_20.snapFx(var_0_3.gripWorldPos(var_0_32, var_0_33))
	end
end

local function var_0_156(arg_181_0, arg_181_1)
	local var_181_0 = var_0_32 and var_0_32.openType == "twist"
	local var_181_1 = require("barnacles")

	if var_0_31 == "idle" and var_0_32 and var_0_33 and var_181_1.blocking(var_0_33) then
		local var_181_2 = var_181_1.at(var_0_32, var_0_33, arg_181_0, arg_181_1)

		if var_181_2 then
			var_0_61()

			local var_181_3 = var_181_1.hit(var_0_32, var_0_33, var_181_2)

			var_0_32.shake = math.max(var_0_32.shake, var_181_3 == "hit" and 2 or 4)

			return true
		end

		if var_0_3.isOverBody(var_0_32, arg_181_0, arg_181_1) or var_0_3.isOverTab(var_0_32, arg_181_0, arg_181_1, var_0_33.peel) then
			var_181_1.nudge(var_0_32, var_0_33, arg_181_0, arg_181_1)
			var_0_6.playSfx(var_0_6.sounds.tabFail, true)

			return true
		end

		return false
	end

	local var_181_4 = false

	if var_0_31 == "idle" and var_0_32 and var_0_33 then
		var_181_4 = var_0_3.isOverGrip(var_0_32, arg_181_0, arg_181_1, var_0_33)
	end

	if var_181_4 then
		if not var_0_33.primed then
			local var_181_5 = var_0_20.tapStrength()

			var_0_61()
			var_0_20.whackGrip(var_181_5, false, arg_181_0, arg_181_1)

			return true
		end

		var_0_31 = "dragging"
		var_0_33.dragStartMouseY = arg_181_1
		var_0_33.prevMouseX = arg_181_0

		if var_181_0 then
			var_0_33.prevAngle = math.atan2(arg_181_1 - var_0_32.y, arg_181_0 - var_0_32.x)
			var_0_33.cursorTotalAngle = var_0_33.twist or 0
		else
			love.mouse.setRelativeMode(true)
			require("input").consumeMouseDelta()
		end

		local var_181_6 = var_0_6.sounds.dragTick

		var_181_6:setVolume(0.5 * (require("prefs").get("sfxVolume") or 1))
		var_181_6:play()

		var_0_33.lastTickPeel = var_0_33.peel
		var_0_33.lastTickTwist = var_0_33.twist

		return true
	end
end

local function var_0_157()
	var_0_20.holdFistUntil = love.timer.getTime() + var_0_154() * 0.5
end

function var_0_20.holdTick(arg_183_0)
	if not var_0_20.holdTap then
		return
	end

	local var_183_0 = require("input").mode() == "focus"

	if not var_183_0 and not love.mouse.isDown(1) or var_0_31 ~= "idle" or not var_0_32 or not var_0_33 or var_0_33.primed or not var_0_77.turbo and not require("upgrades").hasHoldTap() or require("jumpscare").active() or require("mrshrimp").talking() or require("sarduun").showing() or require("john").holds() then
		var_0_20.holdTap = nil

		return
	end

	local var_183_1 = var_0_154()

	var_0_20.holdTap = var_0_20.holdTap + arg_183_0

	if var_183_1 > var_0_20.holdTap then
		return
	end

	var_0_20.holdTap = var_0_20.holdTap - var_183_1

	local var_183_2 = var_0_34.x
	local var_183_3 = var_0_34.y

	if var_183_0 then
		var_183_2, var_183_3 = var_0_20.holdX, var_0_20.holdY
	end

	local var_183_4 = require("barnacles")

	if var_183_4.blocking(var_0_33) then
		local var_183_5 = var_183_4.at(var_0_32, var_0_33, var_183_2, var_183_3)

		if var_183_5 then
			local var_183_6 = var_183_4.hit(var_0_32, var_0_33, var_183_5)

			var_0_32.shake = math.max(var_0_32.shake, var_183_6 == "hit" and 1.5 or 3)

			var_0_157()
		end

		return
	end

	if not var_0_3.isOverGrip(var_0_32, var_183_2, var_183_3, var_0_33) then
		return
	end

	var_0_157()
	var_0_20.whackGrip(var_0_20.tapStrength(), "hold", var_183_2, var_183_3)
end

local function var_0_158(arg_184_0, arg_184_1)
	if var_0_31 == "opened" then
		var_0_15.fastForward()

		local var_184_0, var_184_1 = var_0_114.toWorld(arg_184_0, arg_184_1)

		for iter_184_0 = #var_0_35, 1, -1 do
			local var_184_2 = var_0_35[iter_184_0]

			if var_184_2.mode == "atSlot" and not var_184_2.isEmpty and not var_184_2.dropping and var_0_114.isOver(var_184_2, var_184_0, var_184_1) then
				if require("pointer").isSynthetic() then
					if var_184_2.isPickle then
						return var_0_20.eatPickle(var_184_2)
					end

					if not var_184_2.flipping then
						var_0_113(var_184_2)

						return true
					end
				else
					var_0_114.grab(var_184_2, arg_184_0, arg_184_1)

					return true
				end
			end
		end

		local var_184_3 = var_0_35[1]

		if var_184_3 and var_184_3.isEmpty and not var_184_3.isSarduun and var_0_99() and var_0_32 and not var_0_47 and var_0_3.isOverBody(var_0_32, arg_184_0, arg_184_1) and not require("pointer").isSynthetic() then
			local var_184_4, var_184_5 = var_0_114.toWorld(arg_184_0, arg_184_1)

			var_0_47 = var_0_20.yankBody(var_184_4 - var_0_32.x, var_184_5 - var_0_32.y, var_184_4, var_184_5)
			var_0_47.spinV, var_0_47.vx, var_0_47.vy = 0, 0, 0
			var_0_47.grabSX, var_0_47.grabSY, var_0_47.grabT = arg_184_0, arg_184_1, 0

			var_0_61()
			var_0_20.clunk(1.05, true)

			return true
		end
	end
end

local function var_0_159(arg_185_0, arg_185_1)
	if var_0_32 and var_0_31 ~= "empty" and not var_0_3.isOverBody(var_0_32, arg_185_0, arg_185_1) and not require("pointer").isSynthetic() then
		if var_0_31 == "opened" and var_0_15.fastForward() then
			return
		end

		local var_185_0 = var_0_58
		local var_185_1 = var_185_0.oddsX and arg_185_0 >= var_185_0.oddsX and arg_185_0 <= var_185_0.oddsX + var_185_0.oddsW and arg_185_1 >= var_185_0.oddsY and arg_185_1 <= var_185_0.oddsY + var_185_0.oddsH or var_185_0.lvlX and arg_185_0 >= var_185_0.lvlX and arg_185_0 <= var_185_0.lvlX + var_185_0.lvlW and arg_185_1 >= var_185_0.lvlY and arg_185_1 <= var_185_0.lvlY + var_185_0.lvlH
		local var_185_2 = var_185_0.modsX and arg_185_0 >= var_185_0.modsX and arg_185_0 <= var_185_0.modsX + var_185_0.modsW and arg_185_1 >= var_185_0.modsY and arg_185_1 <= var_185_0.modsY + var_185_0.modsH
		local var_185_3 = var_0_35[1]

		if var_0_31 == "opened" and var_185_3 and var_185_3.isEmpty and var_0_99() then
			if not var_185_1 and not var_185_2 and not var_185_3.isSarduun then
				var_0_20.tossEmpty()
			end

			return true
		end

		local var_185_4

		for iter_185_0 = #var_0_45, 1, -1 do
			if var_0_3.isOverBody(var_0_45[iter_185_0], arg_185_0, arg_185_1) then
				var_185_4 = var_0_45[iter_185_0]

				break
			end
		end

		if var_185_4 then
			var_0_106()
			var_0_20.grabQueueTin(var_185_4, arg_185_0, arg_185_1)

			return true
		elseif not var_185_1 and not var_185_2 then
			var_0_106()

			return true
		end
	end
end

function var_0_19.mousepressed(arg_186_0, arg_186_1, arg_186_2)
	if require("dialog").mousepressed(arg_186_0, arg_186_1, arg_186_2) then
		return
	end

	if arg_186_2 ~= 1 then
		return
	end

	if require("jumpscare").active() then
		return
	end

	if var_0_20.heldFish and var_0_20.heldFish.stuck then
		var_0_20.heldFish.stuck = nil

		return
	end

	var_0_141()

	if var_0_77.click(arg_186_0, arg_186_1) then
		return
	end

	if require("john").press(arg_186_0, arg_186_1) then
		return
	end

	if not require("john").showing() and var_0_150(arg_186_0, arg_186_1) then
		return
	end

	if require("shark").press(arg_186_0, arg_186_1) then
		return
	end

	if not var_0_20.overOpenFish(arg_186_0, arg_186_1) and require("caseodds").badgePress(arg_186_0, arg_186_1) then
		return
	end

	if require("hangdeco").ballPress(arg_186_0, arg_186_1) then
		return
	end

	if require("mussel").press(arg_186_0, arg_186_1) then
		return
	end

	if var_0_20.pressFrame(arg_186_0, arg_186_1) then
		return
	end

	if var_0_31 == "empty" and require("tierboard").press(arg_186_0, arg_186_1) then
		return
	end

	if var_0_31 == "empty" or require("mrshrimp").talking() then
		local var_186_0 = require("mrshrimp")
		local var_186_1 = var_186_0.hover(arg_186_0, arg_186_1, var_0_22)

		if var_186_0.press(arg_186_0, arg_186_1, var_0_22) then
			if var_186_1 then
				var_0_61()
			end

			return
		end
	end

	if var_0_151(arg_186_0, arg_186_1) then
		return
	end

	if require("sarduun").showing() then
		require("sarduun").press(arg_186_0, arg_186_1)

		return
	end

	if var_0_31 == "empty" and var_0_16.press(arg_186_0, arg_186_1) then
		return
	end

	if var_0_101() and var_0_20.pressPrinter(arg_186_0, arg_186_1) then
		return
	end

	if var_0_152(arg_186_0, arg_186_1) then
		return
	end

	if var_0_153(arg_186_0, arg_186_1) then
		return
	end

	if var_0_156(arg_186_0, arg_186_1) then
		if var_0_31 == "idle" and var_0_33 and not var_0_33.primed and (var_0_77.turbo or require("upgrades").hasHoldTap()) then
			var_0_20.holdTap, var_0_20.holdX, var_0_20.holdY = 0, arg_186_0, arg_186_1

			var_0_157()
		end

		return
	end

	if var_0_158(arg_186_0, arg_186_1) then
		return
	end

	if var_0_159(arg_186_0, arg_186_1) then
		return
	end
end

function var_0_19.wheelmoved(arg_187_0, arg_187_1)
	if not var_0_7.shopUnlocked() or require("dialog").isOpen() then
		return
	end

	local var_187_0, var_187_1 = require("viewport").mouse()

	require("tinshop").wheelmoved(arg_187_1, var_187_0, var_187_1)
end

function var_0_20.homeCans(arg_188_0, arg_188_1)
	for iter_188_0, iter_188_1 in ipairs(arg_188_0 or {}) do
		if iter_188_1 and var_0_17.sendHome(iter_188_1, var_0_21) and arg_188_1 then
			iter_188_1.x, iter_188_1.y, iter_188_1.homeX, iter_188_1.homeY = iter_188_1.homeX, iter_188_1.homeY
			iter_188_1.targetX, iter_188_1.targetY = iter_188_1.x, iter_188_1.y
		end
	end
end

function var_0_20.openerVerdict(arg_189_0)
	local var_189_0 = arg_189_0 and arg_189_0.key

	if var_189_0 and (var_189_0.released or var_189_0.primed or (var_189_0.peel or 0) > 0) then
		return "no"
	end

	if arg_189_0.case and arg_189_0.case.noMachines then
		return "no"
	end

	if var_0_20.crustRefused(var_189_0) then
		return "crust"
	end

	return nil
end

function var_0_20.feedOpener(arg_190_0)
	local var_190_0 = require("opener")
	local var_190_1 = {}
	local var_190_2 = {}

	for iter_190_0, iter_190_1 in ipairs(arg_190_0) do
		iter_190_1.riding = nil

		local var_190_3 = var_0_20.openerVerdict(iter_190_1)

		if var_190_3 == "crust" then
			var_190_1[#var_190_1 + 1] = iter_190_1
		elseif var_190_3 or not var_190_0.feed(iter_190_1) then
			var_190_2[#var_190_2 + 1] = iter_190_1
		else
			var_0_20.scrapeIn(iter_190_1)
			var_0_19.coopRemoveEntry(iter_190_1)
			require("coop").onRemoved(iter_190_1)
		end
	end

	if var_190_1[1] then
		var_0_20.refuseCrusted(var_190_1)
	end

	if var_190_2[1] then
		var_0_20.refuseCans(var_190_2)
	end

	require("save").markDirty()
end

function var_0_20.printerVerdict(arg_191_0)
	if require("printer").busy() then
		return "no"
	end

	if not arg_191_0 then
		return "no"
	end

	local var_191_0 = arg_191_0.key

	if var_191_0 and (var_191_0.released or var_191_0.primed or (var_191_0.peel or 0) > 0) then
		return "no"
	end

	local var_191_1 = arg_191_0.case

	if not var_191_1 or var_191_1.noMachines or var_191_1.sarduun or var_191_1.upgradeScaled or var_191_1.voucherCost then
		return "no"
	end

	return nil
end

function var_0_20.printCopyOf(arg_192_0)
	local var_192_0 = var_0_20.restingEntry(arg_192_0.case, arg_192_0.x or 0, arg_192_0.y or 0, 0, var_0_25, var_0_24, love.math.random(1, 999999), var_0_20.newKey())

	var_0_17.applyTinEntryDefaults(var_192_0, arg_192_0.case)

	var_192_0.premium = nil
	var_192_0.printed = true

	if require("upgrades").hasPerfectCopy() then
		var_192_0.premium = arg_192_0.premium or nil
		var_192_0.crustCopy = require("barnacles").left(arg_192_0.key)

		if not var_192_0.crustCopy then
			var_192_0.key.scraped = true
		end
	end

	return var_192_0
end

function var_0_20.feedPrinter(arg_193_0)
	local var_193_0 = require("printer")

	if var_0_20.printerVerdict(arg_193_0) then
		var_0_6.playSfx(var_0_6.sounds.tabFail, true)
		var_193_0.reject()
		var_0_20.knockBack({
			arg_193_0
		}, var_193_0.mouth())

		return
	end

	arg_193_0.riding = nil

	var_0_19.coopRemoveEntry(arg_193_0)
	var_193_0.feed(arg_193_0, var_0_20.printCopyOf(arg_193_0))
	require("save").markDirty()
end

function var_0_20.printerDropOut(arg_194_0, arg_194_1, arg_194_2, arg_194_3, arg_194_4, arg_194_5, arg_194_6)
	arg_194_3, arg_194_4 = var_0_17.clampX(arg_194_3, var_0_21), var_0_17.clampY(arg_194_4)
	arg_194_0.x, arg_194_0.y = arg_194_1, arg_194_2
	arg_194_0.vx, arg_194_0.vy = var_0_17.tossToward(arg_194_1, arg_194_2, arg_194_3, arg_194_4)
	arg_194_0.vrot = var_0_0.rand(-arg_194_5, arg_194_5)
	arg_194_0.targetX, arg_194_0.targetY = arg_194_3, arg_194_4
	arg_194_0.restRotation = nil
	arg_194_0.homeX, arg_194_0.homeY = nil
	arg_194_0.dragging, arg_194_0.held = false, false
	arg_194_0.dragTilt, arg_194_0.dragTiltTarget = 0, 0
	arg_194_0.squashX, arg_194_0.squashY = 1 + arg_194_6, 1 - arg_194_6
	arg_194_0.zStamp = love.timer.getTime()

	table.insert(var_0_45, arg_194_0)
	require("coop").onCanAdded(arg_194_0)
	require("save").markDirty()
end

function var_0_20.printerTick(arg_195_0, arg_195_1, arg_195_2)
	if not require("upgrades").hasPrinter() then
		return
	end

	local var_195_0 = require("printer")

	var_195_0.update(arg_195_0, arg_195_1, arg_195_2, var_0_100())

	local var_195_1, var_195_2, var_195_3 = var_195_0.takeFinished()

	if var_195_1 then
		require("barnacles").roll(var_195_1, var_195_1.crustCopy)

		var_195_1.crustCopy = nil

		local var_195_4 = 0

		for iter_195_0, iter_195_1 in ipairs(var_0_45) do
			if iter_195_1.printed and not iter_195_1.dragging and math.abs((iter_195_1.targetX or iter_195_1.x) - var_195_2) < 30 and math.abs((iter_195_1.targetY or iter_195_1.y) - (var_195_3 + 50)) < 60 then
				var_195_4 = var_195_4 + 1
			end
		end

		local var_195_5 = var_195_4 % 2 == 0 and 1 or -1

		var_0_20.printerDropOut(var_195_1, var_195_2, var_195_3, var_195_2 + var_195_5 * var_0_0.rand(4, 9), var_195_3 + 50 + math.min(var_195_4, 8) * 5, 0, 0.06)

		var_195_1.vrot = var_195_5 * var_0_0.rand(0.9, 1.6)

		var_0_6.playSfx(var_0_6.sounds.tinSeat, true)

		local var_195_6 = var_195_0.model()

		if var_195_6 then
			var_195_0.next(var_0_20.printCopyOf(var_195_6))
		end
	end
end

function var_0_20.overPrinterCan(arg_196_0, arg_196_1)
	return var_0_101() and require("upgrades").hasPrinter() and require("printer").modelAt(arg_196_0, arg_196_1)
end

function var_0_20.pressPrinter(arg_197_0, arg_197_1)
	if not require("upgrades").hasPrinter() then
		return false
	end

	local var_197_0 = require("printer")

	if not var_197_0.modelAt(arg_197_0, arg_197_1) then
		return false
	end

	local var_197_1, var_197_2, var_197_3 = var_197_0.eject()

	if not var_197_1 then
		return false
	end

	var_197_1.x, var_197_1.y, var_197_1.vx, var_197_1.vy, var_197_1.vrot = var_197_2, var_197_3, 0, 0, 0
	var_197_1.targetX, var_197_1.targetY = var_197_2, var_197_3
	var_197_1.restRotation, var_197_1.homeX, var_197_1.homeY = nil
	var_197_1.squashX, var_197_1.squashY = 1, 1
	var_197_1.zStamp = love.timer.getTime()
	var_197_1.fromPrinter = true

	table.insert(var_0_45, var_197_1)
	require("coop").onCanAdded(var_197_1)
	require("save").markDirty()
	var_0_20.grabQueueTin(var_197_1, arg_197_0, arg_197_1)

	return true
end

function var_0_20.printerClickOut(arg_198_0)
	local var_198_0, var_198_1 = require("printer").landingSpot()

	for iter_198_0, iter_198_1 in ipairs(var_0_45) do
		if iter_198_1 == arg_198_0 then
			table.remove(var_0_45, iter_198_0)

			break
		end
	end

	var_0_20.printerDropOut(arg_198_0, arg_198_0.x, arg_198_0.y, var_198_0, var_198_1, 1.5, 0)
	var_0_6.playSfx(var_0_6.sounds.tinSeat, true)
end

function var_0_20.dropMagnet()
	local var_199_0 = var_0_16.tool
	local var_199_1 = var_0_16.riders

	var_0_16.drop(var_0_21)

	if var_199_0 and var_199_1[1] and require("upgrades").hasOpener() and require("opener").dropPoint(var_199_0.x, var_199_0.y, var_0_34.x, var_0_34.y) then
		var_0_16.riders = {}

		var_0_20.feedOpener(var_199_1)

		return
	end

	var_0_16.release(true)
	var_0_20.homeCans(var_199_1)
end

function var_0_19.mousereleased(arg_200_0, arg_200_1, arg_200_2)
	if require("dialog").mousereleased(arg_200_0, arg_200_1, arg_200_2) then
		return
	end

	if arg_200_2 ~= 1 then
		return
	end

	var_0_20.holdTap = nil

	if require("caseodds").badgeRelease() then
		return
	end

	if require("hangdeco").ballRelease() then
		return
	end

	if require("mussel").release() then
		return
	end

	if require("fishframe").release() then
		return
	end

	if require("sarduun").release(var_0_117(var_0_34.x, var_0_34.y)) then
		var_0_61()

		return
	end

	if var_0_20.heldFish then
		var_0_114.release()

		return
	end

	if var_0_16.held() then
		var_0_20.dropMagnet()

		return
	end

	if var_0_51 then
		local var_200_0 = var_0_51
		local var_200_1 = var_0_56
		local var_200_2 = var_0_45[var_200_0]

		if var_200_2 then
			var_200_2.dragging = false
			var_200_2.held = false
			var_200_2.dragTiltTarget = 0

			if var_200_1 then
				var_200_2.zStamp = love.timer.getTime()
			end
		end

		var_0_51 = nil
		var_0_56 = false

		local var_200_3 = var_200_2 and var_200_2.fromPrinter

		if var_200_2 then
			var_200_2.fromPrinter = nil
		end

		if var_200_3 and not var_200_1 then
			var_0_20.printerClickOut(var_200_2)

			return
		end

		if not var_200_1 and var_200_2 and var_0_101() then
			var_0_16.release(false)
			var_0_6.playSfx(var_0_6.sounds.tinSeat, true)
			var_0_104(var_200_0)
		elseif var_200_1 then
			if var_200_2 and require("upgrades").hasOpener() and require("opener").dropPoint(var_200_2.x, var_200_2.y, arg_200_0, arg_200_1) then
				var_0_20.feedOpener({
					var_200_2
				})

				return
			end

			if var_200_2 and require("upgrades").hasPrinter() and require("printer").dropPoint(var_200_2.x, var_200_2.y, arg_200_0, arg_200_1) then
				local var_200_4 = var_0_16.riders

				var_0_16.release(true)
				var_0_20.homeCans(var_200_4)
				var_0_20.feedPrinter(var_200_2)

				return
			end

			local var_200_5 = var_0_16.riders

			var_0_16.release(true)
			var_0_20.homeCans({
				var_200_2
			})
			var_0_20.homeCans(var_200_5)
			var_0_20.clunk(0.8)

			var_0_58.queue = var_200_0
		end

		return
	end

	if var_0_31 == "dragging" then
		var_0_31 = "idle"

		if var_0_33 then
			var_0_33.tabYOffset = 0
			var_0_33.prevAngle = nil
		end

		var_0_6.sounds.dragTick:stop()
	end
end

function var_0_19.gamepadpressed(arg_201_0, arg_201_1)
	if require("dialog").gamepadpressed(arg_201_0, arg_201_1) then
		return true
	end

	return require("benchpad").gamepadpressed(arg_201_1)
end

function var_0_19.gamepadaxis(arg_202_0, arg_202_1, arg_202_2)
	require("dialog").gamepadaxis(arg_202_0, arg_202_1, arg_202_2)
end

function var_0_19.keypressed(arg_203_0)
	if require("dialog").keypressed(arg_203_0) then
		return
	end

	if require("jumpscare").active() and arg_203_0 ~= "escape" then
		return
	end

	if require("sarduun").showing() and arg_203_0 ~= "escape" then
		require("sarduun").keypressed(arg_203_0)

		return
	end

	if var_0_77.enabled and (arg_203_0 == "`" or arg_203_0 == "f1") then
		var_0_77.toggle()

		return
	end

	if var_0_77.enabled and arg_203_0 == "f7" then
		require("jumpscare").start()

		return
	end

	if var_0_77.enabled and arg_203_0 == "f8" then
		var_0_77.toggleTurbo()

		return
	end

	if require("john").keypressed(arg_203_0) then
		return
	end

	if arg_203_0 == "escape" then
		var_0_9.switch("ingamemenu")

		return
	end

	if arg_203_0 == "p" then
		require("anglerscare").summon(var_0_20.nudge)

		return
	end

	if (arg_203_0 == "return" or arg_203_0 == "kpenter" or arg_203_0 == "space") and require("mrshrimp").advance() then
		return
	end

	if (arg_203_0 == "up" or arg_203_0 == "down") and require("mrshrimp").moveChoice(arg_203_0 == "up" and -1 or 1) then
		return
	end

	if arg_203_0 == "backspace" then
		var_0_20.putBack()

		return
	end

	if (arg_203_0 == "return" or arg_203_0 == "space") and var_0_31 == "opened" and var_0_99() then
		local var_203_0 = var_0_35[1]

		if var_203_0 and var_203_0.isSarduun then
			return
		elseif var_203_0 and (var_203_0.dropping or var_203_0.mode == "framed") or var_0_47 and var_0_47.loose then
			var_0_141()
		elseif var_203_0 and var_203_0.isEmpty then
			var_0_20.tossEmpty()
		elseif var_203_0 and var_203_0.isPickle then
			var_0_20.eatPickle(var_203_0)
		elseif var_203_0 then
			var_0_114.fling(var_203_0, var_0_114.PAD_FLING * 0.25, var_0_114.PAD_FLING)
		end

		return
	end

	if arg_203_0 == "tab" then
		require("input").notifyFocus()

		if var_0_31 == "empty" then
			require("benchpad").toggle()
		end

		return
	end

	require("chevron").keypressed(arg_203_0)
end

function var_0_19.coopQueue()
	return var_0_45 or {}
end

function var_0_19.coopGpLeft()
	return var_0_75()
end

function var_0_19.coopRowFromEntry(arg_206_0)
	return require("benchsave").entryRow(arg_206_0, var_0_75())
end

function var_0_19.coopDraggedEntry()
	return var_0_51 and var_0_45 and var_0_45[var_0_51] or nil
end

function var_0_19.coopRemoveEntry(arg_208_0)
	if not var_0_45 then
		return false
	end

	for iter_208_0, iter_208_1 in ipairs(var_0_45) do
		if iter_208_1 == arg_208_0 then
			table.remove(var_0_45, iter_208_0)

			if var_0_51 == iter_208_0 then
				var_0_51 = nil
			elseif var_0_51 and iter_208_0 < var_0_51 then
				var_0_51 = var_0_51 - 1
			end

			return true
		end
	end

	return false
end

function var_0_19.coopHasActive()
	return var_0_32 ~= nil and var_0_43 ~= nil and var_0_43.id ~= nil and var_0_31 ~= "empty"
end

function var_0_19.coopActiveInfo()
	if not var_0_19.coopHasActive() then
		return nil
	end

	return {
		caseId = var_0_43.id,
		x = (var_0_32.startX or var_0_32.x or 0) - var_0_75(),
		y = var_0_32.startY or var_0_32.y or 0,
		rot = var_0_32.startRotation or 0,
		premium = var_0_62.premium and true or nil
	}
end

function var_0_19.coopActivePeel()
	if not var_0_33 or var_0_31 == "empty" then
		return nil
	end

	if var_0_31 == "popped" or var_0_31 == "opened" then
		return 1
	end

	local var_211_0 = var_0_0.clamp(var_0_33.primeProgress or 0, 0, 1)
	local var_211_1 = var_0_0.clamp(var_0_33.peel or 0, 0, 1)

	return var_211_0 * 0.5 + var_211_1 * 0.5
end

function var_0_19.coopForceDeselect()
	if var_0_31 ~= "empty" and var_0_32 then
		var_0_106()
	end
end

function var_0_19.coopHelpCrank()
	if not var_0_32 or not var_0_33 or var_0_33.primed then
		return false
	end

	if var_0_31 ~= "growing" and var_0_31 ~= "idle" then
		return false
	end

	local var_213_0 = require("upgrades").tapStrength()

	var_0_155(var_213_0, var_213_0, false)

	return var_213_0
end

function var_0_19.coopActivateEntry(arg_214_0)
	for iter_214_0, iter_214_1 in ipairs(var_0_45) do
		if iter_214_1 == arg_214_0 then
			var_0_104(iter_214_0)

			return true
		end
	end

	return false
end

function var_0_19.coopCrankState()
	if not var_0_33 then
		return nil
	end

	return var_0_33.primeProgress or 0, var_0_33.primed == true, var_0_33.peel or 0, var_0_31
end

function var_0_19.coopAssistProgress(arg_216_0, arg_216_1, arg_216_2)
	if not var_0_33 then
		return
	end

	if arg_216_0 and arg_216_0 > (var_0_33.primeProgress or 0) then
		var_0_33.primeProgress = arg_216_0
	end

	if arg_216_1 and not var_0_33.primed then
		var_0_33.primed = true

		var_0_6.playSfx(var_0_6.sounds.canOpen, true)
	end

	if arg_216_2 and var_0_31 ~= "dragging" and arg_216_2 > (var_0_33.peel or 0) then
		var_0_33.peel = math.min(arg_216_2, 0.98)
	end
end

function var_0_19.coopAssistHitFx(arg_217_0, arg_217_1)
	if not var_0_32 or not var_0_33 then
		return
	end

	var_0_32.shake = math.max(var_0_32.shake or 0, 8)

	require("sealbar").spawnDamage(arg_217_0, arg_217_1)
end

function var_0_19.coopPeelAdd(arg_218_0)
	if not var_0_33 or not var_0_33.primed then
		return
	end

	if var_0_31 ~= "idle" and var_0_31 ~= "dragging" then
		return
	end

	var_0_33.peel = math.min(1, (var_0_33.peel or 0) + var_0_0.clamp(arg_218_0 or 0, 0, 0.2))

	if var_0_33.peel > 0.95 and var_0_31 ~= "popped" and var_0_31 ~= "opened" then
		var_0_112()
	end
end

function var_0_19.coopAssistDrop()
	if var_0_31 ~= "empty" and var_0_32 then
		var_0_105()
	end
end

function var_0_19.coopBankFx(arg_220_0, arg_220_1, arg_220_2)
	var_0_135(arg_220_0, arg_220_1)

	if arg_220_2 and arg_220_2 > 0 then
		var_0_136(arg_220_0, arg_220_1, arg_220_2)
		var_0_20.pushFloater(arg_220_0, arg_220_1 - 22, "+" .. var_0_0.money(arg_220_2) .. "¢", var_0_0.GOOD, nil, 1.4)
	end
end

return var_0_19
