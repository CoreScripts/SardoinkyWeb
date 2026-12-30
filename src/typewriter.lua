local var_0_0 = require("util")
local var_0_1 = require("utf8")
local var_0_2 = require("resources")
local var_0_3 = {}

var_0_3.__index = var_0_3

local var_0_4 = 38
local var_0_5 = 210
local var_0_6 = 0.22
local var_0_7 = 0.55
local var_0_8 = 0.35
local var_0_9 = {
	[":"] = 0.2,
	[","] = 0.15,
	["!"] = 0.32,
	["?"] = 0.32,
	["."] = 0.3
}
local var_0_10 = {
	big = 0.7,
	tremble = 1.15,
	sad = 0.55,
	shake = 1.3
}
local var_0_11 = {
	shake = {
		1,
		0.58,
		0.52
	},
	wave = {
		1,
		0.88,
		0.55
	},
	sad = {
		0.64,
		0.76,
		1
	},
	gold = {
		1,
		0.8,
		0.3
	},
	luck = var_0_0.LUCK
}

var_0_3.EMPH = {
	big = true,
	luck = true,
	gold = true
}

local var_0_12 = 1.25
local var_0_13 = 0.82
local var_0_14 = 0.09
local var_0_15 = 1
local var_0_16 = 0.03
local var_0_17 = 12
local var_0_18 = 0.8
local var_0_19 = 2

function var_0_3.new(arg_1_0)
	arg_1_0 = arg_1_0 or {}

	local var_1_0 = setmetatable({}, var_0_3)

	var_1_0.speed = arg_1_0.speed or var_0_4
	var_1_0.width = arg_1_0.width or var_0_5
	var_1_0.font = arg_1_0.font or "small"
	var_1_0.ellipsisDot = arg_1_0.ellipsisDot or var_0_6
	var_1_0.ellipsisEnd = arg_1_0.ellipsisEnd or var_0_7
	var_1_0.pauseMark = arg_1_0.pauseMark or var_0_8
	var_1_0.onLetter = arg_1_0.onLetter

	var_1_0:open("")

	return var_1_0
end

function var_0_3.open(arg_2_0, arg_2_1)
	arg_2_0.text = arg_2_1
	arg_2_0.laid = nil
	arg_2_0.shown = 0
	arg_2_0.wait = 0
	arg_2_0.t = 0
	arg_2_0.typedAt = {}
	arg_2_0.done = false
end

local function var_0_20(arg_3_0, arg_3_1, arg_3_2)
	local var_3_0 = {}

	local function var_3_1(arg_4_0, arg_4_1)
		for iter_4_0, iter_4_1 in var_0_1.codes(arg_4_0) do
			local var_4_0 = var_0_1.char(iter_4_1)

			if var_4_0 == "|" then
				local var_4_1 = var_3_0[#var_3_0]

				if var_4_1 then
					var_4_1.pause = (var_4_1.pause or 0) + arg_3_0.pauseMark
				end
			else
				local var_4_2 = var_0_3.EMPH[arg_4_1] and var_0_12 or arg_4_1 == "sad" and var_0_13 or 1
				local var_4_3 = arg_3_2:getWidth(var_4_0)

				var_3_0[#var_3_0 + 1] = {
					ch = var_4_0,
					fx = arg_4_1,
					cw = var_4_3,
					w = var_4_3 * var_4_2
				}
			end
		end
	end

	local var_3_2 = 1

	while var_3_2 <= #arg_3_1 do
		local var_3_3, var_3_4, var_3_5, var_3_6 = arg_3_1:find("{(%a+):([^}]*)}", var_3_2)

		if not var_3_3 then
			var_3_1(arg_3_1:sub(var_3_2))

			break
		end

		if var_3_2 < var_3_3 then
			var_3_1(arg_3_1:sub(var_3_2, var_3_3 - 1))
		end

		var_3_1(var_3_6, var_3_5)

		var_3_2 = var_3_4 + 1
	end

	return var_3_0
end

local function var_0_21(arg_5_0, arg_5_1)
	local var_5_0 = 0
	local var_5_1 = 1
	local var_5_2 = 0
	local var_5_3 = 1

	while var_5_3 <= #arg_5_0 do
		local var_5_4 = var_5_3
		local var_5_5 = 0

		while var_5_4 <= #arg_5_0 and arg_5_0[var_5_4].ch ~= " " do
			var_5_5 = var_5_5 + arg_5_0[var_5_4].w
			var_5_4 = var_5_4 + 1
		end

		if var_5_0 > 0 and arg_5_1 < var_5_0 + var_5_5 then
			var_5_0, var_5_1 = 0, var_5_1 + 1
		end

		for iter_5_0 = var_5_3, var_5_4 - 1 do
			arg_5_0[iter_5_0].x, arg_5_0[iter_5_0].row = var_5_0, var_5_1
			var_5_0 = var_5_0 + arg_5_0[iter_5_0].w
		end

		var_5_2 = math.max(var_5_2, var_5_0)

		while var_5_4 <= #arg_5_0 and arg_5_0[var_5_4].ch == " " do
			arg_5_0[var_5_4].x, arg_5_0[var_5_4].row = var_5_0, var_5_1
			var_5_0 = var_5_0 + arg_5_0[var_5_4].w
			var_5_4 = var_5_4 + 1
		end

		var_5_3 = var_5_4
	end

	return var_5_1, var_5_2
end

function var_0_3.layout(arg_6_0)
	local var_6_0 = arg_6_0.text

	if type(var_6_0) == "function" then
		var_6_0 = var_6_0()
	end

	local var_6_1 = var_0_2.fonts[arg_6_0.font]
	local var_6_2 = arg_6_0.laid

	if var_6_2 and var_6_2.text == var_6_0 and var_6_2.font == var_6_1 and var_6_2.maxW == arg_6_0.width then
		return var_6_2
	end

	local var_6_3 = var_0_20(arg_6_0, var_6_0, var_6_1)
	local var_6_4, var_6_5 = var_0_21(var_6_3, arg_6_0.width)

	arg_6_0.laid = {
		text = var_6_0,
		font = var_6_1,
		maxW = arg_6_0.width,
		glyphs = var_6_3,
		rows = var_6_4,
		width = var_6_5
	}

	return arg_6_0.laid
end

function var_0_3.size(arg_7_0)
	local var_7_0 = arg_7_0:layout()

	return var_7_0.width, var_7_0.rows * (var_7_0.font:getHeight() + var_0_19)
end

local function var_0_22(arg_8_0, arg_8_1, arg_8_2)
	local var_8_0 = arg_8_1[arg_8_2]
	local var_8_1 = arg_8_1[arg_8_2 + 1].ch
	local var_8_2 = arg_8_1[arg_8_2 - 1] and arg_8_1[arg_8_2 - 1].ch
	local var_8_3 = var_8_0.pause or 0

	if var_8_0.ch == "." and var_8_1 == "." then
		var_8_3 = var_8_3 + arg_8_0.ellipsisDot
	elseif var_8_0.ch == "." and var_8_2 == "." then
		var_8_3 = var_8_3 + arg_8_0.ellipsisEnd
	elseif var_0_9[var_8_0.ch] and var_8_1 == " " then
		var_8_3 = var_8_3 + var_0_9[var_8_0.ch]
	end

	return var_8_3
end

function var_0_3.update(arg_9_0, arg_9_1)
	arg_9_0.t = arg_9_0.t + arg_9_1

	if arg_9_0.done then
		return
	end

	if arg_9_0.wait > 0 then
		arg_9_0.wait = arg_9_0.wait - arg_9_1

		return
	end

	local var_9_0 = arg_9_0:layout().glyphs
	local var_9_1 = #var_9_0
	local var_9_2 = math.floor(arg_9_0.shown)
	local var_9_3 = var_9_0[var_9_2 + 1]

	arg_9_0.shown = math.min(var_9_1, arg_9_0.shown + arg_9_1 * arg_9_0.speed * (var_9_3 and var_0_10[var_9_3.fx] or 1))

	for iter_9_0 = var_9_2 + 1, math.floor(arg_9_0.shown) do
		arg_9_0.typedAt[iter_9_0] = arg_9_0.t

		if arg_9_0.onLetter then
			arg_9_0.onLetter(iter_9_0, var_9_0[iter_9_0], var_9_0)
		end

		if iter_9_0 < var_9_1 then
			local var_9_4 = var_0_22(arg_9_0, var_9_0, iter_9_0)

			if var_9_4 > 0 then
				arg_9_0.wait, arg_9_0.shown = var_9_4, iter_9_0

				break
			end
		end
	end

	if var_9_1 <= arg_9_0.shown then
		arg_9_0.done = true
	end
end

function var_0_3.finish(arg_10_0)
	arg_10_0.shown, arg_10_0.wait = #arg_10_0:layout().glyphs, 0

	for iter_10_0 = 1, arg_10_0.shown do
		arg_10_0.typedAt[iter_10_0] = arg_10_0.typedAt[iter_10_0] or -1
	end

	arg_10_0.done = true
end

function var_0_3.typing(arg_11_0)
	return not arg_11_0.done and arg_11_0.wait <= 0
end

local function var_0_23(arg_12_0, arg_12_1)
	local var_12_0 = math.sin(arg_12_0 * 12.9898 + arg_12_1 * 78.233) * 43758.5453

	return var_12_0 - math.floor(var_12_0)
end

local function var_0_24(arg_13_0, arg_13_1, arg_13_2)
	local var_13_0 = var_0_23(arg_13_0, arg_13_1)

	return var_13_0 + (var_0_23(arg_13_0, arg_13_1 + 1) - var_13_0) * arg_13_2 - 0.5
end

local function var_0_25(arg_14_0, arg_14_1, arg_14_2, arg_14_3, arg_14_4, arg_14_5)
	local var_14_0 = 0
	local var_14_1 = math.sin(arg_14_3 * 2.6 + arg_14_2 * 0.45) * 1.1
	local var_14_2 = 0
	local var_14_3 = 1
	local var_14_4 = 1

	if arg_14_1.fx == "shake" or arg_14_1.fx == "tremble" then
		var_14_0 = var_14_0 + var_0_24(arg_14_2, arg_14_4, arg_14_5) * 2 * var_0_15
		var_14_1 = var_14_1 + var_0_24(arg_14_2 + 57, arg_14_4, arg_14_5) * 2 * var_0_15
		var_14_2 = var_0_24(arg_14_2 + 91, arg_14_4, arg_14_5) * 2 * var_0_16
	elseif arg_14_1.fx == "wave" then
		var_14_1 = var_14_1 + math.sin(arg_14_3 * 7 + arg_14_2 * 0.6) * 2.6
	elseif var_0_3.EMPH[arg_14_1.fx] then
		var_14_3 = var_0_12 * (1 + 0.04 * math.sin(arg_14_3 * 5))
	elseif arg_14_1.fx == "sad" then
		local var_14_5 = arg_14_0.typedAt[arg_14_2]
		local var_14_6 = var_14_5 and var_0_0.smoothstep((arg_14_0.t - var_14_5) / var_0_18) or 1

		var_14_3 = var_0_13
		var_14_1 = var_14_1 + 1 + var_14_6 * 3 + math.sin(arg_14_3 * 1.5 + arg_14_2 * 0.3) * 0.8
		var_14_2 = var_14_6 * ((var_0_23(arg_14_2, 7) - 0.5) * 0.35)
		var_14_4 = 0.72 + 0.28 * (0.5 + 0.5 * math.sin(arg_14_3 * 1.8 + arg_14_2 * 0.15))
	end

	return var_14_0, var_14_1, var_14_2, var_14_3, var_14_4
end

function var_0_3.draw(arg_15_0, arg_15_1, arg_15_2, arg_15_3, arg_15_4)
	arg_15_3 = arg_15_3 or 1

	local var_15_0 = arg_15_0:layout()
	local var_15_1 = var_15_0.font
	local var_15_2 = var_15_1:getHeight()
	local var_15_3 = var_15_2 + var_0_19
	local var_15_4 = arg_15_0.typedAt

	love.graphics.setFont(var_15_1)

	local var_15_5 = love.timer.getTime()
	local var_15_6 = var_15_5 * var_0_17
	local var_15_7 = math.floor(var_15_6)
	local var_15_8 = var_0_0.smoothstep(var_15_6 - var_15_7)

	for iter_15_0 = 1, math.min(#var_15_0.glyphs, math.floor(arg_15_0.shown)) do
		local var_15_9 = var_15_0.glyphs[iter_15_0]

		if var_15_9.ch ~= " " then
			local var_15_10, var_15_11, var_15_12, var_15_13, var_15_14 = var_0_25(arg_15_0, var_15_9, iter_15_0, var_15_5, var_15_7, var_15_8)
			local var_15_15 = arg_15_3 * var_15_14
			local var_15_16 = var_15_4[iter_15_0] and math.min(1, (arg_15_0.t - var_15_4[iter_15_0]) / var_0_14) or 1
			local var_15_17 = var_15_13 * (0.4 + 0.6 * var_0_0.easeOutBack(var_15_16))
			local var_15_18 = arg_15_4 or var_0_11[var_15_9.fx]

			if var_15_18 then
				love.graphics.setColor(var_15_18[1], var_15_18[2], var_15_18[3], var_15_16 * var_15_15)
			else
				love.graphics.setColor(1, 1, 1, var_15_16 * var_15_15)
			end

			local var_15_19 = (var_0_3.EMPH[var_15_9.fx] or var_15_9.fx == "sad") and var_15_2 * 0.8 or var_15_2 / 2

			love.graphics.print(var_15_9.ch, arg_15_1 + var_15_9.x + var_15_9.w / 2 + var_15_10, arg_15_2 + (var_15_9.row - 1) * var_15_3 + var_15_19 + var_15_11, var_15_12, var_15_17, var_15_17, var_15_9.cw / 2, var_15_19)
		end
	end
end

return var_0_3
