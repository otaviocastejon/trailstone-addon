-- A dungeon trip from the door to the last hand-in: what starts inside, what is in the bags, and the way home.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level, Client.faction, Client.race, Client.raceFile = 17, "Horde", "Scourge", "Scourge"
local ns = Client:Load(root)
local instance, bag, goals = nil, {}, {}
function IsInInstance() return instance ~= nil end
function GetInstanceInfo() if instance then return instance, "party", 1, "Normal", 5, 0, false, 2999 end end
ns.Compat.BagCounts = function() local c = {} for _, id in ipairs(bag) do c[id] = 1 end return c end
ns.Compat.BagStarters = function() return {} end
local names = { [275443] = "Highly Toxic Strain", [280438] = "Abominable Head", [275521] = "Crest of Lordaeron" }
ns.Compat.ItemName = function(id) return names[id] end
C_QuestLog.GetQuestObjectives = function(id) return goals[id] end
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local function look() ns.Quest.dirty = true ns:Refresh() return ns.Card:Describe() end
local function carry(...) bag = { ... } Client:Fire("BAG_UPDATE_DELAYED") end
local D = ns.Dungeons
for _, id in ipairs({ 356, 99156, 447, 450, 451, 92422 }) do Client.done[id] = true end
Client:Accept(92401) Client:Accept(92421) Client:Accept(95216)
goals[95216] = { { type = "item", text = "Highly Toxic Strain: 0/1", numFulfilled = 0, numRequired = 1 } }
look()
local home = ns.char.currentGuideId
D:StartJourney("lordaeron")
local view = look()
check("first the door", view.step and view.step.enter == "lordaeron", view.text)
check("the door is the real one", view.step.gotoPoint.x == 63.4 and view.step.gotoPoint.y == 67.4)
check("and says what starts inside", view.step.tips[1]:find("97288", 1, true) and not view.step.tips[1]:find("95195", 1, true), view.step.tips[1])

instance = "Ruins of Lordaeron"
view = look()
check("inside the quests are listed", view.inside and view.count == "0 of 3", view.count)
local said = ""
for _, row in ipairs(view.here) do said = said .. row.note .. "; " end
check("with who holds the thing", (said .. table.concat(view.objectives, " ")):find("Highly Toxic Strain (Witherfang)", 1, true) ~= nil, said)
check("and what else starts here", view.next[1] and view.next[1].text == "The Baron: loot Abominable Head", view.next[1] and view.next[1].text)
check("the crest too", view.next[2] and view.next[2].text:find("Crest of Lordaeron", 1, true) ~= nil, view.next[2] and view.next[2].text)
carry(280438)
view = look()
check("a looted head comes first", view.text:find("Use Abominable Head", 1, true) ~= nil and #view.here == 3, view.text)
Client:Accept(97288) carry()
for _, id in ipairs({ 92401, 92421, 95216, 97288 }) do Client:Finish(id) end
view = look()
check("with the rest done, the crest in full", view.text:find("Find Crest of Lordaeron", 1, true) ~= nil and view.body:find("shield", 1, true) ~= nil, view.text)
Client:Accept(95204) Client:Finish(95204)
check("then out", look().text:find("Hand them in outside", 1, true) ~= nil)
UnitIsDeadOrGhost = function() return true end
instance = nil
look()
check("a ghost stays on the trip", ns:OnJourney())
UnitIsDeadOrGhost = function() return false end

local order = {}
for _ = 1, 8 do
	view = look()
	if not ns:OnJourney() then break end
	local step = view.step
	if step.action ~= "turnin" then check("only hand-ins are left", false, view.text) break end
	order[#order + 1] = step.quest
	Client:TurnIn(step.quest)
end
check("every quest is handed in", #order == 5, table.concat(order, ","))
check("and the route goes on", not ns:OnJourney() and ns.char.currentGuideId and not ns.char.currentGuideId:find("^dungeon"), ns.char.currentGuideId)

-- Without a trip: one line on the card offers the way.
Client.done[97288], Client.done[95204] = nil, nil
Client:Accept(97288) Client:Finish(97288)
look()
local need
for _, n in ipairs(ns:GetNeeds()) do if n.action == "dungeonHome" then need = n end end
check("a hand-in is offered off the trip", need and need.text == "Ruins of Lordaeron: 1 quest to hand in.", need and need.text)
if need then
	ns:RunAction(need.action, need.target)
	view = look()
	check("and leads there, not to the door", view.step and view.step.quest == 97288, view.text)
	Client:TurnIn(97288)
	look()
	check("then back again", not ns:OnJourney())
end
-- A reload in the middle of the way home.
Client.done[97288] = nil
Client:Accept(97288) Client:Finish(97288)
Client:Accept(92415)
look()
D:StartJourney("lordaeron")
check("all done means no door", look().step.quest == 97288, look().text)
carry(275521)
need = nil
for _, n in ipairs(ns:GetNeeds()) do if n.id == "starter" then need = n end end
check("a crest in the bags is named outside too", need and need.text:find("Crest of Lordaeron", 1, true) ~= nil)

Client:TurnIn(97288) carry()
look()
check("the last hand-in does not lead back to the door", not ns:OnJourney(), look().text)

-- Everything done: it says so, and still shows the way in.
for _, quest in ipairs(D:VisibleQuests(D:ById("lordaeron"))) do if not Client.done[quest.id] then Client:Accept(quest.id) Client:TurnIn(quest.id) end end
look()
D:StartJourney("lordaeron")
view = look()
check("all done is said", view.text == "You have done every quest in Ruins of Lordaeron. This is the way to the entrance.", view.text)
check("with the way to the door", ns:OnJourney() and view.step.enter == "lordaeron" and ns:GetWaypoint().x == 63.4)
instance = "Ruins of Lordaeron"
check("and said inside", look().text == "You have done every quest in here.", look().text)
instance = nil
look()
check("outside the route goes on", not ns:OnJourney())

-- Above the level of the dungeon: whoever picks it still gets its quests.
Client.level = 19
Client:Accept(5725)
look()
D:StartJourney("rfc")
view = look()
check("a trip at a higher level still fetches the quests", view.step.action == "accept", view.text)
local rahauro, thrall
for i, step in ipairs(ns:GetCurrentGuide().steps) do
	if step.action == "accept" and step.quest == 5723 then rahauro = i elseif step.action == "accept" and step.quest == 5726 then thrall = i end
end
check("the far ones first", rahauro and thrall and rahauro < thrall, tostring(rahauro) .. " " .. tostring(thrall))
local passed = {}
for level = 8, 60, 4 do
	Client.level = level
	for _, dungeon in ipairs(D.list) do
		if D:LeftOutside(dungeon) then
			D:StartJourney(dungeon.id)
			ns.Quest.dirty = true
			ns:Refresh()
			local step = ns:GetCurrentStep()
			if not step or step.enter then passed[#passed + 1] = dungeon.id .. " at " .. level end
		end
	end
end
check("no trip goes to the door with quests left to fetch", #passed == 0, table.concat(passed, ", "))

-- Things before the portal: on the way in, and after the dungeon what is found on both sides.
local function trip(home)
	D:StartJourney("wc", home)
	local list = {}
	for _, step in ipairs(ns:GetCurrentGuide().steps) do
		if step.enter then list[#list + 1] = "door" elseif step.held and ns:IsStepVisible(step) then list[#list + 1] = tostring(step.quest) end
	end
	return table.concat(list, " ")
end
Client.level, Client.log = 19, {}
for _, id in ipairs({ 959, 962, 1486 }) do Client.done[id] = nil Client:Accept(id) end
look()
check("Magglish comes before the door, flowers and hides after", trip() == "959 door 962 1486", trip())
Client.map, Client.x, Client.y = 1413, 0.46, 0.364
check("still at the cave, going home takes him along", trip(true) == "959 door 962 1486", trip(true))
ns.Compat.PlayerMapPos = function() return nil end
check("whoever stands above the cave is said to", ns.Places:Floor(D:ById("wc").quests[5].start) == "above" and ns.Places:Floor(D.ends[6981]) == "peak")
check("from elsewhere it does not lead back", trip(true) == "door", trip(true))
local lost = {}
for quest, places in pairs(D.outside) do
	if not D:DungeonForQuest({ id = quest }) then lost[#lost + 1] = quest end
	for _, place in ipairs(places) do
		if not (place.mapId and place.at and place.at[1] and (place.item or place.note)) or place.item and not (D.goals[quest] or {})[place.item] then lost[#lost + 1] = quest .. " place" end
	end
end
check("every place outside belongs to a goal", #lost == 0, table.concat(lost, ", "))

-- The lists hold together.
local bad = {}
for quest, items in pairs(D.goals) do
	for item, holder in pairs(items) do
		if holder ~= true and holder == "" or D.taken[item] and holder == true then bad[#bad + 1] = quest .. " goal " .. item end
	end
end
for _, dungeon in ipairs(D.list) do
	for _, quest in ipairs(dungeon.quests) do
		if (quest.drop or quest.inside) and not D.starts[quest.id] and not quest.tip then bad[#bad + 1] = quest.id end
		if (quest.drop or quest.inside) and D.ends[quest.id] == nil then bad[#bad + 1] = quest.id .. " has no end" end
		local place = D:EndOf(quest)
		if place and not (place.mapId and place.x and place.y and place.npc) then bad[#bad + 1] = quest.id .. " place" end
	end
end
check("every quest from inside says how it starts and where it ends", #bad == 0, table.concat(bad, ", "))
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(failed == 0 and 0 or 1)
