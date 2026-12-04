local ghosttyControl = require("input-source.ghostty-control")

local configDir = os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")
local socketPath = configDir .. "/herdr/herdr.sock"
local subscription = hs.json.encode({
	id = "input-source",
	method = "events.subscribe",
	params = { subscriptions = { { type = "pane.focused" } } },
})

local socket = hs.socket.new()
socket:setCallback(function(line)
	socket:read("\n")
	local message = hs.json.decode(line)
	if message and message.event == "pane_focused" then
		ghosttyControl.switchToEnglish()
	end
end)

local function connect()
	if not socket:connected() and hs.fs.attributes(socketPath, "mode") == "socket" then
		socket:connect(socketPath, function()
			socket:write(subscription .. "\n")
			socket:read("\n")
		end)
	end
end

connect()
return hs.timer.doEvery(2, connect)
