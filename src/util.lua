local var_0_0 = {
	INK = {
		0.97,
		0.94,
		0.8
	},
	DARK_BG = {
		0.08,
		0.13,
		0.19
	},
	INK_FILL = {
		0.12,
		0.18,
		0.26
	},
	GOOD = {
		0.48,
		0.86,
		0.66
	},
	BAD = {
		0.92,
		0.5,
		0.42
	},
	GOLD = {
		1,
		0.86,
		0.4
	},
	ROYALE = {
		0.46,
		0.12,
		0.16
	},
	MUTED = {
		0.5,
		0.52,
		0.55
	},
	STEEL = {
		0.58,
		0.74,
		0.92
	},
	COUNT = {
		0.48,
		0.8,
		1
	},
	LUCK = {
		0.45,
		0.9,
		0.34
	},
	VOUCHER = {
		1,
		0.56,
		0.74
	}
}

function var_0_0.setInk(arg_1_0)
	love.graphics.setColor(var_0_0.INK[1], var_0_0.INK[2], var_0_0.INK[3], arg_1_0 or 1)
end

local var_0_1 = setmetatable({}, {
	__mode = "k"
})

function var_0_0.luckText(arg_2_0, arg_2_1)
	local var_2_0 = var_0_1[arg_2_1]

	if not var_2_0 then
		var_2_0 = {}
		var_0_1[arg_2_1] = var_2_0
	end

	local var_2_1 = var_2_0[arg_2_0]

	if var_2_1 then
		return var_2_1[1], var_2_1[2]
	end

	local var_2_2 = {
		var_0_0.LUCK[1],
		var_0_0.LUCK[2],
		var_0_0.LUCK[3],
		arg_2_1[4] or 1
	}
	local var_2_3 = {}
	local var_2_4 = {}
	local var_2_5 = 1

	while var_2_5 <= #arg_2_0 do
		local var_2_6, var_2_7, var_2_8 = arg_2_0:find("{luck:(.-)}", var_2_5)

		if not var_2_6 then
			break
		end

		if var_2_5 < var_2_6 then
			var_2_3[#var_2_3 + 1], var_2_3[#var_2_3 + 2] = arg_2_1, arg_2_0:sub(var_2_5, var_2_6 - 1)
			var_2_4[#var_2_4 + 1] = arg_2_0:sub(var_2_5, var_2_6 - 1)
		end

		var_2_3[#var_2_3 + 1], var_2_3[#var_2_3 + 2] = var_2_2, var_2_8
		var_2_4[#var_2_4 + 1] = var_2_8
		var_2_5 = var_2_7 + 1
	end

	if var_2_5 <= #arg_2_0 or #var_2_3 == 0 then
		var_2_3[#var_2_3 + 1], var_2_3[#var_2_3 + 2] = arg_2_1, arg_2_0:sub(var_2_5)
		var_2_4[#var_2_4 + 1] = arg_2_0:sub(var_2_5)
	end

	local var_2_9 = table.concat(var_2_4)

	var_2_0[arg_2_0] = {
		var_2_3,
		var_2_9
	}

	return var_2_3, var_2_9
end

function var_0_0.setColor(arg_3_0, arg_3_1)
	love.graphics.setColor(arg_3_0[1], arg_3_0[2], arg_3_0[3], arg_3_1 or 1)
end

function var_0_0.clamp(arg_4_0, arg_4_1, arg_4_2)
	return math.max(arg_4_1, math.min(arg_4_2, arg_4_0))
end

function var_0_0.lerp(arg_5_0, arg_5_1, arg_5_2)
	return arg_5_0 + (arg_5_1 - arg_5_0) * arg_5_2
end

function var_0_0.finite(arg_6_0, arg_6_1)
	local var_6_0 = tonumber(arg_6_0)

	if var_6_0 == nil or var_6_0 ~= var_6_0 or var_6_0 == math.huge or var_6_0 == -math.huge then
		return arg_6_1
	end

	return var_6_0
end

function var_0_0.approach(arg_7_0, arg_7_1, arg_7_2, arg_7_3)
	return arg_7_0 + (arg_7_1 - arg_7_0) * (1 - math.exp(-(arg_7_3 or 0) * arg_7_2))
end

function var_0_0.spring(arg_8_0, arg_8_1, arg_8_2, arg_8_3, arg_8_4, arg_8_5)
	arg_8_1 = arg_8_1 - (arg_8_3 * (arg_8_0 - arg_8_2) + arg_8_4 * arg_8_1) * arg_8_5

	return arg_8_0 + arg_8_1 * arg_8_5, arg_8_1
end

function var_0_0.hsl(arg_9_0, arg_9_1, arg_9_2)
	local var_9_0 = (1 - math.abs(2 * arg_9_2 - 1)) * arg_9_1
	local var_9_1 = arg_9_0 % 1 * 6
	local var_9_2 = var_9_0 * (1 - math.abs(var_9_1 % 2 - 1))
	local var_9_3
	local var_9_4
	local var_9_5

	if var_9_1 < 1 then
		var_9_3, var_9_4, var_9_5 = var_9_0, var_9_2, 0
	elseif var_9_1 < 2 then
		var_9_3, var_9_4, var_9_5 = var_9_2, var_9_0, 0
	elseif var_9_1 < 3 then
		var_9_3, var_9_4, var_9_5 = 0, var_9_0, var_9_2
	elseif var_9_1 < 4 then
		var_9_3, var_9_4, var_9_5 = 0, var_9_2, var_9_0
	elseif var_9_1 < 5 then
		var_9_3, var_9_4, var_9_5 = var_9_2, 0, var_9_0
	else
		var_9_3, var_9_4, var_9_5 = var_9_0, 0, var_9_2
	end

	local var_9_6 = arg_9_2 - var_9_0 / 2

	return var_9_3 + var_9_6, var_9_4 + var_9_6, var_9_5 + var_9_6
end

function var_0_0.rainbow(arg_10_0)
	return var_0_0.hsl(arg_10_0, 0.62, 0.68)
end

function var_0_0.rainbowVivid(arg_11_0)
	return var_0_0.hsl(arg_11_0, 0.75, 0.62)
end

function var_0_0.rainbowBar(arg_12_0, arg_12_1, arg_12_2, arg_12_3, arg_12_4)
	local var_12_0 = love.timer.getTime()

	for iter_12_0 = 0, arg_12_2 - 1, 3 do
		local var_12_1, var_12_2, var_12_3 = var_0_0.rainbow((iter_12_0 / arg_12_2 - var_12_0 * 0.35) % 1)

		love.graphics.setColor(var_12_1, var_12_2, var_12_3, arg_12_4)
		love.graphics.rectangle("fill", arg_12_0 + iter_12_0, arg_12_1, math.min(3, arg_12_2 - iter_12_0), arg_12_3)
	end
end

function var_0_0.rainbowText(arg_13_0, arg_13_1, arg_13_2, arg_13_3)
	local var_13_0 = 2
	local var_13_1 = 0.5
	local var_13_2 = love.timer.getTime()
	local var_13_3 = var_13_2 % var_13_0
	local var_13_4 = var_13_3 < var_13_1 and 1 - var_13_3 / var_13_1 or 0
	local var_13_5 = arg_13_1:getWidth(arg_13_0)
	local var_13_6 = arg_13_1:getHeight()

	love.graphics.push()
	love.graphics.translate(arg_13_2 + var_13_5 / 2, arg_13_3 + var_13_6 / 2)
	love.graphics.rotate(math.sin(var_13_3 * 38) * 0.1 * var_13_4 * var_13_4)

	local var_13_7 = 1 + 0.18 * var_13_4 * var_13_4 * var_13_4

	love.graphics.scale(var_13_7, var_13_7)
	love.graphics.setFont(arg_13_1)

	local var_13_8 = -var_13_5 / 2

	for iter_13_0 = 1, #arg_13_0 do
		local var_13_9 = arg_13_0:sub(iter_13_0, iter_13_0)

		love.graphics.setColor(var_0_0.rainbow((var_13_2 * 0.35 + iter_13_0 * 0.12) % 1))
		love.graphics.print(var_13_9, var_13_8, -var_13_6 / 2 + math.sin(var_13_2 * 4 - iter_13_0 * 0.9) * 1.5)

		var_13_8 = var_13_8 + arg_13_1:getWidth(var_13_9)
	end

	love.graphics.pop()
end

function var_0_0.hash01(arg_14_0, arg_14_1)
	local var_14_0 = math.sin(arg_14_0 * 12.9898 + (arg_14_1 or 0) * 78.233) * 43758.5453

	return var_14_0 - math.floor(var_14_0)
end

function var_0_0.hash01str(arg_15_0, arg_15_1)
	local var_15_0 = arg_15_1 or 0

	for iter_15_0 = 1, #arg_15_0 do
		var_15_0 = (var_15_0 * 31 + arg_15_0:byte(iter_15_0)) % 1000000
	end

	return var_0_0.hash01(var_15_0)
end

var_0_0.TEXT_LUMA_MIN = 0.45

function var_0_0.readable(arg_16_0, arg_16_1)
	arg_16_1 = arg_16_1 or var_0_0.TEXT_LUMA_MIN

	local var_16_0 = 0.299 * arg_16_0[1] + 0.587 * arg_16_0[2] + 0.114 * arg_16_0[3]

	if arg_16_1 <= var_16_0 then
		return arg_16_0
	end

	local var_16_1 = (arg_16_1 - var_16_0) / (1 - var_16_0)

	return {
		var_0_0.lerp(arg_16_0[1], 1, var_16_1),
		var_0_0.lerp(arg_16_0[2], 1, var_16_1),
		var_0_0.lerp(arg_16_0[3], 1, var_16_1)
	}
end

function var_0_0.sparkle(arg_17_0, arg_17_1, arg_17_2, arg_17_3, arg_17_4)
	love.graphics.setBlendMode("add")

	if arg_17_4 then
		love.graphics.setColor(arg_17_4[1], arg_17_4[2], arg_17_4[3], arg_17_3)
	else
		love.graphics.setColor(1, 1, 1, arg_17_3)
	end

	local var_17_0 = arg_17_2 * 0.26

	love.graphics.polygon("fill", arg_17_0, arg_17_1 - arg_17_2, arg_17_0 + var_17_0, arg_17_1, arg_17_0, arg_17_1 + arg_17_2, arg_17_0 - var_17_0, arg_17_1)
	love.graphics.polygon("fill", arg_17_0 - arg_17_2, arg_17_1, arg_17_0, arg_17_1 - var_17_0, arg_17_0 + arg_17_2, arg_17_1, arg_17_0, arg_17_1 + var_17_0)
	love.graphics.setBlendMode("alpha")
	love.graphics.setColor(1, 1, 1, 1)
end

function var_0_0.rand(arg_18_0, arg_18_1)
	return arg_18_0 + love.math.random() * (arg_18_1 - arg_18_0)
end

local var_0_2 = 4e-15

local function var_0_3(arg_19_0, arg_19_1, arg_19_2)
	local var_19_0 = math.floor(arg_19_0 * 10 / arg_19_1 * (1 + var_0_2))

	return string.format("%.1f", var_19_0 / 10):gsub("%.0$", "") .. arg_19_2
end

local function var_0_4(arg_20_0)
	local var_20_0 = {}

	for iter_20_0, iter_20_1 in ipairs(arg_20_0) do
		var_20_0[iter_20_0] = {
			tonumber("1e" .. 3 * iter_20_0),
			iter_20_1
		}
	end

	return var_20_0
end

local var_0_5
local var_0_6 = {
	"k",
	"M",
	"B",
	"T",
	"Qa",
	"Qi",
	"Sx",
	"Sp",
	"Oc",
	"No"
}
local var_0_7 = {
	"U",
	"D",
	"T",
	"Qa",
	"Qi",
	"Sx",
	"Sp",
	"Oc",
	"No"
}
local var_0_8 = {
	{
		"Dc",
		"d"
	},
	{
		"Vg",
		"vg"
	},
	{
		"Tg",
		"tg"
	},
	{
		"Qag",
		"qag"
	},
	{
		"Qig",
		"qig"
	},
	{
		"Sxg",
		"sxg"
	},
	{
		"Spg",
		"spg"
	},
	{
		"Ocg",
		"ocg"
	},
	{
		"Nog",
		"nog"
	}
}

for iter_0_0, iter_0_1 in ipairs(var_0_8) do
	var_0_6[#var_0_6 + 1] = iter_0_1[1]

	for iter_0_2, iter_0_3 in ipairs(var_0_7) do
		var_0_6[#var_0_6 + 1] = iter_0_3 .. iter_0_1[2]
	end
end

var_0_6[#var_0_6 + 1] = "Ce"

local var_0_9 = var_0_4(var_0_6)
local var_0_10 = {
	k = {
		0.72,
		0.92,
		0.55
	},
	M = {
		0.45,
		0.8,
		1
	},
	B = {
		0.78,
		0.58,
		1
	},
	T = {
		1,
		0.62,
		0.3
	},
	Qa = {
		1,
		0.48,
		0.58
	},
	Qi = {
		0.35,
		0.95,
		0.82
	},
	Sx = {
		1,
		0.92,
		0.35
	},
	Sp = {
		0.98,
		0.52,
		0.96
	},
	Oc = {
		0.58,
		0.66,
		1
	},
	No = {
		1,
		0.36,
		0.32
	},
	Dc = {
		0.42,
		1,
		0.52
	}
}

for iter_0_4, iter_0_5 in ipairs(var_0_9) do
	iter_0_5[3] = var_0_10[iter_0_5[2]] or {
		var_0_0.rainbowVivid(iter_0_4 * 0.618034)
	}
end

local function var_0_11(arg_21_0, arg_21_1)
	local var_21_0 = 0

	while var_21_0 < #arg_21_0 and arg_21_1 * (1 + var_0_2) >= arg_21_0[var_21_0 + 1][1] do
		var_21_0 = var_21_0 + 1
	end

	local var_21_1 = arg_21_0[var_21_0]

	if var_21_1 and arg_21_1 < var_21_1[1] then
		arg_21_1 = var_21_1[1]
	end

	return var_21_1, arg_21_1
end

function var_0_0.moneyParts(arg_22_0)
	arg_22_0 = math.floor(arg_22_0 or 0)

	if arg_22_0 < 0 then
		local var_22_0, var_22_1, var_22_2 = var_0_0.moneyParts(-arg_22_0)

		return "-" .. var_22_0, var_22_1, var_22_2
	end

	if arg_22_0 < 1000 then
		return tostring(arg_22_0), "", nil
	end

	local var_22_3, var_22_4 = var_0_11(var_0_9, arg_22_0)

	if not var_22_3 then
		var_22_3, var_22_4 = var_0_9[1], arg_22_0
	end

	return var_0_3(var_22_4, var_22_3[1], ""), var_22_3[2], var_22_3[3]
end

function var_0_0.money(arg_23_0)
	local var_23_0, var_23_1 = var_0_0.moneyParts(arg_23_0)

	return var_23_0 .. var_23_1
end

function var_0_0.roundValue(arg_24_0)
	if arg_24_0 < 0 then
		return -var_0_0.roundValue(-arg_24_0)
	end

	if not (arg_24_0 >= 100) or arg_24_0 == math.huge then
		return math.floor(arg_24_0 + 0.5)
	end

	local var_24_0 = math.floor(math.log10(arg_24_0)) - 1

	return tonumber(("%de%d"):format(math.floor(arg_24_0 / tonumber("1e" .. var_24_0) + 0.5), var_24_0))
end

function var_0_0.moneyText(arg_25_0, arg_25_1)
	local var_25_0, var_25_1, var_25_2 = var_0_0.moneyParts(arg_25_0)

	if var_25_2 then
		var_25_0 = var_25_0 .. " "
	end

	return {
		arg_25_1,
		var_25_0,
		var_25_2 or arg_25_1,
		var_25_1,
		arg_25_1,
		"¢"
	}, var_25_0 .. var_25_1 .. "¢"
end

local var_0_12 = var_0_4({
	"thousand",
	"million",
	"billion",
	"trillion",
	"quadrillion",
	"quintillion",
	"sextillion",
	"septillion",
	"octillion",
	"nonillion",
	"decillion",
	"undecillion",
	"duodecillion",
	"tredecillion",
	"quattuordecillion",
	"quindecillion",
	"sexdecillion",
	"septendecillion",
	"octodecillion",
	"novemdecillion",
	"vigintillion"
})

function var_0_0.moneyWords(arg_26_0)
	local var_26_0 = require("i18n").t

	arg_26_0 = tonumber(arg_26_0) or 0

	if arg_26_0 ~= arg_26_0 then
		return "0"
	end

	if arg_26_0 < 0 then
		return "-" .. var_0_0.moneyWords(-arg_26_0)
	end

	if arg_26_0 >= var_0_12[#var_0_12][1] * 1000 then
		return var_26_0("presence.words.over_max")
	end

	arg_26_0 = math.floor(arg_26_0)

	local var_26_1, var_26_2 = var_0_11(var_0_12, arg_26_0)

	if var_26_1 then
		return var_0_3(var_26_2, var_26_1[1], " " .. var_26_0("presence.words." .. var_26_1[2]))
	end

	return tostring(arg_26_0)
end

function var_0_0.duration(arg_27_0)
	arg_27_0 = math.max(0, math.floor(arg_27_0 or 0))

	local var_27_0 = math.floor(arg_27_0 / 3600)
	local var_27_1 = math.floor(arg_27_0 % 3600 / 60)
	local var_27_2 = arg_27_0 % 60

	if var_27_0 > 0 then
		return string.format("%dh %dm", var_27_0, var_27_1)
	end

	if var_27_1 > 0 then
		return string.format("%dm %ds", var_27_1, var_27_2)
	end

	return string.format("%ds", var_27_2)
end

function var_0_0.pointIn(arg_28_0, arg_28_1, arg_28_2, arg_28_3, arg_28_4, arg_28_5)
	return arg_28_2 <= arg_28_0 and arg_28_0 <= arg_28_2 + arg_28_4 and arg_28_3 <= arg_28_1 and arg_28_1 <= arg_28_3 + arg_28_5
end

function var_0_0.easeOutBack(arg_29_0, arg_29_1)
	arg_29_0 = var_0_0.clamp(arg_29_0, 0, 1)
	arg_29_1 = arg_29_1 or 1.70158

	local var_29_0 = arg_29_0 - 1

	return 1 + (arg_29_1 + 1) * var_29_0 * var_29_0 * var_29_0 + arg_29_1 * var_29_0 * var_29_0
end

function var_0_0.easeOutQuad(arg_30_0)
	arg_30_0 = var_0_0.clamp(arg_30_0, 0, 1)

	return 1 - (1 - arg_30_0) * (1 - arg_30_0)
end

function var_0_0.smoothstep(arg_31_0)
	arg_31_0 = var_0_0.clamp(arg_31_0, 0, 1)

	return arg_31_0 * arg_31_0 * (3 - 2 * arg_31_0)
end

function var_0_0.easeOutCubic(arg_32_0)
	arg_32_0 = var_0_0.clamp(arg_32_0, 0, 1)

	return 1 - (1 - arg_32_0)^3
end

function var_0_0.punch(arg_33_0, arg_33_1)
	if not arg_33_0 or arg_33_0 < 0 or arg_33_1 <= arg_33_0 then
		return 0
	end

	return math.exp(-arg_33_0 / arg_33_1 * 4) * math.sin(arg_33_0 / arg_33_1 * 11)
end

function var_0_0.utf8Prefix(arg_34_0, arg_34_1)
	local var_34_0 = require("utf8").offset(arg_34_0, math.max(0, arg_34_1) + 1)

	return var_34_0 and arg_34_0:sub(1, var_34_0 - 1) or arg_34_0
end

function var_0_0.fitText(arg_35_0, arg_35_1, arg_35_2)
	if arg_35_2 >= arg_35_0:getWidth(arg_35_1) then
		return arg_35_1
	end

	local var_35_0 = "…"
	local var_35_1 = require("utf8")

	while #arg_35_1 > 0 and arg_35_2 < arg_35_0:getWidth(arg_35_1 .. var_35_0) do
		local var_35_2 = var_35_1.offset(arg_35_1, -1)

		if not var_35_2 then
			return var_35_0
		end

		arg_35_1 = arg_35_1:sub(1, var_35_2 - 1)
	end

	return arg_35_1 .. var_35_0
end

function var_0_0.weightedPick(arg_36_0, arg_36_1)
	local var_36_0 = 0

	for iter_36_0, iter_36_1 in ipairs(arg_36_0) do
		var_36_0 = var_36_0 + math.max(iter_36_1.weight or 0, 0)
	end

	if var_36_0 <= 0 then
		return nil
	end

	local var_36_1 = (arg_36_1 or love.math.random()) * var_36_0

	for iter_36_2, iter_36_3 in ipairs(arg_36_0) do
		var_36_1 = var_36_1 - math.max(iter_36_3.weight or 0, 0)

		if var_36_1 <= 0 then
			return iter_36_3
		end
	end

	return arg_36_0[#arg_36_0]
end

function var_0_0.roundPercents(arg_37_0, arg_37_1)
	local var_37_0 = 0
	local var_37_1 = 0
	local var_37_2 = {}

	for iter_37_0, iter_37_1 in ipairs(arg_37_0) do
		local var_37_3 = iter_37_1[arg_37_1] * 100

		if var_37_3 > 0 and var_37_3 < 0.995 then
			iter_37_1.pctInt = 0
			var_37_1 = var_37_1 + var_37_3
			iter_37_1.pctText = var_37_3 < 0.01 and "<0.01" or ("%.2f"):format(var_37_3):gsub("0+$", "")
		else
			iter_37_1.pctInt = math.floor(var_37_3)
			var_37_0 = var_37_0 + iter_37_1.pctInt
			var_37_2[#var_37_2 + 1] = {
				row = iter_37_1,
				rem = var_37_3 - iter_37_1.pctInt
			}
		end
	end

	table.sort(var_37_2, function(arg_38_0, arg_38_1)
		return arg_38_0.rem > arg_38_1.rem
	end)

	for iter_37_2 = 1, math.min(#var_37_2, 100 - math.floor(var_37_1 + 0.5) - var_37_0) do
		var_37_2[iter_37_2].row.pctInt = var_37_2[iter_37_2].row.pctInt + 1
	end

	for iter_37_3, iter_37_4 in ipairs(var_37_2) do
		iter_37_4.row.pctText = tostring(iter_37_4.row.pctInt)
	end
end

function var_0_0.drawScrollbar(arg_39_0, arg_39_1, arg_39_2, arg_39_3, arg_39_4, arg_39_5, arg_39_6, arg_39_7)
	if arg_39_5 <= 0 then
		return
	end

	if arg_39_7 then
		love.graphics.setColor(0, 0, 0, 0.18)
	else
		var_0_0.setColor(var_0_0.INK_FILL)
	end

	love.graphics.rectangle("fill", arg_39_0, arg_39_1, 4, arg_39_2, 2, 2)

	local var_39_0 = math.max(arg_39_7 and 24 or 20, arg_39_2 * (arg_39_2 / arg_39_3))
	local var_39_1 = arg_39_1 + (arg_39_2 - var_39_0) * var_0_0.clamp(arg_39_4 / arg_39_5, 0, 1)

	if arg_39_7 then
		love.graphics.setColor(1, 1, 1, 0.22)
	else
		var_0_0.setInk(arg_39_6 or 0.5)
	end

	love.graphics.rectangle("fill", arg_39_0, var_39_1, 4, var_39_0, 2, 2)
	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_0
