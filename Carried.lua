-- Quests in the log that no route ahead will finish, each with the reason.

local ADDON, ns = ...

ns.Carried = {}
local Carried = ns.Carried
local L = ns.L

-- Which routes this character can use hand in which quest. Read from the route text, so nothing gets parsed for it.
function Carried:TurnIns()
	if self.turnIns then
		return self.turnIns
	end
	local found = {}
	for i = 1, #ns.guides do
		local guide = ns.guides[i]
		if not guide.dungeon and ns:IsGuideVisible(guide) then
			for id in guide.text:gmatch("\nturnin (%d+)") do
				id = tonumber(id)
				found[id] = found[id] or {}
				found[id][#found[id] + 1] = guide
			end
		end
	end
	self.turnIns = found
	return found
end

local function dungeonFor(questId)
	local list = ns.Dungeons:VisibleList()
	for i = 1, #list do
		local quests = ns.Dungeons:VisibleQuests(list[i])
		for q = 1, #quests do
			if quests[q].id == questId then
				return list[i].name
			end
		end
	end
end

-- Nil when a route ahead takes care of it.
local function reason(questId)
	local routes = Carried:TurnIns()[questId]
	local behind
	for i = 1, #(routes or {}) do
		if routes[i] == ns:GetLiveGuide() or ns:GuideLevelRole(routes[i]) ~= "past" then
			return nil
		end
		behind = routes[i]
	end
	local dungeon = dungeonFor(questId)
	if dungeon then
		return L["For a group in %s."]:format(dungeon)
	end
	if behind then
		return L["From %s, which is behind you."]:format(ns:GuideTitle(behind))
	end
	return L["No route uses it."]
end

function Carried:List()
	ns.Quest:Scan()
	local level, guide = ns:PlayerLevel(), ns:GetLiveGuide()
	local list = self.list
	if list and list.generation == ns.Quest.generation and list.level == level and list.guide == guide then
		return list
	end
	list = { generation = ns.Quest.generation, level = level, guide = guide }
	for questId in pairs(ns.Quest.inLog) do
		local text = reason(questId)
		if text then
			list[#list + 1] = { quest = questId, title = ns.Quest:Title(questId) or L["Quest %d"]:format(questId), text = text }
		end
	end
	table.sort(list, function(a, b)
		return a.title < b.title
	end)
	self.list = list
	return list
end
