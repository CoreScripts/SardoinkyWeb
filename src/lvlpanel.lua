local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("sketch")
local var_0_3 = require("state")
local var_0_4 = require("cases")
local var_0_5 = require("particles")
local var_0_6 = require("i18n").t
local var_0_7 = {}
local var_0_8 = 0
local var_0_9
local var_0_10 = 0
local var_0_11 = 1
local var_0_12 = {}
local var_0_13
local var_0_14
local var_0_15 = 0.42
local var_0_16 = 46
local var_0_17 = {
	1,
	0.5,
	0.2
}
local var_0_18 = 0.5
local var_0_19 = 0.7
local var_0_20 = -math.huge
local var_0_21 = true
local var_0_22
local var_0_23 = 1.25
local var_0_24 = {}
local var_0_25 = 260
local var_0_26 = 3.2
local var_0_27 = 28
local var_0_28 = {
	{
		0.98,
		0.78,
		0.3
	},
	{
		0.18,
		0.62,
		0.6
	},
	{
		0.95,
		0.91,
		0.8
	},
	{
		0.3,
		0.45,
		0.76
	},
	{
		0.86,
		0.26,
		0.23
	}
}
local var_0_29 = 1
local var_0_30 = 0.25
local var_0_31 = 0.35
local var_0_32 = 1.6
local var_0_33 = {
	0.1,
	0.08,
	0.04
}
local var_0_34 = {}
local var_0_35 = 12
local var_0_36 = 12
local var_0_37 = 12
local var_0_38 = {
	1,
	1,
	1
}
local var_0_39 = 16
local var_0_40 = 90
local var_0_41 = 56
local var_0_42 = var_0_0.GOLD
local var_0_43 = 5
local var_0_44 = 1000000
local var_0_45 = 3
local var_0_46 = 22
local var_0_47 = 60

function var_0_7.configure(arg_1_0, arg_1_1)
	var_0_13, var_0_14 = arg_1_0, arg_1_1
end

local function var_0_48()
	local var_2_0, var_2_1, var_2_2, var_2_3 = var_0_14()

	return var_2_0 + var_2_2 / 2, var_2_1 + var_2_3 / 2 + 4
end

function var_0_7.reset()
	var_0_8, var_0_9, var_0_10, var_0_11 = 0, nil, 0, 1
	var_0_20, var_0_21, var_0_22, var_0_24 = -math.huge, true, nil, {}
end

local function var_0_49()
	local var_4_0, var_4_1, var_4_2, var_4_3 = var_0_13()

	return var_4_0 + var_0_35, var_4_1 + var_4_3 / 2, var_0_1.fonts.small:getWidth(var_0_6("panel.lvl", var_0_3.level()))
end

local function var_0_50(arg_5_0, arg_5_1, arg_5_2, arg_5_3)
	local var_5_0 = var_0_0.rand(1.1, 1.8)

	var_0_24[#var_0_24 + 1] = {
		x = arg_5_0,
		y = arg_5_1,
		vx = math.cos(arg_5_2) * arg_5_3,
		vy = math.sin(arg_5_2) * arg_5_3,
		life = var_5_0,
		maxLife = var_5_0,
		w = var_0_0.rand(4, 7),
		rot = var_0_0.rand(0, math.pi * 2),
		spin = var_0_0.rand(-7, 7),
		flip = var_0_0.rand(0, math.pi * 2),
		flipRate = var_0_0.rand(5, 11),
		sway = var_0_0.rand(0, math.pi * 2),
		col = var_0_28[love.math.random(#var_0_28)]
	}
end

local function var_0_51()
	var_0_21, var_0_9 = true, 0

	var_0_1.playVoice(var_0_1.sounds.levelUp, var_0_23, 0.7)

	local var_6_0, var_6_1, var_6_2, var_6_3 = var_0_7.barRect()

	for iter_6_0 = 1, 22 do
		var_0_50(var_6_0 + var_0_0.rand(0, var_6_2), var_6_1 + var_0_0.rand(0, var_6_3), var_0_0.rand(-math.pi * 0.95, -math.pi * 0.05), var_0_0.rand(80, 240))
	end

	local var_6_4, var_6_5, var_6_6 = var_0_49()

	for iter_6_1 = 1, 14 do
		var_0_50(var_6_4 + var_6_6 / 2, var_6_5, iter_6_1 / 14 * math.pi * 2 + var_0_0.rand(-0.3, 0.3), var_0_0.rand(120, 260))
	end
end

function var_0_7.levelUp(arg_7_0)
	if not var_0_13 or not var_0_21 then
		return
	end

	var_0_20, var_0_21, var_0_22 = love.timer.getTime(), false, arg_7_0 - 1
end

function var_0_7.pending()
	return var_0_8
end

local function var_0_52()
	return var_0_21 and var_0_3.level() or var_0_22
end

local function var_0_53()
	local var_10_0, var_10_1, var_10_2, var_10_3 = var_0_3.repProgress(var_0_4.list)

	if var_10_3 then
		return var_0_6("panel.max"), 1, true
	end

	if not var_0_21 then
		var_10_0 = var_0_22 > 0 and var_0_3.levelThreshold(var_0_22) or 0
		var_10_1 = var_0_3.levelThreshold(var_0_22 + 1)
	end

	local var_10_4 = math.max(1, var_10_1 - var_10_0)
	local var_10_5 = var_0_21 and math.max(0, math.min(var_10_4, var_0_7.shownLifetime() - var_10_0)) or var_10_4

	return var_0_0.money(math.floor(var_10_5 + 0.5)) .. " / " .. var_0_0.money(var_10_4), var_10_5 / var_10_4, false, var_10_4
end

local var_0_54
local var_0_55
local var_0_56

local function var_0_57(arg_11_0)
	local var_11_0 = var_0_1.fonts.tiny

	if arg_11_0 == var_0_54 and var_11_0 == var_0_55 then
		return var_0_56
	end

	local var_11_1 = "0"
	local var_11_2 = 0

	for iter_11_0 in ("0123456789"):gmatch(".") do
		if var_11_2 < var_11_0:getWidth(iter_11_0) then
			var_11_1, var_11_2 = iter_11_0, var_11_0:getWidth(iter_11_0)
		end
	end

	local var_11_3 = var_11_1:rep(math.min(3, #tostring(arg_11_0)))

	for iter_11_1 = 1, math.huge do
		local var_11_4 = tonumber("1e" .. 3 * iter_11_1)

		if arg_11_0 < var_11_4 or var_11_4 == math.huge then
			break
		end

		local var_11_5 = var_11_1:rep(3) .. "." .. var_11_1 .. select(2, var_0_0.moneyParts(var_11_4))

		if var_11_0:getWidth(var_11_5) > var_11_0:getWidth(var_11_3) then
			var_11_3 = var_11_5
		end
	end

	var_0_54, var_0_55 = arg_11_0, var_11_0
	var_0_56 = var_11_0:getWidth(var_11_3 .. " / " .. var_0_0.money(arg_11_0))

	return var_0_56
end

local function var_0_58(arg_12_0, arg_12_1, arg_12_2, arg_12_3)
	local var_12_0 = var_0_1.fonts
	local var_12_1 = var_12_0.small:getWidth(var_0_6("panel.lvl", var_0_52()))
	local var_12_2, var_12_3, var_12_4, var_12_5 = var_0_53()
	local var_12_6 = var_12_4 and var_12_0.tiny:getWidth(var_12_2) or var_0_57(var_12_5)
	local var_12_7 = arg_12_0 + var_0_35 + var_12_1 + var_0_36
	local var_12_8 = arg_12_0 + arg_12_2 - var_0_35 - var_12_6 - var_0_36

	return var_12_7, arg_12_1 + (arg_12_3 - var_0_37) / 2, math.max(24, var_12_8 - var_12_7), var_0_37
end

function var_0_7.barRect()
	return var_0_58(var_0_13())
end

function var_0_7.shownLifetime()
	return (var_0_3.lifetimeEarned or 0) - var_0_8
end

local function var_0_59()
	local var_15_0 = math.max(1, var_0_11)
	local var_15_1 = math.min(var_15_0, var_0_10 + 1)

	var_0_10 = var_15_1

	var_0_1.playVoice(var_0_1.sounds.dragClick, var_0_0.lerp(0.85, 1.9, var_15_0 > 1 and (var_15_1 - 1) / (var_15_0 - 1) or 0), 0.45)
end

local function var_0_60(arg_16_0)
	var_0_59()

	local var_16_0 = var_0_8 - (arg_16_0.xp or 0)

	var_0_8 = var_16_0 < 0.5 and 0 or var_16_0
end

local function var_0_61(arg_17_0, arg_17_1)
	local var_17_0 = (math.log(math.max(var_0_43, arg_17_0)) - math.log(var_0_43)) / (math.log(var_0_44) - math.log(var_0_43))
	local var_17_1 = var_0_0.clamp(math.floor(var_0_45 + (var_0_46 - var_0_45) * var_17_0 + 0.5), var_0_45, var_0_46)

	if arg_17_1 and arg_17_1 > 1 then
		var_17_1 = math.min(var_0_47, math.floor(var_17_1 * arg_17_1 + 0.5))
	end

	return var_17_1
end

local function var_0_62(arg_18_0, arg_18_1, arg_18_2, arg_18_3, arg_18_4)
	local var_18_0 = var_0_0.rand(0, math.pi * 2)
	local var_18_1 = var_0_0.rand(5, 14)

	var_0_5.spawn({
		life = 1,
		type = "lvlxp",
		decay = 0.013,
		x = arg_18_0 + var_0_0.rand(-12, 12),
		y = arg_18_1 + var_0_0.rand(-12, 12),
		vx = math.cos(var_18_0) * var_18_1,
		vy = math.sin(var_18_0) * var_18_1,
		tx = arg_18_2,
		ty = arg_18_3,
		accel = var_0_0.rand(0.075, 0.175),
		r = var_0_0.rand(1.9, 3.9),
		color = var_0_42,
		xp = arg_18_4,
		onLand = var_0_60
	})
end

function var_0_7.burst(arg_19_0, arg_19_1, arg_19_2, arg_19_3)
	arg_19_2 = math.max(0, arg_19_2 or 0)

	if arg_19_2 <= 0 then
		return
	end

	local var_19_0, var_19_1 = var_0_48()
	local var_19_2 = var_0_61(arg_19_2, arg_19_3)

	var_0_8 = var_0_8 + arg_19_2

	local var_19_3 = arg_19_2 / var_19_2

	var_0_10, var_0_11 = 0, var_19_2

	for iter_19_0 = 1, var_19_2 do
		var_0_62(arg_19_0, arg_19_1, var_19_0, var_19_1, var_19_3)
	end
end

local function var_0_63()
	local var_20_0, var_20_1, var_20_2, var_20_3 = var_0_3.repProgress(var_0_4.list)

	if var_20_3 then
		return 1
	end

	local var_20_4 = math.max(1, var_20_1 - var_20_0)

	return math.max(0, math.min(var_20_4, var_0_7.shownLifetime() - var_20_0)) / var_20_4
end

local function var_0_64(arg_21_0)
	local var_21_0 = math.exp(-var_0_26 * arg_21_0)

	for iter_21_0 = #var_0_24, 1, -1 do
		local var_21_1 = var_0_24[iter_21_0]

		var_21_1.life = var_21_1.life - arg_21_0

		if var_21_1.life <= 0 then
			table.remove(var_0_24, iter_21_0)
		else
			var_21_1.vx, var_21_1.vy = var_21_1.vx * var_21_0, var_21_1.vy * var_21_0 + var_0_25 * arg_21_0
			var_21_1.sway = var_21_1.sway + 4 * arg_21_0
			var_21_1.x = var_21_1.x + (var_21_1.vx + math.cos(var_21_1.sway) * var_0_27) * arg_21_0
			var_21_1.y = var_21_1.y + var_21_1.vy * arg_21_0
			var_21_1.rot = var_21_1.rot + var_21_1.spin * arg_21_0
			var_21_1.flip = var_21_1.flip + var_21_1.flipRate * arg_21_0
		end
	end
end

function var_0_7.tick(arg_22_0)
	local var_22_0 = var_0_5.count("lvlxp")

	if var_0_8 > 0 and var_22_0 == 0 then
		var_0_8 = 0
	end

	if not var_0_21 and love.timer.getTime() - var_0_20 >= var_0_15 then
		var_0_51()
	end

	local var_22_1 = var_0_21 and var_0_63() or 1

	var_0_9 = var_0_0.approach(var_0_9 or var_22_1, var_22_1, 6, arg_22_0)

	var_0_64(arg_22_0)

	if var_22_0 > 0 then
		var_0_5.retarget("lvlxp", var_0_48())
	end
end

local function var_0_65(arg_23_0, arg_23_1, arg_23_2, arg_23_3, arg_23_4)
	var_0_0.setColor(arg_23_4, 0.95)
	love.graphics.rectangle("fill", arg_23_0, arg_23_1, arg_23_2, arg_23_3)

	local var_23_0 = math.max(0, arg_23_1 + 6)

	require("patternfill").draw(var_0_1.images.cashPattern, var_0_12, "lvlPatQuad", arg_23_0 + 6, var_23_0, arg_23_2 - 12, arg_23_1 + arg_23_3 - 6 - var_23_0, 0.4)
	math.randomseed(813)
	var_0_0.setColor(require("deco").edgeColor(), 1)
	love.graphics.setLineWidth(2)
	var_0_2.sketchRect(arg_23_0, arg_23_1, arg_23_2, arg_23_3, 0.5, 2)
	love.graphics.setLineWidth(1.6)
end

local function var_0_66(arg_24_0, arg_24_1, arg_24_2, arg_24_3)
	local var_24_0 = var_0_1.images.newFish

	if not var_24_0 or arg_24_3 < 0 or arg_24_3 > var_0_29 then
		return 0
	end

	local var_24_1 = var_0_0.easeOutBack(arg_24_3 / var_0_30, 2.2)
	local var_24_2 = var_0_0.smoothstep((var_0_29 - arg_24_3) / var_0_31)
	local var_24_3, var_24_4 = var_24_0:getDimensions()
	local var_24_5 = arg_24_2 * var_0_32 / math.max(var_24_3, var_24_4) * var_24_1 * var_24_2

	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_24_0, arg_24_0, arg_24_1, arg_24_3 * 1.4 - 0.5, var_24_5, var_24_5, var_24_3 / 2, var_24_4 / 2)

	return var_24_1 * var_24_2
end

local function var_0_67(arg_25_0, arg_25_1, arg_25_2, arg_25_3)
	local var_25_0 = var_0_1.fonts.small
	local var_25_1 = arg_25_1 + arg_25_2 / 2
	local var_25_2 = var_0_6("panel.lvl", var_0_52())
	local var_25_3 = var_25_0:getWidth(var_25_2)
	local var_25_4 = arg_25_0 + var_0_35 + var_25_3 / 2
	local var_25_5 = var_0_0.clamp(var_0_66(var_25_4, var_25_1, var_25_3, arg_25_3), 0, 1)
	local var_25_6 = arg_25_3 >= 0 and arg_25_3 < var_0_19
	local var_25_7 = var_25_6 and var_0_0.GOLD or var_0_38

	if var_25_5 > 0 then
		for iter_25_0 = 1, 3 do
			var_0_34[iter_25_0] = var_0_0.lerp(var_25_7[iter_25_0], var_0_33[iter_25_0], var_25_5)
		end

		var_25_7 = var_0_34
	end

	if var_25_6 then
		local var_25_8 = 1 + 0.35 * math.exp(-arg_25_3 * 7) * math.cos(arg_25_3 * 22)

		love.graphics.push()
		love.graphics.translate(var_25_4, var_25_1)
		love.graphics.scale(var_25_8, var_25_8)
		love.graphics.translate(-var_25_4, -var_25_1)
	end

	require("floatingtext").draw(var_25_2, var_25_0, arg_25_0 + var_0_35, var_25_1, var_25_7, 1, 0.4)

	if var_25_6 then
		love.graphics.pop()
	end
end

local function var_0_68(arg_26_0, arg_26_1, arg_26_2, arg_26_3, arg_26_4)
	local var_26_0 = var_0_0.lerp(arg_26_0 - var_0_16, arg_26_0 + arg_26_2 + var_0_16, arg_26_4 * arg_26_4)

	love.graphics.setColor(1, 1, 1, 0.45)

	for iter_26_0, iter_26_1 in ipairs(var_0_17) do
		local var_26_1 = var_0_16 * iter_26_1 / 2
		local var_26_2 = math.max(arg_26_0, var_26_0 - var_26_1)
		local var_26_3 = math.min(arg_26_0 + arg_26_2, var_26_0 + var_26_1)

		if var_26_2 < var_26_3 then
			love.graphics.rectangle("fill", var_26_2, arg_26_1, var_26_3 - var_26_2, arg_26_3)
		end
	end
end

local function var_0_69(arg_27_0, arg_27_1, arg_27_2, arg_27_3, arg_27_4, arg_27_5, arg_27_6, arg_27_7)
	var_0_0.setColor(arg_27_4)
	love.graphics.rectangle("fill", arg_27_0, arg_27_1, arg_27_2, arg_27_3)
	math.randomseed(541)
	love.graphics.setColor(1, 1, 1, 1)
	var_0_2.sketchRect(arg_27_0, arg_27_1, arg_27_2, arg_27_3, 0.3, 2)

	if arg_27_7 < 0 then
		var_0_0.rainbowBar(arg_27_0, arg_27_1, arg_27_2, arg_27_3, 0.95)
		var_0_68(arg_27_0, arg_27_1, arg_27_2, arg_27_3, 1 + arg_27_7 / var_0_15)
	elseif arg_27_6 then
		var_0_0.setColor(var_0_0.GOOD)
		love.graphics.rectangle("fill", arg_27_0, arg_27_1, arg_27_2, arg_27_3)
	else
		local var_27_0 = var_0_9 or arg_27_5

		if var_27_0 > 0 then
			love.graphics.setColor(1, 1, 1, 1)
			love.graphics.rectangle("fill", arg_27_0, arg_27_1, math.max(arg_27_2 * var_27_0, arg_27_3), arg_27_3)
		end
	end
end

local function var_0_70()
	for iter_28_0, iter_28_1 in ipairs(var_0_24) do
		local var_28_0 = math.cos(iter_28_1.flip)
		local var_28_1 = var_28_0 < 0 and 0.7 or 1

		love.graphics.setColor(iter_28_1.col[1] * var_28_1, iter_28_1.col[2] * var_28_1, iter_28_1.col[3] * var_28_1, math.min(1, iter_28_1.life / iter_28_1.maxLife * 3))
		love.graphics.push()
		love.graphics.translate(iter_28_1.x, iter_28_1.y)
		love.graphics.rotate(iter_28_1.rot)
		love.graphics.scale(var_28_0, 1)
		love.graphics.rectangle("fill", -iter_28_1.w / 2, -iter_28_1.w * 0.8, iter_28_1.w, iter_28_1.w * 1.6)
		love.graphics.pop()
	end
end

local function var_0_71(arg_29_0)
	if arg_29_0 < 0 or arg_29_0 > var_0_19 then
		return 0
	end

	return 3 * math.exp(-arg_29_0 * 9) * math.sin(arg_29_0 * 28)
end

local function var_0_72(arg_30_0, arg_30_1, arg_30_2, arg_30_3, arg_30_4)
	local var_30_0 = var_0_1.fonts
	local var_30_1, var_30_2, var_30_3 = var_0_53()
	local var_30_4 = arg_30_0 - var_0_39
	local var_30_5 = arg_30_1 - var_0_40
	local var_30_6 = arg_30_2 + var_0_39 + var_0_41
	local var_30_7 = arg_30_3 + var_0_40
	local var_30_8 = require("deco").tableColor()
	local var_30_9 = love.timer.getTime() - var_0_20 - var_0_15
	local var_30_10 = arg_30_4 and var_0_71(var_30_9) or 0

	if var_30_10 ~= 0 then
		love.graphics.push()
		love.graphics.translate(0, var_30_10)
	end

	if arg_30_4 then
		var_0_65(var_30_4, var_30_5, var_30_6, var_30_7, var_30_8)
	end

	if var_30_9 >= 0 and var_30_9 < var_0_18 then
		var_0_0.setColor(var_0_38, 0.55 * (1 - var_30_9 / var_0_18)^2)
		love.graphics.rectangle("fill", var_30_4, var_30_5, var_30_6, var_30_7)
	end

	var_0_67(arg_30_0, arg_30_1, arg_30_3, var_30_9)
	love.graphics.setFont(var_30_0.tiny)
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.printf(var_30_1, arg_30_0, arg_30_1 + (arg_30_3 - var_30_0.tiny:getHeight()) / 2, arg_30_2 - var_0_35, "right")

	local var_30_11, var_30_12, var_30_13, var_30_14 = var_0_58(arg_30_0, arg_30_1, arg_30_2, arg_30_3)

	var_0_69(var_30_11, var_30_12, var_30_13, var_30_14, var_30_8, var_30_2, var_30_3, var_30_9)

	if var_30_10 ~= 0 then
		love.graphics.pop()
	end

	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_7.draw()
	local var_31_0, var_31_1, var_31_2, var_31_3 = var_0_13()

	var_0_72(var_31_0, var_31_1, var_31_2, var_31_3, true)
end

function var_0_7.drawOverlay()
	if not var_0_13 then
		return
	end

	var_0_70()
	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_7.drawContent(arg_33_0, arg_33_1, arg_33_2, arg_33_3)
	var_0_72(arg_33_0, arg_33_1, arg_33_2, arg_33_3, false)
end

return var_0_7
