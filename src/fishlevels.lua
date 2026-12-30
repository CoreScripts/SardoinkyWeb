local var_0_0 = {}
local var_0_1 = 5

function var_0_0.xpForLevel(arg_1_0)
	return var_0_1 * math.max(1, math.floor(arg_1_0 or 1))
end

local var_0_2 = {}
local var_0_3 = 0

local function var_0_4()
	var_0_3 = var_0_3 + 1
end

function var_0_0.version()
	return var_0_3
end

local var_0_5 = 0

local function var_0_6()
	var_0_5 = var_0_5 + 1
end

function var_0_0.logVersion()
	return var_0_5
end

local function var_0_7(arg_6_0)
	local var_6_0 = var_0_2[arg_6_0]

	if not var_6_0 then
		var_6_0 = {
			xp = 0,
			level = 1,
			caught = 0
		}
		var_0_2[arg_6_0] = var_6_0
	end

	return var_6_0
end

function var_0_0.level(arg_7_0)
	local var_7_0 = var_0_2[arg_7_0]

	return var_7_0 and var_7_0.level or 1
end

function var_0_0.caught(arg_8_0)
	local var_8_0 = var_0_2[arg_8_0]

	return var_8_0 and var_8_0.caught or 0
end

function var_0_0.isCaught(arg_9_0)
	local var_9_0 = var_0_2[arg_9_0]

	return (var_9_0 and var_9_0.caught or 0) > 0
end

function var_0_0.gain(arg_10_0, arg_10_1)
	if not arg_10_0 then
		return 0, false
	end

	arg_10_1 = arg_10_1 or 1

	local var_10_0 = var_0_7(arg_10_0)
	local var_10_1 = var_10_0.caught == 0

	var_10_0.caught = var_10_0.caught + arg_10_1
	var_10_0.xp = var_10_0.xp + arg_10_1

	local var_10_2 = 0

	while var_10_0.xp >= var_0_0.xpForLevel(var_10_0.level) do
		var_10_0.xp = var_10_0.xp - var_0_0.xpForLevel(var_10_0.level)
		var_10_0.level = var_10_0.level + 1
		var_10_2 = var_10_2 + 1
	end

	if var_10_1 then
		var_10_0.new = true
	end

	if var_10_1 and var_10_0.caught > 0 then
		var_0_6()
	end

	var_0_4()

	return var_10_2, var_10_1
end

function var_0_0.recordBest(arg_11_0, arg_11_1, arg_11_2)
	if not arg_11_0 or not arg_11_1 or arg_11_1 <= 0 then
		return false, 0
	end

	local var_11_0 = var_0_7(arg_11_0)
	local var_11_1 = var_11_0.best or 0

	if var_11_1 < arg_11_1 then
		var_11_0.best = math.floor(arg_11_1 + 0.5)
		var_11_0.bestTags = arg_11_2

		var_0_4()

		return true, var_11_1
	end

	return false, var_11_1
end

function var_0_0.best(arg_12_0)
	local var_12_0 = var_0_2[arg_12_0]

	return var_12_0 and var_12_0.best or 0
end

function var_0_0.bestTags(arg_13_0)
	local var_13_0 = var_0_2[arg_13_0]

	return var_13_0 and var_13_0.bestTags
end

function var_0_0.specimenTags(arg_14_0)
	if not arg_14_0 then
		return nil
	end

	local var_14_0 = {}

	for iter_14_0, iter_14_1 in ipairs(arg_14_0.affixes or {}) do
		if iter_14_1.id then
			var_14_0[#var_14_0 + 1] = iter_14_1.id
		end
	end

	for iter_14_2, iter_14_3 in ipairs(arg_14_0.stickers or {}) do
		if iter_14_3.id then
			var_14_0[#var_14_0 + 1] = iter_14_3.id
		end
	end

	if arg_14_0.signature and arg_14_0.signature.id then
		var_14_0[#var_14_0 + 1] = arg_14_0.signature.id
	end

	if #var_14_0 == 0 then
		return nil
	end

	return table.concat(var_14_0, " + ")
end

local function var_0_8(arg_15_0)
	if type(arg_15_0) ~= "string" then
		return arg_15_0
	end

	local var_15_0 = require("fish")
	local var_15_1 = require("stickers")
	local var_15_2 = require("signatures")
	local var_15_3 = {}
	local var_15_4 = 1

	while true do
		local var_15_5, var_15_6 = arg_15_0:find(" + ", var_15_4, true)
		local var_15_7 = (var_15_5 and arg_15_0:sub(var_15_4, var_15_5 - 1) or arg_15_0:sub(var_15_4)):match("^%s*(.-)%s*$")

		if var_15_7 ~= "" then
			var_15_3[#var_15_3 + 1] = var_15_0.affixIdOf(var_15_7) or var_15_1.idOf(var_15_7) or var_15_2.idOf(var_15_7) or var_15_7
		end

		if not var_15_5 then
			break
		end

		var_15_4 = var_15_6 + 1
	end

	return #var_15_3 > 0 and table.concat(var_15_3, " + ") or nil
end

function var_0_0.isNew(arg_16_0)
	local var_16_0 = var_0_2[arg_16_0]

	return (var_16_0 and var_16_0.new) == true
end

function var_0_0.anyNew()
	for iter_17_0, iter_17_1 in pairs(var_0_2) do
		if iter_17_1.new then
			return true
		end
	end

	return false
end

function var_0_0.acknowledge(arg_18_0)
	local var_18_0 = var_0_2[arg_18_0]

	if var_18_0 and var_18_0.new then
		var_18_0.new = nil

		var_0_4()
		require("save").markDirty()
	end
end

var_0_0.markSeen = var_0_0.acknowledge

local var_0_9 = {}

function var_0_0.noteStickers(arg_19_0)
	local var_19_0 = false

	for iter_19_0, iter_19_1 in ipairs(arg_19_0 and arg_19_0.stickers or {}) do
		if iter_19_1.id then
			var_0_9[iter_19_1.id] = (var_0_9[iter_19_1.id] or 0) + 1
			var_19_0 = true
		end
	end

	if var_19_0 then
		var_0_4()
	end
end

function var_0_0.stickerCount(arg_20_0)
	return var_0_9[arg_20_0] or 0
end

function var_0_0.serializeStickers()
	local var_21_0 = {}

	for iter_21_0, iter_21_1 in pairs(var_0_9) do
		if iter_21_1 > 0 then
			var_21_0[#var_21_0 + 1] = iter_21_0
		end
	end

	table.sort(var_21_0)

	for iter_21_2, iter_21_3 in ipairs(var_21_0) do
		var_21_0[iter_21_2] = iter_21_3 .. ":" .. var_0_9[iter_21_3]
	end

	return table.concat(var_21_0, ",")
end

function var_0_0.restoreStickers(arg_22_0)
	local var_22_0 = require("stickers")

	var_0_9 = {}

	if arg_22_0 == nil then
		for iter_22_0, iter_22_1 in pairs(var_0_2) do
			for iter_22_2 in tostring(iter_22_1.bestTags or ""):gmatch("[^+]+") do
				local var_22_1 = var_22_0.idOf(iter_22_2:match("^%s*(.-)%s*$"))

				if var_22_1 and (var_0_9[var_22_1] or 0) == 0 then
					var_0_9[var_22_1] = 1
				end
			end
		end
	else
		for iter_22_3, iter_22_4 in tostring(arg_22_0):gmatch("([%w_]+):(%d+)") do
			iter_22_3 = var_22_0.idOf(iter_22_3)
			iter_22_4 = require("util").finite(iter_22_4, 0)

			if iter_22_3 and iter_22_4 > 0 then
				var_0_9[iter_22_3] = (var_0_9[iter_22_3] or 0) + math.floor(iter_22_4)
			end
		end
	end

	var_0_4()
end

function var_0_0.reset()
	var_0_2 = {}
	var_0_9 = {}

	var_0_4()
	var_0_6()
end

function var_0_0.serialize()
	local var_24_0 = {}

	for iter_24_0, iter_24_1 in pairs(var_0_2) do
		var_24_0[#var_24_0 + 1] = {
			name = iter_24_0,
			level = iter_24_1.level,
			xp = iter_24_1.xp,
			caught = iter_24_1.caught,
			new = iter_24_1.new,
			best = iter_24_1.best,
			bestTags = iter_24_1.bestTags
		}
	end

	table.sort(var_24_0, function(arg_25_0, arg_25_1)
		return arg_25_0.name < arg_25_1.name
	end)

	return var_24_0
end

function var_0_0.restore(arg_26_0)
	local var_26_0 = require("fish")

	var_0_2 = {}

	var_0_4()
	var_0_6()

	for iter_26_0, iter_26_1 in ipairs(arg_26_0 or {}) do
		if iter_26_1.name then
			local var_26_1 = var_26_0.idOf(iter_26_1.name) or iter_26_1.name
			local var_26_2 = {
				level = math.max(1, math.floor(iter_26_1.level or 1)),
				xp = math.max(0, math.floor(iter_26_1.xp or 0)),
				caught = math.max(0, math.floor(iter_26_1.caught or 0)),
				new = iter_26_1.new and true or nil,
				best = iter_26_1.best and math.max(0, math.floor(iter_26_1.best)) or nil,
				bestTags = var_0_8(iter_26_1.bestTags)
			}
			local var_26_3 = var_0_2[var_26_1]

			if var_26_3 then
				var_26_3.caught = var_26_3.caught + var_26_2.caught
				var_26_3.new = var_26_3.new or var_26_2.new

				if (var_26_2.best or 0) > (var_26_3.best or 0) then
					var_26_3.best, var_26_3.bestTags = var_26_2.best, var_26_2.bestTags
				end
			else
				var_0_2[var_26_1] = var_26_2
			end
		end
	end
end

return var_0_0
