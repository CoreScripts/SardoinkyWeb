local var_0_0 = {
	ticket = {
		name = "VOUCHER",
		id = "ticket",
		value = 0,
		isTicket = true,
		sprite = "prestigeTicket",
		rarity = "legendary"
	}
}

var_0_0.VOUCHER_CHANCE = 0.05
var_0_0.VOUCHER_COOLDOWN = 300

function var_0_0.vouchersFrom(arg_1_0)
	if not arg_1_0 or not arg_1_0.id then
		return false
	end

	if arg_1_0.id == require("cases").debt.id then
		return false
	end

	if not require("upgrades").hasLoyaltyCard() then
		return false
	end

	local var_1_0, var_1_1, var_1_2 = require("logbook").setProgress(arg_1_0)

	return var_1_2
end

function var_0_0.rollVoucher(arg_2_0)
	local var_2_0 = require("state")

	if var_2_0.voucherAt and var_2_0.playSeconds < var_2_0.voucherAt + var_0_0.VOUCHER_COOLDOWN then
		return false
	end

	if not var_0_0.vouchersFrom(arg_2_0) then
		return false
	end

	if love.math.random() >= var_0_0.VOUCHER_CHANCE * require("badgebuffs").more("voucher") then
		return false
	end

	var_2_0.voucherAt = var_2_0.playSeconds

	return true
end

var_0_0.PRESTIGE_VALUE_MULT = 8
var_0_0.signaturePool = {
	{
		weight = 2,
		id = "davy_jones"
	},
	{
		weight = 2,
		id = "the_kraken"
	},
	{
		weight = 1,
		id = "neptune"
	},
	{
		weight = 0.5,
		id = "poseidon"
	}
}
var_0_0.stickerPool = {
	{
		weight = 1,
		id = "smiley"
	},
	{
		weight = 3,
		id = "a_plus"
	}
}
var_0_0.SIGNATURE_CHANCE = 0.08
var_0_0.STICKER_SLOT_CHANCE = 0.55

require("i18n").bindList({
	var_0_0.ticket
}, "sentinel", {
	"name"
})

return var_0_0
