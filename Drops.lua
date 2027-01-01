-- Quests that start from something a creature dropped. Nothing is said about them until the thing is in the bags.

local ADDON, ns = ...

ns.Drops = {}
local Drops = ns.Drops
local Compat = ns.Compat
local L = ns.L

-- Counted again only when the bags change.
local bags, starters

function Drops:Has(item)
	bags = bags or Compat.BagCounts()
	return (bags[item] or 0) > 0
end

-- Something in the bags starts a quest nobody took yet. A route that knows the thing has its own step for it.
function Drops:Need()
	starters = starters or Compat.BagStarters()
	local list = starters
	for quest, start in pairs(ns.Dungeons.starts) do
		if start.item and self:Has(start.item) and ns.Dungeons:IsOpenInside(quest) then
			list = { { item = start.item, quest = quest } }
		end
	end
	local step = ns:GetLiveStep()
	for i = 1, #list do
		local item, quest = list[i].item, list[i].quest
		if not ns.Quest:IsAcceptedOrDone(quest) and not (step and step.drop == item) then
			local name = Compat.ItemName(item) or ns.Dungeons.starts[quest] and ns.Dungeons.starts[quest].name
			if name then
				return { id = "starter", about = item, card = true, icon = "Interface\\GossipFrame\\AvailableQuestIcon", text = L["%s in your bags starts a quest. Use it."]:format(name) }
			end
		end
	end
end

-- The thing is in the bags, so its quest can be taken on the spot.
function Drops:StepNow(guide)
	if guide.drops == nil then
		guide.drops = false
		for i = 1, #guide.steps do
			if guide.steps[i].drop then
				guide.drops = guide.drops or {}
				guide.drops[#guide.drops + 1] = i
			end
		end
	end
	for i = 1, guide.drops and #guide.drops or 0 do
		local index = guide.drops[i]
		local step = guide.steps[index]
		if self:Has(step.drop) and ns:IsStepVisible(step) and not ns:IsStepCompleteForSync(step, guide, index) then
			return index
		end
	end
end

-- Quests that began with a drop, and those that follow from them. A drop can turn up anywhere, and a quest
-- the route only helps with can be taken at any time, so none of these says how far a character has come on the route.
function Drops:Loose(guide)
	local loose = {}
	for i = 1, #guide.steps do
		local step = guide.steps[i]
		local free = step.drop ~= nil
		for a = 1, step.after and #step.after or 0 do
			free = free or loose[step.after[a]]
		end
		local entries = (free or step.held) and ns:StepQuestEntries(step) or {}
		for e = 1, #entries do
			if step.held or entries[e].action == "accept" then
				loose[entries[e].quest] = true
			end
		end
	end
	return loose
end

ns.Events:On("BAG_UPDATE_DELAYED", function()
	bags, starters = nil, nil
	local guide = ns.char and ns:GetLiveGuide()
	if not guide or not guide.drops then
		if ns.char then
			ns:RequestRefresh()
		end
		return
	end
	local held = 0
	for i = 1, #guide.drops do
		held = held + (Drops:Has(guide.steps[guide.drops[i]].drop) and 2 ^ i or 0)
	end
	if held ~= (guide.dropsHeld or 0) then
		guide.dropsHeld = held
		ns:RoadChanged()
		ns:SyncProgress("bags")
		ns:RequestRefresh()
	end
end)
