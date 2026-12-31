-- What the route left out, why, and how it comes back.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 6
local ns = Client:Load(root)
local text = {}
for i = 1, 6 do
	text[#text + 1] = ("step\nnote Take %d.\naccept %d\ngoto 1429 %d.00 50.00"):format(i, i, i * 10)
end
text[#text + 1] = [[
step
note Take the locked one.
after 90
accept 7
goto 1429 65.00 50.00
step
note Kill a stranger.
kill 50
goto 1429 66.00 50.00
step
note Take the ogre.
group
accept 51
goto 1429 67.00 50.00
step
note Kill the ogre.
kill 51
goto 1429 68.00 50.00
step
note Take the last.
accept 8
goto 1429 70.00 50.00
step
note Not for you.
only Tauren
accept 9
goto 1429 70.00 50.00
step
note End.
confirm]]
ns:RegisterGuide({ id = "test", title = "Test", minLevel = 1, maxLevel = 10, text = table.concat(text, "\n") })
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local guide = ns:EnsureParsed(ns.guidesById.test)
local function told()
	Client:Fire("QUEST_LOG_UPDATE")
	local list, words = ns:GetLeftOut(guide), {}
	for i = 1, #list do words[i] = list[i].step.index .. list[i].reason end
	return table.concat(words, " "), list
end
ns:LoadGuide("test")
ns.char.followGuideId, ns.char.previewOnly, ns.char.manualHold = "test", false, false
ns.db.groupQuests = "show"
check("nothing at the start", told() == "", told())

ns:SyncProgress("sync")
ns:SkipCurrentStep()
check("a skip is told", told() == "1skipped", told())
check("and the route moved on", ns:GetCurrentStep().index == 2)
local _, list = told()
check("in plain words", list[1].text == "You skipped it." and list[1].canReturn)
ns:BringBack(list[1])
check("back on the route", ns.undo == nil and told() == "" and ns:GetCurrentStep().index == 1, ns:GetCurrentStep().index)

Client:TurnIn(4) Client:TurnIn(5) Client:TurnIn(6)
check("passed steps are told", told() == "2past 3past", told())
check("the one asked for stays", ns:GetCurrentStep().index == 1, ns:GetCurrentStep().index)
_, list = told()
ns:BringBack(list[1])
check("a passed one comes back too", told() == "3past", told())
Client:Accept(1) Client:Accept(2)
check("held quests are not left out", told() == "3past", told())
ns:SetStepSkipped(guide.steps[2], guide, true)
check("a skip of a taken quest says nothing", told() == "3past", told())

Client:TurnIn(8)
check("a locked quest and a stranger's hunt", told() == "3past 7locked 8noquest", told())
_, list = told()
check("it names the quest", list[2].text == "Turn in Quest 90 first." and not list[2].canReturn and not list[3].canReturn, list[2].text)
ns.char.groupChoice = { [51] = "skip" }
check("a group quest is one line", told() == "3past 7locked 8noquest 9group", told())
_, list = told()
local _, marks = ns:GetLeftOut(guide)
check("its hunt is marked too, finished steps are not", marks[9] and marks[10] and not marks[4])
ns:BringBack(list[4])
check("and can be done after all", told() == "3past 7locked 8noquest" and ns.char.groupChoice[51] == "do", told())
Client:TurnIn(90)
Client.done[90] = nil Client:Accept(90)
check("behind a quest in the log it is only later", told() == "3past 8noquest", told())
Client:TurnIn(90)
check("unlocked, it follows the usual rule", told() == "3past 8noquest", told())
Client.level = 11
Client:Fire("PLAYER_LEVEL_UP", 11)
check("too high for the route", told():find("3level") ~= nil, told())
_, list = told()
check("with its level", list[1].text == "This route ends at level 10.", list[1].text)

-- On every real route: whatever is behind the player and undone is explained, and comes back when asked.
Client.level = 60
local silent, stuck, seen = 0, 0, 0
local seed = 7
local function roll(n) seed = (seed * 1103515245 + 12345) % 2147483648 return math.floor(seed / 65536) % n end
for _, route in ipairs(ns.guides) do
	if ns:IsGuideVisible(route) and route.id ~= "test" then
		ns:EnsureParsed(route)
		Client.level = route.maxLevel
		Client.done, Client.log = {}, {}
		for i = 1, math.floor(#route.steps * 0.6) do
			for _, entry in ipairs(ns:StepQuestEntries(route.steps[i])) do
				if entry.action == "accept" and roll(4) > 0 then Client.done[entry.quest] = true end
			end
		end
		ns.char.wanted, ns.char.skipped, ns.char.previewOnly = nil, {}, false
		ns.char.currentGuideId, ns.char.currentStep = route.id, 1
		ns.Quest:NoteQuest()
		local here = ns:FindSensibleStep(route)
		local items, listed = ns:GetLeftOut(route), {}
		for _, item in ipairs(items) do listed[item.step.index] = true end
		for i = 1, here - 1 do
			local step = route.steps[i]
			for _, entry in ipairs(ns:StepQuestEntries(step)) do
				-- An offer that starts from a random drop is silent until the drop is in the bags.
				-- One that another quest replaced is gone, so there is nothing to bring back.
				-- A locked offer beyond the last finished step is still to come, not left out.
				local ahead = (step.drop or ns:IsStepLocked(step)) and (ns:RouteProgress(route).last <= i or ns:IsLockedForNow(step, route))
				if entry.action == "accept" and ns:IsStepVisible(step) and not ns:QuestActionDone(entry) and not ahead and not ns:IsOfferClosed(step) then
					seen = seen + 1
					if not listed[i] then silent = silent + 1 print("silent", route.id, i) end
				end
			end
		end
		for _, item in ipairs(items) do
			if item.canReturn then
				ns:WantStep(item.step, route)
				if ns:IsStepCompleteForSync(item.step, route, item.step.index) then stuck = stuck + 1 print("stuck", route.id, item.step.index, item.reason) end
			end
		end
	end
end
check("every passed quest is explained", silent == 0 and seen > 50, silent .. " of " .. seen)
check("every one comes back when asked", stuck == 0, stuck)

ns.Viewer:Open("guide")
Client.done, Client.log, Client.level = { [4] = true, [5] = true, [6] = true }, {}, 6
ns:LoadGuide("test")
ns.char.manualHold = false
told()
ns.Viewer.fingerprint = nil
ns.Viewer:Update()
check("the window has one line", ns.Viewer.leftHead:IsShown() and ns.Viewer.leftHead.text:GetText() == "+  3 left out", ns.Viewer.leftHead.text:GetText())
ns.Viewer.leftHead:GetScript("OnClick")()
check("which unfolds", ns.Viewer.leftRows[3] ~= nil and ns.Viewer.leftRows[3]:IsShown() and ns.Viewer.leftRows[3].reason:GetText() == "You are further along the route.")
ns.Viewer.leftRows[2].back:GetScript("OnClick")()
check("and folds when the route moves", not ns.Viewer.leftRows[1]:IsShown() and ns:GetCurrentStep().index == 2, ns:GetCurrentStep().index)
-- A quest that only leads to another one is gone for good once that one is taken.
ns:RegisterGuide({ id = "lead", title = "Lead", minLevel = 1, maxLevel = 10, text = [[
step
note Take the lead.
accept 21
unless 22
goto 1429 10.00 50.00
step
note Take the work.
accept 22
goto 1429 20.00 50.00
step
note Take one more.
accept 23
goto 1429 30.00 50.00
step
note End.
confirm]] })
Client.done, Client.log = {}, {}
Client:Fire("QUEST_LOG_UPDATE")
ns:LoadGuide("lead")
guide = ns:EnsureParsed(ns.guidesById.lead)
check("a lead is offered first", ns:GetCurrentStep().index == 1, ns:GetCurrentStep().index)
Client.log = { { id = 22 } }
Client:Fire("QUEST_LOG_UPDATE")
ns:LoadGuide("lead")
check("then it is closed", ns:IsOfferPassed(guide.steps[1], guide, 1) == "closed" and ns:GetCurrentStep().index == 3, ns:GetCurrentStep().index)
check("the window does not offer it back", told() == "", told())
ns:BringBack({ step = guide.steps[1], guide = guide, reason = "past" })
check("an old wish does not bring it back", ns:GetCurrentStep().index == 3, ns:GetCurrentStep().index)
-- A quest brought from another map, which this route only hands in, does not close its first offers.
ns:RegisterGuide({ id = "brought", title = "Brought", minLevel = 1, maxLevel = 10, text = [[
step
note Take the first.
optional
accept 7001
goto 1429 10.00 50.00
step
note Take the second.
accept 7002
goto 1429 20.00 50.00
step
note Hand in the letter.
turnin 7003
goto 1429 30.00 50.00
step
note End.
confirm]] })
Client.done, Client.log = {}, { { id = 7003 } }
Client:Fire("QUEST_LOG_UPDATE")
ns:LoadGuide("brought")
check("a letter from elsewhere closes no offer", ns:GetCurrentStep().index == 1, ns:GetCurrentStep().index)
Client.done, Client.log = { [7003] = true }, {}
Client:Fire("QUEST_LOG_UPDATE")
ns:LoadGuide("brought")
check("handed in, it does", ns:GetCurrentStep().index == 2, ns:GetCurrentStep().index)
for i = 1, #Client.errors do check("no errors", false, Client.errors[i]) end
if failed > 0 then os.exit(1) end
