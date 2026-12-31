-- The arrow and the pins point the right way. North is up, the player's facing grows toward the west, and a
-- texture turned by a positive angle turns to the left.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
local ns = Client:Load(root)
ns:RegisterGuide({ id = "test", title = "Test", minLevel = 1, maxLevel = 60, text = [[
step
accept 1
goto 1429 50.00 50.00
]] })
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local guide = ns:EnsureParsed(ns.guidesById.test)
ns.FindSuggestedGuide = function() return guide end
ns.char.currentGuideId, ns.char.followGuideId, ns.char.currentStep = "test", "test", 1
local step = guide.steps[1]
Client.map, Client.x, Client.y = 1429, 0.5, 0.5
local pi = math.pi
local NORTH, WEST, SOUTH, EAST = 0, pi / 2, pi, 3 * pi / 2

local function put(dx, dy)
	step.gotoPoint = { mapId = 1429, x = 50 + dx, y = 50 + dy }
	ns.Arrow:Update()
	ns.Waypoint:Update()
end
-- The nearest turn between two angles.
local function off(a, b)
	local d = (a - b) % (2 * pi)
	return math.min(d, 2 * pi - d)
end

-- Where the thing is on the map, where the player looks, and which way the arrow must lean: 0 is straight on, a quarter is left.
for _, case in ipairs({
	{ "north, looking north", 0, -10, NORTH, 0 },
	{ "west, looking north", -10, 0, NORTH, pi / 2 },
	{ "south, looking north", 0, 10, NORTH, pi },
	{ "east, looking north", 10, 0, NORTH, -pi / 2 },
	{ "west, looking west", -10, 0, WEST, 0 },
	{ "north, looking west", 0, -10, WEST, -pi / 2 },
	{ "south, looking east", 0, 10, EAST, -pi / 2 },
	{ "east, looking south", 10, 0, SOUTH, pi / 2 },
	{ "northwest, looking north", -10, -10, NORTH, pi / 4 },
}) do
	Client.facing = case[4]
	put(case[2], case[3])
	local fill, edge = ns.Arrow.frame.fill, ns.Arrow.frame.edge
	check("arrow: " .. case[1], fill:IsShown() and off(fill:GetRotation(), case[5]) < 0.001, fill:GetRotation())
	check("its outline turns with it", fill:GetRotation() == edge:GetRotation())
end
Client.facing = 0
put(5, 0)
check("the distance is the one walked", ns.Arrow.frame.dist:GetText() == "200 yd", ns.Arrow.frame.dist:GetText())
put(0.1, 0)
check("close by it says so", ns.Arrow.frame.dist:GetText() == "Here", ns.Arrow.frame.dist:GetText())

-- The minimap: 140 wide, 233 yards from the middle to the edge.
local cx, cy = Minimap:GetCenter()
local function pin()
	local x, y = ns.Waypoint.minimapPin:GetCenter()
	return x - cx, y - cy
end
local function near(a, b) return math.abs(a - b) < 0.6 end
local full = 140 / 2 - 8
for _, case in ipairs({ { "north", 0, -3, 0, 1 }, { "south", 0, 3, 0, -1 }, { "west", -3, 0, -1, 0 }, { "east", 3, 0, 1, 0 } }) do
	put(case[2], case[3])
	local x, y = pin()
	local reach = 120 / 233.333 * full
	check("minimap: " .. case[1], ns.Waypoint.minimapPin:IsShown() and near(x, case[4] * reach) and near(y, case[5] * reach), x .. " " .. y)
end
put(-20, 0)
local x, y = pin()
check("far away it stays on the edge", near(x, -full) and near(y, 0), x)
local coin = ns.Waypoint.minimapPin
local function offset(texture) local _, _, _, dx, dy = texture:GetPoint(1) return dx, dy end
check("a point on its rim says it is farther", coin.nubFill:IsShown() and near(offset(coin.nubFill), -11.5))
put(-3, 0)
check("not for a place on the minimap", not coin.nubFill:IsShown())
function GetCVar(name) return name == "rotateMinimap" and "1" or "0" end
for _, case in ipairs({ { "ahead", -3, 0, WEST, 0, 1 }, { "to the right", 0, -3, WEST, 1, 0 }, { "behind", 0, -3, SOUTH, 0, -1 } }) do
	Client.facing = case[4]
	put(case[2], case[3])
	x, y = pin()
	check("turning minimap: " .. case[1], near(x, case[5] * 120 / 233.333 * full) and near(y, case[6] * 120 / 233.333 * full), x .. " " .. y)
end
GetCVar, Client.facing = nil, 0

-- The world map: a quarter across and three quarters down.
local canvas = CreateFrame("Frame", nil, UIParent)
canvas:SetSize(1000, 600)
canvas:SetPoint("CENTER")
WorldMapFrame = CreateFrame("Frame", nil, UIParent)
rawset(WorldMapFrame, "GetCanvas", function() return canvas end)
rawset(WorldMapFrame, "GetMapID", function() return 1429 end)
ns.Waypoint:Create()
put(-25, 25)
local world = ns.Waypoint.worldPin
local wx, wy = world:GetCenter()
check("world map: across", world:IsShown() and near(wx - canvas:GetLeft(), 250), wx - canvas:GetLeft())
-- The foot is 14.4 under the middle, and 9 more leave room for the game's own mark.
check("world map: down", near(canvas:GetTop() - wy + 14.4 + 9, 450), canvas:GetTop() - wy)
check("a stone with the sign of the work", world.shape == "stone" and world.sign:GetTexture():find("sign-accept", 1, true) and not world.core:IsShown())
local function spot() local _, _, _, sx, sy = world:GetPoint(1) return sx, sy end
rawset(WorldMapFrame, "GetCanvasScale", function() return 2 end)
ns.Waypoint:Update()
local sx, sy = spot()
check("the same size on a map drawn twice as large", world:GetScale() == 0.5 and near(sx, 500) and near(sy, -900 + 23.4), sx .. " " .. sy)
rawset(WorldMapFrame, "GetCanvasScale", nil)
ns.Waypoint:Update()
check("and back", world:GetScale() == 1 and near(spot(), 250))
local wide = world.fill:GetWidth()
local _, before = offset(world.fill)
world:GetScript("OnEnter")(world)
ns.Waypoint:Update()
local _, after = offset(world.fill)
check("it grows under the pointer, from its foot", world.fill:GetWidth() > wide and near((after - before), 14.4 * 0.15), after)
world:GetScript("OnLeave")(world)
ns.Waypoint:Update()
check("and shrinks again", world.fill:GetWidth() == wide)

-- A flight first: the stone at the flight master, and the place itself hollow.
local point = ns.Trips.Point
ns.Trips.Point = function() return { mapId = 1429, x = 40, y = 40, flight = true } end
ns.Waypoint:Update()
local other = ns.Waypoint.otherPins[1]
check("the flight master first", world.shape == "stone" and world.sign:GetTexture():find("sign-fly", 1, true))
check("the place after it is hollow", other:IsShown() and other.shape == "hollow" and other.core:IsShown() and other.sign:GetTexture():find("sign-accept", 1, true))
ns.nav = { kind = "repair", name = "Smith", town = "Town", mapId = 1429, x = 20, y = 20 }
ns.Waypoint:Update()
check("for an errand too", other:IsShown() and other.shape == "hollow" and other.sign:GetTexture():find("sign-repair", 1, true))
ns.nav, ns.Trips.Point = nil, point
ns.Waypoint:Update()
check("gone without the flight", not other:IsShown() and world.sign:GetTexture():find("sign-accept", 1, true))
step.spots = { step.gotoPoint, { mapId = 1429, x = 10, y = 10 } }
local others = ns.OtherSpots
ns.OtherSpots = function() return { step.spots[2] } end
ns.Waypoint:Update()
check("another place of a hunt is a dot", other:IsShown() and other.shape == "spot" and not other.sign:IsShown() and not other.core:IsShown())
ns.OtherSpots, step.spots = others, nil

-- Every sign the code names has its picture.
local source = assert(io.open(root .. "/Waypoint.lua", "rb")):read("*a")
local names = { pass = true, confirm = true, vendor = true }
for list in source:gmatch("_SIGN = (%b{})") do for name in list:gmatch('= "(%l+)"') do names[name] = true end end
local count = 0
for name in pairs(names) do
	count = count + 1
	local file = io.open(root .. "/Media/sign-" .. name .. ".tga", "rb")
	check("a picture for " .. name, file ~= nil)
	if file then file:close() end
end
check("all of them", count == 19, count)
check("the minimap pin rests while the map is open", not ns.Waypoint.minimapPin:IsShown())
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(failed == 0 and 0 or 1)
