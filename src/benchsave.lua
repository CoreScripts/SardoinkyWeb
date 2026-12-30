local var_0_0 = require("tin")
local var_0_1 = require("cases")
local var_0_2 = require("felt")
local var_0_3 = require("fishsave")
local var_0_4 = require("timers")
local var_0_5 = require("tentacle")
local var_0_6 = {}
local var_0_7

function var_0_6.bind(arg_1_0)
	var_0_7 = arg_1_0
end

local function var_0_8(arg_2_0, arg_2_1, arg_2_2, arg_2_3, arg_2_4, arg_2_5, arg_2_6, arg_2_7)
	local var_2_0 = {
		caseId = arg_2_0,
		x = arg_2_1,
		y = arg_2_2,
		rot = arg_2_3,
		primeProgress = arg_2_4 and arg_2_4.primeProgress,
		primed = arg_2_4 and arg_2_4.primed,
		clicksToPrime = arg_2_4 and arg_2_4.clicksToPrime,
		premium = arg_2_5 and true or nil
	}

	if arg_2_7 then
		var_2_0.inOpener = true
	else
		var_2_0.machineOut = arg_2_6 and true or nil
		var_2_0.scraped = arg_2_4 and arg_2_4.scraped or nil
		var_2_0.crust = require("barnacles").left(arg_2_4)
	end

	return var_2_0
end

function var_0_6.entryRow(arg_3_0, arg_3_1)
	local var_3_0 = var_0_8(arg_3_0.case.id, (arg_3_0.targetX or arg_3_0.x or 0) - arg_3_1, arg_3_0.targetY or arg_3_0.y or 0, arg_3_0.restRotation or arg_3_0.rotation or 0, arg_3_0.key, arg_3_0.premium, arg_3_0.machineOut)

	var_3_0.printed = arg_3_0.printed or nil
	var_3_0.setAside = arg_3_0.setAside or nil

	if arg_3_0.tinPhase == "opened" and arg_3_0.parkedFishes and arg_3_0.parkedFishes[1] then
		var_0_3.attach(var_3_0, arg_3_0.parkedFishes[1])
	end

	return var_3_0
end

function var_0_6.snapshot()
	local var_4_0 = {}
	local var_4_1 = var_0_7.getQueue()

	if not var_4_1 then
		return var_4_0
	end

	local var_4_2 = var_0_7.dims()
	local var_4_3 = var_4_2 or 1024
	local var_4_4 = math.floor((var_4_3 - var_0_7.GAMEPLAY_W) / 2)

	for iter_4_0, iter_4_1 in ipairs(var_4_1) do
		if iter_4_1.case and iter_4_1.case.id then
			table.insert(var_4_0, var_0_6.entryRow(iter_4_1, var_4_4))
		end
	end

	local var_4_5 = var_0_5.carrying()

	if var_4_5 and var_4_5.case and var_4_5.case.id then
		table.insert(var_4_0, var_0_6.entryRow(var_4_5, var_4_4))
	end

	for iter_4_2, iter_4_3 in ipairs(require("opener").heldEntries()) do
		if iter_4_3.case and iter_4_3.case.id then
			local var_4_6 = iter_4_3.dragging or iter_4_3.riding

			table.insert(var_4_0, var_0_8(iter_4_3.case.id, (var_4_6 and var_0_2.clampX(iter_4_3.x or 0, var_4_2) or iter_4_3.homeX or iter_4_3.x or 0) - var_4_4, var_4_6 and var_0_2.clampY(iter_4_3.y) or iter_4_3.homeY or iter_4_3.y or 0, iter_4_3.rotation or 0, iter_4_3.key, iter_4_3.premium, nil, true))
		end
	end

	for iter_4_4, iter_4_5 in ipairs(require("printer").heldEntries()) do
		if iter_4_5.case and iter_4_5.case.id then
			local var_4_7 = var_0_6.entryRow(iter_4_5, var_4_4)
			local var_4_8, var_4_9 = require("printer").saveSpot()

			var_4_7.x, var_4_7.y, var_4_7.rot = var_0_2.clampX(var_4_8, var_4_3) - var_4_4, var_0_2.clampY(var_4_9), 0
			var_4_7.inPrinter = true

			table.insert(var_4_0, var_4_7)
		end
	end

	local var_4_10 = var_0_7.getTin()
	local var_4_11 = var_0_7.getCase()
	local var_4_12 = var_0_7.getPhase()

	if var_4_10 and var_4_11 and var_4_11.id and var_4_12 ~= "empty" then
		local var_4_13

		if var_4_12 == "opened" or var_4_12 == "popped" then
			local var_4_14 = var_0_7.getFishes()

			var_4_13 = var_4_14 and var_4_14[1]
		end

		local var_4_15 = var_0_8(var_4_11.id, (var_4_10.startX or var_4_10.x or 0) - var_4_4, var_4_10.startY or var_4_10.y or 0, var_4_10.startRotation or 0, var_0_7.getKey(), var_0_7.getForce().premium, var_0_7.activeMachineOut)

		var_4_15.printed = var_0_7.activePrinted

		if var_4_13 then
			var_0_3.attach(var_4_15, var_4_13)
		end

		table.insert(var_4_0, var_4_15)
	end

	return var_4_0
end

function var_0_6.restore(arg_5_0)
	if not arg_5_0 or #arg_5_0 == 0 then
		return
	end

	local var_5_0 = var_0_1.byId
	local var_5_1 = var_0_7.gameplayLeft()
	local var_5_2 = var_0_7.dims()
	local var_5_3 = var_0_7.getQueue()

	for iter_5_0, iter_5_1 in ipairs(arg_5_0) do
		local var_5_4 = var_5_0[iter_5_1.caseId]

		if var_5_4 then
			local var_5_5 = var_0_2.clampX((iter_5_1.x or 0) + var_5_1, var_5_2)
			local var_5_6 = var_0_2.clampY(iter_5_1.y)
			local var_5_7 = var_0_7.newKey()

			var_5_7.primeProgress, var_5_7.primed, var_5_7.clicksToPrime = iter_5_1.primeProgress, iter_5_1.primed, iter_5_1.clicksToPrime
			var_5_7.scraped = iter_5_1.scraped or nil

			local var_5_8 = var_0_7.restingEntry(var_5_4, var_5_5, var_5_6, iter_5_1.rot or 0, var_0_0.BENCH_W, var_0_0.BENCH_H, love.math.random(1, 999999), var_5_7)

			var_0_2.applyTinEntryDefaults(var_5_8, var_5_4)

			var_5_8.premium = iter_5_1.premium or nil
			var_5_8.printed = iter_5_1.printed or nil

			if iter_5_1.machineOut then
				var_5_8.machineOut = true
				var_5_8.key.peel = 0.5
				var_5_8.key.twist = 1 * math.pi

				if require("upgrades").hasLidPuller() then
					var_0_7.stripLid(var_5_8.key)
				end

				if iter_5_1.setAside then
					var_5_8.setAside, var_5_8.tentacleSkip = true, true
				end
			end

			require("barnacles").roll(var_5_8, iter_5_1.crust)

			if iter_5_1.opened then
				local var_5_9 = var_0_3.toFish(iter_5_1, var_5_4)

				if var_5_9 then
					var_5_8.parkedFishes = {
						var_5_9
					}
					var_5_8.totalEarned = var_5_9.value or 0
					var_5_8.tinPhase = "opened"
					var_5_8.headlineRevealStart = var_0_4.now()
					var_5_8.key = var_0_7.newKey(true)
					var_5_8.key.primeProgress = 1
				end
			end

			if not var_5_8.parkedFishes and var_5_8.key and (var_5_8.key.released or (var_5_8.key.peel or 0) >= 0.02) then
				var_0_7.rollContents(var_5_8)
			end

			local var_5_10 = iter_5_1.inOpener and require("upgrades").hasOpener() and require("opener").restore(var_5_8)

			if not var_5_10 and iter_5_1.inPrinter and require("upgrades").hasPrinter() and not require("printer").busy() then
				var_5_10 = require("printer").restore(var_5_8, var_0_7.printCopyOf(var_5_8))
			end

			if not var_5_10 then
				table.insert(var_5_3, var_5_8)
			end
		end
	end
end

return var_0_6
