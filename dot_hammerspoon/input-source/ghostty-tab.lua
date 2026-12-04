local ghosttyControl = require("input-source.ghostty-control")

local bundleID = "com.mitchellh.ghostty"
local notifications = hs.axuielement.observer.notifications
local observer
local observedPID

local function selectedTab(appElement)
	local window = appElement.AXFocusedWindow
	if window then
		for _, child in ipairs(window.AXChildren or {}) do
			if child.AXRole == "AXTabGroup" then
				return child, child.AXValue
			end
		end
	end
end

local function watch(app)
	local pid = app:pid()
	if pid == observedPID then
		return
	end

	if observer then
		observer:stop()
	end

	local appElement = hs.axuielement.applicationElement(app)
	local previousGroup, previousTab = selectedTab(appElement)

	observer = hs.axuielement.observer.new(pid)
	observer:callback(function(_, element, notification)
		if notification == notifications.valueChanged and element.AXRole ~= "AXRadioButton" then
			return
		end

		local group, tab = selectedTab(appElement)
		if group == previousGroup and previousTab and tab and tab ~= previousTab then
			ghosttyControl.switchToEnglish()
		end
		previousGroup, previousTab = group, tab
	end)
	observer:addWatcher(appElement, notifications.valueChanged)
	observer:addWatcher(appElement, notifications.focusedWindowChanged)
	observer:start()
	observedPID = pid
end

local app = hs.application.get(bundleID)
if app then
	watch(app)
end

return hs.application.watcher.new(function(_, event, application)
	if event == hs.application.watcher.activated and application:bundleID() == bundleID then
		watch(application)
	end
end):start()
