-- A dungeon trip: it moves on by itself, survives a new level and a login, and leads back to the route.
-- Then the errors kept for a report, the price of a trainer, and the room in a quiver.
local root = arg and arg[1] or "."
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local Client, ns
-- Without "saved" a new character, with it the same one after a login.
local function login(level, saved)
	local account, character = TrailstoneDB, TrailstoneCharDB
	for name in pairs(_G) do
		if type(name) == "string" and name:find("^Trailstone") then _G[name] = nil end
	end
	local before = Client
	Client = dofile(root .. "/tests/client.lua")
	Client.level, Client.faction, Client.race, Client.raceFile, Client.map = level, "Horde", "Orc", "Orc", 1413
	if saved then
		TrailstoneDB, TrailstoneCharDB = account, character
		Client.log, Client.done = before.log, before.done
	end
	ns = Client:Load(root)
	Client:Fire("ADDON_LOADED", "Trailstone")
	Client:Fire("PLAYER_LOGIN")
	Client:Fire("PLAYER_ENTERING_WORLD")
	Client:Flush()
end
local function note() return ns:GetCurrentStep().notes[1] end
local function current() return ns.char.currentGuideId end
local function doStep()
	local step = ns:GetCurrentStep()
	if step.quest and step.action == "accept" then
		Client:Accept(step.quest)
	elseif step.quest then
		Client:TurnIn(step.quest)
	else
		ns:ConfirmStep()
	end
	Client:Flush()
end
local function noErrors(what) check(what .. ": no errors", #Client.errors == 0, Client.errors[1]) end

login(18)
local road = current()
ns.Dungeons:StartJourney("wc")
Client:Flush()
check("the trip starts", current() == "dungeon-wc", current())
check("and the route is only set aside", ns.char.followGuideId == road, ns.char.followGuideId)
local first = note()
doStep()
check("a finished step makes room for the next", note() ~= first and not ns:IsStepComplete(ns:GetCurrentStep()), note())
local plan = ns:GetPlan()
for i = 1, #plan do
	if plan[i].step.notes[1] == first and plan[i].guide.dungeon then
		ns:GoToPlanIndex(i)
		break
	end
end
Client:Fire("QUEST_LOG_UPDATE")
Client:Flush()
check("a finished step can be read again", note() == first, note())
ns:LoadGuide("dungeon-wc", true)
Client:Flush()

local place = note()
Client.level = 19
Client:Fire("PLAYER_LEVEL_UP", 19)
Client:Flush()
check("a new level does not end the trip", current() == "dungeon-wc" and note() == place, current() .. ": " .. note())
if not ns.Viewer.frame:IsShown() then ns.Viewer:Toggle() end
ns.Viewer:Update()
check("the window has the button of the step", ns.Viewer.frame.confirm:IsShown() == (ns:GetCurrentStep().confirm and true or false))
noErrors("under way")

login(19, true)
check("after a login the trip is at the same step", current() == "dungeon-wc" and note() == place, current() .. ": " .. note())
local steps = 0
while current() == "dungeon-wc" and steps < 60 do
	doStep()
	steps = steps + 1
end
check("the last step leads back to the route", current() == road and not ns.char.manualHold, current())
ns.Dungeons:StartJourney("wc")
Client:Flush()
check("and the trip can be asked for again", current() == "dungeon-wc" and not ns:IsStepComplete(ns:GetCurrentStep()), current())
noErrors("to the end")

-- A dungeon for other levels was picked by hand, so the arrow follows it all the same.
login(40)
road = current()
ns.Dungeons:StartJourney("wc")
Client:Flush()
check("a trip for lower levels is followed too", ns:OnJourney() and ns.char.followGuideId == road, ns.char.followGuideId)
noErrors("a low dungeon")

login(18)
local update = ns.Card.Update
ns.Card.Update = function() error("the card broke") end
Client:Fire("QUEST_LOG_UPDATE")
Client:Flush()
ns.Card.Update = update
check("an error after a timer is in the report", ns.Report:Text():find("the card broke", 1, true) ~= nil)
check("and the game hears of it once", #Client.errors == 1, #Client.errors)
Client.errors = {}

local teaches, price = 0, 8000
C_Trainer = { GetTrainerType = function() return teaches end }
function GetNumTrainerServices() return 2 end
function GetTrainerServiceInfo(i) return "Lesson " .. i, "", "available" end
function GetTrainerServiceCost() return price end
local function visit() Client:Fire("TRAINER_SHOW") Client:Fire("TRAINER_CLOSED") Client:Flush() end
visit()
check("a class trainer sets the price of the class", ns.Skills:TotalCost() == 16000, ns.Skills:TotalCost())
teaches, price = 2, 50
visit()
check("a profession trainer does not", ns.Skills:TotalCost() == 16000 and ns.cachedProfessionCost == nil, ns.Skills:TotalCost())

C_Container = C_Container or {}
C_Container.GetContainerNumFreeSlots = function(bag)
	if bag == 0 then return 3, 0 elseif bag == 1 then return 12, 1 end
	return 0, 0
end
check("a quiver is no room for loot", ns.Compat.FreeBagSlots() == 3, ns.Compat.FreeBagSlots())
noErrors("the rest")
os.exit(failed == 0 and 0 or 1)
