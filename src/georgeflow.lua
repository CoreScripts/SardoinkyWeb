local var_0_0 = require("util")
local var_0_1 = require("tentacle")
local var_0_2 = {}
local var_0_3
local var_0_4
local var_0_5

function var_0_2.bind(arg_1_0, arg_1_1)
	var_0_3, var_0_4 = arg_1_0, arg_1_1
end

function var_0_2.reset()
	var_0_5 = nil
end

function var_0_2.isKeeper(arg_3_0)
	local var_3_0 = require("logbook")

	for iter_3_0, iter_3_1 in ipairs(arg_3_0.parkedFishes or {}) do
		if iter_3_1.isTicket or iter_3_1.isPickle or var_3_0.isNewCatch(iter_3_1) then
			return true
		end
	end

	return false
end

function var_0_2.working()
	return require("upgrades").hasTentacle() and require("prefs").get("georgeOn") ~= false
end

local function var_0_6(arg_5_0)
	if not arg_5_0.machineOut or arg_5_0.tentacleSkip then
		return false
	end

	if arg_5_0.dragging or arg_5_0.held or arg_5_0.riding then
		return false
	end

	if arg_5_0.tinPhase == "opened" then
		return false
	end

	if math.abs(arg_5_0.vx or 0) > 1 or math.abs(arg_5_0.vy or 0) > 1 then
		return false
	end

	if require("net").started and (not arg_5_0.localOut or require("coop").claimedByOther(arg_5_0)) then
		return false
	end

	return true
end

local function var_0_7()
	for iter_6_0, iter_6_1 in ipairs(var_0_3.getQueue()) do
		if var_0_6(iter_6_1) then
			var_0_3.rollContents(iter_6_1)

			if var_0_2.isKeeper(iter_6_1) then
				iter_6_1.tentacleSkip = true
			else
				return iter_6_1
			end
		end
	end

	return nil
end

local function var_0_8(arg_7_0, arg_7_1, arg_7_2)
	require("achievements").emit({
		type = "fish_revealed",
		fish = arg_7_0,
		case = arg_7_1
	})

	local var_7_0 = false

	if arg_7_0.type and arg_7_0.type.id then
		var_0_3.logCatch(arg_7_0)

		var_7_0 = true

		table.insert(arg_7_2, arg_7_0.type.id)
	end

	var_0_3.payOut(arg_7_0.value)
	var_0_3.noteSale(arg_7_0)

	return arg_7_0.value, var_7_0
end

local function var_0_9(arg_8_0)
	local var_8_0 = arg_8_0.case
	local var_8_1 = var_0_3.recordOpen(var_8_0, arg_8_0.premium)
	local var_8_2 = 0
	local var_8_3 = false
	local var_8_4 = {}

	for iter_8_0, iter_8_1 in ipairs(arg_8_0.parkedFishes or {}) do
		if not iter_8_1.isEmpty and not iter_8_1.isPickle and not iter_8_1.isTicket then
			local var_8_5, var_8_6 = var_0_8(iter_8_1, var_8_0, var_8_4)

			var_8_2 = var_8_2 + var_8_5
			var_8_3 = var_8_3 or var_8_6
		end
	end

	if var_8_3 or var_8_1 > 0 then
		var_0_3.claimCollection(var_8_0, var_8_4)
	end

	require("save").markDirty()

	return var_8_2, var_8_1
end

local function var_0_10(arg_9_0)
	for iter_9_0, iter_9_1 in ipairs(arg_9_0) do
		if iter_9_1 == var_0_5 then
			return var_0_6(var_0_5)
		end
	end

	return false
end

local function var_0_11(arg_10_0, arg_10_1, arg_10_2, arg_10_3)
	local var_10_0, var_10_1 = var_0_9(arg_10_0)
	local var_10_2 = var_0_0.clamp(arg_10_0.x, 60, arg_10_2 - 60)
	local var_10_3 = arg_10_0.case
	local var_10_4 = var_10_3 and not var_10_3.notForSale and require("cases").priceFor(var_10_3) or 0

	if arg_10_0.printed then
		var_10_4 = var_10_4 * require("printer").COPY_VALUE
	end

	local var_10_5 = var_10_0 > 0 and var_0_3.saleKind(var_10_0, var_10_4, false) or "loss"

	var_0_3.saleSound(var_10_5, 1)
	var_0_1.showSale(var_10_0, var_10_2, arg_10_3)

	if var_10_1 > 0 and not arg_10_1 then
		require("levelstar").spawn(arg_10_0.case.id)
	end

	if var_10_0 > 0 and not arg_10_1 then
		require("lvlpanel").burst(var_10_2, arg_10_3 - 12, var_10_0)
	end
end

function var_0_2.tick(arg_11_0, arg_11_1)
	local var_11_0, var_11_1 = var_0_3.dims()
	local var_11_2 = var_0_3.getQueue()
	local var_11_3 = require("upgrades").tentacleSpeed()

	if var_0_5 and not var_0_10(var_11_2) then
		var_0_1.abort()

		var_0_5 = nil
	end

	local var_11_4, var_11_5 = var_0_1.update(arg_11_0, var_11_3)

	if var_11_4 == "gripped" and var_0_5 then
		var_0_4.coopRemoveEntry(var_0_5)
		require("coop").onRemoved(var_0_5)
		var_0_1.carry()

		var_0_5 = nil
	elseif var_11_4 == "gone" then
		var_0_11(var_11_5, arg_11_1, var_11_0, var_11_1)
	end

	if var_0_1.idle() and var_0_2.working() then
		local var_11_6 = var_0_7()

		if var_11_6 then
			var_0_5 = var_11_6

			var_0_1.reach(var_11_6, var_11_1)
		end
	end
end

return var_0_2
