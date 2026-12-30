local var_0_0 = {}
local var_0_1 = 0.25

var_0_0.VALUE_STEP = var_0_1
var_0_0.CLICK_STEP = 0.2

local var_0_2 = 5

var_0_0.MAX_LEVEL = var_0_2

local var_0_3 = 5
local var_0_4 = 1.5

function var_0_0.xpForLevel(arg_1_0)
	arg_1_0 = math.max(1, math.floor(arg_1_0 or 1))

	return math.max(1, math.floor(var_0_3 * var_0_4^(arg_1_0 - 1) + 0.5))
end

local var_0_5 = {}
local var_0_6 = {}

local function var_0_7(arg_2_0)
	arg_2_0 = arg_2_0 or 0

	local var_2_0 = var_0_5[arg_2_0]

	if var_2_0 then
		return var_2_0, var_0_6[arg_2_0]
	end

	local var_2_1 = arg_2_0
	local var_2_2 = 1
	local var_2_3 = var_0_0.xpForLevel(1)

	while var_2_3 <= var_2_1 and var_2_2 < var_0_2 do
		var_2_1 = var_2_1 - var_2_3
		var_2_2 = var_2_2 + 1
		var_2_3 = var_0_0.xpForLevel(var_2_2)
	end

	if var_2_2 >= var_0_2 then
		var_2_1 = 0
	end

	var_0_5[arg_2_0], var_0_6[arg_2_0] = var_2_2, var_2_1

	return var_2_2, var_2_1
end

local var_0_8 = 5

var_0_0.COMPLETION_PEARLS = var_0_8

local var_0_9 = {}

local function var_0_10(arg_3_0)
	if not arg_3_0 then
		return 0
	end

	return arg_3_0.lvl or arg_3_0.opened
end

local var_0_11 = 0

function var_0_0.version()
	return var_0_11
end

local function var_0_12(arg_5_0)
	local var_5_0 = var_0_9[arg_5_0]

	if not var_5_0 then
		var_5_0 = {
			opened = 0,
			lvl = 0,
			completed = false,
			emp = 0
		}
		var_0_9[arg_5_0] = var_5_0
	end

	return var_5_0
end

function var_0_0.unlocked()
	return require("upgrades").hasCanLevels()
end

function var_0_0.startCounting()
	for iter_7_0, iter_7_1 in pairs(var_0_9) do
		if iter_7_1.lvl == nil then
			iter_7_1.lvl = 0
		end
	end

	var_0_11 = var_0_11 + 1
end

function var_0_0.progress(arg_8_0)
	if not var_0_0.unlocked() then
		return 1, 0
	end

	return var_0_7(var_0_10(var_0_9[arg_8_0]))
end

function var_0_0.level(arg_9_0)
	return (var_0_0.progress(arg_9_0))
end

function var_0_0.clickMult(arg_10_0)
	return (1 - var_0_0.CLICK_STEP)^(var_0_0.level(arg_10_0) - 1)
end

function var_0_0.isMaxed(arg_11_0)
	return var_0_0.level(arg_11_0) >= var_0_2
end

function var_0_0.xp(arg_12_0)
	local var_12_0, var_12_1 = var_0_0.progress(arg_12_0)

	return var_12_1
end

function var_0_0.opened(arg_13_0)
	local var_13_0 = var_0_9[arg_13_0]

	return var_13_0 and var_13_0.opened or 0
end

function var_0_0.empStreak(arg_14_0)
	local var_14_0 = var_0_9[arg_14_0]

	return var_14_0 and var_14_0.emp or 0
end

function var_0_0.totalOpened()
	local var_15_0 = 0

	for iter_15_0, iter_15_1 in pairs(var_0_9) do
		var_15_0 = var_15_0 + (iter_15_1.opened or 0)
	end

	return var_15_0
end

function var_0_0.mult(arg_16_0)
	return 1 + (var_0_0.level(arg_16_0) - 1) * var_0_1
end

var_0_0.SET_LUCK = 0.05

function var_0_0.setLuckMult(arg_17_0)
	if not arg_17_0 or not require("upgrades").hasConnoisseur() then
		return 1
	end

	local var_17_0 = require("cases").byId[arg_17_0]

	if not var_17_0 or var_17_0.noSet then
		return 1
	end

	local var_17_1, var_17_2, var_17_3 = require("logbook").setProgress(var_17_0)

	return var_17_3 and 1 + var_0_0.SET_LUCK * var_0_0.level(arg_17_0) or 1
end

function var_0_0.scaleBase(arg_18_0, arg_18_1)
	return require("util").roundValue((arg_18_1 or 0) * var_0_0.mult(arg_18_0) * require("badgebuffs").more("value"))
end

function var_0_0.markOpened(arg_19_0)
	if not arg_19_0 then
		return 0
	end

	local var_19_0 = var_0_12(arg_19_0)

	var_19_0.opened = var_19_0.opened + 1
	var_0_11 = var_0_11 + 1

	require("coop").onOpened(arg_19_0)

	if not var_0_0.unlocked() then
		return 0
	end

	local var_19_1 = var_0_7(var_0_10(var_19_0))

	var_19_0.lvl = var_0_10(var_19_0) + 1

	return var_0_7(var_19_0.lvl) - var_19_1
end

function var_0_0.noteCan(arg_20_0, arg_20_1)
	if not arg_20_0 then
		return
	end

	if arg_20_1 then
		local var_20_0 = var_0_12(arg_20_0)

		var_20_0.emp = math.min(999, (var_20_0.emp or 0) + 1)
	else
		local var_20_1 = var_0_9[arg_20_0]

		if var_20_1 then
			var_20_1.emp = 0
		end
	end
end

function var_0_0.claimCompletion(arg_21_0)
	if not arg_21_0 or not arg_21_0.id or arg_21_0.noSet then
		return nil
	end

	local var_21_0 = var_0_9[arg_21_0.id]

	if var_21_0 and var_21_0.completed then
		return nil
	end

	if not select(3, require("logbook").setProgress(arg_21_0)) then
		return nil
	end

	var_0_12(arg_21_0.id).completed = true
	var_0_11 = var_0_11 + 1

	require("state").earnPearls(var_0_8)

	local var_21_1 = {
		pearls = var_0_8
	}

	require("achievements").emit({
		type = "set_complete",
		case = arg_21_0.id
	})

	return var_21_1
end

function var_0_0.reset()
	var_0_9 = {}
	var_0_11 = var_0_11 + 1
end

function var_0_0.serialize()
	local var_23_0 = {}

	for iter_23_0, iter_23_1 in pairs(var_0_9) do
		var_23_0[#var_23_0 + 1] = {
			id = iter_23_0,
			opened = iter_23_1.opened,
			lvl = iter_23_1.lvl,
			completed = iter_23_1.completed,
			emp = iter_23_1.emp
		}
	end

	table.sort(var_23_0, function(arg_24_0, arg_24_1)
		return arg_24_0.id < arg_24_1.id
	end)

	return var_23_0
end

function var_0_0.restore(arg_25_0)
	var_0_9 = {}
	var_0_11 = var_0_11 + 1

	for iter_25_0, iter_25_1 in ipairs(arg_25_0 or {}) do
		if iter_25_1.id then
			var_0_9[iter_25_1.id] = {
				opened = math.max(0, math.floor(iter_25_1.opened or 0)),
				lvl = iter_25_1.lvl and math.max(0, math.floor(iter_25_1.lvl)) or nil,
				completed = iter_25_1.completed and true or false,
				emp = math.max(0, math.floor(iter_25_1.emp or 0))
			}
		end
	end
end

return var_0_0
