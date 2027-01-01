-- Errands end when they are done, and what the player hides or asks for is respected on the way.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level, Client.faction = 20, "Alliance"
local clock = 1000
local ns = Client:Load(root)
GetTime = function() return clock end
Client.map, Client.x, Client.y = 1429, 0.50, 0.50
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local Compat = ns.Compat
local whole = 10
Compat.LowestDurabilityPct = function() return whole end
local function there() Client.map, Client.x, Client.y = ns.nav.mapId, ns.nav.x / 100, ns.nav.y / 100 end
local function away() Client.map, Client.x, Client.y = 1429, 0.10, 0.10 end

-- Vendors.
ns:GuideToRepair()
away()
Client:Fire("MERCHANT_CLOSED")
check("another vendor does not end the errand", ns.nav and ns.nav.kind == "repair")
there()
Client:Fire("MERCHANT_CLOSED")
check("neither does the smith while the gear is broken", ns.nav ~= nil)
whole = 100
Client:Fire("MERCHANT_CLOSED")
check("repaired, the route goes on", ns.nav == nil, ns.nav and ns.nav.kind)
ns:GuideToVendor()
there()
Client:Fire("MERCHANT_CLOSED")
check("so it does after selling", ns.nav == nil)

-- Death.
ns:GuideToVendor()
away()
local ghost, dead = true, true
Compat.IsGhost = function() return ghost end
Compat.IsDead = function() return dead end
Compat.CorpsePoint = function() return 1429, 20, 20 end
ns:UpdateDeathNav()
check("a ghost is led to the corpse", ns.nav.kind == "corpse", ns.nav.kind)
ns:GuideToSpiritHealer()
ns:UpdateDeathNav()
check("or to the spirit healer when asked", ns.nav.kind == "spirit", ns.nav.kind)
ghost, dead = false, false
ns:UpdateDeathNav()
check("alive again, the errand of before is back", ns.nav and ns.nav.kind == "vendor", ns.nav and ns.nav.kind)
ns:ClearTrainerNav()
ghost, dead = true, true
ns:GuideToSpiritHealer()
ghost, dead = false, false
ns:UpdateDeathNav()
check("with none before, the route goes on", ns.nav == nil, ns.nav and ns.nav.kind)
ns:GuideToSpiritHealer()
ns:UpdateDeathNav()
check("asked for while alive, the healer stays", ns.nav and ns.nav.kind == "spirit")
ns:ClearTrainerNav()

-- Danger and landing on the way of an errand.
local stitches = ns.Danger.places[1431][1]
Client.map, Client.x, Client.y = 1431, stitches[1] / 100, stitches[2] / 100
ns:GuideToVendor()
ns.Danger:Look()
local need = ns:GetNeed(true)
check("danger is said on an errand too", need and need.id == "danger", need and need.id)
local view = ns.Card:Describe()
check("and stands on the card", view.need and view.need.id == "danger")
check("while the list starts with the errand", ns:GetNeeds()[1].id == "errand")
ns.Reminders:Hide(need)
check("hidden, it is gone", not ns.Card:Describe().need)
ns.Keep.VendorNeed = function() return { id = "sell", card = true, urgent = true, text = "Do not sell: Silk." } end
check("what not to sell is on the card", ns.Card:Describe().need.id == "sell")
ns.Reminders:Hide(ns.Card:Describe().need)
check("and can be hidden", not ns.Card:Describe().need)
ns.Keep.VendorNeed = function() end
ns:ClearTrainerNav()

-- Two dangers in one place.
ns.Danger.heard = {}
ns.Danger.places[1431] = { { name = "Big", level = 35, yards = 400, 50, 50 }, { name = "Small", level = 30, yards = 400, 50, 50 } }
Client.x, Client.y = 0.5, 0.5
local function look(seconds) clock = clock + seconds ns.Danger:Look() local n = ns.Danger:Need() return n and n.text or "" end
check("the hardest is said first", look(1):find("Big"))
check("then the other one", look(60):find("Small"))
check("then nothing", look(60) == "")
Client.map, Client.x, Client.y = 1434, 0.4, 0.1
ns:RegisterGuide({ id = "south", title = "south", minLevel = 10, maxLevel = 60, text = "step\nfly 1434 40.00 60.00\ngoto 1431 50.00 20.00" })
ns:EnsureParsed(ns.guidesById.south)
local live = ns.GetLiveStep
ns.GetLiveStep = function() return ns.guidesById.south.steps[1], ns.guidesById.south end
check("no warning about the map a trip leads to", look(1000) == "", look(0))
ns.GetLiveStep = live

-- The x hides one visit or one flight.
ns.Reminders:Hide({ id = "bank", about = "" })
check("the bank line is hidden", not ns.Reminders:Wanted({ id = "bank", about = "", text = "a" }))
Client:Fire("BANKFRAME_CLOSED")
check("and back at the next visit", ns.Reminders:Wanted({ id = "bank", about = "", text = "b" }))

-- A fight does not bring hidden windows back.
ns.Viewer:Open()
ns.db.combat = "hide"
Client:Fire("PLAYER_REGEN_DISABLED")
ns:SetHidden(true)
C_Timer.After = function(_, work) work() end
Client:Fire("PLAYER_REGEN_ENABLED")
check("hidden in a fight stays hidden", ns.db.hidden and not ns.Viewer.frame:IsShown())
ns:SetHidden(false)

-- The last step of a route can be skipped in the window, and only a page that leads nowhere has no button.
ns:RegisterGuide({ id = "short", title = "short", minLevel = 1, maxLevel = 60, text = "step\nkill 1\ngoto 1429 10.00 10.00\nstep\nkill 2\ngoto 1429 20.00 10.00" })
ns:EnsureParsed(ns.guidesById.short)
local suggested = ns.FindSuggestedGuide
ns.FindSuggestedGuide = function() return ns.guidesById.short end
ns.char.currentGuideId, ns.char.followGuideId, ns.char.manualHold, ns.char.previewOnly = "short", "short", false, false
Client:Accept(2)
ns:Refresh()
ns.Viewer:Open("guide")
check("Skip works on the last step", ns.char.currentStep == 2 and ns.Viewer.frame.nextBtn:IsEnabled(), ns.char.currentStep)
ns.FindSuggestedGuide = suggested

-- A trainer that was too dear says nothing about a later level.
ns.Skills.live = { { name = "Old lesson", rank = "", level = 1 } }
Client.level = 21
Client:Fire("PLAYER_LEVEL_UP", 21)
check("a new level asks for the skills anew", ns.Skills.live == nil)

-- An open heading is not opened again, or the game would announce the list for ever.
local opened = 0
local heads = { { "Arms", "", "header", 1 }, { "Fury", "", "header", nil }, { "Hamstring", "", "available" } }
GetNumTrainerServices = function() return #heads end
GetTrainerServiceInfo = function(i) return unpack(heads[i], 1, 4) end
ExpandTrainerSkillLine = function(i) opened = opened + 1 heads[i][4] = 1 end
Compat.OpenTrainerServices()
Compat.OpenTrainerServices()
check("only closed headings are opened, once", opened == 1, opened)
GetNumTrainerServices = function() return 0 end

-- Typed names.
local said
ns.Print = function(_, text) said = text end
check("a profession in small letters", ns.Trainers:SkillNamed("mining") == "Mining")
check("no other is taken for it", ns.Trainers:SkillNamed("juggling") == nil)
SlashCmdList.TRAILSTONE("profession juggling")
check("an unknown one is said", said and said:find("juggling") and ns.nav == nil, said)
ns.Skills.Count = function() return 0 end
SlashCmdList.TRAILSTONE("skills")
check("nothing to train is said", said and said:find("Nothing new"), said)
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(failed == 0 and 0 or 1)
