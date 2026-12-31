-- The minimap button sits on the ring, follows the mouse around it, and stays where it was left.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
local ns = Client:Load(root)
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
Minimap = CreateFrame("Frame", "Minimap")
Minimap.GetWidth = function() return 140 end
Minimap.GetCenter = function() return 500, 400 end
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local button = ns.Minimap.button
local spot
button.SetPoint = function(_, point, relative, _, x, y) spot = { point = point, relative = relative, x = x, y = y } end
local function near(a, b) return math.abs(a - b) < 0.6 end
ns.Minimap:ShowState()
check("it starts at the upper left of the ring", spot.relative == Minimap and near(spot.x, -55.2) and near(spot.y, 55.2), spot.x)
GetCursorPosition = function() return 700, 400 end
ns.Minimap:FollowMouse()
check("to the right", near(spot.x, 78) and near(spot.y, 0), spot.x)
GetCursorPosition = function() return 500, 100 end
ns.Minimap:FollowMouse()
check("below", near(spot.x, 0) and near(spot.y, -78), spot.y)
check("the place is saved", TrailstoneDB.minimap.degrees == 270, TrailstoneDB.minimap.degrees)
ns.Minimap:ShowState()
check("and kept", near(spot.y, -78), spot.y)
check("no errors", #Client.errors == 0, Client.errors[1])
TrailstoneDB.minimap.degrees = 270
ns:ResetPositions()
check("reset puts it back", TrailstoneDB.minimap.degrees == nil and near(spot.x, -55.2), spot.x)
os.exit(failed == 0 and 0 or 1)
