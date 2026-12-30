local var_0_0 = require("resources")
local var_0_1 = require("prefs")
local var_0_2 = {}
local var_0_3 = 0.04
local var_0_4 = 0.3
local var_0_5 = 0.28
local var_0_6 = 0.12
local var_0_7 = 0.7
local var_0_8 = 0.3
local var_0_9 = 0.15
local var_0_10 = 0.3
local var_0_11
local var_0_12
local var_0_13 = 0
local var_0_14 = 1
local var_0_15 = 0
local var_0_16 = var_0_3

local function var_0_17(arg_1_0, arg_1_1, arg_1_2)
	if not arg_1_1 then
		return nil
	end

	local var_1_0
	local var_1_1

	for iter_1_0, iter_1_1 in ipairs(arg_1_0) do
		local var_1_2 = iter_1_1.type and iter_1_1.type.loopSound

		if var_1_2 and var_0_0.sounds[var_1_2] and iter_1_1.mode == "atSlot" then
			if iter_1_1 == arg_1_2 or iter_1_1.dropping or iter_1_1.boomerang then
				return iter_1_1, 1
			elseif iter_1_1.type.loopInCan and not iter_1_1.faceDown and not var_1_0 then
				var_1_0, var_1_1 = iter_1_1, iter_1_1.type.loopInCan
			end
		end
	end

	return var_1_0, var_1_1
end

local function var_0_18(arg_2_0, arg_2_1)
	if var_0_12 then
		var_0_12:stop()
	end

	var_0_11, var_0_12, var_0_13 = arg_2_1, var_0_0.sounds[arg_2_1], 0

	var_0_12:setLooping(true)
	var_0_12:setVolume(0)
	var_0_12:play()

	var_0_15, var_0_16 = 0, var_0_3

	local var_2_0 = arg_2_0.type.loopOnset and var_0_0.sounds[arg_2_0.type.loopOnset]

	if var_2_0 then
		var_0_0.playVoice(var_2_0, arg_2_0.type.loopPitch or 1, var_0_7)

		var_0_15, var_0_16 = var_0_5, var_0_6
	end
end

local function var_0_19(arg_3_0, arg_3_1)
	if arg_3_1 > var_0_13 then
		var_0_13 = math.min(arg_3_1, var_0_13 + arg_3_0 / var_0_16)
	else
		var_0_13 = math.max(arg_3_1, var_0_13 - arg_3_0 / var_0_4)
	end
end

local function var_0_20(arg_4_0, arg_4_1, arg_4_2)
	local var_4_0 = arg_4_0.type
	local var_4_1 = arg_4_0.dropping and not arg_4_2 and var_0_10 or 0
	local var_4_2 = 1
	local var_4_3 = 1

	if var_4_0.frames and (var_4_0.framePitch or var_4_0.frameVol) then
		local var_4_4 = require("fish").frameIndex(var_4_0, arg_4_0.seed)

		var_4_2 = var_4_0.framePitch and var_4_0.framePitch[var_4_4] or 1
		var_4_3 = var_4_0.frameVol and var_4_0.frameVol[var_4_4] or 1
	end

	var_0_12:setPitch((var_4_0.loopPitch or 1) * var_4_2 * (1 + var_0_9 * arg_4_1 + var_4_1))

	var_0_14 = (var_4_0.loopVol or 1) * var_4_3
end

function var_0_2.update(arg_5_0, arg_5_1, arg_5_2, arg_5_3)
	local var_5_0, var_5_1 = var_0_17(arg_5_1, arg_5_2, arg_5_3)
	local var_5_2 = var_5_0 and var_5_0.type.loopSound

	if var_5_2 and (var_5_2 ~= var_0_11 or var_0_13 <= 0 and var_0_15 <= 0) then
		var_0_18(var_5_0, var_5_2)
	end

	if not var_0_12 then
		return
	end

	if var_5_2 and var_0_15 > 0 then
		var_0_15 = var_0_15 - arg_5_0

		if var_0_15 > 0 then
			return
		end
	end

	var_0_19(arg_5_0, var_5_2 and var_5_1 or 0)

	if var_0_13 <= 0 and not var_5_2 then
		return var_0_2.stop()
	end

	local var_5_3 = var_5_0 and var_5_0.type.loopSteady
	local var_5_4 = var_5_0 and not var_5_3 and (var_5_0.holdT or 0) or 0

	if var_5_0 then
		var_0_20(var_5_0, var_5_4, var_5_3)
	end

	var_0_12:setVolume((var_0_1.get("sfxVolume") or 1) * var_0_7 * var_0_14 * var_0_13 * (1 + var_0_8 * var_5_4))
end

function var_0_2.stop()
	if var_0_12 then
		var_0_12:stop()
	end

	var_0_11, var_0_12, var_0_13, var_0_15 = nil, nil, 0, 0
end

return var_0_2
