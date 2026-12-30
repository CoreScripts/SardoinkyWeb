local var_0_0 = {
	LANGUAGES = {
		{
			name = "ENGLISH",
			id = "en",
			steam = "english"
		},
		{
			name = "DEUTSCH",
			id = "de",
			steam = "german"
		},
		{
			name = "POLSKI",
			id = "pl",
			steam = "polish"
		},
		{
			name = "한국어",
			id = "ko",
			steam = "koreana"
		},
		{
			name = "简体中文",
			id = "zh_cn",
			steam = "schinese"
		}
	},
	FILES = {
		"ui",
		"bench",
		"stall",
		"catalog",
		"upgrades",
		"fish",
		"achievements"
	}
}
local var_0_1 = {}
local var_0_2 = "en"
local var_0_3 = {}
local var_0_4 = {}
local var_0_5 = {}

function var_0_0.fromSteam(arg_1_0)
	for iter_1_0, iter_1_1 in ipairs(var_0_0.LANGUAGES) do
		if iter_1_1.steam == arg_1_0 then
			return iter_1_1.id
		end
	end

	return nil
end

local function var_0_6(arg_2_0)
	local var_2_0 = {}
	local var_2_1 = false

	for iter_2_0, iter_2_1 in ipairs(var_0_0.FILES) do
		local var_2_2 = "lang." .. arg_2_0 .. "." .. iter_2_1
		local var_2_3, var_2_4 = pcall(require, var_2_2)

		if var_2_3 and type(var_2_4) == "table" then
			var_2_1 = true

			for iter_2_2, iter_2_3 in pairs(var_2_4) do
				if var_2_0[iter_2_2] ~= nil then
					print("[i18n] section " .. iter_2_2 .. " defined twice (" .. var_2_2 .. ")")
				end

				var_2_0[iter_2_2] = iter_2_3
			end
		elseif not var_2_3 and not tostring(var_2_4):find("not found", 1, true) then
			print("[i18n] couldn't load " .. var_2_2 .. ": " .. tostring(var_2_4))
		end
	end

	return var_2_1 and var_2_0 or false
end

local function var_0_7(arg_3_0)
	if var_0_1[arg_3_0] == nil then
		var_0_1[arg_3_0] = var_0_6(arg_3_0)
	end

	return var_0_1[arg_3_0] or nil
end

local function var_0_8(arg_4_0, arg_4_1)
	for iter_4_0 in arg_4_1:gmatch("[^.]+") do
		if type(arg_4_0) ~= "table" then
			return nil
		end

		arg_4_0 = arg_4_0[iter_4_0]
	end

	return arg_4_0
end

local function var_0_9(arg_5_0)
	local var_5_0 = var_0_5[arg_5_0]

	if var_5_0 == nil then
		var_5_0 = var_0_8(var_0_7(var_0_2), arg_5_0)

		if var_5_0 == nil and var_0_2 ~= "en" then
			var_5_0 = var_0_8(var_0_7("en"), arg_5_0)
		end

		local var_5_1 = var_0_5

		if var_5_0 == nil then
			-- block empty
		end

		var_5_1[arg_5_0] = var_5_0
	end

	return var_5_0 or nil
end

local function var_0_10(arg_6_0)
	if not var_0_3[arg_6_0] then
		var_0_3[arg_6_0] = true

		print("[i18n] missing key: " .. arg_6_0 .. " (" .. var_0_2 .. ")")
	end

	return require("platform").isDev and "?" .. arg_6_0 or arg_6_0
end

function var_0_0.set(arg_7_0)
	if not arg_7_0 or not var_0_7(arg_7_0) then
		arg_7_0 = "en"
	end

	var_0_2 = arg_7_0
	var_0_5 = {}

	for iter_7_0, iter_7_1 in ipairs(var_0_4) do
		iter_7_1(var_0_2)
	end
end

function var_0_0.current()
	return var_0_2
end

function var_0_0.onChange(arg_9_0)
	var_0_4[#var_0_4 + 1] = arg_9_0

	arg_9_0(var_0_2)
end

function var_0_0.t(arg_10_0, ...)
	local var_10_0 = var_0_9(arg_10_0)

	if type(var_10_0) ~= "string" then
		return var_0_10(arg_10_0)
	end

	if select("#", ...) > 0 then
		local var_10_1 = {
			...
		}

		var_10_0 = var_10_0:gsub("#(%d+)#", function(arg_11_0)
			local var_11_0 = var_10_1[tonumber(arg_11_0)]

			return var_11_0 ~= nil and tostring(var_11_0) or ""
		end)
	end

	return var_10_0
end

local function var_0_11(arg_12_0, arg_12_1)
	return arg_12_0 == "" and tostring(arg_12_1) or arg_12_0 .. "." .. tostring(arg_12_1)
end

local function var_0_12(arg_13_0)
	local var_13_0 = {}

	for iter_13_0 in arg_13_0:gmatch("#(%d+)#") do
		var_13_0[iter_13_0] = true
	end

	return var_13_0
end

local function var_0_13(arg_14_0, arg_14_1, arg_14_2, arg_14_3, arg_14_4)
	for iter_14_0, iter_14_1 in pairs(arg_14_0) do
		local var_14_0 = var_0_11(arg_14_2, iter_14_0)
		local var_14_1 = type(arg_14_1) == "table" and arg_14_1[iter_14_0] or nil

		if type(iter_14_1) == "table" then
			var_0_13(iter_14_1, var_14_1, var_14_0, arg_14_3, arg_14_4)
		elseif var_14_1 == nil then
			table.insert(arg_14_4, arg_14_3 .. ": missing " .. var_14_0)
		elseif type(iter_14_1) == "string" and type(var_14_1) == "string" then
			local var_14_2 = var_0_12(iter_14_1)
			local var_14_3 = var_0_12(var_14_1)

			for iter_14_2 in pairs(var_14_2) do
				if not var_14_3[iter_14_2] then
					table.insert(arg_14_4, arg_14_3 .. ": " .. var_14_0 .. " lacks #" .. iter_14_2 .. "#")
				end
			end

			for iter_14_3 in pairs(var_14_3) do
				if not var_14_2[iter_14_3] then
					table.insert(arg_14_4, arg_14_3 .. ": " .. var_14_0 .. " has extra #" .. iter_14_3 .. "#")
				end
			end
		end
	end
end

local function var_0_14(arg_15_0, arg_15_1, arg_15_2, arg_15_3, arg_15_4)
	for iter_15_0, iter_15_1 in pairs(arg_15_0) do
		local var_15_0 = var_0_11(arg_15_2, iter_15_0)
		local var_15_1 = type(arg_15_1) == "table" and arg_15_1[iter_15_0] or nil

		if var_15_1 == nil then
			table.insert(arg_15_4, arg_15_3 .. ": extra " .. var_15_0)
		elseif type(iter_15_1) == "table" then
			var_0_14(iter_15_1, var_15_1, var_15_0, arg_15_3, arg_15_4)
		end
	end
end

function var_0_0.audit()
	local var_16_0 = {}
	local var_16_1 = var_0_7("en") or {}

	for iter_16_0, iter_16_1 in ipairs(var_0_0.LANGUAGES) do
		if iter_16_1.id ~= "en" then
			local var_16_2 = var_0_7(iter_16_1.id)

			if not var_16_2 then
				table.insert(var_16_0, iter_16_1.id .. ": file missing or broken")
			else
				var_0_13(var_16_1, var_16_2, "", iter_16_1.id, var_16_0)
				var_0_14(var_16_2, var_16_1, "", iter_16_1.id, var_16_0)
			end
		end
	end

	table.sort(var_16_0)

	return var_16_0
end

local function var_0_15(arg_17_0, arg_17_1, arg_17_2, arg_17_3)
	local var_17_0 = arg_17_0 and arg_17_0[arg_17_1] and arg_17_0[arg_17_1][arg_17_2]

	if type(var_17_0) == "table" then
		var_17_0 = var_17_0[arg_17_3]
	elseif arg_17_3 ~= "name" then
		var_17_0 = nil
	end

	return type(var_17_0) == "string" and var_17_0 or nil
end

function var_0_0.field(arg_18_0, arg_18_1, arg_18_2, arg_18_3)
	return var_0_15(var_0_7(var_0_2), arg_18_0, arg_18_1, arg_18_2) or var_0_2 ~= "en" and var_0_15(var_0_7("en"), arg_18_0, arg_18_1, arg_18_2) or arg_18_3
end

function var_0_0.name(arg_19_0, arg_19_1, arg_19_2)
	return var_0_0.field(arg_19_0, arg_19_1, "name", arg_19_2) or arg_19_1
end

function var_0_0.bindList(arg_20_0, arg_20_1, arg_20_2, arg_20_3)
	arg_20_3 = arg_20_3 or "id"

	var_0_0.onChange(function()
		for iter_21_0, iter_21_1 in ipairs(arg_20_0) do
			local var_21_0 = iter_21_1[arg_20_3]

			if var_21_0 then
				for iter_21_2, iter_21_3 in ipairs(arg_20_2) do
					local var_21_1 = iter_21_3 .. "En"

					if iter_21_1[var_21_1] == nil then
						iter_21_1[var_21_1] = iter_21_1[iter_21_3] or false
					end

					local var_21_2 = iter_21_1[var_21_1] or nil
					local var_21_3 = var_0_0.field(arg_20_1, var_21_0, iter_21_3, var_21_2)

					if var_21_3 ~= nil then
						iter_21_1[iter_21_3] = var_21_3
					end
				end
			end
		end
	end)
end

return var_0_0
