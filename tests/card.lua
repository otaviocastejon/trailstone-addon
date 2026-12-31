-- The step card says the right thing in each situation.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 6
local ns = Client:Load(root)
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")

local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local Card = ns.Card

local name, count = Card.SplitObjective("0/10 Pumpkin")
check("count in front", name == "Pumpkin" and count == "0/10", name)
name, count = Card.SplitObjective("Rot Hide Mongrel slain: 3/8")
check("count at the end", name == "Rot Hide Mongrel slain" and count == "3/8", name)
name, count = Card.SplitObjective("Talk to the king")
check("no count", name == "Talk to the king" and count == "", name)

local view = Card:Describe()
check("shows a step", view.text ~= nil and view.text ~= "" and not view.text:find("|T", 1, true), view.text)
check("shows what comes next", #view.next == 2, #view.next)
check("following has no warning", not view.browsing)

ns.Viewer:Toggle()
check("the window replaces the card", ns.Viewer.frame:IsShown() and not Card:IsShown())
ns.Viewer:Toggle()
check("the card returns", Card:IsShown() and not ns.Viewer.frame:IsShown())

ns:GoToPlanIndex(5)
view = Card:Describe()
check("browsing says so", view.browsing and view.action == "follow", view.action)
ns:ResumeFollow()
check("follow clears it", not Card:Describe().browsing)

ns.nav = { kind = "repair", name = "Smith", town = "Town", mapId = 1429, x = 50, y = 50 }
view = Card:Describe()
check("an errand takes over", view.action == "follow" and #view.next == 0 and view.need == nil, view.action)
ns:ClearTrainerNav()

ns.Compat.LowestDurabilityPct = function() return 20 end
view = Card:Describe()
check("worn gear is urgent", view.need and view.need.action == "repair", view.need and view.need.action)
ns.db.showAdvice = false
check("advice can be turned off", Card:Describe().need == nil)
ns.db.showAdvice = true

local found
for _, guide in ipairs(ns.guides) do
	if guide.id == "elwynn-human" then
		ns:EnsureParsed(guide)
		for i, step in ipairs(guide.steps) do
			if not found and step.action == "accept" and ns:IsStepVisible(step) and not step.notes[1]:find("Quest " .. step.quest, 1, true) then found = i end
		end
		ns.char.currentGuideId, ns.char.currentStep, ns.char.manualHold = guide.id, found, true
		check("the quest is named under the headline", Card:Describe().quest == "Quest " .. guide.steps[found].quest, Card:Describe().quest)
		ns.char.currentStep = #guide.steps
		check("the closing step tells the way", Card:Describe().body and Card:Describe().body:find("Sentinel Hill", 1, true), Card:Describe().body)
	end
end
ns.char.currentGuideId, ns.char.currentStep, ns.char.wayFrom, ns.char.manualHold = "westfall-alliance", 1, "elwynn-human", false
check("and so does the next route, until you are there", Card:Describe().body and Card:Describe().body:find("Sentinel Hill", 1, true), Card:Describe().body)
Client.map = 1436
check("then it is quiet", Card:Describe().body == nil and ns.char.wayFrom == nil, Card:Describe().body)
Client.map = 1429
Card:Update()

Card:SetShown(false)
check("the card can be hidden", not Card:IsShown())
ns:Refresh()
check("and stays hidden", not Card:IsShown())
for i = 1, #Client.errors do
	check("no errors", false, Client.errors[i])
end
if failed > 0 then os.exit(1) end
