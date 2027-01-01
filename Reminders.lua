-- Every reminder can be hidden: this one, until something new comes up, or its whole kind.

local ADDON, ns = ...

ns.Reminders = {}
local Reminders = ns.Reminders
local L = ns.L
local Skin = ns.Skin

local WIDTH = 330
local ROW = 26

-- The kinds a player can turn off, and the needs each one covers.
Reminders.kinds = {
	{ id = "route", name = "Which route to take next", needs = {} },
	{ id = "danger", name = "Dangerous creatures close by", needs = { "danger" } },
	{ id = "gear", name = "Repairs and full bags", needs = { "repair", "bags", "junk" } },
	{ id = "skills", name = "Skills, talents, and professions", needs = { "skills", "weapon", "ride", "talents", "profession", "pace" } },
	{ id = "recipes", name = "Recipes for your professions", needs = { "recipe" } },
	{ id = "food", name = "Food that gives more XP", needs = { "food" } },
	{ id = "class", name = "Class quests", needs = { "classQuest" } },
	{ id = "upgrades", name = "Better gear", needs = { "upgrade", "bagUpgrade" } },
	{ id = "keep", name = "Things to keep for later", needs = { "keep", "sell", "bank" } },
	{ id = "nearby", name = "Work close by", needs = { "nearby" } },
	{ id = "flight", name = "Flight masters close by", needs = { "flight" } },
	{ id = "trips", name = "Flights and hearthstone on a route", needs = { "home", "landing" } },
	{ id = "dungeon", name = "Dungeons for your level", needs = { "dungeon" } },
	{ id = "starter", name = "Things in your bags that start a quest", needs = { "starter" } },
	{ id = "level", name = "Levels and the next map", needs = { "behind", "ahead", "next", "risky" } },
	{ id = "record", name = "A line in chat at each level", needs = {} },
	{ id = "quests", name = "Timed quests, failed quests, and a full log", needs = { "timer", "failed", "full" } },
}

local kindOf = {}
for _, kind in ipairs(Reminders.kinds) do
	for _, id in ipairs(kind.needs) do
		kindOf[id] = kind.id
	end
end

-- These end with a button that already says the player has read them.
local READ = { keepTold = true, failedTold = true }

function Reminders:IsOff(kind)
	return ns.db and ns.db.quiet and ns.db.quiet[kind] or false
end

function Reminders:SetOff(kind, off)
	ns.db.quiet = ns.db.quiet or {}
	ns.db.quiet[kind] = off and true or nil
	ns:Refresh()
	self:Refresh()
end

local function key(need)
	return need.id .. ":" .. tostring(need.about or need.text)
end

function Reminders:Wanted(need)
	local kind = kindOf[need.id]
	if not kind then
		return true
	end
	return not self:IsOff(kind) and not (ns.char.hushed and ns.char.hushed[key(need)])
end

function Reminders:CanHide(need)
	return kindOf[need.id] ~= nil and not READ[need.action]
end

function Reminders:Hide(need)
	if not need or not self:CanHide(need) then
		return
	end
	ns.char.hushed = ns.char.hushed or {}
	ns.char.hushed[key(need)] = true
	ns:Refresh()
end

-- The reason is gone, so the next time is news again.
function Reminders:Again(id)
	if ns.char.hushed then
		ns.char.hushed[id .. ":"] = nil
	end
end

function Reminders:BringBack()
	ns.char.hushed = nil
	ns:Refresh()
	self:Refresh()
end

function Reminders:Create()
	if self.frame then
		return
	end
	Skin.RetireOlder("TrailstoneReminders")
	local name = "TrailstoneReminders" .. Skin.VERSION
	local frame = CreateFrame("Frame", name, UIParent)
	frame:SetSize(WIDTH, 44 + #self.kinds * ROW + 84)
	frame:SetClampedToScreen(true)
	frame:SetFrameStrata("DIALOG")
	frame:SetMovable(true)
	frame:EnableMouse(true)
	frame:RegisterForDrag("LeftButton")
	frame:SetScript("OnDragStart", frame.StartMoving)
	frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
	Skin.Panel(frame)
	Skin.Header(frame, L["Reminders"])
	frame.toggles = {}
	for i, kind in ipairs(self.kinds) do
		local toggle = Skin.Toggle(frame, L[kind.name])
		toggle:SetPoint("TOPLEFT", 16, -44 - (i - 1) * ROW)
		toggle.onToggle = function(checked)
			Reminders:SetOff(kind.id, not checked)
		end
		frame.toggles[i] = toggle
	end
	local hint = Skin.Text(frame, "caption")
	hint:SetPoint("BOTTOMLEFT", 16, 48)
	hint:SetPoint("BOTTOMRIGHT", -16, 48)
	hint:SetJustifyH("LEFT")
	hint:SetText(L["The × on a reminder hides only that one."])
	Skin.Ink(hint, "muted")
	frame.back = Skin.TextButton(frame, L["Bring hidden ones back"])
	frame.back:SetPoint("BOTTOMLEFT", 16, 14)
	frame.back:SetScript("OnClick", function() Reminders:BringBack() end)
	Skin.CloseOnEscape(name)
	frame:Hide()
	self.frame = frame
	ns:ApplyScale()
end

function Reminders:Refresh()
	local frame = self.frame
	if not frame then
		return
	end
	-- As wide as its longest line, in any language and text size.
	local width = WIDTH
	for i, kind in ipairs(self.kinds) do
		frame.toggles[i]:SetChecked(not self:IsOff(kind.id))
		width = math.max(width, frame.toggles[i]:GetWidth() + 32)
	end
	frame:SetWidth(width)
	if ns.char.hushed and next(ns.char.hushed) then
		frame.back:Enable()
	else
		frame.back:Disable()
	end
end

function Reminders:Toggle()
	self:Create()
	local frame = self.frame
	if frame:IsShown() then
		frame:Hide()
		return
	end
	frame:ClearAllPoints()
	local config = ns.Config.frame
	if config and config:IsShown() then
		frame:SetPoint("TOPRIGHT", config, "TOPLEFT", -8, 0)
	else
		frame:SetPoint("CENTER", UIParent, "CENTER", 0, 40)
	end
	self:Refresh()
	frame:Show()
end
