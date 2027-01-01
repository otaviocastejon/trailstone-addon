-- Ships, zeppelins, and the tram: the way to a place over the water, on the real maps. Plays the Horde, then the Alliance.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
-- South and west edge, north and east edge in yards, and the continent.
local maps = {
	[1411] = { -1716, -7249, 1808, -1962, 1 },
	[1412] = { -3835, -3675, 266, 2479, 1 },
	[1413] = { -5143, -7510, 1612, 2622, 1 },
	[1420] = { 824, -1485, 3837, 3033, 0 },
	[1421] = { -1133, -750, 1666, 3449, 0 },
	[1424] = { -1733, -2133, 400, 1066, 0 },
	[1434] = { -15422, -4160, -11168, 2220, 0 },
	[1437] = { -4904, -4525, -2147, -389, 0 },
	[1438] = { 8437, -1277, 11831, 3814, 1 },
	[1439] = { 3966, -3608, 8333, 2941, 1 },
	[1445] = { -5533, -6225, -2033, -974, 1 },
	[1453] = { -9154, -14, -7995, 1722, 0 },
	[1454] = { 1338, -5083, 2273, -3680, 1 },
	[1455] = { -5096, -1504, -4569, -713, 0 },
	[1456] = { -1545, -527, -849, 516, 1 },
	[1457] = { 9532, 1880, 10238, 2938, 1 },
	[1458] = { 1237, -86, 1877, 873, 0 },
}
C_Map.GetWorldPosFromMapPos = function(id, v)
	local m = maps[id]
	if not m then return nil end
	return m[5], { x = m[3] - v.y * (m[3] - m[1]), y = m[4] - v.x * (m[4] - m[2]) }
end
C_Map.GetMapPosFromWorldPos = function() return 0, nil end
Client.level = 19
local side, race = arg and arg[2] or "Horde"
race = side == "Horde" and "Scourge" or "Human"
Client.faction, Client.race, Client.raceFile = side, race, race
local ns = Client:Load(root)
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local Trips = ns.Trips
ns.Compat.HearthReady = function() return false end
ns.Compat.MapName = function(id) return ({ [1453] = "Stormwind", [1454] = "Orgrimmar", [1455] = "Ironforge", [1456] = "Thunder Bluff", [1457] = "Darnassus", [1458] = "Undercity", [1420] = "Tirisfal Glades" })[id] end
local function stand(map, x, y) Client.map, Client.x, Client.y = map, x / 100, y / 100 Client.clock = (Client.clock or 0) + 100 end
local function way(map, x, y, roads)
	local plan = Trips:Plan({ mapId = map, x = x, y = y }, false, false, roads)
	return Trips:Say(plan), plan
end
if side == "Horde" then
	stand(1420, 60, 52)
	local text, plan = way(1456, 70.14, 29.52)
	check("Tirisfal to Thunder Bluff", text == "Take the zeppelin from Undercity to Orgrimmar. Then go on to Thunder Bluff.", text)
	check("the arrow goes to that platform", plan.ship and plan.ship.from.x == 60.70)
	check("Orgrimmar needs no second half", way(1454, 49.6, 50.4) == "Take the zeppelin from Undercity to Orgrimmar.", way(1454, 49.6, 50.4))
	check("the long way south by air", way(1434, 32, 29) == "Take the zeppelin from Undercity to Grom'gol.", way(1434, 32, 29))
	check("a route names its own ship there", way(1434, 32, 29, true) == nil)
	check("but is helped across the sea", way(1454, 49.6, 50.4, true) ~= nil)
	check("no ship for a walk", way(1421, 45, 42) == nil, way(1421, 45, 42))
	check("a trainer on this side of the water comes first", Trips:Cost({ mapId = 1454, x = 49.6, y = 50.4 }, 5000) > 50000 and Trips:Cost({ mapId = 1421, x = 45, y = 42 }, 5000) < 50000)
	stand(1411, 51, 14)
	check("and back", way(1458, 56, 92) == "Take the zeppelin from Orgrimmar to Undercity.", way(1458, 56, 92))
	check("landed, the rest is on foot", way(1456, 70, 29) == nil)
	-- The trip of the owner: the card and the arrow both say it.
	stand(1420, 60, 52)
	Client:Accept(5725)
	ns.Quest.dirty = true
	ns:Refresh()
	ns.Dungeons:StartJourney("rfc")
	stand(1420, 60, 52)
	ns:Refresh()
	local view = ns.Card:Describe()
	check("on the card of a dungeon trip", view.step.quest == 5723 and view.body == "Take the zeppelin from Undercity to Orgrimmar. Then go on to Thunder Bluff.", view.body)
	local point = ns:GetNavPoint()
	check("and on the arrow", point and point.mapId == 1420 and point.x == 60.70, point and point.mapId)
	check("no errors", #Client.errors == 0, Client.errors[1])
	arg = { [0] = arg[0], root, "Alliance" }
	local old = os.exit
	os.exit = function(code) old((failed > 0 or code ~= 0) and 1 or 0) end
	for name in pairs(_G) do if type(name) == "string" and name:find("^Trailstone") then _G[name] = nil end end
	dofile(root .. "/tests/ships.lua")
else
	stand(1453, 60, 60)
	check("Stormwind to Ironforge", way(1455, 50, 50) == "Take the Deeprun Tram from Stormwind to Ironforge.", way(1455, 50, 50))
	local text, plan = way(1457, 50, 50)
	check("Stormwind to Darnassus starts with the tram or the road", plan and plan.kind == "ship", text)
	stand(1437, 8, 58)
	check("Menethil to Darnassus", way(1457, 50, 50) == "Take the boat from Menethil Harbor to Auberdine. Then go on to Darnassus.", way(1457, 50, 50))
	stand(1439, 36, 44)
	check("nobody walks to Teldrassil", way(1457, 50, 50) == "Take the boat from Auberdine to Rut'theran Village. Then go on to Darnassus.", way(1457, 50, 50))
	local _, back = way(1420, 60, 52)
	check("no zeppelin for the Alliance", back and back.ship.ship.kind == "boat", back and back.ship.ship.kind)
	check("no errors", #Client.errors == 0, Client.errors[1])
end
os.exit(failed == 0 and 0 or 1)
