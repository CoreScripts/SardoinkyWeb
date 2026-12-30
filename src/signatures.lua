local var_0_0 = require("util")
local var_0_1 = require("resources")
local var_0_2 = require("decal")
local var_0_3 = {}

var_0_3.CHANCE_DEFAULT = 0
var_0_3.signers = {
	{
		name = "Poseidon",
		font = "thesignature",
		value = 600,
		id = "poseidon",
		rarity = "legendary",
		weight = 0.5,
		color = {
			0.18,
			0.3,
			0.8
		}
	},
	{
		name = "Neptune",
		font = "thesignature",
		value = 500,
		id = "neptune",
		rarity = "legendary",
		weight = 1,
		color = {
			0.2,
			0.52,
			0.86
		}
	},
	{
		name = "Davy Jones",
		font = "trashhand",
		value = 300,
		id = "davy_jones",
		rarity = "epic",
		weight = 2,
		color = {
			0.1,
			0.46,
			0.3
		}
	},
	{
		name = "The Kraken",
		font = "trashhand",
		value = 300,
		id = "the_kraken",
		rarity = "epic",
		weight = 2,
		color = {
			0.46,
			0.16,
			0.66
		}
	},
	{
		name = "Triton",
		font = "mayonice",
		value = 200,
		id = "triton",
		rarity = "rare",
		weight = 3,
		color = {
			0.16,
			0.62,
			0.76
		}
	},
	{
		name = "Sarduun",
		font = "trashhand",
		value = 200,
		id = "sarduun",
		rarity = "rare",
		weight = 3,
		color = {
			0.2,
			0.36,
			0.22
		}
	},
	{
		name = "Leviathan",
		font = "bitcheese",
		value = 200,
		id = "leviathan",
		rarity = "rare",
		weight = 3,
		color = {
			0.62,
			0.12,
			0.16
		}
	},
	{
		name = "Moby Dick",
		font = "bitcheese",
		value = 100,
		id = "moby_dick",
		rarity = "uncommon",
		weight = 4,
		color = {
			0.4,
			0.42,
			0.46
		}
	},
	{
		name = "Capt. Ahab",
		font = "mayonice",
		value = 100,
		id = "capt_ahab",
		rarity = "uncommon",
		weight = 4,
		color = {
			0.66,
			0.36,
			0.16
		}
	},
	{
		name = "Nessie",
		font = "love3",
		value = 100,
		id = "nessie",
		rarity = "uncommon",
		weight = 4,
		color = {
			0.24,
			0.5,
			0.32
		}
	}
}
var_0_3.byId = {}

for iter_0_0, iter_0_1 in ipairs(var_0_3.signers) do
	var_0_3.byId[iter_0_1.id] = iter_0_1
end

require("i18n").bindList(var_0_3.signers, "signer", {
	"name"
})

function var_0_3.idOf(arg_1_0)
	if not arg_1_0 then
		return nil
	end

	if var_0_3.byId[arg_1_0] then
		return arg_1_0
	end

	return require("legacyids").signer[arg_1_0]
end

local function var_0_4(arg_2_0)
	if arg_2_0 then
		local var_2_0 = var_0_0.weightedPick(arg_2_0)

		return var_2_0 and var_0_3.byId[var_2_0.id]
	end

	return var_0_0.weightedPick(var_0_3.signers)
end

function var_0_3.roll(arg_3_0, arg_3_1)
	arg_3_0 = arg_3_0 or var_0_3.CHANCE_DEFAULT

	if arg_3_0 <= 0 or arg_3_0 <= love.math.random() then
		return nil
	end

	return var_0_4(arg_3_1)
end

local function var_0_5(arg_4_0, arg_4_1, arg_4_2, arg_4_3)
	local var_4_0, var_4_1, var_4_2 = var_0_2.beginBake(arg_4_1, arg_4_0.sigCanvas)

	arg_4_0.sigCanvas = var_4_0

	local var_4_3 = arg_4_0.signature
	local var_4_4 = love.math.newRandomGenerator((arg_4_0.seed or 0) * 31 + 7)
	local var_4_5 = (var_4_4:random() * 2 - 1) * 0.18
	local var_4_6 = -arg_4_2 + var_4_5
	local var_4_7 = var_0_1.fonts.signatures[var_4_3.font] or var_0_1.fonts.body
	local var_4_8 = var_4_7:getWidth(var_4_3.name)
	local var_4_9 = var_4_7:getHeight()
	local var_4_10 = var_4_1 * 0.5 + (var_4_4:random() * 2 - 1) * var_4_1 * 0.08
	local var_4_11 = var_4_2 * 0.5 + (var_4_4:random() * 2 - 1) * var_4_2 * 0.06

	love.graphics.setFont(var_4_7)

	local var_4_12 = var_4_3.color or {
		0.06,
		0.05,
		0.16
	}

	love.graphics.setColor(var_4_12[1], var_4_12[2], var_4_12[3], 0.95)
	love.graphics.push()
	love.graphics.translate(var_4_10, var_4_11)

	if (arg_4_3 or 1) < 0 then
		love.graphics.scale(1, -1)
	end

	love.graphics.rotate(var_4_6)
	love.graphics.print(var_4_3.name, -var_4_8 / 2, -var_4_9 / 2)
	love.graphics.pop()
	var_0_2.endBake()
end

function var_0_3.drawOverlay(arg_5_0, arg_5_1, arg_5_2, arg_5_3, arg_5_4, arg_5_5, arg_5_6)
	if not arg_5_0.signature then
		return
	end

	local var_5_0 = var_0_2.contentFlip(arg_5_0)

	if not arg_5_0.sigCanvas or arg_5_0.sigFlip ~= var_5_0 then
		var_0_5(arg_5_0, arg_5_1, arg_5_2, var_5_0)

		arg_5_0.sigFlip = var_5_0
	end

	var_0_2.drawCanvas(arg_5_0.sigCanvas, arg_5_1, arg_5_3, arg_5_4, arg_5_5, arg_5_6, arg_5_0)
end

return var_0_3
