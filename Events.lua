-- One frame fans game events out to addon handlers.

local ADDON, ns = ...

ns.Events = { counts = {} }
local Events = ns.Events

local frame = CreateFrame("Frame")
local listeners = {}

frame:SetScript("OnEvent", function(_, event, ...)
	local list = listeners[event]
	if not list then
		return
	end
	Events.counts[event] = (Events.counts[event] or 0) + 1
	for i = 1, #list do
		local ok, err = pcall(list[i], event, ...)
		if not ok then
			Events.lastError = tostring(err)
			geterrorhandler()(err)
		end
	end
end)

function Events:On(event, handler)
	if type(event) ~= "string" or type(handler) ~= "function" then
		return false
	end
	local list = listeners[event]
	if not list then
		local ok = pcall(frame.RegisterEvent, frame, event)
		if not ok then
			return false
		end
		list = {}
		listeners[event] = list
	end
	list[#list + 1] = handler
	return true
end

function Events:Off(event, handler)
	local list = listeners[event]
	if not list then
		return
	end
	if handler then
		for i = #list, 1, -1 do
			if list[i] == handler then
				table.remove(list, i)
			end
		end
	else
		wipe(list)
	end
	if #list == 0 then
		listeners[event] = nil
		frame:UnregisterEvent(event)
	end
end
