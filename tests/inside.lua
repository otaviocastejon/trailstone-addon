-- Inside a dungeon: no arrow, and the card lists the quests brought along.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level, Client.faction, Client.race, Client.raceFile = 18, "Horde", "Orc", "Orc"
local ns = Client:Load(root)
local instance
function IsInInstance() return instance ~= nil end
function GetInstanceInfo() if instance then return instance[1], instance[2], 1, "Normal", 5, 0, false, instance[3] end end
C_QuestLog.GetQuestObjectives = function(id) return { { type = "item", text = "3/10 Thing", numFulfilled = 3, numRequired = 10 } } end
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
Client:Accept(962) Client:Accept(1486) Client:Accept(1487)
check("outside nothing changes", not ns.Inside:Active() and not ns.Card:Describe().inside)
instance = { "Wailing Caverns", "party", 43 }
ns:Refresh()
local view = ns.Card:Describe()
check("the card stays", ns.Card:IsShown() and view.inside and view.title == "Wailing Caverns", view.title)
check("the arrow goes", not ns.Arrow.frame:IsShown())
check("one quest in full, two below", view.text and view.objectives[1] == "3/10 Thing" and #view.here == 2 and view.count == "0 of 3", view.count)
check("with their counts", view.here[1].text:find("3/10", 1, true) ~= nil, view.here[1].text)
-- Six quests, and the one with kills in the middle of them.
local plainGoals = C_QuestLog.GetQuestObjectives
C_QuestLog.GetQuestObjectives = function(id)
	if id ~= 1487 then return plainGoals(id) end
	local list = {}
	for i, name in ipairs({ "Ravager", "Viper", "Shambler", "Dreadfang" }) do list[i] = { type = "monster", text = "Deviate " .. name .. " slain: " .. i .. "/7", numFulfilled = i, numRequired = 7 } end
	return list
end
for _, id in ipairs({ 1491, 959, 914 }) do Client:Accept(id) end
ns.Quest.dirty = true
ns:Refresh()
view = ns.Card:Describe()
check("the kills come first, each kind on its line", #view.objectives == 4 and view.objectives[4]:find("Dreadfang slain: 4/7", 1, true) ~= nil, table.concat(view.objectives, "|"))
check("no quest is hidden", #view.here == 5 and view.more == 0, #view.here .. " +" .. view.more)
check("every row is drawn", ns.Card.frame.here[5].text:IsShown() and ns.Card.frame.lines[4].name:IsShown() and not ns.Card.frame.here[6].text:IsShown())
-- Each quest says how: picked up, looted from somebody, or from which bosses.
local texts = { [962] = { "Serpentbloom" }, [1486] = { "Deviate Hide" }, [914] = { "Gem of Cobrahn", "Gem of Anacondra", "Gem of Pythas" } }
local withKills = C_QuestLog.GetQuestObjectives
C_QuestLog.GetQuestObjectives = function(id)
	if not texts[id] then return withKills(id) end
	local list = {}
	for i, name in ipairs(texts[id]) do list[i] = { type = "item", text = name .. ": 0/1", numFulfilled = 0, numRequired = 1, finished = name == "Gem of Anacondra" } end
	return list
end
local itemName = ns.Compat.ItemName
ns.Compat.ItemName = function(id) return ({ [9738] = "Gem of Cobrahn", [9739] = "Gem of Anacondra", [9740] = "Gem of Pythas" })[id] end
ns.Quest.dirty = true
ns:Refresh()
local how = {}
for _, row in ipairs(ns.Card:Describe().here) do how[row.how or ""] = row.icon end
check("what lies there is picked up", how["Find and pick up: Serpentbloom. More outside the portal."] ~= nil)
check("what creatures drop is looted", how["Kill any deviate creature and loot Deviate Hide. More outside the portal."] ~= nil)
check("the bosses left are named", how["Kill and loot: Lord Cobrahn, Lord Pythas."] ~= nil)
check("each with its own icon", how["Find and pick up: Serpentbloom. More outside the portal."] ~= how["Kill any deviate creature and loot Deviate Hide. More outside the portal."])
local last = ns.Card:Describe().here
check("what is only outside comes last and says so", last[#last].how and last[#last].how:find("Outside the portal: ", 1, true) == 1, last[#last].how)
ns.Compat.ItemName = itemName
for _, id in ipairs({ 1491, 959, 914 }) do Client:TurnIn(id) end
C_QuestLog.GetQuestObjectives = plainGoals
ns.Quest.dirty = true
Client:Finish(962) Client:Finish(1486)
check("finished quests are ticked off", ns.Card:Describe().count == "2 of 3" and #ns.Card:Describe().here == 0)
Client:Finish(1487)
check("then what still starts in here", ns.Card:Describe().text:find("Mutanus", 1, true) ~= nil, ns.Card:Describe().text)
Client:Accept(6981) Client:TurnIn(6981)
ns.Quest.dirty = true
ns:Refresh()
check("then it says so", ns.Card:Describe().text:find("Hand them in outside", 1, true) ~= nil, ns.Card:Describe().text)
instance = { "Scarlet Monastery", "party", 189 }
check("wings share one door", #ns.Inside:Dungeons() == 4 and ns.Card:Describe().title == "Scarlet Monastery")
check("no quests, plain words", ns.Card:Describe().text == "You carry no quest for this dungeon.")
instance = { "Ban'ethil Barrow Den", "party", 99999 }
check("a new dungeon is known by name", ns.Inside:Dungeons() and ns.Inside:Dungeons()[1].id == "banethil")
instance = { "Warsong Gulch", "pvp", 489 }
ns:Refresh()
check("a battleground still hides the card", not ns.Card:IsShown())
instance = { "Wailing Caverns", "party", 43 }
ns.db.hidden = true
ns:Refresh()
check("hide everything wins", not ns.Card:IsShown())
ns.db.hidden, instance = false, nil
ns:Refresh()
check("back outside the route returns", ns.Card:IsShown() and not ns.Card:Describe().inside)
local bad
for _, list in ipairs({ ns.Dungeons:VisibleList() }) do for _, d in ipairs(list) do if not ns.Dungeons:ById(d.id) then bad = d.id end end end
check("no errors", #Client.errors == 0 and not bad, Client.errors[1] or bad)
os.exit(failed == 0 and 0 or 1)
