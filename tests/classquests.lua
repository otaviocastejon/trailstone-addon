-- Class quests: the card says when one opens, the trip follows by itself, and the road picks up again after it.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level, Client.faction, Client.race, Client.raceFile = 9, "Horde", "Orc", "Orc"
Client.class, Client.classFile, Client.map = "Hunter", "HUNTER", 1411
local ns = Client:Load(root)
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
Client:Fire("PLAYER_ENTERING_WORLD")
local wrong = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then wrong = wrong + 1 end
end
local Class = ns.ClassQuests
ns:LoadGuide("durotar", false)
ns:Refresh()
local road = ns.char.currentGuideId
check("on the road", road and not ns.guidesById[road].class, road)
local function said() for _, n in ipairs(ns:GetNeeds()) do if n.id == "classQuest" then return n end end end
check("nothing below the level", not said())
Client.level = 10
Client:Fire("PLAYER_LEVEL_UP", 10)
road = ns.char.currentGuideId
local need = said()
check("the card says it at level 10", need and need.card and need.text:find("your first pets. Starts in", 1, true), need and need.text)
check("never picked on its own", not ns.guidesById[road].class)
for _, item in ipairs(ns.Crossroads:List()) do if item.guide.class then check("not among the routes to choose", false) end end
ns.Reminders:Hide(need)
check("it can be waved off", not said())
ns.char.hushed = nil
ns.Reminders:SetOff("class", true)
check("or turned off as a kind", ns:GetNeed(true) == nil or ns:GetNeed(true).id ~= "classQuest")
ns.Reminders:SetOff("class", false)

ns:RunAction("classQuest", need.target)
check("Go starts the trip", ns.char.currentGuideId == "class-hunter-pets" and not ns.char.manualHold, ns.char.currentGuideId)
check("at the first quest", ns:GetLiveStep().quest == 6062, ns:GetLiveStep().quest)
check("no line about it while on it", not said())
check("no route window for it", not ns.Crossroads:IsShown() and not ns.char.routeWanted)
check("the card offers the way back", ns.Card:Describe().button == "Back to route", ns.Card:Describe().button)
Client:Accept(6062)
Client:Fire("QUEST_LOG_UPDATE")
check("it follows by itself", ns:GetLiveStep().action == "kill")
Client.level = 11
Client:Fire("PLAYER_LEVEL_UP", 11)
check("a new level does not end it", ns.char.currentGuideId == "class-hunter-pets")
Client:Fire("PLAYER_LOGIN")
check("nor does a login", ns.char.currentGuideId == "class-hunter-pets")
ns:RunAction("follow")
check("Back to route goes back", ns.char.currentGuideId == road, ns.char.currentGuideId)
need = said()
check("the card says where to go on", need and need.text:find("Go on in", 1, true), need and need.text)
ns:LoadGuide("class-hunter-pets", true)
check("the list of routes starts it too", ns.char.currentGuideId == "class-hunter-pets" and not ns.char.manualHold)
for _, id in ipairs({ 6062, 6083, 6082, 6081 }) do
	check("quest " .. id .. " is next", ns:GetLiveStep().quest == id, ns:GetLiveStep().quest)
	if not ns.Quest:IsOnQuest(id) then Client:Accept(id) end
	Client:Finish(id)
	Client:TurnIn(id)
	Client:Fire("QUEST_LOG_UPDATE")
	ns:Refresh()
end
check("done, the road goes on", ns.char.currentGuideId == road, ns.char.currentGuideId)
check("and it is not said again", not said())

-- Two ways to one end: taking one closes the other.
Client.race, Client.raceFile, Client.classFile, Client.level = "Orc", "Orc", "WARLOCK", 20
Client.done = { [1501] = true, [1504] = true }
Client:Fire("PLAYER_LEVEL_UP", 20)
check("the succubus is next for a warlock of 20", said() and said().target == "class-warlock-succubus", said() and said().target)
Client.done[1472] = true
Client:Fire("QUEST_LOG_UPDATE")
ns:Refresh()
check("not after the other way was taken", not said() or said().target ~= "class-warlock-succubus", said() and said().target)
-- Seen in the game: an Orc mage holds the way to Anastasia, though the quest facts list no Orcs for it.
Client.race, Client.raceFile, Client.classFile, Client.level = "Orc", "Orc", "MAGE", 24
Client.done = { [1883] = true, [1884] = true }
Client:Accept(1959)
Client:Finish(1959)
Client:Fire("QUEST_LOG_UPDATE")
ns:Refresh()
check("an Orc mage is told about the robe", said() and said().target == "class-mage-robe", said() and said().target)
for _, guide in ipairs(ns.guides) do
	if guide.class then check(guide.id .. " leads nowhere on its own", not guide.next and guide.maxLevel == 60 and guide.side) end
end
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(wrong == 0 and 0 or 1)
