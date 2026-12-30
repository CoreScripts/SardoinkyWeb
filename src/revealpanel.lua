local var_0_0 = require("util")
local var_0_1 = require("sketch")
local var_0_2 = require("resources")
local var_0_3 = require("fish")
local var_0_4 = require("patternfill")
local var_0_5 = require("floatingtext")
local var_0_6 = require("i18n").t
local var_0_7 = {}
local var_0_8 = {
	rainbow = true
}
local var_0_9 = 0.4
local var_0_10 = 1.70158
local var_0_11 = 0.55
local var_0_12 = 4.2
local var_0_13 = " "
local var_0_14 = " "
local var_0_15 = 28
local var_0_16 = 10
local var_0_17 = 4
local var_0_18 = 8311
local var_0_19 = 8377
local var_0_20 = 72
local var_0_21 = {
	LINE_GAP = 2,
	PAD_Y = 10,
	PAD_X = 24,
	DELAY = 0.2,
	INK = 0.95,
	BOB = 0.2,
	SOUND = {
		vol = 0.3,
		pitch = 1.15
	},
	RIM = {
		1,
		1,
		1
	}
}

local function var_0_22(arg_1_0, arg_1_1, arg_1_2)
	for iter_1_0, iter_1_1 in ipairs(arg_1_1.affixes) do
		table.insert(arg_1_0, {
			text = var_0_6("reveal.affix", iter_1_1.name),
			color = iter_1_1.color,
			gradient = iter_1_1.id == "rainbow" and var_0_8 or nil,
			revealOffset = arg_1_2
		})

		arg_1_2 = arg_1_2 + var_0_3.REVEAL_STAGGER
	end

	return arg_1_2
end

local function var_0_23(arg_2_0, arg_2_1, arg_2_2)
	table.insert(arg_2_0, {
		text = var_0_6("reveal.with"),
		color = var_0_0.INK,
		revealOffset = arg_2_2
	})

	arg_2_2 = arg_2_2 + var_0_3.REVEAL_STAGGER

	for iter_2_0, iter_2_1 in ipairs(arg_2_1.stickers) do
		table.insert(arg_2_0, {
			text = iter_2_1.name,
			color = iter_2_1.bg,
			revealOffset = arg_2_2,
			inlineWithPrev = iter_2_0 == 1,
			tagText = arg_2_1.vBase and "+" .. var_0_0.money(var_0_3.stickerWorth(arg_2_1, iter_2_1)) .. "¢" or nil,
			tagColor = var_0_3.rarities.legendary.color
		})

		arg_2_2 = arg_2_2 + var_0_3.REVEAL_STAGGER
	end

	table.insert(arg_2_0, {
		inlineWithPrev = true,
		text = var_0_6(#arg_2_1.stickers > 1 and "reveal.sticker_other" or "reveal.sticker_one"),
		color = var_0_0.INK,
		revealOffset = arg_2_2
	})

	return arg_2_2 + var_0_3.REVEAL_STAGGER
end

local function var_0_24(arg_3_0, arg_3_1, arg_3_2)
	table.insert(arg_3_0, {
		text = var_0_6("reveal.signed_by"),
		color = var_0_0.BAD,
		revealOffset = arg_3_2
	})

	arg_3_2 = arg_3_2 + var_0_3.REVEAL_STAGGER

	local var_3_0 = var_0_3.rarities[arg_3_1.signature.rarity] or var_0_3.rarities.legendary

	table.insert(arg_3_0, {
		inlineWithPrev = true,
		text = arg_3_1.signature.name:upper(),
		color = var_3_0.color,
		gradient = var_3_0.gradient,
		revealOffset = arg_3_2,
		tagText = "+" .. var_0_0.money(arg_3_1.signature.value) .. "¢"
	})

	return arg_3_2 + var_0_3.REVEAL_STAGGER
end

local function var_0_25(arg_4_0, arg_4_1, arg_4_2)
	if arg_4_1.doubleRoll == "hit" then
		table.insert(arg_4_0, {
			inlineWithPrev = true,
			text = var_0_6("reveal.double"),
			color = var_0_3.rarities.legendary.color,
			gradient = var_0_3.rarities.legendary.gradient,
			revealOffset = arg_4_2,
			popAt = arg_4_1.doubleAt
		})
	elseif arg_4_1.doubleRoll == "lost" then
		table.insert(arg_4_0, {
			inlineWithPrev = true,
			text = var_0_6("reveal.nothing"),
			color = var_0_0.BAD,
			revealOffset = arg_4_2,
			popAt = arg_4_1.doubleAt
		})
	end
end

local function var_0_26(arg_5_0, arg_5_1)
	local var_5_0 = {}

	table.insert(var_5_0, {
		revealOffset = 0,
		text = arg_5_0.type.name,
		color = arg_5_1.color,
		gradient = arg_5_1.gradient
	})

	local var_5_1 = var_0_3.REVEAL_INITIAL_DELAY

	if arg_5_0.flipped and arg_5_0.affixes then
		var_5_1 = var_0_22(var_5_0, arg_5_0, var_5_1)
	end

	if arg_5_0.flipped and arg_5_0.stickers and #arg_5_0.stickers > 0 then
		var_5_1 = var_0_23(var_5_0, arg_5_0, var_5_1)
	end

	if arg_5_0.flipped and arg_5_0.signature then
		var_5_1 = var_0_24(var_5_0, arg_5_0, var_5_1)
	end

	if arg_5_0.isPrestige then
		table.insert(var_5_0, {
			inlineWithPrev = true,
			text = var_0_6("reveal.prestige"),
			color = var_0_3.rarities.legendary.color,
			gradient = var_0_3.rarities.legendary.gradient,
			revealOffset = var_5_1
		})

		var_5_1 = var_5_1 + var_0_3.REVEAL_STAGGER
	end

	var_0_25(var_5_0, arg_5_0, var_5_1)

	return var_5_0
end

local function var_0_27(arg_6_0, arg_6_1, arg_6_2)
	local var_6_0 = var_0_2.fonts
	local var_6_1 = 0

	for iter_6_0, iter_6_1 in ipairs(arg_6_0) do
		if (iter_6_1.revealOffset or 0) <= 0 then
			iter_6_1.progress, iter_6_1.ease, iter_6_1.alpha = 1, 1, 1
		else
			var_6_1 = var_6_1 + 1

			local var_6_2 = arg_6_1.revealAnchor or arg_6_2
			local var_6_3 = iter_6_1.popAt and arg_6_2 - iter_6_1.popAt or arg_6_2 - (var_6_2 + iter_6_1.revealOffset)

			iter_6_1.progress = math.max(0, math.min(1, var_6_3 / var_0_9))

			local var_6_4 = iter_6_1.popAt and var_0_12 or math.min(var_0_12, var_0_10 + (var_6_1 - 1) * var_0_11)

			iter_6_1.ease = var_0_0.easeOutBack(iter_6_1.progress, var_6_4)
			iter_6_1.alpha = math.min(1, iter_6_1.progress * 1.5)
		end

		iter_6_1.textW = var_6_0.header:getWidth(iter_6_1.text)
		iter_6_1.width = iter_6_1.tagText and math.max(iter_6_1.textW, var_6_0.small:getWidth(iter_6_1.tagText) + 8) or iter_6_1.textW
	end
end

local function var_0_28(arg_7_0)
	local var_7_0 = var_0_2.fonts.header

	for iter_7_0, iter_7_1 in ipairs(arg_7_0) do
		if iter_7_0 > 1 then
			iter_7_1.sepText = iter_7_1.inlineWithPrev and var_0_14 or var_0_13
			iter_7_1.sepW = var_7_0:getWidth(iter_7_1.sepText)
		else
			iter_7_1.sepText = ""
			iter_7_1.sepW = 0
		end
	end
end

local function var_0_29(arg_8_0)
	local var_8_0 = 0

	for iter_8_0, iter_8_1 in ipairs(arg_8_0.segs) do
		var_8_0 = var_8_0 + iter_8_1.sepW + iter_8_1.width
	end

	return var_8_0
end

local function var_0_30(arg_9_0, arg_9_1)
	local var_9_0 = {
		{
			segs = {}
		}
	}

	for iter_9_0, iter_9_1 in ipairs(arg_9_0) do
		local var_9_1 = var_9_0[#var_9_0]
		local var_9_2 = #var_9_1.segs > 0
		local var_9_3 = (var_9_2 and iter_9_1.sepW or 0) + iter_9_1.width

		if var_9_2 and arg_9_1 < var_0_29(var_9_1) + var_9_3 then
			var_9_0[#var_9_0 + 1] = {
				segs = {}
			}
			var_9_1 = var_9_0[#var_9_0]
			iter_9_1.sepW = 0
			iter_9_1.sepText = ""
		end

		iter_9_1.lineIdx = #var_9_0

		table.insert(var_9_1.segs, iter_9_1)

		if iter_9_1.tagText then
			var_9_1.tagH = var_0_2.fonts.small:getHeight() - 4
		end
	end

	return var_9_0
end

local function var_0_31(arg_10_0, arg_10_1, arg_10_2)
	if arg_10_1 >= 0 and arg_10_2.descTapFish ~= arg_10_0 then
		arg_10_2.descTapFish = arg_10_0

		if arg_10_1 < 0.25 then
			var_0_2.playVoice(var_0_2.sounds.typeBlip, var_0_21.SOUND.pitch, var_0_21.SOUND.vol)
		end
	end
end

local function var_0_32(arg_11_0, arg_11_1, arg_11_2, arg_11_3, arg_11_4, arg_11_5)
	local var_11_0 = arg_11_1 and not arg_11_0.isEmpty and not arg_11_0.isTicket and arg_11_0.type and arg_11_0.type.desc

	if not var_11_0 or var_11_0 == "" then
		return nil
	end

	local var_11_1 = var_0_2.fonts.small
	local var_11_2, var_11_3 = var_11_1:getWrap(var_11_0, arg_11_2)
	local var_11_4 = 0

	for iter_11_0, iter_11_1 in ipairs(var_11_3) do
		var_11_4 = math.max(var_11_4, var_11_1:getWidth(iter_11_1))
	end

	local var_11_5 = var_0_5.introTime(arg_11_0.type.name or "") + 0.28
	local var_11_6 = arg_11_3 - ((arg_11_4 or arg_11_0.revealAnchor or arg_11_3) + var_11_5 + var_0_21.DELAY)
	local var_11_7 = var_0_0.clamp(var_11_6 / var_0_9, 0, 1)
	local var_11_8 = {
		font = var_11_1,
		lines = var_11_3,
		w = var_11_4,
		ease = var_0_0.easeOutBack(var_11_7),
		alpha = math.min(1, var_11_7 * 1.5),
		elapsed = var_11_6
	}

	var_0_31(arg_11_0, var_11_6, arg_11_5)

	return var_11_8
end

local function var_0_33(arg_12_0, arg_12_1, arg_12_2)
	if arg_12_0 <= 0 then
		return 1
	end

	local var_12_0 = arg_12_2 - ((arg_12_1.revealAnchor or arg_12_2) + arg_12_0)
	local var_12_1 = math.max(0, math.min(1, var_12_0 / var_0_9))

	return var_0_0.easeOutBack(var_12_1)
end

local function var_0_34(arg_13_0, arg_13_1, arg_13_2)
	local var_13_0 = 0

	for iter_13_0, iter_13_1 in ipairs(arg_13_0) do
		iter_13_1.effW = 0

		local var_13_1 = math.huge

		for iter_13_2, iter_13_3 in ipairs(iter_13_1.segs) do
			iter_13_3.effSepW = iter_13_3.sepW * iter_13_3.ease
			iter_13_3.effWidth = iter_13_3.width * iter_13_3.ease
			iter_13_3.lineEffXLeft = iter_13_1.effW + iter_13_3.effSepW
			iter_13_1.effW = iter_13_1.effW + iter_13_3.effSepW + iter_13_3.effWidth

			local var_13_2 = iter_13_3.revealOffset or 0

			if var_13_2 < var_13_1 then
				var_13_1 = var_13_2
			end
		end

		var_13_0 = math.max(var_13_0, iter_13_1.effW)

		if #iter_13_1.segs == 1 and iter_13_1.segs[1].tagText then
			var_13_0 = math.max(var_13_0, var_0_2.fonts.small:getWidth(iter_13_1.segs[1].tagText) * iter_13_1.segs[1].ease)
		end

		iter_13_1.heightT = var_0_33(var_13_1, arg_13_1, arg_13_2)
	end

	return var_13_0
end

local function var_0_35(arg_14_0, arg_14_1)
	local var_14_0 = {}
	local var_14_1 = 0

	for iter_14_0, iter_14_1 in ipairs(arg_14_0) do
		if iter_14_0 > 1 then
			var_14_1 = var_14_1 + var_0_17 * iter_14_1.heightT
		end

		var_14_0[iter_14_0] = var_14_1
		var_14_1 = var_14_1 + (arg_14_1 + (iter_14_1.tagH or 0)) * iter_14_1.heightT
	end

	return var_14_0, var_14_1
end

local function var_0_36(arg_15_0, arg_15_1, arg_15_2, arg_15_3, arg_15_4, arg_15_5, arg_15_6)
	var_0_0.setColor(var_0_0.INK_FILL, 0.95)
	love.graphics.rectangle("fill", arg_15_0, arg_15_1, arg_15_2, arg_15_3)
	var_0_0.setColor(arg_15_4, 0.11)
	love.graphics.rectangle("fill", arg_15_0, arg_15_1, arg_15_2, arg_15_3)
	var_0_4.draw(var_0_2.images.cashPattern, arg_15_6, "titlePatQuad", arg_15_0 + 6, arg_15_1 + 6, arg_15_2 - 12, arg_15_3 - 12, 0.4)
	math.randomseed(var_0_18 + (arg_15_5.seed or 0) % 1000)
	love.graphics.setColor(arg_15_4[1], arg_15_4[2], arg_15_4[3], 0.85)
	love.graphics.setLineWidth(2)
	var_0_1.sketchRect(arg_15_0, arg_15_1, arg_15_2, arg_15_3, 0.5, 2)
	love.graphics.setLineWidth(1.6)
end

local function var_0_37(arg_16_0, arg_16_1, arg_16_2, arg_16_3)
	love.graphics.push()
	love.graphics.translate(arg_16_1, arg_16_2)
	love.graphics.scale(arg_16_0.ease, arg_16_0.ease)
	love.graphics.setFont(var_0_2.fonts.header)
	love.graphics.setColor(var_0_0.INK[1], var_0_0.INK[2], var_0_0.INK[3], 0.7 * arg_16_0.alpha)
	love.graphics.print(arg_16_0.sepText, -arg_16_0.sepW / 2, -arg_16_3 / 2)
	love.graphics.pop()
end

local function var_0_38(arg_17_0, arg_17_1, arg_17_2, arg_17_3, arg_17_4, arg_17_5)
	local var_17_0 = var_0_2.fonts

	love.graphics.push()
	love.graphics.translate(arg_17_2, arg_17_3)
	love.graphics.scale(arg_17_0.ease, arg_17_0.ease)
	var_0_5.draw(arg_17_0.text, var_17_0.header, -arg_17_0.textW / 2, 0, arg_17_0.color, arg_17_0.alpha, arg_17_1 * 1.3, arg_17_4, arg_17_0.gradient)

	if arg_17_0.tagText then
		love.graphics.setFont(var_17_0.small)

		local var_17_1 = var_17_0.small:getWidth(arg_17_0.tagText)
		local var_17_2 = arg_17_0.tagColor or arg_17_0.color

		love.graphics.setColor(var_17_2[1], var_17_2[2], var_17_2[3], 0.9 * arg_17_0.alpha)
		love.graphics.print(arg_17_0.tagText, -var_17_1 / 2, arg_17_5 / 2 - 4)
	end

	love.graphics.pop()
end

local function var_0_39(arg_18_0, arg_18_1, arg_18_2, arg_18_3, arg_18_4, arg_18_5, arg_18_6)
	for iter_18_0, iter_18_1 in ipairs(arg_18_0) do
		local var_18_0 = arg_18_1[iter_18_1.lineIdx]
		local var_18_1 = arg_18_3 / 2 - var_18_0.effW / 2
		local var_18_2 = arg_18_4 + var_0_16 + arg_18_2[iter_18_1.lineIdx] + arg_18_5 / 2
		local var_18_3 = var_18_1 + iter_18_1.lineEffXLeft

		if iter_18_1.effSepW > 0 then
			var_0_37(iter_18_1, var_18_3 - iter_18_1.effSepW / 2, var_18_2, arg_18_5)
		end

		if iter_18_1.alpha > 0 then
			local var_18_4 = (iter_18_1.revealOffset or 0) <= 0 and arg_18_6 or nil

			var_0_38(iter_18_1, iter_18_0, var_18_3 + iter_18_1.effWidth / 2, var_18_2, var_18_4, arg_18_5)
		end
	end
end

local function var_0_40(arg_19_0, arg_19_1, arg_19_2, arg_19_3, arg_19_4, arg_19_5, arg_19_6, arg_19_7)
	var_0_0.setColor(var_0_0.INK_FILL, 0.95 * arg_19_4)
	love.graphics.rectangle("fill", arg_19_0, arg_19_1, arg_19_2, arg_19_3)
	var_0_0.setColor(arg_19_5, 0.11 * arg_19_4)
	love.graphics.rectangle("fill", arg_19_0, arg_19_1, arg_19_2, arg_19_3)
	var_0_4.draw(var_0_2.images.cashPattern, arg_19_7, "descPatQuad", arg_19_0 + 6, arg_19_1 + 6, arg_19_2 - 12, arg_19_3 - 12, 0.4, nil, true)
	math.randomseed(var_0_19 + (arg_19_6.seed or 0) % 1000)
	var_0_0.setColor(var_0_21.RIM, 0.85 * arg_19_4)
	love.graphics.setLineWidth(2)
	var_0_1.sketchRect(arg_19_0, arg_19_1, arg_19_2, arg_19_3, 0.5, 2)
	love.graphics.setLineWidth(1.6)
end

local function var_0_41(arg_20_0, arg_20_1, arg_20_2, arg_20_3, arg_20_4, arg_20_5)
	local var_20_0 = arg_20_0.font
	local var_20_1 = arg_20_0.font:getHeight()
	local var_20_2 = arg_20_0.w + var_0_21.PAD_X * 2
	local var_20_3 = #arg_20_0.lines * (var_20_1 + var_0_21.LINE_GAP) - var_0_21.LINE_GAP + var_0_21.PAD_Y * 2
	local var_20_4 = arg_20_1 / 2 - var_20_2 / 2
	local var_20_5 = arg_20_1 / 2
	local var_20_6 = arg_20_2 + var_20_3 / 2

	love.graphics.push()
	love.graphics.translate(var_20_5, var_20_6)
	love.graphics.scale(arg_20_0.ease, arg_20_0.ease)
	love.graphics.translate(-var_20_5, -var_20_6)
	var_0_40(var_20_4, arg_20_2, var_20_2, var_20_3, arg_20_0.alpha, arg_20_3, arg_20_4, arg_20_5)

	for iter_20_0, iter_20_1 in ipairs(arg_20_0.lines) do
		var_0_5.draw(iter_20_1, var_20_0, math.floor(arg_20_1 / 2 - var_20_0:getWidth(iter_20_1) / 2), arg_20_2 + var_0_21.PAD_Y + (iter_20_0 - 1) * (var_20_1 + var_0_21.LINE_GAP) + var_20_1 / 2, var_0_0.INK, var_0_21.INK * arg_20_0.alpha, 2.1 + iter_20_0 * 1.3, nil, nil, var_0_21.BOB)
	end

	love.graphics.pop()

	return arg_20_2 + var_20_3
end

function var_0_7.draw(arg_21_0, arg_21_1, arg_21_2, arg_21_3, arg_21_4, arg_21_5, arg_21_6)
	local var_21_0 = var_0_3.rarityLook(arg_21_0.type)
	local var_21_1 = var_0_2.fonts.header:getHeight()
	local var_21_2 = var_0_26(arg_21_0, var_21_0)
	local var_21_3 = require("timers").now()

	var_0_27(var_21_2, arg_21_0, var_21_3)
	var_0_28(var_21_2)

	local var_21_4 = math.min(arg_21_1 - 80, 720)
	local var_21_5 = var_0_30(var_21_2, var_21_4)
	local var_21_6 = var_0_32(arg_21_0, arg_21_6, var_21_4, var_21_3, arg_21_4, arg_21_5)
	local var_21_7 = var_0_34(var_21_5, arg_21_0, var_21_3)
	local var_21_8, var_21_9 = var_0_35(var_21_5, var_21_1)
	local var_21_10 = var_21_7 + var_0_15 * 2
	local var_21_11 = var_21_9 + var_0_16 * 2
	local var_21_12 = arg_21_2 - arg_21_3 / 2 - 24 - var_21_11
	local var_21_13 = arg_21_1 / 2 - var_21_10 / 2

	var_0_36(var_21_13, var_21_12, var_21_10, var_21_11, var_21_0.color, arg_21_0, arg_21_5)

	local var_21_14 = arg_21_4 and var_21_3 - arg_21_4 or nil

	var_0_39(var_21_2, var_21_5, var_21_8, arg_21_1, var_21_12, var_21_1, var_21_14)

	local var_21_15

	if var_21_6 and var_21_6.alpha > 0 then
		var_21_15 = var_0_41(var_21_6, arg_21_1, arg_21_6, var_21_0.color, arg_21_0, arg_21_5)
	end

	if not arg_21_0.notCatch and require("logbook").isNewCatch(arg_21_0) then
		var_0_7.drawNewBadge(var_21_13 + var_21_10 + 10, var_21_12 + 4, arg_21_4, var_21_3)
	end

	if var_21_15 then
		return var_21_15, var_21_6.elapsed
	end
end

function var_0_7.drawNewBadge(arg_22_0, arg_22_1, arg_22_2, arg_22_3, arg_22_4)
	local var_22_0 = var_0_2.images.newFish

	if not var_22_0 then
		return
	end

	arg_22_4 = arg_22_4 or var_0_20

	local var_22_1 = arg_22_2 and math.max(0, arg_22_3 - arg_22_2) or 1
	local var_22_2 = var_0_0.easeOutBack(math.min(1, var_22_1 / 0.45))

	if var_22_2 <= 0.01 then
		return
	end

	local var_22_3 = love.timer.getTime()
	local var_22_4 = var_22_2 * (1 + 0.05 * math.sin(var_22_3 * 4))
	local var_22_5, var_22_6 = var_22_0:getDimensions()
	local var_22_7 = arg_22_4 / math.max(var_22_5, var_22_6) * var_22_4

	love.graphics.push()
	love.graphics.translate(math.floor(arg_22_0), math.floor(arg_22_1))
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(var_22_0, 0, 0, var_22_3 * 0.6 - (1 - var_22_2) * 1.6, var_22_7, var_22_7, var_22_5 / 2, var_22_6 / 2)

	local var_22_8 = arg_22_4 < var_0_20 * 0.8 and var_0_2.fonts.small or var_0_2.fonts.med
	local var_22_9 = var_0_6("bench.new_badge")

	love.graphics.rotate(0.18)
	love.graphics.scale(var_22_4, var_22_4)
	love.graphics.setFont(var_22_8)
	love.graphics.setColor(0.1, 0.08, 0.04, 1)
	love.graphics.print(var_22_9, math.floor(-var_22_8:getWidth(var_22_9) / 2), math.floor(-var_22_8:getHeight() / 2))
	love.graphics.pop()
	love.graphics.setColor(1, 1, 1, 1)
end

return var_0_7
