-- Small promises: skips survive a look at a route, a deadly quest is left out for one life, drops stay quiet until found,
-- a full log is said, rewards suit the class, dungeons across the sea stay quiet, and level 60 is noticed at once.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 20
local bag, items = {}, {
	[1] = { "Good Boots", 30, "INVTYPE_FEET" }, [2] = { "Old Boots", 20, "INVTYPE_FEET" }, [4] = { "Big Axe", 60, "INVTYPE_2HWEAPON" },
	[5] = { "Plate Helm", 60, "INVTYPE_HEAD" }, [8] = { "Better Boots", 40, "INVTYPE_FEET" },
}
local function id(v) return tonumber(tostring(v):match("(%d+)$")) end
C_Item = { GetItemInfo = function(v) local i = items[id(v)] if i then return i[1], "item:" .. id(v), 2, i[2], 5, "", "", 1, i[3], 1, 5 end end }
C_PlayerInfo = { CanUseItem = function(v) return v ~= 5 end }
C_Container = {
	GetContainerNumSlots = function(b) return b == 0 and #bag or 0 end,
	GetContainerItemInfo = function(_, s) return { itemID = bag[s], stackCount = 1, quality = 2, hyperlink = "item:" .. bag[s] } end,
}
function GetInventoryItemLink(_, slot) return slot == 8 and "item:2" or nil end
local ns = Client:Load(root)
ns:RegisterGuide({ id = "test", title = "Test", minLevel = 18, maxLevel = 25, text = [[
step
accept 1
goto 1429 50.00 50.00
step
accept 2
goto 1429 60.00 50.00
step
drop 77
accept 3
step
turnin 3
goto 1429 61.00 50.00
step
deadly
accept 4
goto 1429 70.00 50.00
step
turnin 4
goto 1429 71.00 50.00
step
accept 5
goto 1429 80.00 50.00
]] })
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local guide = ns:EnsureParsed(ns.guidesById.test)
local suggested = ns.FindSuggestedGuide
ns.FindSuggestedGuide = function() return guide end
ns.char.currentGuideId, ns.char.followGuideId, ns.char.currentStep = "test", "test", 1
ns:SyncProgress("sync")
local function live() return ns:GetLiveStep().quest end
local function need(name) for _, n in ipairs(ns:GetNeeds()) do if n.id == name then return n end end end
local function reason(quest) for _, item in ipairs((ns:GetLeftOut(guide))) do if item.step.quest == quest then return item.reason, item.canReturn end end end

-- Skips
check("starts at the first quest", live() == 1, live())
ns:SkipCurrentStep()
check("a skip moves on", live() == 2, live())
ns:LoadGuide("test", true)
check("opening the route keeps the skip", ns:IsStepSkipped(guide.steps[1], guide) and live() == 2, live())
ns:LoadGuide("test", false, true)
check("starting over does not", live() == 1, live())
Trailstone_Next()
check("the key skips the stop", live() == 2, live())
Trailstone_Prev()
check("and the other key brings it back", live() == 1, live())

-- Drops
Client:Accept(1) Client:Accept(2)
check("a thing not found is not asked for", live() ~= 3, live())
bag = { 77 }
Client:Fire("BAG_UPDATE_DELAYED")
check("found, it comes next", live() == 3, live())
Client:Accept(3)
check("taken, its hand-in is on the route", live() ~= 3 or ns:GetLiveStep().action == "turnin", live())
Client:TurnIn(3)

-- A drop found early must not make the route think it was walked past.
ns:RegisterGuide({ id = "early", title = "Early", minLevel = 18, maxLevel = 25, text = [[
step
accept 11
goto 1429 10.00 50.00
step
accept 12
goto 1429 20.00 50.00
step
accept 13
optional
goto 1429 30.00 50.00
step
drop 78
accept 14
step
turnin 14
goto 1429 40.00 50.00
step
after 14
accept 15
goto 1429 40.00 50.00
step
turnin 15
goto 1429 45.00 50.00
]] })
local early = ns:EnsureParsed(ns.guidesById.early)
Client.done[14], Client.done[15] = true, true
Client:Fire("QUEST_LOG_UPDATE")
for i = 1, 3 do check("offer " .. i .. " before it stays", not ns:IsStepCompleteForSync(early.steps[i], early, i)) end

-- One life
check("with lives to spare the quest is offered", live() == 4, live())
C_GameRules = { IsHardcoreActive = function() return true end }
ns:RoadChanged()
ns:SyncProgress("sync")
check("with one life it is left out", live() == 5, live())
local why, back = reason(4)
check("and the window says why", why == "deadly" and not back, why)
Client:Accept(4, true)
ns:SyncProgress("sync")
check("also when it is held already", live() == 5, live())
C_GameRules = nil

-- A full log
Client:TurnIn(4)
ns:SyncProgress("sync")
check("no word while there is room", need("full") == nil)
C_QuestLog.GetMaxNumQuestsCanAccept = function() return #Client.log end
ns:Refresh()
check("a full log is said on the card", need("full") and need("full").card, need("full"))
ns.Reminders:Hide(need("full"))
check("and can be hidden", need("full") == nil or not ns.Reminders:Wanted(need("full")))
ns.char.hushed = nil
ns:RunAction("carried")
check("its button opens the list", ns.Viewer.frame:IsShown() and ns.Viewer.carriedOpen)
C_QuestLog.GetMaxNumQuestsCanAccept = function() return 40 end
check("with room again it goes away", need("full") == nil)

-- Rewards
local function reward(...)
	local list = {}
	for _, item in ipairs({ ... }) do list[#list + 1] = { itemId = item, link = "item:" .. item } end
	local up = ns.Compat.QuestRewardUpgrade(list)
	return up and up.name
end
check("a better reward is named", reward(1) == "Good Boots", reward(1))
check("the best one wins", reward(1, 8) == "Better Boots", reward(1, 8))
check("not one this class cannot wear", reward(5) == nil, reward(5))
check("and no weapons", reward(4) == nil, reward(4))

-- Dungeons
local place = ns.Compat.PlaceWorldPos
local sea = 1
ns.Compat.PlaceWorldPos = function(mapId, ...) local _, x, y = place(mapId, ...) return mapId == Client.map and 0 or sea, x, y end
Client.level, Client.map = 10, 1429
ns:Refresh()
check("a dungeon across the sea stays quiet", need("dungeon") == nil, need("dungeon") and need("dungeon").text)
sea = 0
check("one on this side is named", need("dungeon") ~= nil)
ns.Compat.PlaceWorldPos = place

-- The game announces 60 before it answers with it.
Client.level = 59
ns.FindSuggestedGuide = suggested
Client:Fire("PLAYER_LEVEL_UP", 60)
check("level 60 is noticed at once", ns.char.arrived == "now" and ns:PlayerLevel() == 60, ns:PlayerLevel())
Client.level = 60
check("and stays", ns:PlayerLevel() == 60)
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(failed == 0 and 0 or 1)
