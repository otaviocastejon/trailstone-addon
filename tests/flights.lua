-- Flight paths: believed only from a flight master's own map, and a flight step without its path becomes a walk.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 10
-- One world for every map: the zone and the continent use the same coordinates here, 40 yards to a percent.
C_Map.GetWorldPosFromMapPos = function(id, v) return id == 1414 and 1 or 0, { x = -v.y * 4000, y = -v.x * 4000 } end
C_Map.GetMapPosFromWorldPos = function(_, v) return 0, { x = -v.y / 4000, y = -v.x / 4000 } end
Enum = Enum or {}
Enum.FlightPathFaction = { Neutral = 0, Horde = 1, Alliance = 2 }
local function at(x, y) return { x = x / 100, y = y / 100 } end
C_TaxiMap = { GetTaxiNodesForMap = function(id)
	if id == 1414 then return { { nodeID = 90, name = "Far, Kalimdor", position = at(50, 50), faction = 0, isUndiscovered = false } } end
	if id ~= 1415 then return {} end
	return {
		{ nodeID = 1, name = "Home, Elwynn", position = at(50, 50), faction = 2, isUndiscovered = false },
		{ nodeID = 12, name = "Town, Westfall", position = at(90, 50), faction = 2, isUndiscovered = false },
		{ nodeID = 3, name = "Camp, Redridge", position = at(10, 50), faction = 2, isUndiscovered = false },
		{ nodeID = 4, name = "Fort, Hordeland", position = at(52, 50), faction = 1, isUndiscovered = false },
	}
end }
local ns = Client:Load(root)
ns:RegisterGuide({ id = "test", title = "Test", minLevel = 1, maxLevel = 60, text = [[
step
note Fly to Town.
fly 1429 90.00 50.00
goto 1429 90.00 50.00
step
note Fly from Home to Town.
tip On foot, take the west road.
nopath
fly 1429 90.00 50.00
goto 1429 50.00 50.00
step
note Learn the Camp path.
path
goto 1429 10.00 50.00
]] })
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local guide = ns:EnsureParsed(ns.guidesById.test)
local open, from, learn = guide.steps[1], guide.steps[2], guide.steps[3]
local Flights = ns.Flights
local function stand(x, y) Client.map, Client.x, Client.y = 1429, x / 100, y / 100 Client.clock = (Client.clock or 0) + 5 end
local function way(step) local p = ns:GetTravelWaypoint(step) return p.x .. "," .. p.y end
local map = {}
function NumTaxiNodes() return #map end
function TaxiNodeName(i) return map[i][1] end
function TaxiNodeGetType(i) return map[i][2] end

stand(52, 50)
check("the game calling every path found is not believed", Flights:Knows(open.destPoint) == nil, Flights:Knows(open.destPoint))
check("nothing is said before a flight master was met", ns:DescribeStep(open).notice == nil)
check("the way stays as written", way(from) == "50,50" or way(from) == "90,50", way(from))
check("a flight master of the other side is not listed", #Flights:Nodes() == 4, #Flights:Nodes())

local unknown = Flights:Need(open)
check("a flight master nobody has asked is worth a line", unknown and unknown.target == 1 and unknown.text:find("Speak with", 1, true), unknown and unknown.text)
local first = { Human = 2, Dwarf = 6, Gnome = 6, NightElf = 27, Orc = 23, Troll = 23, Scourge = 11, Undead = 11, Tauren = 22 }
for race, id in pairs(first) do
	Client.raceFile = race
	check("the first path of " .. race, Flights:KnowsNode({ id = id }) == true and Flights:KnowsNode({ id = 1, mapId = 1429, x = 50, y = 50 }) == nil)
end
Client.raceFile = "Skyborne"
check("none is made up for another race", Flights:KnowsNode({ id = 2, mapId = 1429, x = 1, y = 1 }) == nil)
Client.raceFile = "Human"

map = { { "Home, Elwynn", "CURRENT" }, { "Town, Westfall", "DISTANT" } }
Client:Fire("TAXIMAP_OPENED")
check("the path under your feet is yours", Flights:Knows({ mapId = 1429, x = 50, y = 50 }) == true)
check("one only passed through is not", Flights:Knows(open.destPoint) == false)
check("one not on the map is not", Flights:Knows(learn.gotoPoint) == false)
check("another continent stays unknown", Flights:KnowsNode(Flights:Nodes().byId[90]) == nil)
check("a missing path is a walk", way(open) == "90,50" and way(from) == "90,50", way(from))
local notice = ns:DescribeStep(open).notice
check("and says so", notice and notice:find("path to Town yet", 1, true), notice)
notice = ns:DescribeStep(from).notice
check("with the way on foot when it is written", notice and notice:find("west road", 1, true), notice)

check("a path to learn is not done", not ns:IsStepComplete(learn, guide))
stand(12, 50)
local need = Flights:Need(open)
check("an unlearned flight master close by is worth a line", need and need.target == 3, need and need.text)
check("not when the step already goes there", Flights:Need(learn) == nil)
ns:RunAction("flight", 3)
check("its button leads there", ns.nav and ns.nav.kind == "flight" and ns.nav.x == 10, ns.nav and ns.nav.x)
check("in words", ns:DescribeTrainerNav().headline:find("Camp", 1, true))
ERR_NEWTAXIPATH = "New flight path discovered!"
Client:Fire("UI_INFO_MESSAGE", 1, "Something else")
check("other messages teach nothing", Flights:Knows(learn.gotoPoint) == false)
Client:Fire("UI_INFO_MESSAGE", 1, ERR_NEWTAXIPATH)
check("a new path is noted", Flights:Knows(learn.gotoPoint) == true)
check("the errand ends", ns.nav == nil)
check("the step ends by itself", ns:IsStepComplete(learn, guide))
check("no line any more", Flights:Need(open) == nil)

stand(49, 52)
map = { { "Home, Elwynn", "CURRENT" }, { "Town, Westfall", "REACHABLE" }, { "Camp, Redridge", "REACHABLE" } }
Client:Fire("TAXIMAP_OPENED")
check("a learned path", Flights:Knows(open.destPoint) == true)
stand(40, 50)
check("a flight without a start goes to the closest flight master", way(open) == "50,50", way(open))
stand(14, 50)
check("and that can change", way(open) == "10,50", way(open))
stand(85, 50)
check("close to the end, walk", way(open) == "90,50", way(open))
stand(40, 50)
check("a written start is kept", way(from) == "50,50", way(from))
check("no notice with the path", ns:DescribeStep(open).notice == nil)

map = { { "Heim, Wald", "CURRENT" } }
ns.char.flights = { known = {}, seen = {} }
Client:Fire("TAXIMAP_OPENED")
check("names that match nothing prove nothing", Flights:Knows(open.destPoint) == nil)
ns:HandleSlash("flights")
check("no errors", #Client.errors == 0, Client.errors[1])
if failed > 0 then os.exit(1) end
