return {
	isWeb = love.system.getOS() == "Web",
	isSteamDeck = os.getenv("SteamDeck") ~= nil,
	isDev = (function()
		local var_1_0 = tostring(love.filesystem.getSource() or "")

		return not love.filesystem.isFused() and not var_1_0:match("%.love$")
	end)()
}
