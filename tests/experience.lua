-- The experience missing for a level: finished quests count, a far level gives no number.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level, Client.xp = 20, 0
local most = 23200
function UnitXPMax() return most end
local ns = Client:Load(root)
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local Experience, Quest = ns.Experience, ns.Quest
local bank, realBanked = 0, Experience.Banked
Experience.Banked = function() return bank end
check("a whole level", Experience:Until(21) == 23200, Experience:Until(21))
Client.xp = 13170
check("the rest of it", Experience:Until(21) == 10030, Experience:Until(21))
check("two levels", Experience:Until(22) == 10030 + 25200, Experience:Until(22))
most = 46400
check("a game with other numbers: scaled", Experience:Until(22) == 46400 - 13170 + 50400, Experience:Until(22))
most = 23200
check("said in round numbers", Experience:Line(21) == "About 10100 XP to go.", Experience:Line(21))
check("nothing for a level that is here", Experience:Line(20) == nil)
check("nothing for one far away", Experience:Line(23) == nil, Experience:Line(23))
bank = 4000
check("finished quests are counted in", Experience:Line(21) == "About 6100 XP to go, finished quests counted in.", Experience:Line(21))
bank = 10030
check("enough in the log: hand in", Experience:Line(21):find("hand them in", 1, true), Experience:Line(21))
bank = 0
function UnitXPMax() return nil end
check("the game does not tell: no number", Experience:Line(21) == nil)
function UnitXPMax() return most end
Client.level = 60
check("nothing at 60", Experience:Line(61) == nil)
Client.level = 20

-- The real log.
Experience.Banked = realBanked
Quest.complete = { [7] = true, [8] = true }
Quest.Scan = function() end
Quest.IsOnQuest = function(_, id) return id == 7 end
Quest.Rewards = function(_, id) return { xp = id * 100 } end
check("only quests that are in the log", Experience:Banked() == 700, Experience:Banked())

-- On the route.
ns:RegisterGuide({ id = "test", title = "Test", minLevel = 20, maxLevel = 30, text = "\nstep\nkill 1\ngoto 1429 10 10\nstep\nkill 2\ngoto 1429 90 90\nstep\naccept 3\nopens 21\ngoto 1429 50 50\n" })
local guide = ns:EnsureParsed(ns.guidesById.test)
Experience.Banked = function() return 0 end
local levels, expected = {}, 23
ns.Compat.QuestLevel = function(id) return levels[id] end
ns.ExpectedLevel = function() return expected end
ns.char.currentGuideId, ns.char.currentStep = "test", 1
ns.GetPlanIndex = function() return 1, { { guide = guide, step = guide.steps[1], stop = 1 }, { guide = guide, step = guide.steps[2], stop = 2 } } end
ns.RouteFits = function() return false end
local function behind() for _, n in ipairs(ns:GetNeeds()) do if n.id == "behind" then return n end end end
check("behind the route, with the number", behind() and behind().text:find("below level 21. About 10100 XP to go.", 1, true), behind() and behind().text)
check("no red fight ahead: not on the card", not behind().card)
levels[2] = 25
check("a red fight ahead: on the card", behind().card)
expected = 26
check("a wide gap keeps the old words", behind().text:find("expects level 26", 1, true) and not behind().card, behind().text)
check("a step that opens later", ns:DescribeStep(guide.steps[3]).hint == "Opens at level 21. About 10100 XP to go.", ns:DescribeStep(guide.steps[3]).hint)
local asked = 0
ns.RequestRefresh = function() asked = asked + 1 end
Client:Fire("PLAYER_XP_UPDATE")
Client:Fire("PLAYER_XP_UPDATE")
check("the number follows a fight, once for each drawing", asked == 1, asked)
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(failed == 0 and 0 or 1)
