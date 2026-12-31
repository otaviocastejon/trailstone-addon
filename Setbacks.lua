-- Quests that failed, and quests that run against the clock.

local ADDON, ns = ...

ns.Setbacks = { deadlines = {}, elapsed = 0 }
local Setbacks = ns.Setbacks
local Compat = ns.Compat
local L = ns.L

-- A longer timer leaves room for the rest of the route.
local RUSH = 3600
local QUEST_ICON = "Interface\\Icons\\INV_Misc_PocketWatch_01"
local FAILED_ICON = "Interface\\Icons\\Ability_Creature_Cursed_02"

-- Read together with the quest log. A failed quest stays noted after it is abandoned, until it is taken again.
function Setbacks:Read(quest)
	wipe(quest.failed)
	wipe(self.deadlines)
	local noted = ns.char and ns.char.failed
	for questId in pairs(quest.inLog) do
		if Compat.QuestFailed(questId) then
			quest.failed[questId] = true
			quest.complete[questId] = false
			if ns.char then
				noted = noted or {}
				ns.char.failed = noted
				noted[questId] = noted[questId] or "new"
			end
		elseif noted then
			noted[questId] = nil
		end
	end
	for questId in pairs(noted or {}) do
		if not quest.inLog[questId] and quest:IsDone(questId) then
			noted[questId] = nil
		end
	end
	local timers = Compat.QuestTimers()
	for i = 1, #timers do
		if quest.inLog[timers[i].quest] and not quest.failed[timers[i].quest] then
			self.deadlines[timers[i].quest] = GetTime() + timers[i].seconds
		end
	end
	self.clock:SetShown(next(self.deadlines) ~= nil)
end

-- A quest this character failed and has not taken again.
function Setbacks:Owed(questId)
	return ns.char and ns.char.failed and ns.char.failed[questId] and true or false
end

function Setbacks:StepOwed(step)
	if not (ns.char and ns.char.failed and next(ns.char.failed)) then
		return nil
	end
	local entries = ns:StepQuestEntries(step)
	for i = 1, #entries do
		if entries[i].action == "accept" and self:Owed(entries[i].quest) then
			return entries[i].quest
		end
	end
	return nil
end

function Setbacks:Notice(step)
	local questId = self:StepOwed(step)
	if not questId then
		return nil
	end
	if ns.Quest.failed[questId] then
		return L["This quest failed. Abandon it in your quest log, then take it again."]
	end
	return L["This quest failed before. Take it again to go on."]
end

local function left(deadline)
	local seconds = math.max(0, math.floor(deadline - GetTime() + 0.5))
	if seconds >= 3600 then
		return ("%d:%02d:%02d"):format(math.floor(seconds / 3600), math.floor(seconds / 60) % 60, seconds % 60)
	end
	return ("%d:%02d"):format(math.floor(seconds / 60), seconds % 60)
end

-- The quest that runs out first.
function Setbacks:Soonest()
	local first
	for questId, deadline in pairs(self.deadlines) do
		if deadline > GetTime() and (not first or deadline < self.deadlines[first]) then
			first = questId
		end
	end
	return first, first and self.deadlines[first]
end

function Setbacks:TimeText()
	local questId, deadline = self:Soonest()
	if not questId then
		return nil
	end
	return L["%s left for %s."]:format(left(deadline), ns.Quest:Title(questId) or L["a quest"])
end

function Setbacks:TimeNeed()
	local text = self:TimeText()
	if not text then
		return nil
	end
	return { id = "timer", about = self:Soonest(), card = true, urgent = true, icon = QUEST_ICON, text = text, key = "timer" .. self:Soonest() }
end

-- A failed quest the current step does not already speak about, said until the player has read it.
function Setbacks:FailedNeed(step)
	local covered = step and self:StepOwed(step)
	local first
	for questId in pairs(ns.Quest.failed) do
		if questId ~= covered and ns.char.failed[questId] == "new" and (not first or questId < first) then
			first = questId
		end
	end
	if not first then
		return nil
	end
	return {
		id = "failed", card = true, icon = FAILED_ICON,
		text = L["%s failed. Abandon it, then take it again."]:format(ns.Quest:Title(first) or L["A quest"]),
		action = "failedTold", target = first, button = L["Got it"], short = L["OK"],
	}
end

function Setbacks:Told(questId)
	if ns.char.failed and ns.char.failed[questId] then
		ns.char.failed[questId] = "told"
	end
	ns:Refresh()
end

-- The first open step of a quest that is running out.
function Setbacks:RushStep(guide)
	local questId, deadline = self:Soonest()
	if not questId or deadline - GetTime() > RUSH then
		return nil
	end
	for i = 1, #guide.steps do
		local step = guide.steps[i]
		local entries = ns:StepQuestEntries(step)
		for e = 1, #entries do
			if entries[e].quest == questId and not ns:IsStepCompleteForSync(step, guide, i) then
				return i
			end
		end
	end
	return nil
end

-- Runs only while a quest has a timer.
local clock = CreateFrame("Frame")
clock:Hide()
local function tell()
	local text = Setbacks:TimeText()
	if text then
		ns.Card:SetTimeText(text)
	else
		clock:Hide()
		ns.Quest:NoteQuest()
		ns:RequestRefresh()
	end
end
clock:SetScript("OnUpdate", function(_, elapsed)
	Setbacks.elapsed = Setbacks.elapsed + elapsed
	if Setbacks.elapsed < 1 then
		return
	end
	Setbacks.elapsed = 0
	ns.Events.Try(tell)
end)
Setbacks.clock = clock
