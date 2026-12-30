local var_0_0 = require("fish")
local var_0_1 = require("timers")
local var_0_2 = require("resources")
local var_0_3 = {}
local var_0_4 = {}
local var_0_5 = {
	pickled = 1,
	pearlescent = 1.7,
	polychrome = 2.8,
	salted = 1,
	burned = 1,
	golden = 1.5,
	shiny = 1.5,
	cocktail = 1,
	cursed = 3,
	foiled = 2,
	in_olive_oil = 1,
	smoked = 1,
	rainbow = 2.4
}
local var_0_6 = 1.6
local var_0_7 = {
	sticker_name = 1,
	prestige = 1.4,
	signer_name = 1.2
}

function var_0_3.configure(arg_1_0)
	var_0_4 = arg_1_0 or {}
end

function var_0_3.build(arg_2_0)
	local var_2_0 = {}

	arg_2_0.reveals = var_2_0

	for iter_2_0, iter_2_1 in ipairs(arg_2_0.affixes or {}) do
		table.insert(var_2_0, {
			kind = "affix",
			id = iter_2_1.id
		})
	end

	if arg_2_0.stickers and #arg_2_0.stickers > 0 then
		table.insert(var_2_0, {
			kind = "with"
		})

		for iter_2_2, iter_2_3 in ipairs(arg_2_0.stickers) do
			table.insert(var_2_0, {
				kind = "sticker_name",
				entry = iter_2_3
			})
		end

		table.insert(var_2_0, {
			kind = "sticker_suffix"
		})
	end

	if arg_2_0.signature then
		table.insert(var_2_0, {
			kind = "signed_by"
		})
		table.insert(var_2_0, {
			kind = "signer_name"
		})
	end

	if arg_2_0.isPrestige then
		table.insert(var_2_0, {
			kind = "prestige"
		})
	end
end

local function var_0_8(arg_3_0)
	if arg_3_0.kind == "affix" then
		return var_0_5[arg_3_0.id] or var_0_6
	end
end

local function var_0_9(arg_4_0)
	return var_0_8(arg_4_0) or var_0_7[arg_4_0.kind] or 0.5
end

local function var_0_10(arg_5_0, arg_5_1, arg_5_2)
	local var_5_0 = arg_5_2 - 1

	var_0_2.playVoice(var_0_2.sounds.revealBeat, 0.92 + var_5_0 * 0.08, math.min(1, 0.55 + var_5_0 * 0.12))

	if var_0_4.shake then
		var_0_4.shake(3 + var_5_0 * 1.7)
	end

	local var_5_1 = var_0_8(arg_5_1)

	if var_5_1 and var_0_4.push then
		var_0_4.push(var_5_1)
	end

	if arg_5_1.kind == "affix" then
		local var_5_2 = require("rarestings").affixBeat(arg_5_1.id)

		if var_5_2 and var_0_4.rareFx then
			var_0_4.rareFx(var_5_2)
		end
	end

	arg_5_0.recoil = math.min(1, 0.45 + var_0_9(arg_5_1) * 0.22)
	arg_5_0.recoilAngle = (love.math.random() * 2 - 1) * 0.22

	if var_0_4.step then
		var_0_4.step(arg_5_2)
	end
end

function var_0_3.schedule(arg_6_0)
	for iter_6_0, iter_6_1 in ipairs(arg_6_0.reveals) do
		var_0_1.after(var_0_0.beatDelay(iter_6_0), function()
			var_0_10(arg_6_0, iter_6_1, iter_6_0)
		end, "reveal")
	end
end

function var_0_3.active()
	local var_8_0 = var_0_1.now()

	for iter_8_0, iter_8_1 in ipairs(var_0_4.fishes and var_0_4.fishes() or {}) do
		if iter_8_1.reveals and #iter_8_1.reveals > 0 and not var_0_0.revealsDone(iter_8_1, var_8_0) then
			return iter_8_1
		end
	end
end

function var_0_3.fastForward()
	local var_9_0 = var_0_3.active()

	if not var_9_0 then
		return false
	end

	var_9_0.revealFast = true

	return true
end

function var_0_3.tick(arg_10_0)
	local var_10_0 = var_0_3.active()

	if not var_10_0 or not var_10_0.revealFast or not var_10_0.revealAnchor then
		return
	end

	local var_10_1 = arg_10_0 * 9

	var_10_0.revealAnchor = var_10_0.revealAnchor - var_10_1

	if var_0_4.rewind then
		var_0_4.rewind(var_10_1)
	end

	var_0_1.advance(var_10_1, "reveal")
end

return var_0_3
