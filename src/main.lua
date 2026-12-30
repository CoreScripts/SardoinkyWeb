require("web")

love.errorhandler = require("crash").handler

require("frameloop").install()

local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("scenes")
local var_0_3 = require("trailercam")
local var_0_4 = require("prefs")
local var_0_5 = require("crt")
local var_0_6 = require("viewport")
local var_0_7 = require("background")
local var_0_8 = require("achievements")
local var_0_9 = require("transition")
local var_0_10 = require("stickers")
local var_0_11 = require("input")
local var_0_12 = require("pointer")
local var_0_13 = require("chevron")
local var_0_14 = require("glyphs")
local var_0_15 = require("save")
local var_0_16 = require("state")
local var_0_17 = require("steam")
local var_0_18 = require("rankguard")
local var_0_19 = require("slots")
local var_0_20 = require("net")
local var_0_21 = require("coop")
local var_0_22 = require("platform")
local var_0_23 = require("diag")
local var_0_24 = require("floatingtext")
local var_0_25 = require("subscene")
local var_0_26 = require("toast")
local var_0_27 = require("idlepeek")
local var_0_28 = require("yeet")

local function var_0_29()
	var_0_16.onChange(function(arg_2_0)
		if arg_2_0.type == "earn" then
			var_0_21.dWallet(arg_2_0.amount, arg_2_0.amount, 0)
		elseif arg_2_0.type == "spend" then
			var_0_21.dWallet(-arg_2_0.amount, 0, 0)
		elseif arg_2_0.type == "pearls" then
			var_0_21.dWallet(0, 0, arg_2_0.amount)
		end
	end)
	var_0_16.onChange(function(arg_3_0)
		if arg_3_0.type == "earn" then
			var_0_8.emit({
				type = "cash_earned",
				amount = arg_3_0.amount
			})
		end
	end)
	var_0_16.onChange(function(arg_4_0)
		if arg_4_0.type == "sarduun" or arg_4_0.type == "ending" then
			var_0_15.snapshot()
		else
			var_0_15.markDirty()
		end
	end)
end

function love.load(arg_5_0)
	math.randomseed(os.time())
	love.graphics.setBackgroundColor(var_0_0.DARK_BG)
	love.graphics.setLineStyle("smooth")
	love.graphics.setLineWidth(1.6)
	var_0_29()
	var_0_17.init()
	var_0_17.setLaunchArgs(arg_5_0)
	var_0_1.load()
	require("googly").bake(require("fish").types)
	var_0_10.init()
	require("cases").applyCanonicalRarities()
	require("canlabel").init()
	var_0_5.load()
	var_0_7.load()
	var_0_4.load()
	var_0_4.apply()
	var_0_1.refreshFonts(var_0_6.scale())

	if require("platform").isDev then
		for iter_5_0, iter_5_1 in ipairs(require("i18n").audit()) do
			print("[i18n] " .. iter_5_1)
		end
	end

	local var_5_0, var_5_1 = pcall(love.image.newImageData, "assets/icon.png")

	if var_5_0 then
		love.window.setIcon(var_5_1)
	end

	var_0_8.load()

	function var_0_8.onUnlock(arg_6_0, arg_6_1)
		if var_0_8.TOAST then
			var_0_26.push(arg_6_1)
		end

		if not var_0_22.isDev then
			var_0_17.setAchievement(arg_6_0)
		end
	end

	local var_5_2 = {}

	for iter_5_2, iter_5_3 in ipairs(var_0_8.defs) do
		var_5_2[#var_5_2 + 1] = iter_5_3.id
	end

	var_0_17.checkAchievements(var_5_2)

	if not var_0_22.isDev then
		for iter_5_4, iter_5_5 in ipairs(var_5_2) do
			if var_0_8.unlocked[iter_5_5] then
				var_0_17.setAchievement(iter_5_5)
			end
		end
	end

	require("locker").load()
	require("tierlist").load()
	require("deco").loadBadges()
	var_0_19.load()
	var_0_19.reload()
	var_0_9.load()

	local var_5_3 = require("scenes.game")

	var_0_15.setRunProvider(var_5_3)
	var_0_21.bindBench(var_5_3)
	var_0_2.register("menu", require("scenes.menu"))
	var_0_2.register("saves", require("scenes.saves"))
	var_0_2.register("lobby", require("scenes.lobby"))
	var_0_2.register("ingamemenu", require("scenes.ingamemenu"))
	var_0_2.register("settings", require("scenes.settings"))
	var_0_2.register("achievements", require("scenes.achievements"))
	var_0_2.register("upgrades", require("scenes.upgrades"))
	var_0_2.register("credits", require("scenes.credits"))
	var_0_2.register("catchlog", require("scenes.catchlog"))
	var_0_2.register("gamble", require("scenes.gamble"))
	var_0_2.register("tierlist", require("scenes.tierlist"))
	var_0_2.register("disciplinary", require("scenes.disciplinary"))
	var_0_2.register("locker", require("scenes.locker"))
	var_0_2.register("game", var_5_3)
	var_0_2.register("prestigepull", require("scenes.prestigepull"))
	var_0_2.register("claimreward", require("scenes.claimreward"))
	var_0_2.register("warning", require("scenes.warning"))
	var_0_2.switch("warning")

	for iter_5_6, iter_5_7 in ipairs(love.joystick.getJoysticks()) do
		if iter_5_7:isGamepad() then
			var_0_11.setGamepad(iter_5_7)

			break
		end
	end

	if var_0_11.mode() ~= "mouse" then
		love.mouse.setVisible(false)
	end
end

function love.joystickadded(arg_7_0)
	if arg_7_0:isGamepad() and not var_0_11.gamepad() then
		var_0_11.setGamepad(arg_7_0)
	end
end

function love.joystickremoved(arg_8_0)
	var_0_11.dropGamepad(arg_8_0)
end

local var_0_30 = false

local function var_0_31()
	var_0_6.fullscreenFill(0, 0, 0, 1)

	local var_9_0, var_9_1, var_9_2, var_9_3 = var_0_6.contentRect()

	love.graphics.setScissor(var_9_0, var_9_1, var_9_2, var_9_3)

	local var_9_4, var_9_5, var_9_6, var_9_7 = var_0_2.wallWindow()

	if var_9_4 then
		local var_9_8 = var_0_6.scale()

		love.graphics.intersectScissor(math.floor(var_9_0 + var_9_4 * var_9_8) - 1, math.floor(var_9_1 + var_9_5 * var_9_8) - 1, math.ceil(var_9_6 * var_9_8) + 3, math.ceil(var_9_7 * var_9_8) + 3)
	end

	var_0_7.draw()
	love.graphics.setScissor()
	var_0_6.apply()
	var_0_2.draw()
	var_0_13.draw()
	var_0_26.draw()
	var_0_28.draw()

	if var_0_30 then
		love.graphics.setFont(var_0_1.fonts.tiny)
		love.graphics.setColor(1, 1, 1, 0.95)
		love.graphics.print(string.format("FPS %d", love.timer.getFPS()), 6, 4)
	end

	var_0_23.draw()
	var_0_14.drawHints()
	var_0_12.draw()
	var_0_6.unapply()
	love.graphics.setScissor(var_9_0, var_9_1, var_9_2, var_9_3)
	var_0_9.draw()
	love.graphics.setScissor()
end

local var_0_32 = 0

local function var_0_33(arg_10_0)
	if not var_0_11.padActive() or var_0_9.isActive() then
		var_0_32 = 0

		return
	end

	local var_10_0 = var_0_11.gamepad()

	if not var_10_0 then
		return
	end

	local var_10_1 = var_10_0:getGamepadAxis("righty") or 0

	if math.abs(var_10_1) < var_0_11.stickDeadzone() then
		return
	end

	var_0_32 = var_0_32 + -var_10_1 * 9 * arg_10_0

	local var_10_2 = var_0_32 >= 0 and math.floor(var_0_32) or math.ceil(var_0_32)

	if var_10_2 ~= 0 then
		var_0_32 = var_0_32 - var_10_2

		var_0_2.wheelmoved(0, var_10_2)
	end
end

local var_0_34 = 1.5
local var_0_35 = {
	lobby = true,
	menu = true,
	saves = true
}
local var_0_36 = {
	achievements = true,
	credits = true,
	settings = true
}
local var_0_37 = 0.4
local var_0_38 = 1
local var_0_39 = true

local function var_0_40(arg_11_0)
	local var_11_0 = var_0_2.currentName()

	if var_11_0 == "ingamemenu" and require("scenes.ingamemenu").returnsTo() == "disciplinary" then
		var_11_0 = "disciplinary"
	end

	if var_11_0 == "gamble" then
		return arg_11_0.lofiTrack
	end

	if var_0_35[var_11_0] then
		return arg_11_0.menuTrack
	end

	if var_11_0 == "upgrades" then
		return arg_11_0.upgradeTrack
	end

	if var_11_0 == "tierlist" or var_11_0 == "disciplinary" or var_11_0 == "catchlog" then
		return arg_11_0.dialogueTrack
	end

	if var_11_0 == "game" and arg_11_0.bgm and require("sarduun").showing() then
		return arg_11_0.bgm
	end

	if var_11_0 == "game" and (require("mrshrimp").wantsMusic() or require("john").wantsMusic()) then
		return arg_11_0.dialogueTrack
	end

	if var_11_0 == "credits" and require("scenes.credits").isEnding() then
		return arg_11_0.creditsTrack
	end

	if var_0_36[var_11_0] and arg_11_0.bgm then
		return arg_11_0.bgm
	end

	local var_11_1 = require("magazines")

	if var_11_1.isOwned(9) then
		return arg_11_0.lateTrack
	end

	if var_11_1.playedFrom(5) then
		return arg_11_0.midTrack
	end

	return arg_11_0.mainTrack
end

local function var_0_41(arg_12_0)
	local var_12_0 = var_0_1.music

	if not var_12_0 then
		return
	end

	if var_12_0.bgm and var_12_0.fadeT and var_12_0.fadeT < 1 then
		var_12_0.fadeT = math.min(1, var_12_0.fadeT + (arg_12_0 or 0) / var_0_34)

		if not var_0_9.isActive() then
			var_12_0.bgm:setVolume((require("prefs").get("musicVolume") or 1) * var_0_1.musicFade())
		end
	end

	if var_0_9.isActive() and not var_0_9.audioSilent() then
		return
	end

	if var_0_2.isCurrent("menu") and require("scenes.menu").musicHeld() then
		return
	end

	if var_0_2.isCurrent("warning") then
		return
	end

	local var_12_1 = var_0_40(var_12_0)
	local var_12_2 = (require("prefs").get("musicVolume") or 1) * var_0_1.musicFade()

	if var_12_0.bgm and var_12_1 ~= var_12_0.bgm and var_0_2.isCurrent("game") and not var_0_9.isActive() then
		if not var_12_0.outT then
			var_12_0.outFrom = math.min(var_12_2, var_12_0.bgm:getVolume())
		end

		var_12_0.outT = (var_12_0.outT or 0) + (arg_12_0 or 0) / var_0_37

		if var_12_0.outT < 1 then
			var_12_0.bgm:setVolume((var_12_0.outFrom or var_12_2) * (1 - var_12_0.outT))

			return
		end
	elseif var_12_0.outT and var_12_0.bgm then
		var_12_0.bgm:setVolume(var_12_2)
	end

	var_12_0.outT = nil

	var_0_1.setMusicTrack(var_12_1)

	if var_12_1 == var_12_0.dialogueTrack and var_0_2.isCurrent("game") and not var_0_9.isActive() then
		var_12_0.bgm:setVolume((require("prefs").get("musicVolume") or 1) * var_0_1.musicFade() * var_0_38)
	end
end

local var_0_42 = 0.1
local var_0_43
local var_0_44

local function var_0_45()
	if not var_0_43 then
		var_0_43 = {}

		for iter_13_0, iter_13_1 in ipairs({
			require("fish").shaderWarmers,
			var_0_10.shaderWarmers,
			require("tin").shaderWarmers,
			require("decal").shaderWarmers
		}) do
			for iter_13_2, iter_13_3 in ipairs(iter_13_1 or {}) do
				var_0_43[#var_0_43 + 1] = iter_13_3
			end
		end
	end

	local var_13_0 = table.remove(var_0_43, 1)

	if not var_13_0 then
		return
	end

	local var_13_1, var_13_2 = pcall(var_13_0)
	local var_13_3 = var_13_1 and var_13_2 and (var_13_2.shader or var_13_2)

	if var_13_3 then
		var_0_44 = var_0_44 or love.graphics.newCanvas(1, 1)

		love.graphics.push("all")
		love.graphics.setCanvas(var_0_44)
		love.graphics.setShader(var_13_3)
		love.graphics.rectangle("fill", 0, 0, 1, 1)
		love.graphics.pop()
	end

	if #var_0_43 == 0 and var_0_44 then
		var_0_44:release()

		var_0_44 = nil
	end
end

local var_0_46 = {
	tierlist = true,
	catchlog = true,
	achievements = true,
	gamble = true,
	upgrades = true,
	locker = true
}
local var_0_47 = false

local function var_0_48(arg_14_0)
	local var_14_0 = var_0_2.currentName()

	if var_14_0 == "game" then
		var_0_47 = true
	elseif not var_0_46[var_14_0] then
		var_0_47 = false
	elseif var_0_47 then
		var_0_1.sfxMuted = true

		require("scenes.game").backgroundTick(arg_14_0)

		var_0_1.sfxMuted = false
	end
end

function love.update(arg_15_0)
	local var_15_0 = arg_15_0 or 0

	arg_15_0 = math.min(var_15_0, var_0_42)

	var_0_12.update(arg_15_0)
	var_0_33(arg_15_0)

	if var_0_1.refreshFonts(var_0_6.scale()) then
		var_0_24.flushCache()
	end

	var_0_41(arg_15_0)

	local var_15_1 = var_0_2.currentName()

	if var_0_35[var_15_1] then
		var_0_39 = true
	elseif var_15_1 and not var_0_36[var_15_1] then
		var_0_39 = false
	end

	if not var_0_39 then
		var_0_16.tickPlay(var_15_0)
	end

	var_0_17.update()

	if not var_0_21.isGuest() then
		var_0_17.uploadWorth(require("locker").totalWorth(), var_0_18.details)
	end

	var_0_20.update(arg_15_0)
	var_0_2.update(arg_15_0)
	var_0_5.update(arg_15_0)
	var_0_7.update(arg_15_0)
	var_0_9.update(arg_15_0)
	var_0_26.update(arg_15_0)
	var_0_28.update(arg_15_0)
	require("googly").update(var_15_0)
	var_0_48(arg_15_0)
	var_0_3.update(arg_15_0)

	if var_0_9.isActive() then
		var_0_45()
	end

	var_0_15.update()
	var_0_8.update()
	var_0_20.flush(arg_15_0)
end

function love.resize()
	if var_0_1.refreshFonts(var_0_6.scale()) then
		var_0_24.flushCache()
	end
end

local function var_0_49()
	var_0_5.draw(var_0_31)
end

function love.draw()
	var_0_25.bakePending()
	var_0_3.draw(var_0_49)
end

local var_0_50 = {}

local function var_0_51(arg_19_0)
	if not var_0_9.isActive() then
		return false
	end

	var_0_50[arg_19_0] = true

	return true
end

local function var_0_52(arg_20_0)
	if not var_0_50[arg_20_0] then
		return false
	end

	var_0_50[arg_20_0] = nil

	return true
end

function love.mousepressed(arg_21_0, arg_21_1, arg_21_2)
	var_0_27.poke()
	var_0_11.notifyMousePress()

	local var_21_0, var_21_1 = var_0_6.toLogical(arg_21_0, arg_21_1)

	if var_0_23.mousepressed(var_21_0, var_21_1, arg_21_2) then
		return
	end

	if var_0_51("mouse" .. arg_21_2) then
		return
	end

	var_0_2.mousepressed(var_21_0, var_21_1, arg_21_2)
end

function love.mousereleased(arg_22_0, arg_22_1, arg_22_2)
	var_0_27.poke()

	if var_0_52("mouse" .. arg_22_2) then
		return
	end

	local var_22_0, var_22_1 = var_0_6.toLogical(arg_22_0, arg_22_1)

	var_0_2.mousereleased(var_22_0, var_22_1, arg_22_2)
end

function love.mousemoved(arg_23_0, arg_23_1, arg_23_2, arg_23_3)
	var_0_27.poke()
	var_0_11.notifyMouseMove(arg_23_2 or 0, arg_23_3 or 0)
end

function love.keypressed(arg_24_0)
	var_0_27.poke()

	if arg_24_0 == "f1" then
		var_0_30 = not var_0_30
	end

	var_0_23.keypressed(arg_24_0)
	var_0_3.keypressed(arg_24_0)

	if not var_0_2.isCurrent("credits") or not require("scenes.credits").isEnding() then
		var_0_28.keypressed(arg_24_0)
	end

	if var_0_51("key" .. arg_24_0) then
		return
	end

	var_0_2.keypressed(arg_24_0)
end

function love.keyreleased(arg_25_0)
	if var_0_52("key" .. arg_25_0) then
		return
	end

	var_0_13.keyreleased(arg_25_0)
	var_0_2.keyreleased(arg_25_0)
end

function love.wheelmoved(arg_26_0, arg_26_1)
	var_0_27.poke()

	if var_0_22.isWeb then
		if arg_26_0 ~= 0 then
			arg_26_0 = arg_26_0 > 0 and 1 or -1
		end

		if arg_26_1 ~= 0 then
			arg_26_1 = arg_26_1 > 0 and 1 or -1
		end
	end

	if var_0_9.isActive() then
		return
	end

	var_0_2.wheelmoved(arg_26_0, arg_26_1)
end

local function var_0_53(arg_27_0, arg_27_1)
	var_0_27.poke()
	var_0_11.notifyFocus("pad")
	var_0_11.notePadEvent("button " .. arg_27_1)

	if var_0_23.padChord(arg_27_0, arg_27_1) then
		return
	end

	if var_0_51("pad" .. arg_27_1) then
		return
	end

	if var_0_2.gamepadpressed(arg_27_0, arg_27_1) then
		return
	end

	if var_0_13.gamepadpressed(arg_27_1) then
		return
	end

	var_0_12.buttonpressed(arg_27_1)
end

local function var_0_54(arg_28_0, arg_28_1)
	if var_0_52("pad" .. arg_28_1) then
		return
	end

	var_0_12.buttonreleased(arg_28_1)
	var_0_2.gamepadreleased(arg_28_0, arg_28_1)
end

function love.gamepadpressed(arg_29_0, arg_29_1)
	var_0_53(arg_29_0, arg_29_1)
end

function love.gamepadreleased(arg_30_0, arg_30_1)
	var_0_54(arg_30_0, arg_30_1)
end

local var_0_55 = {
	triggerright = false,
	triggerleft = false
}

function love.gamepadaxis(arg_31_0, arg_31_1, arg_31_2)
	if arg_31_1 == "triggerleft" or arg_31_1 == "triggerright" then
		local var_31_0 = arg_31_1 == "triggerleft" and "lt" or "rt"
		local var_31_1 = arg_31_2 >= 0.5

		if var_31_1 ~= var_0_55[arg_31_1] then
			var_0_55[arg_31_1] = var_31_1

			if var_31_1 then
				var_0_53(arg_31_0, var_31_0)
			else
				var_0_54(arg_31_0, var_31_0)
			end
		end

		return
	end

	if math.abs(arg_31_2) >= var_0_11.stickDeadzone() then
		var_0_27.poke()
		var_0_11.notifyFocus("pad")
		var_0_11.notePadEvent(string.format("axis %s %.2f", arg_31_1, arg_31_2))
	end

	if var_0_9.isActive() then
		arg_31_2 = 0
	end

	var_0_2.gamepadaxis(arg_31_0, arg_31_1, arg_31_2)
	var_0_13.gamepadaxis(arg_31_1, arg_31_2)
end

function love.quit()
	var_0_15.snapshotIfInRun()
	var_0_15.flush()
	var_0_8.flush()

	if not var_0_21.isGuest() then
		var_0_17.flushWorth(require("locker").totalWorth(), var_0_18.details)
	end

	var_0_17.shutdown()
end
