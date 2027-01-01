-- Lessons to learn: the window comes by itself, and leads to the trainer by the quickest way.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level, Client.faction, Client.race, Client.raceFile = 24, "Horde", "Undead", "Scourge"
Client.class, Client.classFile = "Mage", "MAGE"
-- Kalimdor in one line of yards: Orgrimmar at 0, a camp at 9000, and Undercity over the sea.
local zero = { [1454] = 0, [1413] = 9000, [1414] = 0 }
C_Map.GetWorldPosFromMapPos = function(id, v) return zero[id] and 1 or 0, { x = 0, y = (zero[id] or id * 10000) + v.x * 100 } end
C_Map.GetMapPosFromWorldPos = function() return 0, nil end
local bind, ready, count, taxi = "Nowhere", true, 1, {}
function GetBindLocation() return bind end
C_Item = C_Item or {}
C_Item.GetItemCount = function() return count end
C_Container = C_Container or {}
C_Container.GetItemCooldown = function() return ready and 0 or 100, ready and 0 or 3600, 1 end
local money = 100
function GetMoney() return money end
local ns = Client:Load(root)
Client.map, Client.x, Client.y = 1413, 0.5, 0.5
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local wrong = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then wrong = wrong + 1 end
end
local Window, Trips = ns.SkillsWindow, ns.Trips
-- The docks of the real world mean nothing on this line. tests/ships.lua has them on the real maps.
Trips.ships = { side = "Horde", time = math.huge }
check("not before the world is ready", not Window:IsShown())
Client:Fire("PLAYER_ENTERING_WORLD")
check("the route question goes first", ns.Crossroads:IsShown() and not Window:IsShown())
ns.Crossroads.frame:Hide()
ns:Refresh()
check("then the lessons come by themselves", Window:IsShown())
check("with the price and the purse", Window.frame.total:GetText():find("Icon", 1, true) and Window.frame.purse:GetText():find("Icon", 1, true), Window.frame.purse:GetText())
check("and the trainer", Window.frame.hint:GetText():find("Orgrimmar", 1, true), Window.frame.hint:GetText())
local far
for _, lesson in ipairs(ns.Skills:Pending()) do far = far or (lesson.name:find("Stormwind") or lesson.name:find("Ironforge")) and lesson.name end
check("no lessons of the other side", far == nil, far)
local function line() for _, n in ipairs(ns:GetNeeds()) do if n.id == "skills" then return n end end end
check("the card does not repeat an open window", line() and not line().card)
Client:Fire("PLAYER_REGEN_DISABLED")
check("away in a fight", not Window:IsShown())
Client:Fire("PLAYER_REGEN_ENABLED")
check("back after it", Window:IsShown())
Window:Dismiss()
ns:Refresh()
check("closed, it stays closed", not Window:IsShown())
check("the card still says it, with the price", line().card and line().text:find("Cost:", 1, true), line().text)
local order = {}
for i, n in ipairs(ns:GetNeeds()) do order[n.id] = i end
check("before a dungeon", not order.dungeon or order.skills < order.dungeon)
Client.level = 26
Client:Fire("PLAYER_LEVEL_UP", 26)
ns:Refresh()
check("new lessons bring it back", Window:IsShown())
ns.Reminders:SetOff("skills", true)
Window.frame:Hide()
ns.char.skillsTold = nil
ns:Refresh()
check("unless they are turned off", not Window:IsShown())
ns.Reminders:SetOff("skills", false)

-- The way there.
local function wait() Client.clock = (Client.clock or 0) + 10 end
ns:HandleSlash("trainer")
local function way() wait() return Trips:Say(Trips:Current()) end
check("no flight and no home: on foot", way() == nil and ns:GetNavPoint().mapId == 1454, way())
local nodes = { byId = {} }
for i, n in ipairs({ { "Orgrimmar, Durotar", 1454, 60 }, { "Camp, Barrens", 1413, 40 }, { "Far, Barrens", 1413, 1 } }) do
	nodes[i] = { id = i, name = n[1], mapId = n[2], x = n[3], y = 50 }
	nodes.byId[i] = nodes[i]
end
ns.Flights.nodes = nodes
ns.char.flights = { known = { [1] = true, [2] = true, [3] = false }, seen = { [1] = true } }
check("a flight you have", way() == "Fly from Camp to Orgrimmar.", way())
check("the arrow leads to the flight master", ns:GetNavPoint().mapId == 1413 and ns:GetNavPoint().x == 40)
check("the card says it", ns.Card:Describe().body == "Fly from Camp to Orgrimmar.", ns.Card:Describe().body)
bind = "Valley of Strength"
check("a hearthstone saves more", way() == "Use your hearthstone to Valley of Strength.", way())
ready = false
check("not while it rests", way() == "Fly from Camp to Orgrimmar.", way())
ready, count = true, 0
check("nor without one", way() == "Fly from Camp to Orgrimmar.", way())
count = 1
Client.map, Client.x = 1454, 0.4
check("close by, just walk", way() == nil and ns:GetNavPoint().mapId == 1454, way())
bind = "Somewhere New"
check("an unknown home is not guessed", Trips:Home() == nil)
Client:Fire("HEARTHSTONE_BOUND")
check("until it is set", Trips:Home() and Trips:Home().mapId == 1454)

-- An addon that came later than the character: the flight master close by is asked, once.
ready = false
Client.map, Client.x, Client.y = 1413, 0.4, 0.5
ns.char.flights = nil
check("unknown paths: ask the flight master", way() == "Ask the flight master of Camp for a flight to Orgrimmar.", way())
check("the arrow leads there", ns:GetNavPoint().x == 40 and ns:GetNavPoint().mapId == 1413)
ns.char.flights = { known = { [1] = false, [2] = true }, seen = {} }
check("not for a path known to be missing", way() == nil, way())
ns.char.flights = nil
Client.x = 5
check("nor when the flight master is far", way() == nil, way())
Client.x = 0.4
Client:Fire("TAXIMAP_OPENED")
check("nor again after his map was open", way() == nil, way())
ns.Flights.spoken = nil
ready, Client.map, Client.x = true, 1454, 0.4
ns.char.flights = { known = { [1] = true, [2] = true, [3] = false }, seen = { [1] = true } }

-- The same for the steps of a route, with a wider margin.
ns:ClearTrainerNav()
ns:RegisterGuide({ id = "test", title = "Test", minLevel = 1, maxLevel = 60, text = [[
step
note Take a quest in the city.
accept 990001
goto 1454 50.00 50.00
step
note Take a quest at the camp.
accept 990002
goto 1413 50.00 50.00
step
note Fly to the far camp.
fly 1413 1.00 50.00
goto 1413 40.00 50.00
step
note Fly from the city.
fly 1454 60.00 50.00
goto 1413 40.00 50.00
]] })
ns:LoadGuide("test")
local guide = ns.guidesById.test
local function stand(map, x, index)
	Client.map, Client.x = map, x
	ns.char.currentStep = index
	return way()
end
bind = "Nowhere"
check("a far step by flight", stand(1413, 0.5, 1) == "Fly from Camp to Orgrimmar.", way())
check("the card says so", ns.Card:Describe().body == "Fly from Camp to Orgrimmar.", ns.Card:Describe().body)
local first = ns:GetNavPoint()
check("the arrow leads to the flight master first", first.flight and first.mapId == 1413 and first.x == 40)
check("only for the step in hand", ns:DescribeStep(guide.steps[2]).way == nil)
check("a step close by is a walk", stand(1413, 0.5, 2) == nil and not ns:GetNavPoint().flight, way())
bind = "Valley of Strength"
check("the hearthstone when it saves a lot", stand(1413, 0.5, 1) == "Use your hearthstone to Valley of Strength.", way())
guide.steps[3].action = "hearth"
check("but not when the route wants it soon", stand(1413, 0.5, 1) == "Fly from Camp to Orgrimmar.", way())
guide.steps[3].action = "fly"
bind = "Nowhere"
check("a written flight is its own way", stand(1413, 0.5, 4) == nil and not ns:GetNavPoint().flight, way())
check("a flight without its path is made shorter", stand(1454, 0.5, 3) == "Fly from Orgrimmar to Camp.", way())
ns.Reminders:SetOff("trips", true)
check("it can be turned off", stand(1413, 0.5, 1) == nil and ns:GetNavPoint().mapId == 1454, way())
ns.Reminders:SetOff("trips", false)
function UnitOnTaxi() return true end
check("in the air the arrow shows the place", stand(1413, 0.5, 1) == nil and ns:GetNavPoint().mapId == 1454, way())
UnitOnTaxi = nil
ns:HandleSlash("trainer")
ns.Skills.Pending = function() return {} end
ns:Refresh()
check("all learned, the errand ends", ns.nav == nil)
check("no errors", #Client.errors == 0, Client.errors[1])
if wrong > 0 then os.exit(1) end
