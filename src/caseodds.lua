local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("resources")
local var_0_3 = require("patternfill")
local var_0_4 = require("i18n").t
local var_0_5 = {}
local var_0_6 = {}

var_0_5.PANEL_W = 240

local var_0_7 = var_0_0.MUTED
local var_0_8 = var_0_0.GOLD
local var_0_9 = {
	0.45,
	0.85,
	0.72
}
local var_0_10 = {
	0.8,
	0.83,
	0.88,
	1
}
local var_0_11 = {
	var_0_0.INK[1],
	var_0_0.INK[2],
	var_0_0.INK[3],
	0.72
}
local var_0_12 = {
	var_0_0.INK[1],
	var_0_0.INK[2],
	var_0_0.INK[3],
	0.97
}
local var_0_13 = {
	var_0_0.COUNT[1],
	var_0_0.COUNT[2],
	var_0_0.COUNT[3],
	1
}
local var_0_14 = {
	bright = var_0_12,
	gold = var_0_8,
	count = var_0_13,
	silver = var_0_10,
	luck = {
		var_0_0.LUCK[1],
		var_0_0.LUCK[2],
		var_0_0.LUCK[3],
		1
	}
}
local var_0_15 = {}

local function var_0_16(arg_1_0)
	local var_1_0 = var_0_15[arg_1_0]

	if var_1_0 then
		return var_1_0[1], var_1_0[2]
	end

	local var_1_1 = {}
	local var_1_2 = {}
	local var_1_3 = 1

	while var_1_3 <= #arg_1_0 do
		local var_1_4, var_1_5, var_1_6, var_1_7 = arg_1_0:find("{(%a+):(.-)}", var_1_3)

		if not var_1_4 then
			break
		end

		if var_1_3 < var_1_4 then
			var_1_1[#var_1_1 + 1] = var_0_11
			var_1_1[#var_1_1 + 1] = arg_1_0:sub(var_1_3, var_1_4 - 1)
			var_1_2[#var_1_2 + 1] = arg_1_0:sub(var_1_3, var_1_4 - 1)
		end

		var_1_1[#var_1_1 + 1] = var_0_14[var_1_6] or var_0_11
		var_1_1[#var_1_1 + 1] = var_1_7
		var_1_2[#var_1_2 + 1] = var_1_7
		var_1_3 = var_1_5 + 1
	end

	if var_1_3 <= #arg_1_0 then
		var_1_1[#var_1_1 + 1] = var_0_11
		var_1_1[#var_1_1 + 1] = arg_1_0:sub(var_1_3)
		var_1_2[#var_1_2 + 1] = arg_1_0:sub(var_1_3)
	end

	local var_1_8 = table.concat(var_1_2)

	var_0_15[arg_1_0] = {
		var_1_1,
		var_1_8
	}

	return var_1_1, var_1_8
end

var_0_5.inkedTip = var_0_16

local var_0_17 = 12
local var_0_18 = 12
local var_0_19 = 24
local var_0_20 = 28
local var_0_21 = 22
local var_0_22 = 30
local var_0_23 = 8
local var_0_24 = 18
local var_0_25 = 16
local var_0_26
local var_0_27 = {}
local var_0_28 = 0
local var_0_29 = 0.06
local var_0_30 = 0.28
local var_0_31 = 0.45
local var_0_32 = 0.55
local var_0_33
local var_0_34
local var_0_35 = 0.35
local var_0_36
local var_0_37
local var_0_38 = {
	PUNCH = 0.6,
	BURST = 0.8,
	LABEL = 1.9,
	lastFound = {}
}

var_0_5.celebrated = {}
var_0_5.onSetBurst = nil

local var_0_39 = 0.22
local var_0_40
local var_0_41
local var_0_42 = 22
local var_0_43 = 0
local var_0_44 = 0
local var_0_45 = 1.2
local var_0_46 = 2.2
local var_0_47

local function var_0_48()
	if var_0_47 then
		return var_0_47
	end

	local var_2_0 = {
		{
			-0.5,
			-0.5,
			0,
			0,
			1,
			1,
			1,
			0
		},
		{
			0,
			-0.5,
			0,
			0,
			1,
			1,
			1,
			1
		},
		{
			0.5,
			-0.5,
			0,
			0,
			1,
			1,
			1,
			0
		},
		{
			-0.5,
			0.5,
			0,
			0,
			1,
			1,
			1,
			0
		},
		{
			0,
			0.5,
			0,
			0,
			1,
			1,
			1,
			1
		},
		{
			0.5,
			0.5,
			0,
			0,
			1,
			1,
			1,
			0
		}
	}

	var_0_47 = love.graphics.newMesh(var_2_0, "triangles")

	var_0_47:setVertexMap(1, 2, 5, 1, 5, 4, 2, 3, 6, 2, 6, 5)

	return var_0_47
end

local function var_0_49(arg_3_0, arg_3_1, arg_3_2, arg_3_3, arg_3_4)
	local var_3_0 = love.timer.getTime()
	local var_3_1 = 0.5 + 0.5 * math.sin(var_3_0 * 2.1)

	love.graphics.setColor(var_0_0.lerp(arg_3_4[1][1], arg_3_4[2][1], var_3_1), var_0_0.lerp(arg_3_4[1][2], arg_3_4[2][2], var_3_1), var_0_0.lerp(arg_3_4[1][3], arg_3_4[2][3], var_3_1), 0.22)
	love.graphics.rectangle("fill", arg_3_0, arg_3_1, arg_3_2, arg_3_3, 5, 5)

	local var_3_2 = require("viewport")
	local var_3_3 = var_3_0 / var_0_46 % 1
	local var_3_4 = arg_3_0 - arg_3_2 * 0.35 + var_3_3 * (arg_3_2 * 1.7)
	local var_3_5 = math.max(10, arg_3_2 * 0.16)

	var_3_2.setLogicalScissor(arg_3_0, arg_3_1, arg_3_2, arg_3_3)
	love.graphics.setBlendMode("add")
	love.graphics.setColor(1, 0.42, 0.34, 0.34)
	love.graphics.draw(var_0_48(), var_3_4, arg_3_1 + arg_3_3 / 2, 0.35, var_3_5, arg_3_3 * 1.8)
	love.graphics.setBlendMode("alpha")
	var_3_2.clearLogicalScissor()
	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_5.clearReveal()
	var_0_26 = nil

	for iter_4_0 in pairs(var_0_27) do
		var_0_27[iter_4_0] = nil
	end

	var_0_28 = 0
end

function var_0_5.flagReveal(arg_5_0, arg_5_1, arg_5_2)
	if arg_5_0 ~= var_0_26 then
		var_0_5.clearReveal()

		var_0_26 = arg_5_0
	end

	if var_0_27[arg_5_1] then
		return
	end

	local var_5_0 = love.timer.getTime()

	if arg_5_2 then
		var_5_0 = math.max(var_5_0, var_0_28 + var_0_30)
		var_0_28 = var_5_0
	end

	var_0_27[arg_5_1] = {
		start = var_5_0,
		typing = arg_5_2 and true or false
	}
end

function var_0_5.restoreReveal(arg_6_0, arg_6_1)
	if arg_6_0 ~= var_0_26 then
		var_0_5.clearReveal()

		var_0_26 = arg_6_0
	end

	if var_0_27[arg_6_1] then
		return
	end

	local var_6_0 = not require("fishlevels").isCaught(arg_6_1)

	var_0_27[arg_6_1] = {
		sounded = true,
		start = love.timer.getTime() - 1000,
		typing = var_6_0
	}
	var_0_38.lastFound[arg_6_0] = nil
end

local function var_0_50(arg_7_0, arg_7_1)
	if arg_7_0 and arg_7_0.id == var_0_26 then
		return var_0_27[arg_7_1]
	end

	return nil
end

local function var_0_51(arg_8_0, arg_8_1)
	if not arg_8_0 or not arg_8_0.typing then
		return 1
	end

	return var_0_0.easeOutCubic((arg_8_1 - arg_8_0.start) / var_0_31)
end

local function var_0_52(arg_9_0, arg_9_1, arg_9_2, arg_9_3)
	if not arg_9_0 or not arg_9_0.fishPool then
		return {}
	end

	local var_9_0 = require("fish")
	local var_9_1 = require("caselevels")

	arg_9_1 = arg_9_1 or 1

	local var_9_2 = require("upgrades")
	local var_9_3 = require("cases").luckFor(arg_9_0)
	local var_9_4 = var_9_2.fillMult()
	local var_9_5 = var_9_2.deepJackpotMult()

	if arg_9_0._oddsLuckMult ~= var_9_3 or arg_9_0._oddsEmpty ~= var_9_4 or arg_9_0._oddsJack ~= var_9_5 then
		arg_9_0._oddsRows, arg_9_0._oddsRowsGilded, arg_9_0._oddsGildMult = nil
		arg_9_0._oddsRowsPrinted, arg_9_0._oddsRowsSure = nil
		arg_9_0._oddsLuckMult, arg_9_0._oddsEmpty, arg_9_0._oddsJack = var_9_3, var_9_4, var_9_5
	end

	local var_9_6 = arg_9_1 ~= 1
	local var_9_7
	local var_9_8 = arg_9_2 and tostring(arg_9_1) or nil

	if arg_9_3 then
		var_9_7 = arg_9_0._oddsRowsSure
	elseif arg_9_2 then
		var_9_7 = arg_9_0._oddsRowsPrinted and arg_9_0._oddsRowsPrinted[var_9_8]
	elseif var_9_6 then
		if arg_9_0._oddsGildMult == arg_9_1 then
			var_9_7 = arg_9_0._oddsRowsGilded
		end
	else
		var_9_7 = arg_9_0._oddsRows
	end

	if not var_9_7 then
		local var_9_9 = arg_9_0.fishPool

		if arg_9_1 ~= 1 then
			var_9_9 = require("gilding").bendPool(var_9_9, arg_9_1)
		end

		local var_9_10 = require("cases").luckyPool(arg_9_0, var_9_9, var_9_3)

		if arg_9_2 then
			var_9_10 = require("cases").printedPool(arg_9_0, var_9_10)
		end

		local var_9_11 = 0

		for iter_9_0, iter_9_1 in ipairs(var_9_10) do
			var_9_11 = var_9_11 + (iter_9_1.weight or 0)
		end

		local var_9_12 = arg_9_3 and 0 or math.max(0, require("cases").emptyRate(arg_9_0))
		local var_9_13 = 1 - var_9_12
		local var_9_14 = {}
		local var_9_15 = 0

		for iter_9_2, iter_9_3 in ipairs(arg_9_0.fishPool) do
			var_9_14[iter_9_3.species] = (var_9_14[iter_9_3.species] or 0) + (iter_9_3.weight or 0)
			var_9_15 = var_9_15 + (iter_9_3.weight or 0)
		end

		local var_9_16 = arg_9_3 and 0 or math.max(0, math.min(1, arg_9_0.emptyChance or 0))

		var_9_7 = {}

		for iter_9_4, iter_9_5 in ipairs(var_9_10) do
			local var_9_17 = require("cases").dropRarity(arg_9_0, iter_9_5.species)
			local var_9_18 = var_9_0.byId[iter_9_5.species]
			local var_9_19 = var_9_0.rarities[var_9_17 or var_9_18 and var_9_18.rarity]
			local var_9_20 = var_9_18 and var_9_18.look and var_9_0.looks[var_9_18.look]

			var_9_7[#var_9_7 + 1] = {
				id = iter_9_5.species,
				name = var_9_18 and var_9_18.name or iter_9_5.species,
				pct = var_9_11 > 0 and var_9_13 * (iter_9_5.weight or 0) / var_9_11 or 0,
				rarityColor = var_9_20 and var_9_20.color or var_9_19 and var_9_19.color or var_0_7,
				tier = var_9_17,
				grad = var_9_17 == "eldritch" and var_9_19 and var_9_19.gradient or nil,
				boosted = iter_9_5.boosted,
				luckBent = iter_9_5.luckBent,
				basePct = var_9_15 > 0 and (1 - var_9_16) * (var_9_14[iter_9_5.species] or 0) / var_9_15 or 0
			}
		end

		table.sort(var_9_7, function(arg_10_0, arg_10_1)
			return arg_10_0.pct > arg_10_1.pct
		end)

		if var_9_12 > 0 then
			var_9_7[#var_9_7 + 1] = {
				id = "empty",
				isEmpty = true,
				name = var_0_4("sentinel.empty"),
				pct = var_9_12,
				basePct = var_9_16
			}
		end

		var_0_0.roundPercents(var_9_7, "pct")

		if arg_9_3 then
			arg_9_0._oddsRowsSure = var_9_7
		elseif arg_9_2 then
			arg_9_0._oddsRowsPrinted = arg_9_0._oddsRowsPrinted or {}
			arg_9_0._oddsRowsPrinted[var_9_8] = var_9_7
		elseif var_9_6 then
			arg_9_0._oddsRowsGilded, arg_9_0._oddsGildMult = var_9_7, arg_9_1
		else
			arg_9_0._oddsRows = var_9_7
		end
	end

	for iter_9_6, iter_9_7 in ipairs(var_9_7) do
		if iter_9_7.isEmpty then
			iter_9_7.value = 0
		else
			local var_9_21 = var_9_0.byId[iter_9_7.id]

			iter_9_7.value = var_9_21 and math.floor(var_9_1.scaleBase(arg_9_0.id, var_9_21.value) + 0.5) or 0
		end
	end

	return var_9_7
end

local var_0_53 = {}

local function var_0_54(arg_11_0, arg_11_1, arg_11_2, arg_11_3)
	local var_11_0 = var_0_52(arg_11_0, arg_11_1, arg_11_2, arg_11_3)
	local var_11_1 = require("fishlevels")
	local var_11_2 = 0

	for iter_11_0, iter_11_1 in ipairs(var_11_0) do
		if iter_11_1.isEmpty or var_11_1.isCaught(iter_11_1.id) or var_0_50(arg_11_0, iter_11_1.id) then
			var_11_2 = var_11_2 + 1
			var_0_53[var_11_2] = iter_11_1
		end
	end

	for iter_11_2 = #var_0_53, var_11_2 + 1, -1 do
		var_0_53[iter_11_2] = nil
	end

	return var_0_53
end

local var_0_55 = {
	{
		gap = 30,
		inset = 72,
		img = "starburst",
		tier = "handmade",
		w = 112,
		side = "right",
		ink = {
			0.24,
			0.2,
			0.02
		}
	},
	{
		gap = 30,
		inset = 72,
		img = "starburst",
		tier = "legendary",
		w = 112,
		side = "right",
		ink = {
			0.24,
			0.2,
			0.02
		}
	},
	{
		gap = 14,
		inset = 60,
		img = "starburstRare",
		tier = "epic",
		w = 100,
		side = "left",
		ink = {
			0.2,
			0.02,
			0.14
		}
	}
}
local var_0_56 = 22
local var_0_57 = 0.2
local var_0_58 = 0.64
local var_0_59 = false

local function var_0_60(arg_12_0, arg_12_1)
	if not arg_12_0 or arg_12_0.mystery then
		return false
	end

	local var_12_0 = require("cases")

	if var_0_59 and (var_12_0.RARITY_RANK[arg_12_1] or 0) >= var_12_0.RARITY_RANK[var_12_0.PRINTED_CAP] then
		return false
	end

	for iter_12_0, iter_12_1 in ipairs(arg_12_0.fishPool or {}) do
		if var_12_0.dropRarity(arg_12_0, iter_12_1.species) == arg_12_1 then
			return true
		end
	end

	return false
end

local var_0_61 = {}
local var_0_62
local var_0_63

local function var_0_64()
	local var_13_0 = var_0_62
	local var_13_1 = var_0_2.images[var_13_0.img]
	local var_13_2, var_13_3 = var_13_1:getDimensions()
	local var_13_4 = var_13_0.w / var_13_2
	local var_13_5 = var_13_0.w
	local var_13_6 = var_13_3 * var_13_4
	local var_13_7 = -var_13_6 * var_0_57

	love.graphics.setColor(0, 0, 0, 0.3)
	love.graphics.draw(var_13_1, 3, var_13_7 + 4, 0, var_13_4, var_13_4)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_13_1, 0, var_13_7, 0, var_13_4, var_13_4)

	local var_13_8 = var_0_4("odds.tease_" .. var_13_0.tier)
	local var_13_9 = var_0_2.fonts.small

	for iter_13_0 in var_13_8:gmatch("[^\n]+") do
		if var_13_9:getWidth(iter_13_0) > var_13_5 * var_0_58 then
			var_13_9 = var_0_2.fonts.tiny
		end
	end

	local var_13_10, var_13_11 = var_13_8:gsub("\n", "")
	local var_13_12 = (var_13_11 + 1) * var_13_9:getHeight()

	love.graphics.setFont(var_13_9)
	var_0_0.setColor(var_13_0.ink, 1)
	love.graphics.printf(var_13_8, 0, var_13_7 + var_13_6 / 2 - var_13_12 / 2, var_13_5, "center")
	love.graphics.setFont(var_0_2.fonts.small)
end

local function var_0_65(arg_14_0, arg_14_1, arg_14_2, arg_14_3, arg_14_4)
	local var_14_0, var_14_1 = require("viewport").mouse()

	for iter_14_0, iter_14_1 in ipairs(var_0_55) do
		local var_14_2 = var_0_2.images[iter_14_1.img]
		local var_14_3 = var_0_61[iter_14_1.tier]

		if not var_14_3 then
			var_14_3 = {}
			var_0_61[iter_14_1.tier] = var_14_3
		end

		local var_14_4 = iter_14_1.tier == "handmade" and arg_14_4 ~= nil and arg_14_4.handMade == true or iter_14_1.tier ~= "handmade" and var_0_60(arg_14_4, iter_14_1.tier)

		var_14_3.up = var_14_2 ~= nil and var_14_4

		if not var_14_3.up then
			var_14_3.case = nil

			if var_14_3.board then
				var_14_3.board.held = false
			end
		else
			local var_14_5 = var_14_2:getHeight() * iter_14_1.w / var_14_2:getWidth()
			local var_14_6 = var_14_5 * var_0_57
			local var_14_7 = iter_14_1.side == "left" and arg_14_0 + iter_14_1.inset or arg_14_0 + arg_14_2 - iter_14_1.inset
			local var_14_8 = arg_14_1 + arg_14_3 - var_0_56
			local var_14_9 = var_0_56 + iter_14_1.gap + var_14_6

			if not var_14_3.board then
				var_14_3.board = require("swingboard").new(iter_14_1.w, var_14_5, var_14_7, var_14_8 + var_14_9, var_14_8)
				var_14_3.board.s = var_14_5 / 2 - var_14_6
				var_14_3.board.stringW, var_14_3.board.knotR = 2.5, 0
			end

			local var_14_10 = var_14_3.board

			var_14_10.ax, var_14_10.ay = var_14_7, var_14_8

			if var_14_3.case ~= arg_14_4.id then
				var_14_3.case = arg_14_4.id

				var_14_10:place(var_14_7, var_14_8 + var_14_9 - 46)

				var_14_10.spin = iter_14_1.side == "left" and -1.2 or 1.2
			end

			var_14_10:update(love.timer.getDelta(), var_14_0 or 0, var_14_1 or 0)
			var_14_10:drawString()
		end
	end

	var_0_63 = love.timer.getTime()
end

local function var_0_66()
	for iter_15_0, iter_15_1 in ipairs(var_0_55) do
		local var_15_0 = var_0_61[iter_15_1.tier]

		if var_15_0 and var_15_0.up and var_15_0.board then
			var_0_62 = iter_15_1

			var_15_0.board:drawBody(var_0_64)
		end
	end

	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_67(arg_16_0, arg_16_1)
	if not var_0_63 or love.timer.getTime() - var_0_63 >= 0.1 then
		return nil
	end

	for iter_16_0 = #var_0_55, 1, -1 do
		local var_16_0 = var_0_61[var_0_55[iter_16_0].tier]

		if var_16_0 and var_16_0.up and var_16_0.board and var_16_0.board:hit(arg_16_0, arg_16_1) then
			return var_16_0.board
		end
	end

	return nil
end

function var_0_5.badgeHit(arg_17_0, arg_17_1)
	return var_0_67(arg_17_0, arg_17_1) ~= nil
end

function var_0_5.badgePress(arg_18_0, arg_18_1)
	local var_18_0 = var_0_67(arg_18_0, arg_18_1)

	if not var_18_0 then
		return false
	end

	var_18_0:grab(arg_18_0, arg_18_1)

	return true
end

function var_0_5.badgeHeld()
	for iter_19_0, iter_19_1 in pairs(var_0_61) do
		if iter_19_1.board and iter_19_1.board.held then
			return true
		end
	end

	return false
end

function var_0_5.badgeRelease()
	for iter_20_0, iter_20_1 in pairs(var_0_61) do
		if iter_20_1.board and iter_20_1.board.held then
			iter_20_1.board:release()

			return true
		end
	end

	return false
end

function var_0_5.height(arg_21_0, arg_21_1, arg_21_2, arg_21_3)
	if not arg_21_0 or not arg_21_0.fishPool or not (#arg_21_0.fishPool > 0) then
		return 0
	end

	local var_21_0 = love.timer.getTime()
	local var_21_1 = var_0_18 * 2 + var_0_19

	for iter_21_0, iter_21_1 in ipairs(var_0_54(arg_21_0, arg_21_1, arg_21_2, arg_21_3)) do
		var_21_1 = var_21_1 + var_0_20 * var_0_51(var_0_50(arg_21_0, iter_21_1.id), var_21_0)
	end

	return math.floor(var_21_1 + 0.5)
end

local var_0_68 = 72
local var_0_69 = 18

local function var_0_70(arg_22_0)
	local var_22_0 = var_0_2.fonts
	local var_22_1, var_22_2 = var_22_0.small:getWrap(arg_22_0.description or "", var_0_5.PANEL_W - var_0_17 * 2)

	return #var_22_2 * var_22_0.small:getHeight()
end

local var_0_71 = 8

local function var_0_72(arg_23_0)
	return arg_23_0.mystery and require("caselevels").opened(arg_23_0.id) > 0
end

local function var_0_73()
	return math.max(var_0_24, var_0_2.fonts.small:getHeight())
end

function var_0_5.introHeight(arg_25_0)
	if not arg_25_0 then
		return 0
	end

	local var_25_0 = var_0_70(arg_25_0)

	if var_0_72(arg_25_0) then
		var_25_0 = var_25_0 + var_0_71 + var_0_73()
	end

	return math.max(var_0_68, var_0_69 * 2 + var_25_0)
end

local function var_0_74(arg_26_0, arg_26_1, arg_26_2, arg_26_3, arg_26_4)
	local var_26_0 = var_0_2.fonts
	local var_26_1 = var_0_4("stall.set_count", arg_26_2, arg_26_3)
	local var_26_2 = var_0_2.images.fishSymbol
	local var_26_3 = arg_26_4 and var_0_2.images.medalSymbol or nil
	local var_26_4 = var_26_3 and var_0_2.spriteBounds[var_26_3]
	local var_26_5 = var_26_3 and (var_26_4 and var_26_4.w / var_26_4.h * var_0_25 or var_0_25) or 0
	local var_26_6 = (var_26_3 and var_26_5 + 6 or 0) + var_0_24 + 4 + var_26_0.small:getWidth(var_26_1)
	local var_26_7 = math.floor(arg_26_0 - var_26_6 / 2)

	love.graphics.setColor(1, 1, 1, 1)

	if var_26_3 then
		local var_26_8 = var_0_25 / (var_26_4 and var_26_4.h or var_26_3:getHeight())
		local var_26_9 = var_26_4 and var_26_4.x + var_26_4.w / 2 or var_26_3:getWidth() / 2
		local var_26_10 = var_26_4 and var_26_4.y + var_26_4.h / 2 or var_26_3:getHeight() / 2

		love.graphics.draw(var_26_3, var_26_7 + var_26_5 / 2, arg_26_1, 0, var_26_8, var_26_8, var_26_9, var_26_10)

		var_26_7 = var_26_7 + var_26_5 + 6
	end

	if var_26_2 then
		love.graphics.draw(var_26_2, var_26_7 + var_0_24 / 2, arg_26_1, 0, var_0_24 / var_26_2:getWidth(), var_0_24 / var_26_2:getHeight(), var_26_2:getWidth() / 2, var_26_2:getHeight() / 2)
	end

	love.graphics.setFont(var_26_0.small)

	if arg_26_4 then
		love.graphics.setColor(var_0_8[1], var_0_8[2], var_0_8[3], 1)
	else
		var_0_0.setInk(0.9)
	end

	love.graphics.print(var_26_1, var_26_7 + var_0_24 + 4, math.floor(arg_26_1 - var_26_0.small:getHeight() / 2))
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_75(arg_27_0, arg_27_1)
	local var_27_0, var_27_1 = require("logbook").setProgress(arg_27_0)

	if arg_27_0.id == var_0_26 then
		local var_27_2 = require("fishlevels")

		for iter_27_0, iter_27_1 in pairs(var_0_27) do
			if arg_27_1 >= iter_27_1.start and not var_27_2.isCaught(iter_27_0) then
				for iter_27_2, iter_27_3 in ipairs(arg_27_0.fishPool) do
					if iter_27_3.species == iter_27_0 then
						var_27_0 = var_27_0 + 1

						break
					end
				end
			end
		end
	end

	return math.min(var_27_0, var_27_1), var_27_1
end

local function var_0_76(arg_28_0, arg_28_1, arg_28_2, arg_28_3)
	local var_28_0 = 6
	local var_28_1 = 0.3 + arg_28_2 * 1.4
	local var_28_2 = 0

	love.graphics.setLineWidth(3 + arg_28_2 * 4)

	for iter_28_0 = 1, #arg_28_0 - 3, 2 do
		local var_28_3 = arg_28_0[iter_28_0]
		local var_28_4 = arg_28_0[iter_28_0 + 1]
		local var_28_5 = arg_28_0[iter_28_0 + 2]
		local var_28_6 = arg_28_0[iter_28_0 + 3]
		local var_28_7 = math.sqrt((var_28_5 - var_28_3)^2 + (var_28_6 - var_28_4)^2)

		for iter_28_1 = 0, var_28_7 - 0.01, var_28_0 do
			local var_28_8 = math.min(iter_28_1 + var_28_0, var_28_7)
			local var_28_9, var_28_10, var_28_11 = var_0_0.rainbow((var_28_2 / arg_28_3 - arg_28_1 * var_28_1) % 1)

			love.graphics.setColor(var_28_9, var_28_10, var_28_11, 1)
			love.graphics.line(var_28_3 + (var_28_5 - var_28_3) * iter_28_1 / var_28_7, var_28_4 + (var_28_6 - var_28_4) * iter_28_1 / var_28_7, var_28_3 + (var_28_5 - var_28_3) * var_28_8 / var_28_7, var_28_4 + (var_28_6 - var_28_4) * var_28_8 / var_28_7)

			var_28_2 = var_28_2 + var_28_0
		end
	end

	if arg_28_2 > 0 then
		love.graphics.setBlendMode("add")
		love.graphics.setColor(1, 1, 1, 0.45 * arg_28_2)
		love.graphics.setLineWidth(10 * arg_28_2 + 2)

		local var_28_12 = #arg_28_0

		if arg_28_0[1] == arg_28_0[var_28_12 - 1] and arg_28_0[2] == arg_28_0[var_28_12] then
			love.graphics.polygon("line", {
				unpack(arg_28_0, 1, var_28_12 - 2)
			})
		else
			love.graphics.line(arg_28_0)
		end

		love.graphics.setBlendMode("alpha")
	end

	love.graphics.setLineWidth(1.6)
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_77(arg_29_0, arg_29_1, arg_29_2, arg_29_3, arg_29_4, arg_29_5)
	var_0_76({
		arg_29_0,
		arg_29_1,
		arg_29_0 + arg_29_2,
		arg_29_1,
		arg_29_0 + arg_29_2,
		arg_29_1 + arg_29_3,
		arg_29_0,
		arg_29_1 + arg_29_3,
		arg_29_0,
		arg_29_1
	}, arg_29_4, arg_29_5, 2 * (arg_29_2 + arg_29_3))
end

var_0_5.rainbowPath = var_0_76
var_0_5.rainbowRect = var_0_77

function var_0_5.drawIntro(arg_30_0, arg_30_1, arg_30_2, arg_30_3)
	var_0_59 = false

	if not arg_30_3 then
		return 0
	end

	local var_30_0 = var_0_2.fonts

	arg_30_0, arg_30_1 = math.floor(arg_30_0), math.floor(arg_30_1)

	local var_30_1 = var_0_5.introHeight(arg_30_3)

	var_0_33 = arg_30_3.id
	var_0_38.lastFound[arg_30_3.id] = var_0_75(arg_30_3, love.timer.getTime())

	var_0_65(arg_30_0, arg_30_1, arg_30_2, var_30_1, arg_30_3)

	local var_30_2 = var_0_72(arg_30_3)
	local var_30_3
	local var_30_4
	local var_30_5

	if var_30_2 then
		var_30_3, var_30_4, var_30_5 = require("logbook").setProgress(arg_30_3)
	end

	var_0_0.setColor(var_0_0.INK_FILL, 1)
	love.graphics.rectangle("fill", arg_30_0, arg_30_1, arg_30_2, var_30_1)
	var_0_3.draw(var_0_2.images.cashPattern, var_0_6, "panel", arg_30_0 + 8, arg_30_1 + 8, arg_30_2 - 16, var_30_1 - 16, 0.4)

	if var_30_5 and not arg_30_3.noSet then
		var_0_77(arg_30_0, arg_30_1, arg_30_2, var_30_1, love.timer.getTime(), 0)
	else
		math.randomseed(613)
		var_0_0.setInk(0.7)
		love.graphics.setLineWidth(2.2)
		var_0_1.sketchRect(arg_30_0, arg_30_1, arg_30_2, var_30_1, 0.5, 2)
		love.graphics.setLineWidth(1.6)
	end

	love.graphics.setFont(var_30_0.small)
	var_0_0.setInk(0.96)

	local var_30_6 = var_0_70(arg_30_3)
	local var_30_7 = var_30_6 + (var_30_2 and var_0_71 + var_0_73() or 0)
	local var_30_8 = math.floor(arg_30_1 + (var_30_1 - var_30_7) / 2)

	love.graphics.printf(arg_30_3.description or "", arg_30_0 + var_0_17, var_30_8, arg_30_2 - var_0_17 * 2, "center")

	if var_30_2 then
		var_0_74(arg_30_0 + arg_30_2 / 2, var_30_8 + var_30_6 + var_0_71 + var_0_73() / 2, var_30_3, var_30_4, var_30_5)
	end

	var_0_66()
	love.graphics.setColor(1, 1, 1, 1)

	return var_30_1
end

local function var_0_78(arg_31_0)
	local var_31_0 = (arg_31_0 or 0) * 100

	if var_31_0 >= 0.995 then
		return tostring(math.floor(var_31_0 + 0.5))
	end

	if var_31_0 < 0.01 then
		return "<0.01"
	end

	return (("%.2f"):format(var_31_0):gsub("0+$", ""))
end

local var_0_79 = {
	var_0_0.GOOD[1],
	var_0_0.GOOD[2],
	var_0_0.GOOD[3],
	1
}

local function var_0_80(arg_32_0)
	local var_32_0 = ""
	local var_32_1 = {}

	local function var_32_2(arg_33_0, arg_33_1)
		var_32_1[#var_32_1 + 1] = arg_33_0
		var_32_1[#var_32_1 + 1] = arg_33_1
		var_32_0 = var_32_0 .. arg_33_1
	end

	local var_32_3 = var_0_78(arg_32_0.basePct)

	if var_32_3 == var_0_78(arg_32_0.pct) then
		local var_32_4 = (arg_32_0.pct or 0) > 0 and math.floor(1 / arg_32_0.pct + 0.5) or 0

		var_32_2(var_0_12, var_0_4("odds.pct_one_in", var_32_4))
		var_32_2(var_0_11, var_0_4("odds.pct_cans"))

		return var_32_0, var_32_1
	end

	local var_32_5 = (arg_32_0.pct or 0) - (arg_32_0.basePct or 0)
	local var_32_6 = var_32_5 > 0 ~= (arg_32_0.isEmpty == true)

	var_32_2(var_0_12, var_32_3 .. "%")
	var_32_2(var_0_11, var_0_4("odds.pct_base"))
	var_32_2(var_32_6 and var_0_79 or var_0_11, (var_32_5 > 0 and "+" or "-") .. var_0_78(math.abs(var_32_5)) .. "%")

	return var_32_0, var_32_1
end

function var_0_5.draw(arg_34_0, arg_34_1, arg_34_2, arg_34_3, arg_34_4, arg_34_5, arg_34_6)
	var_0_59 = arg_34_5 and true or false

	local var_34_0 = var_0_2.fonts

	if not arg_34_3 or not arg_34_3.fishPool or not (#arg_34_3.fishPool > 0) then
		return 0
	end

	arg_34_0, arg_34_1 = math.floor(arg_34_0), math.floor(arg_34_1)

	local var_34_1 = var_0_5.height(arg_34_3, arg_34_4, arg_34_5, arg_34_6)
	local var_34_2 = love.timer.getTime()
	local var_34_3, var_34_4 = var_0_75(arg_34_3, var_34_2)
	local var_34_5 = var_34_4 > 0 and var_34_4 <= var_34_3 and not arg_34_3.noSet
	local var_34_6 = var_0_38.lastFound[arg_34_3.id]

	var_0_38.lastFound[arg_34_3.id] = var_34_3

	if var_34_6 and var_34_6 < var_34_4 and var_34_5 then
		var_0_38.burst = {
			id = arg_34_3.id,
			t0 = var_34_2
		}
		var_0_5.celebrated[arg_34_3.id] = true

		var_0_2.playVoice(var_0_2.sounds.rareReveal, 1.15, 0.95)

		if var_0_5.onSetBurst then
			var_0_5.onSetBurst()
		end
	end

	local var_34_7 = var_0_38.burst and var_0_38.burst.id == arg_34_3.id and var_34_2 - var_0_38.burst.t0 or nil
	local var_34_8 = var_34_7 and math.max(0, 1 - var_34_7 / var_0_38.BURST) or 0

	var_0_65(arg_34_0, arg_34_1, arg_34_2, var_34_1, arg_34_3)

	if var_0_33 == arg_34_3.id then
		var_0_34 = var_34_2
	end

	var_0_33 = nil

	local var_34_9 = var_0_34 and var_34_2 - var_0_34 < var_0_35

	if var_34_9 then
		local var_34_10 = var_0_0.easeOutBack((var_34_2 - var_0_34) / var_0_35, 2.2)

		love.graphics.push()
		love.graphics.translate(arg_34_0 + arg_34_2 / 2, arg_34_1 + var_34_1 / 2)
		love.graphics.scale(var_34_10, var_34_10)
		love.graphics.translate(-(arg_34_0 + arg_34_2 / 2), -(arg_34_1 + var_34_1 / 2))
	end

	local var_34_11 = var_34_7 ~= nil and var_34_7 < var_0_38.PUNCH

	if var_34_11 then
		local var_34_12 = 1 + 0.12 * math.cos(var_34_7 * 18) * math.exp(-var_34_7 * 7)

		love.graphics.push()
		love.graphics.translate(arg_34_0 + arg_34_2 / 2, arg_34_1 + var_34_1 / 2)
		love.graphics.scale(var_34_12, var_34_12)
		love.graphics.translate(-(arg_34_0 + arg_34_2 / 2), -(arg_34_1 + var_34_1 / 2))
	end

	var_0_0.setColor(var_0_0.INK_FILL, 1)
	love.graphics.rectangle("fill", arg_34_0, arg_34_1, arg_34_2, var_34_1)
	var_0_3.draw(var_0_2.images.cashPattern, var_0_6, "panel", arg_34_0 + 8, arg_34_1 + 8, arg_34_2 - 16, var_34_1 - 16, 0.4)

	if var_34_5 then
		var_0_77(arg_34_0, arg_34_1, arg_34_2, var_34_1, var_34_2, var_34_8)
	else
		math.randomseed(613)
		var_0_0.setInk(0.7)
		love.graphics.setLineWidth(2.2)
		var_0_1.sketchRect(arg_34_0, arg_34_1, arg_34_2, var_34_1, 0.5, 2)
		love.graphics.setLineWidth(1.6)
	end

	local var_34_13 = arg_34_0 + var_0_17
	local var_34_14 = arg_34_2 - var_0_17 * 2
	local var_34_15 = var_34_0.small:getHeight()

	love.graphics.setFont(var_34_0.small)

	local var_34_16 = var_0_4("odds.title")

	require("floatingtext").draw(var_34_16, var_34_0.small, var_34_13, arg_34_1 + var_0_18 + var_34_15 / 2, var_0_0.INK, 0.72, 1.3)

	local var_34_17, var_34_18 = require("viewport").mouse()
	local var_34_19
	local var_34_20 = var_34_13 + var_34_0.small:getWidth(var_34_16) + 8

	for iter_34_0, iter_34_1 in ipairs({
		{
			key = "gild",
			text = "odds.gilded",
			on = arg_34_4 and arg_34_4 ~= 1,
			ink = var_0_8
		},
		{
			key = "printed",
			text = "odds.printed",
			on = arg_34_5,
			ink = var_0_10
		}
	}) do
		if iter_34_1.on then
			local var_34_21 = var_0_4(iter_34_1.text)
			local var_34_22 = math.floor(arg_34_1 + var_0_18 + (var_34_15 - var_34_0.tiny:getHeight()) / 2)

			love.graphics.setFont(var_34_0.tiny)

			local var_34_23 = var_34_0.tiny:getWidth(var_34_21)
			local var_34_24 = var_34_0.tiny:getHeight()
			local var_34_25 = var_34_17 and var_34_17 >= var_34_20 - 4 and var_34_17 <= var_34_20 + var_34_23 + 4 and var_34_18 >= var_34_22 - 4 and var_34_18 <= var_34_22 + var_34_24 + 4

			if var_34_25 then
				var_34_19 = iter_34_1.key
			end

			local var_34_26 = var_34_25 and 1 or 0

			love.graphics.setColor(iter_34_1.ink[1], iter_34_1.ink[2], iter_34_1.ink[3], var_34_25 and 1 or 0.9)
			love.graphics.print(var_34_21, var_34_20, var_34_22 - var_34_26)
			love.graphics.setFont(var_34_0.small)

			var_34_20 = var_34_20 + var_34_23 + 6
		end
	end

	local var_34_27 = var_34_3
	local var_34_28 = var_34_4
	local var_34_29 = var_34_27 .. "/" .. var_34_28
	local var_34_30 = var_0_24 + 4 + var_34_0.small:getWidth(var_34_29)
	local var_34_31 = var_34_28 <= var_34_27
	local var_34_32 = math.floor(var_34_13 + var_34_14 - var_34_30)
	local var_34_33 = var_0_2.images.fishSymbol
	local var_34_34 = arg_34_1 + var_0_18 + var_34_15 / 2
	local var_34_35 = var_34_17 and var_34_17 >= var_34_32 - 3 and var_34_17 <= var_34_32 + var_34_30 + 3 and var_34_18 >= var_34_34 - var_0_24 / 2 - 3 and var_34_18 <= var_34_34 + var_0_24 / 2 + 3

	if var_34_35 then
		var_34_19 = "count"
	end

	local var_34_36 = math.min(0.05, love.timer.getDelta())

	var_0_43 = var_0_0.approach(var_0_43, var_34_35 and 1 or 0, 18, var_34_36)

	local var_34_37 = var_0_24 * var_0_0.lerp(1, var_0_45, var_0_0.easeOutBack(var_0_43, 2.5))

	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_34_33, var_34_32 + var_0_24 / 2, var_34_34, 0, var_34_37 / var_34_33:getWidth(), var_34_37 / var_34_33:getHeight(), var_34_33:getWidth() / 2, var_34_33:getHeight() / 2)

	if var_34_28 <= var_34_27 then
		love.graphics.setColor(var_0_8[1], var_0_8[2], var_0_8[3], 1)
	else
		var_0_0.setInk(var_34_35 and 1 or 0.9)
	end

	love.graphics.setFont(var_34_0.small)
	love.graphics.print(var_34_29, var_34_32 + var_0_24 + 4, arg_34_1 + var_0_18)

	if var_34_31 then
		local var_34_38 = var_0_2.images.medalSymbol
		local var_34_39 = var_0_2.spriteBounds[var_34_38]
		local var_34_40 = var_0_25
		local var_34_41 = var_34_39 and var_34_39.w / var_34_39.h * var_34_40 or var_34_40
		local var_34_42 = math.floor(var_34_32 - 10 - var_34_41 / 2)
		local var_34_43 = var_34_17 and var_34_17 >= var_34_42 - var_34_41 / 2 - 3 and var_34_17 <= var_34_42 + var_34_41 / 2 + 3 and var_34_18 >= var_34_34 - var_34_40 / 2 - 3 and var_34_18 <= var_34_34 + var_34_40 / 2 + 3

		if var_34_43 then
			var_34_19 = "medal"
		end

		var_0_44 = var_0_0.approach(var_0_44, var_34_43 and 1 or 0, 18, var_34_36)

		local var_34_44 = var_34_40 / (var_34_39 and var_34_39.h or var_34_38:getHeight()) * var_0_0.lerp(1, var_0_45, var_0_0.easeOutBack(var_0_44, 2.5))
		local var_34_45 = var_34_39 and var_34_39.x + var_34_39.w / 2 or var_34_38:getWidth() / 2
		local var_34_46 = var_34_39 and var_34_39.y + var_34_39.h / 2 or var_34_38:getHeight() / 2

		love.graphics.setColor(1, 1, 1, 1)
		love.graphics.draw(var_34_38, var_34_42, var_34_34, 0, var_34_44, var_34_44, var_34_45, var_34_46)
	else
		var_0_44 = 0
	end

	local var_34_47 = arg_34_1 + var_0_18 + var_0_19
	local var_34_48
	local var_34_49 = arg_34_3 and arg_34_3.mystery
	local var_34_50 = var_34_13 + var_0_22 + var_0_23
	local var_34_51 = var_34_14 - var_0_22 - var_0_23
	local var_34_52 = not var_34_49 and arg_34_3.id == var_0_26 and next(var_0_27) ~= nil

	for iter_34_2, iter_34_3 in ipairs(var_0_54(arg_34_3, arg_34_4, arg_34_5, arg_34_6)) do
		local var_34_53 = var_0_0.clamp(iter_34_3.pct, 0, 1)
		local var_34_54 = math.floor(var_34_47 + (var_0_21 - var_34_15) / 2)
		local var_34_55 = var_0_50(arg_34_3, iter_34_3.id)
		local var_34_56 = var_34_55 ~= nil and not var_34_49
		local var_34_57 = var_0_51(var_34_55, var_34_2)
		local var_34_58 = var_34_55 and var_34_55.typing and var_34_2 - var_34_55.start or nil
		local var_34_59 = var_34_58 and var_34_58 < var_0_31

		if var_34_58 and var_34_58 >= 0 and not var_34_55.sounded then
			var_34_55.sounded = true

			var_0_2.playSfx(var_0_2.voice(var_0_2.sounds.sweetSpot), false, 0.7)
		end

		if var_34_59 then
			local var_34_60 = var_34_58 < 0 and 0 or var_0_32 + (1 - var_0_32) * var_0_0.easeOutBack(var_34_58 / var_0_31, 2.2)
			local var_34_61 = arg_34_0 + arg_34_2 / 2
			local var_34_62 = var_34_47 + var_0_21 / 2

			love.graphics.push()
			love.graphics.translate(var_34_61, var_34_62)
			love.graphics.scale(var_34_60, var_34_60)
			love.graphics.translate(-var_34_61, -var_34_62)
		end

		if var_34_56 then
			local var_34_63 = 0.5 + 0.5 * math.sin(var_34_2 * 5)

			love.graphics.setColor(1, 1, 1, 0.1 + 0.06 * var_34_63)
			love.graphics.rectangle("fill", arg_34_0 + 2, var_34_47 - (var_0_20 - var_0_21) / 2, arg_34_2 - 4, var_0_20)
		end

		if iter_34_3.isEmpty then
			love.graphics.setColor(var_0_0.BAD[1], var_0_0.BAD[2], var_0_0.BAD[3], 1)
		elseif iter_34_3.boosted then
			love.graphics.setColor(var_0_8[1], var_0_8[2], var_0_8[3], 1)
		elseif iter_34_3.luckBent then
			love.graphics.setColor(var_0_9[1], var_0_9[2], var_0_9[3], 1)
		else
			love.graphics.setColor(var_0_0.lerp(1, var_0_0.GOOD[1], var_34_53), var_0_0.lerp(1, var_0_0.GOOD[2], var_34_53), var_0_0.lerp(1, var_0_0.GOOD[3], var_34_53), 1)
		end

		local var_34_64 = iter_34_3.pctText .. "%"
		local var_34_65 = love.graphics.getFont():getWidth(var_34_64)

		love.graphics.print(var_34_64, var_34_13 + var_0_22 - var_34_65, var_34_54)

		if var_34_17 and var_34_57 >= 1 and var_34_17 >= var_34_13 + var_0_22 - var_34_65 - 4 and var_34_17 <= var_34_13 + var_0_22 + 4 and var_34_47 <= var_34_18 and var_34_18 <= var_34_47 + var_0_21 then
			var_34_48 = iter_34_3
		end

		if iter_34_3.isEmpty then
			love.graphics.setColor(var_0_0.BAD[1], var_0_0.BAD[2], var_0_0.BAD[3], 0.26)
		elseif var_34_49 then
			love.graphics.setColor(var_0_7[1], var_0_7[2], var_0_7[3], 0.3)
		else
			local var_34_66 = iter_34_3.rarityColor

			love.graphics.setColor(var_34_66[1], var_34_66[2], var_34_66[3], 0.38)
		end

		love.graphics.rectangle("fill", var_34_50, var_34_47, var_34_51, var_0_21, 5, 5)

		if iter_34_3.tier == "eldritch" and iter_34_3.grad and not var_34_49 then
			var_0_49(var_34_50, var_34_47, var_34_51, var_0_21, iter_34_3.grad)
		end

		local var_34_67
		local var_34_68

		if var_34_49 and not iter_34_3.isEmpty then
			var_34_67 = "?"
		elseif iter_34_3.isEmpty then
			var_34_67 = var_0_0.money(iter_34_3.value) .. "¢"
		elseif arg_34_5 then
			var_34_68, var_34_67 = var_0_0.moneyText(var_0_0.roundValue(iter_34_3.value * require("printer").COPY_VALUE), var_0_10)
		else
			var_34_68, var_34_67 = var_0_0.moneyText(iter_34_3.value, var_0_8)
		end

		local var_34_69 = var_34_0.small:getWidth(var_34_67)

		if iter_34_3.isEmpty then
			var_0_0.setInk(0.5)
		elseif var_34_49 then
			var_0_0.setInk(0.6)
		else
			love.graphics.setColor(1, 1, 1, 1)
		end

		love.graphics.print(var_34_68 or var_34_67, math.floor(var_34_50 + var_34_51 - 8 - var_34_69), var_34_54)

		local var_34_70 = iter_34_3.isEmpty or not var_34_49 and require("fishlevels").isCaught(iter_34_3.id)
		local var_34_71

		if var_34_49 and not iter_34_3.isEmpty then
			var_34_71 = "???"
		elseif var_34_56 and var_34_55.typing and not iter_34_3.isEmpty then
			local var_34_72 = math.floor((var_34_2 - var_34_55.start) / var_0_29)

			var_34_71 = var_0_0.utf8Prefix(iter_34_3.name, var_34_72)
		else
			var_34_71 = var_34_70 and iter_34_3.name or "???"
		end

		local var_34_73 = var_34_51 - 16 - var_34_69 - 6
		local var_34_74 = var_34_71 == "???" and var_34_71 or iter_34_3.name
		local var_34_75 = var_34_73 < var_34_0.small:getWidth(var_34_74) and var_34_0.tiny or var_34_0.small

		love.graphics.setFont(var_34_75)

		if iter_34_3.tier == "eldritch" and iter_34_3.grad and not var_34_49 and var_34_71 == iter_34_3.name then
			local var_34_76 = iter_34_3.grad
			local var_34_77 = 0.5 + 0.5 * math.sin(love.timer.getTime() * 2.1 + 1.3)

			love.graphics.setColor(var_0_0.lerp(1, var_34_76[1][1], var_34_77), var_0_0.lerp(0.75, var_34_76[1][2], var_34_77), var_0_0.lerp(0.7, var_34_76[1][3], var_34_77), 1)
		else
			var_0_0.setInk(iter_34_3.isEmpty and 0.7 or var_34_56 and 1 or var_34_70 and 0.96 or 0.75)
		end

		love.graphics.print(var_0_0.fitText(var_34_75, var_34_71, var_34_73), var_34_50 + 8, math.floor(var_34_47 + (var_0_21 - var_34_75:getHeight()) / 2))
		love.graphics.setFont(var_34_0.small)

		if var_34_52 and not var_34_56 then
			var_0_0.setColor(var_0_0.INK_FILL, 0.4)
			love.graphics.rectangle("fill", arg_34_0 + 2, var_34_47 - (var_0_20 - var_0_21) / 2, arg_34_2 - 4, var_0_20)
		end

		if var_34_59 then
			love.graphics.pop()
		end

		var_34_47 = var_34_47 + var_0_20 * var_34_57
	end

	var_0_66()

	if var_34_48 then
		var_34_19 = "pct:" .. var_34_48.name
	end

	if var_34_19 then
		if var_34_19 ~= var_0_36 then
			var_0_2.playSfx(var_0_2.sounds.btnHover, true)

			var_0_36, var_0_37 = var_34_19, var_34_2
			var_0_40, var_0_41 = nil
		end
	else
		var_0_36, var_0_37 = nil
		var_0_40, var_0_41 = nil
	end

	if var_0_36 and var_34_17 then
		local var_34_78
		local var_34_79
		local var_34_80
		local var_34_81

		if var_0_36 == "printed" then
			var_34_78, var_34_79 = var_0_4("odds.printed_title"), var_0_10
			var_34_81, var_34_80 = var_0_16(var_0_4("odds.printed_tip", string.format("%g%%", require("printer").COPY_VALUE * 100)))
		elseif var_0_36 == "gild" then
			local var_34_82 = string.format("%gx", arg_34_4)

			var_34_78, var_34_79 = var_0_4("odds.gilded_title"), var_0_8
			var_34_81, var_34_80 = var_0_16(var_0_4("odds.gilded_tip", var_34_82))
		elseif var_0_36 == "medal" then
			var_34_81, var_34_80 = var_0_16(var_0_4("odds.medal_tip"))
		elseif var_34_48 then
			var_34_80, var_34_81 = var_0_80(var_34_48)
		else
			var_34_81, var_34_80 = var_0_16(var_0_4("odds.count_tip", var_34_27, var_34_28))
		end

		local var_34_83 = var_34_0.small
		local var_34_84 = var_34_0.tiny
		local var_34_85 = var_34_78 and var_34_83:getHeight() + 2 or 0
		local var_34_86 = math.min(210, math.max(var_34_78 and 150 or 0, var_34_84:getWidth(var_34_80) + 20))
		local var_34_87, var_34_88 = var_34_84:getWrap(var_34_80, var_34_86 - 16)
		local var_34_89 = var_34_85 + math.max(1, #var_34_88) * var_34_84:getHeight() + 12
		local var_34_90 = math.max(arg_34_0 + 2, math.min(var_34_17 - var_34_86 / 2, arg_34_0 + arg_34_2 - var_34_86 - 2))
		local var_34_91 = var_34_18 + 18
		local var_34_92 = false

		if var_34_91 + var_34_89 > arg_34_1 + var_34_1 - 2 then
			var_34_91, var_34_92 = var_34_18 - var_34_89 - 12, true
		end

		if not var_0_40 then
			var_0_40, var_0_41 = var_34_90, var_34_91
		end

		local var_34_93 = math.min(0.05, love.timer.getDelta())

		var_0_40 = var_0_0.approach(var_0_40, var_34_90, var_0_42, var_34_93)
		var_0_41 = var_0_0.approach(var_0_41, var_34_91, var_0_42, var_34_93)

		local var_34_94 = math.floor(var_0_40)
		local var_34_95 = math.floor(var_0_41)
		local var_34_96 = var_0_0.clamp((var_34_2 - (var_0_37 or 0)) / var_0_39, 0, 1)
		local var_34_97 = var_0_0.easeOutBack(var_34_96, 1.9)
		local var_34_98 = (var_0_36 == "gild" or var_0_36 == "printed") and var_34_96 or 0
		local var_34_99 = math.sin(var_34_2 * 2.3) * 1.6 * var_34_98
		local var_34_100 = math.sin(var_34_2 * 1.7) * 0.012 * var_34_98
		local var_34_101 = (1 - var_34_96) * (var_34_92 and 6 or -6)
		local var_34_102 = var_34_94 + var_34_86 / 2
		local var_34_103 = var_34_95 + var_34_89 / 2

		love.graphics.push()
		love.graphics.translate(var_34_102, var_34_103 + var_34_99 + var_34_101)
		love.graphics.rotate(var_34_100)
		love.graphics.scale(var_34_97, var_34_97)
		love.graphics.translate(-var_34_102, -var_34_103)

		local var_34_104 = var_34_96

		var_0_0.setColor(var_0_0.INK_FILL, var_34_104)
		love.graphics.rectangle("fill", var_34_94, var_34_95, var_34_86, var_34_89)
		math.randomseed(1737)
		var_0_0.setInk(0.6 * var_34_104)
		love.graphics.setLineWidth(1.6)
		var_0_1.sketchRect(var_34_94, var_34_95, var_34_86, var_34_89, 0.35, 1)

		if var_34_78 then
			love.graphics.setFont(var_34_83)
			love.graphics.setColor(var_34_79[1], var_34_79[2], var_34_79[3], var_34_104)
			love.graphics.printf(var_34_78, var_34_94, var_34_95 + 5, var_34_86, "center")
		end

		love.graphics.setFont(var_34_84)
		love.graphics.setColor(1, 1, 1, var_34_104)
		love.graphics.printf(var_34_81, var_34_94 + 8, var_34_95 + 6 + var_34_85, var_34_86 - 16, "center")
		love.graphics.setFont(var_34_0.small)
		love.graphics.pop()
	end

	if var_34_11 then
		love.graphics.pop()
	end

	if var_34_9 then
		love.graphics.pop()
	end

	if var_34_7 and var_34_7 < var_0_38.LABEL then
		local var_34_105 = var_34_0.big
		local var_34_106 = var_0_4("bench.set_complete")
		local var_34_107 = var_0_0.clamp(var_34_7 / 0.3, 0, 1)
		local var_34_108 = var_0_0.lerp(1.8, 1, var_0_0.easeOutBack(var_34_107, 2.4))
		local var_34_109 = math.min(var_34_107 * 3, 1) * var_0_0.clamp((var_0_38.LABEL - var_34_7) / 0.4, 0, 1)
		local var_34_110 = var_34_105:getWidth(var_34_106)

		love.graphics.push()
		love.graphics.translate(arg_34_0 + arg_34_2 / 2, arg_34_1 - var_34_105:getHeight() * 0.6 - var_34_7 * 14)
		love.graphics.rotate(math.cos(var_34_7 * 20) * math.exp(-var_34_7 * 6) * 0.1)
		love.graphics.scale(var_34_108, var_34_108)
		love.graphics.setFont(var_34_105)

		local var_34_111 = -var_34_110 / 2
		local var_34_112 = 0

		for iter_34_4, iter_34_5 in require("utf8").codes(var_34_106) do
			var_34_112 = var_34_112 + 1

			local var_34_113 = require("utf8").char(iter_34_5)
			local var_34_114, var_34_115, var_34_116 = var_0_0.rainbow((var_34_2 * 0.6 + var_34_112 * 0.07) % 1)

			love.graphics.setColor(0, 0, 0, 0.5 * var_34_109)
			love.graphics.print(var_34_113, var_34_111 + 2, -var_34_105:getHeight() / 2 + 2)
			love.graphics.setColor(var_34_114, var_34_115, var_34_116, var_34_109)
			love.graphics.print(var_34_113, var_34_111, -var_34_105:getHeight() / 2 + math.sin(var_34_2 * 5 - var_34_112 * 0.6) * 2)

			var_34_111 = var_34_111 + var_34_105:getWidth(var_34_113)
		end

		love.graphics.pop()
	end

	love.graphics.setColor(1, 1, 1, 1)

	return var_34_1
end

return var_0_5
