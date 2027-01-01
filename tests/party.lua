-- The party line: off until asked for, only counts leave the game, and only party members are heard.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 6
local ns = Client:Load(root)
ns:RegisterGuide({ id = "test", title = "Test", minLevel = 1, maxLevel = 60, text = "\nstep\nnote Kill the wolves.\nkill 1\ngoto 1429 50.00 50.00\n" })
local grouped, raid, sent = true, false, {}
function IsInGroup() return grouped end
function IsInRaid() return raid end
C_ChatInfo = {
	RegisterAddonMessagePrefix = function() end,
	SendAddonMessage = function(prefix, text, channel) sent[#sent + 1] = { prefix, text, channel } end,
}
local have = 4
C_QuestLog.GetQuestObjectives = function() return { { type = "monster", text = have .. "/10 Wolf slain", numFulfilled = have, numRequired = 10, finished = false } } end
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local guide = ns:EnsureParsed(ns.guidesById.test)
ns.FindSuggestedGuide = function() return guide end
ns.char.currentGuideId, ns.char.followGuideId, ns.char.currentStep = "test", "test", 1
Client:Accept(1)
check("silent until turned on", #sent == 0, #sent)
ns.db.partyLine = "on"
Client:Fire("QUEST_LOG_UPDATE")
check("then it says the count", #sent == 1 and sent[1][2] == "1 4 10" and sent[1][3] == "PARTY", sent[1] and sent[1][2])
Client:Fire("QUEST_LOG_UPDATE")
check("the same count is not said twice", #sent == 1, #sent)
have = 5
Client:Fire("QUEST_LOG_UPDATE")
check("a new one is", #sent == 2 and sent[2][2] == "1 5 10")

local function heard(name)
	for _, text in ipairs(ns.Card:Describe().objectives) do if text:find(name, 1, true) then return text end end
end
local before = #sent
Client:Fire("CHAT_MSG_ADDON", "Trailstone", "1 7 10", "PARTY", "Lyra-Realm")
Client:Fire("QUEST_LOG_UPDATE")
check("someone new hears the count", #sent == before + 1, #sent - before)
Client:Fire("CHAT_MSG_ADDON", "Trailstone", "1 7 10", "PARTY", "Lyra-Realm")
Client:Fire("QUEST_LOG_UPDATE")
check("once", #sent == before + 1, #sent - before)
check("the card shows a friend", heard("Lyra") == "7/10 Lyra", heard("Lyra"))
Client:Fire("CHAT_MSG_ADDON", "Trailstone", "1 7 10", "WHISPER", "Stranger-Realm")
Client:Fire("CHAT_MSG_ADDON", "Trailstone", "1 7 10|cffff0000", "PARTY", "Prank-Realm")
Client:Fire("CHAT_MSG_ADDON", "Other", "1 7 10", "PARTY", "Addon-Realm")
Client:Fire("CHAT_MSG_ADDON", "Trailstone", "1 9 10", "PARTY", "Testername-Realm")
check("strangers, odd text, other addons and my own echo are ignored", not heard("Stranger") and not heard("Prank") and not heard("Addon") and not heard("Testername"))
Client:Fire("CHAT_MSG_ADDON", "Trailstone", "2 1 10", "PARTY", "Elsewhere-Realm")
check("a friend on another quest stays off the card", not heard("Elsewhere"))
local before = #sent
Client:Fire("GROUP_ROSTER_UPDATE")
check("a change of party starts over", not heard("Lyra") and #sent == before + 1)
grouped = false
have = 6
Client:Fire("QUEST_LOG_UPDATE")
check("silent when solo", #sent == before + 1)
grouped, raid = true, true
have = 7
Client:Fire("QUEST_LOG_UPDATE")
check("silent in a raid", #sent == before + 1)
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(failed == 0 and 0 or 1)
