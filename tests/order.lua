-- Quests taken out of order, skipped, or outgrown must not lose or trap the route.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
local ns = Client:Load(root)
local failed = 0
local function check(name, ok) print((ok and "ok    " or "FAIL  ") .. name) if not ok then failed = failed + 1 end end
local function at(action, quest)
	local step = ns:GetCurrentStep()
	return step and step.action == action and step.quest == quest
end

Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
check("a new Human starts with the first quest", at("accept", 783))
Client:Accept(783) Client:TurnIn(783)
check("the next hub quest follows", at("accept", 7))
Client:Accept(18)
check("taking a later quest first keeps the earlier one", at("accept", 7))
Client:Accept(7)
check("holding one quest does not hide the next offer", at("accept", 5261))
ns:SkipCurrentStep()
local step = ns:GetCurrentStep()
check("skipping an offer also passes its turn-in", step.quest ~= 5261)
local key = step.key
check("step keys do not depend on position", key and not key:match("^step%-"))
Client.level = 20
ns:SyncProgress("level")
check("an outgrown route lets go", ns.char.currentGuideId ~= "northshire-human")
check("no errors", #Client.errors == 0)
for i = 1, #Client.errors do print(Client.errors[i]) end
if failed > 0 then os.exit(1) end
