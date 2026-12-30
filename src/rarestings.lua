local var_0_0 = require("fish")
local var_0_1 = require("resources")
local var_0_2 = {}
local var_0_3 = {
	rare = {
		layers = {
			{
				"rareReveal",
				1
			}
		}
	},
	epic = {
		flash = 0.25,
		shake = 10,
		push = 2,
		layers = {
			{
				"glyphLight",
				0.65,
				0.9
			},
			{
				"coinImpactLit",
				0.6
			},
			{
				"magicSparkle2",
				0.45,
				1.05
			}
		}
	},
	legendary = {
		flash = 0.6,
		freeze = 0.12,
		push = 3,
		shake = 20,
		layers = {
			{
				"coinImpact",
				0.95
			},
			{
				"arcaneBody",
				0.4,
				1,
				1
			},
			{
				"glyphLight",
				0.7
			},
			{
				"magicSparkle2",
				0.5,
				1.15
			},
			{
				"coinImpactLit",
				0.5
			}
		}
	}
}

var_0_3.exclusive = var_0_3.epic

local var_0_4 = {
	exclusive = 2,
	rare = 1,
	epic = 2,
	legendary = 3
}
local var_0_5 = {
	layers = {
		{
			"magicSparkle2",
			0.35,
			1.2
		}
	}
}
local var_0_6 = {
	shiny = var_0_5,
	pearlescent = var_0_5,
	golden = {
		layers = {
			{
				"magicSparkle2",
				0.35,
				1.2
			},
			{
				"coinImpactLit",
				0.3
			}
		}
	},
	foiled = {
		flash = 0.2,
		shake = 8,
		layers = {
			{
				"glyphLight",
				0.6
			},
			{
				"coinImpactLit",
				0.5
			},
			{
				"magicSparkle2",
				0.4,
				1.1
			}
		}
	},
	rainbow = {
		riser = true,
		flash = 0.5,
		freeze = 0.1,
		push = 2,
		shake = 18,
		layers = {
			{
				"coinImpact",
				1
			},
			{
				"glyphLight",
				0.75
			},
			{
				"coinImpactLit",
				0.6
			},
			{
				"magicSparkle2",
				0.5,
				1.1
			},
			{
				"magicSparkle",
				0.45,
				1.3
			}
		}
	},
	polychrome = {
		riser = true,
		flash = 0.5,
		freeze = 0.1,
		push = 2,
		shake = 18,
		layers = {
			{
				"coinImpact",
				1
			},
			{
				"glyphLight",
				0.75,
				0.9
			},
			{
				"coinImpactLit",
				0.6
			},
			{
				"magicSparkle2",
				0.5,
				1
			},
			{
				"magicSparkle",
				0.45,
				1.15
			}
		}
	}
}
local var_0_7 = 0.3
local var_0_8 = 1.25
local var_0_9 = 0.45
local var_0_10 = {}

local function var_0_11(arg_1_0, arg_1_1, arg_1_2, arg_1_3, arg_1_4)
	local var_1_0 = var_0_1.playVoice(var_0_1.sounds[arg_1_0], arg_1_2 or 1, arg_1_1)

	if not var_1_0 or not var_1_0:isPlaying() then
		return
	end

	if arg_1_3 and arg_1_3 > 0 then
		var_1_0:seek(arg_1_3)
	end

	if arg_1_4 then
		var_0_10[#var_0_10 + 1] = {
			v = var_1_0,
			level = var_1_0:getVolume(),
			t = arg_1_4
		}
	end
end

local function var_0_12(arg_2_0)
	for iter_2_0, iter_2_1 in ipairs(arg_2_0.layers) do
		var_0_11(iter_2_1[1], iter_2_1[2], iter_2_1[3], nil, iter_2_1[4])
	end

	return arg_2_0
end

function var_0_2.update(arg_3_0)
	for iter_3_0 = #var_0_10, 1, -1 do
		local var_3_0 = var_0_10[iter_3_0]

		var_3_0.t = var_3_0.t - arg_3_0

		if var_3_0.t <= -var_0_7 or not var_3_0.v:isPlaying() then
			var_3_0.v:stop()
			table.remove(var_0_10, iter_3_0)
		elseif var_3_0.t < 0 then
			var_3_0.v:setVolume(var_3_0.level * (1 + var_3_0.t / var_0_7))
		end
	end
end

function var_0_2.affixBeat(arg_4_0)
	local var_4_0 = var_0_6[arg_4_0]

	return var_4_0 and var_0_12(var_4_0)
end

local var_0_13 = {
	flash = 0.8,
	shake = 26,
	push = 4,
	layers = {
		{
			"coinImpact",
			1
		},
		{
			"arcaneBody",
			0.5,
			1.1,
			1.2
		},
		{
			"glyphLight",
			0.8,
			1.1
		},
		{
			"coinImpactLit",
			0.7,
			0.9
		},
		{
			"magicSparkle2",
			0.6,
			1.2
		},
		{
			"magicSparkle",
			0.5,
			1.4
		}
	}
}

function var_0_2.doubleHit()
	return var_0_12(var_0_13)
end

local function var_0_14(arg_6_0)
	return not arg_6_0.isEmpty and not arg_6_0.isTicket and not arg_6_0.isPickle and arg_6_0.type
end

local function var_0_15(arg_7_0)
	local var_7_0
	local var_7_1 = 0

	for iter_7_0, iter_7_1 in ipairs(arg_7_0) do
		if var_0_14(iter_7_1) then
			local var_7_2 = iter_7_1.type.rarity

			if var_0_3[var_7_2] and var_7_1 < var_0_4[var_7_2] then
				var_7_0, var_7_1 = var_7_2, var_0_4[var_7_2]
			end
		end
	end

	return var_7_0
end

local function var_0_16(arg_8_0)
	local var_8_0

	for iter_8_0, iter_8_1 in ipairs(arg_8_0) do
		if var_0_14(iter_8_1) then
			for iter_8_2, iter_8_3 in ipairs(iter_8_1.affixes or {}) do
				if var_0_6[iter_8_3.id] and var_0_6[iter_8_3.id].riser then
					local var_8_1 = var_0_0.REVEAL_POP_WAIT + var_0_0.beatDelay(iter_8_2)

					var_8_0 = math.min(var_8_0 or var_8_1, var_8_1)

					break
				end
			end
		end
	end

	return var_8_0
end

function var_0_2.atPop(arg_9_0)
	local var_9_0 = var_0_15(arg_9_0)
	local var_9_1 = var_0_16(arg_9_0)

	if var_9_1 then
		local var_9_2 = var_9_0 and var_0_3[var_9_0].freeze or 0

		var_0_11("voidRiser", var_0_9, 1, math.max(0, var_0_8 - var_9_1 - var_9_2))
	end

	return var_9_0 and var_0_12(var_0_3[var_9_0])
end

return var_0_2
