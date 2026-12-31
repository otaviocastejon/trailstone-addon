-- One frame fans game events out to addon handlers.

local ADDON, ns = ...

ns.Events = { counts = {} }
local Events = ns.Events

-- Every error is kept for the report, then goes on to the game's own handler.
local function onError(err)
	Events.lastError = tostring(err)
	geterrorhandler()(err)
end

function Events.Try(work, first, second)
	if first == nil then
		return xpcall(work, onError)
	end
	return xpcall(function() work(first, second) end, onError)
end

function Events.After(seconds, work)
	C_Timer.After(seconds, function() Events.Try(work) end)
end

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
			onError(err)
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
