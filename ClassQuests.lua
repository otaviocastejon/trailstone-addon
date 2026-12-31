-- Class quests: said when one opens, and walked as a trip that ends back on the route.

local ADDON, ns = ...

ns.ClassQuests = {}
local ClassQuests = ns.ClassQuests
local Compat = ns.Compat
local L = ns.L

-- The class routes of this character, in the order of their levels.
function ClassQuests:List()
	local who = ns.Parser:Who()
	if self.list and self.list.who == who then
		return self.list
	end
	local list = { who = who }
	for i = 1, #ns.guides do
		if ns.guides[i].class and ns:IsGuideVisible(ns.guides[i]) then
			list[#list + 1] = ns.guides[i]
		end
	end
	table.sort(list, function(a, b)
		if a.minLevel ~= b.minLevel then
			return a.minLevel < b.minLevel
		end
		return a.id < b.id
	end)
	self.list = list
	return list
end

local function firstWork(guide)
	for i = 1, #guide.steps do
		if ns:IsStepVisible(guide.steps[i]) and not ns:IsStepCompleteForSync(guide.steps[i], guide, i) then
			return guide.steps[i]
		end
	end
end

-- The first one that is open, not finished, and not waved off.
function ClassQuests:Need()
	local live = ns:GetLiveGuide()
	if live and live.class then
		return nil
	end
	local list = self:List()
	local level = ns:PlayerLevel()
	for i = 1, #list do
		local guide = list[i]
		if level >= guide.minLevel and ns:RouteState(guide).open > 0 then
			local need = { id = "classQuest", about = guide.id, card = true, quiet = true, icon = "Interface\\GossipFrame\\AvailableQuestIcon", action = "classQuest", target = guide.id }
			if ns.Reminders:Wanted(need) then
				local step = firstWork(guide)
				local place = step and step.gotoPoint and Compat.MapName(step.gotoPoint.mapId)
				local title = ns:GuideTitle(guide)
				need.text = place and (ns:RouteState(guide).begun > 0 and L["%s. Go on in %s."] or L["%s. Starts in %s."]):format(title, place) or title .. "."
				return need
			end
		end
	end
end

-- Walks a class route now. False when there is nothing in it to do, so the caller can show it to read.
function ClassQuests:Go(id)
	local guide = ns.guidesById[id]
	if not guide or not guide.class or not ns:IsGuideVisible(guide) or ns:PlayerLevel() < guide.minLevel or ns.char.autoSync == false then
		return false
	end
	ns.Quest:Scan()
	ns:EnsureParsed(guide)
	if ns:RouteState(guide).open == 0 then
		return false
	end
	local from = ns.guidesById[ns.char.followGuideId] or ns.guidesById[ns.char.currentGuideId]
	if from and not from.class and not from.dungeon then
		ns.char.classFrom = from.id
	end
	ns:ClearTrainerNav()
	ns.char.currentGuideId, ns.char.followGuideId, ns.char.currentStep = guide.id, guide.id, 1
	ns.char.manualHold, ns.char.previewOnly = false, false
	ns:Print(L["Switched to guide: %s"]:format(ns:GuideTitle(guide)))
	ns:SyncProgress("sync")
	ns:Refresh()
	return true
end

-- The route the trip began on.
function ClassQuests:Road()
	local guide = ns.guidesById[ns.char.classFrom]
	return guide and not guide.class and not guide.dungeon and ns:IsGuideVisible(guide) and guide or nil
end

-- Called off: back to the road at once.
function ClassQuests:Leave()
	local guide = ns.guidesById[ns.char.currentGuideId]
	if guide and guide.class then
		local road = self:Road() or ns:ChooseRoute(nil)
		if road then
			ns.char.currentGuideId, ns.char.followGuideId, ns.char.currentStep = road.id, road.id, 1
		end
	end
end
