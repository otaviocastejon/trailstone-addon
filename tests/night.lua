-- What the eye should meet first: the step to do now, the main button, the level next to its own skill.
local Client = dofile("tests/client.lua")
Client.level, Client.class, Client.classFile = 24, "Mage", "MAGE"
Client.race, Client.raceFile, Client.faction, Client.map = "Orc", "Orc", "Horde", 1454
C_QuestLog.GetQuestObjectives = function()
	return {
		{ text = "3/12 Kolkar Stormer slain", type = "monster", finished = false, numFulfilled = 3, numRequired = 12 },
		{ text = "0/1 Kolkar Chieftain slain", type = "monster", finished = false, numFulfilled = 0, numRequired = 1 },
	}
end
local ns = Client:Load(".")
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
Client:Fire("PLAYER_ENTERING_WORLD")
local wrong = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then wrong = wrong + 1 end
end

-- Money leaves out empty coins.
local function coins(copper) return (ns:FormatMoney(copper):gsub("|T.-(%a+)Icon:0|t", "%1")) end
check("only silver", coins(3000) == "30Silver", coins(3000))
check("gold and copper", coins(20005) == "2Gold 5Copper", coins(20005))
check("nothing at all", coins(0) == "0Copper", coins(0))

-- One filled button at most on the settings page.
ns.Config:Toggle()
local filled, chosen = 0, 0
local function count(widget)
	if not widget.shown then return end
	if widget.primary then filled = filled + 1 end
	if widget.choice and widget.chosen then
		chosen = chosen + 1
		if not widget.line.shown then wrong = wrong + 1 print("FAIL  a chosen option has no line") end
	end
	for i = 1, #widget.children do count(widget.children[i]) end
end
count(ns.Config.frame)
check("settings: no more than one filled button", filled <= 1, filled)
check("settings: every row still shows its choice", chosen == 7, chosen)
ns.Config:Toggle()

-- The level belongs to its own skill, not to the next.
ns.SkillsWindow:ShowNow()
local rows = ns.SkillsWindow.frame.rows
local own = rows[1].name:GetBottom() - rows[1].meta:GetTop()
local other = rows[1].meta:GetBottom() - rows[2].name:GetTop()
check("skills: the level is closer to its own name", rows[2].shown and own >= 0 and other >= own * 2 and other > 4, own .. " and " .. other)

-- The planner: a larger step, a bar only where there is something to count, and quiet finished steps.
local guide = ns:EnsureParsed(ns.guidesById["southern-barrens-horde"])
local at
for i = 3, #guide.steps do
	local step = guide.steps[i]
	if not at and step.action == "kill" and step.quest and ns:IsStepVisible(step) then at = i end
end
ns.db.hideCompleted = false
Client.log = { { id = guide.steps[at].quest } }
ns.char.currentGuideId, ns.char.currentStep, ns.char.manualHold = guide.id, at, true
ns.Quest.dirty = true
ns.Quest:Scan()
ns.Viewer:Open("guide")
local now = ns.Viewer.frame.now
check("planner: the step to do now is there", now and now:IsShown() and now.title:GetText() ~= "")
check("planner: in larger letters", select(2, now.title:GetFont()) > select(2, ns.Viewer.rows[1].text:GetFont()))
check("planner: a bar under a count", now.lines[1].bar.shown and math.abs(now.lines[1].bar.fill:GetWidth() / now.lines[1].bar:GetWidth() - 0.25) < 0.01)
check("planner: none when one is enough", now.lines[2].name.shown and not now.lines[2].bar.shown)
local twice, finished
for _, row in ipairs(ns.Viewer.rows) do
	if row.shown and row.current and row.text.shown then twice = true end
	if row.shown and not row.current and row.icon.path:find("ReadyCheck") then finished = row.text.skinInk end
end
check("planner: its small line is not drawn too", not twice)
check("planner: a finished step steps back", finished == nil or finished == "past", finished)
Client.log = {}
ns.Quest.dirty = true
ns.Quest:Scan()
ns.Viewer.fingerprint = nil
ns.Viewer:Update()
check("planner: counts go when the quest does", not now.lines[1].bar.shown and not now.lines[1].name.shown)

-- Advice is a side remark.
check("planner: advice has a normal button", not ns.Viewer.frame.takeMe.primary)
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(wrong == 0 and 0 or 1)
