-- Points to pass: the arrow leads through the cave mouth, and never sends a player back out who is already inside.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 6
local ns = Client:Load(root)
ns:RegisterGuide({ id = "test", title = "Test", minLevel = 1, maxLevel = 60, text = [[
step
note Into the mine.
collect 1
via 1429 50.00 50.00 Bridge
via 1429 60.00 50.00 Mine
goto 1429 60.00 56.00
step
note Deeper.
collect 2
via 1429 50.00 50.00 Bridge
via 1429 60.00 50.00 Mine
goto 1429 60.00 57.00
step
note A hunt in the mine.
collect 3
via 1429 60.00 50.00 Mine
goto 1429 60.00 56.00
also 1429 63.00 56.00
step
note Plain.
collect 4
goto 1429 20.00 20.00
]] })
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local steps = ns:EnsureParsed(ns.guidesById.test).steps
local mine, deeper, hunt, plain = steps[1], steps[2], steps[3], steps[4]
local inside = false
function IsIndoors() return inside end
-- One percent of this map is 40 yards.
local function at(step, x, y, wait)
	Client.map, Client.x, Client.y = 1429, x / 100, y / 100
	Client.clock = (Client.clock or 0) + (wait or 1)
	local point = ns:StepPoint(step)
	return point.x .. "," .. point.y
end
local function again() ns.Path.state = nil end

check("from afar, the first point", at(mine, 40, 40) == "50,50")
check("the rest of the way is on the map", #ns:OtherSpots(mine) == 2, #ns:OtherSpots(mine))
check("still the first while walking", at(mine, 42, 42) == "50,50")
at(mine, 45, 45) at(mine, 48, 48)
check("then the mouth", at(mine, 50.2, 50) == "60,50")
check("no way back to a passed point", at(mine, 51, 50) == "60,50")
for x = 53, 59, 2 do at(mine, x, 50) end
check("then the place itself", at(mine, 60, 50.2) == "60,56")
check("nothing left to pass", #ns:OtherSpots(mine) == 0)
for y = 52, 55 do at(mine, 60, y) end
inside = true
check("the next step inside goes straight there", at(deeper, 60, 55.5) == "60,57", at(deeper, 60, 55.5))
again()
check("a reload deep inside does not lead out", at(mine, 62, 54) == "60,56")
again() inside = false
check("the hill above the mine is not inside", at(mine, 62, 54) == "50,50", at(mine, 62, 54))
again()
check("half way along, the next point", at(mine, 55, 50.3) == "60,50")
again()
at(mine, 60, 50)
check("passing a later point counts for the earlier", at(mine, 60, 51) == "60,56")
check("a long errand looks again", at(mine, 40, 40, 30) == "50,50")
again() at(mine, 60, 50) at(mine, 60, 50.2)
check("so does a jump", at(mine, 40, 40) == "50,50")
again() at(mine, 60, 50) at(mine, 60, 51)
for x = 60, 82, 2 do at(mine, x, 51) end
check("and walking far away again", at(mine, 82, 51) == "50,50", at(mine, 82, 51))
again()
check("a hunt starts at the mouth too", at(hunt, 60, 40) == "60,50")
at(hunt, 60, 43) at(hunt, 60, 46) at(hunt, 60, 49)
check("then its nearest place", at(hunt, 60, 50) == "60,56")
check("a plain step is unchanged", ns:StepPoint(plain) == plain.gotoPoint and ns:NextOnPath(plain) == nil)
Client.map = 1
again()
check("a point even with no distance", ns:StepPoint(mine) ~= nil)
print(failed == 0 and "PASS" or failed .. " FAILED")
os.exit(failed == 0 and 0 or 1)
