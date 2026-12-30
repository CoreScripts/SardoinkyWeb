local var_0_0 = require("kvfile")
local var_0_1 = {}

var_0_1.MAX = 3

local var_0_2 = "slots.txt"

var_0_1.SLOT_FILES = {
	"run.txt",
	"run.txt.tmp",
	"upgrades.txt",
	"magazines.txt",
	"deco.txt"
}

local var_0_3 = var_0_1.SLOT_FILES
local var_0_4 = {
	"caller.txt"
}
local var_0_5 = 2
local var_0_6 = 1
local var_0_7 = 1
local var_0_8

local function var_0_9(arg_1_0)
	return "saves/" .. arg_1_0
end

function var_0_1.current()
	return var_0_7
end

function var_0_1.setOverride(arg_3_0)
	require("save").flush()

	var_0_8 = arg_3_0

	if arg_3_0 then
		love.filesystem.createDirectory(var_0_9(arg_3_0))
	end
end

function var_0_1.path(arg_4_0)
	return var_0_9(var_0_8 or var_0_7) .. "/" .. arg_4_0
end

function var_0_1.pathIn(arg_5_0, arg_5_1)
	return var_0_9(arg_5_0) .. "/" .. arg_5_1
end

local function var_0_10()
	var_0_0.write(var_0_2, {
		"current=" .. var_0_7,
		"format=" .. var_0_6
	})
end

function var_0_1.setCurrent(arg_7_0)
	var_0_7 = require("util").clamp(math.floor(tonumber(arg_7_0) or 1), 1, var_0_1.MAX)

	love.filesystem.createDirectory(var_0_9(var_0_7))
	var_0_10()
end

local function var_0_11()
	for iter_8_0, iter_8_1 in ipairs(var_0_3) do
		if love.filesystem.getInfo(iter_8_1) then
			return true
		end
	end

	return false
end

local function var_0_12()
	if not var_0_11() then
		return
	end

	love.filesystem.createDirectory(var_0_9(1))

	for iter_9_0, iter_9_1 in ipairs(var_0_3) do
		if love.filesystem.getInfo(iter_9_1) and not love.filesystem.getInfo(var_0_9(1) .. "/" .. iter_9_1) then
			local var_9_0 = love.filesystem.read(iter_9_1)

			if var_9_0 and love.filesystem.write(var_0_9(1) .. "/" .. iter_9_1, var_9_0) then
				love.filesystem.remove(iter_9_1)
			end
		end
	end
end

local function var_0_13()
	for iter_10_0 = 1, var_0_1.MAX do
		for iter_10_1 in pairs(require("rankguard").SEALED) do
			var_0_0.sealInPlace(var_0_1.pathIn(iter_10_0, iter_10_1))
		end
	end
end

function var_0_1.load()
	var_0_12()

	local var_11_0 = require("util")

	for iter_11_0, iter_11_1 in var_0_0.pairs(var_0_2) do
		if iter_11_0 == "current" then
			var_0_7 = var_11_0.finite(iter_11_1, 1)
		elseif iter_11_0 == "format" then
			var_0_6 = var_11_0.finite(iter_11_1, 1)
		end
	end

	var_0_7 = var_11_0.clamp(math.floor(var_0_7), 1, var_0_1.MAX)

	love.filesystem.createDirectory(var_0_9(var_0_7))

	if var_0_6 < var_0_5 then
		var_0_13()

		var_0_6 = var_0_5

		var_0_10()
	end
end

function var_0_1.sealBroken()
	for iter_12_0 in pairs(require("rankguard").SEALED) do
		if var_0_0.sealBroken(var_0_1.path(iter_12_0)) then
			return iter_12_0
		end
	end

	return nil
end

function var_0_1.summary(arg_13_0)
	local var_13_0 = var_0_1.pathIn(arg_13_0, "run.txt")

	if not love.filesystem.getInfo(var_13_0) then
		return {
			exists = false
		}
	end

	local var_13_1 = {
		playSeconds = 0,
		exists = true,
		cash = 0,
		level = 0
	}

	for iter_13_0, iter_13_1 in var_0_0.pairs(var_13_0) do
		if iter_13_0 == "cash" then
			var_13_1.cash = tonumber(iter_13_1) or 0
		elseif iter_13_0 == "playSeconds" then
			var_13_1.playSeconds = tonumber(iter_13_1) or 0
		elseif iter_13_0 == "repClaimedTier" then
			var_13_1.level = tonumber(iter_13_1) or 0
		elseif iter_13_0 == "endingShown" then
			var_13_1.ending = iter_13_1 == "1"
		end
	end

	return var_13_1
end

function var_0_1.delete(arg_14_0)
	for iter_14_0, iter_14_1 in ipairs(var_0_3) do
		love.filesystem.remove(var_0_1.pathIn(arg_14_0, iter_14_1))
	end

	for iter_14_2, iter_14_3 in ipairs(var_0_4) do
		love.filesystem.remove(var_0_1.pathIn(arg_14_0, iter_14_3))
	end

	love.filesystem.remove(var_0_9(arg_14_0))
end

function var_0_1.activate(arg_15_0)
	local var_15_0 = require("save")

	var_15_0.snapshotIfInRun()
	var_15_0.flush()
	var_15_0.leaveRun()
	var_0_1.setCurrent(arg_15_0)
	var_0_1.reload()
end

function var_0_1.makeLive(arg_16_0)
	local var_16_0 = require("save")

	if arg_16_0 ~= var_0_7 then
		var_0_1.activate(arg_16_0)
	end

	if not var_16_0.has() then
		var_16_0.wipeRun()
		var_16_0.snapshot()
	end
end

function var_0_1.reload()
	local var_17_0 = require("save")

	var_17_0.clearBench()
	require("state").reset()
	var_17_0.recoverTmp()

	local var_17_1 = var_0_1.sealBroken()

	require("deco").load()
	require("magazines").load()
	require("upgrades").load()
	var_17_0.load()
	var_17_0.applyRunState()

	if var_17_1 then
		require("state").flagUnranked("edited " .. var_17_1)
	end
end

return var_0_1
