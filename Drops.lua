-- Quests that start from something a creature dropped. Nothing is said about them until the thing is in the bags.

local ADDON, ns = ...

ns.Drops = {}
local Drops = ns.Drops
local Compat = ns.Compat

-- Counted again only when the bags change.
local bags

function Drops:Has(item)
	bags = bags or Compat.BagCounts()
	return (bags[item] or 0) > 0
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
	bags = nil
	local guide = ns.char and ns:GetLiveGuide()
	if not guide or not guide.drops then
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
