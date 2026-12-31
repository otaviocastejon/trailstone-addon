-- A small stand-in for the game client, enough to load Trailstone and drive its quest logic.

local Client = {
	level = 1, race = "Human", raceFile = "Human", class = "Warrior", classFile = "WARRIOR",
	faction = "Alliance", map = 1429, x = 0.48, y = 0.42,
	done = {}, log = {}, chat = {}, errors = {}, frames = {}, timers = {}, calls = 0,
}

-- Some standalone interpreters return no value from a failed match; the game returns nil.
local rawtonumber = tonumber
function tonumber(v, base) if v == nil then return nil end if base then return rawtonumber(v, base) end return rawtonumber(v) end

-- The folder of this file, so any test can be run from anywhere.
local here = debug and debug.getinfo and debug.getinfo(1, "S").source:match("^@(.*)client%.lua$") or (arg and arg[1] or ".") .. "/tests/"
local Screen = dofile(here .. "screen.lua")
Screen.start(Client, 1920, 1080)
Client.Screen = Screen
local newFrame = Screen.new

function wipe(t) for k in pairs(t) do t[k] = nil end return t end
table.wipe = wipe
function CreateFrame(kind, name, parent, template)
	local frame = newFrame(kind, name, parent)
	if template == "BackdropTemplate" then
		function frame:SetBackdrop(art) self.backdrop = art end
		function frame:SetBackdropBorderColor(...) self.rim = { ... } end
	elseif template then
		error("no such template: " .. tostring(template), 2)
	end
	return frame
end
function CreateFont(name) return newFrame("Font", name) end
for _, name in ipairs({ "GameFontNormal", "GameFontHighlight" }) do newFrame("Font", name):SetFont("Fonts\\FRIZQT__.TTF", 12) end
function GetCursorPosition() return 0, 0 end
UIParent = newFrame("Frame", "UIParent")
UIParent.root = Screen.whole
Minimap = newFrame("Frame", "Minimap", UIParent)
Minimap:SetSize(140, 140)
Minimap:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -20, -20)
GameTooltip = newFrame("GameTooltip", "GameTooltip")
DEFAULT_CHAT_FRAME = { AddMessage = function(_, m) Client.chat[#Client.chat + 1] = m end }
SlashCmdList = {}
UISpecialFrames = {}
STANDARD_TEXT_FONT = "Fonts\\FRIZQT__.TTF"
function geterrorhandler() return function(e) Client.errors[#Client.errors + 1] = tostring(e) end end
-- Errors no longer stop a test by themselves, so one nobody looked at fails it here.
-- A test that causes an error on purpose empties Client.errors after checking it.
local exit = os.exit
function os.exit(code, ...)
	if #Client.errors > 0 and (code == nil or code == 0) then
		print("FAIL  an error in the addon: " .. Client.errors[1])
		code = 1
	end
	return exit(code or 0, ...)
end
function GetTime() Client.clock = (Client.clock or 0) + 0.001 return Client.clock end
function InCombatLockdown() return Client.combat or false end
function UnitName() return "Testername" end
function UnitLevel() return Client.level end
function UnitXP() return Client.xp or 0 end
function UnitXPMax() return 1000 end
function UnitRace() return Client.race, Client.raceFile end
function UnitClass() return Client.class, Client.classFile end
function UnitFactionGroup() return Client.faction, Client.faction end
function GetPlayerFacing() return Client.facing or 0 end
function CreateVector2D(x, y) return { x = x, y = y } end
C_Timer = { After = function(_, fn) Client.timers[#Client.timers + 1] = fn end }
C_Map = {
	GetBestMapForUnit = function() return Client.map end,
	GetPlayerMapPosition = function(id) if id == Client.map then return { x = Client.x, y = Client.y } end end,
	GetWorldPosFromMapPos = function(id, v) return id, { x = -v.y * 4000, y = -v.x * 4000 } end,
	GetMapInfo = function(id) return { name = "Map " .. id, parentMapID = 0, mapID = id } end,
}
C_QuestLog = {
	GetNumQuestLogEntries = function() return #Client.log end,
	GetInfo = function(i) local q = Client.log[i] return q and { questID = q.id, title = "Quest " .. q.id, isHeader = false } end,
	IsOnQuest = function(id) Client.calls = Client.calls + 1 for _, q in ipairs(Client.log) do if q.id == id then return true end end return false end,
	IsQuestFlaggedCompleted = function(id) Client.calls = Client.calls + 1 return Client.done[id] or false end,
	ReadyForTurnIn = function(id) for _, q in ipairs(Client.log) do if q.id == id then return q.ready or false end end return false end,
	IsFailed = function(id) for _, q in ipairs(Client.log) do if q.id == id then return q.failed or false end end return false end,
	GetQuestTimers = function() local list = {} for _, q in ipairs(Client.log) do if q.seconds then list[#list + 1] = { questID = q.id, questTimer = q.seconds } end end return list end,
	GetQuestObjectives = function() return nil end,
	GetTitleForQuestID = function(id) return "Quest " .. id end,
}

function Client:Fire(event, ...)
	for i = 1, #self.frames do
		local f = self.frames[i]
		if f.events[event] and f.scripts.OnEvent then f.scripts.OnEvent(f, event, ...) end
	end
	self:Flush()
end

function Client:Flush()
	local guard = 0
	while #self.timers > 0 and guard < 50 do
		guard = guard + 1
		local list = self.timers
		self.timers = {}
		for i = 1, #list do list[i]() end
	end
end

function Client:Accept(id, ready) self.log[#self.log + 1] = { id = id, ready = ready } self:Fire("QUEST_ACCEPTED", id) end
function Client:Finish(id) for _, q in ipairs(self.log) do if q.id == id then q.ready = true end end self:Fire("QUEST_LOG_UPDATE") end
function Client:TurnIn(id)
	for i = #self.log, 1, -1 do if self.log[i].id == id then table.remove(self.log, i) end end
	self.done[id] = true
	self:Fire("QUEST_TURNED_IN", id)
end

function Client:Load(root)
	local ns = {}
	local toc = assert(io.open(root .. "/Trailstone.toc", "r"))
	for line in toc:lines() do
		line = line:gsub("\r", ""):gsub("^\239\187\191", "")
		if line ~= "" and line:sub(1, 1) ~= "#" then
			local path = root .. "/" .. line:gsub("\\", "/")
			local chunk, err = loadfile(path)
			if not chunk then error("does not compile: " .. path .. "\n" .. tostring(err), 0) end
			chunk("Trailstone", ns)
		end
	end
	toc:close()
	return ns
end

return Client
