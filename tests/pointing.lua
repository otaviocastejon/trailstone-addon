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
check("world map: down", near(canvas:GetTop() - wy, 450), canvas:GetTop() - wy)
check("the minimap pin rests while the map is open", not ns.Waypoint.minimapPin:IsShown())
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(failed == 0 and 0 or 1)
