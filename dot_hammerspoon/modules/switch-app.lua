hs.hotkey.bind({ "ctrl" }, "1", function()
	hs.application.launchOrFocus("Aside")
end)

hs.hotkey.bind({ "ctrl" }, "2", function()
	hs.application.launchOrFocus("Ghostty")
end)

hs.hotkey.bind({ "ctrl" }, "3", function()
	hs.application.launchOrFocus("Claude") -- Claude Desktop
	-- hs.application.launchOrFocus("ChatGPT") -- ChatGPT Desktop
end)
