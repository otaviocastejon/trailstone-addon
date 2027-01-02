-- Saved state, guide runtime, slash commands, and startup.

local ADDON, ns = ...

ns.VERSION = "0.87.1"
ns.SCHEMA = 8
-- Where reports go. The game opens no browser, so the player copies it.
ns.REPORTS = "github.com/otaviocastejon/trailstone-addon/issues"
ns.guides = {}
ns.guidesById = {}
-- One quiet line at the foot of Settings.
ns.MADE_BY = "mad.buda (Discord)  ·  otaviocastejon (GitHub)"

local Compat = ns.Compat
local L = ns.L

local accountDefaults = {
	frame = { point = "CENTER", x = -300, y = 20 },
	card = { point = "TOPRIGHT", x = -350, y = -250, shown = true },
	arrow = { point = "TOP", x = 0, y = -140 },
	skills = { point = "LEFT", x = 24, y = 40 },
	minimap = { hide = false },
	locked = false,
	hideCompleted = true,
	showArrow = true,
	showWaypoints = true,
	showAdvice = true,
	scale = 1,
	skin = "night",
	textSize = "normal",
	combat = "dim",
	groupQuests = "ask",
	autoQuest = "off",
	partyLine = "off",
}

local charDefaults = {
	currentGuideId = nil,
	currentStep = 1,
	confirmed = {},
	skipped = {},
	autoSync = true,
	manualHold = false,
	previewOnly = false,
	followGuideId = nil,
}

local function fillDefaults(dst, src)
	for key, value in pairs(src) do
		if dst[key] == nil then
			if type(value) == "table" then
				dst[key] = {}
				fillDefaults(dst[key], value)
			else
				dst[key] = value
			end
		elseif type(value) == "table" and type(dst[key]) == "table" then
			fillDefaults(dst[key], value)
		end
	end
	return dst
end

function ns:Print(msg)
	DEFAULT_CHAT_FRAME:AddMessage("|cffd8b15aTrailstone|r: " .. tostring(msg))
end

function ns:ScrubSaved(t, seen)
	if type(t) ~= "table" then
		return
	end
	seen = seen or {}
	if seen[t] then
		return
	end
	seen[t] = true
	for key, value in pairs(t) do
		if type(value) == "number" and not Compat.Number(value) then
			t[key] = nil
		elseif type(value) == "table" then
			self:ScrubSaved(value, seen)
		end
	end
end

function ns:InitDB()
	TrailstoneDB = TrailstoneDB or {}
	TrailstoneCharDB = TrailstoneCharDB or {}
	-- Asked before the defaults fill the gaps. Empty is new, and data without a version is older than versions.
	local function savedVersion(data)
		return data.schemaVersion or next(data) == nil and ns.SCHEMA or 0
	end
	local account, character = savedVersion(TrailstoneDB), savedVersion(TrailstoneCharDB)

	if TrailstoneDB.currentGuideId and not TrailstoneCharDB.currentGuideId then
		TrailstoneCharDB.currentGuideId = TrailstoneDB.currentGuideId
		TrailstoneCharDB.currentStep = TrailstoneDB.currentStep
		TrailstoneCharDB.confirmed = TrailstoneDB.confirmed
	end
	TrailstoneDB.currentGuideId = nil
	TrailstoneDB.currentStep = nil
	TrailstoneDB.confirmed = nil

	fillDefaults(TrailstoneDB, accountDefaults)
	fillDefaults(TrailstoneCharDB, charDefaults)
	if TrailstoneDB.frame and TrailstoneDB.frame.point == "CENTER" and (TrailstoneDB.frame.x or 0) == 0 and (TrailstoneDB.frame.y or 0) == 120 then
		TrailstoneDB.frame.point = "RIGHT"
		TrailstoneDB.frame.x = -220
		TrailstoneDB.frame.y = 40
	end
	if TrailstoneDB.arrow and TrailstoneDB.arrow.point == "CENTER" and (TrailstoneDB.arrow.x or 0) == 0 and (TrailstoneDB.arrow.y or 0) == 220 then
		TrailstoneDB.arrow.point = "CENTER"
		TrailstoneDB.arrow.x = 0
		TrailstoneDB.arrow.y = 80
	end
	if TrailstoneDB.skills and TrailstoneDB.skills.point == "CENTER" and (TrailstoneDB.skills.x or 0) == 280 and (TrailstoneDB.skills.y or 0) == 40 then
		TrailstoneDB.skills.point = "LEFT"
		TrailstoneDB.skills.x = 24
		TrailstoneDB.skills.y = 40
	end
	if account < 5 then
		TrailstoneDB.minimap.hide = false
	end
	if account < 6 then
		TrailstoneDB.showArrow = true
		TrailstoneDB.showWaypoints = true
		TrailstoneDB.showAdvice = true
		TrailstoneDB.scale = 1
	end
	if character < 8 then
		-- Older keys were step numbers, which move when a route gains a step.
		TrailstoneCharDB.confirmed = {}
		TrailstoneCharDB.skipped = {}
	end
	TrailstoneDB.schemaVersion = ns.SCHEMA
	TrailstoneCharDB.schemaVersion = ns.SCHEMA
	self.db = TrailstoneDB
	self.char = TrailstoneCharDB
	if ns.Skin and ns.Skin.Use then
		ns.Skin.UseTextSize(self.db.textSize)
		ns.Skin.Use(self.db.skin or "night")
	end
end

function ns:SetSkin(id)
	if not self.db then
		return
	end
	self.db.skin = id or "night"
	if ns.Skin and ns.Skin.Use then
		self.db.skin = ns.Skin.Use(self.db.skin)
	end
end

function ns:SetTextSize(id)
	if self.db then
		self.db.textSize = ns.Skin.UseTextSize(id)
	end
end

function ns:RegisterGuide(guide)
	assert(type(guide) == "table" and guide.id and guide.text, "Trailstone guide needs id and text")
	local header = self.Parser:ReadHeader(guide.text)
	guide.title = guide.title or header.title or guide.id
	guide.minLevel = guide.minLevel or header.minLevel
	guide.maxLevel = guide.maxLevel or header.maxLevel
	guide.only = guide.only or header.only
	guide.fits = guide.fits or header.fits or guide.minLevel or 1
	-- A class route is a trip beside the road: never picked on its own, and it leads back.
	guide.class = guide.class or header.class
	guide.side = guide.side or header.side or guide.class
	guide.next = guide.next or header.next
	guide.nextHorde = guide.nextHorde or header.nextHorde
	self.guidesById[guide.id] = guide
	self.guides[#self.guides + 1] = guide
end

function ns:GuideNextId(guide)
	if not guide then
		return nil
	end
	if guide.nextHorde then
		local faction = Compat.Call(UnitFactionGroup, "player")
		if type(faction) == "string" and not Compat.IsSecret(faction) and faction == "Horde" then
			return guide.nextHorde
		end
	end
	return guide.next
end

function ns:EnsureParsed(guide)
	if not guide then
		return nil
	end
	if not guide.steps then
		self:LoadWords(guide.dungeon and "dungeons" or guide.id)
		guide.steps = self.Parser:Parse(guide.text)
	end
	return guide
end

function ns:GetCurrentGuide()
	local id = self.char and self.char.currentGuideId
	local guide = (id and self.guidesById[id]) or self.guides[1]
	return self:EnsureParsed(guide)
end

function ns:GetCurrentStep()
	local guide = self:GetCurrentGuide()
	if not guide or not guide.steps or #guide.steps == 0 then
		return nil, nil
	end
	local index = self.char.currentStep or 1
	if index < 1 then
		index = 1
	end
	if index > #guide.steps then
		index = #guide.steps
	end
	self.char.currentStep = index
	return guide.steps[index], guide
end

local function confirmKey(guide, step)
	return (guide and guide.id or "guide") .. ":" .. (step and step.key or "step")
end

function ns:IsStepConfirmed(step, guide)
	if not step then
		return false
	end
	guide = guide or self:GetCurrentGuide()
	local scoped = confirmKey(guide, step)
	return self.char.confirmed[scoped] == true
end

function ns:SetStepConfirmed(step, guide, on)
	self.char.confirmed[confirmKey(guide, step)] = on and true or nil
end

ns.groupModes = {
	{ id = "ask", name = "Ask" },
	{ id = "skip", name = "Skip" },
	{ id = "show", name = "Show" },
}

ns.hardcoreModes = {
	{ id = "auto", name = "Auto" },
	{ id = "on", name = "On" },
	{ id = "off", name = "Off" },
}

-- One life: no advice that counts on a second one, and group quests are left out unless asked for.
function ns:OneLife()
	local mode = self.char and self.char.hardcore or "auto"
	if mode == "auto" then
		return Compat.IsHardcoreRealm() or false
	end
	return mode == "on"
end

-- Quests a route marks as "group" work, or as "deadly". Every step of such a quest follows one choice.
local function markedQuests(guide, mark)
	guide.marked = guide.marked or {}
	if not guide.marked[mark] then
		local list = {}
		for i = 1, #(guide.steps or {}) do
			local step = guide.steps[i]
			if step[mark] then
				local entries = ns:StepQuestEntries(step)
				for e = 1, #entries do
					if entries[e].action ~= "turnin" then
						list[entries[e].quest] = true
					end
				end
			end
		end
		guide.marked[mark] = list
	end
	return guide.marked[mark]
end

-- The quest on this step that asks for a death, for a character who has only one life.
function ns:DeadlyQuest(step, guide)
	local list = markedQuests(guide, "deadly")
	if next(list) == nil or not self:OneLife() then
		return nil
	end
	local entries = self:StepQuestEntries(step)
	for i = 1, #entries do
		if list[entries[i].quest] and not self.Quest:IsTurnedIn(entries[i].quest) then
			return entries[i].quest
		end
	end
end

-- The group quest on this step, and what the player said about it: "do", "skip", or nil.
function ns:GroupQuest(step, guide)
	local list = markedQuests(guide, "group")
	local entries = self:StepQuestEntries(step)
	for i = 1, #entries do
		local quest = entries[i].quest
		if list[quest] and not self.Quest:IsTurnedIn(quest) then
			local choice = self.char.groupChoice and self.char.groupChoice[quest]
			if not choice and self.db.groupQuests ~= "ask" then
				choice = self.db.groupQuests == "skip" and "skip" or "do"
			elseif not choice and self:OneLife() then
				choice = "skip"
			end
			return quest, choice
		end
	end
end

function ns:ChooseGroup(quest, choice)
	self.char.groupChoice = self.char.groupChoice or {}
	self.char.groupChoice[quest] = choice
	self:RoadChanged()
	self.Keep:Forget()
	self:SyncProgress("sync")
	self:Refresh()
end

local function groupSkipped(step, guide)
	local quest, choice = ns:GroupQuest(step, guide)
	if choice ~= "skip" or #ns:StepQuestEntries(step) > 1 then
		return false
	end
	-- Work that is already finished is still worth handing in.
	return not (ns.Quest:IsOnQuest(quest) and ns.Quest:IsReadyToTurnIn(quest))
end

local function skipKey(guide, step)
	return (guide and guide.id or "guide") .. ":" .. (step and step.key or "step")
end

function ns:IsStepSkipped(step, guide)
	if not step or not self.char then
		return false
	end
	self.char.skipped = self.char.skipped or {}
	guide = guide or self:GetCurrentGuide()
	return self.char.skipped[skipKey(guide, step)] == true or groupSkipped(step, guide) or self:DeadlyQuest(step, guide) ~= nil
end

function ns:SetStepSkipped(step, guide, skipped)
	self:RoadChanged()
	self.Keep:Forget()
	if not step or not self.char then
		return
	end
	self.char.skipped = self.char.skipped or {}
	guide = guide or self:GetCurrentGuide()
	local key = skipKey(guide, step)
	if skipped then
		self.char.skipped[key] = true
		if self.char.wanted then
			self.char.wanted[key] = nil
		end
	else
		self.char.skipped[key] = nil
	end
end

-- A step the player asked for again stays on the route until it is done or skipped.
function ns:WantStep(step, guide)
	self:SetStepSkipped(step, guide, false)
	self.char.wanted = self.char.wanted or {}
	self.char.wanted[skipKey(guide, step)] = true
end

function ns:IsStepWanted(step, guide)
	return self.char and self.char.wanted and self.char.wanted[skipKey(guide, step)] or false
end

-- Offers the route walked past before their level. Once open they are owed, however far the route went on.
-- The same goes for the quests that follow such an offer.
function ns:NoteWaiting(guide)
	if not guide.lastOpens then
		guide.lastOpens = 0
		for i = 1, #guide.steps do
			guide.lastOpens = math.max(guide.lastOpens, guide.steps[i].opens or 0)
		end
	end
	if self:PlayerLevel() >= guide.lastOpens then
		return
	end
	local reached = math.max((self.char.currentStep or 1) - 1, self:RouteProgress(guide).last)
	local waited = self.char.waited or {}
	self.char.waited = waited
	local owed = {}
	for i = 1, #guide.steps do
		local step = guide.steps[i]
		if step.opens or step.after then
			local key = skipKey(guide, step)
			if not waited[key] and self:IsStepVisible(step) and not self:IsStepSkipped(step, guide) then
				waited[key] = i <= reached and self:OpensAt(step) and true or nil
				for a = 1, #(step.after or {}) do
					waited[key] = waited[key] or owed[step.after[a]]
				end
			end
			if waited[key] then
				local entries = self:StepQuestEntries(step)
				for e = 1, #entries do
					owed[entries[e].quest] = true
				end
			end
		end
	end
end

function ns:HasWaited(step, guide)
	return self.char and self.char.waited and self.char.waited[skipKey(guide, step)] or false
end

function ns:ClearGuideSkips(guide)
	if not self.char then
		return
	end
	self.char.skipped = self.char.skipped or {}
	guide = guide or self:GetCurrentGuide()
	if not guide or not guide.id then
		return
	end
	local prefix = guide.id .. ":"
	for key in pairs(self.char.skipped) do
		if type(key) == "string" and key:sub(1, #prefix) == prefix then
			self.char.skipped[key] = nil
		end
	end
	for key in pairs(self.char.confirmed) do
		if type(key) == "string" and key:sub(1, #prefix) == prefix then
			self.char.confirmed[key] = nil
		end
	end
end

function ns:StepQuestEntries(step)
	if not step then
		return {}
	end
	if step.quests and #step.quests > 0 then
		return step.quests
	end
	if step.quest then
		return { { action = step.action, quest = step.quest, target = step.target } }
	end
	return {}
end

function ns:QuestActionDone(entry)
	if not entry or not entry.quest then
		return false
	end
	local action = entry.action
	if action == "accept" or action == "talk" then
		return self.Quest:IsAcceptedOrDone(entry.quest)
	end
	if action == "turnin" then
		return self.Quest:IsTurnedIn(entry.quest)
	end
	if action == "kill" or action == "collect" then
		return self.Quest:AreObjectivesDone(entry.quest, action)
	end
	if self.Quest:IsTurnedIn(entry.quest) then
		return true
	end
	if self.Quest:IsOnQuest(entry.quest) then
		return self.Quest:AreObjectivesDone(entry.quest)
	end
	return false
end

function ns:IsStickyHunt(step, guide)
	if not step or self:IsStepSkipped(step, guide) or self:IsPlaceDone(step, guide) then
		return false
	end
	local entries = self:StepQuestEntries(step)
	for i = 1, #entries do
		local entry = entries[i]
		if (entry.action == "kill" or entry.action == "collect") and entry.quest then
			if self.Quest:IsOnQuest(entry.quest) and not self.Quest:AreObjectivesDone(entry.quest, entry.action) then
				return true
			end
		end
	end
	return false
end

function ns:SetStep(index)
	local guide = self:GetCurrentGuide()
	if not guide then
		return
	end
	if index < 1 then
		index = 1
	end
	if index > #guide.steps then
		index = #guide.steps
	end
	self.char.currentStep = index
	self.char.manualHold = true
	self:Refresh()
end

function ns:FindPreviousGuide(guide)
	if not guide then
		return nil
	end
	for i = 1, #self.guides do
		local candidate = self.guides[i]
		if self:GuideNextId(candidate) == guide.id and self:IsGuideVisible(candidate) then
			return candidate
		end
	end
	return nil
end

-- Steps in a row on the same spot are one stop. About ten yards still counts as the same spot.
local SAME_SPOT = 0.35

local function canShareStop(step)
	return step.gotoPoint and not step.confirm and not ns:IsTravelStep(step) and #ns:StepQuestEntries(step) > 0
end

local function sameSpot(a, b)
	return a.mapId == b.mapId and math.abs(a.x - b.x) <= SAME_SPOT and math.abs(a.y - b.y) <= SAME_SPOT
end

-- The last step at the same spot as this one. Until the route moves past it, nothing there is behind the player.
function ns:LastAtStop(guide, index)
	local ends = guide.stopEnds
	if not ends then
		ends = {}
		local steps = guide.steps
		local first = 1
		while first <= #steps do
			local last = first
			if canShareStop(steps[first]) then
				while steps[last + 1] and canShareStop(steps[last + 1]) and sameSpot(steps[first].gotoPoint, steps[last + 1].gotoPoint) do
					last = last + 1
				end
			end
			for i = first, last do
				ends[i] = last
			end
			first = last + 1
		end
		guide.stopEnds = ends
	end
	return ends[index] or index
end

-- The plan of a route is the same until the route or the character is another one.
function ns:GetPlan()
	local guide = self:GetCurrentGuide()
	local who = self.Parser:Who()
	local known = guide and guide.plan
	if known and known.who == who and known.steps == guide.steps then
		return known
	end
	local plan = { stops = 0, who = who, steps = guide and guide.steps }
	if guide then
		guide.plan = plan
	end
	local spot
	if guide and guide.steps then
		for i = 1, #guide.steps do
			local step = guide.steps[i]
			if self:IsStepVisible(step) then
				local shares = canShareStop(step)
				if not (shares and spot and sameSpot(spot, step.gotoPoint)) then
					plan.stops = plan.stops + 1
					spot = shares and step.gotoPoint or nil
				end
				plan[#plan + 1] = {
					guide = guide,
					step = step,
					guideIndex = i,
					stop = plan.stops,
				}
			end
		end
	end
	return plan
end

-- The other work left at the same stop, in route order.
function ns:GetStopWork(plan, index)
	local list = {}
	local here = plan[index]
	if not here then
		return list
	end
	local browsing = self.char.manualHold
	local first = index
	while plan[first - 1] and plan[first - 1].stop == here.stop do
		first = first - 1
	end
	for i = first, #plan do
		local item = plan[i]
		if item.stop ~= here.stop then
			break
		end
		if i ~= index and not self:IsStepSkipped(item.step, item.guide) then
			local done
			if browsing then
				done = self:IsStepComplete(item.step, item.guide)
			else
				done = self:IsStepCompleteForSync(item.step, item.guide, item.guideIndex) or self:IsHandInWaiting(item.step)
			end
			if not done then
				list[#list + 1] = item
			end
		end
	end
	return list
end

-- A turn-in whose quests are still being worked on.
function ns:IsHandInWaiting(step)
	local entries = self:StepQuestEntries(step)
	for i = 1, #entries do
		if entries[i].action ~= "turnin" or self.Quest:IsReadyToTurnIn(entries[i].quest) then
			return false
		end
	end
	return #entries > 0
end

function ns:GetPlanIndex()
	local plan = self:GetPlan()
	local guideId = self.char and self.char.currentGuideId
	local stepIndex = self.char and self.char.currentStep or 1
	for i = 1, #plan do
		if plan[i].guide.id == guideId and plan[i].step.index == stepIndex then
			return i, plan
		end
	end
	for i = 1, #plan do
		if plan[i].guide.id == guideId and plan[i].step.index >= stepIndex then
			return i, plan
		end
	end
	if #plan > 0 then
		return 1, plan
	end
	return nil, plan
end

-- A dungeon trip under way. It stays until it is done or called off, whatever the level.
function ns:OnJourney()
	local guide = self.char and self.guidesById[self.char.currentGuideId]
	return guide and guide.dungeon and self.char.manualHold and not self.char.previewOnly or false
end

function ns:IsJourneyStepOpen(step, guide)
	return step and self:IsStepVisible(step) and not self:IsStepLocked(step) and not self:IsStepComplete(step, guide)
end

-- A finished step makes room for the next one, unless the player went back to read it.
function ns:AdvanceJourney()
	local _, trip = self:GetCurrentStep()
	for i = 1, trip and #trip.steps or 0 do
		-- Once only the hand-ins are left the door stays shut, also after the last of them.
		local door = trip.steps[i].enter
		if door and (self.Inside:IsIn(door) or self.Dungeons:IsFinished(door)) then
			self:SetStepConfirmed(trip.steps[i], trip, true)
		end
	end
	if self:GetCurrentStep() ~= self.lookedBack then
		self:AdvanceIfComplete()
		-- At the end of the list: on to whatever was left open before, or back to the route.
		-- Inside, and on the way back to a corpse, the trip is not over.
		if trip and not self:IsJourneyStepOpen(self:GetCurrentStep(), trip) and not Compat.InInstance() and not Compat.IsDead() then
			local open
			for i = #trip.steps, 1, -1 do
				open = self:IsJourneyStepOpen(trip.steps[i], trip) and i or open
			end
			if not open then
				self:ResumeFollow()
				return
			end
			self.char.currentStep = open
		end
	end
	-- The trip is written anew after a login, without what is done, so its place is kept by words.
	local step = self:GetCurrentStep()
	self.char.journeyAt = step and { key = step.key, note = step.notes[1] } or nil
end

function ns:GoToPlanIndex(index)
	local plan = self:GetPlan()
	local target = plan and plan[index]
	if not target then
		return
	end
	self.char.currentGuideId = target.guide.id
	self.char.currentStep = target.step.index
	self.lookedBack = self:IsStepComplete(target.step, target.guide) and target.step or nil
	-- With auto-sync off nothing else moves the card on, so only a finished step is held.
	self.char.manualHold = self.char.autoSync ~= false or self.lookedBack ~= nil
	if not target.guide.dungeon and not self:GuideFitsNow(target.guide) then
		self.char.previewOnly = true
		if not self.char.followGuideId then
			local live = self:FindSuggestedGuide()
			self.char.followGuideId = live and live.id or nil
		end
	else
		self.char.previewOnly = false
	end
	self:Refresh()
end

local UNDO_SECONDS = 8

-- What the last Skip left out, so one click can bring it back.
function ns:RememberSkip(guide, steps, index)
	self.undo = { guide = guide, steps = steps, index = index }
	local undo = self.undo
	if C_Timer and C_Timer.After then
		self.Events.After(UNDO_SECONDS, function()
			if ns.undo == undo then
				ns.undo = nil
				ns.Card:Update()
			end
		end)
	end
	self.recentSkips = self.recentSkips or {}
	table.insert(self.recentSkips, 1, guide.id .. " " .. index)
	self.recentSkips[6] = nil
end

function ns:UndoSkip()
	local undo = self.undo
	if not undo then
		return
	end
	self.undo = nil
	for i = 1, #undo.steps do
		self:SetStepSkipped(undo.steps[i], undo.guide, false)
	end
	self.char.currentGuideId = undo.guide.id
	self.char.currentStep = undo.index
	self.char.manualHold = false
	self:SyncProgress("sync")
	self:Refresh()
end

function ns:SkipCurrentStep(say, wholeStop)
	if self.char and self.char.previewOnly then
		self:MovePlan(1, false, wholeStop)
		return
	end
	self.Quest:Scan()
	local step, guide = self:GetCurrentStep()
	if not step or not guide then
		return
	end
	local skipped = {}
	if wholeStop then
		local index, plan = self:GetPlanIndex()
		local work = self:GetStopWork(plan, index)
		for i = 1, #work do
			self:SetStepSkipped(work[i].step, guide, true)
			skipped[#skipped + 1] = work[i].step
		end
	end
	if not self:IsStepComplete(step, guide) then
		self:SetStepSkipped(step, guide, true)
		skipped[#skipped + 1] = step
	end
	if #skipped > 0 then
		self:RememberSkip(guide, skipped, step.index)
	end
	self.char.manualHold = false
	self:SyncProgress("sync")
	self:Refresh()
	if say then
		self:Print(L["Skipped this step. Still following."])
	end
end

-- The window shows what changed. Chat repeats it only for typed commands.
-- The card moves by whole stops, the full window by single steps.
function ns:MovePlan(delta, say, wholeStop)
	if delta and delta > 0 and self.char and not self.char.manualHold and self.char.autoSync ~= false then
		self:SkipCurrentStep(say, wholeStop)
		return
	end
	if delta and delta < 0 and self.char and not self.char.manualHold and self.char.autoSync ~= false then
		local guide = self:GetCurrentGuide()
		local index = self.char.currentStep or 1
		for i = index - 1, 1, -1 do
			local step = guide and guide.steps[i]
			if step and self:IsStepVisible(step) and self:IsStepSkipped(step, guide) then
				self:SetStepSkipped(step, guide, false)
				self.undo = nil
				if wholeStop then
					self:RestoreStop(i)
				end
				self.char.currentStep = i
				self.char.manualHold = false
				self:SyncProgress("sync")
				self:Refresh()
				if say then
					self:Print(L["Restored the skipped step."])
				end
				return
			end
		end
	end
	local index = self:GetPlanIndex()
	if not index then
		return
	end
	local plan = self:GetPlan()
	if delta and delta < 0 and index <= 1 then
		local previous = self:FindPreviousGuide(self:GetCurrentGuide())
		if previous then
			self:LoadGuide(previous.id, true)
			local last = self:GetPlan()
			if last and #last > 0 then
				self:GoToPlanIndex(#last)
			end
		end
		return
	end
	if delta and delta > 0 and plan and (index >= #plan or (wholeStop and plan[index].stop >= plan.stops)) then
		local nextId = self:GuideNextId(self:GetCurrentGuide())
		local nextGuide = nextId and self.guidesById[nextId]
		if nextGuide and self:IsGuideVisible(nextGuide) then
			self:LoadGuide(nextGuide.id, true)
		end
		return
	end
	local target = index + delta
	if wholeStop then
		local stop = plan[index].stop + delta
		target = 1
		while plan[target] and plan[target].stop < stop do
			target = target + 1
		end
	end
	self:GoToPlanIndex(math.min(target, #plan))
end

function ns:RestoreStop(guideIndex)
	local plan = self:GetPlan()
	local stop
	for i = 1, #plan do
		if plan[i].guideIndex == guideIndex then
			stop = plan[i].stop
		end
	end
	for i = 1, #plan do
		if plan[i].stop == stop then
			self:SetStepSkipped(plan[i].step, plan[i].guide, false)
		end
	end
end

function ns:ResumeFollow(say)
	if not self.char then
		return
	end
	if not self.char.manualHold then
		self.ClassQuests:Leave()
	end
	if self.char.previewOnly and self.guidesById[self.char.followGuideId] then
		self.char.currentGuideId = self.char.followGuideId
	end
	self.char.manualHold = false
	self.char.previewOnly = false
	self.Nearby:EndDetour()
	self:ClearTrainerNav()
	self:SyncProgress("sync")
	self:Refresh()
	if say then
		self:Print(L["Now following your level and quests."])
	end
end

function ns:SetLocked(locked, say)
	self.db.locked = locked and true or false
	if self.Viewer and self.Viewer.ApplyLock then
		self.Viewer:ApplyLock()
		self.Viewer.fingerprint = nil
		self.Viewer:Update()
	end
	if self.Arrow and self.Arrow.ApplyLock then
		self.Arrow:ApplyLock()
	end
	if say then
		self:Print(self.db.locked and L["Windows locked"] or L["Windows unlocked"])
	end
end

function ns:SetAutoSync(enabled)
	if not self.char then
		return
	end
	self.char.autoSync = enabled and true or false
	if self.char.autoSync then
		self.char.manualHold = false
		self.char.previewOnly = false
		self:SyncProgress("sync")
		self:Refresh()
		self:Print(L["Auto-sync on"])
	else
		self:Print(L["Auto-sync off"])
	end
end

function ns:ApplyScale()
	local scale = self.db and self.db.scale or 1
	if scale < 0.8 then
		scale = 0.8
	elseif scale > 1.3 then
		scale = 1.3
	end
	if self.Viewer and self.Viewer.frame then
		self.Viewer.frame:SetScale(scale)
	end
	if self.Card and self.Card.frame then
		self.Card.frame:SetScale(scale)
	end
	if self.Arrow and self.Arrow.frame then
		self.Arrow.frame:SetScale(scale)
	end
	for _, window in ipairs({ self.SkillsWindow, self.Reminders, self.Crossroads, self.Record }) do
		if window.frame then
			window.frame:SetScale(scale)
		end
	end
end

function ns:SetScale(scale)
	scale = tonumber(scale) or 1
	if scale < 0.8 then
		scale = 0.8
	elseif scale > 1.3 then
		scale = 1.3
	end
	self.db.scale = scale
	self:ApplyScale()
end

function ns:ResetPositions()
	self.db.minimap.degrees = nil
	self.Minimap:ShowState()
	local function reset(key, frame)
		local saved, default = self.db[key], accountDefaults[key]
		saved.point, saved.x, saved.y = default.point, default.x, default.y
		if frame then
			frame:ClearAllPoints()
			frame:SetPoint(default.point, UIParent, default.point, default.x, default.y)
		end
	end
	reset("frame", self.Viewer and self.Viewer.frame)
	reset("card", self.Card and self.Card.frame)
	reset("arrow", self.Arrow and self.Arrow.frame)
	reset("skills", self.SkillsWindow and self.SkillsWindow.frame)
	self:Print(L["Window positions reset."])
end

-- "fresh" starts the route over. Without it, what was skipped stays skipped.
function ns:LoadGuide(id, hold, fresh)
	if not self.guidesById[id] then
		self:Print(L["Unknown guide: "] .. tostring(id))
		return
	end
	if self.guidesById[id].class and self.ClassQuests:Go(id) then
		return
	end
	local previousId = self.char.currentGuideId
	self.char.currentGuideId = id
	self.char.currentStep = 1
	if fresh then
		self:ClearGuideSkips(self.guidesById[id])
	end
	self.char.manualHold = hold and true or false
	self.char.previewOnly = false
	local guide = self:EnsureParsed(self.guidesById[id])
	if self.char.autoSync ~= false then
		self.Quest:Scan()
		self.char.currentStep = self:FindSensibleStep(guide)
	else
		self.char.currentStep = 1
	end
	if hold and guide.dungeon then
		-- The route is only set aside: it goes on after the trip.
		local follow = self.guidesById[self.char.followGuideId]
		if not follow or follow.dungeon then
			local previous = self.guidesById[previousId]
			self.char.followGuideId = previous and not previous.dungeon and previousId or nil
		end
	elseif hold then
		if not self:GuideFitsNow(guide) then
			self.char.previewOnly = true
			local follow = self.char.followGuideId and self.guidesById[self.char.followGuideId]
			if not follow or not self:IsGuideVisible(follow) or not self:GuideFitsNow(follow) then
				local live = previousId and self.guidesById[previousId]
				if live and self:IsGuideVisible(live) and self:GuideFitsNow(live) then
					self.char.followGuideId = previousId
				else
					live = self:FindSuggestedGuide()
					self.char.followGuideId = live and live.id or previousId
				end
			end
			if self:IsGuideComplete(guide) then
				self:Print(L["This route is done. The arrow stays on your current route."])
			else
				self:Print(L["This route is for levels %d-%d. The arrow stays on your current route."]:format(guide.minLevel or 1, guide.maxLevel or 60))
			end
		else
			self.char.followGuideId = id
			self:Print(L["Switched to guide: %s"]:format(self:GuideTitle(guide)))
		end
	end
	self:Refresh()
end

-- A route picked from the list is followed from then on, unless it is only to read.
function ns:PickGuide(id)
	self:LoadGuide(id, true)
	local char = self.char
	local guide = self.guidesById[char.currentGuideId]
	if char.manualHold and not char.previewOnly and guide and guide.id == id and not guide.dungeon then
		char.manualHold = false
		self:Refresh()
	end
end

function ns:ForgetStep(step, guide)
	self.char.confirmed[confirmKey(guide or self:GetCurrentGuide(), step)] = nil
end

function ns:RememberStep(step, guide)
	self.char.confirmed[confirmKey(guide or self:GetCurrentGuide(), step)] = true
end

function ns:ConfirmStep()
	local step, guide = self:GetCurrentStep()
	if not step then
		return
	end
	-- The last word of a dungeon trip leads back to the route.
	if self:OnJourney() and step.index == #guide.steps then
		self:ResumeFollow()
		return
	end
	self.char.confirmed[confirmKey(guide, step)] = true
	self:Refresh()
end

local refreshQueued = false

function ns:RequestRefresh()
	if refreshQueued then
		return
	end
	refreshQueued = true
	if C_Timer and C_Timer.After then
		self.Events.After(0.05, function()
			refreshQueued = false
			ns:Refresh()
		end)
	else
		refreshQueued = false
		self:Refresh()
	end
end

-- Reaching a place finishes the step for good. Walking on must not bring it back.
function ns:NoteArrival()
	if self.char.previewOnly then
		return
	end
	local step, guide = self:GetCurrentStep()
	if not step or step.confirm or #self:StepQuestEntries(step) > 0 or self:IsStepConfirmed(step, guide) then
		return
	end
	if self:IsStepComplete(step, guide) and not self:IsStepSkipped(step, guide) then
		self.char.confirmed[confirmKey(guide, step)] = true
	end
end

local function refresh(self)
	self.liveIndex = nil
	if not self.char then
		return
	end
	self.Quest:Scan()
	if self.UpdateDeathNav then
		self:UpdateDeathNav()
	end
	self:NoteArrival()
	if self:OnJourney() then
		self:AdvanceJourney()
	elseif self.char.autoSync ~= false and not self.char.manualHold then
		self:SyncProgress("refresh")
	elseif self.char.manualHold then
		self:SkipHiddenSteps()
	else
		self:AdvanceIfComplete()
	end
	if self.Viewer then
		self.Viewer:Update()
	end
	if self.Card then
		self.Card:Update()
	end
	if self.Arrow then
		self.Arrow:Update()
	end
	if self.Waypoint then
		self.Waypoint:Update()
	end
	self.Crossroads:Try()
	if self.SkillsWindow then
		self.SkillsWindow:Update()
	end
end

function ns:Refresh()
	self.Events.Try(refresh, self)
end

function ns:SkipHiddenSteps()
	local guard = 0
	while guard < 50 do
		guard = guard + 1
		local step, guide = self:GetCurrentStep()
		if not step or not guide then
			return
		end
		if self:IsStepVisible(step) then
			return
		end
		if self.char.currentStep < #guide.steps then
			self.char.currentStep = self.char.currentStep + 1
		else
			return
		end
	end
end

function ns:AdvanceIfComplete()
	local guard = 0
	while guard < 50 do
		guard = guard + 1
		local step, guide = self:GetCurrentStep()
		if not step or not guide then
			return
		end
		if not self:IsStepVisible(step) then
			if self.char.currentStep < #guide.steps then
				self.char.currentStep = self.char.currentStep + 1
			else
				return
			end
		elseif self:IsStepComplete(step) and self.char.currentStep < #guide.steps then
			self.char.currentStep = self.char.currentStep + 1
		else
			return
		end
	end
end

function ns:IsStepVisible(step)
	if step.held and not self.Quest:IsAcceptedOrDone(step.quest) then
		return false
	end
	if step.ready and not self.Quest:IsTurnedIn(step.quest) and not (self.Quest:IsOnQuest(step.quest) and self.Quest:IsReadyToTurnIn(step.quest)) then
		return false
	end
	if not step.only then
		return true
	end
	return self.Parser:MatchCondition(step.only)
end

function ns:IsTravelStep(step)
	return step and step.destPoint and (step.action == "fly" or step.action == "boat" or step.action == "zeppelin" or step.action == "tram" or step.action == "hearth")
end

function ns:HasArrivedTravel(point)
	if not point then
		return false
	end
	return self.Arrow:HasArrived(point, 40)
end

function ns:GetTravelWaypoint(step)
	if not step or not step.destPoint then
		return step and step.gotoPoint
	end
	if Compat.OnTaxi() then
		return step.destPoint
	end
	if self:HasArrivedTravel(step.destPoint) then
		return step.destPoint
	end
	local flight = step.action == "fly" and self.Flights:Waypoint(step)
	if flight then
		return flight
	end
	local mapId = Compat.PlayerMap()
	local origin = step.gotoPoint
	if origin and mapId and origin.mapId ~= mapId and step.destPoint.mapId ~= origin.mapId then
		return step.destPoint
	end
	if origin and self.Arrow:HasArrived(origin, 40) then
		return step.destPoint
	end
	return origin or step.destPoint
end

function ns:IsStepComplete(step, guide)
	guide = guide or (self.char and self.guidesById[self.char.currentGuideId]) or self.guides[1]
	if self:IsStepSkipped(step, guide) then
		return true
	end
	if step.path and self.Flights:Knows(step.gotoPoint) then
		return true
	end
	if step.confirm and self.Homes:IsSet(step) then
		return true
	end
	if step.enter and self.Dungeons:IsFinished(step.enter) then
		return true
	end
	if step.confirm and not self:IsStepConfirmed(step, guide) then
		return false
	end
	if not step.confirm and self:IsStepConfirmed(step, guide) then
		return true
	end
	if self:IsPlaceDone(step, guide) then
		return true
	end
	if self:IsTravelStep(step) then
		if Compat.OnTaxi() then
			return false
		end
		if step.action == "hearth" then
			return self.Arrow:HasArrived(step.destPoint, 40)
		end
		return self:HasArrivedTravel(step.destPoint)
	end
	if step.gotoPoint and not step.quest and not step.confirm then
		return self.Arrow:HasArrived(step.gotoPoint)
	end
	local entries = self:StepQuestEntries(step)
	if #entries > 1 then
		for i = 1, #entries do
			if not self:QuestActionDone(entries[i]) then
				return false
			end
		end
		return true
	end
	if step.action == "accept" and step.quest then
		return self.Quest:IsAcceptedOrDone(step.quest)
	end
	if step.action == "turnin" and step.quest then
		return self.Quest:IsTurnedIn(step.quest)
	end
	if (step.action == "kill" or step.action == "collect") and step.quest then
		return self.Quest:AreObjectivesDone(step.quest, step.action)
	end
	if step.action == "talk" and step.quest then
		return self.Quest:IsAcceptedOrDone(step.quest)
	end
	if step.quest and not step.action then
		if self.Quest:IsTurnedIn(step.quest) then
			return true
		end
		if self.Quest:IsOnQuest(step.quest) then
			return self.Quest:AreObjectivesDone(step.quest)
		end
		return false
	end
	if step.confirm then
		return self:IsStepConfirmed(step, guide)
	end
	if step.gotoPoint then
		return self.Arrow:HasArrived(step.gotoPoint)
	end
	return false
end

function ns:GetLiveGuide()
	if self.char and self.char.previewOnly then
		local followId = self.char.followGuideId
		local follow = followId and self.guidesById[followId]
		if follow and self:IsGuideVisible(follow) then
			return self:EnsureParsed(follow)
		end
		return self:FindSuggestedGuide()
	end
	return self:GetCurrentGuide()
end

function ns:GetLiveStep()
	local guide = self:GetLiveGuide()
	if not guide or not guide.steps or #guide.steps == 0 then
		return nil, nil
	end
	local index
	if self.char and self.char.previewOnly then
		-- The arrow asks many times a second. The answer only changes on a refresh.
		if not self.liveIndex or self.liveIndexGuide ~= guide.id then
			self.liveIndex = self:FindSensibleStep(guide)
			self.liveIndexGuide = guide.id
		end
		index = self.liveIndex
	else
		index = self.char and self.char.currentStep or 1
	end
	if index < 1 then
		index = 1
	end
	if index > #guide.steps then
		index = #guide.steps
	end
	return guide.steps[index], guide
end

-- One switch for the card, the arrow, the pins, and every window. The route keeps following.
function ns:SetHidden(hidden)
	self.db.hidden = hidden and true or false
	if self.db.hidden then
		self.Combat.reopen = false
		local windows = { self.Viewer.frame, self.Config.frame, self.SkillsWindow.frame, self.Reminders.frame, self.Crossroads.frame, self.Record.frame }
		for i = 1, 6 do
			if windows[i] then
				windows[i]:Hide()
			end
		end
	end
	self.Minimap:ShowState()
	self:Refresh()
end

-- Inside an instance an outdoor step only gets in the way.
function ns:IsSidelined()
	if self.db.hidden then
		return true
	end
	if self.nav or not Compat.InInstance() then
		return false
	end
	if self.Inside:Active() then
		return true
	end
	local guide = self:GetLiveGuide()
	return not (guide and guide.dungeon)
end

function ns:GetWaypoint()
	local step = self:GetLiveStep()
	if not step then
		return nil
	end
	if self:IsTravelStep(step) then
		return self:GetTravelWaypoint(step)
	end
	return self:StepPoint(step)
end

local function trim(msg)
	return (msg or ""):gsub("^%s+", ""):gsub("%s+$", "")
end

function ns:HandleSlash(msg)
	msg = trim(msg)
	local cmd, rest = msg:match("^(%S+)%s*(.-)$")
	cmd = cmd and cmd:lower() or ""
	rest = rest or ""

	if cmd == "" or cmd == "show" then
		self.Viewer:Toggle()
	elseif cmd == "next" or cmd == "skip" then
		self:MovePlan(1, true)
	elseif cmd == "prev" then
		self:MovePlan(-1, true)
	elseif cmd == "reset" then
		self:LoadGuide(self.char.currentGuideId or (self.guides[1] and self.guides[1].id), false, true)
	elseif cmd == "list" then
		if #self.guides == 0 then
			self:Print(L["No guides registered"])
			return
		end
		if self.Viewer then
			self.Viewer:Open("guides")
		end
		self:Print(L["Guides:"])
		local routes = self:RoutesByLevel()
		for i = 1, #routes do
			if self:IsGuideVisible(routes[i]) then
				self:Print(self:FormatGuideListLine(routes[i]))
			end
		end
	elseif cmd == "load" then
		self:LoadGuide(rest:lower(), true)
	elseif cmd == "auto" then
		local want = rest:lower()
		if want == "on" or want == "1" then
			self.char.autoSync = true
		elseif want == "off" or want == "0" then
			self.char.autoSync = false
		else
			self.char.autoSync = not self.char.autoSync
		end
		if self.char.autoSync then
			self:Print(L["Auto-sync on"])
			self.char.manualHold = false
			self:SyncProgress("sync")
			self:Refresh()
		else
			self:Print(L["Auto-sync off"])
		end
	elseif cmd == "sync" or cmd == "follow" then
		self:ResumeFollow(true)
	elseif cmd == "card" then
		self.Card:SetShown(self.db.card.shown == false)
	elseif cmd == "hide" then
		self:SetHidden(not self.db.hidden)
		if self.db.hidden then
			self:Print(L["Everything is hidden. Click the minimap button or type /trailstone hide to bring it back."])
		end
	elseif cmd == "report" then
		self.Report:Open()
	elseif cmd == "lock" then
		self:SetLocked(not self.db.locked, true)
	elseif cmd == "minimap" then
		if self.Minimap then
			self.Minimap:Toggle()
			self:Print(self.db.minimap.hide and L["Minimap button hidden"] or L["Minimap button shown"])
		end
	elseif cmd == "config" or cmd == "options" or cmd == "settings" then
		if self.Config then
			self.Config:Toggle()
		end
	elseif cmd == "text" then
		self:SetTextSize(rest:lower())
		if self.Config then
			self.Config:Refresh()
			self.Config:RefreshCanvas()
		end
	elseif cmd == "trainer" or cmd == "train" then
		self:GuideToClassTrainer()
	elseif cmd == "repair" then
		self:GuideToRepair()
	elseif cmd == "vendor" or cmd == "junk" then
		self:GuideToVendor()
	elseif cmd == "corpse" then
		self:GuideToCorpse()
	elseif cmd == "spirit" or cmd == "healer" then
		self:GuideToSpiritHealer()
	elseif cmd == "skills" then
		if ns.Skills:Count() == 0 then
			self:Print(L["Nothing new to train right now."])
		elseif ns.SkillsWindow then
			ns.SkillsWindow:ShowNow()
		end
	elseif cmd == "profession" or cmd == "professions" then
		if rest ~= "" then
			local skill = self.Trainers:SkillNamed(rest)
			if skill then
				self:GuideToProfessionTrainer(skill)
			else
				self:Print(L["No profession is called %s."]:format(rest))
			end
		elseif self.Viewer then
			self.Viewer:Open("professions")
		end
	elseif cmd == "routes" or cmd == "route" then
		self.Crossroads:Open()
	elseif cmd == "reminders" then
		self.Reminders:Toggle()
	elseif cmd == "record" then
		self.Record:Toggle()
	elseif cmd == "flights" or cmd == "flight" then
		self.Flights:Print()
	elseif cmd == "speed" then
		self.Speed:Print()
	elseif cmd == "status" then
		local step, guide = self:GetCurrentStep()
		self:Print(L["Status: %s"]:format(self.VERSION))
		self:Print(L["Level: %d"]:format(self:PlayerLevel()))
		self:Print(self.char.autoSync ~= false and L["Auto-sync on"] or L["Auto-sync off"])
		if guide and step then
			self:Print(L["Guide: %s"]:format(self:GuideTitle(guide)))
			self:Print(L["Step: %d / %d"]:format(step.index, #guide.steps))
		else
			self:Print(L["No guide loaded"])
		end
		self:Print(L["Map: %s"]:format(tostring(Compat.PlayerMap() or "?")))
	elseif cmd == "dungeons" then
		if self.Viewer then
			self.Viewer:ResetDungeonPick()
			self.Viewer:Open("dungeons")
		end
	elseif cmd == "help" then
		self:Print(L["Trailstone"])
		self:Print(L["/trailstone - show or hide the guide"])
		self:Print(L["/trailstone next | skip | prev | reset | list | status | help"])
		self:Print(L["/trailstone load <id>"])
		self:Print(L["/trailstone auto | auto on | auto off | sync"])
		self:Print(L["/trailstone follow | card | hide | report | lock | minimap | config | trainer | profession | professions | repair | vendor | corpse | spirit | skills | dungeons"])
		self:Print(L["/trailstone routes - the routes that suit you now"])
		self:Print(L["/trailstone reminders - choose what Trailstone reminds you of"])
		self:Print(L["/trailstone record - time, XP and deaths of each level"])
		self:Print(L["/trailstone flights - the flight paths Trailstone knows you have"])
		self:Print(L["/trailstone text small | text normal | text large"])
	else
		self:Print(L["Unknown command. Use /trailstone help"])
	end
end

local function onAddonLoaded(_, loaded)
	if loaded ~= ADDON then
		return
	end
	ns:InitDB()
	if not ns.char.currentGuideId and ns.guides[1] then
		ns.char.currentGuideId = ns.guides[1].id
	end
	ns.Events:Off("ADDON_LOADED", onAddonLoaded)
end

local function onQuestEvent()
	ns.Quest:NoteQuest()
	ns:RequestRefresh()
end

local function onQuestId(_, questId)
	ns.Quest:NoteQuest(Compat.Number(questId))
	ns:RequestRefresh()
end

local function onPlayerLogin()
	ns.Viewer:Create()
	ns.Card:Create()
	ns.Arrow:Create()
	if ns.SkillsWindow then
		ns.SkillsWindow:Create()
	end
	if ns.Config then
		ns.Config:Create()
		ns.Config:RegisterGameSettings()
	end
	ns:ApplyScale()
	if ns.Waypoint then
		ns.Waypoint:Create()
	end
	if ns.Minimap then
		local ok, err = pcall(ns.Minimap.Create, ns.Minimap)
		if not ok then
			ns:Print(tostring(err))
		end
	end
	ns.Quest:Scan()
	if ns.Compat then
		ns.Compat.ClearSpellBook()
	end
	ns:LoadWords("professions")
	if ns.Professions then
		ns.Professions:Scan()
	end
	local restoredDungeon = ns.Dungeons and ns.Dungeons.RestoreJourney and ns.Dungeons:RestoreJourney()
	local current = ns.char and ns.guidesById[ns.char.currentGuideId]
	if restoredDungeon and current and current.dungeon and ns.char.manualHold then
		ns:SkipHiddenSteps()
	else
		ns:SyncProgress("login")
	end
	ns:Refresh()
	ns.Events:Off("PLAYER_LOGIN", onPlayerLogin)

	ns.Events:On("QUEST_LOG_UPDATE", onQuestEvent)
	ns.Events:On("QUEST_ACCEPTED", onQuestId)
	ns.Events:On("QUEST_TURNED_IN", onQuestId)
	ns.Events:On("QUEST_REMOVED", onQuestId)
	ns.Events:On("QUEST_WATCH_UPDATE", onQuestEvent)
	ns.Events:On("QUEST_DATA_LOAD_RESULT", function(_, questId)
		if Compat.AskedAboutQuest(questId) then
			ns.Quest:MarkQuestDataReady()
			onQuestEvent()
		end
	end)
	local function onItemData(_, itemId)
		if Compat.AskedAboutItem(itemId) then
			ns.Quest:MarkQuestDataReady()
			onQuestEvent()
		end
	end
	ns.Events:On("ITEM_DATA_LOAD_RESULT", onItemData)
	ns.Events:On("GET_ITEM_INFO_RECEIVED", onItemData)
	ns.Events:On("TOOLTIP_DATA_UPDATE", function()
		if ns.Viewer and ns.Viewer.dungeonQuestId then
			ns.Quest:MarkQuestDataReady()
			onQuestEvent()
		end
	end)
	ns.Events:On("UNIT_QUEST_LOG_CHANGED", function(_, unit)
		if unit == "player" then
			onQuestEvent()
		end
	end)
	ns.Events:On("PLAYER_ENTERING_WORLD", function()
		if ns.Compat then
			ns.Compat.ClearSpellBook()
		end
		if ns.Skills then
			ns.Skills:Invalidate()
		end
		if ns.Waypoint then
			ns.Waypoint:Create()
		end
		if ns.Minimap then
			pcall(ns.Minimap.Create, ns.Minimap)
		end
		if ns.Professions then
			ns.Professions:Scan()
		end
		onQuestEvent()
	end)
	local function onSkillEvent()
		if ns.Professions then
			ns.Professions:Scan()
		end
		ns:RequestRefresh()
	end
	ns.Events:On("SKILL_LINES_CHANGED", onSkillEvent)
	ns.Events:On("CHAT_MSG_SKILL", onSkillEvent)
	ns.Events:On("LEARNED_SPELL_IN_TAB", onSkillEvent)
	ns.Events:On("TRAINER_SHOW", function()
		if ns.Professions then
			ns.Professions:NoteTrainerWindow()
		end
		if ns.Skills then
			ns.Skills:Invalidate()
		end
		ns:RequestRefresh()
	end)
	ns.Events:On("TRAINER_UPDATE", function()
		if ns.Professions then
			ns.Professions:NoteTrainerWindow()
		end
		if ns.Skills then
			ns.Skills:Invalidate()
		end
		ns:RequestRefresh()
	end)
	ns.Events:On("TRAINER_CLOSED", function()
		if ns.Professions then
			ns.Professions:ClearTrainerWindow()
		end
		if ns.Skills then
			ns.Skills:Invalidate()
		end
		ns:RequestRefresh()
	end)
	ns.Events:On("SPELLS_CHANGED", function()
		if ns.Compat then
			ns.Compat.ClearSpellBook()
		end
		if ns.Skills then
			ns.Skills:Invalidate()
		end
		ns:RequestRefresh()
	end)
	ns.Events:On("LEARNED_SPELL_IN_TAB", function()
		if ns.Compat then
			ns.Compat.ClearSpellBook()
		end
		if ns.Skills then
			ns.Skills:Invalidate()
		end
		ns:RequestRefresh()
	end)
	ns.Events:On("PLAYER_LEVEL_UP", function(_, level)
		Compat.NoteLevel(level)
		if ns.char then
			ns.char.manualHold = ns:OnJourney()
			if ns:PlayerLevel() >= 60 then
				ns.char.arrived = "now"
			end
		end
		-- What a trainer showed at a lower level is old news.
		ns.Skills:ClearLive()
		ns:SyncProgress("level")
		ns:RequestRefresh()
	end)
	ns.Events:On("ZONE_CHANGED_NEW_AREA", onQuestEvent)
	ns.Events:On("ZONE_CHANGED", onQuestEvent)
	ns.Events:On("ZONE_CHANGED_INDOORS", onQuestEvent)
	ns.Events:On("PLAYER_DEAD", onQuestEvent)
	ns.Events:On("PLAYER_ALIVE", onQuestEvent)
	ns.Events:On("PLAYER_UNGHOST", onQuestEvent)
	ns.Events:On("CORPSE_IN_RANGE", onQuestEvent)
	ns.Events:On("CORPSE_OUT_OF_RANGE", onQuestEvent)
	ns.Events:On("PLAYER_LOGOUT", function()
		ns:ScrubSaved(TrailstoneDB)
		ns:ScrubSaved(TrailstoneCharDB)
	end)
end

ns.Events:On("ADDON_LOADED", onAddonLoaded)
ns.Events:On("PLAYER_LOGIN", onPlayerLogin)

SLASH_TRAILSTONE1 = "/trailstone"
SLASH_TRAILSTONE2 = "/tstone"
SlashCmdList.TRAILSTONE = function(msg)
	ns.Events.Try(ns.HandleSlash, ns, msg)
end

_G.Trailstone_Toggle = function()
	if ns.Viewer then
		ns.Viewer:Toggle()
	end
end

_G.Trailstone_Card = function()
	ns.Card:SetShown(ns.db.card.shown == false)
end

_G.Trailstone_Hide = function()
	ns:SetHidden(not ns.db.hidden)
end

_G.Trailstone_Next = function()
	ns:MovePlan(1, false, true)
end

_G.Trailstone_Prev = function()
	ns:MovePlan(-1, false, true)
end

_G.Trailstone_Follow = function()
	ns:ResumeFollow()
end

_G.Trailstone_OnAddonCompartmentClick = function()
	if ns.Viewer then
		ns.Viewer:Toggle()
	end
end

_G.Trailstone_OnAddonCompartmentEnter = function(_, button)
	if not GameTooltip then
		return
	end
	GameTooltip:SetOwner(button or UIParent, "ANCHOR_LEFT")
	GameTooltip:SetText(L["Trailstone"])
	GameTooltip:AddLine(L["Click to show or hide Trailstone"], 1, 1, 1)
	GameTooltip:Show()
end

_G.Trailstone_OnAddonCompartmentLeave = function()
	if GameTooltip then
		GameTooltip:Hide()
	end
end
