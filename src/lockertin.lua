local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("viewport")
local var_0_3 = require("input")
local var_0_4 = require("tin")
local var_0_5 = require("sealbar")
local var_0_6 = require("i18n").t
local var_0_7 = {}
local var_0_8 = 10
local var_0_9 = 0.016666666666666666
local var_0_10 = 0.95
local var_0_11 = 60
local var_0_12 = 640
local var_0_13 = 0.04
local var_0_14 = 0.12
local var_0_15 = 3.5
local var_0_16 = 30
local var_0_17 = {
	FLASH_RAMP = 0.45,
	SNAP_POP = 0.38,
	POP_RAMP = 0.12,
	FLASH = 0.45,
	POP = 0.12
}
local var_0_18 = love.math.newRandomGenerator(os.time())

local function var_0_19(arg_1_0, arg_1_1)
	return arg_1_0 + var_0_18:random() * (arg_1_1 - arg_1_0)
end

function var_0_7.new(arg_2_0, arg_2_1, arg_2_2, arg_2_3)
	local var_2_0 = {
		seed = 0,
		rotation = 0,
		x = arg_2_1,
		y = arg_2_2,
		w = var_0_4.BENCH_W,
		h = var_0_4.BENCH_H,
		scale = arg_2_3
	}

	require("felt").applyTinEntryDefaults(var_2_0, arg_2_0)

	var_2_0.case, var_2_0.size = arg_2_0, arg_2_3
	var_2_0.key = {
		tabRotVel = 0,
		tabRotation = 0,
		peel = 0,
		shinePrime = 0,
		twist = 0,
		primeProgress = 0,
		released = false,
		tabYOffset = 0,
		clicksToPrime = var_0_8
	}
	var_2_0.fx, var_2_0.acc, var_2_0.shakeX, var_2_0.shakeY, var_2_0.fistUntil = {}, 0, 0, 0, 0

	return var_2_0
end

function var_0_7.barTop(arg_3_0)
	return arg_3_0.y + arg_3_0.h * arg_3_0.size * 0.445 + var_0_16
end

function var_0_7.primed(arg_4_0)
	return arg_4_0.key.primed == true
end

function var_0_7.overGrip(arg_5_0, arg_5_1, arg_5_2)
	return not arg_5_0.key.released and var_0_4.isOverGrip(arg_5_0, arg_5_1, arg_5_2, arg_5_0.key)
end

function var_0_7.hover(arg_6_0, arg_6_1, arg_6_2)
	local var_6_0 = var_0_7.overGrip(arg_6_0, arg_6_1, arg_6_2)

	arg_6_0.key.onGrip = var_6_0 or arg_6_0.dragging

	return var_6_0
end

function var_0_7.overCan(arg_7_0, arg_7_1, arg_7_2)
	return var_0_7.overGrip(arg_7_0, arg_7_1, arg_7_2) or var_0_4.isOverBody(arg_7_0, arg_7_1, arg_7_2)
end

function var_0_7.fisted(arg_8_0)
	return love.timer.getTime() < arg_8_0.fistUntil
end

local function var_0_20(arg_9_0, arg_9_1, arg_9_2)
	arg_9_0.fx[#arg_9_0.fx + 1] = {
		gravity = 1500,
		text = "-1",
		maxLife = 0.6,
		life = 0.6,
		x = arg_9_1 + var_0_19(-6, 6),
		y = arg_9_2,
		vx = var_0_19(-70, 70),
		vy = var_0_19(-150, -90),
		rot = var_0_19(-0.25, 0.25),
		vrot = var_0_19(-2.4, 2.4)
	}
end

local function var_0_21(arg_10_0)
	local var_10_0, var_10_1 = var_0_4.gripWorldPos(arg_10_0, arg_10_0.key)

	for iter_10_0 = 1, var_0_18:random(2, 3) do
		local var_10_2 = var_0_19(0, math.pi * 2)
		local var_10_3 = var_0_19(18, 28)
		local var_10_4 = var_0_19(55, 95)

		arg_10_0.fx[#arg_10_0.fx + 1] = {
			life = 0.55,
			maxLife = 0.55,
			x = var_10_0 + math.cos(var_10_2) * var_10_3,
			y = var_10_1 + math.sin(var_10_2) * var_10_3,
			vx = math.cos(var_10_2) * var_10_4,
			vy = math.sin(var_10_2) * var_10_4,
			rot = var_0_19(-0.8, 0.8),
			vrot = var_0_19(-1.3, 1.3)
		}
	end
end

function var_0_7.tap(arg_11_0, arg_11_1, arg_11_2)
	local var_11_0 = arg_11_0.key
	local var_11_1 = var_0_18:random() < 0.5 and -1 or 1

	var_11_0.tabRotVel = var_11_0.tabRotVel + var_11_1 * 3
	arg_11_0.shake = 3.5
	arg_11_0.squashX, arg_11_0.squashY, arg_11_0.squashVX, arg_11_0.squashVY = 1.05, 0.95, 0, 0

	local var_11_2 = arg_11_0.x - arg_11_1
	local var_11_3 = arg_11_0.y - arg_11_2
	local var_11_4 = math.sqrt(var_11_2 * var_11_2 + var_11_3 * var_11_3)

	if var_11_4 > 0.001 then
		var_11_2, var_11_3 = var_11_2 / var_11_4, var_11_3 / var_11_4
	else
		var_11_2, var_11_3 = 1, 0
	end

	arg_11_0.punchX, arg_11_0.punchY = (arg_11_0.punchX or 0) * 0.4 + var_11_2 * 7.5, (arg_11_0.punchY or 0) * 0.4 + var_11_3 * 7.5
	arg_11_0.punchVX, arg_11_0.punchVY = 0, 0
	arg_11_0.kickV = (arg_11_0.kickV or 0) - var_11_1 * 0.9

	require("lidfoil").hit(arg_11_0)

	var_11_0.primeProgress = var_11_0.primeProgress + 1
	var_11_0.barPop = math.min(1.6, (var_11_0.barPop or 0) + 0.7)

	local var_11_5, var_11_6, var_11_7 = var_0_5.rectAt(arg_11_0.x, var_0_7.barTop(arg_11_0))

	var_0_20(arg_11_0, var_0_5.frontX(var_11_0, var_11_5, var_11_7), var_11_6)

	local var_11_8 = var_11_0.primeProgress / var_0_8
	local var_11_9 = arg_11_0.case.clickSound and var_0_1.sounds[arg_11_0.case.clickSound] or var_0_1.sounds.dragClick

	var_0_1.playVoice(var_11_9, var_0_0.lerp(0.9, 1.2, var_11_8) * (0.96 + var_0_18:random() * 0.08))

	local var_11_10 = var_11_0.primeProgress >= var_0_8

	var_11_0.tabFlash = math.max(var_11_0.tabFlash or 0, var_0_17.FLASH + var_0_17.FLASH_RAMP * var_11_8)
	var_11_0.tabPop = math.max(var_11_0.tabPop or 0, var_11_10 and var_0_17.SNAP_POP or var_0_17.POP + var_0_17.POP_RAMP * var_11_8)
	var_11_0.tabPopV = 0
	arg_11_0.fistUntil = love.timer.getTime() + var_0_14

	if var_11_10 and not var_11_0.primed then
		var_11_0.primed = true

		var_0_1.playSfx(var_0_1.sounds.canOpen, true)

		var_11_0.lidFlash, var_11_0.lidSweep = 1, -0.4

		var_0_21(arg_11_0)
	end

	return var_11_10
end

function var_0_7.grab(arg_12_0, arg_12_1)
	arg_12_0.dragging, arg_12_0.byMouse = true, arg_12_1

	if arg_12_1 then
		love.mouse.setRelativeMode(true)
		love.mouse.setVisible(false)
	end

	var_0_3.consumeMouseDelta()

	local var_12_0 = var_0_1.sounds.dragTick

	var_12_0:setVolume(0.5 * (require("prefs").get("sfxVolume") or 1))
	var_12_0:play()

	arg_12_0.key.lastTickPeel = arg_12_0.key.peel
end

function var_0_7.letGo(arg_13_0)
	if not arg_13_0.dragging then
		return
	end

	arg_13_0.dragging = false

	if arg_13_0.byMouse then
		love.mouse.setRelativeMode(false)
		love.mouse.setVisible(var_0_3.mode() == "mouse")
	end

	arg_13_0.key.tabYOffset = 0

	var_0_1.sounds.dragTick:stop()
end

local function var_0_22(arg_14_0)
	local var_14_0 = 0

	if var_0_3.padActive() and var_0_3.gamepad() then
		local var_14_1 = var_0_3.gamepad():getGamepadAxis("leftx") or 0

		if math.abs(var_14_1) > 0.25 then
			var_14_0 = var_14_1
		end
	elseif var_0_3.mode() == "focus" then
		local var_14_2 = love.keyboard.isDown

		var_14_0 = ((var_14_2("right") or var_14_2("d")) and 1 or 0) - ((var_14_2("left") or var_14_2("a")) and 1 or 0)
	end

	if var_14_0 ~= 0 then
		var_0_3.feedDelta(var_14_0 * var_0_12 * arg_14_0 * var_0_2.scale(), 0)
	end
end

local function var_0_23(arg_15_0)
	local var_15_0 = var_0_1.sounds.dragTick

	var_15_0:setVolume(var_0_0.clamp(0.5 + arg_15_0.peel * 0.5, 0, 1) * (require("prefs").get("sfxVolume") or 1))
	var_15_0:setPitch(var_0_0.lerp(0.7, 1.4, arg_15_0.peel))

	if math.abs(arg_15_0.peel - (arg_15_0.lastTickPeel or arg_15_0.peel)) < var_0_13 then
		return
	end

	arg_15_0.lastTickPeel = arg_15_0.peel

	var_0_1.playVoice(var_0_1.sounds.dragClick, var_0_0.lerp(0.9, 1.15, arg_15_0.peel) * (0.95 + var_0_18:random() * 0.1))
end

function var_0_7.drag(arg_16_0, arg_16_1)
	if not arg_16_0.dragging then
		return false
	end

	var_0_22(arg_16_1)

	local var_16_0 = arg_16_0.key
	local var_16_1, var_16_2 = var_0_4.lidWorldBounds(arg_16_0)
	local var_16_3 = var_0_0.clamp(var_0_3.consumeMouseDelta() / var_0_2.scale(), -var_0_11, var_0_11)
	local var_16_4 = require("cases").resistanceFor(arg_16_0.case)
	local var_16_5 = require("upgrades").peelMult()

	var_16_0.peel = var_0_0.clamp(var_16_0.peel + var_16_3 / ((var_16_2 - var_16_1) * var_16_4 / var_16_5), 0, 1)
	var_16_0.tabYOffset, var_16_0.tabRotation = 0, 0

	var_0_23(var_16_0)

	return var_16_0.peel > var_0_10
end

function var_0_7.pop(arg_17_0)
	var_0_7.letGo(arg_17_0)

	arg_17_0.key.released = true
	arg_17_0.shake, arg_17_0.squashX, arg_17_0.squashY = 18, 1.1, 0.88
	arg_17_0.lidPiece = {
		sweep = -0.4,
		rotation = 0,
		flash = 1,
		x = arg_17_0.x,
		y = arg_17_0.y,
		vx = var_0_19(-3, 3),
		vy = var_0_19(-6, -3),
		vrotation = var_0_19(-0.22, 0.22)
	}
end

local function var_0_24(arg_18_0)
	for iter_18_0 = #arg_18_0, 1, -1 do
		local var_18_0 = arg_18_0[iter_18_0]

		var_18_0.x, var_18_0.y = var_18_0.x + var_18_0.vx * var_0_9, var_18_0.y + var_18_0.vy * var_0_9

		if var_18_0.gravity then
			var_18_0.vy, var_18_0.vx = var_18_0.vy + var_18_0.gravity * var_0_9, var_18_0.vx * 0.98
		else
			local var_18_1 = math.sqrt(var_18_0.vx * var_18_0.vx + var_18_0.vy * var_18_0.vy)

			if var_18_1 > 0 then
				local var_18_2 = math.max(0, var_18_1 - 140 * var_0_9) / var_18_1

				var_18_0.vx, var_18_0.vy = var_18_0.vx * var_18_2, var_18_0.vy * var_18_2
			end

			var_18_0.vrot = var_18_0.vrot * 0.94
		end

		var_18_0.rot = var_18_0.rot + var_18_0.vrot * var_0_9
		var_18_0.life = var_18_0.life - var_0_9

		if var_18_0.life <= 0 then
			table.remove(arg_18_0, iter_18_0)
		end
	end
end

local function var_0_25(arg_19_0)
	local var_19_0 = arg_19_0.lidPiece

	if not var_19_0 then
		return
	end

	var_19_0.flash = var_19_0.flash * 0.9

	if var_19_0.sweep then
		var_19_0.sweep = var_19_0.sweep + var_0_9 * 3

		if var_19_0.sweep > 1.4 then
			var_19_0.sweep = nil
		end
	end

	var_19_0.vy = var_19_0.vy + 0.5
	var_19_0.x, var_19_0.y = var_19_0.x + var_19_0.vx, var_19_0.y + var_19_0.vy
	var_19_0.rotation = var_19_0.rotation + var_19_0.vrotation

	local var_19_1, var_19_2 = var_0_2.dims()

	if var_19_0.y > var_19_2 + arg_19_0.h * arg_19_0.size then
		arg_19_0.lidPiece = nil
	end
end

local function var_0_26(arg_20_0)
	local var_20_0 = arg_20_0.key

	if not arg_20_0.dragging then
		var_20_0.tabRotation, var_20_0.tabRotVel = var_0_0.spring(var_20_0.tabRotation, var_20_0.tabRotVel, 0, 200, 8, var_0_9)
	end

	if var_20_0.tabPop then
		var_20_0.tabPop, var_20_0.tabPopV = var_0_0.spring(var_20_0.tabPop, var_20_0.tabPopV or 0, 0, 700, 20, var_0_9)

		if math.abs(var_20_0.tabPop) < 0.002 and math.abs(var_20_0.tabPopV) < 0.05 then
			var_20_0.tabPop, var_20_0.tabPopV = nil
		end
	end

	if arg_20_0.dragging or var_20_0.primeProgress ~= var_20_0.shinePrime then
		var_20_0.shineWait, var_20_0.shinePrime = 0, var_20_0.primeProgress
	else
		var_20_0.shineWait = (var_20_0.shineWait or var_0_15 - 0.8) + var_0_9

		if var_20_0.shineWait >= var_0_15 then
			var_20_0.shineWait, var_20_0.tabFlash = 0, 0.9
		end
	end

	if var_20_0.tabFlash then
		var_20_0.tabFlash = var_20_0.tabFlash * 0.82

		if var_20_0.tabFlash < 0.01 then
			var_20_0.tabFlash = nil
		end
	end
end

local function var_0_27(arg_21_0)
	local var_21_0 = var_0_0.clamp(1 - arg_21_0.primeProgress / var_0_8, 0, 1)

	arg_21_0.barFill = (arg_21_0.barFill or 1) + (var_21_0 - (arg_21_0.barFill or 1)) * math.min(1, 16 * var_0_9)
	arg_21_0.barChunk = (arg_21_0.barChunk or 1) + (arg_21_0.barFill - (arg_21_0.barChunk or 1)) * math.min(1, 8 * var_0_9)
	arg_21_0.barPop = (arg_21_0.barPop or 0) * 0.86

	if arg_21_0.lidFlash then
		arg_21_0.lidFlash = arg_21_0.lidFlash * 0.9

		if arg_21_0.lidFlash < 0.01 then
			arg_21_0.lidFlash = nil
		end
	end

	if arg_21_0.lidSweep then
		arg_21_0.lidSweep = arg_21_0.lidSweep + var_0_9 * 3

		if arg_21_0.lidSweep > 1.4 then
			arg_21_0.lidSweep = nil
		end
	end
end

local function var_0_28(arg_22_0)
	arg_22_0.squashX, arg_22_0.squashVX = var_0_0.spring(arg_22_0.squashX, arg_22_0.squashVX or 0, 1, 420, 14, var_0_9)
	arg_22_0.squashY, arg_22_0.squashVY = var_0_0.spring(arg_22_0.squashY, arg_22_0.squashVY or 0, 1, 420, 14, var_0_9)
	arg_22_0.punchX, arg_22_0.punchVX = var_0_0.spring(arg_22_0.punchX or 0, arg_22_0.punchVX or 0, 0, 300, 20, var_0_9)
	arg_22_0.punchY, arg_22_0.punchVY = var_0_0.spring(arg_22_0.punchY or 0, arg_22_0.punchVY or 0, 0, 300, 20, var_0_9)
	arg_22_0.kick, arg_22_0.kickV = var_0_0.spring(arg_22_0.kick or 0, arg_22_0.kickV or 0, 0, 300, 20, var_0_9)
	arg_22_0.rotation = arg_22_0.kick
	arg_22_0.shake = arg_22_0.shake * 0.86
	arg_22_0.shakeX = (var_0_18:random() - 0.5) * arg_22_0.shake + arg_22_0.punchX
	arg_22_0.shakeY = (var_0_18:random() - 0.5) * arg_22_0.shake + arg_22_0.punchY

	var_0_26(arg_22_0)
	var_0_27(arg_22_0.key)
	var_0_25(arg_22_0)
	var_0_24(arg_22_0.fx)
end

function var_0_7.update(arg_23_0, arg_23_1)
	arg_23_0.acc = math.min(arg_23_0.acc + arg_23_1, var_0_9 * 6)

	while arg_23_0.acc >= var_0_9 do
		arg_23_0.acc = arg_23_0.acc - var_0_9

		var_0_28(arg_23_0)
	end
end

function var_0_7.draw(arg_24_0, arg_24_1, arg_24_2)
	arg_24_2 = arg_24_2 or 1

	if arg_24_2 > 0.001 then
		arg_24_0.scale = arg_24_0.size * arg_24_2

		local var_24_0 = arg_24_0.shakeX + (arg_24_1 or 0)
		local var_24_1 = arg_24_0.shakeY
		local var_24_2 = var_0_4.BENCH_SHADOW

		var_0_4.drawDropShadow(arg_24_0, var_24_0 + var_24_2.x, var_24_1 + var_24_2.y, var_24_2.a)
		var_0_4.drawBack(arg_24_0, var_24_0, var_24_1)
		love.graphics.setColor(1, 1, 1, 1)
		var_0_4.draw(arg_24_0, arg_24_0.key, var_24_0, var_24_1)
	end

	local var_24_3 = arg_24_0.lidPiece

	if var_24_3 then
		var_0_4.drawDetachedLid(var_24_3.x, var_24_3.y, arg_24_0.w * arg_24_0.size, arg_24_0.h * arg_24_0.size, var_24_3.rotation, arg_24_0.lidImage, var_24_3.flash, var_24_3.sweep)
	end

	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_7.drawBar(arg_25_0)
	var_0_5.drawAt(arg_25_0.key, arg_25_0.case, arg_25_0.x, var_0_7.barTop(arg_25_0))
end

function var_0_7.drawFx(arg_26_0)
	local var_26_0 = var_0_1.fonts

	for iter_26_0, iter_26_1 in ipairs(arg_26_0.fx) do
		local var_26_1 = iter_26_1.life / iter_26_1.maxLife
		local var_26_2
		local var_26_3
		local var_26_4
		local var_26_5

		if iter_26_1.text then
			var_26_2, var_26_3, var_26_4, var_26_5 = var_26_0.med, iter_26_1.text, var_0_0.clamp(var_26_1 * 1.5, 0, 1), 1.1 - (1 - var_26_1) * 0.25
		else
			var_26_2, var_26_3, var_26_4, var_26_5 = var_26_0.header, var_0_6("bench.snap"), var_0_0.clamp(var_26_1 * 1.4, 0, 1), 1 + (1 - var_26_1) * 0.25
		end

		love.graphics.setFont(var_26_2)
		love.graphics.push()
		love.graphics.translate(iter_26_1.x, iter_26_1.y)
		love.graphics.rotate(iter_26_1.rot)
		love.graphics.scale(var_26_5, var_26_5)
		love.graphics.setColor(1, 1, 1, var_26_4)
		love.graphics.print(var_26_3, -var_26_2:getWidth(var_26_3) / 2, -var_26_2:getHeight() / 2)
		love.graphics.pop()
	end

	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_7.drawHand(arg_27_0)
	if not arg_27_0.dragging then
		return
	end

	local var_27_0 = arg_27_0.key.peel
	local var_27_1
	local var_27_2

	if arg_27_0.openType == "rollkey" then
		var_27_1, var_27_2 = var_0_4.keyWorldPos(arg_27_0, var_27_0)
	else
		var_27_1, var_27_2 = var_0_4.tabGripWorldPos(arg_27_0, var_27_0)
	end

	local var_27_3 = var_0_2.scale()
	local var_27_4, var_27_5 = var_0_2.contentRect()

	love.graphics.push()
	love.graphics.origin()
	var_0_1.setCursorTintColor()
	love.graphics.draw(var_0_1.images.handGrab, var_27_4 + var_27_1 * var_27_3, var_27_5 + var_27_2 * var_27_3, 0, 1, 1, 31, 31)
	love.graphics.pop()
	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_7
