local var_0_0 = require("state")
local var_0_1 = {}

var_0_1.NOT_IN_DEMO = false

function var_0_1.coopLocked()
	return require("net").started
end

function var_0_1.roomOpen()
	return (var_0_0.tickets or 0) > 0 or var_0_0.vouchersSeen == true or require("upgrades").hasLoyaltyCard()
end

return var_0_1
