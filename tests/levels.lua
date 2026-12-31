-- A quest is held until its level, comes back when it opens, and says so meanwhile.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 3
local ns = Client:Load(root)
ns:RegisterGuide({ id = "test", title = "Test", minLevel = 1, maxLevel = 9, next = "later", text = [[
step
note Take one.
accept 1
goto 1429 10.00 50.00
step
note Take the late one.
opens 5
accept 2
goto 1429 20.00 50.00
step
note Take what follows it.
after 2
accept 3
goto 1429 20.00 50.00
step
note Take four.
accept 4
goto 1429 30.00 50.00
step
note Take five.
accept 5
goto 1429 40.00 50.00
step
note Take six.
accept 6
goto 1429 50.00 50.00
step
note Far away.
accept 7
goto 1436 50.00 50.00
step
note Test is done for now.
confirm]] })
ns:RegisterGuide({ id = "later", title = "Later", minLevel = 7, maxLevel = 9, text = "step\nnote Later.\naccept 90\ngoto 1436 10.00 10.00" })
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local guide = ns:EnsureParsed(ns.guidesById.test)
for i = #ns.guides, 1, -1 do
	if ns.guides[i].id ~= "test" and ns.guides[i].id ~= "later" then table.remove(ns.guides, i) end
end
local function at() return ns.char.currentGuideId .. ns:GetCurrentStep().index end
local function level(n) Client.level = n Client:Fire("PLAYER_LEVEL_UP", n) end
ns.char.currentGuideId, ns.char.currentStep = "test", 1
ns:SyncProgress("sync")
check("starts at the first", at() == "test1", at())
check("a closed quest is not promised next", ns.Card:Describe().next[1].text == "Take four.", ns.Card:Describe().next[1].text)
Client:TurnIn(1)
check("the closed quest is passed", at() == "test4", at())
local list = ns:GetLeftOut(guide)
check("and explained", #list == 0 or list[1].text == "Opens at level 5.", list[1] and list[1].text)
Client:TurnIn(4) Client:TurnIn(5) Client:TurnIn(6)
check("work goes on elsewhere", at() == "test7", at())
list = ns:GetLeftOut(guide)
check("the reason is its level", list[1].text == "Opens at level 5." and not list[1].canReturn, list[1].text)
level(5)
check("not fetched from another map in mid route", at() == "test7", at())
level(4) Client:TurnIn(7)
check("with nothing else, it waits for the quest", at() == "test2", at())
check("and says for what level", ns.Card:Describe().reward == "Opens at level 5. About 1000 XP to go.", ns.Card:Describe().reward)
level(5)
check("then it is simply the next step", at() == "test2" and ns.Card:Describe().reward ~= "Opens at level 5.", at())
Client:TurnIn(2)
check("what follows is not lost either", at() == "test3", at())
Client:TurnIn(3)
check("then the closing words", at() == "test8", at())
ns.char.waited = nil
level(7) ns:ConfirmStep()
check("and the next route", at() == "later1", at())

-- On every real route: no quest opens after the route has ended, and none is written that opens at its start.
local late, idle, opens = 0, 0, 0
local fresh = dofile(root .. "/tests/client.lua"):Load(root)
for _, route in ipairs(fresh.guides) do
	fresh:EnsureParsed(route)
	for i, step in ipairs(route.steps) do
		if step.opens then
			opens = opens + 1
			if step.opens > route.maxLevel then late = late + 1 print("too late", route.id, i) end
			if step.opens <= route.minLevel then idle = idle + 1 print("says nothing", route.id, i) end
		end
	end
end
check("opening levels fit their routes", opens > 600 and late == 0 and idle == 0, opens)
for i = 1, #Client.errors do check("no errors", false, Client.errors[i]) end
if failed > 0 then os.exit(1) end
