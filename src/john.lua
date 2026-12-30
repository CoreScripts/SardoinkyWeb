local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("typewriter")
local var_0_3 = require("i18n").t
local var_0_4 = {}
local var_0_5 = {
	WAIT = 0.5,
	LEAN = 0.45
}
local var_0_6 = 0.4
local var_0_7 = 0.45
local var_0_8 = 0.22
local var_0_9 = 240
local var_0_10 = 10
local var_0_11 = 6
local var_0_12 = 46
local var_0_13 = 12
local var_0_14 = 18
local var_0_15 = 0.18
local var_0_16 = 10
local var_0_17 = require("camera").CINEMA_MAX + 24
local var_0_18 = 170
local var_0_19 = 8
local var_0_20 = 12
local var_0_21 = 6
local var_0_22 = 0.2
local var_0_23 = 0.07
local var_0_24 = 40
local var_0_25 = 0.4
local var_0_26 = {
	PX = 2.2,
	IDLE = 0.45,
	TALK = 1,
	ROT = 0.03,
	SPEED = 22
}
local var_0_27 = 0.09
local var_0_28 = 0.05
local var_0_29 = {
	john = {
		tremble = 1,
		last = "john.last",
		explodes = true,
		shrimpTalk = "john",
		speed = 34,
		told = "johnTold",
		rolled = "johnRolled",
		voice = {
			vol = 0.16,
			pitch = 1.12,
			step = 0.03
		},
		script = {
			"john.light",
			"john.where",
			"john.sold",
			"john.boss",
			"john.breathe",
			"john.promise"
		},
		choices = {
			["john.where"] = {
				"john.re_where_a",
				"john.re_where_b"
			},
			["john.sold"] = {
				"john.re_sold_a",
				"john.re_sold_b"
			},
			["john.boss"] = {
				"john.re_boss_a",
				"john.re_boss_b"
			},
			["john.promise"] = {
				"john.re_promise_a",
				"john.re_promise_b"
			}
		},
		answers = {
			["john.re_boss_b"] = "john.ans_boss_b",
			["john.re_boss_a"] = "john.ans_boss_a",
			["john.re_sold_b"] = "john.ans_sold_b",
			["john.re_sold_a"] = "john.ans_sold_a",
			["john.re_where_b"] = "john.ans_where_b",
			["john.re_where_a"] = "john.ans_where_a",
			["john.re_promise_b"] = "john.ans_promise_b",
			["john.re_promise_a"] = "john.ans_promise_a"
		},
		idle = {
			{
				key = "john.panic_1",
				wait = 4,
				shake = 1.5
			},
			{
				key = "john.panic_2",
				wait = 3.5,
				shake = 2.2
			},
			{
				key = "john.panic_3",
				wait = 3,
				shake = 3.2
			},
			{
				key = "john.scream",
				wait = 2.5,
				shake = 5
			}
		},
		fiddle = {
			{
				key = "john.fiddle_1",
				shake = 1.3
			},
			{
				key = "john.fiddle_2",
				shake = 2.2
			},
			{
				key = "john.fiddle_3",
				shake = 3.2
			}
		}
	},
	barry = {
		tremble = 0.45,
		last = "barry.last",
		shrimpTalk = "barry",
		speed = 28,
		told = "barryTold",
		rolled = "barryRolled",
		voice = {
			vol = 0.16,
			pitch = 1,
			step = 0.02
		},
		script = {
			"barry.hello",
			"barry.who",
			"barry.sell"
		},
		choices = {
			["barry.who"] = {
				"barry.re_who_a",
				"barry.re_who_b"
			},
			["barry.sell"] = {
				"barry.re_sell_a",
				"barry.re_sell_b"
			}
		},
		answers = {
			["barry.re_sell_b"] = "barry.ans_sell_b",
			["barry.re_sell_a"] = "barry.ans_sell_a",
			["barry.re_who_b"] = "barry.ans_who_b",
			["barry.re_who_a"] = "barry.ans_who_a"
		},
		idle = {
			{
				key = "barry.idle_1",
				wait = 6
			},
			{
				key = "barry.idle_2",
				wait = 8,
				shake = 1.6
			},
			{
				key = "barry.idle_3",
				wait = 10
			}
		},
		fiddle = {
			{
				key = "barry.fiddle_1"
			},
			{
				key = "barry.fiddle_2",
				shake = 1.3
			},
			{
				key = "barry.fiddle_3",
				shake = 1.3
			}
		}
	}
}
local var_0_30 = {
	SQUASH = 0.28,
	SPIN = 0.5,
	DELAY = 0.45,
	SWELL = 0.35,
	SQUASH_T = 0.35,
	SIZE = 240,
	SPRING_W = 24,
	SPRING_K = 13,
	LIFE = 0.7,
	TIME = 2,
	FADE = 0.28
}
local var_0_31 = {
	GROW = 2.2,
	ALPHA = 0.6,
	TIME = 0.22
}
local var_0_32 = {
	DECAY = 5,
	PX = 20,
	SPEED = 40
}
local var_0_33 = {
	VX = 1150,
	GROW = 0.45,
	SPIN = 13,
	G = 1600,
	VY = -1150
}
local var_0_34
local var_0_35 = 0
local var_0_36
local var_0_37
local var_0_38
local var_0_39 = 0
local var_0_40 = 0
local var_0_41 = 0
local var_0_42
local var_0_43
local var_0_44
local var_0_45
local var_0_46
local var_0_47
local var_0_48
local var_0_49 = {}

function var_0_4.configure(arg_1_0)
	var_0_49 = arg_1_0 or {}
end

local var_0_50 = 0
local var_0_51 = 0
local var_0_52 = 0
local var_0_53
local var_0_54
local var_0_55
local var_0_56
local var_0_57
local var_0_58
local var_0_59
local var_0_60 = {}
local var_0_61
local var_0_62
local var_0_63 = 4
local var_0_64 = var_0_2.new({
	speed = 34,
	width = var_0_9 - var_0_10 * 2,
	onLetter = function(arg_2_0, arg_2_1)
		if arg_2_0 % 2 == 0 and arg_2_1.ch ~= " " then
			local var_2_0 = (var_0_38 or var_0_29.john).voice
			local var_2_1 = var_2_0.pitch + arg_2_1.ch:byte(1) % 7 * var_2_0.step

			if arg_2_1.fx == "sad" then
				var_2_1 = var_2_1 * 0.85
			elseif arg_2_1.fx == "shake" then
				var_2_1 = var_2_1 * (0.95 + love.math.random() * 0.15)
			end

			var_0_1.playVoice(var_0_1.sounds.shrimpVoice, var_2_1, var_2_0.vol)
		end
	end
})

local function var_0_65(arg_3_0)
	if not arg_3_0 then
		return nil
	end

	local var_3_0 = require("fish").byId

	for iter_3_0, iter_3_1 in pairs(var_0_29) do
		if var_3_0[iter_3_0] and var_3_0[iter_3_0].onceIn == arg_3_0.id then
			return iter_3_0, iter_3_1
		end
	end
end

function var_0_4.forceFor(arg_4_0, arg_4_1)
	local var_4_0 = require("state")
	local var_4_1, var_4_2 = var_0_65(arg_4_0)

	if not var_4_2 or var_4_0[var_4_2.rolled] then
		return arg_4_1
	end

	if arg_4_1 and (arg_4_1.species or arg_4_1.printed) or require("net").started then
		return arg_4_1
	end

	local var_4_3 = require("fish").byId[var_4_1]

	if not var_4_3 then
		return arg_4_1
	end

	local var_4_4 = {}

	for iter_4_0, iter_4_1 in pairs(arg_4_1 or {}) do
		var_4_4[iter_4_0] = iter_4_1
	end

	var_4_4.species = var_4_3
	var_4_0[var_4_2.rolled] = true

	require("save").markDirty()

	return var_4_4
end

local function var_0_66(arg_5_0)
	var_0_54, var_0_55 = arg_5_0

	var_0_64:open(function()
		return var_0_3(var_0_53[var_0_54])
	end)

	var_0_57, var_0_58, var_0_59, var_0_60 = nil, nil, nil, {}
end

local function var_0_67()
	return var_0_53 and var_0_54 and var_0_38 and var_0_38.choices[var_0_53[var_0_54]]
end

local function var_0_68()
	return var_0_55 ~= nil and var_0_67() ~= nil and not var_0_58
end

local function var_0_69()
	if var_0_36 then
		var_0_36.talkArt, var_0_36.shiver = nil
	end

	local var_9_0 = var_0_38 and var_0_38.shrimpTalk

	var_0_61, var_0_62 = nil
	var_0_34, var_0_53, var_0_54, var_0_36, var_0_37, var_0_38 = nil

	if var_9_0 then
		require("mrshrimp").queueTalk(var_9_0, true)
	end
end

local function var_0_70()
	var_0_34, var_0_35 = "sell", 0
	var_0_53, var_0_56 = {
		var_0_38.last
	}, 0
	var_0_39, var_0_40, var_0_41 = 0, 0, 0

	var_0_66(1)
end

local function var_0_71()
	var_0_39, var_0_40 = var_0_39 + 1, 0
	var_0_53, var_0_56 = {
		var_0_38.idle[var_0_39].key
	}, 0

	var_0_66(1)
end

local function var_0_72()
	local var_12_0 = var_0_38.fiddle
	local var_12_1 = var_0_38.idle

	var_0_41 = var_0_41 + 1

	if var_0_38.explodes and (var_0_41 > #var_12_0 or var_0_39 == #var_12_1) then
		var_0_39 = #var_12_1 - 1

		return var_0_71()
	end

	var_0_41 = math.min(var_0_41, #var_12_0)
	var_0_53, var_0_56 = {
		var_12_0[var_0_41].key
	}, 0
	var_0_40 = 0

	var_0_66(1)
end

local function var_0_73()
	if not var_0_36 then
		return
	end

	if not var_0_49.explode or not var_0_49.explode(var_0_36) then
		var_0_40 = 0

		return
	end

	var_0_43, var_0_44 = var_0_36.bodyGX, var_0_36.bodyGY
	var_0_46, var_0_47, var_0_48 = var_0_36.mouthGX, var_0_36.mouthGY
	var_0_36.talkArt, var_0_36.shiver = nil
	var_0_34, var_0_35, var_0_42, var_0_45 = "boom", 0, 0, false
	var_0_53, var_0_54 = nil

	var_0_1.playVoice(var_0_1.sounds.pearlBreak, 0.8, 0.9)
	var_0_1.playVoice(var_0_1.sounds.thudClick, 0.7, 1)
	var_0_1.playVoice(var_0_1.sounds.canLid, 0.6, 0.8)
end

local function var_0_74()
	if var_0_54 < #var_0_53 then
		var_0_66(var_0_54 + 1)
	else
		var_0_70()
	end
end

local function var_0_75(arg_15_0)
	var_0_58, var_0_59, var_0_57 = arg_15_0, 0, arg_15_0

	var_0_1.playVoice(var_0_1.sounds.typeBlip, 1.4, 0.35)
end

local function var_0_76()
	if var_0_34 ~= "talk" or not var_0_53 then
		return
	end

	if not var_0_55 then
		var_0_64:finish()

		var_0_55 = 0
	elseif var_0_58 then
		return
	elseif var_0_67() then
		var_0_75(var_0_57 or 1)
	else
		var_0_74()
	end
end

local function var_0_77(arg_17_0)
	if not var_0_68() then
		return
	end

	local var_17_0 = #var_0_67()

	var_0_57 = var_0_57 and (var_0_57 - 1 + arg_17_0) % var_17_0 + 1 or arg_17_0 > 0 and 1 or var_17_0
end

local function var_0_78(arg_18_0)
	if not var_0_36 then
		return
	end

	local var_18_0 = var_0_38.idle
	local var_18_1 = var_0_38.fiddle
	local var_18_2 = math.max(var_18_0[var_0_39] and var_18_0[var_0_39].shake or 1, var_18_1[var_0_41] and var_18_1[var_0_41].shake or 1)
	local var_18_3 = (arg_18_0 and var_0_26.TALK or var_0_26.IDLE) * var_18_2 * var_0_38.tremble
	local var_18_4 = love.timer.getTime() * var_0_26.SPEED
	local var_18_5 = var_0_36.shiver or {}

	var_18_5[1] = (love.math.noise(var_18_4, 1.7) * 2 - 1) * var_0_26.PX * var_18_3
	var_18_5[2] = (love.math.noise(var_18_4, 9.3) * 2 - 1) * var_0_26.PX * var_18_3
	var_18_5[3] = (love.math.noise(var_18_4, 4.1) * 2 - 1) * var_0_26.ROT * var_18_3
	var_0_36.shiver = var_18_5
end

local function var_0_79(arg_19_0)
	if not var_0_53 then
		return var_0_78(false)
	end

	var_0_56 = math.min(var_0_15, var_0_56 + arg_19_0)

	var_0_64:update(arg_19_0)

	if not var_0_55 then
		if var_0_64.done then
			var_0_55 = 0
		end
	else
		var_0_55 = var_0_55 + arg_19_0

		if var_0_58 then
			var_0_59 = var_0_59 + arg_19_0

			if var_0_59 >= var_0_25 then
				local var_19_0 = var_0_38.answers[var_0_67()[var_0_58]]

				if var_19_0 then
					local var_19_1 = {}

					for iter_19_0 = 1, var_0_54 do
						var_19_1[iter_19_0] = var_0_53[iter_19_0]
					end

					var_19_1[var_0_54 + 1] = var_19_0

					for iter_19_1 = var_0_54 + 1, #var_0_53 do
						var_19_1[#var_19_1 + 1] = var_0_53[iter_19_1]
					end

					var_0_53 = var_19_1
				end

				var_0_74()
			end
		end
	end

	if var_0_36 then
		local var_19_2 = var_0_53 and not var_0_55 and var_0_64.wait <= 0

		var_0_36.talkArt = var_19_2 and var_0_64.t % (var_0_27 + var_0_28) < var_0_27 or nil

		var_0_78(var_19_2)
	end
end

function var_0_4.holds()
	return var_0_34 == "lean" or var_0_34 == "talk" or var_0_34 == "boom"
end

function var_0_4.showing()
	return var_0_34 ~= nil or var_0_51 > 0
end

function var_0_4.selling()
	return var_0_34 == "sell"
end

function var_0_4.locksCan(arg_23_0)
	return var_0_34 ~= nil and arg_23_0 ~= nil and arg_23_0 == var_0_36
end

function var_0_4.wantsMusic()
	return var_0_34 ~= nil
end

function var_0_4.reset()
	if var_0_36 then
		var_0_36.talkArt, var_0_36.shiver = nil
	end

	var_0_61, var_0_62 = nil
	var_0_34, var_0_35, var_0_36, var_0_37, var_0_38, var_0_50, var_0_51, var_0_52 = nil, 0, nil, nil, nil, 0, 0, 0
	var_0_53, var_0_54, var_0_55, var_0_56, var_0_57, var_0_58, var_0_59 = nil
	var_0_60 = {}
	var_0_39, var_0_40, var_0_41, var_0_42, var_0_43, var_0_44, var_0_45 = 0, 0, 0
	var_0_46, var_0_47, var_0_48 = nil

	require("camera").holdBars(false, "john")
end

local function var_0_80(arg_26_0)
	var_0_34, var_0_35, var_0_36 = "lean", 0, arg_26_0
	var_0_37, var_0_38 = require("fish").byId[arg_26_0.type.id], var_0_29[arg_26_0.type.id]
	var_0_64.speed = var_0_38.speed

	var_0_1.playVoice(var_0_1.sounds.sweetSpot, 0.9, 0.4)
end

function var_0_4.update(arg_27_0, arg_27_1, arg_27_2, arg_27_3)
	if var_0_34 == "sell" and var_0_36 then
		local var_27_0 = arg_27_3 == var_0_36 or var_0_36.dropping

		if var_27_0 and var_0_53 then
			var_0_53, var_0_54 = nil
			var_0_36.talkArt = nil
		elseif not var_27_0 and not var_0_53 and (var_0_36.holdT or 0) <= 0 then
			var_0_72()
		end
	end

	local var_27_1 = require("state")

	if not var_0_34 then
		local var_27_2 = arg_27_1 and arg_27_1.type and var_0_29[arg_27_1.type.id]
		local var_27_3 = var_27_2 and arg_27_2 and arg_27_1.mode == "atSlot" and not var_27_1[var_27_2.told] and not require("net").started

		var_0_50 = var_27_3 and var_0_50 + arg_27_0 or 0

		if var_27_3 and var_0_50 >= var_0_5.WAIT then
			var_0_50 = 0
			var_27_1[var_27_2.told] = true

			require("save").markDirty()
			var_0_80(arg_27_1)
		end
	elseif var_0_36 and arg_27_1 ~= var_0_36 then
		var_0_69()
	end

	var_0_51 = var_0_0.clamp(var_0_51 + (var_0_34 and arg_27_0 or -arg_27_0) / var_0_6, 0, 1)

	local var_27_4 = var_0_34 == "lean" or var_0_34 == "talk"

	var_0_52 = var_0_0.clamp(var_0_52 + (var_27_4 and arg_27_0 or -arg_27_0) / var_0_6, 0, 1)

	require("camera").holdBars(var_0_34 ~= nil, "john")

	if not var_0_34 then
		return
	end

	var_0_35 = var_0_35 + arg_27_0

	if var_0_34 == "lean" and var_0_35 >= var_0_5.LEAN then
		var_0_34, var_0_35 = "talk", 0
		var_0_53, var_0_56 = {
			unpack(var_0_38.script)
		}, 0

		var_0_66(1)
	elseif var_0_34 == "talk" then
		var_0_79(arg_27_0)
	elseif var_0_34 == "sell" then
		var_0_79(arg_27_0)

		if var_0_53 and var_0_55 then
			local var_27_5 = var_0_38.idle

			var_0_40 = var_0_40 + arg_27_0

			if var_0_39 < #var_27_5 and var_0_40 >= var_27_5[var_0_39 + 1].wait then
				var_0_71()
			elseif var_0_38.explodes and var_0_39 == #var_27_5 and var_0_40 >= var_0_30.DELAY then
				var_0_73()
			end
		end
	elseif var_0_34 == "boom" then
		var_0_42 = var_0_42 + arg_27_0

		if var_0_42 >= var_0_30.TIME and not var_0_45 then
			var_0_45 = true

			if var_0_49.finish then
				var_0_49.finish()
			end
		elseif var_0_42 >= var_0_30.TIME + 2 then
			var_0_69()
		end
	end
end

local function var_0_81(arg_28_0, arg_28_1)
	if not var_0_68() then
		return nil
	end

	for iter_28_0, iter_28_1 in ipairs(var_0_60) do
		if arg_28_0 >= iter_28_1.x and arg_28_0 <= iter_28_1.x + iter_28_1.w + var_0_11 and arg_28_1 >= iter_28_1.y and arg_28_1 <= iter_28_1.y + iter_28_1.h then
			return iter_28_0
		end
	end
end

function var_0_4.press(arg_29_0, arg_29_1)
	if not var_0_4.holds() then
		return false
	end

	if var_0_68() then
		local var_29_0 = var_0_81(arg_29_0, arg_29_1)

		if var_29_0 then
			var_0_75(var_29_0)
		end

		return true
	end

	var_0_76()

	return true
end

function var_0_4.hover(arg_30_0, arg_30_1)
	if not var_0_4.holds() then
		return false
	end

	local var_30_0 = var_0_81(arg_30_0, arg_30_1)

	if var_30_0 then
		var_0_57 = var_30_0
	end

	return var_30_0 ~= nil
end

function var_0_4.keypressed(arg_31_0)
	if not var_0_4.holds() or arg_31_0 == "escape" then
		return false
	end

	if arg_31_0 == "return" or arg_31_0 == "kpenter" or arg_31_0 == "space" then
		var_0_76()
	elseif arg_31_0 == "up" or arg_31_0 == "down" then
		var_0_77(arg_31_0 == "up" and -1 or 1)
	end

	return true
end

function var_0_4.gamepadpressed(arg_32_0)
	if not var_0_4.holds() or arg_32_0 == "start" then
		return false
	end

	if arg_32_0 == "a" or arg_32_0 == "x" then
		var_0_76()
	elseif arg_32_0 == "dpup" or arg_32_0 == "dpdown" then
		var_0_77(arg_32_0 == "dpup" and -1 or 1)
	end

	return true
end

local function var_0_82()
	if var_0_34 ~= "boom" or not var_0_42 then
		return 0, 0
	end

	local var_33_0 = var_0_32.PX * math.exp(-var_0_42 * var_0_32.DECAY)
	local var_33_1 = var_0_42 * var_0_32.SPEED

	return (love.math.noise(var_33_1, 3.3) * 2 - 1) * var_33_0, (love.math.noise(var_33_1, 7.7) * 2 - 1) * var_33_0
end

function var_0_4.pushZoom(arg_34_0, arg_34_1)
	local var_34_0, var_34_1 = var_0_82()

	if var_0_52 <= 0 and var_34_0 == 0 and var_34_1 == 0 then
		return false
	end

	love.graphics.push()
	love.graphics.translate(var_34_0, var_34_1)

	if var_0_52 > 0 then
		local var_34_2 = 1 + var_0_8 * var_0_0.smoothstep(var_0_52)

		love.graphics.translate(arg_34_0, arg_34_1)
		love.graphics.scale(var_34_2, var_34_2)
		love.graphics.translate(-arg_34_0, -arg_34_1)
	end

	return true
end

function var_0_4.drawDim(arg_35_0, arg_35_1)
	if var_0_51 <= 0 then
		return
	end

	love.graphics.setColor(0, 0, 0, var_0_7 * var_0_0.smoothstep(var_0_51))
	love.graphics.rectangle("fill", -arg_35_0, -arg_35_1, arg_35_0 * 3, arg_35_1 * 3)
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_83(arg_36_0, arg_36_1, arg_36_2, arg_36_3)
	local var_36_0 = arg_36_1 + math.sin(love.timer.getTime() * 6) * arg_36_2 * 0.35

	love.graphics.setColor(1, 1, 1, 0.85 * math.min(1, arg_36_3 / 0.25))
	love.graphics.polygon("fill", arg_36_0 - arg_36_2, var_36_0 - arg_36_2, arg_36_0 + arg_36_2, var_36_0 - arg_36_2, arg_36_0, var_36_0 + arg_36_2 * 0.3)
end

local var_0_84
local var_0_85
local var_0_86
local var_0_87
local var_0_88

require("i18n").onChange(function()
	var_0_84 = nil
end)

local function var_0_89(arg_38_0, arg_38_1, arg_38_2, arg_38_3, arg_38_4, arg_38_5)
	local var_38_0 = var_0_67()

	if not var_38_0 or not var_0_55 then
		return
	end

	local var_38_1 = var_0_1.fonts.small

	if var_0_84 ~= var_38_0 or var_0_85 ~= var_38_1 then
		local var_38_2 = var_38_1:getHeight() + 2

		var_0_86, var_0_87, var_0_88, var_0_84, var_0_85 = {}, 0, 0, var_38_0, var_38_1

		for iter_38_0, iter_38_1 in ipairs(var_38_0) do
			local var_38_3 = var_0_3(iter_38_1)
			local var_38_4, var_38_5 = var_38_1:getWrap(var_38_3, var_0_18)
			local var_38_6 = {
				text = var_38_3,
				w = var_38_4 + var_0_19 * 2,
				h = #var_38_5 * var_38_2 + var_0_19 * 2
			}

			var_0_86[iter_38_0] = var_38_6
			var_0_87 = var_0_87 + var_38_6.h + (iter_38_0 > 1 and var_0_21 or 0)
			var_0_88 = math.max(var_0_88, var_38_6.w)
		end
	end

	local function var_38_7(arg_39_0)
		if arg_39_0 > 0 then
			return arg_38_1 + arg_38_3 + var_0_11 + var_0_20 + var_0_88 + var_0_11 <= arg_38_0 - var_0_16
		end

		return arg_38_1 - var_0_20 - var_0_88 - var_0_11 >= var_0_16
	end

	local var_38_8 = var_38_7(arg_38_5) and arg_38_5 or var_38_7(-arg_38_5) and -arg_38_5 or nil
	local var_38_9 = (var_38_8 or arg_38_5) > 0
	local var_38_10 = var_38_9 and var_0_24 or -var_0_24
	local var_38_11 = var_38_8 and arg_38_2 + arg_38_4 - var_0_87 or math.max(var_0_17, arg_38_2 - var_0_21 - var_0_87)

	love.graphics.setFont(var_38_1)

	for iter_38_2, iter_38_3 in ipairs(var_0_86) do
		local var_38_12

		if var_38_8 then
			var_38_12 = var_38_9 and arg_38_1 + arg_38_3 + var_0_11 + var_0_20 or arg_38_1 - var_0_20 - iter_38_3.w - var_0_11
		else
			var_38_12 = var_38_9 and arg_38_1 + arg_38_3 - iter_38_3.w or arg_38_1
		end

		local var_38_13 = var_0_60[iter_38_2] or {}

		var_38_13.x, var_38_13.y, var_38_13.w, var_38_13.h = var_38_12, var_38_11, iter_38_3.w, iter_38_3.h
		var_0_60[iter_38_2] = var_38_13

		local var_38_14 = var_0_0.clamp((var_0_55 - (iter_38_2 - 1) * var_0_23) / var_0_22, 0, 1)
		local var_38_15 = var_0_0.easeOutCubic(var_38_14)
		local var_38_16 = var_38_14

		if var_0_58 and var_0_58 ~= iter_38_2 then
			var_38_16 = var_38_16 * math.max(0, 1 - var_0_59 / 0.15)
		end

		local var_38_17 = (var_0_58 or var_0_57) == iter_38_2
		local var_38_18 = var_38_12 + (1 - var_38_15) * var_38_10 + (var_38_17 and (var_38_9 and -6 or 6) or 0)

		if var_38_16 > 0 then
			love.graphics.setColor(1, 1, 1, var_38_16)
			love.graphics.polygon("fill", var_38_18, var_38_11 + iter_38_3.h, var_38_18 + iter_38_3.w, var_38_11 + iter_38_3.h, var_38_18 + iter_38_3.w + var_0_11, var_38_11, var_38_18 + var_0_11, var_38_11)

			if var_38_17 then
				love.graphics.setColor(0, 0, 0, var_38_16)
				love.graphics.setLineWidth(2)
				love.graphics.polygon("line", var_38_18 + 2, var_38_11 + iter_38_3.h - 2, var_38_18 + iter_38_3.w - 2, var_38_11 + iter_38_3.h - 2, var_38_18 + iter_38_3.w + var_0_11 - 2, var_38_11 + 2, var_38_18 + var_0_11 + 2, var_38_11 + 2)
				love.graphics.setLineWidth(1)
			end

			love.graphics.setColor(0, 0, 0, var_38_16)
			love.graphics.printf(iter_38_3.text, var_38_18 + var_0_11 / 2 + var_0_19, var_38_11 + var_0_19, var_0_18, "left")
		end

		var_38_11 = var_38_11 + iter_38_3.h + var_0_21
	end
end

local function var_0_90(arg_40_0, arg_40_1, arg_40_2, arg_40_3)
	local var_40_0, var_40_1 = var_0_64:size()
	local var_40_2 = math.max(60, var_40_0 + var_0_10 * 2)
	local var_40_3 = var_40_1 + var_0_10 * 2
	local var_40_4 = arg_40_3 > 0 and arg_40_1 + var_0_13 or arg_40_1 - var_0_13 - var_40_2 - var_0_11
	local var_40_5 = var_0_0.clamp(var_40_4, var_0_16, arg_40_0 - var_40_2 - var_0_11 - var_0_16)
	local var_40_6 = math.max(var_0_17, arg_40_2 - var_0_12 - var_40_3)
	local var_40_7 = var_0_0.easeOutBack(var_0_56 / var_0_15)

	love.graphics.push()
	love.graphics.translate(arg_40_1, arg_40_2)
	love.graphics.scale(var_40_7, var_40_7)
	love.graphics.translate(-arg_40_1, -arg_40_2)
	love.graphics.setColor(0, 0, 0, 1)
	love.graphics.polygon("fill", var_40_5, var_40_6 + var_40_3, var_40_5 + var_40_2, var_40_6 + var_40_3, var_40_5 + var_40_2 + var_0_11, var_40_6, var_40_5 + var_0_11, var_40_6)

	local var_40_8 = arg_40_3 > 0 and var_40_5 + 6 or var_40_5 + var_40_2 - var_0_14 - 6

	love.graphics.polygon("fill", var_40_8, var_40_6 + var_40_3 - 1, var_40_8 + var_0_14, var_40_6 + var_40_3 - 1, arg_40_1, arg_40_2 - 4)
	var_0_64:draw(var_40_5 + var_0_11 / 2 + var_0_10, var_40_6 + var_0_10)

	if var_0_55 and var_0_34 == "talk" and not var_0_67() then
		var_0_83(var_40_5 + var_40_2 - 9, var_40_6 + var_40_3 - 6, 4, var_0_55)
	end

	love.graphics.pop()
	var_0_89(arg_40_0, var_40_5, var_40_6, var_40_2, var_40_3, arg_40_3)
end

local function var_0_91(arg_41_0, arg_41_1)
	local var_41_0 = var_0_1.images.explosion

	if not var_41_0 or not var_0_42 then
		return
	end

	local var_41_1 = arg_41_0 / 2
	local var_41_2 = arg_41_1 / 2

	if var_0_43 then
		var_41_1, var_41_2 = love.graphics.inverseTransformPoint(var_0_43, var_0_44)
	end

	local var_41_3, var_41_4 = var_0_82()
	local var_41_5, var_41_6 = var_41_1 + var_41_3, var_41_2 + var_41_4
	local var_41_7 = var_0_42

	if var_41_7 >= var_0_30.LIFE then
		return
	end

	local var_41_8 = var_41_0:getWidth()
	local var_41_9 = var_41_0:getHeight()
	local var_41_10 = var_0_30.SIZE / var_41_8
	local var_41_11 = 1 - math.exp(-var_41_7 * var_0_30.SPRING_K) * math.cos(var_41_7 * var_0_30.SPRING_W)
	local var_41_12 = var_0_30.SQUASH * math.max(0, 1 - var_41_7 / var_0_30.SQUASH_T) * math.sin(var_41_7 * var_0_30.SPRING_W * 1.3)
	local var_41_13 = var_41_10 * math.max(0, var_41_11) * (1 + var_41_7 * var_0_30.SWELL)
	local var_41_14 = 1 - var_0_0.clamp((var_41_7 - (var_0_30.LIFE - var_0_30.FADE)) / var_0_30.FADE, 0, 1)
	local var_41_15 = var_41_7 * var_0_30.SPIN

	if var_41_7 < var_0_31.TIME then
		local var_41_16 = var_41_7 / var_0_31.TIME
		local var_41_17 = var_41_10 * (0.4 + var_0_31.GROW * var_0_0.easeOutCubic(var_41_16))

		love.graphics.setColor(1, 1, 1, var_0_31.ALPHA * (1 - var_41_16))
		love.graphics.draw(var_41_0, var_41_5, var_41_6, -var_41_15, var_41_17, var_41_17, var_41_8 / 2, var_41_9 / 2)
	end

	love.graphics.setColor(1, 1, 1, var_41_14)
	love.graphics.draw(var_41_0, var_41_5, var_41_6, var_41_15, var_41_13 * (1 + var_41_12), var_41_13 * (1 - var_41_12), var_41_8 / 2, var_41_9 / 2)
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_92(arg_42_0, arg_42_1)
	local var_42_0 = var_0_37 and var_0_1.images[var_0_37.talkSprite or var_0_37.sprite]

	if not var_42_0 or not var_0_42 then
		return
	end

	if not var_0_48 then
		if not var_0_43 or not var_0_46 then
			return
		end

		local var_42_1, var_42_2 = love.graphics.inverseTransformPoint(var_0_43, var_0_44)
		local var_42_3, var_42_4 = love.graphics.inverseTransformPoint(var_0_46, var_0_47)
		local var_42_5 = var_0_37.mouth
		local var_42_6 = var_42_5[1] - var_42_0:getWidth() / 2
		local var_42_7 = var_42_5[2] - var_42_0:getHeight() / 2
		local var_42_8 = var_42_3 - var_42_1
		local var_42_9 = var_42_4 - var_42_2
		local var_42_10 = math.sqrt(var_42_6 * var_42_6 + var_42_7 * var_42_7)

		if var_42_10 < 1 then
			return
		end

		var_0_48 = {
			x = var_42_1,
			y = var_42_2,
			s = math.sqrt(var_42_8 * var_42_8 + var_42_9 * var_42_9) / var_42_10,
			r = math.atan2(var_42_9, var_42_8) - math.atan2(var_42_7, var_42_6)
		}
	end

	local var_42_11 = var_0_42
	local var_42_12 = var_0_48.s * (1 + var_0_33.GROW * var_42_11)
	local var_42_13 = var_0_48.x + var_0_33.VX * var_42_11
	local var_42_14 = var_0_48.y + var_0_33.VY * var_42_11 + 0.5 * var_0_33.G * var_42_11 * var_42_11
	local var_42_15 = math.max(var_42_0:getWidth(), var_42_0:getHeight()) * var_42_12

	if arg_42_0 < var_42_13 - var_42_15 or var_42_14 + var_42_15 < 0 or arg_42_1 < var_42_14 - var_42_15 then
		return
	end

	local var_42_16, var_42_17 = var_0_82()

	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_42_0, var_42_13 + var_42_16, var_42_14 + var_42_17, var_0_48.r + var_0_33.SPIN * var_42_11, var_42_12, var_42_12, var_42_0:getWidth() / 2, var_42_0:getHeight() / 2)
end

function var_0_4.drawOverlay(arg_43_0, arg_43_1, arg_43_2)
	if arg_43_2 then
		love.graphics.pop()
	end

	if (var_0_34 == "talk" or var_0_34 == "sell") and var_0_53 and var_0_36 then
		local var_43_0 = arg_43_0 / 2
		local var_43_1 = arg_43_1 / 2
		local var_43_2 = -1

		if var_0_36.mouthGX then
			var_43_0, var_43_1 = love.graphics.inverseTransformPoint(var_0_36.mouthGX, var_0_36.mouthGY)
			var_43_2 = var_43_0 < love.graphics.inverseTransformPoint(var_0_36.bodyGX, var_0_36.bodyGY) and -1 or 1
		end

		if var_0_61 then
			local var_43_3 = 1 - math.exp(-love.timer.getDelta() * var_0_63)

			var_0_61, var_0_62 = var_0_61 + (var_43_0 - var_0_61) * var_43_3, var_0_62 + (var_43_1 - var_0_62) * var_43_3
		else
			var_0_61, var_0_62 = var_43_0, var_43_1
		end

		var_0_90(arg_43_0, var_0_61, var_0_62, var_43_2)
	end

	if var_0_34 == "boom" then
		var_0_91(arg_43_0, arg_43_1)
		var_0_92(arg_43_0, arg_43_1)
	end

	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_4
