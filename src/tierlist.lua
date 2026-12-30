local var_0_0 = require("util")
local var_0_1 = require("kvfile")
local var_0_2 = {}

var_0_2.FILE = "tierlist.txt"
var_0_2.TIERS = {
	{
		id = "S",
		color = {
			0.95,
			0.3,
			0.18
		}
	},
	{
		id = "A",
		color = {
			1,
			0.62,
			0.16
		}
	},
	{
		id = "B",
		color = {
			1,
			0.8,
			0.18
		}
	},
	{
		id = "C",
		color = {
			0.1,
			0.68,
			0.36
		}
	},
	{
		id = "D",
		color = {
			0.06,
			0.56,
			1
		}
	},
	{
		id = "E",
		color = {
			0.6,
			0.3,
			0.98
		}
	},
	{
		id = "F",
		color = {
			0.98,
			0.3,
			0.9
		}
	}
}
var_0_2.ORDER = {
	"anchovy",
	"sardine",
	"red_sardine",
	"green_sardine",
	"purple_sardine",
	"brisling",
	"trout",
	"garfish",
	"carp",
	"salmon",
	"the_salmon",
	"cod",
	"eel",
	"goldfish",
	"snapper",
	"tentacle",
	"worm",
	"curly_worm",
	"wom",
	"squary_worm",
	"blue_worm",
	"sturgeon",
	"censored_sardine",
	"invisible_sardine",
	"shark_fin",
	"shark_tooth",
	"capelin",
	"white_anchovy",
	"piranha",
	"angelfish",
	"moon_jelly",
	"sea_nettle",
	"box_jelly",
	"tilapia",
	"perch",
	"brook_trout",
	"tripletail",
	"herring",
	"arowana",
	"king_mackerel",
	"no_texture",
	"crab_leg",
	"crab_claw",
	"crab_shell",
	"biscuit_star",
	"bat_star",
	"cushion_star",
	"blood_star",
	"sunflower_star",
	"cockle",
	"scallop",
	"sand_dollar",
	"nautilus",
	"jumbo_shrimp",
	"candy_cane",
	"pistol_shrimp",
	"peacock_mantis",
	"hatchetfish",
	"viperfish",
	"lanternfish",
	"anglerfish",
	"art_sardine_1",
	"art_sardine_2",
	"art_sardine_3",
	"art_sardine_4",
	"art_sardine_5",
	"grouper",
	"flounder",
	"stingray",
	"eagle_ray",
	"manta_ray",
	"kite",
	"sheepshead",
	"wolffish",
	"monkfish",
	"blobfish",
	"mirror",
	"pipefish",
	"leafy_dragon",
	"amberjack",
	"yellowtail",
	"mahi_mahi",
	"wahoo",
	"cuttlefish",
	"squid",
	"blue_squid",
	"dumbo_octopus",
	"giant_squid",
	"boxfish",
	"cowfish",
	"pufferfish",
	"ocean_sunfish",
	"ling",
	"pollock",
	"gurnard",
	"lumpfish",
	"dogfish",
	"hammerhead",
	"mako",
	"great_white",
	"carrot",
	"bonito",
	"skipjack",
	"barracuda",
	"spearfish",
	"sailfish",
	"black_marlin",
	"blue_marlin",
	"toadfish",
	"goatfish",
	"squirrelfish",
	"unicornfish",
	"hagfish",
	"lamprey",
	"lungfish",
	"coelacanth",
	"arapaima",
	"giant_trevally",
	"basking_shark",
	"whale_shark",
	"ponyfish",
	"pinecone_fish",
	"cookiecutter",
	"dragonfish",
	"rock_crab",
	"king_crab",
	"sun_crab",
	"icefish",
	"toothfish",
	"ice_scream",
	"frogfish",
	"handfish",
	"paddlefish",
	"sculpin",
	"goby",
	"sea_hare",
	"sea_pig",
	"fry",
	"sea_urchin",
	"bonefish",
	"snook",
	"permit",
	"tarpon",
	"stargazer",
	"ratfish",
	"ghost_shark",
	"moonfish",
	"bristlemouth",
	"tripod_fish",
	"coffinfish",
	"stick",
	"haricot_bean",
	"kidney_bean",
	"pinto_bean",
	"black_bean",
	"glitching_fish",
	"fish_lord",
	"bingbong",
	"fih",
	"fishbone",
	"frozen_sardine",
	"fishnt",
	"picklefish",
	"googly_sardine",
	"car_shrimp",
	"lifelike_sardine"
}
var_0_2.INDEX = {}

for iter_0_0, iter_0_1 in ipairs(var_0_2.ORDER) do
	var_0_2.INDEX[iter_0_1] = iter_0_0
end

function var_0_2.inSet(arg_1_0)
	return var_0_2.INDEX[arg_1_0] ~= nil and require("fish").byId[arg_1_0] ~= nil
end

local var_0_3 = 7341
local var_0_4 = 10
local var_0_5 = 8
local var_0_6 = var_0_5^var_0_4
local var_0_7 = 2147483629
local var_0_8 = 1767225600
local var_0_9 = false
local var_0_10 = {}
local var_0_11 = {}
local var_0_12
local var_0_13 = 0

local function var_0_14()
	var_0_9, var_0_12, var_0_13 = false, nil, var_0_13 + 1
	var_0_10, var_0_11 = {}, {}

	for iter_2_0 = 1, #var_0_2.TIERS do
		var_0_10[iter_2_0] = {}
	end
end

var_0_14()

function var_0_2.load()
	var_0_14()

	for iter_3_0, iter_3_1 in var_0_1.pairs(var_0_2.FILE) do
		if iter_3_0 == "owned" then
			var_0_9 = iter_3_1 == "1"
		elseif iter_3_0 == "voted" then
			var_0_12 = iter_3_1
		else
			local var_3_0 = tonumber(iter_3_0:match("^row%.(%d+)$"))

			if var_3_0 and var_0_10[var_3_0] then
				for iter_3_2 in iter_3_1:gmatch("[%w_]+") do
					if var_0_2.inSet(iter_3_2) and not var_0_11[iter_3_2] then
						var_0_10[var_3_0][#var_0_10[var_3_0] + 1] = iter_3_2
						var_0_11[iter_3_2] = var_3_0
					end
				end
			end
		end
	end
end

function var_0_2.save()
	local var_4_0 = {}

	if var_0_9 then
		var_4_0.owned = "1"
	end

	if var_0_12 then
		var_4_0.voted = var_0_12
	end

	for iter_4_0, iter_4_1 in ipairs(var_0_10) do
		if #iter_4_1 > 0 then
			var_4_0["row." .. iter_4_0] = table.concat(iter_4_1, ",")
		end
	end

	var_0_1.dump(var_0_2.FILE, var_4_0)
end

function var_0_2.owned()
	return require("state").tierlistOwned == true
end

function var_0_2.legacyOwned()
	return var_0_9
end

function var_0_2.version()
	return var_0_13
end

function var_0_2.rows()
	return var_0_10
end

function var_0_2.tierOf(arg_9_0)
	return var_0_11[arg_9_0]
end

function var_0_2.grant()
	if var_0_2.owned() then
		return
	end

	require("state").tierlistOwned = true
	var_0_13 = var_0_13 + 1

	require("save").snapshot()
end

function var_0_2.unplaced()
	local var_11_0 = {}

	for iter_11_0, iter_11_1 in ipairs(var_0_2.ORDER) do
		if not var_0_11[iter_11_1] and var_0_2.inSet(iter_11_1) then
			var_11_0[#var_11_0 + 1] = iter_11_1
		end
	end

	return var_11_0
end

function var_0_2.place(arg_12_0, arg_12_1, arg_12_2)
	if not var_0_2.inSet(arg_12_0) then
		return
	end

	local var_12_0 = var_0_11[arg_12_0]

	if var_12_0 then
		for iter_12_0, iter_12_1 in ipairs(var_0_10[var_12_0]) do
			if iter_12_1 == arg_12_0 then
				table.remove(var_0_10[var_12_0], iter_12_0)

				if var_12_0 == arg_12_1 and arg_12_2 and iter_12_0 < arg_12_2 then
					arg_12_2 = arg_12_2 - 1
				end

				break
			end
		end

		var_0_11[arg_12_0] = nil
	end

	if arg_12_1 and var_0_10[arg_12_1] then
		local var_12_1 = var_0_10[arg_12_1]

		arg_12_2 = var_0_0.clamp(arg_12_2 or #var_12_1 + 1, 1, #var_12_1 + 1)

		table.insert(var_12_1, arg_12_2, arg_12_0)

		var_0_11[arg_12_0] = arg_12_1
	end

	var_0_13 = var_0_13 + 1

	var_0_2.save()
end

function var_0_2.pack()
	local var_13_0 = {}
	local var_13_1 = math.ceil(#var_0_2.ORDER / var_0_4)

	for iter_13_0 = 1, var_13_1 do
		local var_13_2 = 0
		local var_13_3 = 1

		for iter_13_1 = 1, var_0_4 do
			local var_13_4 = var_0_2.ORDER[(iter_13_0 - 1) * var_0_4 + iter_13_1]

			var_13_2 = var_13_2 + (var_13_4 and var_0_11[var_13_4] or 0) * var_13_3
			var_13_3 = var_13_3 * var_0_5
		end

		var_13_0[iter_13_0] = var_13_2
	end

	local var_13_5 = var_13_1

	for iter_13_2, iter_13_3 in ipairs(var_13_0) do
		var_13_5 = (var_13_5 + iter_13_3) % var_0_7
	end

	local var_13_6 = {
		var_0_3,
		var_13_5
	}

	for iter_13_4, iter_13_5 in ipairs(var_13_0) do
		var_13_6[#var_13_6 + 1] = iter_13_5
	end

	return var_13_6
end

function var_0_2.unpack(arg_14_0)
	if type(arg_14_0) ~= "table" or arg_14_0[1] ~= var_0_3 or #arg_14_0 < 3 then
		return nil
	end

	local var_14_0 = #arg_14_0 - 2
	local var_14_1 = #arg_14_0 - 2

	for iter_14_0 = 3, #arg_14_0 do
		local var_14_2 = arg_14_0[iter_14_0]

		if type(var_14_2) ~= "number" or var_14_2 ~= var_14_2 or var_14_2 < 0 or var_14_2 >= var_0_6 or var_14_2 % 1 ~= 0 then
			return nil
		end

		var_14_1 = (var_14_1 + var_14_2) % var_0_7
	end

	if var_14_1 ~= arg_14_0[2] then
		return nil
	end

	local var_14_3 = {}
	local var_14_4 = false

	for iter_14_1 = 1, var_14_0 do
		local var_14_5 = arg_14_0[iter_14_1 + 2]

		for iter_14_2 = 1, var_0_4 do
			local var_14_6 = var_14_5 % var_0_5

			var_14_5 = (var_14_5 - var_14_6) / var_0_5

			if var_14_6 >= 1 and var_14_6 <= #var_0_2.TIERS then
				var_14_3[(iter_14_1 - 1) * var_0_4 + iter_14_2] = var_14_6
				var_14_4 = true
			end
		end
	end

	return var_14_4 and var_14_3 or nil
end

local function var_0_15(arg_15_0)
	return table.concat(arg_15_0, ".")
end

function var_0_2.anyPlaced()
	for iter_16_0, iter_16_1 in ipairs(var_0_10) do
		if #iter_16_1 > 0 then
			return true
		end
	end

	return false
end

function var_0_2.hasVoted()
	return var_0_12 ~= nil
end

function var_0_2.voteCurrent()
	return var_0_12 ~= nil and var_0_12 == var_0_15(var_0_2.pack())
end

function var_0_2.vote()
	if not var_0_2.anyPlaced() then
		return "empty"
	end

	local var_19_0 = var_0_2.pack()

	var_0_12 = var_0_15(var_19_0)
	var_0_13 = var_0_13 + 1

	var_0_2.save()

	local var_19_1 = math.max(1, math.floor((os.time() - var_0_8) / 60))

	return require("steam").uploadTierVote(var_19_1, var_19_0) and "ok" or "offline"
end

local var_0_16 = {
	global = {
		ver = -1
	},
	friends = {
		ver = -1
	}
}

function var_0_2.community(arg_20_0)
	arg_20_0 = arg_20_0 == "friends" and "friends" or "global"

	local var_20_0 = require("steam").tierVotes(arg_20_0)

	if var_20_0 == nil then
		return nil
	end

	if var_20_0 == false then
		return false
	end

	local var_20_1 = var_0_16[arg_20_0]

	if var_20_1.rows == var_20_0 and var_20_1.ver == var_0_13 then
		return var_20_1.result
	end

	local var_20_2 = {}
	local var_20_3 = 0

	local function var_20_4(arg_21_0)
		var_20_3 = var_20_3 + 1

		for iter_21_0, iter_21_1 in pairs(arg_21_0) do
			local var_21_0 = var_20_2[iter_21_0]

			if not var_21_0 then
				var_21_0 = {}
				var_20_2[iter_21_0] = var_21_0
			end

			var_21_0[iter_21_1] = (var_21_0[iter_21_1] or 0) + 1
		end
	end

	for iter_20_0, iter_20_1 in ipairs(var_20_0) do
		local var_20_5 = var_0_2.unpack(iter_20_1)

		if var_20_5 then
			var_20_4(var_20_5)
		end
	end

	if var_0_12 then
		local var_20_6 = var_0_2.unpack(var_0_2.pack())

		if var_20_6 then
			var_20_4(var_20_6)
		end
	end

	local var_20_7 = {
		tierOf = {},
		share = {},
		avg = {},
		votes = var_20_3
	}

	for iter_20_2, iter_20_3 in pairs(var_20_2) do
		local var_20_8
		local var_20_9 = 0
		local var_20_10 = 0
		local var_20_11 = 0

		for iter_20_4 = 1, #var_0_2.TIERS do
			local var_20_12 = iter_20_3[iter_20_4] or 0

			if var_20_9 < var_20_12 then
				var_20_8, var_20_9 = iter_20_4, var_20_12
			end

			var_20_10, var_20_11 = var_20_10 + var_20_12, var_20_11 + var_20_12 * iter_20_4
		end

		local var_20_13 = var_0_2.ORDER[iter_20_2]

		if var_20_8 and var_20_13 and var_0_2.inSet(var_20_13) then
			var_20_7.tierOf[var_20_13], var_20_7.share[var_20_13], var_20_7.avg[var_20_13] = var_20_8, var_20_9 / var_20_10, var_20_11 / var_20_10
		end
	end

	var_20_1.rows, var_20_1.ver, var_20_1.result = var_20_0, var_0_13, var_20_7

	return var_20_7
end

function var_0_2.orderedRows(arg_22_0)
	local var_22_0 = {}

	for iter_22_0, iter_22_1 in ipairs(var_0_10) do
		for iter_22_2, iter_22_3 in ipairs(iter_22_1) do
			var_22_0[iter_22_3] = iter_22_0 * 10000 + iter_22_2
		end
	end

	local var_22_1 = {}

	for iter_22_4 = 1, #var_0_2.TIERS do
		var_22_1[iter_22_4] = {}
	end

	for iter_22_5, iter_22_6 in ipairs(var_0_2.ORDER) do
		local var_22_2 = arg_22_0.tierOf[iter_22_6]

		if var_22_2 then
			var_22_1[var_22_2][#var_22_1[var_22_2] + 1] = iter_22_6
		end
	end

	local function var_22_3(arg_23_0, arg_23_1)
		local var_23_0 = arg_22_0.share[arg_23_0]
		local var_23_1 = arg_22_0.share[arg_23_1]

		if math.abs(var_23_0 - var_23_1) > 1e-09 then
			return var_23_1 < var_23_0
		end

		local var_23_2 = arg_22_0.avg[arg_23_0]
		local var_23_3 = arg_22_0.avg[arg_23_1]

		if math.abs(var_23_2 - var_23_3) > 1e-09 then
			return var_23_2 < var_23_3
		end

		local var_23_4 = var_22_0[arg_23_0] or math.huge
		local var_23_5 = var_22_0[arg_23_1] or math.huge

		if var_23_4 ~= var_23_5 then
			return var_23_4 < var_23_5
		end

		return var_0_2.INDEX[arg_23_0] < var_0_2.INDEX[arg_23_1]
	end

	for iter_22_7 = 1, #var_0_2.TIERS do
		table.sort(var_22_1[iter_22_7], var_22_3)
	end

	return var_22_1
end

return var_0_2
