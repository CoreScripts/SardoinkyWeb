local var_0_0 = require("fish")
local var_0_1 = require("cases")
local var_0_2 = require("signatures")
local var_0_3 = require("stickers")
local var_0_4 = require("viewport")
local var_0_5 = require("util")
local var_0_6 = require("sketch")
local var_0_7 = require("resources")
local var_0_8 = {
	CATTAB_H = 22,
	TITLE_H = 26,
	HEADER_H = 22,
	LABEL_W = 92,
	PAD = 14,
	CELL_H = 26,
	CELL_W = 92,
	BTN_H = 44,
	BTN_W = 44,
	mode = "affix",
	open = false,
	TAB_H = 24,
	btnHover = false,
	showButton = false,
	storyTalk = 1,
	caseTab = 1,
	enabled = require("platform").isDev,
	modes = {
		"fish",
		"affix",
		"signature",
		"sticker",
		"ticket",
		"prestige",
		"jackpot",
		"story"
	},
	checkedAffixes = {}
}

var_0_8.forceNoAffix = false
var_0_8.checkedStickers = {}
var_0_8.forceNoSticker = false
var_0_8.forcedPrestige = false
var_0_8.forcedJackpot = false
var_0_8.forcedSpecies = nil

local var_0_9 = {}

function var_0_8.affixChoices()
	local var_1_0 = {
		{
			name = "NONE",
			forced = "none"
		}
	}

	for iter_1_0, iter_1_1 in ipairs(var_0_0.affixes) do
		table.insert(var_1_0, {
			name = iter_1_1.name,
			forced = iter_1_1,
			color = iter_1_1.color
		})
	end

	return var_1_0
end

function var_0_8.prestigeChoices()
	return {
		{
			name = "OFF",
			forced = false
		},
		{
			name = "ON",
			forced = true
		}
	}
end

function var_0_8.signatureChoices()
	local var_3_0 = {
		{
			name = "NONE",
			forced = "none"
		}
	}

	for iter_3_0, iter_3_1 in ipairs(var_0_2.signers) do
		table.insert(var_3_0, {
			name = iter_3_1.name,
			forced = iter_3_1
		})
	end

	return var_3_0
end

function var_0_8.stickerChoices()
	local var_4_0 = {
		{
			name = "NONE",
			forced = "none"
		}
	}

	for iter_4_0, iter_4_1 in ipairs(var_0_3.stickers) do
		table.insert(var_4_0, {
			name = iter_4_1.name,
			forced = iter_4_1,
			color = iter_4_1.bg
		})
	end

	return var_4_0
end

function var_0_8.fishChoices()
	local var_5_0 = {
		{
			name = "NONE",
			forced = "none"
		}
	}
	local var_5_1 = {}

	local function var_5_2(arg_6_0)
		if arg_6_0 and not var_5_1[arg_6_0.id] then
			var_5_1[arg_6_0.id] = true

			table.insert(var_5_0, {
				name = arg_6_0.name,
				forced = arg_6_0
			})
		end
	end

	for iter_5_0, iter_5_1 in ipairs(var_0_8.caseList()) do
		for iter_5_2, iter_5_3 in ipairs(iter_5_1.fishPool or {}) do
			var_5_2(var_0_0.byId[iter_5_3.species])
		end
	end

	if var_0_8.isFairTab() then
		local var_5_3 = {}

		for iter_5_4, iter_5_5 in ipairs(var_0_1.byMagazine or {
			var_0_1.list
		}) do
			for iter_5_6, iter_5_7 in ipairs(iter_5_5) do
				for iter_5_8, iter_5_9 in ipairs(iter_5_7.fishPool or {}) do
					var_5_3[iter_5_9.species] = true
				end
			end
		end

		for iter_5_10, iter_5_11 in ipairs(var_0_0.types) do
			if not var_5_3[iter_5_11.id] then
				var_5_2(iter_5_11)
			end
		end
	end

	return var_5_0
end

function var_0_8.ticketChoices()
	return {
		{
			name = "NONE",
			forced = "none"
		},
		{
			name = "TICKET",
			forced = true
		},
		{
			name = "PICKLE",
			forced = "pickle"
		}
	}
end

function var_0_8.choices()
	if var_0_8.mode == "story" then
		return {}
	end

	if var_0_8.mode == "fish" then
		return var_0_8.fishChoices()
	end

	if var_0_8.mode == "signature" then
		return var_0_8.signatureChoices()
	end

	if var_0_8.mode == "sticker" then
		return var_0_8.stickerChoices()
	end

	if var_0_8.mode == "ticket" then
		return var_0_8.ticketChoices()
	end

	if var_0_8.mode == "prestige" then
		return var_0_8.prestigeChoices()
	end

	if var_0_8.mode == "jackpot" then
		return var_0_8.prestigeChoices()
	end

	return var_0_8.affixChoices()
end

function var_0_8.catTabCount()
	return (var_0_1.byMagazine and #var_0_1.byMagazine or 1) + 1
end

function var_0_8.isFairTab()
	return var_0_8.caseTab == var_0_8.catTabCount()
end

function var_0_8.caseList()
	if var_0_8.isFairTab() then
		return var_0_1.fairCans
	end

	return (var_0_1.byMagazine or {
		var_0_1.list
	})[var_0_8.caseTab or 1] or var_0_1.list
end

function var_0_8.gridCols()
	return #var_0_8.caseList()
end

function var_0_8.panelW()
	return var_0_8.LABEL_W + math.max(#var_0_8.caseList(), 6) * var_0_8.CELL_W + var_0_8.PAD * 2
end

function var_0_8.fishCols()
	return math.floor((var_0_8.panelW() - var_0_8.PAD * 2) / var_0_8.CELL_W)
end

function var_0_8.storyCells()
	local var_15_0 = require("mrshrimp")
	local var_15_1 = var_15_0.devTalks()

	local function var_15_2(arg_16_0, arg_16_1)
		return function()
			var_0_8.storyTalk = arg_16_0

			var_15_0.devPlay(arg_16_0, arg_16_1)

			var_0_8.open = false
		end
	end

	local var_15_3 = {
		{
			label = "MR SHRIMP: PICK A TALK (A CLEAR BENCH)"
		}
	}

	for iter_15_0, iter_15_1 in ipairs(var_15_1) do
		var_15_3[#var_15_3 + 1] = {
			label = iter_15_1.label,
			active = var_0_8.storyTalk == iter_15_0,
			act = var_15_2(iter_15_0)
		}
	end

	var_15_3[#var_15_3 + 1] = {
		label = "EVENTS"
	}

	local var_15_4 = var_0_9.punishing and var_0_9.punishing()

	var_15_3[#var_15_3 + 1] = {
		label = "JUMPSCARE",
		act = function()
			require("jumpscare").start()

			var_0_8.open = false
		end
	}
	var_15_3[#var_15_3 + 1] = {
		label = "ANGLERFISH",
		act = function()
			require("anglerscare").devFly()

			var_0_8.open = false
		end
	}
	var_15_3[#var_15_3 + 1] = {
		label = "ANGLER: ASK AGAIN",
		act = function()
			require("anglerscare").devForget()

			var_0_8.open = false
		end
	}
	var_15_3[#var_15_3 + 1] = {
		label = var_15_4 and "END SENTENCE" or "DISCIPLINARY",
		active = var_15_4,
		act = function()
			local var_21_0 = var_15_4 and var_0_9.unpunish or var_0_9.punish

			if var_21_0 then
				var_21_0()
			end

			var_0_8.open = false
		end
	}
	var_15_3[#var_15_3 + 1] = {
		label = "SARDUUN",
		act = function()
			if var_0_9.sarduun then
				var_0_9.sarduun()
			end

			var_0_8.open = false
		end
	}
	var_15_3[#var_15_3 + 1] = {
		label = "RESET SARDUUN",
		act = var_0_8.resetSarduun
	}
	var_15_3[#var_15_3 + 1] = {
		label = "JOHN",
		act = function()
			require("state").johnTold = false

			if var_0_9.spawn then
				var_0_9.spawn(require("cases").tt_reserve, {
					free = true,
					forceSpecies = require("fish").byId.john
				})
			end

			var_0_8.open = false
		end
	}
	var_15_3[#var_15_3 + 1] = {
		label = "RESET JOHN",
		act = var_0_8.resetJohn
	}
	var_15_3[#var_15_3 + 1] = {
		label = "BARRY",
		act = function()
			require("state").barryTold = false

			if var_0_9.spawn then
				var_0_9.spawn(require("cases").fastfood, {
					free = true,
					forceSpecies = require("fish").byId.barry
				})
			end

			var_0_8.open = false
		end
	}
	var_15_3[#var_15_3 + 1] = {
		label = "RESET BARRY",
		act = var_0_8.resetBarry
	}
	var_15_3[#var_15_3 + 1] = {
		label = "PICKLE",
		act = function()
			if var_0_9.spawn then
				var_0_9.spawn(require("cases").bycatch, {
					free = true,
					forceTicket = "pickle"
				})
			end

			var_0_8.open = false
		end
	}
	var_15_3[#var_15_3 + 1] = {
		label = "RESET STORY",
		act = var_0_8.resetStory
	}

	local var_15_5 = var_15_1[var_0_8.storyTalk]

	var_15_3[#var_15_3 + 1] = {
		label = "LINES: " .. var_15_5.label .. (var_15_5.punish and " (ENDS IN DISCIPLINARY)" or "")
	}

	for iter_15_2, iter_15_3 in ipairs(var_15_5.lines) do
		var_15_3[#var_15_3 + 1] = {
			wide = true,
			label = iter_15_2 .. ". " .. var_15_0.devLineText(iter_15_3),
			act = var_15_2(var_0_8.storyTalk, iter_15_2)
		}
	end

	return var_15_3
end

function var_0_8.storyGrid()
	local var_26_0 = var_0_8.storyCells()
	local var_26_1 = var_0_8.fishCols()
	local var_26_2 = 1
	local var_26_3 = 0

	for iter_26_0, iter_26_1 in ipairs(var_26_0) do
		if iter_26_1.act and not iter_26_1.wide then
			if var_26_1 <= var_26_3 then
				var_26_2, var_26_3 = var_26_2 + 1, 0
			end

			iter_26_1.col, iter_26_1.row, iter_26_1.span = var_26_3, var_26_2, 1
			var_26_3 = var_26_3 + 1
		else
			if var_26_3 > 0 then
				var_26_2, var_26_3 = var_26_2 + 1, 0
			end

			iter_26_1.col, iter_26_1.row, iter_26_1.span = 0, var_26_2, var_26_1
			var_26_2 = var_26_2 + 1
		end
	end

	return var_26_0, var_26_3 > 0 and var_26_2 or var_26_2 - 1
end

function var_0_8.resetStory()
	local var_27_0 = require("state")

	var_27_0.shrimpTold, var_27_0.shrimpScared, var_27_0.shrimpGone, var_27_0.shrimpPunished = -1, false, false, false
	var_27_0.reviewGoal, var_27_0.reviewTurns = 0, 0
	var_27_0.fiddleTold = 0
	var_27_0.wheelShown = false
	var_27_0.johnRolled, var_27_0.johnTold = false, false
	var_27_0.barryRolled, var_27_0.barryTold = false, false
	var_27_0.shrimpRank, var_27_0.rankupShown, var_27_0.luckBuyShown, var_27_0.shrimpSaid = nil, false, false, {}

	require("anglerscare").devForget()
	require("mrshrimp").reset()
	require("shrimpchat").reset()

	local var_27_1 = require("deco")

	var_27_1.noticed = {}

	var_27_1.save()
	require("save").snapshot()
end

function var_0_8.resetJohn()
	local var_28_0 = require("state")

	var_28_0.johnRolled, var_28_0.johnTold = false, false

	require("john").reset()
	require("save").snapshot()
end

function var_0_8.resetBarry()
	local var_29_0 = require("state")

	var_29_0.barryRolled, var_29_0.barryTold = false, false

	require("john").reset()
	require("save").snapshot()
end

function var_0_8.resetSarduun()
	local var_30_0 = require("state")

	var_30_0.sarduunMet, var_30_0.endingShown, var_30_0.pearlSold = false, false, false

	require("save").snapshot()
end

function var_0_8.gridRows()
	if var_0_8.mode == "story" then
		return select(2, var_0_8.storyGrid())
	end

	local var_31_0 = #var_0_8.choices()

	if var_0_8.mode == "fish" then
		return math.ceil(var_31_0 / var_0_8.fishCols())
	end

	return var_31_0
end

function var_0_8.btnRect()
	local var_32_0, var_32_1 = var_0_4.dims()

	return var_32_0 - 12 - var_0_8.BTN_W, var_32_1 - 12 - var_0_8.BTN_H, var_0_8.BTN_W, var_0_8.BTN_H
end

function var_0_8.panelRect()
	local var_33_0, var_33_1 = var_0_4.dims()
	local var_33_2 = var_0_8.gridRows()
	local var_33_3 = var_0_8.panelW()

	if var_0_8.mode ~= "story" then
		var_33_2 = var_33_2 + 1
	end

	local var_33_4 = var_0_8.TITLE_H + var_0_8.TAB_H + var_0_8.CATTAB_H + var_0_8.HEADER_H + var_33_2 * var_0_8.CELL_H + var_0_8.PAD * 2
	local var_33_5 = var_33_0 - 12 - var_33_3
	local var_33_6 = var_33_1 - 12 - var_0_8.BTN_H - 10 - var_33_4

	return var_33_5, var_33_6, var_33_3, var_33_4
end

function var_0_8.cellRect(arg_34_0, arg_34_1)
	local var_34_0, var_34_1 = var_0_8.panelRect()
	local var_34_2 = var_34_0 + var_0_8.PAD + var_0_8.LABEL_W + (arg_34_1 - 1) * var_0_8.CELL_W
	local var_34_3 = var_34_1 + var_0_8.PAD + var_0_8.TITLE_H + var_0_8.TAB_H + var_0_8.CATTAB_H + var_0_8.HEADER_H + (arg_34_0 - 1) * var_0_8.CELL_H

	return var_34_2 + 3, var_34_3 + 3, var_0_8.CELL_W - 6, var_0_8.CELL_H - 6
end

function var_0_8.fishCellRect(arg_35_0)
	local var_35_0, var_35_1 = var_0_8.panelRect()
	local var_35_2 = var_0_8.fishCols()
	local var_35_3 = var_35_0 + var_0_8.PAD + (arg_35_0 - 1) % var_35_2 * var_0_8.CELL_W
	local var_35_4 = var_35_1 + var_0_8.PAD + var_0_8.TITLE_H + var_0_8.TAB_H + var_0_8.CATTAB_H + var_0_8.HEADER_H + math.floor((arg_35_0 - 1) / var_35_2) * var_0_8.CELL_H

	return var_35_3 + 3, var_35_4 + 3, var_0_8.CELL_W - 6, var_0_8.CELL_H - 6
end

function var_0_8.storyCellRect(arg_36_0)
	local var_36_0, var_36_1 = var_0_8.fishCellRect((arg_36_0.row - 1) * var_0_8.fishCols() + arg_36_0.col + 1)

	return var_36_0, var_36_1, arg_36_0.span * var_0_8.CELL_W - 6, var_0_8.CELL_H - 6
end

function var_0_8.spawnRect(arg_37_0)
	local var_37_0 = var_0_8.gridRows()
	local var_37_1, var_37_2 = var_0_8.panelRect()
	local var_37_3 = var_37_1 + var_0_8.PAD + var_0_8.LABEL_W + (arg_37_0 - 1) * var_0_8.CELL_W
	local var_37_4 = var_37_2 + var_0_8.PAD + var_0_8.TITLE_H + var_0_8.TAB_H + var_0_8.CATTAB_H + var_0_8.HEADER_H + var_37_0 * var_0_8.CELL_H

	return var_37_3 + 3, var_37_4 + 3, var_0_8.CELL_W - 6, var_0_8.CELL_H - 6
end

function var_0_8.catTabRect(arg_38_0)
	local var_38_0, var_38_1, var_38_2 = var_0_8.panelRect()
	local var_38_3 = var_0_8.PAD
	local var_38_4 = (var_38_2 - var_38_3 * 2) / var_0_8.catTabCount()
	local var_38_5 = var_38_0 + var_38_3 + (arg_38_0 - 1) * var_38_4
	local var_38_6 = var_38_1 + var_0_8.PAD + var_0_8.TITLE_H + var_0_8.TAB_H - 2

	return var_38_5 + 2, var_38_6, var_38_4 - 4, var_0_8.CATTAB_H - 4
end

function var_0_8.cashRect()
	local var_39_0, var_39_1, var_39_2 = var_0_8.panelRect()
	local var_39_3 = 84
	local var_39_4 = var_0_8.TITLE_H - 4

	return var_39_0 + var_39_2 - var_0_8.PAD - var_39_3, var_39_1 + var_0_8.PAD - 2, var_39_3, var_39_4
end

function var_0_8.unlockRect()
	local var_40_0, var_40_1, var_40_2, var_40_3 = var_0_8.cashRect()
	local var_40_4 = 96

	return var_40_0 - 8 - var_40_4, var_40_1, var_40_4, var_40_3
end

function var_0_8.canRect()
	local var_41_0, var_41_1, var_41_2, var_41_3 = var_0_8.unlockRect()
	local var_41_4 = 64

	return var_41_0 - 8 - var_41_4, var_41_1, var_41_4, var_41_3
end

function var_0_8.endRect()
	local var_42_0, var_42_1, var_42_2, var_42_3 = var_0_8.canRect()
	local var_42_4 = 48

	return var_42_0 - 8 - var_42_4, var_42_1, var_42_4, var_42_3
end

var_0_8.turbo = false
var_0_8.TURBO = {
	PEEL = 0.3,
	STRENGTH = 4,
	EVERY = 0.05
}

function var_0_8.turboRect()
	local var_43_0, var_43_1, var_43_2, var_43_3 = var_0_8.endRect()
	local var_43_4 = 72

	return var_43_0 - 8 - var_43_4, var_43_1, var_43_4, var_43_3
end

function var_0_8.suppRect()
	local var_44_0, var_44_1, var_44_2, var_44_3 = var_0_8.turboRect()
	local var_44_4 = 84

	return var_44_0 - 8 - var_44_4, var_44_1, var_44_4, var_44_3
end

function var_0_8.suppLabel()
	local var_45_0 = require("steam").devSupporter

	return var_45_0 == nil and "SUPP: AUTO" or var_45_0 and "SUPP: ON" or "SUPP: OFF"
end

function var_0_8.cycleSupporter()
	local var_46_0 = require("steam")
	local var_46_1 = var_46_0.devSupporter

	if var_46_1 == nil then
		var_46_0.devSupporter = true
	elseif var_46_1 then
		var_46_0.devSupporter = false
	else
		var_46_0.devSupporter = nil
	end

	var_0_7.playSfx(var_0_7.sounds.btnClick, true)
end

function var_0_8.toggleTurbo()
	if not var_0_8.enabled then
		return
	end

	var_0_8.turbo = not var_0_8.turbo

	if var_0_8.turbo then
		require("state").flagUnranked("dev turbo")
	end

	var_0_7.playSfx(var_0_7.sounds.btnClick, true)
end

function var_0_8.markEnd()
	local var_48_0 = require("state")

	var_48_0.sarduunMet = true
	var_48_0.endingShown = false

	require("save").snapshot()
end

local var_0_10 = 50

function var_0_8.unlockAll()
	local var_49_0 = require("state")
	local var_49_1 = require("fishlevels")
	local var_49_2 = require("caselevels")
	local var_49_3 = require("upgrades")
	local var_49_4 = require("magazines")
	local var_49_5 = 0

	for iter_49_0 = 1, #(var_0_1.byMagazine or {}) do
		var_49_5 = math.max(var_49_5, var_49_4.levelOf(iter_49_0))
	end

	if var_49_5 > var_49_0.level() then
		var_49_0.repClaimedTier = var_49_5
	end

	local var_49_6 = var_49_0.repProgress()

	var_49_0.restoreWallet(var_49_0.cash, math.max(var_49_0.lifetimeEarned or 0, var_49_6))
	var_49_0.grantFeature("upgrades")
	var_49_0.grantFeature("collection")

	for iter_49_1, iter_49_2 in ipairs(var_49_3.nodes) do
		if not iter_49_2.notInDemo then
			var_49_3.levels[iter_49_2.id] = iter_49_2.rungs
		end
	end

	var_49_3.save()

	local var_49_7 = {}

	for iter_49_3, iter_49_4 in ipairs(var_0_1.byMagazine) do
		for iter_49_5, iter_49_6 in ipairs(iter_49_4) do
			var_49_7[#var_49_7 + 1] = iter_49_6
		end
	end

	local var_49_8 = {}

	for iter_49_7, iter_49_8 in ipairs(var_49_7) do
		for iter_49_9, iter_49_10 in ipairs(iter_49_8.fishPool or {}) do
			var_49_8[iter_49_10.species] = true
		end
	end

	for iter_49_11, iter_49_12 in ipairs(var_0_0.types) do
		if var_49_8[iter_49_12.id] or iter_49_12.onceIn then
			local var_49_9 = var_0_10 - var_49_1.caught(iter_49_12.id)

			if var_49_9 > 0 then
				var_49_1.gain(iter_49_12.id, var_49_9)
			end
		end
	end

	for iter_49_13, iter_49_14 in ipairs(var_49_7) do
		if var_49_2.opened(iter_49_14.id) == 0 then
			var_49_2.markOpened(iter_49_14.id)
		end

		var_49_2.claimCompletion(iter_49_14)
	end

	require("save").snapshot()
end

function var_0_8.tabRect(arg_50_0)
	local var_50_0, var_50_1, var_50_2 = var_0_8.panelRect()
	local var_50_3 = var_0_8.PAD
	local var_50_4 = (var_50_2 - var_50_3 * 2) / #var_0_8.modes
	local var_50_5 = var_50_0 + var_50_3 + (arg_50_0 - 1) * var_50_4
	local var_50_6 = var_50_1 + var_0_8.PAD + var_0_8.TITLE_H - 2

	return var_50_5 + 2, var_50_6, var_50_4 - 4, var_0_8.TAB_H - 4
end

function var_0_8.configure(arg_51_0)
	var_0_9 = arg_51_0 or {}
end

local var_0_11
local var_0_12
local var_0_13

function var_0_8.hover(arg_52_0, arg_52_1)
	local var_52_0 = var_0_5.pointIn
	local var_52_1 = false

	var_0_8.btnHover = false
	var_0_8.hoverCell = nil
	var_0_8.hoverTab = nil
	var_0_8.hoverSpawn = nil
	var_0_8.hoverCash = false
	var_0_8.hoverUnlock = false
	var_0_8.hoverCan = false
	var_0_8.hoverEnd = false
	var_0_8.hoverTurbo = false
	var_0_8.hoverSupp = false
	var_0_8.hoverCatTab = nil

	if var_0_8.enabled then
		if var_0_8.showButton then
			local var_52_2, var_52_3, var_52_4, var_52_5 = var_0_8.btnRect()

			var_0_8.btnHover = var_52_0(arg_52_0, arg_52_1, var_52_2, var_52_3, var_52_4, var_52_5)

			if var_0_8.btnHover then
				var_52_1 = true
			end
		end

		if var_0_8.open then
			local var_52_6, var_52_7, var_52_8, var_52_9 = var_0_8.cashRect()

			if var_52_0(arg_52_0, arg_52_1, var_52_6, var_52_7, var_52_8, var_52_9) then
				var_0_8.hoverCash = true
				var_52_1 = true
			end

			local var_52_10, var_52_11, var_52_12, var_52_13 = var_0_8.unlockRect()

			if var_52_0(arg_52_0, arg_52_1, var_52_10, var_52_11, var_52_12, var_52_13) then
				var_0_8.hoverUnlock = true
				var_52_1 = true
			end

			local var_52_14, var_52_15, var_52_16, var_52_17 = var_0_8.canRect()

			if var_52_0(arg_52_0, arg_52_1, var_52_14, var_52_15, var_52_16, var_52_17) then
				var_0_8.hoverCan = true
				var_52_1 = true
			end

			local var_52_18, var_52_19, var_52_20, var_52_21 = var_0_8.endRect()

			if var_52_0(arg_52_0, arg_52_1, var_52_18, var_52_19, var_52_20, var_52_21) then
				var_0_8.hoverEnd = true
				var_52_1 = true
			end

			if var_52_0(arg_52_0, arg_52_1, var_0_8.turboRect()) then
				var_0_8.hoverTurbo = true
				var_52_1 = true
			end

			if var_52_0(arg_52_0, arg_52_1, var_0_8.suppRect()) then
				var_0_8.hoverSupp = true
				var_52_1 = true
			end

			for iter_52_0 = 1, #var_0_8.modes do
				local var_52_22, var_52_23, var_52_24, var_52_25 = var_0_8.tabRect(iter_52_0)

				if var_52_0(arg_52_0, arg_52_1, var_52_22, var_52_23, var_52_24, var_52_25) then
					var_0_8.hoverTab = iter_52_0
					var_52_1 = true
				end
			end

			for iter_52_1 = 1, var_0_8.catTabCount() do
				local var_52_26, var_52_27, var_52_28, var_52_29 = var_0_8.catTabRect(iter_52_1)

				if var_52_0(arg_52_0, arg_52_1, var_52_26, var_52_27, var_52_28, var_52_29) then
					var_0_8.hoverCatTab = iter_52_1
					var_52_1 = true
				end
			end

			if var_0_8.mode == "story" then
				for iter_52_2, iter_52_3 in ipairs((var_0_8.storyGrid())) do
					if iter_52_3.act and var_52_0(arg_52_0, arg_52_1, var_0_8.storyCellRect(iter_52_3)) then
						var_0_8.hoverCell = {
							iter_52_2,
							0
						}
						var_52_1 = true
					end
				end
			elseif var_0_8.mode == "fish" then
				for iter_52_4 = 1, #var_0_8.choices() do
					local var_52_30, var_52_31, var_52_32, var_52_33 = var_0_8.fishCellRect(iter_52_4)

					if var_52_0(arg_52_0, arg_52_1, var_52_30, var_52_31, var_52_32, var_52_33) then
						var_0_8.hoverCell = {
							iter_52_4,
							0
						}
						var_52_1 = true
					end
				end
			else
				for iter_52_5 = 1, #var_0_8.choices() do
					for iter_52_6 = 1, var_0_8.gridCols() do
						local var_52_34, var_52_35, var_52_36, var_52_37 = var_0_8.cellRect(iter_52_5, iter_52_6)

						if var_52_0(arg_52_0, arg_52_1, var_52_34, var_52_35, var_52_36, var_52_37) then
							var_0_8.hoverCell = {
								iter_52_5,
								iter_52_6
							}
							var_52_1 = true
						end
					end
				end
			end

			for iter_52_7 = 1, var_0_8.mode ~= "story" and #var_0_8.caseList() or 0 do
				local var_52_38, var_52_39, var_52_40, var_52_41 = var_0_8.spawnRect(iter_52_7)

				if var_52_0(arg_52_0, arg_52_1, var_52_38, var_52_39, var_52_40, var_52_41) then
					var_0_8.hoverSpawn = iter_52_7
					var_52_1 = true
				end
			end
		end
	end

	local var_52_42 = var_0_8.hoverCell and var_0_8.hoverCell[1] * 1000 + var_0_8.hoverCell[2] or nil

	if var_0_8.btnHover and not var_0_11 then
		var_0_7.playSfx(var_0_7.sounds.btnHover, true)
	end

	if var_0_8.hoverTab and var_0_8.hoverTab ~= var_0_12 then
		var_0_7.playSfx(var_0_7.sounds.btnHover, true)
	end

	if var_52_42 and var_52_42 ~= var_0_13 then
		var_0_7.playSfx(var_0_7.sounds.btnHover, true)
	end

	var_0_11, var_0_12, var_0_13 = var_0_8.btnHover, var_0_8.hoverTab, var_52_42

	return var_52_1
end

function var_0_8.toggle()
	var_0_8.open = not var_0_8.open

	if var_0_8.open then
		require("state").flagUnranked("dev panel")
	end

	var_0_7.playSfx(var_0_7.sounds.btnClick, true)
end

function var_0_8.click(arg_54_0, arg_54_1)
	local var_54_0 = var_0_5.pointIn

	if var_0_8.enabled then
		if var_0_8.showButton then
			local var_54_1, var_54_2, var_54_3, var_54_4 = var_0_8.btnRect()

			if var_54_0(arg_54_0, arg_54_1, var_54_1, var_54_2, var_54_3, var_54_4) then
				var_0_8.toggle()

				return true
			end
		end

		if var_0_8.open then
			local var_54_5, var_54_6, var_54_7, var_54_8 = var_0_8.cashRect()

			if var_54_0(arg_54_0, arg_54_1, var_54_5, var_54_6, var_54_7, var_54_8) then
				local var_54_9 = require("state")
				local var_54_10 = math.max(10000, var_54_9.cash)

				var_54_9.restoreWallet(var_54_9.cash + var_54_10, var_54_9.lifetimeEarned + var_54_10)
				require("save").snapshot()
				var_0_7.playSfx(var_0_7.sounds.sell, true)

				return true
			end

			local var_54_11, var_54_12, var_54_13, var_54_14 = var_0_8.unlockRect()

			if var_54_0(arg_54_0, arg_54_1, var_54_11, var_54_12, var_54_13, var_54_14) then
				var_0_8.unlockAll()
				var_0_7.playSfx(var_0_7.sounds.sell, true)

				return true
			end

			local var_54_15, var_54_16, var_54_17, var_54_18 = var_0_8.canRect()

			if var_54_0(arg_54_0, arg_54_1, var_54_15, var_54_16, var_54_17, var_54_18) then
				local var_54_19 = require("locker")

				var_54_19.grantCan(var_54_19.DEFAULT_CAN, 1)
				var_0_7.playSfx(var_0_7.sounds.sell, true)

				return true
			end

			local var_54_20, var_54_21, var_54_22, var_54_23 = var_0_8.endRect()

			if var_54_0(arg_54_0, arg_54_1, var_54_20, var_54_21, var_54_22, var_54_23) then
				var_0_8.markEnd()
				var_0_7.playSfx(var_0_7.sounds.sell, true)

				return true
			end

			if var_54_0(arg_54_0, arg_54_1, var_0_8.turboRect()) then
				var_0_8.toggleTurbo()

				return true
			end

			if var_54_0(arg_54_0, arg_54_1, var_0_8.suppRect()) then
				var_0_8.cycleSupporter()

				return true
			end

			for iter_54_0, iter_54_1 in ipairs(var_0_8.modes) do
				local var_54_24, var_54_25, var_54_26, var_54_27 = var_0_8.tabRect(iter_54_0)

				if var_54_0(arg_54_0, arg_54_1, var_54_24, var_54_25, var_54_26, var_54_27) then
					var_0_8.mode = iter_54_1

					var_0_7.playSfx(var_0_7.sounds.btnClick, true)

					return true
				end
			end

			for iter_54_2 = 1, var_0_8.catTabCount() do
				local var_54_28, var_54_29, var_54_30, var_54_31 = var_0_8.catTabRect(iter_54_2)

				if var_54_0(arg_54_0, arg_54_1, var_54_28, var_54_29, var_54_30, var_54_31) then
					var_0_8.caseTab = iter_54_2

					var_0_7.playSfx(var_0_7.sounds.btnClick, true)

					return true
				end
			end

			if var_0_8.mode == "story" then
				for iter_54_3, iter_54_4 in ipairs((var_0_8.storyGrid())) do
					if iter_54_4.act and var_54_0(arg_54_0, arg_54_1, var_0_8.storyCellRect(iter_54_4)) then
						iter_54_4.act()
						var_0_7.playSfx(var_0_7.sounds.btnClick, true)

						return true
					end
				end
			end

			if var_0_8.mode == "fish" then
				for iter_54_5, iter_54_6 in ipairs(var_0_8.choices()) do
					local var_54_32, var_54_33, var_54_34, var_54_35 = var_0_8.fishCellRect(iter_54_5)

					if var_54_0(arg_54_0, arg_54_1, var_54_32, var_54_33, var_54_34, var_54_35) then
						if iter_54_6.forced == "none" or iter_54_6.forced == var_0_8.forcedSpecies then
							var_0_8.forcedSpecies = nil
						else
							var_0_8.forcedSpecies = iter_54_6.forced
						end

						var_0_7.playSfx(var_0_7.sounds.btnClick, true)

						return true
					end
				end
			end

			for iter_54_7, iter_54_8 in ipairs(var_0_8.mode ~= "fish" and var_0_8.choices() or {}) do
				for iter_54_9 = 1, var_0_8.gridCols() do
					local var_54_36, var_54_37, var_54_38, var_54_39 = var_0_8.cellRect(iter_54_7, iter_54_9)

					if var_54_0(arg_54_0, arg_54_1, var_54_36, var_54_37, var_54_38, var_54_39) then
						if var_0_8.mode == "affix" then
							if iter_54_8.forced == "none" then
								var_0_8.forceNoAffix = not var_0_8.forceNoAffix
								var_0_8.checkedAffixes = {}
							else
								var_0_8.checkedAffixes[iter_54_8.forced.id] = not var_0_8.checkedAffixes[iter_54_8.forced.id] or nil
								var_0_8.forceNoAffix = false
							end
						elseif var_0_8.mode == "signature" then
							var_0_8.lastSignature = iter_54_8.forced
						elseif var_0_8.mode == "sticker" then
							if iter_54_8.forced == "none" then
								var_0_8.forceNoSticker = not var_0_8.forceNoSticker
								var_0_8.checkedStickers = {}
							else
								var_0_8.checkedStickers[iter_54_8.forced.id] = not var_0_8.checkedStickers[iter_54_8.forced.id] or nil
								var_0_8.forceNoSticker = false
							end
						elseif var_0_8.mode == "ticket" then
							var_0_8.lastTicket = iter_54_8.forced
						elseif var_0_8.mode == "prestige" then
							var_0_8.forcedPrestige = iter_54_8.forced
						elseif var_0_8.mode == "jackpot" then
							var_0_8.forcedJackpot = iter_54_8.forced
						end

						var_0_7.playSfx(var_0_7.sounds.btnClick, true)

						return true
					end
				end
			end

			for iter_54_10, iter_54_11 in ipairs(var_0_8.mode ~= "story" and var_0_8.caseList() or {}) do
				local var_54_40, var_54_41, var_54_42, var_54_43 = var_0_8.spawnRect(iter_54_10)

				if var_54_0(arg_54_0, arg_54_1, var_54_40, var_54_41, var_54_42, var_54_43) then
					local var_54_44

					for iter_54_12, iter_54_13 in ipairs(var_0_0.affixes) do
						if var_0_8.checkedAffixes[iter_54_13.id] then
							var_54_44 = var_54_44 or {}

							table.insert(var_54_44, iter_54_13)
						end
					end

					local var_54_45

					for iter_54_14, iter_54_15 in ipairs(var_0_3.stickers) do
						if var_0_8.checkedStickers[iter_54_15.id] then
							var_54_45 = var_54_45 or {}

							table.insert(var_54_45, iter_54_15)
						end
					end

					if var_0_9.spawn then
						var_0_9.spawn(iter_54_11, {
							free = true,
							forceAffixes = var_0_8.forceNoAffix and "none" or var_54_44,
							forceSignature = var_0_8.lastSignature,
							forceStickers = var_0_8.forceNoSticker and "none" or var_54_45,
							forceTicket = var_0_8.lastTicket,
							forcePrestige = var_0_8.forcedPrestige,
							forceJackpot = var_0_8.forcedJackpot,
							forceSpecies = var_0_8.forcedSpecies
						})
					end

					return true
				end
			end

			local var_54_46, var_54_47, var_54_48, var_54_49 = var_0_8.panelRect()

			if not var_54_0(arg_54_0, arg_54_1, var_54_46, var_54_47, var_54_48, var_54_49) then
				var_0_8.open = false
			end

			return true
		end
	end
end

function var_0_8.draw()
	local var_55_0 = var_0_7.fonts

	if var_0_8.enabled then
		if var_0_8.showButton then
			local var_55_1, var_55_2, var_55_3, var_55_4 = var_0_8.btnRect()

			var_0_5.setColor(var_0_5.INK_FILL, 0.95)
			love.graphics.rectangle("fill", var_55_1, var_55_2, var_55_3, var_55_4)
			math.randomseed(751)
			var_0_5.setInk(var_0_8.btnHover and 0.98 or 0.65)
			love.graphics.setLineWidth(var_0_8.btnHover and 2.6 or 2)
			var_0_6.sketchRect(var_55_1, var_55_2, var_55_3, var_55_4, 0.5, 2)
			love.graphics.setLineWidth(1.6)
			love.graphics.setFont(var_55_0.body)
			var_0_5.setInk(var_0_8.btnHover and 1 or 0.85)

			local var_55_5 = "DEV"

			love.graphics.print(var_55_5, var_55_1 + (var_55_3 - var_55_0.body:getWidth(var_55_5)) / 2, var_55_2 + (var_55_4 - var_55_0.body:getHeight()) / 2)
		end

		if var_0_8.open then
			local var_55_6, var_55_7, var_55_8, var_55_9 = var_0_8.panelRect()

			var_0_5.setColor(var_0_5.INK_FILL, 0.98)
			love.graphics.rectangle("fill", var_55_6, var_55_7, var_55_8, var_55_9)
			math.randomseed(7717)
			var_0_5.setInk(0.7)
			love.graphics.setLineWidth(2)
			var_0_6.sketchRect(var_55_6, var_55_7, var_55_8, var_55_9, 0.5, 2)
			love.graphics.setLineWidth(1.6)
			love.graphics.setFont(var_55_0.med)
			var_0_5.setInk(0.95)

			local var_55_10 = var_0_8.mode == "story" and "DEV STORY" or var_0_8.forcedSpecies and "DEV SPAWN: " .. var_0_8.forcedSpecies.name or "DEV SPAWN"
			local var_55_11 = var_0_8.suppRect() - 8 - (var_55_6 + var_0_8.PAD)

			love.graphics.printf(var_0_5.fitText(var_55_0.med, var_55_10, var_55_11), var_55_6 + var_0_8.PAD, var_55_7 + var_0_8.PAD - 4, var_55_8, "left")

			local var_55_12, var_55_13, var_55_14, var_55_15 = var_0_8.cashRect()

			var_0_5.setColor(var_0_5.INK_FILL, var_0_8.hoverCash and 1 or 0.6)
			love.graphics.rectangle("fill", var_55_12, var_55_13, var_55_14, var_55_15)
			math.randomseed(7790)
			var_0_5.setInk(var_0_8.hoverCash and 0.95 or 0.6)
			love.graphics.setLineWidth(1.6)
			var_0_6.sketchRect(var_55_12, var_55_13, var_55_14, var_55_15, 0.4, 1)
			love.graphics.setFont(var_55_0.tiny)
			love.graphics.setColor(1, 0.86, 0.4, var_0_8.hoverCash and 1 or 0.85)
			love.graphics.printf("+ CASH", var_55_12, var_55_13 + (var_55_15 - var_55_0.tiny:getHeight()) / 2, var_55_14, "center")

			local var_55_16, var_55_17, var_55_18, var_55_19 = var_0_8.unlockRect()

			var_0_5.setColor(var_0_5.INK_FILL, var_0_8.hoverUnlock and 1 or 0.6)
			love.graphics.rectangle("fill", var_55_16, var_55_17, var_55_18, var_55_19)
			math.randomseed(7795)
			var_0_5.setInk(var_0_8.hoverUnlock and 0.95 or 0.6)
			var_0_6.sketchRect(var_55_16, var_55_17, var_55_18, var_55_19, 0.4, 1)
			love.graphics.setColor(0.48, 0.86, 0.66, var_0_8.hoverUnlock and 1 or 0.85)
			love.graphics.printf("UNLOCK ALL", var_55_16, var_55_17 + (var_55_19 - var_55_0.tiny:getHeight()) / 2, var_55_18, "center")

			local var_55_20, var_55_21, var_55_22, var_55_23 = var_0_8.canRect()

			var_0_5.setColor(var_0_5.INK_FILL, var_0_8.hoverCan and 1 or 0.6)
			love.graphics.rectangle("fill", var_55_20, var_55_21, var_55_22, var_55_23)
			math.randomseed(7798)
			var_0_5.setInk(var_0_8.hoverCan and 0.95 or 0.6)
			var_0_6.sketchRect(var_55_20, var_55_21, var_55_22, var_55_23, 0.4, 1)
			love.graphics.setColor(1, 0.86, 0.4, var_0_8.hoverCan and 1 or 0.85)
			love.graphics.printf("+1 CAN", var_55_20, var_55_21 + (var_55_23 - var_55_0.tiny:getHeight()) / 2, var_55_22, "center")

			local var_55_24, var_55_25, var_55_26, var_55_27 = var_0_8.endRect()

			var_0_5.setColor(var_0_5.INK_FILL, var_0_8.hoverEnd and 1 or 0.6)
			love.graphics.rectangle("fill", var_55_24, var_55_25, var_55_26, var_55_27)
			math.randomseed(7799)
			var_0_5.setInk(var_0_8.hoverEnd and 0.95 or 0.6)
			var_0_6.sketchRect(var_55_24, var_55_25, var_55_26, var_55_27, 0.4, 1)
			love.graphics.setColor(0.92, 0.42, 0.42, var_0_8.hoverEnd and 1 or 0.85)
			love.graphics.printf("END", var_55_24, var_55_25 + (var_55_27 - var_55_0.tiny:getHeight()) / 2, var_55_26, "center")

			local var_55_28, var_55_29, var_55_30, var_55_31 = var_0_8.turboRect()
			local var_55_32 = var_0_8.turbo or var_0_8.hoverTurbo

			var_0_5.setColor(var_0_5.INK_FILL, var_55_32 and 1 or 0.6)
			love.graphics.rectangle("fill", var_55_28, var_55_29, var_55_30, var_55_31)
			math.randomseed(7801)
			var_0_5.setInk(var_55_32 and 0.95 or 0.6)
			love.graphics.setLineWidth(var_0_8.turbo and 2.4 or 1.6)
			var_0_6.sketchRect(var_55_28, var_55_29, var_55_30, var_55_31, 0.4, 1)
			love.graphics.setLineWidth(1.6)
			love.graphics.setColor(0.45, 0.82, 1, var_55_32 and 1 or 0.7)
			love.graphics.printf(var_0_8.turbo and "TURBO ON" or "TURBO", var_55_28, var_55_29 + (var_55_31 - var_55_0.tiny:getHeight()) / 2, var_55_30, "center")

			local var_55_33, var_55_34, var_55_35, var_55_36 = var_0_8.suppRect()
			local var_55_37 = require("steam").devSupporter ~= nil
			local var_55_38 = var_55_37 or var_0_8.hoverSupp

			var_0_5.setColor(var_0_5.INK_FILL, var_55_38 and 1 or 0.6)
			love.graphics.rectangle("fill", var_55_33, var_55_34, var_55_35, var_55_36)
			math.randomseed(7803)
			var_0_5.setInk(var_55_38 and 0.95 or 0.6)
			love.graphics.setLineWidth(var_55_37 and 2.4 or 1.6)
			var_0_6.sketchRect(var_55_33, var_55_34, var_55_35, var_55_36, 0.4, 1)
			love.graphics.setLineWidth(1.6)
			love.graphics.setColor(0.86, 0.62, 1, var_55_38 and 1 or 0.7)
			love.graphics.printf(var_0_8.suppLabel(), var_55_33, var_55_34 + (var_55_36 - var_55_0.tiny:getHeight()) / 2, var_55_35, "center")

			for iter_55_0, iter_55_1 in ipairs(var_0_8.modes) do
				local var_55_39, var_55_40, var_55_41, var_55_42 = var_0_8.tabRect(iter_55_0)
				local var_55_43 = var_0_8.mode == iter_55_1
				local var_55_44 = var_0_8.hoverTab == iter_55_0

				var_0_5.setColor(var_0_5.INK_FILL, (var_55_43 or var_55_44) and 1 or 0.6)
				love.graphics.rectangle("fill", var_55_39, var_55_40, var_55_41, var_55_42)
				math.randomseed(7760 + iter_55_0)
				var_0_5.setInk(var_55_43 and 0.98 or var_55_44 and 0.85 or 0.55)
				love.graphics.setLineWidth(var_55_43 and 2.4 or 1.6)
				var_0_6.sketchRect(var_55_39, var_55_40, var_55_41, var_55_42, 0.4, 1)
				love.graphics.setLineWidth(1.6)
				love.graphics.setFont(var_55_0.tiny)
				var_0_5.setInk(var_55_43 and 1 or 0.8)
				love.graphics.printf(iter_55_1:upper(), var_55_39, var_55_40 + (var_55_42 - var_55_0.tiny:getHeight()) / 2, var_55_41, "center")
			end

			for iter_55_2 = 1, var_0_8.catTabCount() do
				local var_55_45, var_55_46, var_55_47, var_55_48 = var_0_8.catTabRect(iter_55_2)
				local var_55_49 = var_0_8.caseTab == iter_55_2
				local var_55_50 = var_0_8.hoverCatTab == iter_55_2

				var_0_5.setColor(var_0_5.INK_FILL, (var_55_49 or var_55_50) and 1 or 0.6)
				love.graphics.rectangle("fill", var_55_45, var_55_46, var_55_47, var_55_48)
				math.randomseed(7780 + iter_55_2)
				var_0_5.setInk(var_55_49 and 0.98 or var_55_50 and 0.85 or 0.55)
				love.graphics.setLineWidth(var_55_49 and 2.4 or 1.6)
				var_0_6.sketchRect(var_55_45, var_55_46, var_55_47, var_55_48, 0.4, 1)
				love.graphics.setLineWidth(1.6)
				love.graphics.setFont(var_55_0.tiny)
				var_0_5.setInk(var_55_49 and 1 or 0.8)

				local var_55_51 = iter_55_2 == var_0_8.catTabCount() and "FAIR" or require("magazines").nameOf(iter_55_2) or "CAT " .. iter_55_2

				love.graphics.printf(var_55_51:sub(1, 4), var_55_45, var_55_46 + (var_55_48 - var_55_0.tiny:getHeight()) / 2, var_55_47, "center")
			end

			love.graphics.setFont(var_55_0.tiny)

			local var_55_52 = var_55_7 + var_0_8.PAD + var_0_8.TITLE_H + var_0_8.TAB_H + var_0_8.CATTAB_H

			if var_0_8.mode == "story" then
				var_0_5.setInk(0.7)
				love.graphics.printf("A PLAY CLOSES THE PANEL: CLICK THROUGH IT, ` TO COME BACK", var_55_6, var_55_52, var_55_8, "center")

				for iter_55_3, iter_55_4 in ipairs((var_0_8.storyGrid())) do
					local var_55_53, var_55_54, var_55_55, var_55_56 = var_0_8.storyCellRect(iter_55_4)
					local var_55_57 = var_55_54 + (var_55_56 - var_55_0.tiny:getHeight()) / 2

					if not iter_55_4.act then
						var_0_5.setInk(0.9)
						love.graphics.printf(iter_55_4.label, var_55_53, var_55_57, var_55_55, "left")
					else
						local var_55_58 = var_0_8.hoverCell and var_0_8.hoverCell[1] == iter_55_3

						var_0_5.setColor(var_0_5.INK_FILL, var_55_58 and 1 or iter_55_4.active and 0.85 or 0.6)
						love.graphics.rectangle("fill", var_55_53, var_55_54, var_55_55, var_55_56)
						math.randomseed(8900 + iter_55_3)

						if iter_55_4.active then
							love.graphics.setColor(1, 0.82, 0.36, var_55_58 and 1 or 0.95)
							love.graphics.setLineWidth(var_55_58 and 2.6 or 2)
						else
							var_0_5.setInk(var_55_58 and 0.98 or 0.55)
							love.graphics.setLineWidth(var_55_58 and 2.2 or 1.5)
						end

						var_0_6.sketchRect(var_55_53, var_55_54, var_55_55, var_55_56, 0.4, 1)
						love.graphics.setLineWidth(1.6)

						if iter_55_4.active then
							love.graphics.setColor(1, 0.82, 0.36, 1)
						else
							var_0_5.setInk(var_55_58 and 1 or 0.8)
						end

						love.graphics.printf(var_0_5.fitText(var_55_0.tiny, iter_55_4.label, var_55_55 - 12), var_55_53 + 6, var_55_57, var_55_55 - 12, iter_55_4.wide and "left" or "center")
					end
				end
			elseif var_0_8.mode == "fish" then
				var_0_5.setInk(0.7)
				love.graphics.printf("PICK A FISH, THEN A CAN'S SPAWN", var_55_6, var_55_52, var_55_8, "center")

				for iter_55_5, iter_55_6 in ipairs(var_0_8.choices()) do
					local var_55_59, var_55_60, var_55_61, var_55_62 = var_0_8.fishCellRect(iter_55_5)
					local var_55_63 = var_0_8.hoverCell and var_0_8.hoverCell[1] == iter_55_5
					local var_55_64 = iter_55_6.forced == "none" and not var_0_8.forcedSpecies or iter_55_6.forced == var_0_8.forcedSpecies

					var_0_5.setColor(var_0_5.INK_FILL, var_55_63 and 1 or var_55_64 and 0.85 or 0.6)
					love.graphics.rectangle("fill", var_55_59, var_55_60, var_55_61, var_55_62)
					math.randomseed(8600 + iter_55_5)

					if var_55_64 then
						love.graphics.setColor(1, 0.82, 0.36, var_55_63 and 1 or 0.95)
						love.graphics.setLineWidth(var_55_63 and 2.6 or 2)
					else
						var_0_5.setInk(var_55_63 and 0.98 or 0.55)
						love.graphics.setLineWidth(var_55_63 and 2.2 or 1.5)
					end

					var_0_6.sketchRect(var_55_59, var_55_60, var_55_61, var_55_62, 0.4, 1)
					love.graphics.setLineWidth(1.6)

					if var_55_64 then
						love.graphics.setColor(1, 0.82, 0.36, 1)
					else
						var_0_5.setInk(var_55_63 and 1 or 0.8)
					end

					love.graphics.printf(var_0_5.fitText(var_55_0.tiny, iter_55_6.name, var_55_61 - 6), var_55_59, var_55_60 + (var_55_62 - var_55_0.tiny:getHeight()) / 2, var_55_61, "center")
				end
			else
				for iter_55_7, iter_55_8 in ipairs(var_0_8.caseList()) do
					local var_55_65, var_55_66, var_55_67 = var_0_8.cellRect(1, iter_55_7)

					var_0_5.setInk(0.7)
					love.graphics.printf(iter_55_8.name, var_55_65, var_55_52, var_55_67, "center")
				end
			end

			for iter_55_9, iter_55_10 in ipairs(var_0_8.mode ~= "fish" and var_0_8.choices() or {}) do
				local var_55_68, var_55_69, var_55_70, var_55_71 = var_0_8.cellRect(iter_55_9, 1)
				local var_55_72 = var_0_8.mode == "affix" and var_55_0.body or var_55_0.tiny

				love.graphics.setFont(var_55_72)

				local var_55_73 = iter_55_10.color

				if var_55_73 then
					love.graphics.setColor(var_55_73[1], var_55_73[2], var_55_73[3], 1)
				else
					var_0_5.setInk(0.8)
				end

				love.graphics.printf(var_0_5.fitText(var_55_72, iter_55_10.name, var_0_8.LABEL_W - 6), var_55_6 + var_0_8.PAD, var_55_69 + (var_55_71 - var_55_72:getHeight()) / 2, var_0_8.LABEL_W - 6, "right")

				local var_55_74 = false

				if var_0_8.mode == "affix" then
					if iter_55_10.forced == "none" then
						var_55_74 = var_0_8.forceNoAffix
					else
						var_55_74 = var_0_8.checkedAffixes[iter_55_10.forced.id] or false
					end
				elseif var_0_8.mode == "prestige" then
					var_55_74 = iter_55_10.forced == var_0_8.forcedPrestige
				elseif var_0_8.mode == "jackpot" then
					var_55_74 = iter_55_10.forced == var_0_8.forcedJackpot
				elseif var_0_8.mode == "signature" then
					var_55_74 = iter_55_10.forced == var_0_8.lastSignature
				elseif var_0_8.mode == "sticker" then
					if iter_55_10.forced == "none" then
						var_55_74 = var_0_8.forceNoSticker
					else
						var_55_74 = var_0_8.checkedStickers[iter_55_10.forced.id] or false
					end
				elseif var_0_8.mode == "ticket" then
					var_55_74 = iter_55_10.forced == var_0_8.lastTicket
				end

				for iter_55_11 = 1, var_0_8.gridCols() do
					local var_55_75, var_55_76, var_55_77, var_55_78 = var_0_8.cellRect(iter_55_9, iter_55_11)
					local var_55_79 = var_0_8.hoverCell and var_0_8.hoverCell[1] == iter_55_9 and var_0_8.hoverCell[2] == iter_55_11

					if var_55_74 then
						var_0_5.setColor(var_0_5.INK_FILL, var_55_79 and 1 or 0.85)
					else
						var_0_5.setColor(var_0_5.INK_FILL, var_55_79 and 1 or 0.6)
					end

					love.graphics.rectangle("fill", var_55_75, var_55_76, var_55_77, var_55_78)
					math.randomseed(7800 + iter_55_9 * 19 + iter_55_11)

					if var_55_74 then
						love.graphics.setColor(1, 0.82, 0.36, var_55_79 and 1 or 0.95)
						love.graphics.setLineWidth(var_55_79 and 2.6 or 2)
					else
						var_0_5.setInk(var_55_79 and 0.98 or 0.55)
						love.graphics.setLineWidth(var_55_79 and 2.2 or 1.5)
					end

					var_0_6.sketchRect(var_55_75, var_55_76, var_55_77, var_55_78, 0.4, 1)
					love.graphics.setLineWidth(1.6)
					love.graphics.setFont(var_55_0.tiny)

					if var_55_74 then
						love.graphics.setColor(1, 0.82, 0.36, 1)
					else
						var_0_5.setInk(var_55_79 and 1 or 0.8)
					end

					love.graphics.printf(var_55_74 and "ON" or "—", var_55_75, var_55_76 + (var_55_78 - var_55_0.tiny:getHeight()) / 2, var_55_77, "center")
				end
			end

			love.graphics.setFont(var_55_0.body)
			var_0_5.setInk(0.85)

			if var_0_8.mode ~= "story" then
				local var_55_80, var_55_81 = var_0_8.spawnRect(1)

				love.graphics.printf("SPAWN", var_55_6 + var_0_8.PAD, var_55_81 + (var_0_8.CELL_H - 6 - var_55_0.body:getHeight()) / 2, var_0_8.LABEL_W - 6, "right")
			end

			for iter_55_12 = 1, var_0_8.mode ~= "story" and #var_0_8.caseList() or 0 do
				local var_55_82, var_55_83, var_55_84, var_55_85 = var_0_8.spawnRect(iter_55_12)
				local var_55_86 = var_0_8.hoverSpawn == iter_55_12

				var_0_5.setColor(var_0_5.INK_FILL, var_55_86 and 1 or 0.75)
				love.graphics.rectangle("fill", var_55_82, var_55_83, var_55_84, var_55_85)
				math.randomseed(8200 + iter_55_12)
				love.graphics.setColor(0.48, 0.86, 0.66, var_55_86 and 1 or 0.85)
				love.graphics.setLineWidth(var_55_86 and 2.6 or 2)
				var_0_6.sketchRect(var_55_82, var_55_83, var_55_84, var_55_85, 0.4, 1)
				love.graphics.setLineWidth(1.6)
				love.graphics.setFont(var_55_0.tiny)
				love.graphics.setColor(0.48, 0.86, 0.66, var_55_86 and 1 or 0.9)

				local var_55_87 = var_0_8.mode == "fish" and var_0_5.fitText(var_55_0.tiny, var_0_8.caseList()[iter_55_12].name, var_55_84 - 6) or "SPAWN"

				love.graphics.printf(var_55_87, var_55_82, var_55_83 + (var_55_85 - var_55_0.tiny:getHeight()) / 2, var_55_84, "center")
			end
		end

		if var_0_8.turbo and not var_0_8.open then
			local var_55_88, var_55_89 = var_0_4.dims()

			love.graphics.setFont(var_55_0.tiny)
			love.graphics.setColor(0.45, 0.82, 1, 0.85)
			love.graphics.printf("TURBO (F8)", 0, var_55_89 - 12 - var_55_0.tiny:getHeight(), var_55_88 - 12, "right")
		end
	end
end

return var_0_8
