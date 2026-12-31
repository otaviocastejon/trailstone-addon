-- The full window: routes grouped by level behind "Change route", and services with what you need first.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 20
local ns = Client:Load(root)
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local Viewer, Compat = ns.Viewer, ns.Compat
Viewer:Open("guide")
check("four tabs", #Viewer.frame.tabs == 4, #Viewer.frame.tabs)
Viewer.frame.changeRoute:GetScript("OnClick")()
check("change route offers the ones that suit the level", ns.Crossroads.frame and ns.Crossroads.frame:IsShown())
ns.Crossroads.frame.all:GetScript("OnClick")()
check("and all routes are one click further", Viewer.tab == "guides" and Viewer.frame.guidesBack:IsShown() and not Viewer.frame.listBack:IsShown())

local function shownRoutes()
	local count, past = 0, 0
	for i = 1, #Viewer.guideRows do
		if Viewer.guideRows[i]:IsShown() then
			count = count + 1
			past = past + (ns:GuideLevelRole(ns.guidesById[Viewer.guideRows[i].guideId]) == "past" and 1 or 0)
		end
	end
	return count, past
end
local folded, past = shownRoutes()
check("routes behind the level are folded", past == 0 and folded > 0, past)
Viewer.frame.routeHeads[4]:GetScript("OnClick")()
local all
all, past = shownRoutes()
check("and unfold on a click", past > 0 and all == folded + past, past)
Viewer.frame.guidesReturn:GetScript("OnClick")()
check("back returns to the guide", Viewer.tab == "guide" and Viewer.frame.listBack:IsShown())

local gear, bags = 100, 10
Compat.LowestDurabilityPct = function() return gear end
Compat.FreeBagSlots = function() return bags end
ns.Skills.Count = function() return 0 end
Viewer:ShowTab("trainers")
local function row(i)
	local card = Viewer.trainCards[i]
	return card and card:IsShown() and card.service or nil
end
check("nothing needed, nothing on top", not row(1).need and not Viewer.frame.trainHeads[1]:IsShown())
gear, bags = 20, 1
Viewer:UpdateTrainers()
check("worn gear comes first", row(1).kind == "repair" and row(1).need)
check("then full bags", row(2).kind == "vendor" and row(2).need)
check("the rest stays below", not row(3).need)
Viewer.trainCards[1].go:GetScript("OnClick")()
check("Go leads there", ns.nav and ns.nav.kind == "repair")
check("and the row can stop it", row(1).going)
Viewer.trainCards[1].go:GetScript("OnClick")()
check("Stop returns to the route", ns.nav == nil)
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(failed == 0 and 0 or 1)
