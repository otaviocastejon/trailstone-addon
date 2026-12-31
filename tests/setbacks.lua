-- Failed quests come back, and quests with a timer go first.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 10
local ns = Client:Load(root)
local text = { "step\nnote Take the race.\naccept 901\ngoto 1429 50 50", "step\nnote Run the race.\nturnin 901\ngoto 1429 60 50" }
for i = 1, 8 do
	text[#text + 1] = ("step\nnote Take %d.\naccept %d\ngoto 1429 50 50"):format(i, 910 + i)
	text[#text + 1] = ("step\nnote Hand in %d.\nturnin %d\ngoto 1429 70 50"):format(i, 910 + i)
end
ns:RegisterGuide({ id = "test", title = "Test", minLevel = 1, maxLevel = 60, text = "\n" .. table.concat(text, "\n") .. "\n" })
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local wrong = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then wrong = wrong + 1 end
end
ns:LoadGuide("test")
local guide = ns:EnsureParsed(ns.guidesById.test)
Client.map, Client.x, Client.y = 1429, 0.5, 0.5
local function step() ns:Refresh() return ns:FindSensibleStep(guide) end
local function entry(id) for _, q in ipairs(Client.log) do if q.id == id then return q end end end
local function drop(id) for i = #Client.log, 1, -1 do if Client.log[i].id == id then table.remove(Client.log, i) end end Client:Fire("QUEST_REMOVED", id) end
local Setbacks = ns.Setbacks

check("no clock without a timer", not Setbacks.clock:IsShown())
check("nothing to say", Setbacks:TimeNeed() == nil and Setbacks:FailedNeed() == nil)
for i = 1, 4 do Client:Accept(910 + i, true) end
Client:Accept(901, true)
entry(901).seconds = 272
Client:Fire("QUEST_LOG_UPDATE")
check("a quest with a timer goes first", step() == 2, step())
check("the clock runs", Setbacks.clock:IsShown())
local need = ns:GetNeed(true)
check("the card counts", need and need.id == "timer" and need.text == "4:32 left for Quest 901.", need and need.text)
ns.db.showAdvice = false
need = ns:GetNeed(true)
check("also with advice off", need and need.id == "timer")
ns.db.showAdvice = true
Client.clock = (Client.clock or 0) + 10
ns.Card:Update()
Setbacks.clock.scripts.OnUpdate(Setbacks.clock, 1)
check("and moves by itself", Setbacks:TimeText():find("4:22", 1, true), Setbacks:TimeText())
entry(901).seconds = 7200
Client:Fire("QUEST_LOG_UPDATE")
check("a long timer does not rush the route", Setbacks:RushStep(guide) == nil)
check("hours are written out", Setbacks:TimeText():find("2:00:00", 1, true), Setbacks:TimeText())

for i = 1, 4 do Client:TurnIn(910 + i) end
entry(901).seconds, entry(901).failed = nil, true
Client:Fire("QUEST_LOG_UPDATE")
ns:Refresh()
check("the clock stops", not Setbacks.clock:IsShown())
check("a failed quest is not held", not ns.Quest:IsOnQuest(901) and not ns.Quest:IsReadyToTurnIn(901))
check("the route goes back for it", step() == 1, step())
local notice = ns:DescribeStep(guide.steps[1]).notice
check("and says to abandon it", notice and notice:find("Abandon", 1, true), notice)
check("the card does not say it twice", Setbacks:FailedNeed(guide.steps[1]) == nil)
need = Setbacks:FailedNeed(guide.steps[5])
check("elsewhere the card says it once", need and need.target == 901)
ns:RunAction("failedTold", 901)
check("until it was read", Setbacks:FailedNeed(guide.steps[5]) == nil)
drop(901)
check("abandoned, it is still owed", step() == 1, step())
notice = ns:DescribeStep(guide.steps[1]).notice
check("and says to take it again", notice and notice:find("Take it again", 1, true), notice)
Client:Accept(901, true)
check("taken again, the route goes on", step() ~= 1 and ns.char.failed[901] == nil, step())
check("no notice any more", ns:DescribeStep(guide.steps[1]).notice == nil)
Client:TurnIn(901)
check("done is done", step() > 2, step())
check("no errors", #Client.errors == 0, Client.errors[1])
if wrong > 0 then os.exit(1) end
