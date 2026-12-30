local var_0_0 = {}
local var_0_1 = {}

function var_0_0.onChange(arg_1_0)
	var_0_1[#var_0_1 + 1] = arg_1_0
end

local function var_0_2(arg_2_0)
	for iter_2_0, iter_2_1 in ipairs(var_0_1) do
		iter_2_1(arg_2_0)
	end
end

local var_0_3 = 0
local var_0_4 = {
	0,
	0,
	0,
	0
}
local var_0_5

local function var_0_6(arg_3_0, arg_3_1)
	var_0_5 = var_0_5 or love.math.newRandomGenerator(os.time())

	local var_3_0 = var_0_5:random(1, 1073741824)
	local var_3_1 = var_0_5:random(1, 1073741824)

	var_0_4[1], var_0_4[2], var_0_4[3], var_0_4[4] = arg_3_0 + var_3_0, var_3_0, arg_3_1 + var_3_1, var_3_1
end

local function var_0_7()
	return var_0_4[1] - var_0_4[2], var_0_4[3] - var_0_4[4]
end

function var_0_0.reset()
	var_0_0.cash = var_0_3
	var_0_0.lifetimeEarned = 0

	var_0_6(var_0_0.cash, var_0_0.lifetimeEarned)

	var_0_0.unranked = false
	var_0_0.repClaimedTier = 0
	var_0_0.pearls = 0
	var_0_0.tickets = 0
	var_0_0.vouchersSeen = false
	var_0_0.voucherAt = nil
	var_0_0.musselOwned = false
	var_0_0.pickleLuck = 0
	var_0_0.frameOwned = false
	var_0_0.framed = nil
	var_0_0.framePos = nil
	var_0_0.tierlistOwned = false
	var_0_0.playSeconds = 0
	var_0_0.sarduunMet = false
	var_0_0.wheelShown = false
	var_0_0.shrimpTold = -1
	var_0_0.shrimpGone = false
	var_0_0.shrimpPunished = false
	var_0_0.reviewGoal = 0
	var_0_0.reviewTurns = 0
	var_0_0.endingShown = false
	var_0_0.pearlSold = false
	var_0_0.trenchBought = false
	var_0_0.shrimpScared = false
	var_0_0.anglerScares = nil
	var_0_0.crustShown = false
	var_0_0.houseShown = false
	var_0_0.legendShown = false
	var_0_0.fiddleTold = 0
	var_0_0.johnRolled = false
	var_0_0.johnTold = false
	var_0_0.barryRolled = false
	var_0_0.barryTold = false
	var_0_0.scraperShown = false
	var_0_0.companyTold = false
	var_0_0.shrimpRank = nil
	var_0_0.rankupShown = false
	var_0_0.luckBuyShown = false
	var_0_0.shrimpSaid = {}
	var_0_0.emptyShown = false
	var_0_0.firstEmptyShown = false
	var_0_0.grantedFeatures = {}

	require("fishlevels").reset()
	require("caselevels").reset()
end

function var_0_0.tickPlay(arg_6_0)
	var_0_0.playSeconds = (var_0_0.playSeconds or 0) + (arg_6_0 or 0)
end

function var_0_0.canAfford(arg_7_0)
	return arg_7_0 <= var_0_0.cash
end

function var_0_0.spend(arg_8_0)
	var_0_0.cash = var_0_0.cash - arg_8_0

	local var_8_0, var_8_1 = var_0_7()

	var_0_6(var_8_0 - arg_8_0, var_8_1)
	var_0_2({
		type = "spend",
		amount = arg_8_0
	})
end

function var_0_0.earn(arg_9_0)
	var_0_0.cash = var_0_0.cash + arg_9_0
	var_0_0.lifetimeEarned = var_0_0.lifetimeEarned + arg_9_0

	local var_9_0, var_9_1 = var_0_7()

	var_0_6(var_9_0 + arg_9_0, var_9_1 + arg_9_0)
	var_0_2({
		type = "earn",
		amount = arg_9_0
	})
end

function var_0_0.flagUnranked(arg_10_0)
	if not var_0_0.unranked then
		print("[rank] run flagged: " .. tostring(arg_10_0))
	end

	var_0_0.unranked = true
end

function var_0_0.restoreWallet(arg_11_0, arg_11_1)
	var_0_0.cash, var_0_0.lifetimeEarned = arg_11_0, arg_11_1

	var_0_6(arg_11_0, arg_11_1)
end

local function var_0_8(arg_12_0, arg_12_1)
	return math.abs(arg_12_0 - arg_12_1) <= 0.5 + 1e-09 * math.max(math.abs(arg_12_0), math.abs(arg_12_1))
end

function var_0_0.checkWallet()
	local var_13_0, var_13_1 = var_0_7()

	if var_0_8(var_13_0, var_0_0.cash) and var_0_8(var_13_1, var_0_0.lifetimeEarned) then
		var_0_6(var_0_0.cash, var_0_0.lifetimeEarned)
	else
		var_0_0.flagUnranked("wallet changed outside earn/spend")
	end
end

function var_0_0.earnPearls(arg_14_0)
	var_0_0.pearls = (var_0_0.pearls or 0) + (arg_14_0 or 0)

	var_0_2({
		type = "pearls",
		amount = arg_14_0 or 0
	})
end

function var_0_0.earnTickets(arg_15_0)
	var_0_0.tickets = (var_0_0.tickets or 0) + (arg_15_0 or 0)

	if (arg_15_0 or 0) > 0 then
		var_0_0.vouchersSeen = true
	end

	var_0_2({
		type = "tickets",
		amount = arg_15_0 or 0
	})
end

function var_0_0.spendTicket()
	if (var_0_0.tickets or 0) < 1 then
		return false
	end

	var_0_0.tickets = var_0_0.tickets - 1

	var_0_2({
		amount = -1,
		type = "tickets"
	})

	return true
end

function var_0_0.canAffordPearls(arg_17_0)
	return (var_0_0.pearls or 0) >= (arg_17_0 or 0)
end

function var_0_0.spendPearls(arg_18_0)
	arg_18_0 = arg_18_0 or 0

	if not var_0_0.canAffordPearls(arg_18_0) then
		return false
	end

	var_0_0.pearls = (var_0_0.pearls or 0) - arg_18_0

	var_0_2({
		type = "pearls",
		amount = -arg_18_0
	})

	return true
end

local function var_0_9(arg_19_0)
	return require("util").finite(arg_19_0, 0)
end

function var_0_0.coopApplyWallet(arg_20_0, arg_20_1, arg_20_2)
	var_0_0.cash = var_0_0.cash + var_0_9(arg_20_0)
	var_0_0.lifetimeEarned = var_0_0.lifetimeEarned + var_0_9(arg_20_1)
	var_0_0.pearls = (var_0_0.pearls or 0) + var_0_9(arg_20_2)

	var_0_0.flagUnranked("co-op")
end

function var_0_0.coopSetWallet(arg_21_0, arg_21_1, arg_21_2, arg_21_3)
	if arg_21_0 then
		var_0_0.cash = var_0_9(arg_21_0)
	end

	if arg_21_1 then
		var_0_0.lifetimeEarned = var_0_9(arg_21_1)
	end

	if arg_21_2 then
		var_0_0.pearls = var_0_9(arg_21_2)
	end

	if arg_21_3 then
		var_0_0.repClaimedTier = var_0_9(arg_21_3)
	end

	var_0_0.flagUnranked("co-op")
end

function var_0_0.meetSarduun()
	var_0_0.sarduunMet = true

	var_0_2({
		type = "sarduun"
	})
end

function var_0_0.markEndingShown()
	var_0_0.endingShown = true

	var_0_2({
		type = "ending"
	})
end

local var_0_10 = {
	{
		threshold = 50,
		silent = true
	},
	{
		threshold = 120,
		feature = "upgrades"
	},
	{
		threshold = 300,
		feature = "collection"
	}
}

function var_0_0.level()
	return var_0_0.repClaimedTier or 0
end

local var_0_11 = 2.5

var_0_0.MAX_LEVEL = math.huge

local function var_0_12(arg_25_0)
	local var_25_0 = #var_0_10

	if arg_25_0 <= var_25_0 then
		return var_0_10[arg_25_0].threshold
	end

	local var_25_1 = var_0_10[var_25_0].threshold * var_0_11^(arg_25_0 - var_25_0)

	return math.floor(var_25_1 / 50 + 0.5) * 50
end

var_0_0.levelCurve = var_0_12

local var_0_13 = {}

for iter_0_0, iter_0_1 in ipairs(var_0_10) do
	var_0_13[iter_0_0] = iter_0_1.threshold
end

local function var_0_14(arg_26_0)
	for iter_26_0 = #var_0_13 + 1, arg_26_0 do
		var_0_13[iter_26_0] = var_0_13[iter_26_0 - 1] + require("util").roundValue(var_0_12(iter_26_0) - var_0_12(iter_26_0 - 1))
	end

	return var_0_13[arg_26_0]
end

var_0_0.levelThreshold = var_0_14

function var_0_0.featureUnlocked(arg_27_0)
	local var_27_0 = var_0_0.grantedFeatures

	if var_27_0 and var_27_0[arg_27_0] then
		return true
	end

	local var_27_1 = var_0_0.repClaimedTier or 0

	for iter_27_0, iter_27_1 in ipairs(var_0_10) do
		if iter_27_1.feature == arg_27_0 then
			return iter_27_0 <= var_27_1
		end
	end

	return false
end

function var_0_0.grantFeature(arg_28_0)
	var_0_0.grantedFeatures = var_0_0.grantedFeatures or {}
	var_0_0.grantedFeatures[arg_28_0] = true
end

function var_0_0.upgradesUnlocked()
	return var_0_0.featureUnlocked("upgrades")
end

function var_0_0.collectionUnlocked()
	return var_0_0.featureUnlocked("collection")
end

function var_0_0.shopUnlocked()
	return (var_0_0.lifetimeEarned or 0) > 0
end

function var_0_0.repProgress(arg_32_0)
	local var_32_0 = var_0_0.repClaimedTier or 0
	local var_32_1 = var_32_0 > 0 and var_0_14(var_32_0) or 0
	local var_32_2 = var_0_14(var_32_0 + 1)
	local var_32_3 = var_32_2 <= (var_0_0.lifetimeEarned or 0)

	return var_32_1, var_32_2, var_32_3, false
end

function var_0_0.claimRep()
	var_0_0.repClaimedTier = (var_0_0.repClaimedTier or 0) + 1

	var_0_2({
		type = "level",
		level = var_0_0.repClaimedTier
	})

	local var_33_0 = var_0_0.repClaimedTier
	local var_33_1 = var_0_10[var_33_0]

	if var_33_1 then
		local var_33_2 = var_0_0.grantedFeatures

		if var_33_1.feature and var_33_2 and var_33_2[var_33_1.feature] then
			return {
				silent = true,
				threshold = var_33_1.threshold
			}
		end

		if not var_33_1.feature then
			return var_33_1
		end

		local var_33_3 = require("i18n").t

		return {
			threshold = var_33_1.threshold,
			feature = var_33_1.feature,
			silent = var_33_1.silent,
			name = var_33_3("feature." .. var_33_1.feature .. ".name"),
			blurb = var_33_3("feature." .. var_33_1.feature .. ".blurb")
		}
	end

	return {
		silent = true
	}
end

var_0_0.reset()

return var_0_0
