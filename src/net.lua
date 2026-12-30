local var_0_0 = {
	started = false,
	active = false,
	NOT_IN_DEMO = true,
	pending = false,
	hosting = false,
	INVITE_FALLBACK = "",
	peers = {},
	COLORS = {}
}

local function var_0_1()
	return
end

function var_0_0.available()
	return false
end

function var_0_0.invite()
	return false
end

var_0_0.update, var_0_0.flush, var_0_0.drawCursors, var_0_0.reset, var_0_0.leave = var_0_1, var_0_1, var_0_1, var_0_1, var_0_1

return var_0_0
