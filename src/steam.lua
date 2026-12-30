local var_0_0 = {
	available = false
}
local var_0_1 = "4778330"
local var_0_2 = "https://store.steampowered.com/app/4778330/"

local function var_0_3()
	local var_1_0 = love.filesystem.getSource()
	local var_1_1 = love.filesystem.getSourceBaseDirectory()

	return {
		var_1_1,
		var_1_0 .. "/../steam/runtime"
	}
end

local function var_0_4()
	for iter_2_0, iter_2_1 in ipairs(var_0_3()) do
		package.cpath = package.cpath .. ";" .. iter_2_1 .. "/?.dll"
	end
end

local function var_0_5()
	local var_3_0, var_3_1 = pcall(require, "ffi")

	if not var_3_0 then
		return false
	end

	for iter_3_0, iter_3_1 in ipairs(var_0_3()) do
		if pcall(var_3_1.load, iter_3_1 .. "/steam_api64.dll", true) then
			return true
		end
	end

	return false
end

local function var_0_6()
	if os.getenv("SteamAppId") then
		return
	end

	local var_4_0, var_4_1 = pcall(require, "ffi")

	if not var_4_0 then
		return
	end

	pcall(function()
		var_4_1.cdef(" int _putenv(const char *envstring); ")
		var_4_1.C._putenv("SteamAppId=" .. var_0_1)
		var_4_1.C._putenv("SteamGameId=" .. var_0_1)
	end)
end

function var_0_0.init()
	if require("platform").isWeb then
		var_0_0.error = "web build"

		return false
	end

	var_0_4()
	var_0_6()
	var_0_5()

	local var_6_0, var_6_1 = pcall(require, "luasteam")

	if not var_6_0 then
		var_0_0.error = tostring(var_6_1)

		return false
	end

	local var_6_2, var_6_3 = pcall(var_6_1.Init)

	if not var_6_2 then
		var_0_0.error = tostring(var_6_3)

		return false
	end

	if var_6_3 == false then
		var_0_0.error = "Steam.Init() returned false"

		return false
	end

	var_0_0.lib = var_6_1
	var_0_0.available = true

	pcall(function()
		love.filesystem.write("netlog.txt", "")
	end)
	var_0_0.netInit()
	var_0_0.inputInit()
	var_0_0.supporterInit()
	var_0_0.initLeaderboard()

	return true
end

function var_0_0.update()
	if var_0_0.available then
		var_0_0.lib.RunCallbacks()
		var_0_0.inputPoll()
		var_0_0.flushStats()
		var_0_0.tierPump()
	end
end

local var_0_7 = {}
local var_0_8 = {}
local var_0_9
local var_0_10 = {}

local function var_0_11(arg_9_0)
	if arg_9_0 == nil then
		return nil
	end

	local var_9_0 = tostring(arg_9_0)
	local var_9_1 = var_9_0:match("(%d%d%d%d%d%d%d%d%d*)")

	if var_9_1 then
		var_9_0 = var_9_1
	end

	var_0_8[var_9_0] = arg_9_0

	return var_9_0
end

local function var_0_12(arg_10_0)
	local var_10_0 = var_0_0.lib and (var_0_0.lib.ParseUint64 or var_0_0.lib.parseUint64)

	if not var_10_0 then
		return nil
	end

	local var_10_1, var_10_2 = pcall(var_10_0, tostring(arg_10_0))

	if var_10_1 and var_10_2 ~= nil then
		return var_10_2
	end

	return nil
end

local function var_0_13(arg_11_0)
	local var_11_0 = var_0_8[arg_11_0]

	if type(var_11_0) == "userdata" then
		return var_11_0
	end

	local var_11_1 = var_0_12(arg_11_0)

	if var_11_1 then
		var_0_8[arg_11_0] = var_11_1

		return var_11_1
	end

	return var_11_0 or arg_11_0
end

local function var_0_14(arg_12_0)
	local var_12_0 = {
		arg_12_0
	}
	local var_12_1 = var_0_11(arg_12_0)

	if var_12_1 ~= arg_12_0 then
		var_12_0[#var_12_0 + 1] = var_12_1
	end

	if var_12_1:match("^%d+$") then
		local var_12_2, var_12_3 = pcall(function()
			return loadstring("return " .. var_12_1 .. "ULL")()
		end)

		if var_12_2 and var_12_3 ~= nil then
			var_12_0[#var_12_0 + 1] = var_12_3
		end
	end

	return var_12_0
end

local function var_0_15()
	return var_0_0.lib and (var_0_0.lib.Matchmaking or var_0_0.lib.matchmaking)
end

local function var_0_16()
	return var_0_0.lib and (var_0_0.lib.Networking or var_0_0.lib.networking)
end

local function var_0_17()
	return var_0_0.lib and (var_0_0.lib.Friends or var_0_0.lib.friends)
end

local function var_0_18()
	return var_0_0.lib and (var_0_0.lib.Utils or var_0_0.lib.utils)
end

local function var_0_19()
	local var_18_0 = var_0_15()

	return var_18_0 and var_18_0.k_ELobbyTypeFriendsOnly or var_0_0.lib and var_0_0.lib.k_ELobbyTypeFriendsOnly or 1
end

local var_0_20
local var_0_21

local function var_0_22(arg_19_0)
	if arg_19_0 then
		if not var_0_20 then
			local var_19_0 = var_0_16()

			var_0_20 = var_19_0 and var_19_0.k_EP2PSendReliable or var_0_0.lib and var_0_0.lib.k_EP2PSendReliable or 2
		end

		return var_0_20
	end

	if not var_0_21 then
		local var_19_1 = var_0_16()

		var_0_21 = var_19_1 and var_19_1.k_EP2PSendUnreliableNoDelay or var_0_0.lib and var_0_0.lib.k_EP2PSendUnreliableNoDelay or 1
	end

	return var_0_21
end

local var_0_23 = {
	lobby = {
		"m_ulSteamIDLobby",
		"m_steamIDLobby"
	},
	response = {
		"m_EChatRoomEnterResponse",
		"m_eChatRoomEnterResponse"
	},
	result = {
		"m_eResult"
	},
	userchanged = {
		"m_ulSteamIDUserChanged"
	},
	statechange = {
		"m_rgfChatMemberStateChange"
	},
	remote = {
		"m_steamIDRemote"
	},
	connect = {
		"m_rgchConnect"
	},
	friend = {
		"m_steamIDFriend"
	},
	user = {
		"m_steamID",
		"m_ulSteamID"
	},
	leaderboardfound = {
		"m_bLeaderboardFound"
	},
	steamleaderboard = {
		"m_hSteamLeaderboard"
	},
	leaderboardentries = {
		"m_hSteamLeaderboardEntries"
	},
	entrycount = {
		"m_cEntryCount"
	},
	steamiduser = {
		"m_steamIDUser"
	},
	score = {
		"m_nScore"
	},
	success = {
		"m_bSuccess"
	},
	cdetails = {
		"m_cDetails"
	},
	globalrank = {
		"m_nGlobalRank"
	},
	globalranknew = {
		"m_nGlobalRankNew"
	}
}

local function var_0_24(arg_20_0, arg_20_1)
	local var_20_0 = type(arg_20_0)

	if var_20_0 == "table" then
		for iter_20_0, iter_20_1 in pairs(arg_20_0) do
			if type(iter_20_0) == "string" and iter_20_0:lower():find(arg_20_1, 1, true) then
				return iter_20_1
			end
		end

		return nil
	end

	if var_20_0 == "userdata" then
		for iter_20_2, iter_20_3 in ipairs(var_0_23[arg_20_1] or {}) do
			local var_20_1, var_20_2 = pcall(function()
				return arg_20_0[iter_20_3]
			end)

			if var_20_1 and var_20_2 ~= nil then
				return var_20_2
			end
		end
	end

	return nil
end

local function var_0_25(arg_22_0)
	return type(arg_22_0) == "table" or type(arg_22_0) == "userdata"
end

local var_0_26 = {}

local function var_0_27(arg_23_0)
	print(arg_23_0)

	var_0_26[#var_0_26 + 1] = arg_23_0

	if #var_0_26 > 14 then
		table.remove(var_0_26, 1)
	end

	pcall(function()
		love.filesystem.append("netlog.txt", arg_23_0 .. "\n")
	end)
end

var_0_0.nlog = var_0_27

function var_0_0.netlogTail()
	return var_0_26
end

function var_0_0.netlogAll()
	local var_26_0 = love.filesystem.read("netlog.txt")

	if not var_26_0 or var_26_0 == "" then
		var_26_0 = table.concat(var_0_26, "\n")
	end

	return var_26_0
end

local var_0_28 = {}

local function var_0_29(arg_27_0, ...)
	if var_0_28[arg_27_0] then
		return
	end

	var_0_28[arg_27_0] = true

	local var_27_0 = {}

	for iter_27_0 = 1, select("#", ...) do
		local var_27_1 = select(iter_27_0, ...)

		if type(var_27_1) == "table" then
			local var_27_2 = {}

			for iter_27_1, iter_27_2 in pairs(var_27_1) do
				var_27_2[#var_27_2 + 1] = tostring(iter_27_1) .. "=" .. tostring(iter_27_2)
			end

			var_27_0[#var_27_0 + 1] = "{ " .. table.concat(var_27_2, ", ") .. " }"
		elseif type(var_27_1) == "userdata" then
			local var_27_3 = {}

			for iter_27_3, iter_27_4 in pairs(var_0_23) do
				for iter_27_5, iter_27_6 in ipairs(iter_27_4) do
					local var_27_4, var_27_5 = pcall(function()
						return var_27_1[iter_27_6]
					end)

					if var_27_4 and var_27_5 ~= nil then
						var_27_3[#var_27_3 + 1] = iter_27_6 .. "=" .. tostring(var_27_5)
					end
				end
			end

			var_27_0[#var_27_0 + 1] = "ud{ " .. table.concat(var_27_3, ", ") .. " }"
		else
			var_27_0[#var_27_0 + 1] = type(var_27_1) .. ":" .. tostring(var_27_1)
		end
	end

	var_0_27("[steam] " .. arg_27_0 .. "(" .. table.concat(var_27_0, " | ") .. ")")
end

function var_0_0.mpSupported()
	return var_0_0.available and var_0_15() ~= nil and var_0_16() ~= nil
end

local var_0_30

function var_0_0.myId()
	if not var_0_0.available then
		return "0"
	end

	if var_0_30 then
		return var_0_30
	end

	local var_30_0

	for iter_30_0, iter_30_1 in ipairs({
		function()
			return var_0_0.lib.User and var_0_0.lib.User.GetSteamID64()
		end,
		function()
			return var_0_0.lib.User and var_0_0.lib.User.GetSteamID()
		end,
		function()
			return var_0_0.lib.GetSteamID64()
		end,
		function()
			return var_0_0.lib.GetSteamID()
		end
	}) do
		local var_30_1, var_30_2 = pcall(iter_30_1)

		if var_30_1 and var_30_2 ~= nil then
			var_30_0 = var_30_2

			break
		end
	end

	if var_30_0 == nil then
		return "0"
	end

	var_0_30 = var_0_11(var_30_0)

	var_0_27("[steam] myId=" .. var_0_30)

	return var_0_30
end

local function var_0_31(arg_35_0)
	return type(arg_35_0) == "string" and arg_35_0 ~= "" and require("utf8").len(arg_35_0) ~= nil
end

local function var_0_32(arg_36_0, arg_36_1)
	if arg_36_0 and var_0_31(arg_36_1) then
		return arg_36_1
	end

	return require("i18n").t("common.player")
end

local var_0_33
local var_0_34 = {}

local function var_0_35(arg_37_0, arg_37_1)
	if var_0_33 == nil then
		var_0_33 = false

		pcall(function()
			var_0_33 = var_0_18().InitFilterText(0) == true
			var_0_18().OnFilterTextDictionaryChanged = function()
				var_0_34 = {}
			end
		end)
	end

	if not var_0_33 then
		return arg_37_1
	end

	local var_37_0 = var_0_34[arg_37_0]

	if var_37_0 and var_37_0.raw == arg_37_1 then
		return var_37_0.out
	end

	local var_37_1 = var_0_0.lib and var_0_0.lib.k_ETextFilteringContextName or 3
	local var_37_2, var_37_3, var_37_4 = pcall(function()
		return var_0_18().FilterText(var_37_1, var_0_13(arg_37_0), arg_37_1, math.min(#arg_37_1 * 3 + 1, 1024))
	end)

	if not var_37_2 then
		var_0_33 = false

		return arg_37_1
	end

	if not var_0_31(var_37_4) then
		var_37_4 = require("i18n").t("common.player")
	end

	var_0_34[arg_37_0] = {
		raw = arg_37_1,
		out = var_37_4
	}

	return var_37_4
end

function var_0_0.myName()
	if not var_0_0.available then
		return require("i18n").t("common.player")
	end

	return var_0_32(pcall(function()
		return var_0_17() and var_0_17().GetPersonaName()
	end))
end

function var_0_0.playerName(arg_43_0)
	if not var_0_0.available then
		return require("i18n").t("common.player")
	end

	local var_43_0, var_43_1 = pcall(function()
		return var_0_17() and var_0_17().GetFriendPersonaName(var_0_13(arg_43_0))
	end)

	if var_43_0 and var_0_31(var_43_1) and var_43_1 ~= "[unknown]" then
		return var_0_35(arg_43_0, var_43_1)
	end

	return nil
end

function var_0_0.personaName(arg_45_0)
	return var_0_0.playerName(arg_45_0) or require("i18n").t("common.player")
end

function var_0_0.netInit()
	if not var_0_0.mpSupported() then
		return
	end

	pcall(function()
		var_0_16().AllowP2PPacketRelay(true)
	end)
	pcall(function()
		var_0_15().OnLobbyCreated = function(arg_49_0, arg_49_1)
			var_0_29("OnLobbyCreated", arg_49_0, arg_49_1)

			local var_49_0 = var_0_25(arg_49_0) and var_0_24(arg_49_0, "result") or arg_49_0
			local var_49_1 = tonumber(var_49_0)

			var_0_7[#var_0_7 + 1] = {
				type = "lobby_created",
				ok = var_49_1 == nil or var_49_1 == 1
			}
		end
	end)
	pcall(function()
		var_0_15().OnLobbyEnter = function(arg_51_0, arg_51_1, arg_51_2, arg_51_3)
			var_0_29("OnLobbyEnter", arg_51_0, arg_51_1, arg_51_2, arg_51_3)

			local var_51_0
			local var_51_1

			if var_0_25(arg_51_0) then
				var_51_0 = var_0_24(arg_51_0, "lobby")
				var_51_1 = var_0_24(arg_51_0, "response")
			else
				var_51_0, var_51_1 = arg_51_0, arg_51_3
			end

			local var_51_2 = tonumber(var_51_1)
			local var_51_3 = (var_51_2 == nil or var_51_2 == 1) and var_51_0 ~= nil

			if var_51_3 then
				var_0_9 = var_51_0
			end

			var_0_7[#var_0_7 + 1] = {
				type = "lobby_joined",
				ok = var_51_3,
				lobby = var_0_11(var_51_0)
			}
		end
	end)
	pcall(function()
		var_0_15().OnLobbyChatUpdate = function(arg_53_0, arg_53_1, arg_53_2, arg_53_3)
			var_0_29("OnLobbyChatUpdate", arg_53_0, arg_53_1, arg_53_2, arg_53_3)

			local var_53_0
			local var_53_1

			if var_0_25(arg_53_0) then
				var_53_0 = var_0_24(arg_53_0, "userchanged")
				var_53_1 = var_0_24(arg_53_0, "statechange")
			else
				var_53_0, var_53_1 = arg_53_1, arg_53_3
			end

			var_0_7[#var_0_7 + 1] = {
				type = "member_change",
				id = var_0_11(var_53_0),
				entered = (tonumber(var_53_1) or 0) % 2 == 1
			}
		end
	end)
	pcall(function()
		var_0_17().OnGameLobbyJoinRequested = function(arg_55_0, arg_55_1)
			var_0_29("OnGameLobbyJoinRequested", arg_55_0, arg_55_1)

			local var_55_0 = var_0_25(arg_55_0) and var_0_24(arg_55_0, "lobby") or arg_55_0

			var_0_7[#var_0_7 + 1] = {
				type = "join_requested",
				lobby = var_0_11(var_55_0)
			}
		end
	end)
	pcall(function()
		var_0_16().OnP2PSessionRequest = function(arg_57_0)
			var_0_29("OnP2PSessionRequest", arg_57_0)

			local var_57_0 = var_0_25(arg_57_0) and var_0_24(arg_57_0, "remote") or arg_57_0

			var_0_7[#var_0_7 + 1] = {
				type = "p2p_request",
				id = var_0_11(var_57_0)
			}
		end
	end)
	pcall(function()
		var_0_17().OnAvatarImageLoaded = function(arg_59_0)
			local var_59_0 = var_0_24(arg_59_0, "user") or var_0_24(arg_59_0, "steamid")

			if var_59_0 ~= nil then
				var_0_10[var_0_11(var_59_0)] = nil
			else
				var_0_10 = {}
			end
		end
	end)
	pcall(function()
		(var_0_0.lib.Apps or var_0_0.lib.apps).OnNewUrlLaunchParameters = function()
			var_0_0.pollLaunchConnect()
		end
	end)
	pcall(function()
		var_0_17().OnGameRichPresenceJoinRequested = function(arg_63_0, arg_63_1)
			var_0_29("OnGameRichPresenceJoinRequested", arg_63_0, arg_63_1)

			local var_63_0 = var_0_25(arg_63_0) and var_0_24(arg_63_0, "connect") or arg_63_0
			local var_63_1 = type(var_63_0) == "string" and var_63_0:match("%+connect_lobby%s+(%S+)")

			if var_63_1 then
				var_0_7[#var_0_7 + 1] = {
					type = "join_requested",
					lobby = var_0_11(var_63_1)
				}
			end
		end
	end)
end

local function var_0_36(arg_64_0, arg_64_1)
	local var_64_0
	local var_64_1

	if var_0_25(arg_64_0) then
		var_64_0 = var_0_24(arg_64_0, "lobby")
		var_64_1 = tonumber(var_0_24(arg_64_0, "response")) or tonumber(var_0_24(arg_64_0, "result"))
	elseif arg_64_1 ~= nil and tonumber(arg_64_0) ~= nil and tostring(arg_64_0):len() < 6 then
		var_64_1, var_64_0 = tonumber(arg_64_0), arg_64_1
	else
		var_64_0, var_64_1 = arg_64_0, tonumber(arg_64_1)
	end

	local var_64_2 = (var_64_1 == nil or var_64_1 == 1) and var_64_0 ~= nil

	if var_64_2 then
		var_0_9 = var_64_0
	end

	var_0_7[#var_0_7 + 1] = {
		type = "lobby_joined",
		ok = var_64_2,
		lobby = var_0_11(var_64_0)
	}
end

function var_0_0.createLobby(arg_65_0)
	if not var_0_0.mpSupported() then
		return false
	end

	local var_65_0 = var_0_19()

	var_0_27("[steam] CreateLobby(type=" .. tostring(var_65_0) .. ", max=" .. tostring(arg_65_0) .. ")")

	local function var_65_1(arg_66_0, arg_66_1)
		var_0_29("CreateLobbyResult", arg_66_0, arg_66_1)

		if arg_66_1 == true then
			var_0_7[#var_0_7 + 1] = {
				ok = false,
				type = "lobby_created"
			}

			return
		end

		var_0_36(arg_66_0, arg_66_1)
	end

	local var_65_2 = pcall(function()
		var_0_15().CreateLobby(var_65_0, arg_65_0, var_65_1)
	end) or pcall(function()
		var_0_15().CreateLobby(var_65_0, arg_65_0)
	end)

	if not var_65_2 then
		var_0_27("[steam] CreateLobby call failed (binding shape?)")
	end

	return var_65_2
end

function var_0_0.joinLobby(arg_69_0)
	if not var_0_0.mpSupported() then
		return false
	end

	local var_69_0 = var_0_13(arg_69_0)

	var_0_27("[steam] JoinLobby arg " .. type(var_69_0) .. " " .. tostring(arg_69_0))

	local function var_69_1(arg_70_0, arg_70_1)
		var_0_29("JoinLobbyResult", arg_70_0, arg_70_1)

		if arg_70_1 == true then
			var_0_7[#var_0_7 + 1] = {
				ok = false,
				type = "lobby_joined"
			}

			return
		end

		var_0_36(arg_70_0, arg_70_1)
	end

	for iter_69_0, iter_69_1 in ipairs(var_0_14(var_69_0)) do
		if pcall(function()
			var_0_15().JoinLobby(iter_69_1, var_69_1)
		end) then
			return true
		end

		if pcall(function()
			var_0_15().JoinLobby(iter_69_1)
		end) then
			return true
		end

		var_0_27("[steam] JoinLobby(" .. type(iter_69_1) .. ") threw — next form")
	end

	var_0_27("[steam] JoinLobby: ALL forms failed")

	return false
end

function var_0_0.leaveLobby()
	if not var_0_0.available or var_0_9 == nil then
		return
	end

	pcall(function()
		var_0_15().LeaveLobby(var_0_9)
	end)

	var_0_9 = nil
end

function var_0_0.lobbyKey()
	return var_0_9 and var_0_11(var_0_9) or nil
end

function var_0_0.lobbyOwner()
	if var_0_9 == nil then
		return nil
	end

	local var_76_0, var_76_1 = pcall(function()
		return var_0_15().GetLobbyOwner(var_0_9)
	end)

	if not var_76_0 or var_76_1 == nil then
		return nil
	end

	local var_76_2 = var_0_11(var_76_1)

	if not var_76_2 or not var_76_2:match("^%d%d%d+") then
		return nil
	end

	return var_76_2
end

function var_0_0.lobbyMembers()
	local var_78_0 = {}

	if var_0_9 == nil then
		return var_78_0
	end

	local var_78_1
	local var_78_2, var_78_3 = pcall(function()
		return var_0_15().GetNumLobbyMembers(var_0_9)
	end)

	if var_78_2 and type(var_78_3) == "number" and var_78_3 > 0 then
		var_78_1 = var_78_3
	else
		for iter_78_0, iter_78_1 in ipairs(var_0_14(var_0_9)) do
			local var_78_4, var_78_5 = pcall(function()
				return var_0_15().GetNumLobbyMembers(iter_78_1)
			end)

			if var_78_4 and type(var_78_5) == "number" and var_78_5 > 0 then
				var_78_1 = var_78_5

				if var_0_9 ~= iter_78_1 then
					var_0_27("[steam] lobby id form adopted: " .. type(iter_78_1))

					var_0_8[var_0_11(var_0_9)] = iter_78_1
					var_0_9 = iter_78_1
				end

				break
			end

			if not var_0_28["numMembers_" .. type(iter_78_1)] then
				var_0_28["numMembers_" .. type(iter_78_1)] = true

				var_0_27("[steam] GetNumLobbyMembers(" .. type(iter_78_1) .. ") → ok=" .. tostring(var_78_4) .. " n=" .. tostring(var_78_5))
			end
		end
	end

	if not var_78_1 then
		return var_78_0
	end

	local var_78_6 = var_0_0.myId()
	local var_78_7 = {}

	for iter_78_2 = 0, var_78_1 do
		local var_78_8, var_78_9 = pcall(function()
			return var_0_15().GetLobbyMemberByIndex(var_0_9, iter_78_2)
		end)

		if var_78_8 and var_78_9 ~= nil then
			local var_78_10 = var_0_11(var_78_9)

			if var_78_10 ~= "0" and not var_78_7[var_78_10] then
				var_78_7[var_78_10] = true
				var_78_0[#var_78_0 + 1] = {
					id = var_78_10,
					name = var_78_10 == var_78_6 and var_0_0.myName() or var_0_0.personaName(var_78_10)
				}
			end
		end
	end

	if not var_0_28.members then
		var_0_28.members = true

		local var_78_11 = {}

		for iter_78_3, iter_78_4 in ipairs(var_78_0) do
			var_78_11[#var_78_11 + 1] = iter_78_4.id .. "/" .. iter_78_4.name
		end

		var_0_27("[steam] lobbyMembers n=" .. var_78_1 .. " → " .. table.concat(var_78_11, ", "))
	end

	return var_78_0
end

function var_0_0.setLobbyData(arg_82_0, arg_82_1)
	if var_0_9 == nil then
		return
	end

	pcall(function()
		var_0_15().SetLobbyData(var_0_9, arg_82_0, tostring(arg_82_1))
	end)
end

function var_0_0.getLobbyData(arg_84_0)
	if var_0_9 == nil then
		return ""
	end

	local var_84_0, var_84_1 = pcall(function()
		return var_0_15().GetLobbyData(var_0_9, arg_84_0)
	end)

	return var_84_0 and type(var_84_1) == "string" and var_84_1 or ""
end

function var_0_0.setMemberData(arg_86_0, arg_86_1)
	if var_0_9 == nil then
		return
	end

	pcall(function()
		var_0_15().SetLobbyMemberData(var_0_9, arg_86_0, tostring(arg_86_1))
	end)
end

function var_0_0.getMemberData(arg_88_0, arg_88_1)
	if var_0_9 == nil then
		return ""
	end

	local var_88_0, var_88_1 = pcall(function()
		return var_0_15().GetLobbyMemberData(var_0_9, var_0_13(arg_88_0), arg_88_1)
	end)

	return var_88_0 and type(var_88_1) == "string" and var_88_1 or ""
end

function var_0_0.overlayEnabled()
	if not var_0_0.available then
		return false
	end

	local var_90_0 = var_0_18()

	if not var_90_0 then
		return false
	end

	local var_90_1, var_90_2 = pcall(function()
		return var_90_0.IsOverlayEnabled()
	end)

	if not var_90_1 then
		var_90_1, var_90_2 = pcall(function()
			return var_90_0.isOverlayEnabled()
		end)
	end

	return var_90_1 and var_90_2 == true
end

function var_0_0.gameLanguage()
	if not var_0_0.available then
		return nil
	end

	local var_93_0, var_93_1 = pcall(function()
		return (var_0_0.lib.Apps or var_0_0.lib.apps).GetCurrentGameLanguage()
	end)

	if var_93_0 and type(var_93_1) == "string" and var_93_1 ~= "" then
		return var_93_1
	end

	local var_93_2, var_93_3 = pcall(function()
		return var_0_18().GetSteamUILanguage()
	end)
	local var_93_4 = var_93_3

	return var_93_2 and type(var_93_4) == "string" and var_93_4 ~= "" and var_93_4 or nil
end

local var_0_37
local var_0_38 = false

var_0_0.devSupporter = nil

local function var_0_39()
	var_0_38 = false

	if not var_0_0.available or not var_0_37 then
		return
	end

	local var_96_0, var_96_1 = pcall(function()
		return (var_0_0.lib.Apps or var_0_0.lib.apps).BIsDlcInstalled(var_0_37)
	end)

	var_0_38 = var_96_0 and (var_96_1 == true or (tonumber(var_96_1) or 0) ~= 0)
end

function var_0_0.supporterInit()
	var_0_39()
	pcall(function()
		(var_0_0.lib.Apps or var_0_0.lib.apps).OnDlcInstalled = function()
			var_0_39()
		end
	end)
end

function var_0_0.ownsSupporterPack()
	if var_0_0.devSupporter ~= nil then
		return var_0_0.devSupporter
	end

	return var_0_38
end

function var_0_0.inviteOverlay()
	if var_0_9 == nil then
		return false
	end

	local var_102_0 = var_0_0.overlayEnabled()

	if not var_0_28.invite then
		var_0_28.invite = true

		var_0_27("[steam] inviteOverlay: overlayEnabled=" .. tostring(var_102_0))
	end

	if not var_102_0 then
		return false
	end

	for iter_102_0, iter_102_1 in ipairs(var_0_14(var_0_9)) do
		pcall(function()
			var_0_17().ActivateGameOverlayInviteDialog(iter_102_1)
		end)
	end

	pcall(function()
		var_0_17().ActivateGameOverlayInviteDialogConnectString("+connect_lobby " .. var_0_11(var_0_9))
	end)

	return true
end

function var_0_0.openStorePage()
	if var_0_0.overlayEnabled() and pcall(function()
		var_0_17().ActivateGameOverlayToWebPage(var_0_2)
	end) then
		return
	end

	love.system.openURL(var_0_2)
end

function var_0_0.avatar(arg_107_0)
	if not var_0_0.available or not arg_107_0 then
		return nil
	end

	local var_107_0 = var_0_10[arg_107_0]

	if var_107_0 and var_107_0.img then
		return var_107_0.img
	end

	local var_107_1 = love.timer.getTime()

	if var_107_0 and var_107_0.t and var_107_1 - var_107_0.t < 1 then
		return nil
	end

	var_0_10[arg_107_0] = {
		t = var_107_1
	}

	local var_107_2 = var_0_13(arg_107_0)
	local var_107_3
	local var_107_4, var_107_5 = pcall(function()
		return var_0_17().GetMediumFriendAvatar(var_107_2)
	end)

	if var_107_4 and type(var_107_5) == "number" and var_107_5 > 0 then
		var_107_3 = var_107_5
	end

	if not var_107_3 then
		pcall(function()
			var_0_17().RequestUserInformation(var_107_2, false)
		end)

		return nil
	end

	local var_107_6
	local var_107_7
	local var_107_8, var_107_9, var_107_10, var_107_11 = pcall(function()
		return var_0_18().GetImageSize(var_107_3)
	end)

	if var_107_8 then
		if type(var_107_9) == "number" then
			var_107_6, var_107_7 = var_107_9, var_107_10
		elseif var_107_9 == true then
			var_107_6, var_107_7 = var_107_10, var_107_11
		end
	end

	if type(var_107_6) ~= "number" or type(var_107_7) ~= "number" or var_107_6 <= 0 or var_107_7 <= 0 then
		return nil
	end

	local var_107_12

	for iter_107_0, iter_107_1 in ipairs({
		function()
			return var_0_18().GetImageRGBA(var_107_3, var_107_6 * var_107_7 * 4)
		end,
		function()
			return var_0_18().GetImageRGBA(var_107_3)
		end
	}) do
		local var_107_13, var_107_14, var_107_15 = pcall(iter_107_1)

		if var_107_13 then
			if type(var_107_14) == "string" then
				var_107_12 = var_107_14

				break
			end

			if type(var_107_15) == "string" then
				var_107_12 = var_107_15

				break
			end
		end
	end

	if not var_107_12 or #var_107_12 < var_107_6 * var_107_7 * 4 then
		return nil
	end

	local var_107_16, var_107_17 = pcall(function()
		return love.graphics.newImage(love.image.newImageData(var_107_6, var_107_7, "rgba8", var_107_12))
	end)

	if not var_107_16 then
		return nil
	end

	var_0_10[arg_107_0] = {
		img = var_107_17
	}

	return var_107_17
end

function var_0_0.setConnect(arg_114_0)
	if not var_0_0.available then
		return
	end

	pcall(function()
		var_0_17().SetRichPresence("connect", arg_114_0 and "+connect_lobby " .. arg_114_0 or "")
	end)
end

function var_0_0.acceptP2P(arg_116_0)
	pcall(function()
		var_0_16().AcceptP2PSessionWithUser(var_0_13(arg_116_0))
	end)
end

function var_0_0.closeP2P(arg_118_0)
	pcall(function()
		var_0_16().CloseP2PSessionWithUser(var_0_13(arg_118_0))
	end)
end

local var_0_40

local function var_0_41(arg_120_0, arg_120_1, arg_120_2, arg_120_3)
	local var_120_0 = var_0_16()

	if arg_120_0 == 1 then
		return var_120_0.SendP2PPacket(arg_120_1, arg_120_2, arg_120_3)
	elseif arg_120_0 == 2 then
		return var_120_0.SendP2PPacket(arg_120_1, arg_120_2, arg_120_3, 0)
	elseif arg_120_0 == 3 then
		return var_120_0.SendP2PPacket(arg_120_1, arg_120_2, #arg_120_2, arg_120_3)
	else
		return var_120_0.SendP2PPacket(arg_120_1, arg_120_2, #arg_120_2, arg_120_3, 0)
	end
end

function var_0_0.p2pSend(arg_121_0, arg_121_1, arg_121_2)
	if not var_0_0.mpSupported() then
		return false
	end

	local var_121_0 = var_0_13(arg_121_0)
	local var_121_1 = var_0_22(arg_121_2)

	if var_0_40 then
		local var_121_2, var_121_3 = pcall(var_0_41, var_0_40, var_121_0, arg_121_1, var_121_1)

		return var_121_2 and var_121_3 ~= false
	end

	for iter_121_0 = 1, 4 do
		local var_121_4, var_121_5 = pcall(var_0_41, iter_121_0, var_121_0, arg_121_1, var_121_1)

		if var_121_4 and var_121_5 ~= false then
			var_0_40 = iter_121_0

			var_0_27("[steam] SendP2PPacket shape #" .. iter_121_0 .. " works")

			return true
		end

		if not var_0_28["sendfail" .. iter_121_0] then
			var_0_28["sendfail" .. iter_121_0] = true

			var_0_27("[steam] SendP2PPacket shape #" .. iter_121_0 .. " → " .. tostring(var_121_5))
		end
	end

	return false
end

local var_0_42 = {}
local var_0_43
local var_0_44
local var_0_45 = {
	function()
		return var_0_16().IsP2PPacketAvailable()
	end,
	function()
		return var_0_16().IsP2PPacketAvailable(0)
	end
}

local function var_0_46(arg_124_0, arg_124_1)
	local var_124_0 = var_0_16()

	if arg_124_0 == 1 then
		return var_124_0.ReadP2PPacket(arg_124_1 or 65536)
	elseif arg_124_0 == 2 then
		return var_124_0.ReadP2PPacket(arg_124_1 or 65536, 0)
	else
		return var_124_0.ReadP2PPacket()
	end
end

local function var_0_47(...)
	local var_125_0
	local var_125_1

	for iter_125_0 = 1, select("#", ...) do
		local var_125_2 = select(iter_125_0, ...)

		if var_125_0 == nil and type(var_125_2) == "string" then
			var_125_0 = var_125_2
		elseif var_125_1 == nil and type(var_125_2) == "userdata" then
			var_125_1 = var_125_2
		end
	end

	if var_125_1 == nil then
		for iter_125_1 = 1, select("#", ...) do
			local var_125_3 = select(iter_125_1, ...)

			if type(var_125_3) == "string" and var_125_3 ~= var_125_0 and var_125_3:match("^%d%d%d%d%d%d%d%d+$") then
				var_125_1 = var_125_3

				break
			end
		end
	end

	return var_125_0, var_125_1
end

function var_0_0.p2pPoll()
	if not var_0_0.mpSupported() then
		return var_0_42
	end

	local var_126_0

	for iter_126_0 = 1, 256 do
		local var_126_1
		local var_126_2

		if var_0_43 then
			local var_126_3, var_126_4, var_126_5 = pcall(var_0_45[var_0_43])

			if var_126_3 then
				var_126_1, var_126_2 = var_126_4, var_126_5
			end
		else
			for iter_126_1, iter_126_2 in ipairs(var_0_45) do
				local var_126_6, var_126_7, var_126_8 = pcall(iter_126_2)

				if var_126_6 then
					var_0_43 = iter_126_1
					var_126_1, var_126_2 = var_126_7, var_126_8

					break
				end
			end

			if not var_0_43 and not var_0_28.p2pavail then
				var_0_28.p2pavail = true

				var_0_27("[steam] IsP2PPacketAvailable failed both shapes")
			end
		end

		if not var_126_1 then
			break
		end

		local var_126_9
		local var_126_10
		local var_126_11
		local var_126_12
		local var_126_13
		local var_126_14

		if var_0_44 then
			local var_126_15
			local var_126_16, var_126_17, var_126_18, var_126_19, var_126_20, var_126_21 = pcall(var_0_46, var_0_44, var_126_2)

			var_126_14 = var_126_21
			var_126_13 = var_126_20
			var_126_12 = var_126_19
			var_126_11 = var_126_18
			var_126_10 = var_126_17
			var_126_9 = var_126_16 and (var_126_10 ~= nil or var_126_11 ~= nil or var_126_12 ~= nil or var_126_13 ~= nil)
		else
			for iter_126_3 = 1, 3 do
				local var_126_22
				local var_126_23, var_126_24, var_126_25, var_126_26, var_126_27, var_126_28 = pcall(var_0_46, iter_126_3, var_126_2)

				var_126_14 = var_126_28
				var_126_13 = var_126_27
				var_126_12 = var_126_26
				var_126_11 = var_126_25
				var_126_10 = var_126_24

				if var_126_23 and (var_126_10 ~= nil or var_126_11 ~= nil or var_126_12 ~= nil or var_126_13 ~= nil) then
					var_0_44, var_126_9 = iter_126_3, true

					break
				end
			end
		end

		if not var_126_9 then
			if not var_0_28.p2pread then
				var_0_28.p2pread = true

				var_0_27("[steam] ReadP2PPacket failed all shapes")
			end

			break
		end

		local var_126_29, var_126_30 = var_0_47(var_126_10, var_126_11, var_126_12, var_126_13, var_126_14)

		if var_126_29 and var_126_30 then
			if not var_0_28.p2pgot then
				var_0_28.p2pgot = true

				var_0_27("[steam] p2p recv OK (" .. #var_126_29 .. "B from " .. tostring(var_126_30) .. ")")
			end

			var_126_0 = var_126_0 or {}
			var_126_0[#var_126_0 + 1] = {
				from = var_0_11(var_126_30),
				data = var_126_29
			}
		else
			if not var_0_28.p2pshape then
				var_0_28.p2pshape = true

				var_0_27("[steam] p2p recv unhandled returns: " .. type(var_126_10) .. "/" .. type(var_126_11) .. "/" .. type(var_126_12) .. "/" .. type(var_126_13) .. "/" .. type(var_126_14) .. " (" .. tostring(var_126_10) .. "," .. tostring(var_126_12) .. "," .. tostring(var_126_13) .. ")")
			end

			break
		end
	end

	return var_126_0 or var_0_42
end

function var_0_0.pollNetEvents()
	if #var_0_7 == 0 then
		return var_0_7
	end

	local var_127_0 = var_0_7

	var_0_7 = {}

	return var_127_0
end

local var_0_48

local function var_0_49(arg_128_0)
	if type(arg_128_0) ~= "string" then
		return
	end

	local var_128_0 = arg_128_0:match("%+connect_lobby[%s=]+(%S+)")

	if var_128_0 then
		var_0_48 = var_128_0

		var_0_27("[steam] connect_lobby arg: " .. var_128_0)
	end
end

function var_0_0.setLaunchArgs(arg_129_0)
	for iter_129_0, iter_129_1 in ipairs(arg_129_0 or {}) do
		if iter_129_1 == "+connect_lobby" and arg_129_0[iter_129_0 + 1] then
			var_0_48 = tostring(arg_129_0[iter_129_0 + 1])

			var_0_27("[steam] connect_lobby argv: " .. var_0_48)
		else
			var_0_49(tostring(iter_129_1))
		end
	end

	var_0_0.pollLaunchConnect()
end

function var_0_0.pollLaunchConnect()
	if not var_0_0.available then
		return
	end

	pcall(function()
		local var_131_0 = var_0_0.lib.Apps or var_0_0.lib.apps

		if var_131_0 and var_131_0.GetLaunchCommandLine then
			var_0_49(var_131_0.GetLaunchCommandLine())
		end
	end)
end

function var_0_0.takeConnectLobby()
	local var_132_0 = var_0_48

	var_0_48 = nil

	return var_132_0
end

function var_0_0.shutdown()
	if var_0_0.available then
		var_0_0.flushStats()

		if var_0_0.lib.Input then
			pcall(function()
				var_0_0.lib.Input.Shutdown()
			end)
		end

		pcall(var_0_0.lib.Shutdown)

		var_0_0.available = false
	end
end

local var_0_50 = false
local var_0_51
local var_0_52 = 0
local var_0_53 = 0

function var_0_0.inputInit()
	if not var_0_0.available or not var_0_0.lib.Input then
		return
	end

	local var_135_0, var_135_1 = pcall(function()
		return var_0_0.lib.Input.Init(false)
	end)

	if not var_135_0 then
		var_135_0, var_135_1 = pcall(function()
			return var_0_0.lib.Input.Init()
		end)
	end

	var_0_50 = var_135_0 and var_135_1 ~= false
end

function var_0_0.inputPoll()
	if not var_0_50 then
		return
	end

	local var_138_0 = love.timer.getTime()

	if var_138_0 < var_0_53 then
		return
	end

	var_0_53 = var_138_0 + 2
	var_0_51 = nil

	pcall(function()
		var_0_0.lib.Input.RunFrame()
	end)

	local var_138_1, var_138_2 = pcall(function()
		return var_0_0.lib.Input.GetConnectedControllers()
	end)

	if var_138_1 and type(var_138_2) == "table" and var_138_2[1] then
		var_0_51 = var_138_2[1]

		local var_138_3, var_138_4 = pcall(function()
			return var_0_0.lib.Input.GetInputTypeForHandle(var_0_51)
		end)

		var_0_52 = var_138_3 and type(var_138_4) == "number" and var_138_4 or 0
	end
end

function var_0_0.inputType()
	if not var_0_51 then
		return nil
	end

	return var_0_52
end

function var_0_0.glyphPath(arg_143_0, arg_143_1)
	if not var_0_50 or not var_0_51 then
		return nil
	end

	local var_143_0, var_143_1 = pcall(function()
		return var_0_0.lib.Input.GetActionOriginFromXboxOrigin(var_0_51, arg_143_0)
	end)

	if not var_143_0 or type(var_143_1) ~= "number" or var_143_1 == 0 then
		return nil
	end

	local var_143_2, var_143_3 = pcall(function()
		return var_0_0.lib.Input.GetGlyphPNGForActionOrigin(var_143_1, arg_143_1 or 1, 0)
	end)

	if not var_143_2 or type(var_143_3) ~= "string" or #var_143_3 == 0 then
		return nil
	end

	return var_143_3
end

function var_0_0.setStatus(arg_146_0, arg_146_1)
	if not var_0_0.available then
		return
	end

	pcall(function()
		var_0_0.lib.Friends.SetRichPresence("status", arg_146_0)
		var_0_0.lib.Friends.SetRichPresence("steam_display", "#Status")

		if arg_146_1 then
			for iter_147_0, iter_147_1 in pairs(arg_146_1) do
				var_0_0.lib.Friends.SetRichPresence(iter_147_0, tostring(iter_147_1))
			end
		end
	end)
end

local var_0_54 = "worth1"
local var_0_55 = 120
local var_0_56 = 60
local var_0_57 = 30
local var_0_58 = 100
local var_0_59 = 8
local var_0_60
local var_0_61
local var_0_62
local var_0_63
local var_0_64 = -math.huge
local var_0_65
local var_0_66
local var_0_67
local var_0_68 = {
	global = {
		t = -math.huge
	},
	friends = {
		t = -math.huge
	}
}
local var_0_69
local var_0_70
local var_0_71 = 1000000000
local var_0_72 = 40000000
local var_0_73 = 2147483647

local function var_0_74(arg_148_0)
	arg_148_0 = tonumber(arg_148_0) or 0

	if arg_148_0 ~= arg_148_0 or arg_148_0 <= 0 then
		return 0
	end

	if arg_148_0 < var_0_71 then
		return math.floor(arg_148_0)
	end

	local var_148_0 = var_0_71 + math.floor((math.log10(arg_148_0) - 9) * var_0_72)

	return math.max(var_0_71, math.min(var_0_73, var_148_0))
end

local function var_0_75(arg_149_0)
	arg_149_0 = tonumber(arg_149_0) or 0

	if arg_149_0 ~= arg_149_0 or arg_149_0 <= 0 then
		return 0
	end

	if arg_149_0 < var_0_71 then
		return arg_149_0
	end

	return 10^(9 + (math.min(arg_149_0, var_0_73) - var_0_71) / var_0_72)
end

var_0_0.encodeCash, var_0_0.decodeCash = var_0_74, var_0_75

local function var_0_76()
	return var_0_0.lib and (var_0_0.lib.UserStats or var_0_0.lib.userStats)
end

local function var_0_77(arg_151_0, arg_151_1)
	local var_151_0 = var_0_76()

	return var_151_0 and var_151_0[arg_151_0] or var_0_0.lib and var_0_0.lib[arg_151_0] or arg_151_1
end

local function var_0_78(arg_152_0)
	return arg_152_0 == true or (tonumber(arg_152_0) or 0) ~= 0
end

local var_0_79 = {}

local function var_0_80(arg_153_0, arg_153_1)
	local var_153_0 = var_0_79[arg_153_0]

	if var_153_0 == false then
		return false
	end

	if var_153_0 then
		return (pcall(arg_153_1[var_153_0]))
	end

	for iter_153_0, iter_153_1 in ipairs(arg_153_1) do
		if pcall(iter_153_1) then
			var_0_79[arg_153_0] = iter_153_0

			return true
		end
	end

	var_0_79[arg_153_0] = false

	var_0_27("[steam] leaderboard " .. arg_153_0 .. ": no call shape fit")

	return false
end

local var_0_81 = {
	slices = {
		global = {
			t = -math.huge
		},
		friends = {
			t = -math.huge
		}
	}
}
local var_0_82
local var_0_83
local var_0_84

local function var_0_85(arg_154_0, arg_154_1)
	return arg_154_0 ~= nil and arg_154_1 ~= nil and tostring(arg_154_0) == tostring(arg_154_1)
end

local function var_0_86(arg_155_0)
	return var_0_81.handle ~= nil and var_0_85(var_0_24(arg_155_0, "steamleaderboard"), var_0_81.handle)
end

local function var_0_87(arg_156_0, arg_156_1)
	if var_0_81.finding then
		return var_0_82(arg_156_0, arg_156_1)
	end

	if var_0_60 ~= nil then
		return
	end

	var_0_29("LeaderboardFind", arg_156_0, arg_156_1)

	if not arg_156_1 and var_0_78(var_0_24(arg_156_0, "leaderboardfound")) then
		var_0_60 = var_0_24(arg_156_0, "steamleaderboard")
	end

	if var_0_60 == nil then
		var_0_61 = true
	end
end

local function var_0_88(arg_157_0, arg_157_1)
	if var_0_86(arg_157_0) then
		return var_0_83(arg_157_0, arg_157_1)
	end

	var_0_29("LeaderboardUpload", arg_157_0, arg_157_1)

	var_0_65 = nil

	if not arg_157_1 and var_0_78(var_0_24(arg_157_0, "success")) then
		var_0_63 = var_0_66

		local var_157_0 = tonumber(var_0_24(arg_157_0, "globalranknew"))

		if var_157_0 and var_157_0 > 0 then
			var_0_67 = var_157_0
		end
	end
end

local var_0_89

function var_0_0.initLeaderboard()
	local var_158_0 = var_0_76()

	if not var_0_0.available or not var_158_0 then
		var_0_61 = true

		return
	end

	var_0_62 = love.timer.getTime()

	for iter_158_0, iter_158_1 in pairs({
		OnLeaderboardFindResult = var_0_87,
		OnLeaderboardScoreUploaded = var_0_88,
		OnLeaderboardScoresDownloaded = function(...)
			return var_0_89(nil, ...)
		end
	}) do
		pcall(function()
			var_158_0[iter_158_0] = iter_158_1
		end)
	end

	local var_158_1 = var_0_77("k_ELeaderboardSortMethodDescending", 2)
	local var_158_2 = var_0_77("k_ELeaderboardDisplayTypeNumeric", 1)

	if not var_0_80("find", {
		function()
			var_158_0.FindOrCreateLeaderboard(var_0_54, var_158_1, var_158_2, var_0_87)
		end,
		function()
			var_158_0.FindOrCreateLeaderboard(var_0_54, "Descending", "Numeric", var_0_87)
		end,
		function()
			var_158_0.FindLeaderboard(var_0_54, var_0_87)
		end
	}) then
		var_0_61 = true
	end
end

function var_0_0.uploadWorth(arg_164_0, arg_164_1)
	if not var_0_60 then
		return
	end

	local var_164_0 = var_0_74(arg_164_0)
	local var_164_1 = love.timer.getTime()

	if var_164_0 == var_0_63 or var_164_1 - var_0_64 < var_0_55 then
		return
	end

	if var_0_65 and var_164_1 - var_0_65 < var_0_57 then
		return
	end

	local var_164_2 = var_0_76()
	local var_164_3 = var_0_77("k_ELeaderboardUploadScoreMethodForceUpdate", 2)
	local var_164_4 = arg_164_1 and arg_164_1(var_0_0.myId(), var_164_0) or {}

	var_0_64, var_0_65, var_0_66 = var_164_1, var_164_1, var_164_0

	if not var_0_80("upload", {
		function()
			var_164_2.UploadLeaderboardScore(var_0_60, var_164_3, var_164_0, var_164_4, #var_164_4, var_0_88)
		end
	}) then
		var_0_65 = nil
	end
end

function var_0_0.flushWorth(arg_166_0, arg_166_1)
	if not var_0_60 or var_0_74(arg_166_0) == var_0_63 then
		return
	end

	var_0_64, var_0_65 = -math.huge

	var_0_0.uploadWorth(arg_166_0, arg_166_1)
end

function var_0_0.myBoardRank()
	return var_0_67
end

local function var_0_90(arg_168_0, arg_168_1)
	local var_168_0 = {}

	if type(arg_168_0) ~= "table" then
		return var_168_0
	end

	local var_168_1 = rawget(arg_168_0, 0) ~= nil and 0 or 1

	arg_168_1 = math.min(tonumber(arg_168_1) or #arg_168_0 + 1 - var_168_1, var_0_59)

	for iter_168_0 = 1, arg_168_1 do
		local var_168_2 = tonumber(rawget(arg_168_0, var_168_1 + iter_168_0 - 1))

		if var_168_2 == nil then
			break
		end

		var_168_0[iter_168_0] = var_168_2
	end

	return var_168_0
end

local function var_0_91(arg_169_0)
	local var_169_0 = {}
	local var_169_1 = var_0_76()
	local var_169_2 = var_0_24(arg_169_0, "leaderboardentries")
	local var_169_3 = math.min(tonumber(var_0_24(arg_169_0, "entrycount")) or 0, var_0_58)

	for iter_169_0 = 0, var_169_3 - 1 do
		local var_169_4, var_169_5, var_169_6, var_169_7 = pcall(function()
			return var_169_1.GetDownloadedLeaderboardEntry(var_169_2, iter_169_0, var_0_59)
		end)

		if var_169_4 and var_169_5 ~= false and var_0_25(var_169_6) then
			var_169_0[#var_169_0 + 1] = {
				e = var_169_6,
				d = var_169_7
			}
		end
	end

	if var_169_3 > 0 and #var_169_0 == 0 then
		var_0_27("[steam] leaderboard entries: no read shape fit")
	end

	return var_169_0
end

function var_0_89(arg_171_0, arg_171_1, arg_171_2)
	if not arg_171_0 and var_0_86(arg_171_1) then
		return var_0_84(arg_171_1, arg_171_2)
	end

	var_0_29("LeaderboardDownload", arg_171_1, arg_171_2)

	arg_171_0 = arg_171_0 or var_0_69

	if arg_171_0 == var_0_69 then
		var_0_69, var_0_70 = nil
	end

	if not var_0_68[arg_171_0] or arg_171_2 or not var_0_25(arg_171_1) then
		return
	end

	local var_171_0 = {}
	local var_171_1 = var_0_0.myId()

	for iter_171_0, iter_171_1 in ipairs(var_0_91(arg_171_1)) do
		local var_171_2 = var_0_11(var_0_24(iter_171_1.e, "steamiduser"))

		if var_171_2 and var_171_2 ~= var_171_1 then
			local var_171_3 = tonumber(var_0_24(iter_171_1.e, "score")) or 0

			var_171_0[#var_171_0 + 1] = {
				id = var_171_2,
				score = var_171_3,
				worth = var_0_75(var_171_3),
				details = var_0_90(iter_171_1.d, var_0_24(iter_171_1.e, "cdetails"))
			}
		end
	end

	if var_171_0[1] then
		var_0_29("LeaderboardDetails", table.concat(var_171_0[1].details, ","))
	end

	local var_171_4 = var_0_68[arg_171_0]

	var_171_4.rows = var_171_0
	var_171_4.complete = arg_171_0 ~= "global" or (tonumber(var_0_24(arg_171_1, "entrycount")) or 0) < (var_171_4.top or 0)
end

function var_0_0.board(arg_172_0, arg_172_1)
	if not var_0_0.available or var_0_61 then
		return nil
	end

	local var_172_0 = love.timer.getTime()

	if not var_0_60 then
		if var_0_62 and var_172_0 - var_0_62 > var_0_57 then
			var_0_61 = true

			return nil
		end

		return false
	end

	local var_172_1 = var_0_68[arg_172_0]

	if var_172_0 - var_172_1.t >= var_0_56 and (not var_0_70 or not (var_172_0 - var_0_70 < var_0_57)) then
		local var_172_2 = var_0_76()
		local var_172_3 = arg_172_0 == "global"
		local var_172_4 = var_172_3 and var_0_77("k_ELeaderboardDataRequestGlobal", 0) or var_0_77("k_ELeaderboardDataRequestFriends", 2)
		local var_172_5 = var_172_3 and 1 or 0
		local var_172_6 = var_172_3 and arg_172_1 or 0

		local function var_172_7(arg_173_0, arg_173_1)
			return var_0_89(arg_172_0, arg_173_0, arg_173_1)
		end

		var_172_1.t, var_172_1.top, var_0_70, var_0_69 = var_172_0, arg_172_1, var_172_0, arg_172_0

		if not var_0_80("download", {
			function()
				var_172_2.DownloadLeaderboardEntries(var_0_60, var_172_4, var_172_5, var_172_6, var_172_7)
			end,
			function()
				var_172_2.DownloadLeaderboardEntries(var_0_60, var_172_3 and "Global" or "Friends", var_172_5, var_172_6, var_172_7)
			end
		}) then
			var_0_70, var_0_69 = nil
		end
	end

	if not var_172_1.rows then
		return false
	end

	return var_172_1.rows, var_172_1.complete
end

local var_0_92 = "tierlist1"
local var_0_93 = 64
local var_0_94 = 1000
local var_0_95 = 300

function var_0_82(arg_176_0, arg_176_1)
	if not var_0_81.finding then
		return
	end

	var_0_81.finding = nil

	var_0_29("TierFind", arg_176_0, arg_176_1)

	if not arg_176_1 and var_0_78(var_0_24(arg_176_0, "leaderboardfound")) then
		var_0_81.handle = var_0_24(arg_176_0, "steamleaderboard")
	end

	if var_0_81.handle == nil then
		var_0_81.missing = true
	end
end

function var_0_83(arg_177_0, arg_177_1)
	var_0_29("TierUpload", arg_177_0, arg_177_1)

	var_0_81.upBusy = nil

	if not arg_177_1 and var_0_78(var_0_24(arg_177_0, "success")) then
		var_0_81.uploaded = true
	end
end

function var_0_84(arg_178_0, arg_178_1, arg_178_2)
	var_0_29("TierDownload", arg_178_0, arg_178_1)

	arg_178_2 = arg_178_2 or var_0_81.fetchKind

	if arg_178_2 == var_0_81.fetchKind then
		var_0_81.fetchKind, var_0_81.fetchBusy = nil
	end

	local var_178_0 = var_0_81.slices[arg_178_2]

	if not var_178_0 or arg_178_1 or not var_0_25(arg_178_0) then
		return
	end

	local var_178_1 = var_0_76()
	local var_178_2 = var_0_0.myId()
	local var_178_3 = var_0_24(arg_178_0, "leaderboardentries")
	local var_178_4 = math.min(tonumber(var_0_24(arg_178_0, "entrycount")) or 0, var_0_94)
	local var_178_5 = {}

	for iter_178_0 = 0, var_178_4 - 1 do
		local var_178_6, var_178_7, var_178_8, var_178_9 = pcall(function()
			return var_178_1.GetDownloadedLeaderboardEntry(var_178_3, iter_178_0, var_0_93)
		end)

		if var_178_6 and var_178_7 ~= false and var_0_25(var_178_8) then
			local var_178_10 = var_0_11(var_0_24(var_178_8, "steamiduser"))

			if var_178_10 and var_178_10 ~= var_178_2 then
				local var_178_11 = var_0_24(var_178_8, "cdetails")
				local var_178_12 = {}

				if type(var_178_9) == "table" then
					local var_178_13 = rawget(var_178_9, 0) ~= nil and 0 or 1
					local var_178_14 = math.min(tonumber(var_178_11) or #var_178_9 + 1 - var_178_13, var_0_93)

					for iter_178_1 = 1, var_178_14 do
						local var_178_15 = tonumber(rawget(var_178_9, var_178_13 + iter_178_1 - 1))

						if var_178_15 == nil then
							break
						end

						var_178_12[iter_178_1] = var_178_15
					end
				end

				var_178_5[#var_178_5 + 1] = var_178_12
			end
		end
	end

	var_178_0.rows = var_178_5
end

local function var_0_96()
	if var_0_81.handle or var_0_81.missing or var_0_81.finding then
		return
	end

	if not var_0_0.available or not var_0_76() then
		var_0_81.missing = true

		return
	end

	if not var_0_60 then
		if var_0_61 then
			var_0_81.missing = true
		end

		return
	end

	local var_180_0 = var_0_76()
	local var_180_1 = var_0_77("k_ELeaderboardSortMethodDescending", 2)
	local var_180_2 = var_0_77("k_ELeaderboardDisplayTypeNumeric", 1)

	var_0_81.finding = love.timer.getTime()

	if not var_0_80("tierfind", {
		function()
			var_180_0.FindOrCreateLeaderboard(var_0_92, var_180_1, var_180_2, var_0_82)
		end,
		function()
			var_180_0.FindOrCreateLeaderboard(var_0_92, "Descending", "Numeric", var_0_82)
		end
	}) then
		var_0_81.finding, var_0_81.missing = nil, true
	end
end

local function var_0_97(arg_183_0, arg_183_1)
	local var_183_0 = var_0_76()
	local var_183_1 = var_0_77("k_ELeaderboardUploadScoreMethodForceUpdate", 2)

	var_0_81.upBusy, var_0_81.uploaded = (love.timer.getTime())

	if not var_0_80("tierupload", {
		function()
			var_183_0.UploadLeaderboardScore(var_0_81.handle, var_183_1, arg_183_0, arg_183_1, #arg_183_1, var_0_83)
		end
	}) then
		var_0_81.upBusy = nil
	end
end

function var_0_0.tierPump()
	local var_185_0 = love.timer.getTime()

	if var_0_81.finding and var_185_0 - var_0_81.finding > var_0_57 then
		var_0_81.finding, var_0_81.missing = nil, true
	end

	if var_0_81.upBusy and var_185_0 - var_0_81.upBusy > var_0_57 then
		var_0_81.upBusy = nil
	end

	if var_0_81.fetchBusy and var_185_0 - var_0_81.fetchBusy > var_0_57 then
		var_0_81.fetchBusy, var_0_81.fetchKind = nil
	end

	if var_0_81.pending and var_0_81.handle and not var_0_81.upBusy then
		local var_185_1 = var_0_81.pending

		var_0_81.pending = nil

		var_0_97(var_185_1[1], var_185_1[2])
	end
end

function var_0_0.uploadTierVote(arg_186_0, arg_186_1)
	var_0_96()

	if var_0_81.missing then
		return false
	end

	var_0_81.pending = {
		arg_186_0,
		arg_186_1
	}

	for iter_186_0, iter_186_1 in pairs(var_0_81.slices) do
		iter_186_1.t = -math.huge
	end

	var_0_0.tierPump()

	return true
end

function var_0_0.tierVotes(arg_187_0)
	var_0_96()

	if var_0_81.missing then
		return nil
	end

	if not var_0_81.handle then
		return false
	end

	arg_187_0 = arg_187_0 == "friends" and "friends" or "global"

	local var_187_0 = var_0_81.slices[arg_187_0]
	local var_187_1 = love.timer.getTime()

	if not var_0_81.fetchBusy and var_187_1 - var_187_0.t >= var_0_95 then
		local var_187_2 = var_0_76()
		local var_187_3 = arg_187_0 == "global"
		local var_187_4 = var_187_3 and var_0_77("k_ELeaderboardDataRequestGlobal", 0) or var_0_77("k_ELeaderboardDataRequestFriends", 2)
		local var_187_5 = var_187_3 and 1 or 0
		local var_187_6 = var_187_3 and var_0_94 or 0

		local function var_187_7(arg_188_0, arg_188_1)
			return var_0_84(arg_188_0, arg_188_1, arg_187_0)
		end

		var_187_0.t, var_0_81.fetchBusy, var_0_81.fetchKind = var_187_1, var_187_1, arg_187_0

		if not var_0_80("tierdownload", {
			function()
				var_187_2.DownloadLeaderboardEntries(var_0_81.handle, var_187_4, var_187_5, var_187_6, var_187_7)
			end,
			function()
				var_187_2.DownloadLeaderboardEntries(var_0_81.handle, var_187_3 and "Global" or "Friends", var_187_5, var_187_6, var_187_7)
			end
		}) then
			var_0_81.fetchBusy, var_0_81.fetchKind = nil
		end
	end

	if not var_187_0.rows then
		return false
	end

	return var_187_0.rows
end

local var_0_98 = false
local var_0_99 = {}

function var_0_0.setAchievement(arg_191_0)
	if not var_0_0.available or type(arg_191_0) ~= "string" or arg_191_0 == "" then
		return false
	end

	local var_191_0 = var_0_76()

	if not var_191_0 then
		return false
	end

	local var_191_1, var_191_2 = pcall(var_191_0.SetAchievement, arg_191_0)

	if var_191_1 and var_191_2 ~= false then
		var_0_98 = true

		return true
	end

	if not var_0_99[arg_191_0] then
		var_0_99[arg_191_0] = true

		var_0_27("[steam] SetAchievement(" .. arg_191_0 .. ") refused: " .. tostring(var_191_2))
	end

	return false
end

function var_0_0.checkAchievements(arg_192_0)
	local var_192_0 = var_0_76()

	if not var_0_0.available or not var_192_0 then
		return
	end

	pcall(function()
		function var_192_0.OnUserStatsStored(arg_194_0)
			var_0_29("UserStatsStored", arg_194_0)
		end
	end)

	local var_192_1, var_192_2 = pcall(var_192_0.GetNumAchievements)
	local var_192_3 = {}

	for iter_192_0, iter_192_1 in ipairs(arg_192_0) do
		local var_192_4, var_192_5 = pcall(var_192_0.GetAchievement, iter_192_1)

		if not var_192_4 or var_192_5 == false then
			var_192_3[#var_192_3 + 1] = iter_192_1
		end
	end

	var_0_27(("[steam] achievements: %s in Steam's schema, %d of %d ids unknown%s"):format(var_192_1 and tostring(var_192_2) or "?", #var_192_3, #arg_192_0, #var_192_3 > 0 and ": " .. table.concat(var_192_3, ", ") or ""))
end

function var_0_0.flushStats()
	if not var_0_98 or not var_0_0.available then
		return
	end

	var_0_98 = false

	local var_195_0 = var_0_76()

	if var_195_0 then
		pcall(function()
			var_195_0.StoreStats()
		end)
	end
end

return var_0_0
