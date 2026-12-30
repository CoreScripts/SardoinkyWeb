local var_0_0 = require("state")
local var_0_1 = require("fishlevels")
local var_0_2 = require("caselevels")
local var_0_3 = require("kvfile")
local var_0_4 = require("util")
local var_0_5 = require("slots")
local var_0_6 = {}

local function var_0_7()
	return var_0_5.path("run.txt")
end

local function var_0_8()
	return var_0_5.path("run.txt.tmp")
end

local var_0_9 = "eof=1"

function var_0_6.recoverTmp()
	local var_3_0 = love.filesystem.getInfo(var_0_8()) and love.filesystem.read(var_0_8())

	if not var_3_0 then
		return
	end

	if (var_3_0:sub(-#var_0_9 - 1) == "\n" .. var_0_9 or not var_0_6.exists()) and not love.filesystem.write(var_0_7(), var_3_0) then
		return
	end

	love.filesystem.remove(var_0_8())
end

local var_0_10 = 2
local var_0_11

function var_0_6.setRunProvider(arg_4_0)
	var_0_11 = arg_4_0
end

function var_0_6.clearBench()
	if var_0_11 and var_0_11.clear then
		var_0_11.clear()
	end
end

local var_0_12
local var_0_13 = false

function var_0_6.exists()
	return love.filesystem.getInfo(var_0_7()) ~= nil
end

function var_0_6.has()
	return var_0_12 ~= nil
end

function var_0_6.markInRun()
	var_0_13 = true
end

local var_0_14 = 1
local var_0_15 = false
local var_0_16 = -math.huge

function var_0_6.markDirty()
	var_0_15 = true
end

function var_0_6.flush()
	if var_0_15 then
		var_0_6.snapshot()
	end
end

function var_0_6.update()
	if var_0_15 and love.timer.getTime() - var_0_16 >= var_0_14 then
		var_0_6.snapshot()
	end
end

function var_0_6.leaveRun()
	var_0_13 = false
	var_0_15 = false
end

local var_0_17 = {
	fair_duckpond = "fair_prizebox",
	fair_candyfloss = "fair_prizebox",
	estate = "happyones",
	fair_prizetank = "fair_prizebox",
	deepend = "bytesize",
	riviera = "still_life",
	rarities = "saltycatch",
	reissue = "agedstock",
	blackmarket = "smugglers",
	coop = "goldies",
	jar = "verygoodfish",
	scraps = "bycatch"
}

function var_0_6.load()
	var_0_12 = nil

	var_0_6.recoverTmp()

	if not var_0_6.exists() then
		return false
	end

	local var_13_0 = love.filesystem.read(var_0_7())

	if not var_13_0 or var_13_0 == "" then
		return false
	end

	local var_13_1 = {}
	local var_13_2 = {}
	local var_13_3 = {}
	local var_13_4 = {}
	local var_13_5 = {
		queue = {},
		fishlevels = {},
		caselevels = {},
		granted = {}
	}

	local function var_13_6(arg_14_0, arg_14_1)
		return var_0_4.finite(arg_14_0, arg_14_1)
	end

	for iter_13_0, iter_13_1 in var_0_3.pairs(var_0_7()) do
		if iter_13_0 == "cash" then
			var_13_5.cash = var_13_6(iter_13_1, 0)
		elseif iter_13_0 == "lifetimeEarned" then
			var_13_5.lifetimeEarned = var_13_6(iter_13_1, 0)
		elseif iter_13_0 == "repClaimedTier" then
			var_13_5.repClaimedTier = var_13_6(iter_13_1, 0)
		elseif iter_13_0 == "pearls" then
			var_13_5.pearls = var_13_6(iter_13_1, 0)
		elseif iter_13_0 == "tickets" then
			var_13_5.tickets = var_13_6(iter_13_1, 0)
		elseif iter_13_0 == "vouchersSeen" then
			var_13_5.vouchersSeen = iter_13_1 == "1"
		elseif iter_13_0 == "voucherAt" then
			var_13_5.voucherAt = var_0_4.finite(iter_13_1)
		elseif iter_13_0 == "musselOwned" then
			var_13_5.musselOwned = iter_13_1 == "1"
		elseif iter_13_0 == "pickleLuck" then
			var_13_5.pickleLuck = var_13_6(iter_13_1, 0)
		elseif iter_13_0 == "frameOwned" then
			var_13_5.frameOwned = iter_13_1 == "1"
		elseif iter_13_0 == "tierlistOwned" then
			var_13_5.tierlistOwned = iter_13_1 == "1"
		elseif iter_13_0 == "framePos" then
			local var_13_7, var_13_8 = iter_13_1:match("^([^,]+),([^,]+)$")
			local var_13_9 = var_0_4.finite(var_13_7)
			local var_13_10 = var_0_4.finite(var_13_8)

			if var_13_9 and var_13_10 then
				var_13_5.framePos = {
					var_0_4.clamp(var_13_9, 0, 1),
					var_0_4.clamp(var_13_10, 0, 1)
				}
			end
		elseif iter_13_0:match("^framed%.%a+$") then
			local var_13_11 = iter_13_0:match("^framed%.(%a+)$")

			var_13_5.framed = var_13_5.framed or {}

			if var_13_11 == "value" or var_13_11 == "facing" then
				var_13_5.framed[var_13_11] = var_13_6(iter_13_1, var_13_11 == "facing" and 1 or var_13_11 == "value" and 0 or nil)
			elseif var_13_11 == "prestige" then
				var_13_5.framed.prestige = iter_13_1 == "1"
			elseif var_13_11 == "caseId" then
				var_13_5.framed.caseId = var_0_17[iter_13_1] or iter_13_1
			elseif var_13_11 == "species" or var_13_11 == "treatments" or var_13_11 == "signature" or var_13_11 == "stickers" then
				var_13_5.framed[var_13_11] = iter_13_1
			end
		elseif iter_13_0 == "playSeconds" then
			var_13_5.playSeconds = var_13_6(iter_13_1, 0)
		elseif iter_13_0 == "won" then
			var_13_5.won = iter_13_1 == "1"
		elseif iter_13_0 == "pieces" then
			var_13_5.pieces = var_13_6(iter_13_1, 0)
		elseif iter_13_0 == "sarduunMet" then
			var_13_5.sarduunMet = iter_13_1 == "1"
		elseif iter_13_0 == "wheelShown" then
			var_13_5.wheelShown = iter_13_1 == "1"
		elseif iter_13_0 == "shrimpTold" then
			var_13_5.shrimpTold = var_13_6(iter_13_1, -1)
		elseif iter_13_0 == "shrimpGone" then
			var_13_5.shrimpGone = iter_13_1 == "1"
		elseif iter_13_0 == "shrimpPunished" then
			var_13_5.shrimpPunished = iter_13_1 == "1"
		elseif iter_13_0 == "reviewGoal" then
			var_13_5.reviewGoal = var_13_6(iter_13_1, 0)
		elseif iter_13_0 == "reviewTurns" then
			var_13_5.reviewTurns = var_13_6(iter_13_1, 0)
		elseif iter_13_0 == "endingShown" then
			var_13_5.endingShown = iter_13_1 == "1"
		elseif iter_13_0 == "pearlSold" then
			var_13_5.pearlSold = iter_13_1 == "1"
		elseif iter_13_0 == "trenchBought" then
			var_13_5.trenchBought = iter_13_1 == "1"
		elseif iter_13_0 == "shrimpScared" then
			var_13_5.shrimpScared = iter_13_1 == "1"
		elseif iter_13_0 == "anglerScares" then
			var_13_5.anglerScares = iter_13_1 == "1"
		elseif iter_13_0 == "crustShown" then
			var_13_5.crustShown = iter_13_1 == "1"
		elseif iter_13_0 == "houseShown" then
			var_13_5.houseShown = iter_13_1 == "1"
		elseif iter_13_0 == "fiddleTold" then
			var_13_5.fiddleTold = var_13_6(iter_13_1, 0)
		elseif iter_13_0 == "legendShown" then
			var_13_5.legendShown = iter_13_1 == "1"
		elseif iter_13_0 == "johnRolled" then
			var_13_5.johnRolled = iter_13_1 == "1"
		elseif iter_13_0 == "johnTold" then
			var_13_5.johnTold = iter_13_1 == "1"
		elseif iter_13_0 == "barryRolled" then
			var_13_5.barryRolled = iter_13_1 == "1"
		elseif iter_13_0 == "barryTold" then
			var_13_5.barryTold = iter_13_1 == "1"
		elseif iter_13_0 == "scraperShown" then
			var_13_5.scraperShown = iter_13_1 == "1"
		elseif iter_13_0 == "companyTold" then
			var_13_5.companyTold = iter_13_1 == "1"
		elseif iter_13_0 == "shrimpRank" then
			local var_13_12 = var_13_6(iter_13_1, nil)

			var_13_5.shrimpRank = var_13_12 and math.max(0, math.floor(var_13_12)) or nil
		elseif iter_13_0 == "rankupShown" then
			var_13_5.rankupShown = iter_13_1 == "1"
		elseif iter_13_0 == "luckBuyShown" then
			var_13_5.luckBuyShown = iter_13_1 == "1"
		elseif iter_13_0 == "shrimpSaid" then
			var_13_5.shrimpSaid = iter_13_1
		elseif iter_13_0 == "emptyShown" then
			var_13_5.emptyShown = iter_13_1 == "1"
		elseif iter_13_0 == "firstEmptyShown" then
			var_13_5.firstEmptyShown = iter_13_1 == "1"
		elseif iter_13_0 == "unranked" then
			var_13_5.unranked = iter_13_1 == "1"
		elseif iter_13_0 == "stickers" then
			var_13_5.stickers = iter_13_1
		elseif iter_13_0 == "ladderVer" then
			var_13_5.ladderVer = var_13_6(iter_13_1, 1)
		elseif iter_13_0:match("^granted%.%d+$") then
			if iter_13_1 ~= "" then
				var_13_5.granted[#var_13_5.granted + 1] = iter_13_1
			end
		else
			local var_13_13, var_13_14 = iter_13_0:match("^can%.(%d+)%.(.+)$")
			local var_13_15 = var_13_13 and tonumber(var_13_13)

			if var_13_15 and var_13_14 then
				var_13_1[var_13_15] = var_13_1[var_13_15] or {}

				if var_13_14 == "caseId" then
					var_13_1[var_13_15].caseId = var_0_17[iter_13_1] or iter_13_1
				elseif var_13_14 == "x" then
					var_13_1[var_13_15].x = var_13_6(iter_13_1, 0)
				elseif var_13_14 == "y" then
					var_13_1[var_13_15].y = var_13_6(iter_13_1, 0)
				elseif var_13_14 == "rot" then
					var_13_1[var_13_15].rot = var_13_6(iter_13_1, 0)
				elseif var_13_14 == "opened" then
					var_13_1[var_13_15].opened = iter_13_1 == "1"
				elseif var_13_14 == "species" then
					var_13_1[var_13_15].species = iter_13_1
				elseif var_13_14 == "modifier" then
					var_13_1[var_13_15].modifier = iter_13_1
				elseif var_13_14 == "treatments" then
					var_13_1[var_13_15].treatments = iter_13_1
				elseif var_13_14 == "signature" then
					var_13_1[var_13_15].signature = iter_13_1
				elseif var_13_14 == "stickers" then
					var_13_1[var_13_15].stickers = iter_13_1
				elseif var_13_14 == "value" then
					var_13_1[var_13_15].value = var_13_6(iter_13_1, 0)
				elseif var_13_14 == "facing" then
					var_13_1[var_13_15].facing = var_13_6(iter_13_1, 1)
				elseif var_13_14 == "prestige" then
					var_13_1[var_13_15].prestige = iter_13_1 == "1"
				elseif var_13_14 == "double" then
					var_13_1[var_13_15].double = iter_13_1
				elseif var_13_14 == "primeProgress" then
					var_13_1[var_13_15].primeProgress = var_13_6(iter_13_1, 0)
				elseif var_13_14 == "clicksToPrime" then
					var_13_1[var_13_15].clicksToPrime = var_13_6(iter_13_1, nil)
				elseif var_13_14 == "primed" then
					var_13_1[var_13_15].primed = iter_13_1 == "1"
				elseif var_13_14 == "premium" then
					var_13_1[var_13_15].premium = iter_13_1 == "1"
				elseif var_13_14 == "machineOut" then
					var_13_1[var_13_15].machineOut = iter_13_1 == "1"
				elseif var_13_14 == "inOpener" then
					var_13_1[var_13_15].inOpener = iter_13_1 == "1"
				elseif var_13_14 == "inPrinter" then
					var_13_1[var_13_15].inPrinter = iter_13_1 == "1"
				elseif var_13_14 == "printed" then
					var_13_1[var_13_15].printed = iter_13_1 == "1"
				elseif var_13_14 == "setAside" then
					var_13_1[var_13_15].setAside = iter_13_1 == "1"
				elseif var_13_14 == "scraped" then
					var_13_1[var_13_15].scraped = iter_13_1 == "1"
				elseif var_13_14 == "crust" then
					var_13_1[var_13_15].crust = var_13_6(iter_13_1, nil)
				end
			else
				local var_13_16, var_13_17 = iter_13_0:match("^fishlvl%.(%d+)%.(%w+)$")
				local var_13_18 = var_13_16 and tonumber(var_13_16)

				if var_13_18 and var_13_17 then
					var_13_3[var_13_18] = var_13_3[var_13_18] or {}

					if var_13_17 == "name" then
						var_13_3[var_13_18].name = iter_13_1
					elseif var_13_17 == "level" then
						var_13_3[var_13_18].level = var_13_6(iter_13_1, 1)
					elseif var_13_17 == "xp" then
						var_13_3[var_13_18].xp = var_13_6(iter_13_1, 0)
					elseif var_13_17 == "caught" then
						var_13_3[var_13_18].caught = var_13_6(iter_13_1, 0)
					elseif var_13_17 == "new" then
						var_13_3[var_13_18].new = iter_13_1 == "1"
					elseif var_13_17 == "best" then
						var_13_3[var_13_18].best = var_13_6(iter_13_1, 0)
					elseif var_13_17 == "besttags" then
						var_13_3[var_13_18].bestTags = iter_13_1
					end
				else
					local var_13_19, var_13_20 = iter_13_0:match("^caselvl%.(%d+)%.(%w+)$")
					local var_13_21 = var_13_19 and tonumber(var_13_19)

					if var_13_21 and var_13_20 then
						var_13_4[var_13_21] = var_13_4[var_13_21] or {}

						if var_13_20 == "id" then
							var_13_4[var_13_21].id = var_0_17[iter_13_1] or iter_13_1
						elseif var_13_20 == "opened" then
							var_13_4[var_13_21].opened = var_13_6(iter_13_1, 0)
						elseif var_13_20 == "lvl" then
							var_13_4[var_13_21].lvl = var_13_6(iter_13_1, 0)
						elseif var_13_20 == "completed" then
							var_13_4[var_13_21].completed = iter_13_1 == "1"
						elseif var_13_20 == "emp" then
							var_13_4[var_13_21].emp = var_13_6(iter_13_1, 0)
						end
					end
				end
			end
		end
	end

	local var_13_22 = {}

	for iter_13_2 in pairs(var_13_1) do
		var_13_22[#var_13_22 + 1] = iter_13_2
	end

	table.sort(var_13_22)

	for iter_13_3, iter_13_4 in ipairs(var_13_22) do
		local var_13_23 = var_13_1[iter_13_4]

		if var_13_23.caseId == "fair_prizebox" then
			var_13_5.tickets = (var_13_5.tickets or 0) + 1
		elseif var_13_23.caseId then
			table.insert(var_13_5.queue, var_13_23)
		end
	end

	local var_13_24 = {}

	for iter_13_5 in pairs(var_13_3) do
		var_13_24[#var_13_24 + 1] = iter_13_5
	end

	table.sort(var_13_24)

	local var_13_25 = require("fish").idOf

	for iter_13_6, iter_13_7 in ipairs(var_13_24) do
		if var_13_3[iter_13_7].name then
			var_13_3[iter_13_7].name = var_13_25(var_13_3[iter_13_7].name) or var_13_3[iter_13_7].name
			var_13_5.fishlevels[#var_13_5.fishlevels + 1] = var_13_3[iter_13_7]
		end
	end

	local var_13_26 = {}

	for iter_13_8 in pairs(var_13_4) do
		var_13_26[#var_13_26 + 1] = iter_13_8
	end

	table.sort(var_13_26)

	for iter_13_9, iter_13_10 in ipairs(var_13_26) do
		if var_13_4[iter_13_10].id then
			var_13_5.caselevels[#var_13_5.caselevels + 1] = var_13_4[iter_13_10]
		end
	end

	var_0_12 = var_13_5

	return true
end

function var_0_6.applyRunState()
	if not var_0_12 then
		return
	end

	var_0_0.restoreWallet(var_0_12.cash or var_0_0.cash, var_0_12.lifetimeEarned or var_0_0.lifetimeEarned)

	if var_0_12.unranked then
		var_0_0.flagUnranked("saved flag")
	end

	if var_0_12.repClaimedTier then
		var_0_0.repClaimedTier = var_0_12.repClaimedTier
	end

	if var_0_12.pearls then
		var_0_0.pearls = var_0_12.pearls
	end

	if var_0_12.tickets then
		var_0_0.tickets = var_0_12.tickets
	end

	var_0_0.vouchersSeen = var_0_12.vouchersSeen == true or var_0_12.wheelShown == true or (var_0_0.tickets or 0) > 0
	var_0_0.voucherAt = var_0_12.voucherAt
	var_0_0.musselOwned = var_0_12.musselOwned == true or require("upgrades").legacyMussel == true

	if var_0_0.musselOwned and not var_0_12.musselOwned then
		var_0_6.markDirty()
	end

	var_0_0.pickleLuck = math.max(0, math.floor(var_0_12.pickleLuck or 0))
	var_0_0.frameOwned = var_0_12.frameOwned == true

	if var_0_12.tierlistOwned == nil then
		var_0_0.tierlistOwned = require("tierlist").legacyOwned()
	else
		var_0_0.tierlistOwned = var_0_12.tierlistOwned
	end

	var_0_0.framePos = var_0_12.framePos
	var_0_0.framed = var_0_12.framed and var_0_12.framed.species and var_0_12.framed or nil

	if var_0_12.playSeconds then
		var_0_0.playSeconds = var_0_12.playSeconds
	end

	require("magazines").migratePieceGates(math.max(math.floor(var_0_12.pieces or 0), var_0_12.won and 1 or 0))

	var_0_0.sarduunMet = var_0_12.sarduunMet == true
	var_0_0.wheelShown = var_0_12.wheelShown == true
	var_0_0.shrimpTold = var_0_4.clamp(math.floor(var_0_12.shrimpTold or -1), -1, 0)
	var_0_0.shrimpGone = var_0_12.shrimpGone == true
	var_0_0.shrimpPunished = var_0_12.shrimpPunished == true
	var_0_0.reviewGoal = math.max(0, math.floor(var_0_12.reviewGoal or 0))
	var_0_0.reviewTurns = var_0_4.clamp(math.floor(var_0_12.reviewTurns or 0), 0, math.max(0, var_0_0.reviewGoal - 1))
	var_0_0.endingShown = var_0_12.endingShown == true
	var_0_0.pearlSold = var_0_12.pearlSold == true
	var_0_0.trenchBought = var_0_12.trenchBought == true

	for iter_15_0, iter_15_1 in ipairs(var_0_12.queue or {}) do
		if iter_15_1.caseId == "trench" then
			var_0_0.trenchBought = true
		end
	end

	var_0_0.shrimpScared = var_0_12.shrimpScared == true
	var_0_0.anglerScares = var_0_12.anglerScares
	var_0_0.crustShown = var_0_12.crustShown == true
	var_0_0.houseShown = var_0_12.houseShown == true
	var_0_0.fiddleTold = var_0_4.clamp(math.floor(var_0_12.fiddleTold or 0), 0, 3)
	var_0_0.legendShown = var_0_12.legendShown == true
	var_0_0.johnRolled = var_0_12.johnRolled == true
	var_0_0.johnTold = var_0_12.johnTold == true
	var_0_0.barryRolled = var_0_12.barryRolled == true
	var_0_0.barryTold = var_0_12.barryTold == true
	var_0_0.scraperShown = var_0_12.scraperShown == true or var_0_12.scraperShown == nil and var_0_12.crustShown == true
	var_0_0.companyTold = var_0_12.companyTold == true
	var_0_0.shrimpRank = var_0_12.shrimpRank
	var_0_0.rankupShown = var_0_12.rankupShown == true
	var_0_0.luckBuyShown = var_0_12.luckBuyShown == true
	var_0_0.shrimpSaid = {}

	for iter_15_2 in (var_0_12.shrimpSaid or ""):gmatch("[^,]+") do
		var_0_0.shrimpSaid[iter_15_2] = true
	end

	var_0_0.emptyShown = var_0_12.emptyShown == true
	var_0_0.firstEmptyShown = var_0_12.firstEmptyShown == true or var_0_0.emptyShown
	var_0_0.grantedFeatures = {}

	for iter_15_3, iter_15_4 in ipairs(var_0_12.granted or {}) do
		var_0_0.grantFeature(iter_15_4)
	end

	if (var_0_12.ladderVer or 1) < 2 and (var_0_0.repClaimedTier or 0) >= 1 then
		var_0_0.grantFeature("collection")
	end

	var_0_1.restore(var_0_12.fishlevels or {})
	var_0_1.restoreStickers(var_0_12.stickers)
	var_0_2.restore(var_0_12.caselevels or {})
end

function var_0_6.consumeQueue()
	if not var_0_12 then
		return nil
	end

	return var_0_12.queue or {}
end

function var_0_6.snapshot()
	var_0_15 = false
	var_0_16 = love.timer.getTime()

	var_0_0.checkWallet()

	local var_17_0 = var_0_12 and var_0_12.queue or {}

	if var_0_11 and var_0_11.snapshotQueue then
		var_17_0 = var_0_11.snapshotQueue() or {}
	end

	local var_17_1 = var_0_1.serialize()
	local var_17_2 = var_0_1.serializeStickers()
	local var_17_3 = var_0_2.serialize()
	local var_17_4 = {}

	for iter_17_0 in pairs(var_0_0.grantedFeatures or {}) do
		var_17_4[#var_17_4 + 1] = iter_17_0
	end

	table.sort(var_17_4)

	local var_17_5 = {}

	for iter_17_1 in pairs(var_0_0.shrimpSaid or {}) do
		var_17_5[#var_17_5 + 1] = iter_17_1
	end

	table.sort(var_17_5)

	var_0_12 = {
		cash = var_0_0.cash,
		lifetimeEarned = var_0_0.lifetimeEarned,
		repClaimedTier = var_0_0.repClaimedTier,
		pearls = var_0_0.pearls,
		tickets = var_0_0.tickets,
		vouchersSeen = var_0_0.vouchersSeen,
		voucherAt = var_0_0.voucherAt,
		musselOwned = var_0_0.musselOwned,
		pickleLuck = var_0_0.pickleLuck,
		frameOwned = var_0_0.frameOwned,
		tierlistOwned = var_0_0.tierlistOwned,
		framePos = var_0_0.framePos,
		framed = var_0_0.framed,
		playSeconds = var_0_0.playSeconds,
		sarduunMet = var_0_0.sarduunMet,
		wheelShown = var_0_0.wheelShown,
		shrimpTold = var_0_0.shrimpTold,
		shrimpGone = var_0_0.shrimpGone,
		shrimpPunished = var_0_0.shrimpPunished,
		reviewGoal = var_0_0.reviewGoal,
		reviewTurns = var_0_0.reviewTurns,
		endingShown = var_0_0.endingShown,
		pearlSold = var_0_0.pearlSold,
		trenchBought = var_0_0.trenchBought,
		shrimpScared = var_0_0.shrimpScared,
		anglerScares = var_0_0.anglerScares,
		crustShown = var_0_0.crustShown,
		houseShown = var_0_0.houseShown,
		fiddleTold = var_0_0.fiddleTold,
		legendShown = var_0_0.legendShown,
		johnRolled = var_0_0.johnRolled,
		johnTold = var_0_0.johnTold,
		barryRolled = var_0_0.barryRolled,
		barryTold = var_0_0.barryTold,
		scraperShown = var_0_0.scraperShown,
		companyTold = var_0_0.companyTold,
		shrimpRank = var_0_0.shrimpRank,
		rankupShown = var_0_0.rankupShown,
		luckBuyShown = var_0_0.luckBuyShown,
		shrimpSaid = table.concat(var_17_5, ","),
		emptyShown = var_0_0.emptyShown,
		firstEmptyShown = var_0_0.firstEmptyShown,
		unranked = var_0_0.unranked,
		queue = var_17_0,
		fishlevels = var_17_1,
		stickers = var_17_2,
		caselevels = var_17_3,
		granted = var_17_4,
		ladderVer = var_0_10
	}

	local var_17_6 = {
		"cash=" .. tostring(var_0_12.cash or 0),
		"lifetimeEarned=" .. tostring(var_0_12.lifetimeEarned or 0),
		"repClaimedTier=" .. tostring(var_0_12.repClaimedTier or 0),
		"pearls=" .. tostring(var_0_12.pearls or 0),
		"tickets=" .. tostring(var_0_12.tickets or 0),
		"vouchersSeen=" .. (var_0_12.vouchersSeen and "1" or "0"),
		"musselOwned=" .. (var_0_12.musselOwned and "1" or "0"),
		"tierlistOwned=" .. (var_0_12.tierlistOwned and "1" or "0"),
		"playSeconds=" .. tostring(math.floor(var_0_12.playSeconds or 0)),
		"sarduunMet=" .. (var_0_12.sarduunMet and "1" or "0"),
		"wheelShown=" .. (var_0_12.wheelShown and "1" or "0"),
		"shrimpTold=" .. tostring(math.floor(var_0_12.shrimpTold or -1)),
		"shrimpGone=" .. (var_0_12.shrimpGone and "1" or "0"),
		"shrimpPunished=" .. (var_0_12.shrimpPunished and "1" or "0"),
		"reviewGoal=" .. tostring(math.floor(var_0_12.reviewGoal or 0)),
		"reviewTurns=" .. tostring(math.floor(var_0_12.reviewTurns or 0)),
		"endingShown=" .. (var_0_12.endingShown and "1" or "0"),
		"pearlSold=" .. (var_0_12.pearlSold and "1" or "0"),
		"trenchBought=" .. (var_0_12.trenchBought and "1" or "0"),
		"shrimpScared=" .. (var_0_12.shrimpScared and "1" or "0"),
		"crustShown=" .. (var_0_12.crustShown and "1" or "0"),
		"houseShown=" .. (var_0_12.houseShown and "1" or "0"),
		"fiddleTold=" .. tostring(math.floor(var_0_12.fiddleTold or 0)),
		"legendShown=" .. (var_0_12.legendShown and "1" or "0"),
		"johnRolled=" .. (var_0_12.johnRolled and "1" or "0"),
		"johnTold=" .. (var_0_12.johnTold and "1" or "0"),
		"barryRolled=" .. (var_0_12.barryRolled and "1" or "0"),
		"barryTold=" .. (var_0_12.barryTold and "1" or "0"),
		"scraperShown=" .. (var_0_12.scraperShown and "1" or "0"),
		"companyTold=" .. (var_0_12.companyTold and "1" or "0"),
		"rankupShown=" .. (var_0_12.rankupShown and "1" or "0"),
		"luckBuyShown=" .. (var_0_12.luckBuyShown and "1" or "0"),
		"emptyShown=" .. (var_0_12.emptyShown and "1" or "0"),
		"firstEmptyShown=" .. (var_0_12.firstEmptyShown and "1" or "0"),
		"stickers=" .. (var_0_12.stickers or ""),
		"ladderVer=" .. tostring(var_0_10)
	}

	if var_0_12.unranked then
		var_17_6[#var_17_6 + 1] = "unranked=1"
	end

	if (var_0_12.pickleLuck or 0) > 0 then
		var_17_6[#var_17_6 + 1] = "pickleLuck=" .. tostring(math.floor(var_0_12.pickleLuck))
	end

	if var_0_12.voucherAt then
		var_17_6[#var_17_6 + 1] = "voucherAt=" .. tostring(math.floor(var_0_12.voucherAt))
	end

	if var_0_12.shrimpRank then
		var_17_6[#var_17_6 + 1] = "shrimpRank=" .. tostring(math.floor(var_0_12.shrimpRank))
	end

	if var_0_12.shrimpSaid and var_0_12.shrimpSaid ~= "" then
		var_17_6[#var_17_6 + 1] = "shrimpSaid=" .. var_0_12.shrimpSaid
	end

	if var_0_12.anglerScares ~= nil then
		var_17_6[#var_17_6 + 1] = "anglerScares=" .. (var_0_12.anglerScares and "1" or "0")
	end

	if var_0_12.frameOwned then
		var_17_6[#var_17_6 + 1] = "frameOwned=1"
	end

	local var_17_7 = var_0_12.framePos

	if var_17_7 then
		var_17_6[#var_17_6 + 1] = string.format("framePos=%.4f,%.4f", var_17_7[1], var_17_7[2])
	end

	local var_17_8 = var_0_12.framed

	if var_17_8 and var_17_8.species then
		var_17_6[#var_17_6 + 1] = "framed.species=" .. var_17_8.species

		if var_17_8.caseId then
			var_17_6[#var_17_6 + 1] = "framed.caseId=" .. var_17_8.caseId
		end

		if var_17_8.treatments and var_17_8.treatments ~= "" then
			var_17_6[#var_17_6 + 1] = "framed.treatments=" .. var_17_8.treatments
		end

		if var_17_8.signature and var_17_8.signature ~= "" then
			var_17_6[#var_17_6 + 1] = "framed.signature=" .. var_17_8.signature
		end

		if var_17_8.stickers and var_17_8.stickers ~= "" then
			var_17_6[#var_17_6 + 1] = "framed.stickers=" .. var_17_8.stickers
		end

		var_17_6[#var_17_6 + 1] = string.format("framed.value=%.0f", var_17_8.value or 0)
		var_17_6[#var_17_6 + 1] = string.format("framed.facing=%d", var_17_8.facing or 1)

		if var_17_8.prestige then
			var_17_6[#var_17_6 + 1] = "framed.prestige=1"
		end
	end

	for iter_17_2, iter_17_3 in ipairs(var_17_4) do
		var_17_6[#var_17_6 + 1] = string.format("granted.%d=%s", iter_17_2, iter_17_3)
	end

	for iter_17_4, iter_17_5 in ipairs(var_17_1) do
		var_17_6[#var_17_6 + 1] = string.format("fishlvl.%d.name=%s", iter_17_4, iter_17_5.name or "")
		var_17_6[#var_17_6 + 1] = string.format("fishlvl.%d.level=%d", iter_17_4, iter_17_5.level or 1)
		var_17_6[#var_17_6 + 1] = string.format("fishlvl.%d.xp=%d", iter_17_4, iter_17_5.xp or 0)
		var_17_6[#var_17_6 + 1] = string.format("fishlvl.%d.caught=%d", iter_17_4, iter_17_5.caught or 0)

		if iter_17_5.new then
			var_17_6[#var_17_6 + 1] = string.format("fishlvl.%d.new=1", iter_17_4)
		end

		if iter_17_5.best and iter_17_5.best > 0 then
			var_17_6[#var_17_6 + 1] = string.format("fishlvl.%d.best=%.0f", iter_17_4, iter_17_5.best)

			if iter_17_5.bestTags then
				var_17_6[#var_17_6 + 1] = string.format("fishlvl.%d.besttags=%s", iter_17_4, iter_17_5.bestTags)
			end
		end
	end

	for iter_17_6, iter_17_7 in ipairs(var_17_3) do
		var_17_6[#var_17_6 + 1] = string.format("caselvl.%d.id=%s", iter_17_6, iter_17_7.id or "")
		var_17_6[#var_17_6 + 1] = string.format("caselvl.%d.opened=%d", iter_17_6, iter_17_7.opened or 0)

		if iter_17_7.lvl then
			var_17_6[#var_17_6 + 1] = string.format("caselvl.%d.lvl=%d", iter_17_6, iter_17_7.lvl)
		end

		if iter_17_7.completed then
			var_17_6[#var_17_6 + 1] = string.format("caselvl.%d.completed=1", iter_17_6)
		end

		if (iter_17_7.emp or 0) > 0 then
			var_17_6[#var_17_6 + 1] = string.format("caselvl.%d.emp=%d", iter_17_6, iter_17_7.emp)
		end
	end

	for iter_17_8, iter_17_9 in ipairs(var_17_0) do
		var_17_6[#var_17_6 + 1] = string.format("can.%d.caseId=%s", iter_17_8, iter_17_9.caseId)
		var_17_6[#var_17_6 + 1] = string.format("can.%d.x=%.2f", iter_17_8, iter_17_9.x or 0)
		var_17_6[#var_17_6 + 1] = string.format("can.%d.y=%.2f", iter_17_8, iter_17_9.y or 0)
		var_17_6[#var_17_6 + 1] = string.format("can.%d.rot=%.4f", iter_17_8, iter_17_9.rot or 0)

		if iter_17_9.premium then
			var_17_6[#var_17_6 + 1] = string.format("can.%d.premium=1", iter_17_8)
		end

		if iter_17_9.machineOut then
			var_17_6[#var_17_6 + 1] = string.format("can.%d.machineOut=1", iter_17_8)
		end

		if iter_17_9.inOpener then
			var_17_6[#var_17_6 + 1] = string.format("can.%d.inOpener=1", iter_17_8)
		end

		if iter_17_9.inPrinter then
			var_17_6[#var_17_6 + 1] = string.format("can.%d.inPrinter=1", iter_17_8)
		end

		if iter_17_9.printed then
			var_17_6[#var_17_6 + 1] = string.format("can.%d.printed=1", iter_17_8)
		end

		if iter_17_9.setAside then
			var_17_6[#var_17_6 + 1] = string.format("can.%d.setAside=1", iter_17_8)
		end

		if iter_17_9.scraped then
			var_17_6[#var_17_6 + 1] = string.format("can.%d.scraped=1", iter_17_8)
		end

		if iter_17_9.crust then
			var_17_6[#var_17_6 + 1] = string.format("can.%d.crust=%d", iter_17_8, iter_17_9.crust)
		end

		if iter_17_9.opened then
			var_17_6[#var_17_6 + 1] = string.format("can.%d.opened=1", iter_17_8)
			var_17_6[#var_17_6 + 1] = string.format("can.%d.species=%s", iter_17_8, iter_17_9.species or "")

			if iter_17_9.modifier and iter_17_9.modifier ~= "" then
				var_17_6[#var_17_6 + 1] = string.format("can.%d.modifier=%s", iter_17_8, iter_17_9.modifier)
			end

			if iter_17_9.treatments and iter_17_9.treatments ~= "" then
				var_17_6[#var_17_6 + 1] = string.format("can.%d.treatments=%s", iter_17_8, iter_17_9.treatments)
			end

			if iter_17_9.signature and iter_17_9.signature ~= "" then
				var_17_6[#var_17_6 + 1] = string.format("can.%d.signature=%s", iter_17_8, iter_17_9.signature)
			end

			if iter_17_9.stickers and iter_17_9.stickers ~= "" then
				var_17_6[#var_17_6 + 1] = string.format("can.%d.stickers=%s", iter_17_8, iter_17_9.stickers)
			end

			var_17_6[#var_17_6 + 1] = string.format("can.%d.value=%.0f", iter_17_8, iter_17_9.value or 0)
			var_17_6[#var_17_6 + 1] = string.format("can.%d.facing=%d", iter_17_8, iter_17_9.facing or 1)

			if iter_17_9.prestige then
				var_17_6[#var_17_6 + 1] = string.format("can.%d.prestige=1", iter_17_8)
			end

			if iter_17_9.double then
				var_17_6[#var_17_6 + 1] = string.format("can.%d.double=%s", iter_17_8, iter_17_9.double)
			end
		elseif iter_17_9.primeProgress and iter_17_9.primeProgress > 0 then
			var_17_6[#var_17_6 + 1] = string.format("can.%d.primeProgress=%.4f", iter_17_8, iter_17_9.primeProgress)

			if iter_17_9.clicksToPrime then
				var_17_6[#var_17_6 + 1] = string.format("can.%d.clicksToPrime=%d", iter_17_8, iter_17_9.clicksToPrime)
			end

			if iter_17_9.primed then
				var_17_6[#var_17_6 + 1] = string.format("can.%d.primed=1", iter_17_8)
			end
		end
	end

	var_17_6[#var_17_6 + 1] = var_0_9

	local var_17_9, var_17_10 = var_0_3.write(var_0_8(), var_17_6)

	if not var_17_9 then
		print("save.snapshot: write failed: " .. tostring(var_17_10))

		return
	end

	local var_17_11, var_17_12 = var_0_3.write(var_0_7(), var_17_6)
	local var_17_13 = var_17_12

	if not var_17_11 then
		print("save.snapshot: write failed: " .. tostring(var_17_13))

		return
	end

	love.filesystem.remove(var_0_8())
end

function var_0_6.snapshotIfInRun()
	if var_0_13 then
		var_0_6.snapshot()
	end
end

function var_0_6.clear()
	var_0_12 = nil
	var_0_15 = false

	love.filesystem.remove(var_0_7())
	love.filesystem.remove(var_0_8())
end

function var_0_6.wipeRun()
	require("upgrades").reset()
	var_0_6.clear()
	var_0_6.clearBench()
	require("deco").resetRun()
	require("magazines").resetRun()
	var_0_0.reset()
end

return var_0_6
