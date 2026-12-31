-- One frame fans game events out to addon handlers.

local ADDON, ns = ...

ns.Events = { counts = {}, errors = {} }
local Events = ns.Events

local KEPT_ERRORS = 3
local seen = {}

-- The first errors are kept for the report, since later ones are often only their echo.
-- One that repeats many times a second is counted, and the game's own handler hears of it once.
local function onError(err)
	local text = tostring(err)
	local known = seen[text]
	if known then
		known.count = known.count + 1
		return
	end
	known = { text = text, count = 1, stack = debugstack and debugstack(2, 6, 0) or nil }
	seen[text] = known
	if #Events.errors < KEPT_ERRORS then
		Events.errors[#Events.errors + 1] = known
	else
		Events.moreErrors = (Events.moreErrors or 0) + 1
	end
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

-- xpcall takes no arguments in every Lua, so they wait here. They are read at once, so an event inside an event is safe.
local handler, count, args = nil, 0, {}
local function run()
	return handler(unpack(args, 1, count))
end
local function call(work, ...)
	handler, count, args = work, select("#", ...), { ... }
	xpcall(run, onError)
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
		call(list[i], event, ...)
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
