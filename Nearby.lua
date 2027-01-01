-- One line on the card about work of this route that lies close by: a hunt or a hand-in already held.
-- It never moves the arrow. A click makes that work the current step, and the route goes on from where it was.

local ADDON, ns = ...

ns.Nearby = { elapsed = 0 }
local Nearby = ns.Nearby
local Compat = ns.Compat
local L = ns.L

local NEAR = 80
-- Once shown, it stays until the place is well behind.
local LEFT = 110
local LOOK_EVERY = 1

-- Work held for this step, or nil. A hand-in comes before a hunt: it takes a moment and nothing else.
local function heldWork(step, guide)
	if ns:IsPlaceDone(step, guide) then
		return nil
	end
	local entries = ns:StepQuestEntries(step)
	for i = 1, #entries do
		local quest, action = entries[i].quest, entries[i].action
		if quest and ns.Quest:IsOnQuest(quest) then
			if action == "turnin" then
				if ns.Quest:IsReadyToTurnIn(quest) then
					return "turnin", quest
				end
			elseif (action == "kill" or action == "collect" or not action) and not ns.Quest:AreObjectivesDone(quest, action) then
				return "hunt", quest
			end
		end
	end
end

-- Held work on the route, listed again only when the quest log or the route changes.
function Nearby:Candidates(guide)
	local held = self.held
	if held and held.guide == guide and held.generation == ns.Quest.generation then
		return held
	end
	held = { guide = guide, generation = ns.Quest.generation }
	for i = 1, #guide.steps do
		local step = guide.steps[i]
		if step.gotoPoint and not step.destPoint and ns:IsStepVisible(step) then
			local kind, quest = heldWork(step, guide)
			if kind then
				held[#held + 1] = { step = step, kind = kind, quest = quest }
			end
		end
	end
	self.held = held
	return held
end

-- A cave can lie right under the player's feet, so from outside only its mouth counts.
local function yardsTo(step)
	local points = step.spots or { step.gotoPoint }
	if step.via and not (IsIndoors and Compat.Call(IsIndoors)) then
		points = { step.via[#step.via] }
	end
	local best
	for i = 1, #points do
		local yards = ns.Arrow:GetDistance(points[i])
		if yards and (not best or yards < best) then
			best = yards
		end
	end
	return best
end

Nearby.YardsTo = yardsTo

-- The card already names the work at this stop and at the next two.
local function alreadyNamed()
	local steps, quests = {}, {}
	local index, plan = ns:GetPlanIndex()
	if not index or not plan[index] then
		return steps, quests
	end
	local entries = ns:StepQuestEntries(plan[index].step)
	for i = 1, #entries do
		quests[entries[i].quest] = true
	end
	for i = 1, #plan do
		if plan[i].stop == plan[index].stop then
			steps[plan[i].step] = true
		end
	end
	local coming = ns.Card:Upcoming(plan, index)
	for i = 1, #coming do
		steps[coming[i]] = true
	end
	return steps, quests
end

function Nearby:Find()
	local char = ns.char
	if not char or char.manualHold or char.previewOnly or ns.nav or ns.db.showAdvice == false or not ns.Card:IsShown()
		or self:OnDetour() or (InCombatLockdown and InCombatLockdown()) or Compat.IsDead() or Compat.OnTaxi() then
		return nil
	end
	local guide = ns:GetCurrentGuide()
	if not guide or not ns:EnsureParsed(guide) or guide.dungeon then
		return nil
	end
	local held = self:Candidates(guide)
	if #held == 0 then
		return nil
	end
	local steps, quests = alreadyNamed()
	local best, bestYards
	for i = 1, #held do
		local item = held[i]
		if not steps[item.step] and not quests[item.quest] and not ns:IsStepSkipped(item.step, guide) then
			local yards = yardsTo(item.step)
			if yards and yards <= (self.now and self.now.step == item.step and LEFT or NEAR) then
				local rank = yards + (item.kind == "turnin" and 0 or 1000)
				-- The line on show stays, so two close places do not take turns.
				if self.now and self.now.step == item.step then
					rank = rank - NEAR
				end
				if not best or rank < bestYards then
					best, bestYards = item, rank
				end
			end
		end
	end
	return best
end

function Nearby:Look()
	local found = self:Find()
	if (found and found.step) ~= (self.now and self.now.step) or (found and found.kind) ~= (self.now and self.now.kind) then
		self.now = found
		ns.Card:Update()
	end
	self.now = found
end

-- What the card shows, in the shape of a need.
function Nearby:Line()
	local item = self.now
	if not item or not ns.Quest:IsOnQuest(item.quest) or (InCombatLockdown and InCombatLockdown()) or self:OnDetour() then
		return nil
	end
	local about = ns:DescribeStep(item.step)
	local title = ns.Quest:Title(item.quest) or about.text
	return {
		id = "nearby", quiet = true, icon = about.icon, hint = about.text,
		text = (item.kind == "turnin" and L["Close by: hand in %s."] or L["Close by: %s."]):format(title),
		action = "nearby", target = item.step,
	}
end

-- While on it, the card offers the way back.
function Nearby:OnDetour()
	local detour, char = self.detour, ns.char
	return detour and char and char.currentGuideId == detour.guide.id and char.currentStep == detour.step.index and not char.manualHold and true or false
end

function Nearby:Go(step)
	local guide = ns:GetCurrentGuide()
	if not guide or guide.steps[step.index] ~= step then
		return
	end
	self.detour = { guide = guide, step = step, from = ns.char.currentStep }
	self.now = nil
	ns.char.currentStep = step.index
	ns:Refresh()
end

-- The step to hold while on a detour. When it is done or called off, the route picks up where it was left.
function Nearby:DetourStep(guide)
	local detour = self.detour
	if not detour or detour.guide ~= guide then
		return nil
	end
	if ns.char.currentStep == detour.step.index and heldWork(detour.step) and not ns:IsStepSkipped(detour.step, guide) then
		return detour.step.index
	end
	self:EndDetour()
end

function Nearby:EndDetour()
	local detour = self.detour
	self.detour = nil
	if detour and ns.char.currentGuideId == detour.guide.id and ns.char.currentStep == detour.step.index then
		ns.char.currentStep = detour.from
		-- The player went back to this one, so no closer hunt takes its place.
		self.kept = detour.guide.steps[detour.from]
	end
end

local ticker = CreateFrame("Frame")
ticker:SetScript("OnUpdate", function(_, elapsed)
	Nearby.elapsed = Nearby.elapsed + elapsed
	if Nearby.elapsed >= LOOK_EVERY then
		Nearby.elapsed = 0
		ns.Events.Try(Nearby.Look, Nearby)
	end
end)
