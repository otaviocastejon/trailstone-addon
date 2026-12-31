-- Combat fades the card and arrow, closes the window, and puts everything back.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 6
local ns = Client:Load(root)
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok)
	print((ok and "ok    " or "FAIL  ") .. name)
	if not ok then failed = failed + 1 end
end
local function settle()
	for i = 1, #Client.frames do
		local frame = Client.frames[i]
		if frame.scripts.OnUpdate and frame.shown and frame.at then frame.scripts.OnUpdate(frame, 1) end
	end
end
Client:Fire("PLAYER_REGEN_DISABLED")
settle()
check("dims", ns.Combat.alpha == 0.5)
Client:Fire("PLAYER_REGEN_ENABLED")
settle()
check("comes back", ns.Combat.alpha == 1)
ns.Viewer:Open("guide")
Client:Fire("PLAYER_REGEN_DISABLED")
check("closes the window", not ns.Viewer.frame:IsShown() and ns.Card:IsShown())
Client:Fire("PLAYER_REGEN_ENABLED")
if Client.RunTimers then Client:RunTimers() end
check("reopens the window", ns.Viewer.frame:IsShown())
ns.Viewer:Toggle()
ns.db.combat = "hide"
Client:Fire("PLAYER_REGEN_DISABLED")
settle()
check("hides", ns.Combat.alpha == 0)
ns.db.combat = "keep"
ns.Combat:Refresh()
settle()
check("a new choice applies in the fight", ns.Combat.alpha == 1)
Client:Fire("PLAYER_REGEN_ENABLED")
IsInInstance = function() return true, "party" end
ns:Refresh()
check("steps aside in a dungeon", not ns.Card:IsShown() and not ns.Arrow.frame:IsShown())
IsInInstance = function() return false end
ns:Refresh()
check("returns outside", ns.Card:IsShown())
for i = 1, #Client.errors do print("FAIL  " .. Client.errors[i]) failed = failed + 1 end
if failed > 0 then os.exit(1) end
