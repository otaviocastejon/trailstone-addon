-- Auto quests only touch the current route, and only when asked.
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
note Return one.
turnin 1
goto 1429 50.00 50.00
step
note Take the ogre.
group
accept 3
goto 1429 50.00 50.00
]] })
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
ns:LoadGuide("test")
ns.char.followGuideId, ns.char.previewOnly, ns.char.manualHold = "test", false, false
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local quest, choices, shift, shared, clock, did = 1, 0, false, false, 100, nil
function GetTime() return clock end
function GetQuestID() return quest end
function AcceptQuest() did = "accept" end
function CompleteQuest() did = "continue" end
function GetQuestReward(n) did = "reward" .. n end
function GetNumQuestChoices() return choices end
function IsQuestCompletable() return true end
function GetQuestMoneyToGet() return 0 end
function IsShiftKeyDown() return shift end
function UnitIsPlayer() return shared end
local offered = { { questID = 9, repeatable = false }, { questID = 1, repeatable = false } }
C_GossipInfo = {
	GetActiveQuests = function() return {} end, GetAvailableQuests = function() return offered end,
	SelectAvailableQuest = function(id) did = "open" .. id end, SelectActiveQuest = function(id) did = "hand" .. id end,
}
local function fire(event)
	did, clock = nil, clock + 10
	Client:Fire(event)
	return did
end
check("off at first", fire("QUEST_DETAIL") == nil, did)
ns.db.autoQuest = "accept"
check("takes a route quest", fire("QUEST_DETAIL") == "accept", did)
check("picks it from a list", fire("GOSSIP_SHOW") == "open1", did)
check("does not hand in yet", fire("QUEST_COMPLETE") == nil, did)
quest = 9
check("leaves other quests alone", fire("QUEST_DETAIL") == nil, did)
quest = 3
check("a group quest waits for your choice", fire("QUEST_DETAIL") == nil, did)
quest, shift = 1, true
check("shift stops it", fire("QUEST_DETAIL") == nil, did)
shift, shared = false, true
check("a shared quest is yours to read", fire("QUEST_DETAIL") == nil, did)
shared = false
Client.combat = true
check("nothing in combat", fire("QUEST_DETAIL") == nil, did)
Client.combat = false
ns.db.autoQuest = "both"
check("continues", fire("QUEST_PROGRESS") == "continue", did)
check("hands in", fire("QUEST_COMPLETE") == "reward0", did)
choices = 2
check("never chooses a reward", fire("QUEST_COMPLETE") == nil, did)
offered[2].repeatable = true
check("never takes a repeatable", fire("GOSSIP_SHOW") == nil, did)
offered[2].repeatable = false
fire("GOSSIP_SHOW")
did = nil
Client:Fire("GOSSIP_SHOW")
check("never loops", did == nil, did)
for i = 1, #Client.errors do check("no errors", false, Client.errors[i]) end
if failed > 0 then os.exit(1) end
