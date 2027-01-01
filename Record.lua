-- The leveling record: time on each level and map, where the experience came from, and deaths. Kept from the day the addon came.

local ADDON, ns = ...

ns.Record = {}
local Record = ns.Record
local Compat = ns.Compat
local L = ns.L
local Skin = ns.Skin

local WIDTH = 340
local LEVELS, MAPS = 8, 4
local STEP = 5
-- Less time than this says nothing about the pace.
local ENOUGH = 300
local TOP_LEVEL = 60

local function book()
	local char = ns.char
	if not char then
		return nil
	end
	char.record = char.record or { levels = {}, maps = {} }
	return char.record
end

local function page(list, key)
	list[key] = list[key] or { time = 0, xp = 0 }
	return list[key]
end

-- The level the numbers go to. The game can tell the experience of a new level before the level itself.
local last
-- The level just finished: the quest that gave it is told a moment later.
local done
local MOMENT = 2

local function level()
	return math.max(ns:PlayerLevel(), last and last.level or 0)
end

local function current()
	local record = book()
	if not record then
		return nil
	end
	local now = level()
	local entry = record.levels[now]
	if not entry then
		entry = page(record.levels, now)
		-- Met in the middle of a level: what came before is not known.
		local have = Compat.LevelXP()
		if not last and (have or 0) > 0 then
			entry.part = true
		end
	end
	return entry, record
end

function Record:Tick(seconds)
	if ns:PlayerLevel() >= TOP_LEVEL or Compat.Call(UnitIsAFK, "player") == true then
		return
	end
	local entry, record = current()
	if not entry then
		return
	end
	entry.time = entry.time + seconds
	local mapId = not Compat.OnTaxi() and Compat.PlayerMap()
	if mapId then
		local map = page(record.maps, mapId)
		map.time = map.time + seconds
	end
end

local function long(seconds)
	local minutes = math.floor(seconds / 60 + 0.5)
	if minutes >= 60 then
		return L["%d h %d min"]:format(math.floor(minutes / 60), minutes % 60)
	end
	return L["%d min"]:format(minutes)
end

local function questShare(entry)
	return entry.xp > 0 and math.floor(math.min(1, (entry.quests or 0) / entry.xp) * 100 + 0.5) or nil
end

local function tellLevel(done)
	local record = book()
	local entry = record and record.levels[done]
	local share = entry and questShare(entry)
	if share and not entry.part and entry.time >= 60 and not ns.Reminders:IsOff("record") then
		ns:Print(L["Level %d took %s, %d%% of the XP from quests."]:format(done, long(entry.time), share))
	end
end

function Record:Gain()
	local have, need = Compat.LevelXP()
	if not ns.char then
		return
	end
	if not have then
		-- At the top the game counts no more. What the last level still needed was earned.
		if not last or ns:PlayerLevel() < TOP_LEVEL or last.level >= TOP_LEVEL then
			return
		end
		have, need = 0, 1
	end
	local entry, record = current()
	local before = last
	local now = level()
	if not before then
		last = { level = now, have = have, need = need }
		return
	end
	local gained = have - before.have
	local finished
	if gained < 0 or now > before.level then
		gained = before.need - before.have + have
		finished = before.level
		now = math.max(now, before.level + 1)
		entry = record.levels[before.level] or entry
	end
	last = { level = now, have = have, need = need }
	if gained > 0 then
		entry.xp = entry.xp + gained
		local mapId = Compat.PlayerMap()
		if mapId then
			local map = page(record.maps, mapId)
			map.xp = map.xp + gained
		end
	end
	if finished then
		done = { level = finished, at = GetTime() }
		-- The quest that gave the level may be told a moment later.
		if C_Timer and C_Timer.After then
			C_Timer.After(1, function() ns.Events.Try(tellLevel, finished) end)
		end
	end
	self:Refresh()
end

function Record:Quest(xp)
	xp = Compat.Number(xp)
	local entry, record = nil, nil
	if xp and xp > 0 then
		entry, record = current()
	end
	if entry and done and GetTime() - done.at <= MOMENT then
		entry = record.levels[done.level] or entry
	end
	done = nil
	if entry then
		entry.quests = (entry.quests or 0) + xp
	end
end

function Record:Death()
	local entry = current()
	if entry then
		entry.deaths = (entry.deaths or 0) + 1
	end
end

local function pace(entry)
	return entry.time >= ENOUGH and entry.xp > 0 and entry.xp / entry.time * 3600 or nil
end

local function round(xp)
	return math.floor(xp / 100 + 0.5) * 100
end

-- The line on top: this level so far, and when the next one comes at this pace.
function Record:Headline()
	local entry = current()
	if not entry or ns:PlayerLevel() >= TOP_LEVEL then
		return L["You are at the top. This is how you got there."]
	end
	local text = L["Level %d for %s."]:format(level(), long(entry.time))
	local speed = pace(entry)
	local have, need = Compat.LevelXP()
	if speed and need then
		text = text .. " " .. L["%d XP an hour, so about %s to level %d."]:format(round(speed), long((need - have) / speed * 3600), level() + 1)
	end
	return text
end

-- The latest levels first.
function Record:Levels()
	local record, list = book(), {}
	for number, entry in pairs(record and record.levels or {}) do
		if entry.time >= 60 then
			list[#list + 1] = { level = number, entry = entry }
		end
	end
	table.sort(list, function(a, b) return a.level > b.level end)
	return list
end

-- The maps with the most time.
function Record:Maps()
	local record, list = book(), {}
	for mapId, entry in pairs(record and record.maps or {}) do
		local name = entry.time >= ENOUGH and entry.xp > 0 and Compat.MapName(mapId)
		if name then
			list[#list + 1] = { name = name, entry = entry }
		end
	end
	table.sort(list, function(a, b)
		if a.entry.time ~= b.entry.time then
			return a.entry.time > b.entry.time
		end
		return a.name < b.name
	end)
	return list
end

local function levelNote(entry)
	local parts = {}
	local share = questShare(entry)
	if share then
		parts[#parts + 1] = L["%d%% from quests"]:format(share)
	end
	local deaths = entry.deaths or 0
	if deaths > 0 then
		parts[#parts + 1] = deaths == 1 and L["1 death"] or L["%d deaths"]:format(deaths)
	end
	if entry.part then
		parts[#parts + 1] = L["not from the start"]
	end
	return table.concat(parts, ", ")
end

local function makeRow(frame)
	local row = CreateFrame("Frame", nil, frame)
	row.time = Skin.Text(row, "body")
	row.time:SetPoint("TOPRIGHT", 0, 0)
	row.time:SetJustifyH("RIGHT")
	row.name = Skin.Text(row, "body")
	row.name:SetPoint("TOPLEFT", 0, 0)
	row.name:SetPoint("RIGHT", row.time, "LEFT", -8, 0)
	row.name:SetJustifyH("LEFT")
	row.name:SetWordWrap(false)
	row.note = Skin.Text(row, "caption")
	row.note:SetPoint("TOPLEFT", row.name, "BOTTOMLEFT", 0, -1)
	row.note:SetJustifyH("LEFT")
	row.note:SetWordWrap(false)
	row.bar = Skin.Bar(row, true)
	row.bar:SetPoint("BOTTOMLEFT", 0, 0)
	return row
end

function Record:Create()
	if self.frame then
		return
	end
	Skin.RetireOlder("TrailstoneRecord")
	local name = "TrailstoneRecord" .. Skin.VERSION
	local frame = CreateFrame("Frame", name, UIParent)
	frame:SetSize(WIDTH, 200)
	frame:SetClampedToScreen(true)
	frame:SetFrameStrata("DIALOG")
	frame:SetMovable(true)
	frame:EnableMouse(true)
	frame:RegisterForDrag("LeftButton")
	frame:SetScript("OnDragStart", frame.StartMoving)
	frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
	Skin.Panel(frame)
	Skin.Header(frame, L["Leveling record"])
	frame.head = Skin.Text(frame, "body")
	frame.head:SetPoint("TOPLEFT", 16, -44)
	frame.head:SetJustifyH("LEFT")
	frame.rows, frame.maps = {}, {}
	for i = 1, LEVELS do
		frame.rows[i] = makeRow(frame)
	end
	frame.mapTitle = Skin.Text(frame, "caption")
	frame.mapTitle:SetText(L["Maps with the most time"])
	for i = 1, MAPS do
		frame.maps[i] = makeRow(frame)
	end
	Skin.CloseOnEscape(name)
	frame:Hide()
	self.frame = frame
	ns:ApplyScale()
end

function Record:Refresh()
	local frame = self.frame
	if not frame or not frame:IsShown() then
		return
	end
	local wide = WIDTH - 32
	Skin.Ink(frame.head, "text")
	Skin.Ink(frame.mapTitle, "muted")
	frame.head:SetWidth(wide)
	frame.head:SetText(self:Headline())
	local y = 44 + Skin.TextHeight(frame.head, "body") + 12
	local height = Skin.Line("body") + Skin.Line("caption") + 6
	local function fill(rows, list, name, note)
		local longest = 1
		for i = 1, math.min(#rows, #list) do
			longest = math.max(longest, list[i].entry.time)
		end
		for i = 1, #rows do
			local row, item = rows[i], list[i]
			row:SetShown(item ~= nil)
			if item then
				Skin.Ink(row.name, "text")
				Skin.Ink(row.time, "text")
				Skin.Ink(row.note, "muted")
				row:SetSize(wide, height)
				row:ClearAllPoints()
				row:SetPoint("TOPLEFT", 16, -y)
				row.name:SetText(name(item))
				row.time:SetText(long(item.entry.time))
				row.note:SetText(note(item.entry))
				row.bar:Set(wide, item.entry.time / longest)
				y = y + height + 8
			end
		end
	end
	fill(frame.rows, self:Levels(), function(item) return L["Level %d"]:format(item.level) end, levelNote)
	local maps = self:Maps()
	frame.mapTitle:SetShown(#maps > 0)
	if #maps > 0 then
		y = y + 4
		frame.mapTitle:ClearAllPoints()
		frame.mapTitle:SetPoint("TOPLEFT", 16, -y)
		y = y + Skin.Line("caption") + 6
	end
	fill(frame.maps, maps, function(item) return item.name end, function(entry)
		return L["%d XP an hour"]:format(round(entry.xp / entry.time * 3600))
	end)
	frame:SetHeight(y + 8)
end

function Record:Toggle()
	self:Create()
	local frame = self.frame
	if frame:IsShown() then
		frame:Hide()
		return
	end
	frame:ClearAllPoints()
	local config = ns.Config.frame
	if config and config:IsShown() then
		frame:SetPoint("TOPRIGHT", config, "TOPLEFT", -8, 0)
	else
		frame:SetPoint("CENTER", UIParent, "CENTER", 0, 40)
	end
	frame:Show()
	self:Refresh()
end

function Record:Forget()
	last, done = nil, nil
end

local waited = 0
local clock = CreateFrame("Frame")
clock:SetScript("OnUpdate", function(_, elapsed)
	waited = waited + elapsed
	if waited >= STEP then
		-- A loading screen is one long frame, and no time on a level.
		local seconds = math.min(waited, STEP * 2)
		waited = 0
		ns.Events.Try(Record.Tick, Record, seconds)
	end
end)

ns.Events:On("PLAYER_LOGIN", function() Record:Gain() end)
ns.Events:On("PLAYER_XP_UPDATE", function(_, unit)
	if unit == nil or unit == "player" then
		Record:Gain()
	end
end)
ns.Events:On("PLAYER_LEVEL_UP", function()
	-- Only the last level ends without news of its experience.
	ns.Events.After(1, function()
		if ns:PlayerLevel() >= TOP_LEVEL then
			Record:Gain()
		end
	end)
end)
ns.Events:On("QUEST_TURNED_IN", function(_, _, xp) Record:Quest(xp) end)
ns.Events:On("PLAYER_DEAD", function() Record:Death() end)
