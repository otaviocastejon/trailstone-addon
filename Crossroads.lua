-- Where to go when several routes suit the character: asked on a first login, and when a route ends.

local ADDON, ns = ...

ns.Crossroads = {}
local Crossroads = ns.Crossroads
local Compat = ns.Compat
local L = ns.L
local Skin = ns.Skin

local WIDTH = 400
local INNER = 16
local MAX_ROWS = 4
-- A route with less left than this is no choice.
local ENOUGH = 3
-- The map is known a moment after the login.
local SETTLE = 3

-- Quests that open later on the route count too, so the number is what the route still holds.
local function measure(guide)
	local seen, left, hold, first = {}, 0, 0, nil
	for i = 1, #guide.steps do
		local step = guide.steps[i]
		if ns:IsStepVisible(step) and not ns:IsStepSkipped(step, guide) then
			local entries = ns:StepQuestEntries(step)
			if #entries > 0 and not first and not ns:IsStepCompleteForSync(step, guide, i) then
				first = step.gotoPoint
			end
			for e = 1, #entries do
				local quest = entries[e].quest
				if quest and not seen[quest] and not ns.Quest:IsDone(quest) then
					seen[quest] = true
					left = left + 1
					if ns.Quest:IsOnQuest(quest) then
						hold = hold + 1
					end
				end
			end
		end
	end
	return left, hold, first
end

-- The routes worth offering, the recommended one first.
function Crossroads:List()
	local followed = ns.guidesById[ns.char.followGuideId]
	if not (followed and not followed.dungeon and not followed.class and ns:IsGuideVisible(followed) and ns:RouteState(followed).open > 0) then
		followed = ns:ChooseRoute(nil)
	end
	local list = {}
	local routes = ns:RoutesByLevel()
	for i = 1, #routes do
		local guide = routes[i]
		if not guide.dungeon and not guide.class and ns:IsGuideVisible(guide) and (guide == followed or ns:RouteFits(guide)) and ns:RouteState(guide).open >= ENOUGH then
			local left, held, point = measure(guide)
			list[#list + 1] = { guide = guide, left = left, held = held, point = point, best = guide == followed }
		end
	end
	table.sort(list, function(a, b)
		if a.best ~= b.best then
			return a.best
		end
		if a.held ~= b.held then
			return a.held > b.held
		end
		if a.guide.fits ~= b.guide.fits then
			return a.guide.fits > b.guide.fits
		end
		return a.guide.id < b.guide.id
	end)
	for i = #list, MAX_ROWS + 1, -1 do
		list[i] = nil
	end
	return list
end

local function distance(point)
	local mapId = Compat.PlayerMap()
	local x, y = Compat.PlayerMapPos(mapId)
	if not point or not x then
		return nil
	end
	local here = Compat.WorldPos(mapId, x * 100, y * 100)
	local there = Compat.PlaceWorldPos(point.mapId, point.x, point.y)
	if here and there and here ~= there then
		return L["across the sea"]
	end
	local yards = ns.Arrow:GetDistance(point)
	if not yards then
		return nil
	end
	return yards < 100 and L["right here"] or L["%d yd away"]:format(math.floor(yards / 50 + 0.5) * 50)
end

function Crossroads:Facts(item)
	local parts = { L["Levels %d-%d"]:format(item.guide.minLevel or 1, item.guide.maxLevel or 60) }
	parts[#parts + 1] = item.left == 1 and L["1 quest left"] or L["%d quests left"]:format(item.left)
	parts[#parts + 1] = distance(item.point)
	return table.concat(parts, ", ")
end

function Crossroads:Reason(item)
	if item.held > 0 then
		return item.held == 1 and L["You already hold 1 of its quests."] or L["You already hold %d of its quests."]:format(item.held)
	end
	return item.best and L["The best fit for level %d."]:format(ns:PlayerLevel()) or nil
end

-- The text as it is drawn, without the room a list keeps between its lines.
local function drawn(font)
	return Compat.Number(font:GetStringHeight()) or 0
end

local function createRow(frame)
	local row = Skin.Button(frame, WIDTH - INNER * 2, 60)
	row.name = Skin.Text(row, "title")
	row.name:SetPoint("TOPLEFT", 12, -9)
	row.name:SetJustifyH("LEFT")
	row.name:SetWordWrap(false)
	Skin.Ink(row.name, "text")
	row.tag = Skin.Text(row, "caption")
	row.tag:SetPoint("TOPRIGHT", -12, -11)
	row.tag:SetText(L["Recommended"])
	Skin.Ink(row.tag, "accent")
	row.facts = Skin.Text(row, "caption")
	row.facts:SetPoint("TOPLEFT", row.name, "BOTTOMLEFT", 0, -4)
	row.facts:SetWidth(WIDTH - INNER * 2 - 24)
	row.facts:SetJustifyH("LEFT")
	Skin.Ink(row.facts, "soft")
	row.reason = Skin.Text(row, "caption")
	row.reason:SetPoint("TOPLEFT", row.facts, "BOTTOMLEFT", 0, -3)
	row.reason:SetWidth(WIDTH - INNER * 2 - 24)
	row.reason:SetJustifyH("LEFT")
	Skin.Ink(row.reason, "muted")
	row:SetScript("OnClick", function(button)
		Crossroads:Choose(button.guideId)
	end)
	return row
end

function Crossroads:Create()
	if self.frame then
		return
	end
	Skin.RetireOlder("TrailstoneCrossroads")
	local name = "TrailstoneCrossroads" .. Skin.VERSION
	local frame = CreateFrame("Frame", name, UIParent)
	frame:SetSize(WIDTH, 300)
	frame:SetPoint("CENTER", UIParent, "CENTER", 0, 80)
	frame:SetClampedToScreen(true)
	frame:SetFrameStrata("DIALOG")
	frame:SetMovable(true)
	frame:EnableMouse(true)
	frame:RegisterForDrag("LeftButton")
	frame:SetScript("OnDragStart", frame.StartMoving)
	frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
	Skin.Panel(frame)
	Skin.Header(frame, L["Where do you want to go?"])
	frame.intro = Skin.Text(frame, "body")
	frame.intro:SetPoint("TOPLEFT", INNER, -44)
	frame.intro:SetWidth(WIDTH - INNER * 2)
	frame.intro:SetJustifyH("LEFT")
	Skin.Ink(frame.intro, "soft")
	frame.rows = {}
	for i = 1, MAX_ROWS do
		frame.rows[i] = createRow(frame)
	end
	frame.ask = Skin.Toggle(frame, L["Ask me when a route ends"])
	frame.ask:SetPoint("BOTTOMLEFT", INNER, 16)
	frame.ask.onToggle = function(checked)
		ns.Reminders:SetOff("route", not checked)
	end
	frame.all = Skin.TextButton(frame, L["All routes"])
	frame.all:SetPoint("BOTTOMRIGHT", -INNER, 14)
	frame.all:SetScript("OnClick", function()
		frame:Hide()
		ns.Viewer:Open("guides")
	end)
	Skin.CloseOnEscape(name)
	frame:Hide()
	self.frame = frame
	ns:ApplyScale()
end

function Crossroads:Show(list)
	self:Create()
	local frame = self.frame
	frame.intro:SetText(L["More than one route suits level %d. Pick one, or close this to stay on the recommended one."]:format(ns:PlayerLevel()))
	local y = 44 + Skin.TextHeight(frame.intro, "body") + 12
	for i = 1, MAX_ROWS do
		local row, item = frame.rows[i], list[i]
		row:SetShown(item ~= nil)
		if item then
			row.guideId = item.guide.id
			row.tag:SetShown(item.best)
			row.name:SetWidth(WIDTH - INNER * 2 - 24 - (item.best and (row.tag:GetStringWidth() or 80) + 10 or 0))
			row.name:SetText(ns:GuideTitle(item.guide))
			row.facts:SetText(self:Facts(item))
			local reason = self:Reason(item)
			row.reason:SetText(reason or "")
			row.reason:SetShown(reason ~= nil)
			local height = 9 + drawn(row.name) + 4 + drawn(row.facts) + (reason and 3 + drawn(row.reason) or 0) + 9
			row:SetHeight(height)
			row:ClearAllPoints()
			row:SetPoint("TOPLEFT", INNER, -y)
			y = y + height + 8
		end
	end
	frame:SetHeight(y + 52)
	frame.ask:SetChecked(not ns.Reminders:IsOff("route"))
	frame:Show()
	-- It may have been open already, behind another window.
	frame:Raise()
end

function Crossroads:Choose(id)
	self.frame:Hide()
	local guide = ns.guidesById[id]
	if not guide then
		return
	end
	local changed = ns.char.followGuideId ~= id
	ns.char.currentGuideId, ns.char.followGuideId, ns.char.currentStep = id, id, 1
	ns:ResumeFollow()
	if changed then
		ns:Print(L["Switched to guide: %s"]:format(ns:GuideTitle(guide)))
	end
end

function Crossroads:IsShown()
	return self.frame and self.frame:IsShown() or false
end

-- Asked for by the player: the choice when there is one, else the whole list.
function Crossroads:Open()
	local list = self:List()
	if #list > 1 then
		self:Show(list)
	else
		ns.Viewer:Open("guides")
	end
end

-- Asked for by the addon. It waits for a quiet moment.
function Crossroads:Ask()
	if not ns.Reminders:IsOff("route") then
		self.waiting = true
	end
end

function Crossroads:Try()
	if not self.waiting or not self.settled or ns.db.hidden or Compat.IsDead() or Compat.OnTaxi() or Compat.InInstance() or (InCombatLockdown and InCombatLockdown()) then
		return
	end
	self.waiting = nil
	ns.char.routeAsked = true
	local list = self:List()
	if #list > 1 then
		ns.db.welcomed = true
		self:Show(list)
		ns.Card:UpdateWelcome()
	end
end

ns.Events:On("PLAYER_ENTERING_WORLD", function()
	ns.Events.After(SETTLE, function()
		if Crossroads.settled or not ns.char then
			return
		end
		Crossroads.settled = true
		if not ns.char.routeAsked then
			Crossroads:Ask()
		end
		ns:Refresh()
	end)
end)
ns.Events:On("PLAYER_REGEN_DISABLED", function()
	if Crossroads.frame and Crossroads.frame:IsShown() then
		Crossroads.frame:Hide()
		Crossroads.waiting = true
	end
end)
ns.Events:On("PLAYER_REGEN_ENABLED", function() Crossroads:Try() end)
