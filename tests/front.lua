-- Of two windows that overlap, the one opened last lies on top, so their text never mixes.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level, Client.faction, Client.race, Client.raceFile = 24, "Horde", "Undead", "Scourge"
Client.class, Client.classFile = "Mage", "MAGE"
local ns = Client:Load(root)
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local wrong = 0
local function check(name, ok)
	print((ok and "ok    " or "FAIL  ") .. name)
	if not ok then wrong = wrong + 1 end
end

local windows = {
	{ name = "guide", of = ns.Viewer, open = function() ns.Viewer:Open("guide") end },
	{ name = "settings", of = ns.Config, open = function() ns.Config:Toggle() end },
	{ name = "routes", of = ns.Crossroads, open = function() ns.Crossroads:Open() end },
	{ name = "reminders", of = ns.Reminders, open = function() ns.Reminders:Toggle() end },
	{ name = "report", of = ns.Report, open = function() ns.Report:Open() end },
	{ name = "skills", of = ns.SkillsWindow, open = function() ns.SkillsWindow:ShowNow() end },
}
local function open(window)
	if window.of.frame then window.of.frame:Hide() end
	window.open()
end

for _, window in ipairs(windows) do
	open(window)
	check(window.name .. " opens", window.of.frame and window.of.frame:IsShown())
	check(window.name .. " comes forward on a click", window.of.frame and window.of.frame.toplevel)
end
-- Both ways round for every pair, long after each window was made.
for _, under in ipairs(windows) do
	for _, over in ipairs(windows) do
		if under ~= over then
			open(under)
			open(over)
			check(over.name .. " opened after " .. under.name .. " is on top", (over.of.frame.front or 0) > (under.of.frame.front or 0))
		end
	end
end
-- Asked for again while it is still open behind another.
for _, name in ipairs({ "guide", "routes", "report" }) do
	for _, window in ipairs(windows) do
		if window.name == name then
			open(window)
			open(windows[2])
			window.open()
			check(name .. " asked for again is on top", window.of.frame:IsShown() and window.of.frame.front > ns.Config.frame.front)
		end
	end
end
check("no errors", #Client.errors == 0)
if wrong > 0 then os.exit(1) end
