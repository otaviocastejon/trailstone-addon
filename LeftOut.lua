-- What the route left out, and why. The reasons come from the rules that passed the step, never from a guess.

local ADDON, ns = ...

local L = ns.L

local function reasonText(reason, step, guide)
	if reason == "skipped" then
		return L["You skipped it."]
	elseif reason == "group" then
		return L["Group quest, set to skip."]
	elseif reason == "level" then
		return L["This route ends at level %d."]:format(guide.maxLevel)
	elseif reason == "soon" then
		return L["Opens at level %d."]:format(step.opens)
	elseif reason == "past" then
		return L["You are further along the route."]
	elseif reason == "noquest" then
		return L["You do not have this quest."]
	elseif reason == "deadly" then
		return L["It asks you to die, and you have one life."]
	elseif reason == "drop" then
		return L["Starts from an item you have not found."]
	end
	for i = 1, #step.after do
		if not ns.Quest:IsTurnedIn(step.after[i]) then
			local title = ns.Quest:Title(step.after[i])
			return title and L["Turn in %s first."]:format(title) or L["Turn in the quest before it first."]
		end
	end
end

local function isOffer(entry)
	return entry.action == "accept" or entry.action == "talk"
end

-- Quests this route offers to this character, each with the step that offers it.
local function offeredHere(guide)
	local offered = {}
	for i = 1, #guide.steps do
		if ns:IsStepVisible(guide.steps[i]) then
			local entries = ns:StepQuestEntries(guide.steps[i])
			for e = 1, #entries do
				if isOffer(entries[e]) then
					offered[entries[e].quest] = offered[entries[e].quest] or i
				end
			end
		end
	end
	return offered
end

-- The quest is done, held, or the route will still offer it.
local function stillComing(quest, guide, offered)
	if ns.Quest:IsAcceptedOrDone(quest) then
		return true
	end
	local index = offered[quest]
	local step = index and guide.steps[index]
	if not step or ns:IsStepSkipped(step, guide) then
		return false
	end
	local reason = ns:IsOfferPassed(step, guide, index)
	if reason ~= "locked" then
		return not reason or reason == "soon" or reason == "drop"
	end
	for i = 1, #step.after do
		-- A quest never waits for a later one, so this always ends.
		local before = offered[step.after[i]]
		if not ns.Quest:IsTurnedIn(step.after[i]) and not (before and before <= index and step.after[i] ~= quest and stillComing(step.after[i], guide, offered)) and not ns.Quest:IsOnQuest(step.after[i]) then
			return false
		end
	end
	return true
end

function ns:IsLockedForNow(step, guide, offered)
	offered = offered or offeredHere(guide)
	for i = 1, #(step.after or {}) do
		if not stillComing(step.after[i], guide, offered) then
			return false
		end
	end
	return step.after ~= nil
end

-- Steps with work left that the route will not stop at, each with one reason.
-- The second list marks every such step by its place, also those the first tells in one line.
function ns:GetLeftOut(guide)
	local list, marks = {}, {}
	if not guide or not self:EnsureParsed(guide) or not guide.steps then
		return list, marks
	end
	local offered = offeredHere(guide)
	local reached = self:RouteProgress(guide).last
	local told = {}

	local function why(step, index)
		local entries = self:StepQuestEntries(step)
		local skipped = self:IsStepSkipped(step, guide)
		if #entries == 0 then
			return skipped and "skipped" or nil
		end
		if not skipped and self:IsPlaceDone(step, guide) then
			return nil
		end
		local offer, missing, held
		for e = 1, #entries do
			local entry = entries[e]
			if not self:QuestActionDone(entry) and not self.Quest:IsTurnedIn(entry.quest) then
				if isOffer(entry) then
					offer = entry.quest
				elseif self.Quest:IsOnQuest(entry.quest) then
					held = entry.quest
				else
					missing = entry.quest
				end
			end
		end
		if offer and not held and self:IsOfferClosed(step) then
			marks[index] = true
			return nil
		end
		marks[index] = skipped and (offer or held or missing) and true or nil
		if skipped and (offer or held) then
			local deadly = self:DeadlyQuest(step, guide)
			if deadly then
				local first = not told[deadly]
				told[deadly] = true
				return first and "deadly" or nil, deadly
			end
			local quest, choice = self:GroupQuest(step, guide)
			if choice == "skip" then
				-- One line for the quest, not one for each of its steps.
				local first = not told[quest]
				told[quest] = true
				return first and "group" or nil, quest
			end
			return "skipped"
		end
		if held then
			return nil
		end
		if offer then
			local reason = self:IsOfferPassed(step, guide, index)
			-- A closed offer the character has not reached yet is still to come,
			-- and so is one behind a quest that is.
			if reason == "locked" and self:IsLockedForNow(step, guide, offered) then
				return nil
			elseif reason and ((reason ~= "locked" and reason ~= "soon" and reason ~= "drop") or reached > index) then
				return reason
			end
		elseif missing and not offered[missing] and not told[missing] and reached > index then
			told[missing] = true
			return "noquest"
		end
	end

	for i = 1, #guide.steps do
		local step = guide.steps[i]
		if self:IsStepVisible(step) then
			local reason, quest = why(step, i)
			if reason then
				marks[i] = true
				list[#list + 1] = {
					step = step,
					guide = guide,
					reason = reason,
					text = reasonText(reason, step, guide),
					quest = quest,
					-- The others wait for a quest, a level, or an item. No button can help with that.
					canReturn = reason ~= "locked" and reason ~= "noquest" and reason ~= "soon" and reason ~= "drop" and reason ~= "deadly",
				}
			end
		end
	end
	return list, marks
end

function ns:BringBack(item)
	if item.reason == "group" then
		self:ChooseGroup(item.quest, "do")
	end
	self:WantStep(item.step, item.guide)
	self.undo = nil
	if not self.char.previewOnly then
		self.char.currentGuideId = item.guide.id
		self.char.currentStep = item.step.index
		self:SyncProgress("sync")
	end
	self:Refresh()
end
