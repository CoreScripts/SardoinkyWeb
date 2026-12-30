local var_0_0 = {}
local var_0_1 = 8
local var_0_2 = 8
local var_0_3 = 64

local function var_0_4(arg_1_0)
	local var_1_0 = arg_1_0:getWidth()
	local var_1_1 = arg_1_0:getHeight()
	local var_1_2 = {
		y = 0,
		x = 0,
		w = var_1_0,
		h = var_1_1
	}

	if not arg_1_0.getString or arg_1_0:getFormat() ~= "rgba8" then
		return var_1_2
	end

	local var_1_3 = arg_1_0:getString()
	local var_1_4 = string.byte
	local var_1_5 = math.floor
	local var_1_6 = var_1_0
	local var_1_7 = var_1_1
	local var_1_8 = -1
	local var_1_9 = -1
	local var_1_10 = math.ceil(var_1_0 / var_0_2)
	local var_1_11 = math.ceil(var_1_1 / var_0_2)
	local var_1_12 = {}

	for iter_1_0 = 0, var_1_1 - 1 do
		local var_1_13 = iter_1_0 * var_1_0 * 4
		local var_1_14 = var_1_5(iter_1_0 / var_0_2) * var_1_10 + 1

		for iter_1_1 = 0, var_1_0 - 1 do
			local var_1_15 = var_1_4(var_1_3, var_1_13 + iter_1_1 * 4 + 4)

			if var_1_15 > var_0_1 then
				if iter_1_1 < var_1_6 then
					var_1_6 = iter_1_1
				end

				if var_1_8 < iter_1_1 then
					var_1_8 = iter_1_1
				end

				if iter_1_0 < var_1_7 then
					var_1_7 = iter_1_0
				end

				if var_1_9 < iter_1_0 then
					var_1_9 = iter_1_0
				end

				if var_1_15 > var_0_3 then
					var_1_12[var_1_14 + var_1_5(iter_1_1 / var_0_2)] = true
				end
			end
		end
	end

	if var_1_8 < 0 then
		return var_1_2
	end

	local var_1_16 = {}

	for iter_1_2 = 1, var_1_10 * var_1_11 do
		var_1_16[iter_1_2] = var_1_12[iter_1_2] and "\x01" or "\x00"
	end

	return {
		x = var_1_6,
		y = var_1_7,
		w = var_1_8 - var_1_6 + 1,
		h = var_1_9 - var_1_7 + 1,
		mask = {
			cell = var_0_2,
			w = var_1_10,
			h = var_1_11,
			bits = table.concat(var_1_16)
		}
	}
end

local var_0_5 = 183.6
local var_0_6 = 60
local var_0_7 = 6

local function var_0_8(arg_2_0)
	local var_2_0 = {}

	if not arg_2_0.getString or arg_2_0:getFormat() ~= "rgba8" then
		return var_2_0
	end

	local var_2_1 = arg_2_0:getWidth()
	local var_2_2 = arg_2_0:getHeight()
	local var_2_3 = arg_2_0:getString()
	local var_2_4 = string.byte
	local var_2_5 = {}

	for iter_2_0 = 0, var_2_2 - 1, 2 do
		local var_2_6 = iter_2_0 * var_2_1 * 4

		for iter_2_1 = 0, var_2_1 - 1, 2 do
			local var_2_7 = var_2_6 + iter_2_1 * 4 + 1
			local var_2_8, var_2_9, var_2_10, var_2_11 = var_2_4(var_2_3, var_2_7, var_2_7 + 3)

			if var_2_11 > 127 and 0.3 * var_2_8 + 0.59 * var_2_9 + 0.11 * var_2_10 > var_0_5 then
				local var_2_12

				for iter_2_2, iter_2_3 in ipairs(var_2_5) do
					local var_2_13 = iter_2_1 - iter_2_3.sx / iter_2_3.n
					local var_2_14 = iter_2_0 - iter_2_3.sy / iter_2_3.n

					if var_2_13 * var_2_13 + var_2_14 * var_2_14 < var_0_6 * var_0_6 then
						var_2_12 = iter_2_3

						break
					end
				end

				if var_2_12 then
					var_2_12.sx, var_2_12.sy, var_2_12.n = var_2_12.sx + iter_2_1, var_2_12.sy + iter_2_0, var_2_12.n + 1
				else
					var_2_5[#var_2_5 + 1] = {
						n = 1,
						sx = iter_2_1,
						sy = iter_2_0
					}
				end
			end
		end
	end

	for iter_2_4, iter_2_5 in ipairs(var_2_5) do
		if iter_2_5.n >= var_0_7 then
			var_2_0[#var_2_0 + 1] = {
				x = iter_2_5.sx / iter_2_5.n,
				y = iter_2_5.sy / iter_2_5.n,
				r = math.sqrt(iter_2_5.n * 4 / math.pi)
			}
		end
	end

	return var_2_0
end

var_0_0.lightBulbs = {}
var_0_0.spriteBounds = {}
var_0_0.alphaBounds = var_0_4
var_0_0.bodyShadows = {}

local var_0_9 = 4
local var_0_10 = 0.25098039215686274

local function var_0_11(arg_3_0, arg_3_1)
	local var_3_0 = arg_3_0:getWidth()
	local var_3_1 = arg_3_0:getHeight()
	local var_3_2 = math.min(var_3_1 - 1, arg_3_1.y + var_0_9)
	local var_3_3 = 0

	for iter_3_0 = arg_3_1.x, arg_3_1.x + arg_3_1.w - 1 do
		local var_3_4, var_3_5, var_3_6, var_3_7 = arg_3_0:getPixel(iter_3_0, var_3_2)

		if var_3_7 > var_0_10 then
			break
		end

		var_3_3 = var_3_3 + 1
	end

	local var_3_8 = var_0_9

	return {
		arg_3_1.w / var_3_0,
		arg_3_1.h / var_3_1,
		(var_3_8 + var_3_3 + math.sqrt(2 * var_3_8 * var_3_3)) / arg_3_1.h
	}
end

local function var_0_12(arg_4_0)
	local var_4_0 = love.image.newImageData(arg_4_0)
	local var_4_1 = var_4_0:clone()
	local var_4_2, var_4_3 = var_4_0:getDimensions()

	for iter_4_0 = 0, var_4_3 - 1 do
		for iter_4_1 = 0, var_4_2 - 1 do
			local var_4_4, var_4_5, var_4_6, var_4_7 = var_4_1:getPixel(iter_4_1, iter_4_0)

			if var_4_7 == 0 then
				local var_4_8 = 0
				local var_4_9 = 0
				local var_4_10 = 0
				local var_4_11 = 0

				for iter_4_2 = -1, 1 do
					for iter_4_3 = -1, 1 do
						local var_4_12 = iter_4_1 + iter_4_3
						local var_4_13 = iter_4_0 + iter_4_2

						if var_4_12 >= 0 and var_4_13 >= 0 and var_4_12 < var_4_2 and var_4_13 < var_4_3 then
							local var_4_14, var_4_15, var_4_16, var_4_17 = var_4_1:getPixel(var_4_12, var_4_13)

							if var_4_17 > 0 then
								var_4_8, var_4_9, var_4_10, var_4_11 = var_4_8 + var_4_14, var_4_9 + var_4_15, var_4_10 + var_4_16, var_4_11 + 1
							end
						end
					end
				end

				if var_4_11 > 0 then
					var_4_0:setPixel(iter_4_1, iter_4_0, var_4_8 / var_4_11, var_4_9 / var_4_11, var_4_10 / var_4_11, 0)
				end
			end
		end
	end

	return love.graphics.newImage(var_4_0)
end

local var_0_13 = {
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
	"pistol_shrimp",
	"car_shrimp",
	"hatchetfish",
	"viperfish",
	"lanternfish",
	"anglerfish",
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
	"mirrorglass",
	"mirrorframe",
	"pipefish",
	"leafy_dragon",
	"amberjack",
	"yellowtail",
	"mahi_mahi",
	"wahoo",
	"cuttlefish",
	"squid",
	"bluesquid",
	"dumbo_octopus",
	"giant_squid",
	"boxfish",
	"cowfish",
	"pufferfish",
	"pufferfishchill",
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
	"barracuda",
	"spearfish",
	"sailfish",
	"black_marlin",
	"toadfish",
	"goatfish",
	"squirrelfish",
	"unicornfish",
	"hagfish",
	"lamprey",
	"lungfish",
	"coelacanth",
	"glitchingfish1",
	"glitchingfish2",
	"glitchingfish3",
	"arapaima",
	"giant_trevally",
	"basking_shark",
	"whale_shark",
	"ponyfish",
	"pinecone_fish",
	"cookiecutter",
	"dragonfish",
	"icefish",
	"toothfish",
	"carlchill",
	"carlnotchill",
	"frogfish",
	"handfish",
	"paddlefish",
	"sculpin",
	"goby",
	"sea_hare",
	"sea_pig",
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
	"sea_urchin",
	"fry",
	"fih",
	"fishbone",
	"frozensardine",
	"fishnt",
	"picklefish",
	"googly_sardine",
	"lifelike_sardine"
}

function var_0_0.setMusicTrack(arg_5_0)
	local var_5_0 = var_0_0.music

	if not var_5_0 or not arg_5_0 or var_5_0.bgm == arg_5_0 then
		return
	end

	if var_5_0.bgm == var_5_0.mainTrack or var_5_0.bgm == var_5_0.midTrack or var_5_0.bgm == var_5_0.lateTrack then
		var_5_0.bgm:pause()
	elseif var_5_0.bgm then
		var_5_0.bgm:stop()
	end

	var_5_0.bgm = arg_5_0

	arg_5_0:setVolume(0)

	var_5_0.fadeT = 0

	arg_5_0:play()
end

function var_0_0.musicFade()
	local var_6_0 = var_0_0.music and var_0_0.music.fadeT or 1

	return var_6_0 * var_6_0 * (3 - 2 * var_6_0)
end

local var_0_14 = {
	scale = 1,
	path = "assets/fonts/gochi-hand/gochi-hand-regular.ttf"
}
local var_0_15 = {
	scale = 0.85,
	path = "assets/fonts/pangolin/pangolin-regular.ttf"
}
local var_0_16 = {
	scale = 1,
	fallback = "assets/fonts/gaegu/gaegu-regular.ttf",
	fallbackScale = 0.85,
	path = var_0_14.path
}
local var_0_17 = {
	scale = 1,
	fallback = "assets/fonts/zcool-kuaile/zcool-kuaile-regular.ttf",
	fallbackScale = 0.8,
	path = var_0_14.path
}
local var_0_18 = {
	pl = var_0_15,
	ko = var_0_16,
	zh_cn = var_0_17
}
local var_0_19 = var_0_14
local var_0_20 = {
	tiny = 12,
	brand = 18,
	small = 14,
	body = 16,
	med = 22,
	header = 28,
	big = 38,
	huge = 56
}
local var_0_21 = "assets/fonts/grenze-gotisch/grenze-gotisch-bold.ttf"
local var_0_22 = {
	gothicHuge = 76,
	gothicBig = 48,
	gothicMed = 30
}
local var_0_23 = "assets/fonts/open-sans/open-sans-%s.ttf"
local var_0_24 = {
	body = {
		"regular",
		14
	},
	med = {
		"extrabold",
		18
	},
	header = {
		"regular",
		22
	},
	big = {
		"bold",
		30
	},
	huge = {
		"extrabold",
		44
	}
}
local var_0_25 = {
	header = {
		"extrabold",
		24
	},
	body = {
		"regular",
		16
	}
}
local var_0_26
local var_0_27
local var_0_28

local function var_0_29()
	for iter_7_0, iter_7_1 in pairs(var_0_20) do
		local var_7_0 = math.floor(iter_7_1 * var_0_19.scale + 0.5)
		local var_7_1 = love.graphics.newFont(var_0_19.path, var_7_0, "normal", var_0_26)

		if var_0_19.fallback then
			local var_7_2 = math.floor(iter_7_1 * var_0_19.fallbackScale + 0.5)

			var_7_1:setFallbacks(love.graphics.newFont(var_0_19.fallback, var_7_2, "normal", var_0_26))
		end

		var_0_0.fonts[iter_7_0] = var_7_1
	end
end

function var_0_0.refreshFonts(arg_8_0)
	local var_8_0 = math.min(4, math.max(1, math.ceil((arg_8_0 or 1) - 1e-06)))

	if var_8_0 == var_0_26 then
		return false
	end

	var_0_26 = var_8_0

	var_0_29()

	for iter_8_0, iter_8_1 in pairs(var_0_22) do
		local var_8_1, var_8_2 = pcall(love.graphics.newFont, var_0_21, iter_8_1, "normal", var_8_0)

		var_0_0.fonts[iter_8_0] = var_8_1 and var_8_2 or nil
	end

	var_0_27 = nil
	var_0_28 = nil

	return true
end

function var_0_0.plainFonts()
	if not var_0_28 then
		var_0_28 = {}

		for iter_9_0, iter_9_1 in pairs(var_0_25) do
			local var_9_0 = love.graphics.newFont(var_0_23:format(iter_9_1[1]), iter_9_1[2], "normal", var_0_26)

			if var_0_19.fallback then
				local var_9_1 = math.floor(iter_9_1[2] * var_0_19.fallbackScale + 0.5)

				var_9_0:setFallbacks(love.graphics.newFont(var_0_19.fallback, var_9_1, "normal", var_0_26))
			end

			var_0_28[iter_9_0] = var_9_0
		end
	end

	return var_0_28
end

function var_0_0.creditsFonts()
	if not var_0_27 then
		var_0_27 = {}

		for iter_10_0, iter_10_1 in pairs(var_0_24) do
			var_0_27[iter_10_0] = love.graphics.newFont(var_0_23:format(iter_10_1[1]), iter_10_1[2], "normal", var_0_26)
		end
	end

	return var_0_27
end

function var_0_0.load()
	var_0_0.fonts = {}

	var_0_0.refreshFonts(love.graphics.getHeight() / 640)
	require("i18n").onChange(function(arg_12_0)
		local var_12_0 = var_0_18[arg_12_0] or var_0_14

		if var_12_0 == var_0_19 then
			return
		end

		var_0_19 = var_12_0

		var_0_29()

		var_0_28 = nil

		require("floatingtext").flushCache()
	end)

	var_0_0.fonts.signatures = {}

	local var_11_0 = {
		arrow = {
			"assets/sprites/ui/pointer_a.png",
			19,
			12
		},
		hand = {
			"assets/sprites/ui/hand_thin_small_open.png",
			32,
			32
		},
		closed = {
			"assets/sprites/ui/hand_thin_small_closed.png",
			31,
			31
		}
	}
	local var_11_1 = {}

	for iter_11_0, iter_11_1 in pairs(var_11_0) do
		var_11_1[iter_11_0] = love.image.newImageData(iter_11_1[1])
	end

	local function var_11_2(arg_13_0)
		local var_13_0 = {}

		for iter_13_0, iter_13_1 in pairs(var_11_0) do
			local var_13_1 = var_11_1[iter_13_0]

			if arg_13_0 then
				var_13_1 = var_13_1:clone()

				var_13_1:mapPixel(function(arg_14_0, arg_14_1, arg_14_2, arg_14_3, arg_14_4, arg_14_5)
					return arg_14_2 * arg_13_0[1], arg_14_3 * arg_13_0[2], arg_14_4 * arg_13_0[3], arg_14_5
				end)
			end

			var_13_0[iter_13_0] = love.mouse.newCursor(var_13_1, iter_13_1[2], iter_13_1[3])
		end

		return var_13_0
	end

	local var_11_3 = var_11_2(nil)
	local var_11_4 = {}

	var_0_0.cursors = var_11_3
	var_0_0.cursorTint = nil

	function var_0_0.setCursorTint(arg_15_0)
		var_0_0.cursorTint = arg_15_0

		if not arg_15_0 then
			var_0_0.cursors = var_11_3

			return
		end

		var_11_4[arg_15_0] = var_11_4[arg_15_0] or var_11_2(arg_15_0)
		var_0_0.cursors = var_11_4[arg_15_0]
	end

	function var_0_0.setCursorTintColor()
		local var_16_0 = var_0_0.cursorTint

		love.graphics.setColor(var_16_0 and var_16_0[1] or 1, var_16_0 and var_16_0[2] or 1, var_16_0 and var_16_0[3] or 1, 1)
	end

	var_0_0.cursorArt = {
		arrow = {
			love.graphics.newImage(var_11_1.arrow),
			var_11_0.arrow[2],
			var_11_0.arrow[3]
		},
		hand = {
			love.graphics.newImage(var_11_1.hand),
			var_11_0.hand[2],
			var_11_0.hand[3]
		},
		closed = {
			love.graphics.newImage(var_11_1.closed),
			var_11_0.closed[2],
			var_11_0.closed[3]
		}
	}

	local function var_11_5(arg_17_0, arg_17_1)
		local var_17_0 = love.image.newImageData(arg_17_0)
		local var_17_1 = love.graphics.newImage(var_17_0)

		var_0_0.spriteBounds[var_17_1] = var_0_4(var_17_0)

		var_17_0:release()

		if arg_17_1 then
			var_17_1:setFilter("nearest", "nearest")
		end

		return var_17_1
	end

	local function var_11_6(arg_18_0)
		local var_18_0 = love.image.newImageData(arg_18_0)
		local var_18_1 = love.graphics.newImage(var_18_0)
		local var_18_2 = var_0_4(var_18_0)

		var_0_0.spriteBounds[var_18_1] = var_18_2
		var_0_0.bodyShadows[var_18_1] = var_0_11(var_18_0, var_18_2)

		var_18_0:release()

		return var_18_1
	end

	local function var_11_7(arg_19_0)
		local var_19_0 = love.image.newImageData(arg_19_0)
		local var_19_1 = love.graphics.newImage(var_19_0, {
			mipmaps = false
		})

		var_0_0.spriteBounds[var_19_1] = var_0_4(var_19_0)

		var_19_0:release()

		return var_19_1
	end

	local function var_11_8(arg_20_0)
		local var_20_0 = love.image.newImageData(arg_20_0)
		local var_20_1 = love.graphics.newImage(var_20_0)

		var_0_0.lightBulbs[var_20_1] = var_0_8(var_20_0)

		var_20_0:release()

		return var_20_1
	end

	var_0_0.images = {
		sardine = var_11_5("assets/sprites/fish/sardine_fish.png"),
		redsardine = var_11_5("assets/sprites/fish/red_sardine_fish.png"),
		greensardine = var_11_5("assets/sprites/fish/green_sardine_fish.png"),
		purplesardine = var_11_5("assets/sprites/fish/purple_sardine_fish.png"),
		anchovy = var_11_5("assets/sprites/fish/anchovy.png"),
		herring = var_11_5("assets/sprites/fish/herring_fish.png"),
		brisling = var_11_5("assets/sprites/fish/brisling.png"),
		whiteanchovy = var_11_5("assets/sprites/fish/whiteanchovy.png"),
		eel = var_11_5("assets/sprites/fish/eel.png"),
		worm = var_11_5("assets/sprites/fish/worm.png"),
		worm2 = var_11_5("assets/sprites/fish/worm2.png"),
		wormwom = var_11_5("assets/sprites/fish/worm_wom.png"),
		wormsquary = var_11_5("assets/sprites/fish/worm_squary.png"),
		blueworm = var_11_5("assets/sprites/fish/blueworm.png"),
		trout = var_11_5("assets/sprites/fish/trout.png"),
		lordfish = var_11_5("assets/sprites/fish/lordfish.png"),
		garfish = var_11_5("assets/sprites/fish/garfish.png"),
		cod = var_11_5("assets/sprites/fish/cod.png"),
		tentacle = var_11_5("assets/sprites/fish/tentacle.png"),
		carp = var_11_5("assets/sprites/fish/carp.png"),
		salmon = var_11_5("assets/sprites/fish/salmon.png"),
		the_salmon = var_11_5("assets/sprites/fish/the_salmon.png"),
		seb = var_11_5("assets/sprites/fish/seb.png"),
		ochoysalmon = var_11_5("assets/sprites/fish/ochoysalmon.png"),
		angelfish = var_11_5("assets/sprites/fish/angelfish.png"),
		piranha = var_11_5("assets/sprites/fish/piranha.png"),
		sharkfin = var_11_5("assets/sprites/fish/shark fin.png"),
		sharktooth = var_11_5("assets/sprites/fish/sharktooth.png"),
		kingmackerel = var_11_5("assets/sprites/fish/kingmackerel.png"),
		missingtexture = var_11_5("assets/sprites/fish/missingtexture.png"),
		arowana = var_11_5("assets/sprites/fish/arowana.png"),
		sturgeon = var_11_5("assets/sprites/fish/sturgeon.png"),
		censoredsardine = var_11_5("assets/sprites/fish/censoredsardine.png"),
		invisiblesardine = var_11_5("assets/sprites/fish/invisiblesardine.png"),
		snapper = var_11_5("assets/sprites/fish/fish_snapper.png"),
		moonjelly = var_11_5("assets/sprites/fish/moonjellyfish.png"),
		seanettle = var_11_5("assets/sprites/fish/SEA NETTLE.png"),
		boxjelly = var_11_5("assets/sprites/fish/boxjellyfish.png"),
		capelin = var_11_5("assets/sprites/fish/capelin.png"),
		crabclaw = var_11_5("assets/sprites/fish/crabclaw.png"),
		crableg = var_11_5("assets/sprites/fish/crableg.png"),
		crabshell = var_11_5("assets/sprites/fish/crabshell.png"),
		tilapia = var_11_5("assets/sprites/fish/spr_fish_01_xxx.png", true),
		perch = var_11_5("assets/sprites/fish/spr_fish_07_xxx.png", true),
		brooktrout = var_11_5("assets/sprites/fish/spr_fish_40_xxx.png", true),
		tripletail = var_11_5("assets/sprites/fish/spr_fish_67_xxx.png", true),
		goldfish = var_11_5("assets/sprites/fish/goldfish.png"),
		bluemarlin = var_11_5("assets/sprites/fish/fish_swordfish.png"),
		skipjack = var_11_5("assets/sprites/fish/tuna_fish.png"),
		exVintageSardine = var_11_5("assets/sprites/fish/VINTAGESARDINE_fish.png"),
		exRedHerring = var_11_5("assets/sprites/fish/red_herring_fish.png"),
		exPilchard = var_11_5("assets/sprites/fish/pilchard_fish.png"),
		exBowlingSardine = var_11_5("assets/sprites/fish/bowlingsardine.png"),
		ex24kSardine = var_11_5("assets/sprites/fish/24karatsardine.png"),
		prestigeTicket = var_11_5("assets/sprites/fish/prestige_ticket.png"),
		redPearl = love.graphics.newImage("assets/sprites/fish/redpearl.png"),
		fishSymbol = love.graphics.newImage("assets/sprites/fish/fishsymbol.png"),
		medalSymbol = var_11_5("assets/sprites/fish/medalsymbol.png"),
		masteryMedals = {
			var_11_5("assets/sprites/ui/medal_bronze.png"),
			var_11_5("assets/sprites/ui/medal_silver.png"),
			var_11_5("assets/sprites/ui/medal_gold.png")
		},
		gildedSymbol = var_11_5("assets/sprites/ui/gildedsymbol.png"),
		printedSymbol = var_11_5("assets/sprites/ui/printedsymbol.png"),
		pickleSymbol = var_11_7("assets/sprites/upgrades/nicepickles.png"),
		canOpener = love.graphics.newImage("assets/sprites/can/opener.png"),
		canOpenerCogLeft = love.graphics.newImage("assets/sprites/can/openercogleft.png"),
		canOpenerCogRight = love.graphics.newImage("assets/sprites/can/openercogright.png"),
		canOpenerHandle = love.graphics.newImage("assets/sprites/can/openerhandle.png"),
		goldenOpener = love.graphics.newImage("assets/sprites/can/goldenopener.png"),
		goldenOpenerCogLeft = love.graphics.newImage("assets/sprites/can/goldenopenercogleft.png"),
		goldenOpenerCogRight = love.graphics.newImage("assets/sprites/can/goldenopenercogright.png"),
		goldenOpenerHandle = love.graphics.newImage("assets/sprites/can/goldenopenerhandle.png"),
		shark = love.graphics.newImage("assets/sprites/ui/shark.png"),
		megaJaw = love.graphics.newImage("assets/sprites/ui/megalodon_jaw.png"),
		megaBurst = love.graphics.newImage("assets/sprites/ui/megalodon_burst.png"),
		canBody = var_11_6("assets/sprites/can/can_1.png"),
		canBack = love.graphics.newImage("assets/sprites/can/can_back_1.png"),
		canTop = love.graphics.newImage("assets/sprites/can/can_top_1.png"),
		canTab = love.graphics.newImage("assets/sprites/can/can_draw_tab.png"),
		barnacle = love.graphics.newImage("assets/sprites/can/Barnacle.png"),
		canTwistHandle = love.graphics.newImage("assets/sprites/can/can_draw_tab_circle_variant.png"),
		canRollKey = love.graphics.newImage("assets/sprites/can/can_draw_tab_twist_variant.png"),
		canRollKeyStrip = love.graphics.newImage("assets/sprites/can/can_draw_rollkey_strip.png"),
		canRollCoil = (function()
			local var_21_0 = love.graphics.newImage("assets/sprites/can/can_rollcoil_texture.png")

			var_21_0:setWrap("repeat", "repeat")

			return var_21_0
		end)(),
		lidPupil = love.graphics.newImage("assets/sprites/can/eyepupil.png"),
		caseCovers = {
			originals = love.graphics.newImage("assets/sprites/can/can_cover_originals.png"),
			scraps = love.graphics.newImage("assets/sprites/can/case_cover_scraps.png"),
			debt = love.graphics.newImage("assets/sprites/can/case_cover_debt.png"),
			verygoodfish = love.graphics.newImage("assets/sprites/can/can_cover_verygoodfish.png"),
			jellys = love.graphics.newImage("assets/sprites/can/case_cover_jellys.png"),
			goldies = love.graphics.newImage("assets/sprites/can/can_cover_goldies.png"),
			freshtentacles = love.graphics.newImage("assets/sprites/can/can_cover_freshtentacles.png"),
			flatpack = love.graphics.newImage("assets/sprites/can/can_cover_flatpack.png"),
			wildcatch = love.graphics.newImage("assets/sprites/can/wildcatch.png"),
			mystery = love.graphics.newImage("assets/sprites/can/can_cover_mystery.png"),
			baitbucket = love.graphics.newImage("assets/sprites/can/case_cover_baitbucket.png"),
			crab = love.graphics.newImage("assets/sprites/can/case_cover_crab.png"),
			shriiimps = love.graphics.newImage("assets/sprites/can/can_cover_shriiimps.png"),
			puffdines = love.graphics.newImage("assets/sprites/can/can_cover_puffdines.png"),
			bitfish = love.graphics.newImage("assets/sprites/can/can_cover_BITFISH.png"),
			reservestock = love.graphics.newImage("assets/sprites/can/can_cover_reservestock.png"),
			starboard = love.graphics.newImage("assets/sprites/can/case_cover_starboard.png"),
			primepulls = love.graphics.newImage("assets/sprites/can/can_cover_primepulls.png"),
			shellout = love.graphics.newImage("assets/sprites/can/can_shellout.png"),
			gloomysardines = love.graphics.newImage("assets/sprites/can/can_ gloomysardines.png"),
			sarduun = love.graphics.newImage("assets/sprites/can/sarduuncan.png"),
			uglysardines = love.graphics.newImage("assets/sprites/can/can_cover_uglysardines.png"),
			calamari = love.graphics.newImage("assets/sprites/can/can_cover_calamari.png"),
			northernsardines = love.graphics.newImage("assets/sprites/can/can_cover_northernsardines.png"),
			sartines = love.graphics.newImage("assets/sprites/can/can_cover_sARTines.png"),
			champions = love.graphics.newImage("assets/sprites/can/can_cover_champions.png"),
			catchoftheday = love.graphics.newImage("assets/sprites/can/can_cover_catchoftheday.png"),
			weirdsardines = love.graphics.newImage("assets/sprites/can/can_cover_weirdsardines.png"),
			oldtimers = love.graphics.newImage("assets/sprites/can/can_cover_oldtimersardines.png"),
			castaways = love.graphics.newImage("assets/sprites/can/can_cover_castaways.png"),
			mercury = love.graphics.newImage("assets/sprites/can/can_cover_mercury.png"),
			royallancers = love.graphics.newImage("assets/sprites/can/can_cover_royallancers.png"),
			bonefish = love.graphics.newImage("assets/sprites/can/can_cover_bonefish.png"),
			glaciersardines = love.graphics.newImage("assets/sprites/can/can_cover_glaciersardines.png"),
			jumbosardines = love.graphics.newImage("assets/sprites/can/can_cover_jumbosardines.png"),
			glowdines = love.graphics.newImage("assets/sprites/can/can_cover_glowdines.png"),
			minicritters = love.graphics.newImage("assets/sprites/can/can_cover_minicritters.png"),
			moonlighters = love.graphics.newImage("assets/sprites/can/can_cover_moonlighters.png"),
			deepdines = love.graphics.newImage("assets/sprites/can/can_cover_deepdines.png")
		},
		caseFoils = {
			glowdines = love.graphics.newImage("assets/sprites/can/can_cover_glowdines_effect.png"),
			glowdinesBody = love.graphics.newImage("assets/sprites/can/can_base_glowdines.png")
		},
		caseTabs = {
			bitfish = love.graphics.newImage("assets/sprites/can/can_draw_tab_pixel.png"),
			goldies = love.graphics.newImage("assets/sprites/can/can_draw_tab_goldies.png"),
			saltycatch = love.graphics.newImage("assets/sprites/can/can_draw_tab_saltycatch.png")
		},
		caseBodies = {
			bitfish = var_11_6("assets/sprites/can/can_pixel.png"),
			reservestock = var_11_6("assets/sprites/can/can_reservestock.png"),
			scraps = var_11_6("assets/sprites/can/case_base_scraps.png"),
			goldies = var_11_6("assets/sprites/can/can_base_goldies.png"),
			smugglers = var_11_6("assets/sprites/can/can_2.png"),
			saltycatch = var_11_6("assets/sprites/can/can_3.png"),
			mystery = var_11_6("assets/sprites/can/can_4.png"),
			crab = var_11_6("assets/sprites/can/can_crab.png"),
			primepulls = var_11_6("assets/sprites/can/can_5.png"),
			uglysardines = var_11_6("assets/sprites/can/can_base_uglysardines.png"),
			sartines = var_11_6("assets/sprites/can/can_base_sartines.png"),
			champions = var_11_6("assets/sprites/can/can_base_champions.png"),
			catchoftheday = var_11_6("assets/sprites/can/can_base_catchoftheday.png"),
			oldtimers = var_11_6("assets/sprites/can/can_base_oldtimersardines.png")
		},
		caseBacks = {
			bitfish = love.graphics.newImage("assets/sprites/can/can_back_bitfish.png"),
			reservestock = love.graphics.newImage("assets/sprites/can/can_back_reservestock.png"),
			scraps = love.graphics.newImage("assets/sprites/can/case_back_scraps.png"),
			smugglers = love.graphics.newImage("assets/sprites/can/can_back_3.png"),
			saltycatch = love.graphics.newImage("assets/sprites/can/can_back_salt.png"),
			mystery = love.graphics.newImage("assets/sprites/can/can_back_4.png"),
			square = love.graphics.newImage("assets/sprites/can/can_back_square.png"),
			primepulls = love.graphics.newImage("assets/sprites/can/can_back_5.png")
		},
		titleLogo = love.graphics.newImage(require("version").stage == "demo" and "assets/sprites/ui/SARDOINKY_DEMO.png" or "assets/sprites/ui/SARDOINKY.png"),
		titleLogoArt = require("version").stage == "demo" and {
			68,
			266,
			1124,
			316
		} or {
			80,
			190,
			1268,
			338
		},
		lock = love.graphics.newImage("assets/sprites/ui/Lock.png"),
		newFish = love.graphics.newImage("assets/sprites/ui/newfish.png"),
		catalogSymbol = var_11_5("assets/sprites/ui/catalogsymbol.png"),
		badgeSymbol = var_11_5("assets/sprites/ui/badgesymbol.png"),
		starburst = love.graphics.newImage("assets/sprites/ui/starburst.png"),
		starburstRare = love.graphics.newImage("assets/sprites/ui/starburstrare.png"),
		spark = (function()
			local var_22_0 = love.graphics.newImage("assets/sprites/ui/spark.png", {
				mipmaps = false
			})

-- mipmap filtering disabled for WebGL 1

			return var_22_0
		end)(),
		mrShrimp = love.graphics.newImage("assets/sprites/ui/mrshrimp.png"),
		mrShrimpTalk = love.graphics.newImage("assets/sprites/ui/mrshrimptalk.png"),
		john = var_11_5("assets/sprites/fish/john.png"),
		johnTalk = var_11_5("assets/sprites/fish/john_talk.png"),
		barry = var_11_5("assets/sprites/fish/barry.png"),
		barryTalk = var_11_5("assets/sprites/fish/barry_talk.png"),
		explosion = love.graphics.newImage("assets/sprites/ui/explosion.png"),
		mrShrimpBack = love.graphics.newImage("assets/sprites/ui/testwh.png"),
		stripePattern = love.graphics.newImage("assets/sprites/ui/pattern_05.png"),
		stringLights = var_11_8("assets/sprites/ui/stringlights.png"),
		stringLightsCorners = {
			tl = var_11_8("assets/sprites/ui/stringlights_tl.png"),
			tr = var_11_8("assets/sprites/ui/stringlights_tr.png"),
			bl = var_11_8("assets/sprites/ui/stringlights_bl.png"),
			br = var_11_8("assets/sprites/ui/stringlights_br.png")
		},
		stringLightsHalo = love.graphics.newImage("assets/sprites/ui/stringlights_halo.png"),
		bunting = love.graphics.newImage("assets/sprites/ui/bunting.png"),
		discoBall = (function()
			local var_23_0 = love.graphics.newImage("assets/sprites/ui/discoball_facets.png")

			var_23_0:setWrap("repeat", "clamp")

			return var_23_0
		end)(),
		mussel = love.graphics.newImage("assets/sprites/ui/mussel.png"),
		musselRing = love.graphics.newImage("assets/sprites/ui/mussel_ring.png"),
		tierlistBoard = love.graphics.newImage("assets/sprites/ui/tierlist.png"),
		fishFrameBack = love.graphics.newImage("assets/sprites/ui/fishframe_back.png"),
		fishFrameGlass = love.graphics.newImage("assets/sprites/ui/fishframe_glass.png"),
		fishFrame = love.graphics.newImage("assets/sprites/ui/fishframe_frame.png"),
		fishFramePlate = love.graphics.newImage("assets/sprites/ui/fishframe_plate.png"),
		roomPicLeft = love.graphics.newImage("assets/sprites/ui/roomframe_left_pic.png"),
		roomPicRight = love.graphics.newImage("assets/sprites/ui/roomframe_right_pic.png"),
		roomNote = var_11_7("assets/sprites/ui/roomnote.png"),
		sarduunSkin = {
			love.graphics.newImage("assets/sprites/ui/sarduun_skin_base.png"),
			love.graphics.newImage("assets/sprites/ui/sarduun_skin_scales.png"),
			love.graphics.newImage("assets/sprites/ui/sarduun_skin_lid.png"),
			love.graphics.newImage("assets/sprites/ui/sarduun_skin_fold.png"),
			love.graphics.newImage("assets/sprites/ui/sarduun_skin_rim.png")
		},
		sarduunGlow = love.graphics.newImage("assets/sprites/ui/sarduun_glow.png"),
		sarduunVignette = love.graphics.newImage("assets/sprites/ui/sarduun_vignette.png"),
		sarduunIris = love.graphics.newImage("assets/sprites/ui/sarduun_iris.png"),
		sarduunPupil = love.graphics.newImage("assets/sprites/ui/sarduun_pupil.png"),
		sarduunGlint = love.graphics.newImage("assets/sprites/ui/sarduun_glint.png"),
		sarduunPearlBack = love.graphics.newImage("assets/sprites/ui/pearlback.png"),
		sarduunPearlFront = love.graphics.newImage("assets/sprites/ui/pearlfront.png"),
		sarduunPearlCracks = love.graphics.newImage("assets/sprites/ui/pearlcracks.png"),
		sarduunRock = love.graphics.newImage("assets/sprites/ui/sarduun_rock.png"),
		shrimpBody = love.graphics.newImage("assets/sprites/ui/shrimpbody.png"),
		shrimpEye = love.graphics.newImage("assets/sprites/ui/shrimpeye.png"),
		shrimpEyeBlink = love.graphics.newImage("assets/sprites/ui/shrimpeyeblink.png"),
		shrimpMouthIdle = love.graphics.newImage("assets/sprites/ui/shrimpmouthidle.png"),
		shrimpMouthTalk = love.graphics.newImage("assets/sprites/ui/shrimpmouthtalk.png"),
		upgradeLicense = love.graphics.newImage("assets/sprites/ui/upgradelicense.png"),
		handGrab = love.graphics.newImage("assets/sprites/ui/hand_thin_small_closed.png"),
		stickers = {
			star = love.graphics.newImage("assets/sprites/stickers/star_sticker.png"),
			smiley = love.graphics.newImage("assets/sprites/stickers/green_smiley_sticker.png"),
			aplus = love.graphics.newImage("assets/sprites/stickers/aplus_sticker.png")
		},
		upgradeIcons = {
			nametag = love.graphics.newImage("assets/sprites/upgrades/nametag.png"),
			canlvl = love.graphics.newImage("assets/sprites/upgrades/canlvl.png"),
			bingo = love.graphics.newImage("assets/sprites/upgrades/bingo.png"),
			stickerbook = love.graphics.newImage("assets/sprites/upgrades/stickerbook.png"),
			glue = love.graphics.newImage("assets/sprites/upgrades/glue.png"),
			powertap = love.graphics.newImage("assets/sprites/upgrades/powertap.png"),
			luck = love.graphics.newImage("assets/sprites/upgrades/luck.png"),
			goldenluck = love.graphics.newImage("assets/sprites/upgrades/goldenluck.png"),
			loyaltycard = love.graphics.newImage("assets/sprites/upgrades/loyaltycard.png"),
			jackpot = love.graphics.newImage("assets/sprites/upgrades/jkp.png"),
			scavenge = love.graphics.newImage("assets/sprites/upgrades/scavenger.png"),
			strain = love.graphics.newImage("assets/sprites/upgrades/strain.png"),
			opener = love.graphics.newImage("assets/sprites/upgrades/canopener.png"),
			scraper = love.graphics.newImage("assets/sprites/upgrades/barnaclescrapper.png"),
			shark = love.graphics.newImage("assets/sprites/upgrades/shark.png"),
			hungryshark = love.graphics.newImage("assets/sprites/upgrades/hungrymegalodon.png"),
			musclememory = love.graphics.newImage("assets/sprites/upgrades/musclememory.png"),
			crank = love.graphics.newImage("assets/sprites/upgrades/crank.png"),
			magnet = love.graphics.newImage("assets/sprites/upgrades/magnet.png"),
			lidpuller = love.graphics.newImage("assets/sprites/upgrades/lidpuller.png"),
			george = love.graphics.newImage("assets/sprites/upgrades/george.png"),
			slick = love.graphics.newImage("assets/sprites/upgrades/slick.png"),
			autotapper = love.graphics.newImage("assets/sprites/upgrades/autotapper.png"),
			subscription = love.graphics.newImage("assets/sprites/upgrades/subscription.png"),
			overclock = love.graphics.newImage("assets/sprites/upgrades/overclock.png"),
			hopper = love.graphics.newImage("assets/sprites/upgrades/hopper.png"),
			sharpener = love.graphics.newImage("assets/sprites/upgrades/sharpener.png"),
			gildedshelf = love.graphics.newImage("assets/sprites/upgrades/gildedshelf.png"),
			horseshoe = love.graphics.newImage("assets/sprites/upgrades/horseshoe.png"),
			suction = love.graphics.newImage("assets/sprites/upgrades/suction.png"),
			highsuction = love.graphics.newImage("assets/sprites/upgrades/highsuction.png"),
			salt = love.graphics.newImage("assets/sprites/upgrades/salt.png"),
			olives = love.graphics.newImage("assets/sprites/upgrades/olives.png"),
			smoke = love.graphics.newImage("assets/sprites/upgrades/smoke.png"),
			discount = love.graphics.newImage("assets/sprites/upgrades/discount.png"),
			grill = love.graphics.newImage("assets/sprites/upgrades/grill.png"),
			polish = love.graphics.newImage("assets/sprites/upgrades/polish.png"),
			scale = love.graphics.newImage("assets/sprites/upgrades/scale.png"),
			overheat = love.graphics.newImage("assets/sprites/upgrades/overheat.png"),
			deathgrip = love.graphics.newImage("assets/sprites/upgrades/deathgrip.png"),
			fastfinger = love.graphics.newImage("assets/sprites/upgrades/fastfinger.png"),
			crit = love.graphics.newImage("assets/sprites/upgrades/crit.png"),
			sweetspot = love.graphics.newImage("assets/sprites/upgrades/sweetspot.png"),
			heavyhands = love.graphics.newImage("assets/sprites/upgrades/heavyhands.png"),
			printer = love.graphics.newImage("assets/sprites/upgrades/printer.png"),
			perfectcopy = love.graphics.newImage("assets/sprites/upgrades/perfectcopy.png"),
			stickerpack = love.graphics.newImage("assets/sprites/upgrades/stickerpack.png"),
			album = love.graphics.newImage("assets/sprites/upgrades/collectorsalbum.png"),
			mussel = love.graphics.newImage("assets/sprites/upgrades/mussel.png"),
			fishframe = love.graphics.newImage("assets/sprites/upgrades/fishframe.png"),
			pickles = love.graphics.newImage("assets/sprites/upgrades/nicepickles.png"),
			tierlist = love.graphics.newImage("assets/sprites/upgrades/tierlist.png")
		},
		cashPattern = love.graphics.newImage("assets/sprites/ui/pattern_08.png"),
		cansPattern = love.graphics.newImage("assets/sprites/ui/pattern_cans.png"),
		magnetTool = love.graphics.newImage("assets/sprites/ui/magnet_tool.png"),
		printerBack = var_0_12("assets/sprites/ui/printer_back.png"),
		printerFront = var_0_12("assets/sprites/ui/printer_front.png"),
		printerCell = var_0_12("assets/sprites/ui/printer_cell.png"),
		bubble = love.graphics.newImage("assets/sprites/ui/bubble.png"),
		bone = love.graphics.newImage("assets/sprites/ui/bone.png", {
			mipmaps = false
		}),
		pickle = var_11_7("assets/sprites/fish/pickle.png"),
		snowflake = love.graphics.newImage("assets/sprites/ui/snowiflakey.png", {
			mipmaps = false
		}),
		frostBorder = love.graphics.newImage("assets/sprites/ui/frost_border.png"),
		flecks = {
			love.graphics.newImage("assets/sprites/ui/fleck1.png"),
			love.graphics.newImage("assets/sprites/ui/fleck2.png"),
			love.graphics.newImage("assets/sprites/ui/fleck3.png")
		}
	}

	for iter_11_2, iter_11_3 in ipairs(var_0_13) do
		local var_11_9 = "assets/sprites/fish/" .. iter_11_3 .. ".png"

		if love.filesystem.getInfo(var_11_9) then
			var_0_0.images[iter_11_3] = var_11_5(var_11_9)
		else
			print(("[resources] no art for %s (%s); it draws as the anchovy"):format(iter_11_3, var_11_9))
		end
	end

	local var_11_10 = "assets/sprites/fish/mirrorglass.png"
	local var_11_11 = "assets/sprites/fish/mirrorframe.png"

	if love.filesystem.getInfo(var_11_10) and love.filesystem.getInfo(var_11_11) then
		local var_11_12 = love.image.newImageData(var_11_10)
		local var_11_13 = love.image.newImageData(var_11_11)

		if var_11_12:getWidth() == var_11_13:getWidth() and var_11_12:getHeight() == var_11_13:getHeight() then
			var_11_12:mapPixel(function(arg_24_0, arg_24_1, arg_24_2, arg_24_3, arg_24_4, arg_24_5)
				local var_24_0, var_24_1, var_24_2, var_24_3 = var_11_13:getPixel(arg_24_0, arg_24_1)
				local var_24_4 = var_24_3 + arg_24_5 * (1 - var_24_3)

				if var_24_4 <= 0 then
					return 0, 0, 0, 0
				end

				local var_24_5 = arg_24_5 * (1 - var_24_3)

				return (var_24_0 * var_24_3 + arg_24_2 * var_24_5) / var_24_4, (var_24_1 * var_24_3 + arg_24_3 * var_24_5) / var_24_4, (var_24_2 * var_24_3 + arg_24_4 * var_24_5) / var_24_4, var_24_4
			end)
		end

		local var_11_14 = love.graphics.newImage(var_11_12)

		var_0_0.spriteBounds[var_11_14] = var_0_4(var_11_12)
		var_0_0.images.mirror = var_11_14

		var_11_12:release()
		var_11_13:release()
	end

	var_0_0.images.badgePlaceholder = love.graphics.newImage("assets/sprites/achievements/placeholder.png")
	var_0_0.images.badgeEmptySlot = love.graphics.newImage("assets/sprites/achievements/emptyslot.png")
	var_0_0.images.badgeBorder = love.graphics.newImage("assets/sprites/achievements/badgeborder.png")
	var_0_0.images.badgeSocket = love.graphics.newImage("assets/sprites/achievements/socket.png")
	var_0_0.images.badgeArt = {}

	for iter_11_4, iter_11_5 in ipairs({
		"assets/sprites/achievements/",
		"assets/sprites/achievements/achievement_icons/"
	}) do
		for iter_11_6, iter_11_7 in ipairs(love.filesystem.getDirectoryItems(iter_11_5)) do
			local var_11_15 = iter_11_7:match("^(.-)_UNACHIEVED%.png$")
			local var_11_16 = "off"

			if not var_11_15 then
				var_11_15, var_11_16 = iter_11_7:match("^(.-)_ACHIEVED%.png$"), "on"
			end

			if var_11_15 then
				local var_11_17 = var_0_0.images.badgeArt[var_11_15] or {}

				var_11_17[var_11_16] = love.graphics.newImage(iter_11_5 .. iter_11_7)
				var_0_0.images.badgeArt[var_11_15] = var_11_17
			end
		end
	end

	var_0_0.images.redSlugLogo = love.graphics.newImage("assets/sprites/ui/redslug_logo.png")
	var_0_0.images.pabloLogo = love.graphics.newImage("assets/sprites/ui/pablo_alegria_logo.png")
	var_0_0.images.loveLogo = love.graphics.newImage("assets/sprites/ui/love_logo.png")
	var_0_0.images.freeSpin = love.graphics.newImage("assets/sprites/ui/freespin.png")
	var_0_0.images.pattern16 = love.graphics.newImage("assets/sprites/ui/pattern_16.png")

	for iter_11_8, iter_11_9 in ipairs({
		"cashPattern",
		"pattern16",
		"stripePattern"
	}) do
		var_0_0.images[iter_11_9]:setWrap("repeat", "repeat")
		var_0_0.images[iter_11_9]:setFilter("linear", "linear")
	end

	var_0_0.images.megaJaw:setWrap("repeat", "clamp")
	var_0_0.images.caseCovers.bitfish:setFilter("nearest", "nearest")
	var_0_0.images.caseBacks.bitfish:setFilter("nearest", "nearest")
	var_0_0.images.caseTabs.bitfish:setFilter("nearest", "nearest")
	var_0_0.images.titleLogo:setFilter("linear", "linear")
	var_0_0.images.lock:setFilter("linear", "linear")
	var_0_0.images.prestigeTicket:setFilter("linear", "linear")
	var_0_0.images.canOpener:setFilter("linear", "linear")
	var_0_0.images.printerBack:setFilter("linear", "linear")
	var_0_0.images.printerFront:setFilter("linear", "linear")
	var_0_0.images.printerCell:setFilter("linear", "linear")
	var_0_0.images.canOpenerCogLeft:setFilter("linear", "linear")
	var_0_0.images.canOpenerCogRight:setFilter("linear", "linear")
	var_0_0.images.canOpenerHandle:setFilter("linear", "linear")
	var_0_0.images.goldenOpener:setFilter("linear", "linear")
	var_0_0.images.goldenOpenerCogLeft:setFilter("linear", "linear")
	var_0_0.images.goldenOpenerCogRight:setFilter("linear", "linear")
	var_0_0.images.goldenOpenerHandle:setFilter("linear", "linear")

	for iter_11_10, iter_11_11 in pairs(var_0_0.images.upgradeIcons) do
		iter_11_11:setFilter("linear", "linear")
	end

	for iter_11_12, iter_11_13 in pairs(var_0_0.images.stickers) do
		iter_11_13:setFilter("linear", "linear")
	end

	local var_11_18 = "assets/audio/"

	var_0_0.sounds = {
		canOpen = love.audio.newSource(var_11_18 .. "can_open_short.ogg", "static"),
		canLid = love.audio.newSource(var_11_18 .. "can_lid.ogg", "static"),
		sell = love.audio.newSource(var_11_18 .. "fair_reward_004.ogg", "static"),
		rareReveal = love.audio.newSource(var_11_18 .. "FX Magic Deck 004.ogg", "static"),
		levelUp = love.audio.newSource(var_11_18 .. "FX Boost 001.ogg", "static"),
		coinImpact = love.audio.newSource(var_11_18 .. "Big Coin Drop 001.ogg", "static"),
		coinImpactLit = love.audio.newSource(var_11_18 .. "Big Coin Drop 003.ogg", "static"),
		magicSparkle = love.audio.newSource(var_11_18 .. "FX Magic Deck 001.ogg", "static"),
		magicSparkle2 = love.audio.newSource(var_11_18 .. "FX Magic Deck 002.ogg", "static"),
		glyphLight = love.audio.newSource(var_11_18 .. "Glyph Activation Light 01.ogg", "static"),
		arcaneBody = love.audio.newSource(var_11_18 .. "Arcane Symbol Activate 01.ogg", "static"),
		voidRiser = love.audio.newSource(var_11_18 .. "Empty Void Suction Riser_02.ogg", "static")
	}
	var_0_0.music = {
		mainTrack = love.audio.newSource(var_11_18 .. "Sardoinky track master.ogg", "static"),
		midTrack = love.audio.newSource(var_11_18 .. "Mid Game Track Master.ogg", "static"),
		lateTrack = love.audio.newSource(var_11_18 .. "Late game track master.ogg", "static"),
		menuTrack = love.audio.newSource(var_11_18 .. "Final main menu track master.ogg", "static"),
		upgradeTrack = love.audio.newSource(var_11_18 .. "Upgrade track master.ogg", "static"),
		dialogueTrack = love.audio.newSource(var_11_18 .. "Dialogue track lo-fi.ogg", "static"),
		lofiTrack = love.audio.newSource(var_11_18 .. "Lo-fi slow master.ogg", "static"),
		creditsTrack = love.audio.newSource(var_11_18 .. "Credits track master.ogg", "static")
	}

	var_0_0.music.mainTrack:setLooping(true)
	var_0_0.music.midTrack:setLooping(true)
	var_0_0.music.lateTrack:setLooping(true)
	var_0_0.music.menuTrack:setLooping(true)
	var_0_0.music.upgradeTrack:setLooping(true)
	var_0_0.music.dialogueTrack:setLooping(true)
	var_0_0.music.lofiTrack:setLooping(true)
	var_0_0.music.creditsTrack:setLooping(true)

	var_0_0.sounds.dragTick = love.audio.newSource(var_11_18 .. "tension_loop.wav", "static")

	var_0_0.sounds.dragTick:setLooping(true)

	var_0_0.sounds.lightraysDrone = love.audio.newSource(var_11_18 .. "Abstract Drone Bellish Loop.ogg", "static")

	var_0_0.sounds.lightraysDrone:setLooping(true)
	var_0_0.sounds.lightraysDrone:setPitch(0.7)

	var_0_0.sounds.shrimpDrone = love.audio.newSource(var_11_18 .. "Abstract Drone Bellish Loop.ogg", "static")

	var_0_0.sounds.shrimpDrone:setLooping(true)

	var_0_0.sounds.heartbeat = love.audio.newSource(var_11_18 .. "AMBIENCE_HEARTBEAT_LOOP.ogg", "static")

	var_0_0.sounds.heartbeat:setLooping(true)

	var_0_0.sounds.tentacleSlimes = {}

	for iter_11_14, iter_11_15 in ipairs({
		14,
		15,
		16,
		17,
		38
	}) do
		table.insert(var_0_0.sounds.tentacleSlimes, love.audio.newSource(var_11_18 .. "slime movement " .. iter_11_15 .. ".ogg", "static"))
	end

	var_0_0.sounds.dragClick = love.audio.newSource(var_11_18 .. "handle_drag_tick.ogg", "static")
	var_0_0.sounds.pixelClick = love.audio.newSource(var_11_18 .. "ClickyButton10a.ogg", "static")
	var_0_0.sounds.stirClick = love.audio.newSource(var_11_18 .. "Single Stir.ogg", "static")
	var_0_0.sounds.mysteryClick = love.audio.newSource(var_11_18 .. "generic_button_1.ogg", "static")
	var_0_0.sounds.trenchClick = love.audio.newSource(var_11_18 .. "slime hit soft 2.ogg", "static")
	var_0_0.sounds.biteClick = love.audio.newSource(var_11_18 .. "click_bite.ogg", "static")
	var_0_0.sounds.zipClick = love.audio.newSource(var_11_18 .. "click_zip.ogg", "static")
	var_0_0.sounds.tinkClick = love.audio.newSource(var_11_18 .. "click_tink.ogg", "static")
	var_0_0.sounds.knockClick = love.audio.newSource(var_11_18 .. "click_knock.ogg", "static")
	var_0_0.sounds.suckClick = love.audio.newSource(var_11_18 .. "click_suck.ogg", "static")
	var_0_0.sounds.bucketClick = love.audio.newSource(var_11_18 .. "click_bucket.ogg", "static")
	var_0_0.sounds.twigClick = love.audio.newSource(var_11_18 .. "click_twig.ogg", "static")
	var_0_0.sounds.bloopClick = love.audio.newSource(var_11_18 .. "click_bloop.ogg", "static")
	var_0_0.sounds.clackClick = love.audio.newSource(var_11_18 .. "click_clack.ogg", "static")
	var_0_0.sounds.squirtClick = love.audio.newSource(var_11_18 .. "click_squirt.ogg", "static")
	var_0_0.sounds.puffClick = love.audio.newSource(var_11_18 .. "click_puff.ogg", "static")
	var_0_0.sounds.iceClick = love.audio.newSource(var_11_18 .. "click_ice.ogg", "static")
	var_0_0.sounds.ratchetClick = love.audio.newSource(var_11_18 .. "click_ratchet.ogg", "static")
	var_0_0.sounds.honkClick = love.audio.newSource(var_11_18 .. "click_honk.ogg", "static")
	var_0_0.sounds.thudClick = love.audio.newSource(var_11_18 .. "click_thud.ogg", "static")
	var_0_0.sounds.glowClick = love.audio.newSource(var_11_18 .. "click_glow.ogg", "static")
	var_0_0.sounds.frostClick = love.audio.newSource(var_11_18 .. "click_frost.ogg", "static")
	var_0_0.sounds.dripClick = love.audio.newSource(var_11_18 .. "click_drip.ogg", "static")
	var_0_0.sounds.pockClick = love.audio.newSource(var_11_18 .. "click_pock.ogg", "static")
	var_0_0.sounds.punchClick = love.audio.newSource(var_11_18 .. "click_punch.ogg", "static")
	var_0_0.sounds.boxClick = love.audio.newSource(var_11_18 .. "click_box.ogg", "static")
	var_0_0.sounds.twinkleClick = love.audio.newSource(var_11_18 .. "click_twinkle.ogg", "static")
	var_0_0.sounds.shellClick = love.audio.newSource(var_11_18 .. "click_shell.ogg", "static")
	var_0_0.sounds.murkClick = love.audio.newSource(var_11_18 .. "click_murk.ogg", "static")
	var_0_0.sounds.btnHover = love.audio.newSource(var_11_18 .. "generic_button_1.ogg", "static")
	var_0_0.sounds.btnClick = love.audio.newSource(var_11_18 .. "clicky_button_5a.ogg", "static")
	var_0_0.sounds.tabFail = love.audio.newSource(var_11_18 .. "spoon_clink.ogg", "static")
	var_0_0.sounds.revealBeat = love.audio.newSource(var_11_18 .. "Success6.ogg", "static")
	var_0_0.sounds.tinHandle = love.audio.newSource(var_11_18 .. "tuppaware_lid_basic.ogg", "static")
	var_0_0.sounds.buyTin = love.audio.newSource(var_11_18 .. "bet_placed_005.ogg", "static")
	var_0_0.sounds.musselSnap = love.audio.newSource(var_11_18 .. "FL_GFX_Household_Foley_Devices_Button_01.wav", "static")
	var_0_0.sounds.tinSeat = love.audio.newSource(var_11_18 .. "kettle_connect.ogg", "static")
	var_0_0.sounds.fishPlop = love.audio.newSource(var_11_18 .. "kettle_on.ogg", "static")
	var_0_0.sounds.sweetSpot = love.audio.newSource(var_11_18 .. "Popup1.ogg", "static")
	var_0_0.sounds.typeBlip = love.audio.newSource(var_11_18 .. "Tablet_Tap_07.ogg", "static")

	var_0_0.sounds.typeBlip:setPitch(1.8)

	var_0_0.sounds.shrimpVoice = love.audio.newSource(var_11_18 .. "shrimp_voice.ogg", "static")
	var_0_0.sounds.pearlKnock = love.audio.newSource(var_11_18 .. "pearl_knock.ogg", "static")
	var_0_0.sounds.pearlCrack = love.audio.newSource(var_11_18 .. "pearl_crack.ogg", "static")
	var_0_0.sounds.pearlBreak = love.audio.newSource(var_11_18 .. "pearl_break.ogg", "static")
	var_0_0.sounds.stoneGrind = love.audio.newSource(var_11_18 .. "stone_grind.ogg", "static")
	var_0_0.sounds.subDrop = love.audio.newSource(var_11_18 .. "sub_drop.ogg", "static")
	var_0_0.sounds.caveRumble = love.audio.newSource(var_11_18 .. "cave_rumble.ogg", "static")

	var_0_0.sounds.caveRumble:setLooping(true)

	var_0_0.sounds.woodBoard = love.audio.newSource(var_11_18 .. "wood_board.ogg", "static")
	var_0_0.sounds.knifeSharpA = love.audio.newSource(var_11_18 .. "knife_sharpen_a.ogg", "static")
	var_0_0.sounds.knifeSharpC = love.audio.newSource(var_11_18 .. "knife_sharpen_c.ogg", "static")
	var_0_0.sounds.boardChop = love.audio.newSource(var_11_18 .. "board_chop.ogg", "static")
	var_0_0.sounds.tearingSkin = love.audio.newSource(var_11_18 .. "tearing_skin.ogg", "static")
	var_0_0.sounds.sloppyCut = love.audio.newSource(var_11_18 .. "sloppy_cut.ogg", "static")
	var_0_0.sounds.boardScrape = love.audio.newSource(var_11_18 .. "board_scrape.ogg", "static")
	var_0_0.sounds.canContents = love.audio.newSource(var_11_18 .. "can_contents.ogg", "static")
	var_0_0.sounds.monsterRoar = love.audio.newSource(var_11_18 .. "monster_roar.wav", "static")
	var_0_0.sounds.megaWhoosh = love.audio.newSource(var_11_18 .. "megalodon_whoosh.wav", "static")
	var_0_0.sounds.megaSplash = love.audio.newSource(var_11_18 .. "megalodon_splash.wav", "static")
	var_0_0.sounds.megaChomp = love.audio.newSource(var_11_18 .. "megalodon_chomp.wav", "static")
	var_0_0.sounds.anglerSting = love.audio.newSource(var_11_18 .. "angler_sting.wav", "static")
	var_0_0.sounds.printerTick = love.audio.newSource(var_11_18 .. "printer_tick.ogg", "static")
	var_0_0.sounds.fishSwish = love.audio.newSource(var_11_18 .. "fish_swish.ogg", "static")
	var_0_0.sounds.bubbles = love.audio.newSource(var_11_18 .. "bubbles_burst.wav", "static")
	var_0_0.sounds.iceScreamStart = love.audio.newSource(var_11_18 .. "ice_scream_start.ogg", "static")
	var_0_0.sounds.iceScream = love.audio.newSource(var_11_18 .. "ice_scream.ogg", "static")
	var_0_0.sounds.glitchStatic = love.audio.newSource(var_11_18 .. "glitch_static.ogg", "static")
end

function var_0_0.musicPlaying()
	local var_25_0 = var_0_0.music and var_0_0.music.bgm

	return var_25_0 ~= nil and var_25_0:isPlaying()
end

local var_0_30 = 16
local var_0_31 = {}

function var_0_0.voice(arg_26_0)
	local var_26_0 = var_0_31[arg_26_0]

	if not var_26_0 then
		var_26_0 = {
			steal = 0
		}
		var_0_31[arg_26_0] = var_26_0
	end

	local var_26_1

	for iter_26_0 = 1, #var_26_0 do
		if not var_26_0[iter_26_0]:isPlaying() then
			var_26_1 = var_26_0[iter_26_0]

			break
		end
	end

	if not var_26_1 then
		if #var_26_0 < var_0_30 then
			var_26_1 = arg_26_0:clone()
			var_26_0[#var_26_0 + 1] = var_26_1
		else
			var_26_0.steal = var_26_0.steal % var_0_30 + 1
			var_26_1 = var_26_0[var_26_0.steal]
		end
	end

	var_26_1:stop()

	local var_26_2 = arg_26_0:getPitch()

	var_26_1:setPitch(var_26_2 > 0 and var_26_2 < math.huge and var_26_2 or 1)

	return var_26_1
end

var_0_0.sfxMuted = false

function var_0_0.playSfx(arg_27_0, arg_27_1, arg_27_2)
	if var_0_0.sfxMuted then
		return
	end

	local var_27_0 = require("prefs")

	arg_27_0:stop()

	if arg_27_1 then
		local var_27_1 = type(arg_27_1) == "number" and arg_27_1 or 0.1

		arg_27_0:setPitch(1 - var_27_1 + love.math.random() * var_27_1 * 2)
	end

	arg_27_0:setVolume((var_27_0.get("sfxVolume") or 1) * (arg_27_2 or 1))
	arg_27_0:play()
end

function var_0_0.playVoice(arg_28_0, arg_28_1, arg_28_2)
	if not arg_28_0 then
		return
	end

	local var_28_0 = var_0_0.voice(arg_28_0)

	var_28_0:setPitch(arg_28_1)
	var_0_0.playSfx(var_28_0, false, arg_28_2)

	return var_28_0
end

return var_0_0
