local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("resources")
local var_0_3 = require("patternfill")
local var_0_4 = require("i18n").t
local var_0_5 = {}
local var_0_6 = {}
local var_0_7 = 240
local var_0_8 = var_0_0.MUTED
local var_0_9 = var_0_0.GOLD
local var_0_10 = 12
local var_0_11 = 12
local var_0_12 = 26
local var_0_13 = 18
local var_0_14 = 26
local var_0_15 = 21
local var_0_16 = 8
local var_0_17 = 1.15
local var_0_18 = 5
local var_0_19 = 0.38
local var_0_20 = 0.45
local var_0_21 = 0.18

local function var_0_22(arg_1_0)
	return string.format("%gx", arg_1_0)
end

local function var_0_23(arg_2_0)
	return string.format("%.1f", arg_2_0 * 100):gsub("%.0$", "") .. "%"
end

local var_0_24

local function var_0_25()
	if var_0_24 then
		return var_0_24
	end

	local var_3_0 = {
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

	var_0_24 = love.graphics.newMesh(var_3_0, "triangles")

	var_0_24:setVertexMap(1, 2, 5, 1, 5, 4, 2, 3, 6, 2, 6, 5)

	return var_0_24
end

local function var_0_26(arg_4_0, arg_4_1, arg_4_2, arg_4_3)
	local var_4_0 = require("viewport")
	local var_4_1 = love.timer.getTime() / var_0_17 % 1
	local var_4_2 = arg_4_0 - arg_4_2 * 0.35 + var_4_1 * (arg_4_2 * 1.7)
	local var_4_3 = math.max(10, arg_4_2 * 0.16)

	var_4_0.setLogicalScissor(arg_4_0, arg_4_1, arg_4_2, arg_4_3)
	love.graphics.setBlendMode("add")
	love.graphics.setColor(1, 1, 1, 0.4)
	love.graphics.draw(var_0_25(), var_4_2, arg_4_1 + arg_4_3 / 2, 0.35, var_4_3, arg_4_3 * 1.8)
	love.graphics.setBlendMode("alpha")
	var_4_0.clearLogicalScissor()
	love.graphics.setColor(1, 1, 1, 1)
end

local function var_0_27(arg_5_0, arg_5_1, arg_5_2, arg_5_3)
	local var_5_0 = var_0_0.INK_FILL

	return var_0_0.lerp(var_5_0[1], arg_5_1, arg_5_0), var_0_0.lerp(var_5_0[2], arg_5_2, arg_5_0), var_0_0.lerp(var_5_0[3], arg_5_3, arg_5_0)
end

local function var_0_28(arg_6_0)
	local var_6_0 = var_0_18
	local var_6_1 = {}

	for iter_6_0, iter_6_1 in ipairs({
		0,
		0.35,
		0.7,
		1
	}) do
		var_6_1[#var_6_1 + 1] = var_6_0 * iter_6_1
	end

	local var_6_2 = var_6_0 + 9

	while var_6_2 < arg_6_0 - var_6_0 do
		var_6_1[#var_6_1 + 1] = var_6_2
		var_6_2 = var_6_2 + 9
	end

	for iter_6_2, iter_6_3 in ipairs({
		1,
		0.7,
		0.35,
		0
	}) do
		var_6_1[#var_6_1 + 1] = arg_6_0 - var_6_0 * iter_6_3
	end

	return var_6_1
end

local function var_0_29(arg_7_0, arg_7_1)
	local var_7_0 = var_0_18

	if arg_7_0 < var_7_0 then
		local var_7_1 = var_7_0 - arg_7_0

		return var_7_0 - math.sqrt(math.max(0, var_7_0 * var_7_0 - var_7_1 * var_7_1))
	elseif arg_7_0 > arg_7_1 - var_7_0 then
		local var_7_2 = arg_7_0 - (arg_7_1 - var_7_0)

		return var_7_0 - math.sqrt(math.max(0, var_7_0 * var_7_0 - var_7_2 * var_7_2))
	end

	return 0
end

local var_0_30 = {}

local function var_0_31(arg_8_0)
	if var_0_30[arg_8_0] then
		return var_0_30[arg_8_0]
	end

	local var_8_0 = {}

	for iter_8_0, iter_8_1 in ipairs(var_0_28(arg_8_0)) do
		local var_8_1 = var_0_29(iter_8_1, arg_8_0)

		var_8_0[#var_8_0 + 1] = {
			iter_8_1,
			var_8_1,
			0,
			0,
			1,
			1,
			1,
			1
		}
		var_8_0[#var_8_0 + 1] = {
			iter_8_1,
			var_0_15 - var_8_1,
			0,
			0,
			1,
			1,
			1,
			1
		}
	end

	local var_8_2 = {
		mesh = love.graphics.newMesh(var_8_0, "strip", "dynamic"),
		verts = var_8_0
	}

	var_0_30[arg_8_0] = var_8_2

	return var_8_2
end

local function var_0_32(arg_9_0, arg_9_1, arg_9_2)
	local var_9_0 = var_0_31(arg_9_2)
	local var_9_1 = love.timer.getTime()

	for iter_9_0, iter_9_1 in ipairs(var_9_0.verts) do
		local var_9_2 = (iter_9_1[1] + iter_9_1[2]) / arg_9_2 - var_9_1 * var_0_21

		iter_9_1[5], iter_9_1[6], iter_9_1[7] = var_0_27(var_0_20, var_0_0.rainbow(var_9_2))
	end

	var_9_0.mesh:setVertices(var_9_0.verts)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_9_0.mesh, arg_9_0, arg_9_1)
end

local function var_0_33(arg_10_0)
	local var_10_0 = require("signatures")
	local var_10_1 = arg_10_0 and arg_10_0.signaturePool
	local var_10_2 = 0
	local var_10_3 = 0

	if var_10_1 then
		for iter_10_0, iter_10_1 in ipairs(var_10_1) do
			local var_10_4 = var_10_0.byId[iter_10_1.id]

			if var_10_4 then
				var_10_2 = var_10_2 + (iter_10_1.weight or var_10_4.weight) * var_10_4.value
				var_10_3 = var_10_3 + (iter_10_1.weight or var_10_4.weight)
			end
		end
	else
		for iter_10_2, iter_10_3 in ipairs(var_10_0.signers) do
			var_10_2 = var_10_2 + iter_10_3.weight * iter_10_3.value
			var_10_3 = var_10_3 + iter_10_3.weight
		end
	end

	return var_10_3 > 0 and math.floor(var_10_2 / var_10_3 + 0.5) or 0
end

local function var_0_34(arg_11_0, arg_11_1)
	local var_11_0 = require("fish")
	local var_11_1 = {}

	for iter_11_0, iter_11_1 in ipairs(var_11_0.caseAffixes(arg_11_0)) do
		var_11_1[#var_11_1 + 1] = {
			id = iter_11_1.ref.id,
			name = iter_11_1.ref.name,
			pct = math.min(1, iter_11_1.chance),
			color = iter_11_1.ref.color,
			mult = var_11_0.affixMult(iter_11_1.ref)
		}
	end

	if #var_11_1 == 0 then
		return
	end

	table.sort(var_11_1, function(arg_12_0, arg_12_1)
		return arg_12_0.mult > arg_12_1.mult
	end)

	arg_11_1[#arg_11_1 + 1] = {
		header = var_0_4("mods.multiplier")
	}

	for iter_11_2, iter_11_3 in ipairs(var_11_1) do
		arg_11_1[#arg_11_1 + 1] = iter_11_3
	end
end

local function var_0_35(arg_13_0, arg_13_1)
	local var_13_0 = arg_13_0 and arg_13_0.signatureChance or 0

	if not var_13_0 or not (var_13_0 > 0) then
		return
	end

	arg_13_1[#arg_13_1 + 1] = {
		header = var_0_4("mods.signature")
	}
	arg_13_1[#arg_13_1 + 1] = {
		mult = 1,
		name = var_0_4("mods.signed"),
		pct = math.min(1, var_13_0),
		color = var_0_9,
		flat = var_0_33(arg_13_0)
	}
end

local function var_0_36(arg_14_0)
	if arg_14_0 and arg_14_0.mystery then
		return {}
	end

	local var_14_0 = {}

	var_0_34(arg_14_0, var_14_0)
	var_0_35(arg_14_0, var_14_0)

	return var_14_0
end

local function var_0_37(arg_15_0)
	if not arg_15_0 then
		return var_0_36(arg_15_0)
	end

	local var_15_0 = require("upgrades").affixKey()
	local var_15_1 = arg_15_0._modRows

	if not var_15_1 or arg_15_0._modKey ~= var_15_0 then
		var_15_1 = var_0_36(arg_15_0)
		arg_15_0._modRows, arg_15_0._modKey = var_15_1, var_15_0
	end

	return var_15_1
end

local function var_0_38(arg_16_0)
	local var_16_0 = var_0_2.fonts
	local var_16_1 = var_0_37(arg_16_0)

	if #var_16_1 == 0 then
		return var_16_1, 0, 0, 0
	end

	local var_16_2 = 0

	for iter_16_0, iter_16_1 in ipairs(var_16_1) do
		if not iter_16_1.header then
			var_16_2 = math.max(var_16_2, var_16_0.small:getWidth(var_0_23(iter_16_1.pct)))
		end
	end

	local var_16_3 = math.ceil(var_16_2)
	local var_16_4 = var_0_7 - var_0_10 * 2 - var_16_3 - var_0_16

	return var_16_1, var_0_7, var_16_3, var_16_4
end

local function var_0_39(arg_17_0)
	if #arg_17_0 == 0 then
		return 0
	end

	local var_17_0 = var_0_11 * 2 + var_0_12

	for iter_17_0, iter_17_1 in ipairs(arg_17_0) do
		var_17_0 = var_17_0 + (iter_17_1.header and var_0_13 or var_0_14)
	end

	return var_17_0
end

local var_0_40

function var_0_5.measure(arg_18_0)
	local var_18_0, var_18_1, var_18_2, var_18_3 = var_0_38(arg_18_0)

	if #var_18_0 == 0 then
		var_0_40 = nil

		return 0, 0
	end

	local var_18_4 = var_0_39(var_18_0)

	var_0_40 = {
		case = arg_18_0,
		r = var_18_0,
		w = var_18_1,
		pctW = var_18_2,
		chipW = var_18_3,
		h = var_18_4
	}

	return var_18_1, var_18_4
end

local function var_0_41(arg_19_0, arg_19_1, arg_19_2, arg_19_3)
	var_0_0.setColor(var_0_0.INK_FILL, 1)
	love.graphics.rectangle("fill", arg_19_0, arg_19_1, arg_19_2, arg_19_3)
	var_0_3.draw(var_0_2.images.cashPattern, var_0_6, "panel", arg_19_0 + 8, arg_19_1 + 8, arg_19_2 - 16, arg_19_3 - 16, 0.4)
	math.randomseed(617)
	var_0_0.setInk(0.7)
	love.graphics.setLineWidth(2.2)
	var_0_1.sketchRect(arg_19_0, arg_19_1, arg_19_2, arg_19_3, 0.5, 2)
	love.graphics.setLineWidth(1.6)
end

local function var_0_42(arg_20_0, arg_20_1, arg_20_2)
	local var_20_0 = var_0_2.fonts.tiny

	love.graphics.setFont(var_20_0)
	var_0_0.setInk(0.45)
	love.graphics.print(arg_20_0, arg_20_1, math.floor(arg_20_2 + (var_0_13 - var_20_0:getHeight()) / 2))
end

local function var_0_43(arg_21_0, arg_21_1, arg_21_2, arg_21_3)
	love.graphics.setFont(var_0_2.fonts.small)

	local var_21_0 = var_0_0.clamp(arg_21_0.pct or 0, 0, 1)

	love.graphics.setColor(var_0_0.lerp(1, var_0_0.GOOD[1], var_21_0), var_0_0.lerp(1, var_0_0.GOOD[2], var_21_0), var_0_0.lerp(1, var_0_0.GOOD[3], var_21_0), 1)
	love.graphics.printf(var_0_23(arg_21_0.pct), arg_21_1, arg_21_2, arg_21_3, "right")
end

local function var_0_44(arg_22_0, arg_22_1, arg_22_2, arg_22_3)
	if arg_22_0.id == "rainbow" then
		var_0_32(arg_22_1, arg_22_2, arg_22_3)
	else
		local var_22_0 = arg_22_0.color or var_0_8

		love.graphics.setColor(var_0_27(var_0_19, var_22_0[1], var_22_0[2], var_22_0[3]))
		love.graphics.rectangle("fill", arg_22_1, arg_22_2, arg_22_3, var_0_15, 5, 5)
	end

	if arg_22_0.id == "shiny" or arg_22_0.id == "golden" or arg_22_0.id == "pearlescent" then
		var_0_26(arg_22_1, arg_22_2, arg_22_3, var_0_15)
	end
end

local function var_0_45(arg_23_0, arg_23_1, arg_23_2, arg_23_3)
	local var_23_0 = var_0_2.fonts.small
	local var_23_1 = arg_23_0.label or arg_23_0.flat and "+" .. var_0_0.money(arg_23_0.flat) .. "¢" or var_0_22(arg_23_0.mult)
	local var_23_2 = var_23_0:getWidth(var_23_1)

	if arg_23_0.label or arg_23_0.flat or arg_23_0.mult >= 1 then
		love.graphics.setColor(var_0_9[1], var_0_9[2], var_0_9[3], 1)
	else
		love.graphics.setColor(var_0_0.BAD[1], var_0_0.BAD[2], var_0_0.BAD[3], 1)
	end

	love.graphics.print(var_23_1, math.floor(arg_23_1 + arg_23_2 - 8 - var_23_2), arg_23_3)

	return var_23_2
end

local function var_0_46(arg_24_0, arg_24_1, arg_24_2, arg_24_3, arg_24_4)
	local var_24_0 = var_0_2.fonts
	local var_24_1 = arg_24_3 - 16 - arg_24_4 - 6
	local var_24_2 = var_24_1 < var_24_0.small:getWidth(arg_24_0.name) and var_24_0.tiny or var_24_0.small

	love.graphics.setFont(var_24_2)
	var_0_0.setInk(0.96)
	love.graphics.print(var_0_0.fitText(var_24_2, arg_24_0.name, var_24_1), arg_24_1 + 8, math.floor(arg_24_2 + (var_0_15 - var_24_2:getHeight()) / 2))
end

local function var_0_47(arg_25_0, arg_25_1, arg_25_2, arg_25_3, arg_25_4)
	local var_25_0 = math.floor(arg_25_2 + (var_0_15 - var_0_2.fonts.small:getHeight()) / 2)

	var_0_43(arg_25_0, arg_25_1, var_25_0, arg_25_3)

	local var_25_1 = arg_25_1 + arg_25_3 + var_0_16

	var_0_44(arg_25_0, var_25_1, arg_25_2, arg_25_4)

	local var_25_2 = var_0_45(arg_25_0, var_25_1, arg_25_4, var_25_0)

	var_0_46(arg_25_0, var_25_1, arg_25_2, arg_25_4, var_25_2)
end

function var_0_5.draw(arg_26_0, arg_26_1, arg_26_2)
	local var_26_0 = var_0_2.fonts
	local var_26_1 = var_0_40

	var_0_40 = nil

	local var_26_2
	local var_26_3
	local var_26_4
	local var_26_5
	local var_26_6

	if var_26_1 and var_26_1.case == arg_26_2 then
		var_26_2, var_26_3, var_26_4, var_26_5, var_26_6 = var_26_1.r, var_26_1.w, var_26_1.pctW, var_26_1.chipW, var_26_1.h
	else
		var_26_2, var_26_3, var_26_4, var_26_5 = var_0_38(arg_26_2)
		var_26_6 = var_0_39(var_26_2)
	end

	if #var_26_2 == 0 then
		return 0
	end

	arg_26_0, arg_26_1 = math.floor(arg_26_0), math.floor(arg_26_1)

	var_0_41(arg_26_0, arg_26_1, var_26_3, var_26_6)

	local var_26_7 = arg_26_0 + var_0_10

	require("floatingtext").draw(var_0_4("mods.title"), var_26_0.small, var_26_7, arg_26_1 + var_0_11 + var_26_0.small:getHeight() / 2, var_0_0.INK, 0.72, 0)

	local var_26_8 = arg_26_1 + var_0_11 + var_0_12

	for iter_26_0, iter_26_1 in ipairs(var_26_2) do
		if iter_26_1.header then
			var_0_42(iter_26_1.header, var_26_7, var_26_8)

			var_26_8 = var_26_8 + var_0_13
		else
			var_0_47(iter_26_1, var_26_7, var_26_8, var_26_4, var_26_5)

			var_26_8 = var_26_8 + var_0_14
		end
	end

	love.graphics.setColor(1, 1, 1, 1)

	return var_26_6
end

return var_0_5
