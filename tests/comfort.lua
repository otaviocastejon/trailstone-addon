-- Undo, hide everything, and the report.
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
local card = ns.Card.frame
ns:ResumeFollow()
local before = ns:GetCurrentStep()
check("no undo at first", not card.undo:IsShown())
ns:MovePlan(1, false, true)
check("skip moves on and offers undo", ns:GetCurrentStep() ~= before and card.undo:IsShown())
ns:UndoSkip()
check("undo returns to the same step", ns:GetCurrentStep() == before and not card.undo:IsShown())

ns.Viewer:Toggle()
ns:SetHidden(true)
check("everything goes", not card:IsShown() and not ns.Viewer.frame:IsShown() and not ns.Arrow.frame:IsShown())
ns:Refresh()
check("and stays away", not card:IsShown())
ns:SetHidden(false)
check("and comes back", card:IsShown())
ns:SetHidden(true)
ns.Viewer:Open("guides")
check("asking for the guide ends hiding", ns.Viewer.frame:IsShown() and not ns.db.hidden)
ns.Viewer:Toggle()

local text = ns.Report:Text("place")
check("the report names the route and step", text:find("Route: ", 1, true) and text:find("Step: ", 1, true) and text:find("Wrong place", 1, true))
check("it lists skips", text:find("Skipped: ", 1, true))
local name = UnitName and UnitName("player")
check("it holds no character name", not (name and text:find(name, 1, true)))
ns.Report:Open()
check("the window opens", ns.Report.frame:IsShown())
local address = ns.Report.frame.address
check("it says where to send it", address:GetText() == ns.REPORTS and ns.REPORTS:find("/issues", 1, true))
address:SetText("typed over")
address:GetScript("OnTextChanged")(address, true)
check("the address cannot be lost by typing", address:GetText() == ns.REPORTS, address:GetText())
for i = 1, #Client.errors do check("no errors", false, Client.errors[i]) end
if failed > 0 then os.exit(1) end
