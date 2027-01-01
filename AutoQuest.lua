-- Takes and hands in the quests of the current route. Off unless the player turns it on.
-- Anything the route does not name, anything repeatable, and any choice of reward stays with the player.

local ADDON, ns = ...

ns.AutoQuest = {}
local AutoQuest = ns.AutoQuest
local Compat = ns.Compat

AutoQuest.modes = {
	{ id = "off", name = "Off" },
	{ id = "accept", name = "Take" },
	{ id = "both", name = "Both" },
}

local RETRY_AFTER = 2
local tried = {}

local function allowed(action)
	local mode = ns.db and ns.db.autoQuest or "off"
	if mode == "off" or (action == "turnin" and mode ~= "both") then
		return false
	end
	if IsShiftKeyDown and IsShiftKeyDown() then
		return false
	end
	return not (InCombatLockdown and InCombatLockdown())
end

-- The route being followed asks for this quest now or later.
function AutoQuest:Wanted(questId, action)
	questId = Compat.Number(questId)
	if not questId or questId == 0 or not allowed(action) then
		return false
	end
	local guide = ns:GetLiveGuide()
	if not guide or not guide.steps then
		return false
	end
	for i = 1, #guide.steps do
		local step = guide.steps[i]
		local entries = ns:StepQuestEntries(step)
		for e = 1, #entries do
			if entries[e].quest == questId and entries[e].action == action then
				if ns:IsStepVisible(step) and not ns:IsStepSkipped(step, guide) and not (action == "accept" and ns:IsOfferClosed(step)) then
					local _, choice = ns:GroupQuest(step, guide)
					local undecided = action == "accept" and choice == nil and ns:GroupQuest(step, guide) ~= nil
					return not undecided
				end
			end
		end
	end
	return false
end

-- One try for each quest and window, so a refused click can never loop.
local function once(name, questId)
	local key = name .. tostring(questId)
	local now = GetTime()
	if tried[key] and now - tried[key] < RETRY_AFTER then
		return false
	end
	tried[key] = now
	return true
end

function AutoQuest:Gossip()
	if not C_GossipInfo then
		return
	end
	local active = Compat.Call(C_GossipInfo.GetActiveQuests)
	for i = 1, type(active) == "table" and #active or 0 do
		local quest = active[i]
		local complete = not Compat.IsSecret(quest.isComplete) and quest.isComplete
		if complete and self:Wanted(quest.questID, "turnin") and once("open", quest.questID) then
			Compat.Call(C_GossipInfo.SelectActiveQuest, quest.questID)
			return
		end
	end
	local offered = Compat.Call(C_GossipInfo.GetAvailableQuests)
	for i = 1, type(offered) == "table" and #offered or 0 do
		local quest = offered[i]
		local repeats = Compat.IsSecret(quest.repeatable) or quest.repeatable
		if not repeats and self:Wanted(quest.questID, "accept") and once("open", quest.questID) then
			Compat.Call(C_GossipInfo.SelectAvailableQuest, quest.questID)
			return
		end
	end
end

function AutoQuest:Greeting()
	for i = 1, Compat.Number(Compat.Call(GetNumActiveQuests)) or 0 do
		local _, complete = Compat.Call(GetActiveTitle, i)
		local questId = Compat.Number(Compat.Call(GetActiveQuestID, i))
		if not Compat.IsSecret(complete) and complete and self:Wanted(questId, "turnin") and once("open", questId) then
			Compat.Call(SelectActiveQuest, i)
			return
		end
	end
	for i = 1, Compat.Number(Compat.Call(GetNumAvailableQuests)) or 0 do
		local _, _, repeats, _, questId = Compat.Call(GetAvailableQuestInfo, i)
		questId = Compat.Number(questId)
		if not (Compat.IsSecret(repeats) or repeats) and self:Wanted(questId, "accept") and once("open", questId) then
			Compat.Call(SelectAvailableQuest, i)
			return
		end
	end
end

function AutoQuest:Detail()
	-- A quest shared by another player is theirs to offer and yours to read.
	if UnitIsPlayer and Compat.Call(UnitIsPlayer, "questnpc") then
		return
	end
	local questId = Compat.Call(GetQuestID)
	if self:Wanted(questId, "accept") and once("accept", questId) then
		Compat.Call(AcceptQuest)
	end
end

function AutoQuest:Progress()
	local questId = Compat.Call(GetQuestID)
	local ready = Compat.Call(IsQuestCompletable)
	local price = Compat.Number(Compat.Call(GetQuestMoneyToGet)) or 0
	if not Compat.IsSecret(ready) and ready and price == 0 and self:Wanted(questId, "turnin") and once("continue", questId) then
		Compat.Call(CompleteQuest)
	end
end

function AutoQuest:Complete()
	local questId = Compat.Call(GetQuestID)
	local choices = Compat.Number(Compat.Call(GetNumQuestChoices))
	if choices and choices <= 1 and self:Wanted(questId, "turnin") and once("reward", questId) then
		Compat.Call(GetQuestReward, choices)
	end
end

ns.Events:On("GOSSIP_SHOW", function() AutoQuest:Gossip() end)
ns.Events:On("QUEST_GREETING", function() AutoQuest:Greeting() end)
ns.Events:On("QUEST_DETAIL", function() AutoQuest:Detail() end)
ns.Events:On("QUEST_PROGRESS", function() AutoQuest:Progress() end)
ns.Events:On("QUEST_COMPLETE", function() AutoQuest:Complete() end)
