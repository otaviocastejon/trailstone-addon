-- Cooked food that gives more experience from kills: said at a hunt, with the food in the bags and nothing eaten yet.

local ADDON, ns = ...

ns.Food = {}
local Food = ns.Food
local Compat = ns.Compat
local L = ns.L

-- Yards from the hunt. In town the food would only burn away.
local NEAR = 150
local TOP_LEVEL = 60

-- What the description of each item said, and the bags, counted again only when they change.
local gives, bags = {}, nil

-- The best of the foods in the bags that this character may eat.
function Food:InBags()
	bags = bags or Compat.BagCounts()
	local level = ns:PlayerLevel()
	local best, most
	for id in pairs(bags) do
		if gives[id] == nil then
			gives[id] = Compat.FoodGivesXP(id)
		end
		local info = gives[id] and Compat.ItemInfo(id)
		if info and info.name and (info.minLevel or 0) <= level then
			local worth = info.iLevel or 0
			if not best or worth > most or (worth == most and info.name < best) then
				best, most = info.name, worth
			end
		end
	end
	return best
end

local function isHunt(step)
	local entries = step and ns:StepQuestEntries(step) or {}
	for i = 1, #entries do
		local action = entries[i].action
		if (action == "kill" or action == "collect") and not ns:QuestActionDone(entries[i]) then
			return true
		end
	end
	return false
end

function Food:Need()
	self.fed = nil
	if ns:PlayerLevel() >= TOP_LEVEL or Compat.OnTaxi() or not isHunt(ns:GetLiveStep()) then
		return nil
	end
	local name = self:InBags()
	if not name then
		return nil
	end
	-- Nil when the game does not say, and then nothing is said here either.
	self.fed = Compat.IsWellFed()
	if self.fed then
		ns.Reminders:Again("food")
	end
	local point = ns:GetNavPoint()
	local away = self.fed == false and point and ns.Arrow:GetDistance(point)
	if not away or away > NEAR then
		return nil
	end
	return {
		id = "food", about = "", card = true, icon = "Interface\\Icons\\INV_Misc_Food_15",
		text = L["Eat %s before you fight. Well fed, you get 5%% more XP from kills."]:format(name),
	}
end

ns.Events:On("BAG_UPDATE_DELAYED", function()
	bags = nil
end)

-- Buffs change all the time. Only eating, or getting hungry again, is news, and only while food is in question.
ns.Events:On("UNIT_AURA", function(_, unit)
	if unit ~= "player" or Food.fed == nil or (InCombatLockdown and InCombatLockdown()) then
		return
	end
	local fed = Compat.IsWellFed()
	if fed ~= nil and fed ~= Food.fed then
		Food.fed = fed
		ns:RequestRefresh()
	end
end)
