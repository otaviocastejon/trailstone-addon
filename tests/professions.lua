-- What a profession rank costs, and what is said when no trainer teaches it.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 40
local ns = Client:Load(root)
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
local P = ns.Professions
local function skill(name, rank, max) return { name = name, rank = rank, maxRank = max, primary = name == "Tailoring" } end
for _, c in ipairs({ { 60, 75, "Journeyman", 500 }, { 130, 150, "Expert", 5000 }, { 210, 225, "Artisan", 50000 } }) do
	local name, cost = P:RankNeed(skill("Tailoring", c[1], c[2]))
	check(c[3] .. " price", name == c[3] and cost == c[4], cost)
	check(c[3] .. " in words", P:ReadyText(skill("Tailoring", c[1], c[2])):find(ns:FormatMoney(c[4]), 1, true))
end
check("a trainer teaches Journeyman Cooking", select(2, P:RankNeed(skill("Cooking", 60, 75))) == 500)
check("no price for a rank from a book", P:ReadyText(skill("Cooking", 130, 150)) == "Cooking is ready for Expert.", P:ReadyText(skill("Cooking", 130, 150)))
check("nor for one from a quest", P:ReadyText(skill("First Aid", 210, 225)) == "First Aid is ready for Artisan.")
check("nothing to say in between", P:ReadyText(skill("Tailoring", 90, 150)) == nil)
local Trainers = ns.Trainers
local function reach(rank, max, wanted)
	P.List = function() return { skill("Tailoring", rank, max) } end
	local who = Trainers:FindNearest("profession", "Tailoring")
	return who and wanted <= (who.teaches or 4) and wanted >= (who.from or 1), who and who.name
end
check("a beginner is sent to anybody", reach(20, 75, 1))
check("for Journeyman, to one who teaches it", reach(60, 75, 2))
check("for Expert, higher still", reach(130, 150, 3))
check("for Artisan, to a master", reach(210, 225, 4))
P.List = function() return {} end
check("nobody learned yet: the first rank", P:NextRank("Tailoring") == 1)
check("nobody teaches Artisan Cooking, still a name", Trainers:FindNearest("profession", "Cooking") ~= nil)
P.List = function() return { skill("Tailoring", 60, 75), skill("Cooking", 130, 150) } end
P.Scan, P.SortedList = P.List, P.List
P.PrimaryCount = function() return 1 end
check("the advice says it", P:Need().text == P:ReadyText(skill("Tailoring", 60, 75)), P:Need().text)
ns.Viewer:Open("professions")
check("the page too", ns.Viewer.profCards[1].sub:GetText() == P:ReadyText(skill("Tailoring", 60, 75)), ns.Viewer.profCards[1].sub:GetText())
check("no errors", #Client.errors == 0, Client.errors[1])
if failed > 0 then os.exit(1) end
