-- The leveling record and the time of a flight: counted right over a level, and only from what was seen.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level, Client.xp, Client.faction, Client.race, Client.raceFile = 15, 400, "Horde", "Orc", "Orc"
local clock = 1000
local taxiNames, taken = { "Orgrimmar, Durotar", "Crossroads, The Barrens" }, nil
function TakeTaxiNode(i) taken = i end
function hooksecurefunc(name, work) local old = _G[name] _G[name] = function(...) old(...) work(...) end end
function TaxiNodeName(i) return taxiNames[i] end
local ns = Client:Load(root)
GetTime = function() return clock end
Client.map, Client.x, Client.y = 1413, 0.50, 0.50
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local Record = ns.Record
local function levels() return ns.char.record.levels end
local function xp(have) Client.xp = have Client:Fire("PLAYER_XP_UPDATE", "player") end
Record:Tick(600)
xp(500)
Client:Fire("QUEST_TURNED_IN", 1, 200, 0)
xp(700)
check("a level met halfway is marked", levels()[15].part)
check("experience and its part from quests", levels()[15].xp == 300 and levels()[15].quests == 200, levels()[15].xp)
check("time on the level and the map", levels()[15].time == 600 and ns.char.record.maps[1413].time == 600)
-- The experience of the new level comes first, then the level.
xp(100)
check("what was left of the level goes to the old one", levels()[15].xp == 700, levels()[15].xp)
Client.level = 16
Client:Fire("PLAYER_LEVEL_UP", 16)
xp(250)
Record:Tick(1800)
clock = clock + 1800
check("the new level counts on its own", levels()[16] and levels()[16].xp == 150 and not levels()[16].part, levels()[16] and levels()[16].xp)
check("nothing is counted twice", levels()[15].xp == 700)
-- The level first, then the experience.
Client:Fire("QUEST_TURNED_IN", 2, 600, 0)
Client.level = 17
Client:Fire("PLAYER_LEVEL_UP", 17)
local said
local realPrint = ns.Print
ns.Print = function(_, text) said = text end
C_Timer.After = function(_, work) work() end
xp(50)
check("the other order counts the same", levels()[16].xp == 950, levels()[16].xp)
check("the chat says how the level went", said and said:find("Level 16 took 30 min, 63% of the XP from quests", 1, true), said)
Client:Fire("PLAYER_DEAD")
check("a death is noted", levels()[17].deaths == 1)
Record:Tick(1000)
xp(350)
check("the pace gives the time to the next level", Record:Headline() == "Level 17 for 17 min. 1100 XP an hour, so about 36 min to level 18.", Record:Headline())
ns.Print = realPrint
Record:Toggle()
check("the window opens with a row for each level", Record.frame:IsShown() and Record.frame.rows[3]:IsShown() and not Record.frame.rows[4]:IsShown())
Record:Toggle()
UnitIsAFK = function() return true end
Record:Tick(500)
check("time away is no time", levels()[17].time == 1000, levels()[17].time)
UnitIsAFK = nil

-- Flights.
local Flights, Compat = ns.Flights, ns.Compat
local A = { id = 23, name = "Orgrimmar, Durotar", mapId = 1413, x = 62, y = 19 }
local B = { id = 25, name = "Crossroads, The Barrens", mapId = 1413, x = 51.5, y = 30.3 }
Flights.nodes = { A, B, byId = { [23] = A, [25] = B } }
local air = false
Compat.OnTaxi = function() return air end
local function at(node) Client.map, Client.x, Client.y = node.mapId, node.x / 100, node.y / 100 end
at(A)
TakeTaxiNode(2)
check("the click still takes the flight", taken == 2)
check("nothing is said on the ground", not Flights:LandingNeed())
air = true
Flights:Watch()
check("the first flight is a guess", (Flights:LandingText() or ""):find("Landing in Crossroads in about", 1, true), Flights:LandingText())
clock = clock + 125
Flights:Watch()
air = false
at(B)
Flights:Watch()
check("the landing notes the time", ns.db.flightTimes and ns.db.flightTimes["23>25"] == 125, ns.db.flightTimes and ns.db.flightTimes["23>25"])
at(A)
TakeTaxiNode(2)
air = true
Flights:Watch()
clock = clock + 60
check("the next time it counts down", Flights:LandingText() == "Landing in Crossroads in 1:05.", Flights:LandingText())
local seen
for _, need in ipairs(ns:GetNeeds()) do seen = seen or need.id == "landing" end
check("and the card has the line", seen)
air = false
Flights:Watch()
check("a flight that ends elsewhere changes nothing", ns.db.flightTimes["23>25"] == 125)
at(B)
TakeTaxiNode(1)
air = true
Flights:Watch()
check("the way back is about as long", (Flights:LandingText() or ""):find("Landing in Orgrimmar in about 3 min", 1, true), Flights:LandingText())
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(failed == 0 and 0 or 1)
