local var_0_0 = require("fish")
local var_0_1 = require("tin")
local var_0_2 = require("state")
local var_0_3 = require("railnav")
local var_0_4 = require("viewport")
local var_0_5 = require("resources")
local var_0_6 = {}
local var_0_7 = 130
local var_0_8 = 640
local var_0_9 = 3.2
local var_0_10
local var_0_11
local var_0_12
local var_0_13

function var_0_6.bind(arg_1_0, arg_1_1)
	var_0_10, var_0_11 = arg_1_0, arg_1_1
end

local function var_0_14(arg_2_0, arg_2_1)
	local var_2_0 = var_0_1.BENCH_W * var_0_10.QUEUE_SCALE
	local var_2_1 = var_0_1.BENCH_H * var_0_10.QUEUE_SCALE

	for iter_2_0, iter_2_1 in ipairs(var_0_10.getQueue()) do
		arg_2_1(iter_2_1, iter_2_1.x, iter_2_1.y, var_2_0, var_2_1)
	end

	if require("upgrades").hasOpener() then
		local var_2_2, var_2_3, var_2_4 = require("opener").target()

		if var_2_4 and var_2_4 > 0 then
			arg_2_1("opener", var_2_2, var_2_3 + var_2_4 * 0.15, var_2_4 * 0.8, var_2_4 * 0.5)
		end
	end

	if require("upgrades").hasPrinter() then
		local var_2_5, var_2_6, var_2_7, var_2_8 = require("printer").target()

		arg_2_1("printer", var_2_5, var_2_6, var_2_7, var_2_8)

		local var_2_9, var_2_10, var_2_11, var_2_12 = require("printer").modelTarget()

		if var_2_9 then
			arg_2_1("printercan", var_2_9, var_2_10, var_2_11, var_2_12)
		end
	end

	if var_0_2.shopUnlocked() then
		for iter_2_2, iter_2_3 in ipairs(require("tinshop").targets()) do
			table.insert(arg_2_0, iter_2_3)
		end
	end

	var_0_3.targets(arg_2_1)

	local var_2_13, var_2_14, var_2_15, var_2_16 = require("tierboard").target()

	if var_2_13 then
		arg_2_1("tierboard", var_2_13, var_2_14, var_2_15, var_2_16)
	end

	local var_2_17, var_2_18, var_2_19, var_2_20 = var_0_10.menuBtnRect()

	arg_2_1("pausebtn", var_2_17 + var_2_19 / 2, var_2_18 + var_2_20 / 2, var_2_19, var_2_20)
end

local function var_0_15(arg_3_0)
	local var_3_0 = var_0_10.getFishes()

	for iter_3_0, iter_3_1 in ipairs(var_3_0) do
		if iter_3_1.mode == "atSlot" and not iter_3_1.isEmpty then
			arg_3_0(iter_3_1, iter_3_1.x, iter_3_1.y, var_0_0.SLOT_H * var_0_0.HORIZONTAL_SCALE, var_0_0.SLOT_W * var_0_0.HORIZONTAL_SCALE)
		end
	end

	local var_3_1 = var_3_0[1]
	local var_3_2 = require("fishframe")

	if var_3_1 and var_3_1.mode == "atSlot" and var_0_10.allRevealed() and var_3_2.canTake(var_3_1) and not require("sarduun").showing() and not require("john").locksCan(var_3_1) then
		local var_3_3, var_3_4, var_3_5, var_3_6 = var_3_2.target()

		arg_3_0("fishframe", var_3_3, var_3_4, var_3_5, var_3_6)
	end
end

function var_0_6.buildTargets()
	if require("input").mode() ~= "focus" then
		return
	end

	local var_4_0 = var_0_10.getPhase()
	local var_4_1 = var_0_10.getTin()
	local var_4_2 = var_0_10.getKey()
	local var_4_3 = {}

	local function var_4_4(arg_5_0, arg_5_1, arg_5_2, arg_5_3, arg_5_4, arg_5_5)
		var_4_3[#var_4_3 + 1] = {
			id = arg_5_0,
			x = arg_5_1,
			y = arg_5_2,
			w = arg_5_3,
			h = arg_5_4,
			marker = arg_5_5
		}
	end

	if var_4_0 == "empty" then
		var_0_14(var_4_3, var_4_4)
	elseif var_4_0 == "idle" and var_4_1 and var_4_2 and require("barnacles").blocking(var_4_2) then
		local var_4_5 = var_4_1.scale or 1

		for iter_4_0, iter_4_1 in ipairs(var_4_2.barnacles) do
			local var_4_6, var_4_7 = var_0_1.toWorld(var_4_1, iter_4_1.x, iter_4_1.y)

			var_4_4(iter_4_1, var_4_6, var_4_7, iter_4_1.r * 2 * var_4_5, iter_4_1.r * 2 * var_4_5)
		end
	elseif var_4_0 == "idle" and var_4_1 and var_4_2 then
		local var_4_8, var_4_9 = var_0_1.gripWorldPos(var_4_1, var_4_2)

		var_4_4("grip", var_4_8, var_4_9, 70, 60, false)
	elseif var_4_0 == "opened" then
		var_0_15(var_4_4)
	end

	if var_4_0 ~= "empty" then
		var_0_12 = var_0_10.getCase()
	elseif var_0_13 and not var_0_6.toQueue(var_0_12) then
		var_0_6.toStall()
	end

	var_0_13 = var_4_0 ~= "empty"

	require("chevron").setTargets(var_4_3)
end

function var_0_6.toQueue(arg_6_0)
	local var_6_0 = var_0_10.getQueue()

	if #var_6_0 == 0 then
		return false
	end

	local var_6_1, var_6_2 = require("chevron").pos()
	local var_6_3
	local var_6_4

	for iter_6_0, iter_6_1 in ipairs(var_6_0) do
		local var_6_5 = (iter_6_1.x - var_6_1)^2 + (iter_6_1.y - var_6_2)^2 + (iter_6_1.case == arg_6_0 and 0 or 1000000000000)

		if not var_6_4 or var_6_5 < var_6_4 then
			var_6_3, var_6_4 = iter_6_1, var_6_5
		end
	end

	require("chevron").select(var_6_3)

	return true
end

function var_0_6.toStall()
	if not var_0_2.shopUnlocked() then
		return false
	end

	local var_7_0 = require("tinshop")
	local var_7_1 = var_7_0.padHome() or var_7_0.caseAt(1)

	if not var_7_1 then
		return false
	end

	require("chevron").select(var_7_1)

	return true
end

function var_0_6.toggle()
	local var_8_0 = require("chevron")
	local var_8_1 = var_8_0.current()
	local var_8_2

	if var_8_1 and var_8_1.group == "stall" then
		var_8_2 = var_0_6.toQueue(var_8_1.id) or var_8_0.selectNearest(nil)
	else
		var_8_2 = var_0_6.toStall()
	end

	if var_8_2 then
		var_0_5.playSfx(var_0_5.sounds.btnHover, true)
	end
end

local function var_0_16(arg_9_0, arg_9_1)
	if var_0_10.getPhase() == "empty" and arg_9_1 then
		var_0_5.playSfx(var_0_5.sounds.btnClick, true)
		require("scenes").switch(arg_9_0, {
			back = "game"
		})
	end
end

function var_0_6.gamepadpressed(arg_10_0)
	if require("jumpscare").active() and arg_10_0 ~= "start" then
		return true
	end

	if require("sarduun").showing() and arg_10_0 ~= "start" then
		require("sarduun").gamepadpressed(arg_10_0)

		return true
	end

	if require("john").gamepadpressed(arg_10_0) then
		return true
	end

	if arg_10_0 == "start" then
		var_0_10.pause()

		return true
	end

	if arg_10_0 == "b" then
		local var_10_0 = require("devpanel")

		if var_10_0.enabled and var_10_0.open then
			var_10_0.open = false

			return true
		end

		if not var_0_10.putBack() and var_0_10.getPhase() == "empty" then
			var_0_10.pause()
		end

		return true
	end

	if (arg_10_0 == "a" or arg_10_0 == "x") and require("mrshrimp").advance() then
		return true
	end

	if (arg_10_0 == "dpup" or arg_10_0 == "dpdown") and require("mrshrimp").moveChoice(arg_10_0 == "dpup" and -1 or 1) then
		return true
	end

	if arg_10_0 == "x" then
		if var_0_10.getPhase() == "opened" and var_0_10.allRevealed() then
			var_0_11.keypressed("return")
		end

		return true
	end

	if arg_10_0 == "y" then
		if require("shark").trigger() then
			return true
		end

		if var_0_10.getPhase() == "empty" then
			var_0_6.toggle()
		end

		return true
	end

	if arg_10_0 == "leftshoulder" then
		var_0_16("catchlog", var_0_2.collectionUnlocked())

		return true
	end

	if arg_10_0 == "rightshoulder" then
		var_0_16("upgrades", var_0_2.upgradesUnlocked())

		return true
	end

	if arg_10_0 == "a" or arg_10_0 == "rt" then
		local var_10_1 = var_0_10.getPhase()

		return var_10_1 == "dragging" or var_10_1 == "growing" or var_10_1 == "popped"
	end

	return false
end

local function var_0_17(arg_11_0, arg_11_1)
	require("pointer").setPos(arg_11_0, arg_11_1)

	local var_11_0 = var_0_10.getMouse()

	var_11_0.x, var_11_0.y = arg_11_0, arg_11_1
end

local function var_0_18(arg_12_0, arg_12_1, arg_12_2)
	local var_12_0 = arg_12_1.gamepad()
	local var_12_1 = var_12_0:getGamepadAxis("leftx") or 0
	local var_12_2 = var_12_0:getGamepadAxis("lefty") or 0

	if arg_12_0.openType == "twist" then
		local var_12_3 = math.sqrt(var_12_1 * var_12_1 + var_12_2 * var_12_2)

		if var_12_3 > 0.35 then
			var_0_17(arg_12_0.x + var_12_1 / var_12_3 * var_0_7, arg_12_0.y + var_12_2 / var_12_3 * var_0_7)
		else
			var_0_17(arg_12_0.x, arg_12_0.y)
		end
	elseif math.abs(var_12_1) > 0.25 then
		arg_12_1.feedDelta(var_12_1 * var_0_8 * arg_12_2 * var_0_4.scale(), 0)
	end
end

local function var_0_19(arg_13_0, arg_13_1, arg_13_2)
	local var_13_0 = ((love.keyboard.isDown("right") or love.keyboard.isDown("d")) and 1 or 0) - ((love.keyboard.isDown("left") or love.keyboard.isDown("a")) and 1 or 0)

	if arg_13_0.openType == "twist" then
		if not arg_13_0.kbCrankAngle then
			local var_13_1, var_13_2 = require("pointer").pos()

			arg_13_0.kbCrankAngle = math.atan2(var_13_2 - arg_13_0.y, var_13_1 - arg_13_0.x)
		end

		arg_13_0.kbCrankAngle = arg_13_0.kbCrankAngle + var_13_0 * var_0_9 * arg_13_2

		var_0_17(arg_13_0.x + math.cos(arg_13_0.kbCrankAngle) * var_0_7, arg_13_0.y + math.sin(arg_13_0.kbCrankAngle) * var_0_7)
	elseif var_13_0 ~= 0 then
		arg_13_1.feedDelta(var_13_0 * var_0_8 * arg_13_2 * var_0_4.scale(), 0)
	end
end

function var_0_6.crankTick(arg_14_0)
	local var_14_0 = var_0_10.getPhase()
	local var_14_1 = var_0_10.getTin()
	local var_14_2 = require("input")

	if var_14_0 == "dragging" and var_14_1 and var_14_2.padActive() and var_14_2.gamepad() then
		var_0_18(var_14_1, var_14_2, arg_14_0)
	elseif var_14_0 == "dragging" and var_14_1 and var_14_2.mode() == "focus" then
		var_0_19(var_14_1, var_14_2, arg_14_0)
	elseif var_14_1 and var_14_1.kbCrankAngle then
		var_14_1.kbCrankAngle = nil
	end
end

function var_0_6.setHints()
	local var_15_0 = var_0_10.getPhase()
	local var_15_1 = var_0_10.getTin()
	local var_15_2 = require("i18n").t
	local var_15_3

	if var_15_0 == "empty" then
		var_15_3 = {
			{
				"dpad",
				var_15_2("hint.select")
			},
			{
				"a",
				var_15_2("bench.hint_use_buy")
			}
		}

		if var_0_2.shopUnlocked() then
			table.insert(var_15_3, {
				"y",
				var_15_2("bench.hint_jump")
			})
		end

		table.insert(var_15_3, {
			"start",
			var_15_2("bench.hint_menu")
		})
	elseif var_15_0 == "idle" then
		var_15_3 = {
			{
				"a",
				var_15_2("bench.hint_whack_grab")
			},
			{
				"b",
				var_15_2("bench.hint_put_back"),
				var_15_2("panel.key_bksp")
			}
		}
	elseif var_15_0 == "dragging" then
		local var_15_4 = var_15_1 and var_15_1.openType == "twist" and "bench.hint_crank" or "bench.hint_pull"

		var_15_3 = {
			{
				"ls",
				var_15_2(var_15_4),
				var_15_2("panel.key_hold_arrows")
			}
		}
	elseif var_15_0 == "opened" then
		local var_15_5 = var_0_10.getFishes()[1]

		if var_15_5 and var_15_5.isPickle then
			var_15_3 = {
				{
					"x",
					var_15_2("bench.hint_eat")
				},
				{
					"b",
					var_15_2("bench.hint_put_back"),
					var_15_2("panel.key_bksp")
				}
			}
		else
			var_15_3 = {
				{
					"dpad",
					var_15_2("hint.select")
				},
				{
					"a",
					var_15_2("bench.hint_flip")
				},
				{
					"x",
					var_15_2("bench.hint_sell")
				},
				{
					"b",
					var_15_2("bench.hint_put_back"),
					var_15_2("panel.key_bksp")
				}
			}
		end
	end

	if var_15_3 then
		require("glyphs").setHints(var_15_3)
	end
end

return var_0_6
