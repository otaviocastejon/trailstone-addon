-- Danger close by: said for a moment, to those it can hurt, and not by a step that sends the player there.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level, Client.faction = 20, "Alliance"
local clock = 1000
local ns = Client:Load(root)
GetTime = function() return clock end
Client.map, Client.x, Client.y = 1431, 0.50, 0.20
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local Danger = ns.Danger
local function look(seconds)
	clock = clock + (seconds or 2)
	Danger:Look()
	local need = Danger:Need()
	return need and need.text
end
local function go(map, x, y) Client.map, Client.x, Client.y = map, x / 100, y / 100 end
ns:RegisterGuide({ id = "walk", title = "walk", minLevel = 10, maxLevel = 60, text = [[
step
kill 1
goto 1431 50.00 20.00
step
kill 2
goto 1431 75.00 51.00 Stitches
step
kill 3
goto 1434 40.00 60.00
]] })
Client:Accept(1) Client:Accept(2) Client:Accept(3)
ns:LoadGuide("walk")
ns.char.currentStep = 1
local function on(index) ns.GetLiveStep = function() return ns.guidesById.walk.steps[index], ns.guidesById.walk end end
on(1)
check("nothing near, nothing said", not look(), Danger:Need() and Danger:Need().text)
go(1431, 73, 57)
check("Stitches on his round is said", (look() or ""):find("Stitches walks around here. Elite, level 35", 1, true), look())
local listed
for _, need in ipairs(ns:GetNeeds()) do listed = listed or need.id == "danger" end
check("it stands on the list", listed)
Client.combat = true
check("nothing new in a fight", not Danger:Need())
Client.combat = false
check("gone after a moment", not look(60))
check("and it stays gone while near", not look(500) and not look(500))
go(1431, 50, 20) look()
clock = clock + 700
go(1431, 73, 57)
check("back after a good while away", look())
clock = clock + 2000
on(2)
check("silent when the step is about him", not look())
on(1)
Client.level = 40
check("silent for a much stronger character", not look())
ns.OneLife = function() return true end
check("with one life it is said for longer", look())
ns.OneLife = function() return false end
Client.level = 20
go(1434, 40, 60)
on(1)
check("a map far above is said", (look() or ""):find("start at about level 30, and you are 20", 1, true), Danger:Need() and Danger:Need().text)
on(3)
check("not when the route leads there", not look())
on(1)
Client.level = 27
check("not when it is only a little above", not look())
ns.Reminders:SetOff("danger", true)
Client.level, clock = 20, clock + 5000
look()
local need = ns:GetNeed(true)
check("the kind can be turned off", not need or need.id ~= "danger")
-- The list itself: whole numbers on the map, fair levels, and only maps of the game.
local good, count = true, 0
for mapId, list in pairs(Danger.places) do
	for _, place in ipairs(list) do
		count = count + 1
		if #place == 0 or #place % 2 ~= 0 or not place.level or place.level < 5 or place.level > 63 or not place.yards then good = mapId end
		for i = 1, #place do if place[i] < 1 or place[i] > 99 then good = mapId end end
	end
end
check("every place is well formed", good == true and count > 50, tostring(good) .. " " .. count)
print(failed == 0 and "danger: all good" or failed .. " failed")
os.exit(failed == 0 and 0 or 1)
