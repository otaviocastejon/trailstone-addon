-- Everything to do at one place is one stop on the card.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 6
local ns = Client:Load(root)
ns:RegisterGuide({ id = "test", title = "Test", minLevel = 1, maxLevel = 60, text = [[
step
note Take one.
accept 1
goto 1429 50.00 50.00
step
note Take two.
accept 2
goto 1429 50.10 50.00
step
note Take three.
accept 3
goto 1429 50.00 50.20
step
only Tauren
note Not for you.
accept 9
goto 1429 50.00 50.00
step
note Take four.
accept 4
goto 1429 50.00 50.00
step
note Take five.
accept 5
goto 1429 50.00 50.00
step
note Hunt.
kill 1
goto 1429 60.00 50.00
step
note Return one.
turnin 1
goto 1429 50.00 50.00
step
note Return two.
turnin 2
goto 1429 50.00 50.00
step
note Finished.
confirm
]] })
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local function look()
	Client:Fire("QUEST_LOG_UPDATE")
	return ns.Card:Describe()
end
Client.map, Client.x, Client.y = 1429, 0.2, 0.2
ns:LoadGuide("test")
ns.char.followGuideId, ns.char.previewOnly, ns.char.manualHold = "test", false, false
local view = look()
check("four stops, one for each place", view.count == "1 of 4", view.count)
check("the rest of the stop is listed", #view.here == 4, #view.here)
check("only three lines are drawn", view.more == 1, view.more)
check("another race's step does not count", not (view.here[4] and view.here[4].note:find("Not for you")))
check("what comes next is another stop", view.next[1].text == "Hunt.", view.next[1] and view.next[1].text)

Client:Accept(3)
view = look()
check("any order works", view.step.quest == 1 and #view.here == 3, #view.here)
Client:Accept(1)
view = look()
check("the main line moves on", view.step.quest == 2 and view.count == "1 of 4", view.step.quest)

ns:MovePlan(1, false, true)
view = look()
check("skip leaves the whole stop", view.text == "Hunt." and #view.here == 0, view.text)
ns:MovePlan(-1, false, true)
view = look()
check("going back restores it", view.step.quest == 2 and #view.here == 2, #view.here)
ns:MovePlan(1)
view = look()
check("the full window skips one line", view.step.quest == 4, view.step.quest)
ns:MovePlan(-1)
Client:Accept(2) Client:Accept(4) Client:Accept(5)
Client:Finish(1)
view = look()
check("a turn-in that is not ready stays off", view.step.quest == 1 and #view.here == 0, #view.here)
Client:Finish(2)
view = look()
check("and appears when it is", view.count == "3 of 4" and #view.here == 1, #view.here)
-- Group quests are a choice, made once.
ns:RegisterGuide({ id = "group", title = "Group", minLevel = 1, maxLevel = 60, text = [[
step
note Take the ogre.
group
accept 51
goto 1429 50.00 50.00
step
note Take the errand.
accept 52
goto 1429 60.00 50.00
step
note Kill the ogre.
kill 51
goto 1429 70.00 50.00
step
note Return the ogre.
turnin 51
goto 1429 50.00 50.00
step
note End.
confirm
]] })
ns:LoadGuide("group")
ns.char.followGuideId, ns.char.previewOnly, ns.char.manualHold = "group", false, false
view = look()
check("a group quest asks", view.action == "groupSkip" and view.otherAction == "groupDo", view.action)
ns:RunAction("groupDo", 51)
view = look()
check("doing it keeps the step", view.step.quest == 51 and view.button == nil, view.button)
ns.char.groupChoice = nil
ns:RunAction("groupSkip", 51)
view = look()
check("skipping it moves on", view.step.quest == 52, view.step.quest)
Client:Accept(51) Client:Accept(52)
view = look()
check("its hunt goes too", view.text == "End.", view.text)
Client:Finish(51)
view = look()
check("finished work is still handed in", view.step.action == "turnin", view.text)
ns.char.groupChoice, ns.db.groupQuests = nil, "show"
Client.log, Client.done = {}, {}
view = look()
check("the setting can always show them", view.step.quest == 51 and view.button == nil, view.text)
for i = 1, #Client.errors do check("no errors", false, Client.errors[i]) end
if failed > 0 then os.exit(1) end
