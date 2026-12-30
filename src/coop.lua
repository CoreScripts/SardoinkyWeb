local var_0_0 = {
	applying = false
}

local function var_0_1()
	return
end

local function var_0_2()
	return false
end

var_0_0.isGuest, var_0_0.claimedByOther, var_0_0.helpCrank = var_0_2, var_0_2, var_0_2
var_0_0.assistActive, var_0_0.assistSend = var_0_2, var_0_2

for iter_0_0, iter_0_1 in ipairs({
	"bindBench",
	"start",
	"dWallet",
	"feedMsg",
	"drawCanOverlays",
	"drawFeed",
	"onCanAdded",
	"onTake",
	"onPutback",
	"onPopped",
	"onActiveGone",
	"onRemoved",
	"onOpened",
	"onUpgrade",
	"onWhack",
	"noteActiveValue"
}) do
	var_0_0[iter_0_1] = var_0_1
end

return var_0_0
