-- Floating leveling-plan window with a current-step card and compact list.

local ADDON, ns = ...

ns.Viewer = {}
local Viewer = ns.Viewer
local L = ns.L
local Skin = ns.Skin

local LIST_WIDTH = 436
local FRAME_WIDTH = 480
local FRAME_HEIGHT = 540
local INNER = 18
local PROGRESS_WIDTH = FRAME_WIDTH - (INNER * 2)
local LIST_TOP = -108
local LIST_BOTTOM = 48

local function saveFrame(frame)
	local point, _, _, x, y = frame:GetPoint(1)
	ns.db.frame.point = point
	ns.db.frame.x = x
	ns.db.frame.y = y
end

-- The step's own picture, a check once it is done, and a faint one when it was left out.
local function paintStepIcon(row, info, complete, leftOut)
	local path = complete and not leftOut and "Interface\\RaidFrame\\ReadyCheck-Ready" or info.icon
	row.icon:Set(path)
	row.icon:SetAlpha(leftOut and 0.4 or 1)
end

-- What is behind steps back. Its green check says enough.
local function stepInk(complete, leftOut)
	return leftOut and "muted" or complete and "past" or "soft"
end

function Viewer:CreateRow(parent, index)
	local row = CreateFrame("Button", nil, parent)
	row:SetWidth(LIST_WIDTH)
	row:RegisterForClicks("LeftButtonUp")

	Skin.Mark(row, true)

	row.icon = Skin.Icon(row, 16)
	row.icon:SetPoint("TOPLEFT", 10, -5)

	-- The trail: a thin line from one stop to the next.
	row.above = row:CreateTexture(nil, "BORDER")
	row.above:SetPoint("TOPLEFT", 18, 0)
	row.above:SetSize(1, 3)
	row.below = row:CreateTexture(nil, "BORDER")
	row.below:SetPoint("TOPLEFT", 18, -23)
	row.below:SetPoint("BOTTOMLEFT", 18, 0)
	row.below:SetWidth(1)

	local text = Skin.Text(row, "body")
	text:SetPoint("TOPLEFT", 38, -6)
	text:SetWidth(LIST_WIDTH - 48)
	text:SetJustifyH("LEFT")
	text:SetWordWrap(true)
	row.text = text

	row:SetScript("OnClick", function(self)
		if self.planIndex then
			ns:GoToPlanIndex(self.planIndex)
		end
	end)

	self.rows[index] = row
	if self.frame then
		self.frame.rows = self.rows
	end
	return row
end

-- The step to do now, larger than the rest. There is only one, so it has its own widgets and lies over its row.
function Viewer:CreateNow()
	local now = CreateFrame("Frame", nil, self.frame.content)
	now:SetWidth(LIST_WIDTH)
	now:SetFrameLevel(self.frame.content:GetFrameLevel() + 3)
	now.icon = Skin.Icon(now, 26)
	now.icon:SetPoint("TOPLEFT", 5, -8)
	now.title = Skin.Text(now, "title")
	now.title:SetPoint("TOPLEFT", 40, -8)
	Skin.Ink(now.title, "text")
	now.detail = Skin.Text(now, "body")
	Skin.Ink(now.detail, "quest")
	now.rest = Skin.Text(now, "body")
	now.rest:SetSpacing(3)
	Skin.Ink(now.rest, "soft")
	for _, text in ipairs({ now.title, now.detail, now.rest }) do
		text:SetWidth(LIST_WIDTH - 50)
		text:SetJustifyH("LEFT")
		text:SetWordWrap(true)
	end
	now.lines = {}
	self.frame.now = now
	return now
end

local function nowLine(now, index)
	local line = now.lines[index]
	if not line then
		line = { name = Skin.Text(now, "body"), count = Skin.Text(now, "body"), bar = Skin.Bar(now, true) }
		line.name:SetJustifyH("LEFT")
		line.name:SetWordWrap(true)
		line.count:SetJustifyH("RIGHT")
		now.lines[index] = line
	end
	return line
end

-- Title, what it is for, each count with its bar, then the tips. Returns the height it needs.
function Viewer:LayoutNow(row, info, step, skipped, complete)
	local now = self.frame.now or self:CreateNow()
	now:ClearAllPoints()
	now:SetPoint("TOPLEFT", row)
	now.icon:Set(info.icon)
	now.title:SetText(info.text or ns:GetStepTitle(step))
	local y = 11 + Skin.TextHeight(now.title, "title")
	now.detail:SetText(info.detail or "")
	now.detail:SetShown(info.detail ~= nil)
	if info.detail then
		now.detail:SetPoint("TOPLEFT", 40, -y)
		y = y + Skin.TextHeight(now.detail, "body")
	end
	local objectives = info.objectives or {}
	for i = 1, math.max(#objectives, #now.lines) do
		local line = nowLine(now, i)
		local shown = objectives[i] ~= nil
		local name, count = ns.Card.SplitObjective(objectives[i] or "")
		local share = ns.Card.Share(count)
		line.name:SetShown(shown)
		line.count:SetShown(shown)
		line.bar:SetShown(share ~= nil)
		if shown then
			local done = ns.Card.ObjectiveDone(count)
			y = y + 6
			line.count:SetText(count)
			line.count:SetPoint("TOPRIGHT", -10, -y)
			line.name:SetWidth(LIST_WIDTH - 60 - (line.count:GetStringWidth() or 0))
			line.name:SetText(name)
			line.name:SetPoint("TOPLEFT", 40, -y)
			Skin.Ink(line.name, done and "done" or "soft")
			Skin.Ink(line.count, done and "done" or "text")
			y = y + Skin.TextHeight(line.name, "body")
			if share then
				line.bar:SetPoint("TOPLEFT", 40, -y)
				line.bar:Set(LIST_WIDTH - 50, share, done and "done" or "bar")
				y = y + 3
			end
		end
	end
	local rest = {}
	rest[#rest + 1] = info.reward
	for i = 1, #(step.tips or {}) do
		rest[#rest + 1] = ns:Say(step.tips[i])
	end
	local unlocks = ns:UnlockLine(step.quest)
	if unlocks then
		rest[#rest + 1] = "|cff" .. Skin.Hex(Skin.colors.accent) .. unlocks .. "|r"
	end
	if skipped or complete then
		rest[#rest + 1] = "|cff" .. Skin.Hex(Skin.colors.done) .. (skipped and L["Step skipped"] or L["Step complete"]) .. "|r"
	end
	now.rest:SetText(table.concat(rest, "\n"))
	now.rest:SetShown(#rest > 0)
	if #rest > 0 then
		now.rest:SetPoint("TOPLEFT", 40, -y - 6)
		y = y + 6 + Skin.TextHeight(now.rest, "body")
	end
	local height = math.max(42, y + 8)
	now:SetHeight(height)
	now:Show()
	return height
end

local function hideLegacy()
	Skin.RetireOlder("TrailstoneFrame")
	Skin.RetireOlder("TrailstonePlanScroll")
	Skin.RetireOlder("TrailstoneGuidesScroll")
end

function Viewer:Create()
	if self.frame and self.frame.skinVersion == Skin.VERSION then
		return
	end

	hideLegacy()
	Skin.RetireOlder("TrailstoneGuideWindow")
	local db = ns.db.frame
	local frameName = "TrailstoneGuideWindow" .. Skin.VERSION
	local existing = _G[frameName]
	if existing and existing.skinVersion == Skin.VERSION and existing.listBack and existing.trainersTab and existing.dungeonsTab and existing.professionsTab and existing.trainBack and existing.takeMe and existing.hideDone and existing.dungeonDetail and existing.dungeonDetail.place then
		self.frame = existing
		self.rows = existing.rows or {}
		self.guideRows = existing.guideRows or {}
		self.dungeonRows = existing.dungeonRows or {}
		self.profCards = existing.profCards or {}
		self.gatherRows = existing.gatherRows or {}
		self.trainCards = existing.trainCards or {}
		self.tab = "guide"
		self.fingerprint = nil
		self:ShowTab("guide")
		self:ApplyLock()
		if ns.ApplyScale then
			ns:ApplyScale()
		end
		existing:Hide()
		return
	end
	if existing then
		existing:Hide()
		existing:SetParent(nil)
	end

	local frame = CreateFrame("Frame", frameName, UIParent)
	frame:SetSize(FRAME_WIDTH, FRAME_HEIGHT)
	frame:SetClampedToScreen(true)
	frame:SetPoint(db.point or "CENTER", UIParent, db.point or "CENTER", db.x or -300, db.y or 20)
	frame:SetMovable(true)
	frame:EnableMouse(true)
	frame:RegisterForDrag("LeftButton")
	frame:SetFrameStrata("MEDIUM")
	frame:SetScript("OnDragStart", function(self)
		if ns.db.locked then
			return
		end
		self:StartMoving()
	end)
	frame:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		saveFrame(self)
	end)
	-- The card steps aside while the window is open and returns when it closes.
	frame:SetScript("OnShow", function()
		Viewer.scrollKey = nil
		Viewer:ShowTab(Viewer.tab)
		Viewer:Changed()
	end)
	frame:SetScript("OnHide", function()
		Viewer:Changed()
	end)
	Skin.CloseOnEscape(frameName)
	Skin.Panel(frame)
	frame.skinVersion = Skin.VERSION

	Skin.Header(frame, L["Trailstone"])
	local settings = Skin.TextButton(frame, L["Settings"])
	settings:SetPoint("RIGHT", frame.close, "LEFT", -2, 0)
	settings:SetQuiet()
	settings:SetScript("OnClick", function()
		if ns.Config then
			ns.Config:Toggle()
		end
	end)
	frame.settings = settings

	local guideTab = Skin.Tab(frame, L["Guide"])
	guideTab:SetPoint("TOPLEFT", INNER, -40)
	guideTab:SetScript("OnClick", function()
		Viewer:ShowTab("guide")
	end)
	frame.guideTab = guideTab

	local trainersTab = Skin.Tab(frame, L["Services"])
	trainersTab:SetPoint("LEFT", guideTab, "RIGHT", 4, 0)
	trainersTab:SetScript("OnClick", function()
		Viewer:ShowTab("trainers")
	end)
	frame.trainersTab = trainersTab

	local professionsTab = Skin.Tab(frame, L["Professions"])
	professionsTab:SetPoint("LEFT", trainersTab, "RIGHT", 4, 0)
	professionsTab:SetScript("OnClick", function()
		Viewer:ShowTab("professions")
	end)
	frame.professionsTab = professionsTab

	local dungeonsTab = Skin.Tab(frame, L["Dungeons"])
	dungeonsTab:SetPoint("LEFT", professionsTab, "RIGHT", 4, 0)
	dungeonsTab:SetScript("OnClick", function()
		Viewer:ResetDungeonPick()
		Viewer:ShowTab("dungeons")
	end)
	frame.dungeonsTab = dungeonsTab

	frame.tabs = { guideTab, trainersTab, professionsTab, dungeonsTab }
	Skin.FitTabs(frame.tabs, PROGRESS_WIDTH, 4)

	local guideName = Skin.Text(frame, "head")
	guideName:SetPoint("TOPLEFT", INNER, -71)
	guideName:SetWordWrap(false)
	guideName:SetJustifyH("LEFT")
	Skin.Ink(guideName, "route")
	frame.guideName = guideName

	local changeRoute = CreateFrame("Button", nil, frame)
	changeRoute:SetPoint("LEFT", guideName, "RIGHT", 6, 0)
	changeRoute.label = Skin.Text(changeRoute, "caption")
	changeRoute.label:SetPoint("LEFT", 4, 0)
	changeRoute.label:SetText(L["Change route"])
	Skin.Ink(changeRoute.label, "accent")
	changeRoute:SetSize((changeRoute.label:GetStringWidth() or 70) + 8, 22)
	changeRoute:SetScript("OnEnter", function(self)
		Skin.Ink(self.label, "text")
	end)
	changeRoute:SetScript("OnLeave", function(self)
		Skin.Ink(self.label, "accent")
	end)
	changeRoute:SetScript("OnClick", function()
		ns.Crossroads:Open()
	end)
	frame.changeRoute = changeRoute

	local planPos = Skin.Text(frame, "caption")
	planPos:SetPoint("TOPRIGHT", -INNER, -74)
	planPos:SetJustifyH("RIGHT")
	Skin.Ink(planPos, "muted")
	frame.planPos = planPos

	local status = Skin.Text(frame, "caption")
	status:SetPoint("RIGHT", planPos, "LEFT", -8, 0)
	status:SetJustifyH("RIGHT")
	frame.status = status

	frame.progress = Skin.Bar(frame)
	frame.progress:SetPoint("TOPLEFT", INNER, -94)
	frame.progress:Set(PROGRESS_WIDTH, 0)

	local hideDone = Skin.Toggle(frame, L["Hide done"])
	hideDone:SetPoint("BOTTOMLEFT", INNER, 14)
	hideDone.onToggle = function(checked)
		ns.db.hideCompleted = checked and true or false
		Viewer.fingerprint = nil
		Viewer:Update()
	end
	frame.hideDone = hideDone

	local adviceBack = CreateFrame("Frame", nil, frame)
	adviceBack:SetPoint("TOPLEFT", INNER, LIST_TOP)
	adviceBack:SetSize(PROGRESS_WIDTH, 22)
	Skin.Round(Skin.Fill(adviceBack, Skin.colors.inset), 8)
	Skin.Box(adviceBack)
	frame.adviceBack = adviceBack
	frame.adviceIcon = Skin.Icon(adviceBack, 18)
	frame.adviceIcon:SetPoint("LEFT", 9, 0)

	local advice = Skin.Text(adviceBack, "body")
	advice:SetPoint("LEFT", 38, 0)
	advice:SetJustifyH("LEFT")
	advice:SetWordWrap(true)
	Skin.Ink(advice, "soft")
	frame.advice = advice

	local takeMe = Skin.TextButton(adviceBack, L["Take me there"])
	takeMe:SetPoint("RIGHT", -6, 0)
	takeMe:SetScript("OnClick", function(button)
		ns:RunAction(button.action, button.target)
	end)
	takeMe:Hide()
	frame.takeMe = takeMe

	local adviceHide = Skin.Button(adviceBack, 22, 22)
	adviceHide:SetPoint("RIGHT", -6, 0)
	adviceHide:SetText("×")
	adviceHide:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	adviceHide:HookScript("OnEnter", function(button)
		if GameTooltip then
			GameTooltip:SetOwner(button, "ANCHOR_TOP")
			GameTooltip:SetText(L["Hide this one. Right-click to choose your reminders."], 1, 1, 1, 1, true)
			GameTooltip:Show()
		end
	end)
	adviceHide:HookScript("OnLeave", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
	end)
	adviceHide:SetScript("OnClick", function(button, mouse)
		if mouse == "RightButton" then
			ns.Reminders:Toggle()
		else
			ns.Reminders:Hide(button.need)
		end
	end)
	adviceHide:Hide()
	frame.adviceHide = adviceHide

	local listBack = CreateFrame("Frame", nil, frame)
	listBack:SetPoint("TOPLEFT", INNER, LIST_TOP)
	listBack:SetPoint("BOTTOMRIGHT", -INNER, LIST_BOTTOM)
	frame.listBack = listBack

	local scroll, content = Skin.Scroll(listBack, LIST_WIDTH)
	frame.scroll = scroll
	frame.content = content


	local trainBack = CreateFrame("Frame", nil, frame)
	trainBack:SetPoint("TOPLEFT", INNER, -72)
	trainBack:SetPoint("BOTTOMRIGHT", -INNER, 40)
	trainBack:Hide()
	frame.trainBack = trainBack

	local trainScroll, trainContent = Skin.Scroll(trainBack, LIST_WIDTH)
	frame.trainScroll = trainScroll
	frame.trainContent = trainContent

	local profBack = CreateFrame("Frame", nil, frame)
	profBack:SetPoint("TOPLEFT", INNER, -72)
	profBack:SetPoint("BOTTOMRIGHT", -INNER, 18)
	profBack:Hide()
	frame.profBack = profBack

	local profScroll, profContent = Skin.Scroll(profBack, LIST_WIDTH)
	frame.profScroll = profScroll
	frame.profContent = profContent

	local guidesBack = CreateFrame("Frame", nil, frame)
	guidesBack:SetPoint("TOPLEFT", INNER, -72)
	guidesBack:SetPoint("BOTTOMRIGHT", -INNER, 48)
	guidesBack:Hide()
	frame.guidesBack = guidesBack

	local guidesScroll, guidesContent = Skin.Scroll(guidesBack, LIST_WIDTH)
	frame.guidesScroll = guidesScroll
	frame.guidesContent = guidesContent

	local guidesReturn = Skin.TextButton(frame, L["Back"])
	guidesReturn:SetPoint("BOTTOMLEFT", INNER, 12)
	guidesReturn:SetScript("OnClick", function()
		Viewer:ShowTab("guide")
	end)
	guidesReturn:Hide()
	frame.guidesReturn = guidesReturn

	local guidesHint = Skin.Text(frame, "caption")
	guidesHint:SetPoint("LEFT", guidesReturn, "RIGHT", 12, 0)
	guidesHint:SetText(L["Looking at a route does not move the arrow."])
	Skin.Ink(guidesHint, "muted")
	guidesHint:Hide()
	frame.guidesHint = guidesHint

	local dungeonsBack = CreateFrame("Frame", nil, frame)
	dungeonsBack:SetPoint("TOPLEFT", INNER, -72)
	dungeonsBack:SetPoint("BOTTOMRIGHT", -INNER, 48)
	dungeonsBack:Hide()
	frame.dungeonsBack = dungeonsBack

	local dungeonsScroll, dungeonsContent = Skin.Scroll(dungeonsBack, LIST_WIDTH)
	frame.dungeonsScroll = dungeonsScroll
	frame.dungeonsContent = dungeonsContent
	dungeonsScroll.onScroll = function(value)
		if Viewer.dungeonId then
			Viewer.dungeonQuestScroll = value
		else
			Viewer.dungeonListScroll = value
		end
	end

	local dungeonBack = Skin.TextButton(frame, L["Back"])
	dungeonBack:SetPoint("BOTTOMLEFT", INNER, 12)
	dungeonBack:SetText(L["Back"])
	dungeonBack:SetScript("OnClick", function()
		Viewer.dungeonId = nil
		Viewer.dungeonQuestId = nil
		Viewer.dungeonRestoreListScroll = true
		Viewer:HideDungeonDetail()
		Viewer:UpdateDungeons()
	end)
	dungeonBack:Hide()
	frame.dungeonBack = dungeonBack

	local dungeonStart = Skin.TextButton(frame, L["Get the quests"])
	dungeonStart:SetPoint("BOTTOMRIGHT", -INNER, 12)
	dungeonStart:SetText(L["Get the quests"])
	dungeonStart:SetPrimary(true)
	dungeonStart:SetScript("OnClick", function()
		if Viewer.dungeonId and ns.Dungeons then
			ns.Dungeons:StartJourney(Viewer.dungeonId)
			Viewer:ShowTab("guide")
		end
	end)
	dungeonStart:Hide()
	frame.dungeonStart = dungeonStart

	self:CreateDungeonDetail(frame)

	local nextBtn = Skin.TextButton(frame, L["Skip"])
	nextBtn:SetPoint("BOTTOMRIGHT", -INNER, 12)
	nextBtn:SetText(L["Skip"])
	nextBtn:SetScript("OnClick", function()
		ns:MovePlan(1)
	end)
	frame.nextBtn = nextBtn

	local prev = Skin.TextButton(frame, L["Prev"])
	prev:SetPoint("RIGHT", nextBtn, "LEFT", -6, 0)
	prev:SetText(L["Prev"])
	prev:SetScript("OnClick", function()
		ns:MovePlan(-1)
	end)
	frame.prev = prev

	local confirm = Skin.TextButton(frame, L["Confirm"])
	confirm:SetPoint("RIGHT", prev, "LEFT", -6, 0)
	confirm:SetText(L["Confirm"])
	confirm:SetScript("OnClick", function()
		ns:ConfirmStep()
	end)
	frame.confirm = confirm

	local follow = Skin.TextButton(frame, L["Follow"])
	follow:SetPoint("RIGHT", prev, "LEFT", -6, 0)
	follow:SetText(L["Follow"])
	follow:SetScript("OnClick", function()
		ns:ResumeFollow()
	end)
	frame.follow = follow

	self.frame = frame
	self.rows = {}
	self.guideRows = {}
	self.dungeonRows = {}
	self.profCards = {}
	self.gatherRows = {}
	self.trainCards = {}
	frame.rows = self.rows
	frame.guideRows = self.guideRows
	frame.dungeonRows = self.dungeonRows
	frame.profCards = self.profCards
	frame.gatherRows = self.gatherRows
	frame.trainCards = self.trainCards
	self.tab = "guide"
	frame:Hide()
	self:ApplyLock()
	if ns.ApplyScale then
		ns:ApplyScale()
	end
end

function Viewer:ApplyLock()
	if not self.frame then
		return
	end
	self.frame:SetMovable(not ns.db.locked)
end

function Viewer:Changed()
	if ns.Card then
		ns.Card:Update()
	end
	if ns.Arrow then
		ns.Arrow:Update()
	end
end

function Viewer:Open(tab)
	if ns.Combat then
		ns.Combat.reopen = false
	end
	if not self.frame then
		self:Create()
	end
	if ns.db.hidden then
		ns:SetHidden(false)
	end
	if tab then
		self:ShowTab(tab)
	end
	self.frame:Show()
	self.frame:Raise()
end

-- A dungeon opens with its first quest beside it. Closing that panel keeps it closed.
function Viewer:PickDungeon(id)
	self:ResetDungeonPick()
	self.dungeonId = id
	self.dungeonResetScroll = true
	self.dungeonFirst = true
end

function Viewer:OpenDungeon(id)
	self:PickDungeon(id)
	self:Open("dungeons")
end

function Viewer:Toggle()
	if self.frame and self.frame:IsShown() then
		self.frame:Hide()
	else
		self:Open()
	end
end

-- What each page shows. Everything else is hidden first. Buttons that depend on
-- the moment, such as Confirm or Get the quests, are shown by the page itself.
local PAGES = {
	guide = { "guideName", "changeRoute", "planPos", "status", "progress", "hideDone", "adviceBack", "listBack", "prev", "nextBtn" },
	guides = { "guidesBack", "guidesHint", "guidesReturn" },
	trainers = { "trainBack" },
	professions = { "profBack" },
	dungeons = { "dungeonsBack" },
}
local ON_DEMAND = { "advice", "takeMe", "adviceHide", "confirm", "follow", "dungeonBack", "dungeonStart" }

function Viewer:ShowTab(tab)
	local frame = self.frame
	if not frame then
		return
	end
	self.tab = PAGES[tab] and tab or "guide"
	frame.guideTab:SetActive(self.tab == "guide" or self.tab == "guides")
	frame.trainersTab:SetActive(self.tab == "trainers")
	frame.professionsTab:SetActive(self.tab == "professions")
	frame.dungeonsTab:SetActive(self.tab == "dungeons")

	for _, parts in pairs(PAGES) do
		for i = 1, #parts do
			frame[parts[i]]:Hide()
		end
	end
	for i = 1, #ON_DEMAND do
		frame[ON_DEMAND[i]]:Hide()
	end
	if self.tab ~= "dungeons" then
		self:HideDungeonDetail()
	end
	local parts = PAGES[self.tab]
	for i = 1, #parts do
		frame[parts[i]]:Show()
	end

	self.fingerprint = nil
	self:Update()
end

function Viewer:CreateGuideRow(index)
	local row = CreateFrame("Button", nil, self.frame.guidesContent)
	row:SetWidth(LIST_WIDTH)
	row:RegisterForClicks("LeftButtonUp")
	Skin.Mark(row, true)
	row.range = Skin.Text(row, "caption")
	row.range:SetPoint("LEFT", 10, 0)
	row.range:SetWidth(52)
	row.range:SetJustifyH("LEFT")
	row.title = Skin.Text(row, "body")
	row.title:SetPoint("LEFT", row.range, "RIGHT", 6, 0)
	row.tag = Skin.Text(row, "caption")
	row.tag:SetPoint("RIGHT", -10, 0)
	row.title:SetPoint("RIGHT", row.tag, "LEFT", -8, 0)
	row.title:SetJustifyH("LEFT")
	row.title:SetWordWrap(false)
	row:SetScript("OnClick", function(self)
		if self.guideId then
			ns:PickGuide(self.guideId)
			Viewer:ShowTab("guide")
		end
	end)
	self.guideRows[index] = row
	self.frame.guideRows = self.guideRows
	return row
end

-- Routes by what they mean for this level. What is behind stays folded.
local ROUTE_GROUPS = {
	{ role = "accent", title = L["For your level"] },
	{ role = "warn", title = L["Soon"] },
	{ role = "muted", title = L["Later"] },
	{ role = "past", title = L["Behind you"], folds = true },
}

function Viewer:RouteHead(index)
	local heads = self.frame.routeHeads or {}
	self.frame.routeHeads = heads
	local head = heads[index]
	if not head then
		head = CreateFrame("Button", nil, self.frame.guidesContent)
		head:SetWidth(LIST_WIDTH)
		head.text = Skin.Text(head, "caption")
		head.text:SetPoint("BOTTOMLEFT", 10, 4)
		head:SetScript("OnClick", function()
			if ROUTE_GROUPS[index].folds then
				Viewer.pastOpen = not Viewer.pastOpen
				Viewer:UpdateGuides()
			end
		end)
		heads[index] = head
	end
	head:SetHeight(Skin.Line("caption") + 12)
	Skin.Ink(head.text, "muted")
	return head
end

function Viewer:UpdateGuides()
	local frame = self.frame
	if not frame or not frame.guidesContent then
		return
	end
	local currentId = ns.char and ns.char.currentGuideId
	local live = ns:GetLiveGuide()
	local routes = ns:RoutesByLevel()
	local rowHeight = Skin.Line("body") + 10
	local y, shown = 0, 0
	for g = 1, #ROUTE_GROUPS do
		local group = ROUTE_GROUPS[g]
		local members = {}
		for i = 1, #routes do
			if ns:IsGuideVisible(routes[i]) and ns:GuideLevelRole(routes[i]) == group.role then
				members[#members + 1] = routes[i]
			end
		end
		local head = self:RouteHead(g)
		head:SetShown(#members > 0)
		local open = not group.folds or self.pastOpen
		if #members > 0 then
			head.text:SetText(group.folds and ("%s  %s (%d)"):format(open and "-" or "+", group.title, #members) or group.title)
			head:ClearAllPoints()
			head:SetPoint("TOPLEFT", 0, -y)
			y = y + head:GetHeight()
		end
		for i = 1, open and #members or 0 do
			local guide = members[i]
			shown = shown + 1
			local row = self.guideRows[shown] or self:CreateGuideRow(shown)
			row.guideId = guide.id
			row:SetMark(guide.id == currentId)
			row.range:SetText((guide.class and "%d+" or "%d-%d"):format(guide.minLevel or 1, guide.maxLevel or 60))
			Skin.Ink(row.range, group.role)
			row.title:SetText(ns:GuideTitle(guide))
			Skin.Ink(row.title, group.role == "accent" and "text" or group.role == "past" and "past" or "soft")
			row.tag:SetText(guide == live and L["Following"] or "")
			Skin.Ink(row.tag, "accent")
			row:SetHeight(rowHeight)
			row:ClearAllPoints()
			row:SetPoint("TOPLEFT", 0, -y)
			row:Show()
			y = y + rowHeight
		end
	end
	for i = shown + 1, #self.guideRows do
		self.guideRows[i]:Hide()
	end
	frame.guidesContent:SetHeight(math.max(y, 1))
end

local DETAIL_WIDTH = 268

local function placeDungeonDetail(panel, frame)
	if not panel or not frame then
		return
	end
	panel:ClearAllPoints()
	local Compat = ns.Compat
	local right = Compat and Compat.Number(frame.GetRight and frame:GetRight())
	local left = Compat and Compat.Number(frame.GetLeft and frame:GetLeft())
	local screen = Compat and (Compat.Number(UIParent.GetRight and UIParent:GetRight()) or Compat.Number(UIParent.GetWidth and UIParent:GetWidth()))
	local preferLeft = true
	if right and screen then
		preferLeft = (right + DETAIL_WIDTH + 10) > screen or (left and left > (screen / 2))
	end
	if preferLeft then
		panel:SetPoint("TOPRIGHT", frame, "TOPLEFT", -6, 0)
	else
		panel:SetPoint("TOPLEFT", frame, "TOPRIGHT", 6, 0)
	end
end

function Viewer:HideDungeonDetail()
	local panel = self.frame and self.frame.dungeonDetail
	if panel then
		panel:Hide()
		panel.portraitKey = nil
	end
	self.dungeonQuestId = nil
end

function Viewer:ResetDungeonPick()
	self.dungeonId = nil
	self.dungeonQuestId = nil
	self:HideDungeonDetail()
end

function Viewer:CreateDungeonDetail(frame)
	local panel = CreateFrame("Frame", nil, frame)
	panel:SetSize(DETAIL_WIDTH, FRAME_HEIGHT)
	panel:SetFrameStrata(frame:GetFrameStrata())
	panel:SetFrameLevel((frame:GetFrameLevel() or 1) + 4)
	Skin.Panel(panel)
	panel:Hide()
	frame.dungeonDetail = panel

	local close = Skin.Close(panel)
	close:SetPoint("TOPRIGHT", -6, -4)
	close:SetScript("OnClick", function()
		Viewer:HideDungeonDetail()
		Viewer:UpdateDungeons()
	end)
	panel.close = close

	local title = Skin.Text(panel, "title")
	title:SetPoint("TOPLEFT", 14, -14)
	title:SetPoint("TOPRIGHT", -32, -14)
	title:SetJustifyH("LEFT")
	title:SetWordWrap(true)
	panel.title = title

	local portraitBack = CreateFrame("Frame", nil, panel)
	portraitBack:SetSize(84, 84)
	portraitBack:SetPoint("TOPLEFT", 14, -60)
	Skin.Panel(portraitBack, "inset", true)
	panel.portraitBack = portraitBack

	local model = CreateFrame("PlayerModel", nil, portraitBack)
	model:SetPoint("TOPLEFT", 2, -2)
	model:SetPoint("BOTTOMRIGHT", -2, 2)
	model:SetScript("OnModelLoaded", function(self)
		if panel.portraitKey and panel.portraitKey ~= "icon" then
			panel.portraitSeen = true
			pcall(self.SetPortraitZoom, self, 1)
			self:SetAlpha(1)
			panel.fallback:Hide()
		end
	end)
	panel.model = model

	local fallback = portraitBack:CreateTexture(nil, "ARTWORK")
	fallback:SetPoint("TOPLEFT", 10, -10)
	fallback:SetPoint("BOTTOMRIGHT", -10, 10)
	fallback:SetTexture("Interface\\GossipFrame\\AvailableQuestIcon")
	fallback:Hide()
	panel.fallback = fallback

	local giver = Skin.Text(panel, "body")
	giver:SetPoint("TOPLEFT", portraitBack, "TOPRIGHT", 10, -8)
	giver:SetPoint("RIGHT", panel, "RIGHT", -14, 0)
	giver:SetJustifyH("LEFT")
	giver:SetWordWrap(true)
	panel.giver = giver

	local place = Skin.Text(panel, "caption")
	place:SetPoint("TOPLEFT", giver, "BOTTOMLEFT", 0, -4)
	place:SetPoint("RIGHT", panel, "RIGHT", -14, 0)
	place:SetJustifyH("LEFT")
	place:SetWordWrap(true)
	panel.place = place

	local status = Skin.Text(panel, "caption")
	status:SetPoint("TOPLEFT", place, "BOTTOMLEFT", 0, -6)
	status:SetPoint("RIGHT", panel, "RIGHT", -14, 0)
	status:SetJustifyH("LEFT")
	panel.status = status

	local about = Skin.Text(panel, "body")
	about:SetPoint("TOPLEFT", portraitBack, "BOTTOMLEFT", 0, -14)
	about:SetPoint("RIGHT", panel, "RIGHT", -14, 0)
	about:SetJustifyH("LEFT")
	about:SetWordWrap(true)
	panel.about = about

	local rewardHead = Skin.Text(panel, "body")
	rewardHead:SetPoint("TOPLEFT", about, "BOTTOMLEFT", 0, -16)
	rewardHead:SetText(L["Rewards"])
	panel.rewardHead = rewardHead

	local xp = Skin.Text(panel, "body")
	xp:SetPoint("TOPLEFT", rewardHead, "BOTTOMLEFT", 0, -8)
	xp:SetPoint("RIGHT", panel, "RIGHT", -14, 0)
	xp:SetJustifyH("LEFT")
	panel.xp = xp

	local gold = Skin.Text(panel, "body")
	gold:SetPoint("TOPLEFT", xp, "BOTTOMLEFT", 0, -6)
	gold:SetPoint("RIGHT", panel, "RIGHT", -14, 0)
	gold:SetJustifyH("LEFT")
	panel.gold = gold

	local rep = Skin.Text(panel, "body")
	rep:SetPoint("TOPLEFT", gold, "BOTTOMLEFT", 0, -6)
	rep:SetPoint("RIGHT", panel, "RIGHT", -14, 0)
	rep:SetJustifyH("LEFT")
	rep:SetWordWrap(true)
	panel.rep = rep

	local choice = Skin.Text(panel, "caption")
	choice:SetPoint("TOPLEFT", rep, "BOTTOMLEFT", 0, -10)
	choice:SetText(L["Choose one"])
	Skin.Ink(choice, "muted")
	choice:Hide()
	panel.choice = choice

	local items = {}
	for i = 1, 6 do
		local slot = CreateFrame("Button", nil, panel)
		slot:SetSize(DETAIL_WIDTH - 28, 28)
		slot.icon = Skin.Icon(slot, 26)
		slot.icon:SetPoint("LEFT", 0, 0)
		slot.count = Skin.Text(slot.icon, "caption")
		slot.count:SetPoint("BOTTOMRIGHT", slot.icon, "BOTTOMRIGHT", -1, 1)
		slot.name = Skin.Text(slot, "body")
		slot.name:SetPoint("LEFT", slot.icon, "RIGHT", 8, 0)
		slot.name:SetPoint("RIGHT", slot, "RIGHT", 0, 0)
		slot.name:SetJustifyH("LEFT")
		slot.name:SetWordWrap(false)
		slot:SetScript("OnEnter", function(self)
			if not self.itemName then
				return
			end
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			local linked = false
			if self.link and GameTooltip.SetHyperlink then
				linked = pcall(GameTooltip.SetHyperlink, GameTooltip, self.link)
			end
			if not linked and self.itemId and GameTooltip.SetItemByID then
				linked = pcall(GameTooltip.SetItemByID, GameTooltip, self.itemId)
			end
			if not linked then
				pcall(GameTooltip.SetText, GameTooltip, self.itemName)
			end
			GameTooltip:Show()
		end)
		slot:SetScript("OnLeave", function()
			GameTooltip:Hide()
		end)
		slot:Hide()
		items[i] = slot
	end
	panel.items = items
	placeDungeonDetail(panel, frame)
end

-- The game draws only creatures it knows. For any other the call says nothing,
-- so the icon stands until the model reports itself, and we ask a few more times.
local PORTRAIT_TRIES = { 0.5, 1.5, 4 }

local function askPortrait(panel, npcId, try)
	if panel.portraitKey ~= npcId or panel.portraitSeen then
		return
	end
	pcall(panel.model.SetCreature, panel.model, npcId)
	if not panel.portraitSeen and PORTRAIT_TRIES[try] then
		ns.Events.After(PORTRAIT_TRIES[try], function()
			askPortrait(panel, npcId, try + 1)
		end)
	end
end

local function showPortrait(panel, npcId, icon)
	panel.fallback:SetTexture(icon)
	if panel.portraitKey == (npcId or "icon") then
		return
	end
	panel.portraitKey = npcId or "icon"
	panel.portraitSeen = false
	panel.fallback:Show()
	pcall(panel.model.ClearModel, panel.model)
	panel.model:SetAlpha(0)
	if npcId then
		askPortrait(panel, npcId, 1)
	end
end

local function paintRewardItems(panel, items)
	local slots = panel.items or {}
	local hasChoice = false
	local shown = 0
	for i = 1, #(items or {}) do
		if items[i].choice then
			hasChoice = true
		end
	end
	if hasChoice then
		panel.choice:SetText(L["Choose one"])
		panel.choice:Show()
	elseif items and #items > 0 then
		panel.choice:SetText(L["You receive"])
		panel.choice:Show()
	else
		panel.choice:Hide()
	end
	for i = 1, #(items or {}) do
		local item = items[i]
		shown = shown + 1
		local slot = slots[shown]
		if slot then
			slot.itemName = item.name
			slot.itemId = item.itemId
			slot.link = item.link
			slot.icon:Set(item.texture or "Interface\\Icons\\INV_Misc_QuestionMark")
			if item.count and item.count > 1 then
				slot.count:SetText(tostring(item.count))
			else
				slot.count:SetText("")
			end
			if slot.name then
				pcall(slot.name.SetText, slot.name, item.name or "")
				Skin.Ink(slot.name, "text")
			end
			slot:ClearAllPoints()
			if shown == 1 then
				slot:SetPoint("TOPLEFT", panel.choice, "BOTTOMLEFT", 0, -6)
			else
				slot:SetPoint("TOPLEFT", slots[shown - 1], "BOTTOMLEFT", 0, -4)
			end
			slot:Show()
		end
	end
	for i = shown + 1, #slots do
		slots[i]:Hide()
	end
end

function Viewer:ShowDungeonDetail(quest)
	local frame = self.frame
	local panel = frame and frame.dungeonDetail
	if not panel or not quest or not ns.Dungeons then
		self:HideDungeonDetail()
		return
	end
	self.dungeonQuestId = quest.id
	local note = ns.Dungeons:Note(quest)
	panel.title:SetText(ns.Dungeons:QuestTitle(quest))
	Skin.Ink(panel.title, "text")
	panel.giver:SetText(ns.Dungeons:GiverName(quest))
	Skin.Ink(panel.giver, "text")
	local dungeon = self.dungeonId and ns.Dungeons:ById(self.dungeonId)
	panel.place:SetText(ns.Dungeons:QuestPlace(quest, dungeon) or "")
	Skin.Ink(panel.place, "muted")
	panel.status:SetText(ns.Dungeons:StatusText(quest))
	Skin.Ink(panel.status, "muted")
	-- A long name or place reaches below the portrait; the text starts under both.
	local beside = 18 + Skin.TextHeight(panel.giver, "body") + Skin.TextHeight(panel.place, "caption") + Skin.TextHeight(panel.status, "caption")
	panel.about:SetPoint("TOPLEFT", panel.portraitBack, "BOTTOMLEFT", 0, -14 - math.max(0, beside - 84))
	ns:LoadWords("dungeons")
	local about = ns:Say((note and note.about) or quest.tip or "")
	local gate, first = nil, nil
	if ns.Dungeons:QuestStatus(quest) == "chain" then
		gate, first = ns.Dungeons:Gate(quest)
	end
	panel.about:SetText(gate and about .. " " .. (first == ns.Dungeons:QuestTitle(quest) and L["%s needs an earlier quest of the same name."] or L["Opens after %s."]):format(first) or about)
	Skin.Ink(panel.about, "text")
	Skin.Ink(panel.rewardHead, "text")

	local reward = ns.Quest:Rewards(quest.id)
	if reward then
		if reward.xp and reward.xp > 0 then
			panel.xp:SetText(ns:FormatXP(reward.xp))
		else
			panel.xp:SetText("")
		end
		if reward.money and reward.money > 0 then
			panel.gold:SetText(ns:FormatMoney(reward.money))
		else
			panel.gold:SetText("")
		end
		local repParts = {}
		for i = 1, #(reward.rep or {}) do
			local row = reward.rep[i]
			if row and row[1] and row[2] then
				repParts[#repParts + 1] = L["%s +%d"]:format(ns:Say(row[1]), row[2])
			end
		end
		if #repParts > 0 then
			panel.rep:SetText(table.concat(repParts, "   "))
		else
			panel.rep:SetText("")
		end
		paintRewardItems(panel, reward.items)
		if (not reward.xp or reward.xp <= 0) and (not reward.money or reward.money <= 0) and (not reward.items or #reward.items == 0) and #repParts == 0 then
			panel.xp:SetText(L["No reward listed yet"])
		end
	else
		panel.xp:SetText(L["No reward listed yet"])
		panel.gold:SetText("")
		panel.rep:SetText("")
		paintRewardItems(panel, nil)
	end
	Skin.Ink(panel.xp, "done")
	Skin.Ink(panel.gold, "text")
	Skin.Ink(panel.rep, "muted")
	placeDungeonDetail(panel, frame)
	panel:Show()
	showPortrait(panel, ns.Dungeons:Giver(quest), ns.Dungeons:QuestIcon(quest))
end

function Viewer:CreateDungeonRow(index)
	local row = CreateFrame("Button", nil, self.frame.dungeonsContent)
	row:SetWidth(LIST_WIDTH)
	row:RegisterForClicks("LeftButtonUp")
	Skin.Mark(row, true)
	row.icon = Skin.Icon(row, 22)
	row.icon:SetPoint("LEFT", 8, 0)
	row.chain = Skin.Text(row, "caption")
	row.chain:SetPoint("LEFT", row.icon, "RIGHT", 3, 0)
	row.chain:SetText("|TInterface\\Icons\\INV_Jewelry_Necklace_01:16:16|t")
	row.chain:Hide()
	row.range = Skin.Text(row, "caption")
	row.range:SetPoint("TOPRIGHT", -8, -6)
	row.range:SetWidth(52)
	row.range:SetJustifyH("RIGHT")
	row.title = Skin.Text(row, "body")
	row.title:SetJustifyH("LEFT")
	row.title:SetWordWrap(false)
	row.sub = Skin.Text(row, "caption")
	row.sub:SetPoint("TOPLEFT", row.title, "BOTTOMLEFT", 0, -2)
	row.sub:SetJustifyH("LEFT")
	row.sub:SetWordWrap(true)
	row:SetScript("OnClick", function(self)
		if self.quest then
			Viewer.dungeonQuestId = self.quest.id
			Viewer:ShowDungeonDetail(self.quest)
			Viewer:UpdateDungeons()
		elseif self.dungeonId then
			if Viewer.frame and Viewer.frame.dungeonsScroll then
				Viewer.dungeonListScroll = Viewer.frame.dungeonsScroll:GetVerticalScroll()
			end
			Viewer:PickDungeon(self.dungeonId)
			Viewer:UpdateDungeons()
		end
	end)
	self.dungeonRows[index] = row
	self.frame.dungeonRows = self.dungeonRows
	return row
end

local function paintDungeonRow(row, r, g, b)
	row.range:SetTextColor(r, g, b)
	row.title:SetTextColor(r, g, b)
	Skin.Ink(row.sub, "muted")
end

-- Two lines of text decide the height of a dungeon or quest row.
local function placeDungeonRow(row, left, y)
	row.title:ClearAllPoints()
	row.title:SetPoint("TOPLEFT", left, -6)
	row.title:SetWidth(LIST_WIDTH - left - 66)
	row.sub:SetWidth(LIST_WIDTH - left - 8)
	local height = 14 + Skin.Line("body") + Skin.TextHeight(row.sub, "caption")
	row:SetHeight(height)
	row:ClearAllPoints()
	row:SetPoint("TOPLEFT", 0, -y)
	row:Show()
	return y + height
end

function Viewer:UpdateDungeons()
	local frame = self.frame
	if not frame or not frame.dungeonsContent or not ns.Dungeons then
		return
	end
	ns.Quest:Scan()
	self.dungeonRows = self.dungeonRows or {}
	local keepScroll = frame.dungeonsScroll:GetVerticalScroll()
	local y = 0
	local shown = 0
	local dungeon = self.dungeonId and ns.Dungeons:ById(self.dungeonId)
	local selected
	-- The list has no buttons below it, so it may use the whole page.
	frame.dungeonsBack:SetPoint("BOTTOMRIGHT", -INNER, dungeon and 48 or 14)
	if dungeon then
		frame.dungeonBack:Show()
		frame.dungeonStart:SetText(ns.Dungeons:LeftOutside(dungeon) and L["Get the quests"] or L["Go to the entrance"])
		frame.dungeonStart:Show()
		local quests = ns.Dungeons:VisibleQuests(dungeon)
		if self.dungeonFirst then
			self.dungeonFirst = nil
			self.dungeonQuestId = quests[1] and quests[1].id
		end
		for i = 1, #quests do
			local quest = quests[i]
			shown = shown + 1
			local row = self.dungeonRows[shown] or self:CreateDungeonRow(shown)
			local status = ns.Dungeons:QuestStatus(quest)
			local chained = (quest.chain and #quest.chain > 0) or quest.linked
			row.dungeonId = nil
			row.quest = quest
			row:SetMark(self.dungeonQuestId == quest.id)
			row.icon:Set(ns.Dungeons:QuestIcon(quest))
			row.icon:Show()
			row.range:SetText(quest.minLevel and tostring(quest.minLevel) or "")
			row.title:SetText(ns.Dungeons:QuestTitle(quest))
			row.sub:SetText(ns.Dungeons:GiverLine(quest, dungeon) .. "  ·  " .. ns.Dungeons:StatusText(quest))
			if status == "done" then
				paintDungeonRow(row, unpack(Skin.colors.past, 1, 3))
			elseif status == "chain" then
				paintDungeonRow(row, unpack(Skin.colors.warn, 1, 3))
			elseif status == "log" then
				paintDungeonRow(row, unpack(Skin.colors.done, 1, 3))
			else
				local text = Skin.colors.text
				paintDungeonRow(row, text[1], text[2], text[3])
			end
			if chained then
				row.chain:SetText("|TInterface\\Icons\\INV_Jewelry_Necklace_01:16:16|t")
				row.chain:Show()
			else
				row.chain:Hide()
			end
			y = placeDungeonRow(row, chained and 54 or 36, y)
			if row.current then
				selected = quest
			end
		end
		if #quests == 0 then
			shown = shown + 1
			local row = self.dungeonRows[shown] or self:CreateDungeonRow(shown)
			row.dungeonId = nil
			row.quest = nil
			row:SetMark(false)
			row.icon:Hide()
			row.chain:SetText("")
			row.chain:Hide()
			row.range:SetText("")
			row.title:SetText(L["No dungeon quests for this character."])
			row.sub:SetText("")
			y = placeDungeonRow(row, 36, 0)
		end
		if selected then
			self:ShowDungeonDetail(selected)
		elseif self.dungeonQuestId then
			self:HideDungeonDetail()
		end
	else
		self:HideDungeonDetail()
		frame.dungeonBack:Hide()
		frame.dungeonStart:Hide()
		local list = ns.Dungeons:VisibleList()
		for i = 1, #list do
			local entry = list[i]
			shown = shown + 1
			local row = self.dungeonRows[shown] or self:CreateDungeonRow(shown)
			local fake = { minLevel = entry.minLevel, maxLevel = entry.maxLevel }
			local _, r, g, b = ns:GuideLevelColor(fake)
			row.dungeonId = entry.id
			row.quest = nil
			row:SetMark(false)
			row.icon:Set(ns.Dungeons:DungeonIcon(entry))
			row.icon:Show()
			row.chain:SetText("")
			row.chain:Hide()
			row.range:SetText(("%d-%d"):format(entry.minLevel or 1, entry.maxLevel or 60))
			row.title:SetText(entry.name)
			local place = entry.place or ""
			if entry.side then
				place = place .. "  ·  " .. (_G["FACTION_" .. entry.side:upper()] or entry.side)
			end
			row.sub:SetText(place)
			paintDungeonRow(row, r, g, b)
			local role = ns:GuideLevelRole(fake)
			Skin.Ink(row.title, role == "accent" and "text" or role == "past" and "past" or "muted")
			y = placeDungeonRow(row, 36, y)
		end
	end
	for i = shown + 1, #self.dungeonRows do
		self.dungeonRows[i]:Hide()
	end
	frame.dungeonsContent:SetHeight(math.max(y, 1))
	if frame.dungeonsScroll then
		if frame.dungeonsScroll.UpdateScrollChildRect then
			frame.dungeonsScroll:UpdateScrollChildRect()
		end
		local maxScroll = frame.dungeonsScroll:MaxScroll()
		local want = keepScroll
		if dungeon and self.dungeonResetScroll then
			want = 0
			self.dungeonQuestScroll = 0
			self.dungeonResetScroll = nil
		elseif dungeon then
			if keepScroll == 0 and (self.dungeonQuestScroll or 0) > 0 then
				want = self.dungeonQuestScroll
			end
		elseif self.dungeonRestoreListScroll then
			want = self.dungeonListScroll or 0
			self.dungeonRestoreListScroll = nil
		elseif keepScroll == 0 and (self.dungeonListScroll or 0) > 0 then
			want = self.dungeonListScroll
		end
		if want < 0 then
			want = 0
		elseif want > maxScroll then
			want = maxScroll
		end
		frame.dungeonsScroll:SetVerticalScroll(want)
		if dungeon then
			self.dungeonQuestScroll = want
		else
			self.dungeonListScroll = want
		end
	end
end


function Viewer:CreateProfCard(index)
	local card = CreateFrame("Button", nil, self.frame.profContent)
	card:SetWidth(LIST_WIDTH)
	card:RegisterForClicks("LeftButtonUp")
	card.rest = "inset"
	Skin.Mark(card)
	card.icon = Skin.Icon(card, 28)
	card.icon:SetPoint("LEFT", 12, 8)
	card.name = Skin.Text(card, "body")
	card.name:SetPoint("TOPLEFT", 48, -10)
	card.name:SetJustifyH("LEFT")
	card.rank = Skin.Text(card, "caption")
	card.rank:SetPoint("TOPRIGHT", -78, -12)
	card.rank:SetJustifyH("RIGHT")
	card.bar = Skin.Bar(card)
	card.sub = Skin.Text(card, "caption")
	card.sub:SetJustifyH("LEFT")
	card.train = Skin.TextButton(card, L["Train"])
	card.train:SetPoint("RIGHT", -8, 0)
	card.train:SetText(L["Train"])
	card.train:SetScript("OnClick", function(self)
		local parent = self:GetParent()
		if parent and parent.skillName then
			ns:GuideToProfessionTrainer(parent.skillName)
		end
	end)
	local function maps()
		if card.skillName and ns.Professions:GatherGuide(card.skillName) then
			Viewer.profSkill = card.skillName
			Viewer:UpdateProfessions()
		end
	end
	card.maps = Skin.TextButton(card, L["Maps"])
	card.maps:SetPoint("RIGHT", card.train, "LEFT", -6, 0)
	card.maps:SetScript("OnClick", maps)
	card:SetScript("OnClick", maps)
	self.profCards[index] = card
	self.frame.profCards = self.profCards
	return card
end

function Viewer:CreateGatherRow(index)
	local row = CreateFrame("Frame", nil, self.frame.profContent)
	row:SetWidth(LIST_WIDTH)
	Skin.Mark(row)
	row.range = Skin.Text(row, "caption")
	row.range:SetPoint("TOPLEFT", 10, -8)
	row.range:SetWidth(78)
	row.range:SetJustifyH("LEFT")
	row.maps = Skin.Text(row, "body")
	row.maps:SetPoint("TOPLEFT", 92, -8)
	row.maps:SetWidth(LIST_WIDTH - 102)
	row.maps:SetJustifyH("LEFT")
	row.note = Skin.Text(row, "caption")
	row.note:SetPoint("TOPLEFT", row.maps, "BOTTOMLEFT", 0, -4)
	row.note:SetWidth(LIST_WIDTH - 102)
	row.note:SetJustifyH("LEFT")
	self.gatherRows[index] = row
	self.frame.gatherRows = self.gatherRows
	return row
end

function Viewer:CreateRecipeRow(index)
	local row = CreateFrame("Frame", nil, self.frame.profContent)
	row:SetWidth(LIST_WIDTH)
	Skin.Mark(row)
	row.icon = Skin.Icon(row, 22)
	row.icon:SetPoint("LEFT", 12, 0)
	row.go = Skin.TextButton(row, L["Take me there"])
	row.go:SetPoint("RIGHT", -8, 0)
	row.go:SetText(L["Take me there"])
	row.go:SetScript("OnClick", function()
		if row.seller then
			ns.Recipes:Go(row.seller)
		end
	end)
	local width = LIST_WIDTH - 48 - row.go:GetWidth() - 18
	row.name = Skin.Text(row, "body")
	row.name:SetPoint("TOPLEFT", 48, -8)
	row.name:SetWidth(width)
	row.name:SetJustifyH("LEFT")
	row.sub = Skin.Text(row, "caption")
	row.sub:SetPoint("TOPLEFT", row.name, "BOTTOMLEFT", 0, -3)
	row.sub:SetWidth(width)
	row.sub:SetJustifyH("LEFT")
	self.recipeRows[index] = row
	return row
end

-- What somebody on this map sells for these professions. Returns where the next part begins.
function Viewer:UpdateRecipes(y)
	local frame = self.frame
	frame.recipeRows = frame.recipeRows or {}
	self.recipeRows = frame.recipeRows
	local matters = ns.Recipes:Matters()
	if not frame.recipeTitle then
		frame.recipeTitle = Skin.Text(frame.profContent, "body")
		frame.recipeTitle:SetJustifyH("LEFT")
		frame.recipeTitle:SetText(L["Recipes for sale on this map"])
		frame.recipeNone = Skin.Text(frame.profContent, "caption")
		frame.recipeNone:SetWidth(LIST_WIDTH - 16)
		frame.recipeNone:SetJustifyH("LEFT")
		frame.recipeNone:SetText(L["Nobody here sells a recipe you need right now."])
	end
	frame.recipeTitle:SetShown(matters)
	local shown = 0
	if matters then
		frame.recipeTitle:ClearAllPoints()
		frame.recipeTitle:SetPoint("TOPLEFT", 8, -y - 6)
		Skin.Ink(frame.recipeTitle, "text")
		y = y + Skin.Line("body") + 12
		local offers = ns.Recipes:Here()
		for i = 1, #offers do
			for n = 1, #offers[i] do
				local recipe = offers[i][n]
				shown = shown + 1
				local row = self.recipeRows[shown] or self:CreateRecipeRow(shown)
				row.seller = offers[i].seller
				row.icon:Set(ns.Professions:Icon(recipe.skill))
				row.name:SetText(recipe.name)
				Skin.Ink(row.name, recipe.open and "text" or "muted")
				local sub = recipe.open and L["%s, %s"]:format(row.seller.name, L[recipe.skill]) or L["%s, opens at %s %d"]:format(row.seller.name, L[recipe.skill], recipe.rank)
				row.sub:SetText(recipe.few and sub .. L[", may be sold out"] or sub)
				Skin.Ink(row.sub, "muted")
				row:ClearAllPoints()
				row:SetPoint("TOPLEFT", 0, -y)
				local height = 19 + Skin.TextHeight(row.name, "body") + Skin.TextHeight(row.sub, "caption")
				row:SetHeight(height)
				row:SetMark(false)
				row:Show()
				y = y + height
			end
		end
	end
	for i = shown + 1, #self.recipeRows do
		self.recipeRows[i]:Hide()
	end
	frame.recipeNone:SetShown(matters and shown == 0)
	if matters and shown == 0 then
		frame.recipeNone:ClearAllPoints()
		frame.recipeNone:SetPoint("TOPLEFT", 8, -y)
		Skin.Ink(frame.recipeNone, "muted")
		y = y + Skin.TextHeight(frame.recipeNone, "caption") + 6
	end
	return y
end

function Viewer:UpdateProfessions()
	local frame = self.frame
	if not frame or not frame.profContent or not ns.Professions then
		return
	end
	ns.Professions:Scan()
	local list = ns.Professions:SortedList()
	local y = 0
	local selected = self.profSkill
	if selected and not ns.Professions:GatherGuide(selected) then
		selected = nil
	end
	if not selected then
		for i = 1, #list do
			if list[i].gathering then
				selected = list[i].name
				break
			end
		end
	end
	self.profSkill = selected

	local empty = frame.profEmpty
	if not empty then
		empty = Skin.Text(frame.profContent, "body")
		empty:SetWidth(LIST_WIDTH - 16)
		empty:SetJustifyH("LEFT")
		frame.profEmpty = empty
	end
	empty:ClearAllPoints()
	empty:SetPoint("TOPLEFT", 8, -4)

	if #list == 0 then
		empty:SetText(L["No profession learned yet. Train Herbalism, Mining, or Skinning to start gathering while you level."])
		Skin.Ink(empty, "muted")
		empty:Show()
		y = Skin.TextHeight(empty, "body") + 12
	else
		empty:Hide()
	end

	local lastGroup = nil
	for i = 1, #list do
		local skill = list[i]
		local group = skill.gathering and L["Gathering"] or (skill.primary and L["Crafting"] or L["Secondary"])
		if group ~= lastGroup then
			local head = frame.profHeads and frame.profHeads[group]
			if not frame.profHeads then
				frame.profHeads = {}
			end
			if not head then
				head = Skin.Text(frame.profContent, "caption")
				head:SetJustifyH("LEFT")
				frame.profHeads[group] = head
			end
			head:ClearAllPoints()
			head:SetPoint("TOPLEFT", 8, -y - 4)
			head:SetText(group)
			Skin.Ink(head, "muted")
			head:Show()
			y = y + Skin.Line("caption") + 6
			lastGroup = group
		end
		local card = self.profCards[i] or self:CreateProfCard(i)
		card.skillName = skill.name
		card.icon:Set(ns.Professions:Icon(skill.name))
		card.name:SetText(L[skill.name])
		Skin.Ink(card.name, "text")
		card.rank:SetText(("%d / %d"):format(skill.rank or 0, skill.maxRank or 0))
		Skin.Ink(card.rank, "muted")
		local cap = math.max(skill.maxRank or 1, 1)
		local trainer = ns.Trainers and ns.Trainers:FindNearest("profession", skill.name)
		local rankNeed = ns.Professions:RankNeed(skill)
		local sub = ns.Professions:RankTitle(skill)
		if rankNeed then
			sub = ns.Professions:ReadyText(skill)
		elseif trainer then
			sub = trainer.name .. "  ·  " .. trainer.town
		end
		card.sub:SetText(sub)
		Skin.Ink(card.sub, "muted")
		card:ClearAllPoints()
		card:SetPoint("TOPLEFT", 0, -y)
		card:Show()
		local gathers = ns.Professions:GatherGuide(skill.name) and selected ~= skill.name
		card.maps:SetShown(gathers and true or false)
		local reserve = card.train:GetWidth() + 18 + (gathers and card.maps:GetWidth() + 6 or 0)
		card.rank:SetPoint("TOPRIGHT", -reserve, -11)
		local line = 14 + Skin.Line("body")
		card.bar:SetPoint("TOPLEFT", 48, -line)
		card.bar:Set(LIST_WIDTH - 48 - reserve, (skill.rank or 0) / cap)
		card.sub:SetPoint("TOPLEFT", 48, -line - 12)
		card.sub:SetWidth(LIST_WIDTH - 48 - reserve)
		local cardHeight = line + 22 + Skin.TextHeight(card.sub, "caption")
		card:SetHeight(cardHeight)
		card:SetMark(selected == skill.name)
		y = y + cardHeight + 6
	end
	for i = #list + 1, #self.profCards do
		self.profCards[i]:Hide()
	end
	if frame.profHeads then
		local used = {}
		for i = 1, #list do
			local skill = list[i]
			used[skill.gathering and L["Gathering"] or (skill.primary and L["Crafting"] or L["Secondary"])] = true
		end
		for group, head in pairs(frame.profHeads) do
			if not used[group] then
				head:Hide()
			end
		end
	end

	if ns.Professions:PrimaryCount() < 2 and #list > 0 then
		local hint = frame.profSlotHint
		if not hint then
			hint = Skin.Text(frame.profContent, "caption")
			hint:SetWidth(LIST_WIDTH - 16)
			hint:SetJustifyH("LEFT")
			frame.profSlotHint = hint
		end
		hint:ClearAllPoints()
		hint:SetPoint("TOPLEFT", 8, -y)
		hint:SetText(L["A second primary profession still fits."])
		Skin.Ink(hint, "muted")
		hint:Show()
		y = y + Skin.TextHeight(hint, "caption") + 6
	elseif frame.profSlotHint then
		frame.profSlotHint:Hide()
	end

	y = self:UpdateRecipes(y)

	local guide = selected and ns.Professions:GatherGuide(selected)
	local skillRank = 0
	for i = 1, #list do
		if list[i].name == selected then
			skillRank = list[i].rank or 0
			break
		end
	end
	if guide then
		local title = frame.profGuideTitle
		if not title then
			title = Skin.Text(frame.profContent, "body")
			title:SetJustifyH("LEFT")
			frame.profGuideTitle = title
		end
		title:ClearAllPoints()
		title:SetPoint("TOPLEFT", 8, -y - 6)
		title:SetText(L["Maps for %s"]:format(L[selected]))
		Skin.Ink(title, "text")
		title:Show()
		y = y + Skin.Line("body") + 12
		local current = ns.Professions:CurrentBand(selected, skillRank)
		for i = 1, #guide do
			local band = guide[i]
			local row = self.gatherRows[i] or self:CreateGatherRow(i)
			row.range:SetText(L["%d-%d"]:format(band.min, band.max))
			row.maps:SetText(ns:SayList(ns.Professions:BandMaps(band)))
			row.note:SetText(ns:SayList(band.nodes) .. "  ·  " .. ns:Say(band.note))
			Skin.Ink(row.maps, "text")
			Skin.Ink(row.note, "muted")
			row:SetMark(current == band)
			if current == band then
				Skin.Ink(row.range, "text")
				row.range:SetText(L["Now"] .. "  " .. L["%d-%d"]:format(band.min, band.max))
			else
				Skin.Ink(row.range, "muted")
			end
			row:ClearAllPoints()
			row:SetPoint("TOPLEFT", 0, -y)
			row:Show()
			local rowHeight = 20 + Skin.TextHeight(row.maps, "body") + Skin.TextHeight(row.note, "caption")
			row:SetHeight(rowHeight)
			y = y + rowHeight
		end
		for i = #guide + 1, #self.gatherRows do
			self.gatherRows[i]:Hide()
		end
	else
		if frame.profGuideTitle then
			frame.profGuideTitle:Hide()
		end
		for i = 1, #self.gatherRows do
			self.gatherRows[i]:Hide()
		end
		if selected then
			local craft = frame.profCraftHint
			if not craft then
				craft = Skin.Text(frame.profContent, "caption")
				craft:SetWidth(LIST_WIDTH - 16)
				craft:SetJustifyH("LEFT")
				frame.profCraftHint = craft
			end
			craft:ClearAllPoints()
			craft:SetPoint("TOPLEFT", 8, -y)
			craft:SetText(L["Crafting follows trainers and recipes. Keep the skill close to your level."])
			Skin.Ink(craft, "muted")
			craft:Show()
			y = y + 24
		elseif frame.profCraftHint then
			frame.profCraftHint:Hide()
		end
	end
	if guide and frame.profCraftHint then
		frame.profCraftHint:Hide()
	end
	frame.profContent:SetHeight(math.max(y + 16, 1))
end

local SERVICE_ICONS = {
	class = "INV_Misc_Book_09", repair = "INV_Hammer_20", poison = "INV_Misc_Powder_Purple", ammo = "INV_Ammo_Arrow_02",
	reagent = "INV_Misc_Dust_02", food = "INV_Misc_Food_15", inn = "INV_Misc_Rune_01", corpse = "INV_Misc_Bone_HumanSkull_01",
	spirit = "Spell_Holy_Resurrection", weapon = "INV_Sword_04", ride = "Ability_Mount_RidingHorse",
}

local function serviceIcon(kind)
	if kind == "class" then
		local classFile = ns.Compat.PlayerClass()
		local coords = classFile and CLASS_ICON_TCOORDS and CLASS_ICON_TCOORDS[classFile:upper()]
		if coords then
			return "Interface\\GLUES\\CHARACTERCREATE\\UI-CHARACTERCREATE-CLASSES", coords
		end
	end
	return "Interface\\Icons\\" .. (SERVICE_ICONS[kind] or "Trade_Herbalism")
end

function Viewer:CreateTrainCard(index)
	local card = CreateFrame("Button", nil, self.frame.trainContent)
	card:SetWidth(LIST_WIDTH)
	Skin.Mark(card)
	card.icon = Skin.Icon(card, 24)
	card.icon:SetPoint("LEFT", 10, 0)
	card.title = Skin.Text(card, "body")
	card.title:SetPoint("TOPLEFT", 44, -6)
	card.title:SetJustifyH("LEFT")
	card.title:SetWordWrap(false)
	card.sub = Skin.Text(card, "caption")
	card.sub:SetPoint("TOPLEFT", card.title, "BOTTOMLEFT", 0, -2)
	card.sub:SetJustifyH("LEFT")
	card.go = Skin.TextButton(card, L["Go"])
	card.go:SetPoint("RIGHT", -8, 0)
	card.go:SetScript("OnClick", function()
		local service = card.service
		if service.going then
			ns:ClearTrainerNav()
			ns:ResumeFollow()
		elseif service.supply then
			ns:GuideToService(service.kind)
		else
			ns:RunAction(service.kind, service.target)
		end
		Viewer:UpdateTrainers()
	end)
	card:SetScript("OnClick", function()
		if card.service.skills and ns.SkillsWindow then
			ns.SkillsWindow:ShowNow()
		end
	end)
	self.trainCards[index] = card
	self.frame.trainCards = self.trainCards
	return card
end

-- Everything a town offers. "need" moves a service to the top, "note" says why.
function Viewer:Services()
	local list, Compat, Trainers = {}, ns.Compat, ns.Trainers
	local function add(service)
		if service.kind ~= "corpse" and service.kind ~= "spirit" then
			service.at, service.yards = Trainers:FindNearest(service.kind)
		end
		service.going = ns.nav ~= nil and ns.nav.kind == service.kind
		list[#list + 1] = service
	end

	if Compat.IsGhost() and not ns:OneLife() then
		add({ kind = "corpse", title = L["Your corpse"], need = true, note = Compat.CorpsePoint() and L["Run back as a ghost and reclaim it."] or L["Your corpse is not on this map yet."] })
	end
	local worn = Compat.LowestDurabilityPct()
	add({ kind = "repair", title = L["Repair"], need = worn and worn < 35, note = worn and worn < 100 and L["Lowest gear %d%%"]:format(math.floor(worn + 0.5)) })
	local free = Compat.FreeBagSlots()
	if free and free <= 2 then
		add({ kind = "vendor", title = L["Sell"], need = true, note = L["%d free bag slots"]:format(free) })
	end
	local pending = ns.Skills:Count()
	local note
	if pending > 0 then
		local cost, exact = ns.Skills:TotalCost()
		note = pending == 1 and L["1 skill ready"] or L["%d skills ready"]:format(pending)
		if cost > 0 then
			note = note .. ", " .. (exact and L["Cost: %s"] or L["About %s"]):format(ns:FormatMoney(cost))
		end
	end
	add({ kind = "class", title = L["Class trainer"], need = pending > 0, note = note, skills = pending > 0 })
	local ride = ns.Riding:Listed()
	if ride then
		local open = ns:PlayerLevel() >= ride.level
		local note = (open and L["Costs %s"] or L["At level %d for %s"]):format(unpack(open and { ns:FormatMoney(ride.cost) } or { ride.level, ns:FormatMoney(ride.cost) }))
		if ride.short > 0 then
			note = note .. ", " .. L["%s missing"]:format(ns:FormatMoney(ride.short))
		end
		list[#list + 1] = {
			kind = "ride", title = ride.fast and L["Faster riding"] or L["Riding"], need = open and ride.short == 0, note = note, at = ride.teacher, target = ride.teacher,
			yards = Trainers:Distance(ride.teacher), going = ns.nav ~= nil and ns.nav.kind == "ride",
		}
	end
	local missing, count = ns.Weapons:Missing()
	if missing and count == 0 then
		list[#list + 1] = { kind = "weapon", title = L["Weapon master"], note = L["You know every weapon you can use."] }
	end
	for _, offer in ipairs(ns.Weapons:Masters()) do
		local master = offer.master
		list[#list + 1] = {
			kind = "weapon", weapon = true, target = master, at = master, yards = offer.yards, title = offer.lesson,
			note = L["About %s"]:format(ns:FormatMoney(offer.cost)),
			going = ns.nav ~= nil and ns.nav.kind == "weapon" and ns.nav.name == master.name,
		}
	end
	local supply, item, title = Trainers:ClassSupply()
	if supply then
		add({ kind = supply, supply = true, title = title or "", note = item })
	end
	add({ kind = "food", supply = true, title = L["Food and drink"] })
	local best, homes = ns.Homes:Best()
	if best then
		list[#list + 1] = {
			kind = "inn", title = L["Best home for this route"], at = best, target = best, yards = Trainers:Distance(best),
			note = L["Saves about %d min"]:format(ns.Homes:Gain(best, homes)), going = ns.nav ~= nil and ns.nav.kind == "inn" and ns.nav.name == best.name,
		}
	end
	add({ kind = "inn", supply = true, title = L["Inn and hearth"], note = Compat.HearthTown() and L["Home: %s"]:format(Compat.HearthTown()) })
	local nearest = list[#list]
	if best and nearest.at == best then
		list[#list] = nil
	else
		nearest.going = nearest.going and nearest.at ~= nil and ns.nav.name == nearest.at.name
	end
	if not ns:OneLife() then
		add({ kind = "spirit", title = L["Spirit healer"], at = Trainers:FindNearestSpirit() })
	end
	return list
end

function Viewer:UpdateTrainers()
	local frame = self.frame
	if not frame or not frame.trainContent then
		return
	end
	ns.Professions:Scan()
	local services = self:Services()
	local matched = false
	for i = 1, #services do
		matched = matched or services[i].going
	end
	if ns.nav and ns.nav.name and not matched then
		table.insert(services, 1, { kind = "vendor", title = L["Going to %s."]:format(ns.nav.name), note = ns.nav.town, going = true, need = true })
	end
	local y, shown = 0, 0
	frame.trainHeads = frame.trainHeads or {}
	local function section(index, text, wanted)
		local head = frame.trainHeads[index]
		if not head then
			head = Skin.Text(frame.trainContent, "caption")
			frame.trainHeads[index] = head
		end
		local any = false
		for i = 1, #services do
			local service = services[i]
			if (service.weapon and "weapon" or (service.need and true or false)) == wanted then
				if not any then
					any = true
					head:ClearAllPoints()
					head:SetPoint("TOPLEFT", 10, -y - 8)
					head:SetText(text)
					Skin.Ink(head, wanted == true and "warn" or "muted")
					y = y + Skin.Line("caption") + 14
				end
				shown = shown + 1
				local card = self.trainCards[shown] or self:CreateTrainCard(shown)
				card.service = service
				card.icon:Set(serviceIcon(service.kind))
				card.go:SetText(service.going and L["Stop"] or L["Go"])
				card.go:SetShown(service.going or service.at ~= nil or service.kind == "corpse")
				local width = LIST_WIDTH - 44 - (card.go:IsShown() and card.go:GetWidth() + 18 or 10)
				card.title:SetWidth(width)
				card.title:SetText(service.title)
				Skin.Ink(card.title, "text")
				local parts = {}
				if service.note then
					parts[#parts + 1] = service.note
				end
				if service.at then
					parts[#parts + 1] = service.at.name
					parts[#parts + 1] = service.at.town
					if service.yards and service.yards < 2000 then
						parts[#parts + 1] = L["%d yd"]:format(service.yards)
					end
				elseif not service.note then
					parts[1] = L["None listed near here"]
				end
				card.sub:SetWidth(width)
				card.sub:SetText(table.concat(parts, "  ·  "))
				Skin.Ink(card.sub, "muted")
				card:SetMark(service.going)
				local height = math.max(44, 14 + Skin.Line("body") + Skin.TextHeight(card.sub, "caption"))
				card:SetHeight(height)
				card:ClearAllPoints()
				card:SetPoint("TOPLEFT", 0, -y)
				card:Show()
				y = y + height
			end
		end
		head:SetShown(any)
	end
	section(1, L["You need"], true)
	section(3, L["Weapons you can still learn"], "weapon")
	section(2, L["Nearby"], false)
	for i = shown + 1, #self.trainCards do
		self.trainCards[i]:Hide()
	end
	frame.trainContent:SetHeight(math.max(y + 12, 1))
end

-- One need, one button. The rest wait their turn.
function Viewer:LayoutAdvice(need)
	local frame = self.frame
	if not need then
		frame.advice:SetText("")
		frame.advice:Hide()
		frame.adviceBack:Hide()
		frame.adviceHide:Hide()
		if frame.takeMe then
			frame.takeMe:Hide()
		end
		frame.listBack:ClearAllPoints()
		frame.listBack:SetPoint("TOPLEFT", INNER, LIST_TOP)
		frame.listBack:SetPoint("BOTTOMRIGHT", -INNER, LIST_BOTTOM)
		return
	end

	frame.takeMe:SetShown(need.action ~= nil)
	frame.takeMe.action, frame.takeMe.target = need.action, need.target
	frame.takeMe:SetText(need.button or L["Take me there"])
	local hides = ns.Reminders:CanHide(need)
	frame.adviceHide:SetShown(hides)
	frame.adviceHide.need = need
	frame.takeMe:ClearAllPoints()
	frame.takeMe:SetPoint("RIGHT", hides and -34 or -6, 0)
	frame.adviceIcon:SetShown(need.icon ~= nil)
	frame.adviceIcon:Set(need.icon)
	frame.advice:SetWidth(PROGRESS_WIDTH - 38 - (need.action and frame.takeMe:GetWidth() + 14 or 8) - (hides and 28 or 0))
	frame.advice:SetText(need.text)
	frame.advice:Show()
	frame.adviceBack:Show()
	local height = math.max(36, Skin.TextHeight(frame.advice, "body") + 14)
	frame.adviceBack:SetHeight(height)
	frame.listBack:ClearAllPoints()
	frame.listBack:SetPoint("TOPLEFT", INNER, LIST_TOP - height - 8)
	frame.listBack:SetPoint("BOTTOMRIGHT", -INNER, LIST_BOTTOM)
end

function Viewer:CreateLeftRow(index)
	local row = CreateFrame("Button", nil, self.frame.content)
	row:SetWidth(LIST_WIDTH)
	row.bg = Skin.Fill(row, Skin.colors.hover)
	row.bg:Hide()
	row.text = Skin.Text(row, "body")
	row.text:SetPoint("TOPLEFT", 26, -4)
	row.text:SetJustifyH("LEFT")
	row.text:SetWordWrap(true)
	Skin.Ink(row.text, "soft")
	row.reason = Skin.Text(row, "caption")
	row.reason:SetPoint("TOPLEFT", row.text, "BOTTOMLEFT", 0, -1)
	row.reason:SetJustifyH("LEFT")
	Skin.Ink(row.reason, "muted")
	row.back = Skin.TextButton(row, L["Bring it back"])
	row.back:SetPoint("RIGHT", -6, 0)
	row.back:SetScript("OnClick", function()
		ns:BringBack(row.item)
	end)
	row:SetScript("OnEnter", function()
		row.bg:Show()
	end)
	row:SetScript("OnLeave", function()
		row.bg:Hide()
	end)
	self.leftRows[index] = row
	return row
end

-- One quiet line above the route. It unfolds into what was left out, each with its reason.
function Viewer:LayoutLeftOut(items)
	local content = self.frame.content
	local head = self.leftHead
	if not head then
		self.leftRows = {}
		head = CreateFrame("Button", nil, content)
		head:SetPoint("TOPLEFT")
		head:SetWidth(LIST_WIDTH)
		head.text = Skin.Text(head, "body")
		head.text:SetPoint("LEFT", 10, 0)
		head:SetScript("OnEnter", function()
			Skin.Ink(head.text, "text")
		end)
		head:SetScript("OnLeave", function()
			Skin.Ink(head.text, "muted")
		end)
		head:SetScript("OnClick", function()
			Viewer.leftOpen = not Viewer.leftOpen
			Viewer.fingerprint = nil
			Viewer:Update()
			Viewer.frame.scroll:ScrollTo(0)
		end)
		Skin.Ink(head.text, "muted")
		self.leftHead = head
	end
	head:SetShown(#items > 0)
	local y = 0
	if #items > 0 then
		head.text:SetText((self.leftOpen and "-  " or "+  ") .. L["%d left out"]:format(#items))
		y = Skin.Line("body") + 10
		head:SetHeight(y)
	end
	local shown = self.leftOpen and #items or 0
	for i = 1, shown do
		local item = items[i]
		local row = self.leftRows[i] or self:CreateLeftRow(i)
		row.item = item
		row.back:SetShown(item.canReturn)
		local width = LIST_WIDTH - 40 - (item.canReturn and row.back:GetWidth() + 8 or 0)
		row.text:SetWidth(width)
		row.reason:SetWidth(width)
		row.text:SetText(ns:DescribeStep(item.step).text or ns:GetStepTitle(item.step))
		row.reason:SetText(item.text)
		row:ClearAllPoints()
		row:SetPoint("TOPLEFT", content, "TOPLEFT", 0, -y)
		local height = math.max(30, Skin.TextHeight(row.text, "body") + Skin.TextHeight(row.reason, "caption") + 10)
		row:SetHeight(height)
		row:Show()
		y = y + height
	end
	for i = shown + 1, #self.leftRows do
		self.leftRows[i]:Hide()
	end
	return shown > 0 and y + 8 or y
end

-- The same kind of line for quests that no route ahead will finish.
-- The quests no route needs, opened at the top of the list.
function Viewer:ShowCarried()
	self.carriedOpen = true
	self.fingerprint = nil
	self:Update()
	self.frame.scroll:ScrollTo(0)
end

function Viewer:LayoutCarried(items, y)
	local head = self.carriedHead
	if not head then
		head = CreateFrame("Button", nil, self.frame.content)
		head:SetWidth(LIST_WIDTH)
		head.text = Skin.Text(head, "body")
		head.text:SetPoint("LEFT", 10, 0)
		head.list = Skin.Text(self.frame.content, "body")
		head.list:SetWidth(LIST_WIDTH - 48)
		head.list:SetJustifyH("LEFT")
		head.list:SetWordWrap(true)
		head:SetScript("OnEnter", function()
			Skin.Ink(head.text, "text")
		end)
		head:SetScript("OnLeave", function()
			Skin.Ink(head.text, "muted")
		end)
		head:SetScript("OnClick", function()
			Viewer.carriedOpen = not Viewer.carriedOpen
			Viewer.fingerprint = nil
			Viewer:Update()
			Viewer.frame.scroll:ScrollTo(0)
		end)
		Skin.Ink(head.text, "muted")
		self.carriedHead = head
	end
	local open = self.carriedOpen and #items > 0
	head:SetShown(#items > 0)
	head.list:SetShown(open)
	if #items == 0 then
		return y
	end
	head.text:SetText((open and "-  " or "+  ") .. (#items == 1 and L["1 quest you carry is not on your way"] or L["%d quests you carry are not on your way"]:format(#items)))
	head:SetHeight(Skin.Line("body") + 10)
	head:ClearAllPoints()
	head:SetPoint("TOPLEFT", 0, -y)
	y = y + head:GetHeight()
	if open then
		local lines = {}
		for i = 1, #items do
			lines[i] = items[i].title .. "\n|cff" .. Skin.Hex(Skin.colors.muted) .. items[i].text .. "|r"
		end
		head.list:SetText(table.concat(lines, "\n"))
		Skin.Ink(head.list, "soft")
		head.list:ClearAllPoints()
		head.list:SetPoint("TOPLEFT", 26, -y - 2)
		y = y + Skin.TextHeight(head.list, "body") + 12
	end
	return y
end

function Viewer:ScrollToCurrent(offset)
	local scroll = self.frame and self.frame.scroll
	if not scroll then
		return
	end
	if scroll.UpdateScrollChildRect then
		scroll:UpdateScrollChildRect()
	end
	scroll:ScrollTo((offset or 0) - ((scroll:GetHeight() or 0) * 0.28))
end

function Viewer:Update()
	if not self.frame or not self.frame:IsShown() then
		return
	end
	if self.tab == "trainers" then
		self:UpdateTrainers()
		return
	end
	if self.tab == "professions" then
		self:UpdateProfessions()
		return
	end
	if self.tab == "guides" then
		self:UpdateGuides()
		return
	end
	if self.tab == "dungeons" then
		self:UpdateDungeons()
		return
	end

	local step, guide = ns:GetCurrentStep()
	if not guide or not step then
		self.frame.guideName:SetText(L["No guide loaded"])
		self.frame.planPos:SetText(L["Type /trailstone help"])
		self.frame.status:SetText("")
		self:LayoutAdvice(ns:GetNeed())
		self.fingerprint = "empty"
		return
	end

	local complete = ns:IsStepComplete(step)
	local info = ns:DescribeStep(step)
	local planIndex, plan = ns:GetPlanIndex()
	plan = plan or {}
	local browsing = ns.char.manualHold and not guide.dungeon
	local hideCompleted = ns.db.hideCompleted ~= false
	local advice = ns:GetNeed()
	local leftOut, leftMarks = ns:GetLeftOut(guide)
	local scrollKey = (guide.id or "") .. ":" .. tostring(step.index)
	if self.scrollKey ~= scrollKey then
		-- The route went somewhere else, which is what the reader wants to see now.
		self.leftOpen = false
		self.carriedOpen = false
	end
	local carried = ns.Carried:List()
	local leftKey = {}
	for i = 1, #leftOut do
		leftKey[i] = leftOut[i].step.index .. leftOut[i].text
	end
	local fingerprint = table.concat({
		table.concat(leftKey, "|"),
		tostring(carried),
		guide.id or "",
		tostring(step.index),
		tostring(planIndex or 0),
		tostring(#plan),
		complete and "1" or "0",
		step.confirm and "c" or "-",
		browsing and "b" or "f",
		ns.char.previewOnly and "p" or "-",
		hideCompleted and "h" or "a",
		info.headline or "",
		info.detail or "",
		info.notice or "",
		info.way or "",
		info.place or "",
		info.objectives and table.concat(info.objectives, "|") or "",
		info.reward or "",
		tostring(ns:PlayerLevel()),
		advice and advice.text or "",
		ns.nav and (ns.nav.name or "") or "",
		tostring(ns.liveTrainCost or ""),
	}, ":")
	if fingerprint == self.fingerprint then
		return
	end
	self.fingerprint = fingerprint

	self.frame.guideName:SetText(ns:GuideTitle(guide))
	self.frame.planPos:SetFormattedText(L["%d of %d"], plan[planIndex or 1] and plan[planIndex or 1].stop or 1, math.max(1, plan.stops or 1))
	if ns.char.previewOnly then
		local later = guide.minLevel and ns:PlayerLevel() < guide.minLevel
		self.frame.status:SetText(later and L["Later route"] or L["Browsing"])
		Skin.Ink(self.frame.status, "warn")
	elseif browsing then
		self.frame.status:SetText(L["Browsing"])
		Skin.Ink(self.frame.status, "warn")
	else
		self.frame.status:SetText("")
	end
	self.frame.hideDone:SetChecked(hideCompleted)
	local progress = 0
	if #plan > 0 then
		progress = math.max(0.02, (planIndex or 1) / #plan)
	end
	self.frame.progress:Set(PROGRESS_WIDTH, progress)
	self:LayoutAdvice(advice)

	local y = self:LayoutCarried(carried, self:LayoutLeftOut(leftOut))
	local currentOffset = 0
	local first = true
	if self.frame.now then
		self.frame.now:Hide()
	end
	for i = 1, #plan do
		local item = plan[i]
		local row = self.rows[i] or self:CreateRow(self.frame.content, i)
		local itemInfo = ns:DescribeStep(item.step)
		local itemSkipped = ns:IsStepSkipped(item.step, item.guide)
		local itemComplete = itemSkipped or ns:IsStepComplete(item.step, item.guide)
		local isCurrent = i == planIndex
		if hideCompleted and planIndex and i < planIndex - 2 and itemComplete then
			row:Hide()
		else
			row.planIndex = i
			row:SetMark(isCurrent)
			row:ClearAllPoints()
			row:SetPoint("TOPLEFT", self.frame.content, "TOPLEFT", 0, -y)
			row:Show()

			local left = leftMarks[item.step.index]
			paintStepIcon(row, itemInfo, itemComplete, left)
			row.icon:SetShown(not isCurrent)
			row.text:SetShown(not isCurrent)
			Skin.Paint(row.above, Skin.colors.muted)
			Skin.Paint(row.below, Skin.colors.muted)
			row.above:SetAlpha(0.45)
			row.below:SetAlpha(0.45)
			row.above:SetShown(not first)
			row.below:SetShown(i < #plan)
			row.below:SetPoint("TOPLEFT", 18, isCurrent and -37 or -23)
			first = false
			Skin.Ink(row.text, stepInk(itemComplete, left))
			row.text:SetText(itemInfo.text or ns:GetStepTitle(item.step))

			local height
			if isCurrent then
				height = self:LayoutNow(row, itemInfo, item.step, itemSkipped, itemComplete)
				currentOffset = y
			else
				height = math.max(26, Skin.TextHeight(row.text, "body") + 12)
			end
			row:SetHeight(height)
			y = y + height
		end
	end

	for i = #plan + 1, #self.rows do
		self.rows[i]:Hide()
	end

	self.frame.content:SetHeight(math.max(y, 1))
	-- A kill count or an advice change must not pull the list away from a reader.
	if self.scrollKey ~= scrollKey then
		self.scrollKey = scrollKey
		self:ScrollToCurrent(currentOffset)
		if C_Timer and C_Timer.After then
			ns.Events.After(0, function()
				Viewer:ScrollToCurrent(currentOffset)
			end)
		end
	end

	if planIndex and planIndex <= 1 and not ns:FindPreviousGuide(guide) then
		self.frame.prev:Disable()
	else
		self.frame.prev:Enable()
	end
	if ns.char.previewOnly then
		self.frame.nextBtn:SetText(L["Next"])
	else
		self.frame.nextBtn:SetText(L["Skip"])
	end
	-- While following, the last step can be skipped like any other.
	local following = not ns.char.manualHold and ns.char.autoSync ~= false
	local after = ns.guidesById[ns:GuideNextId(guide) or ""]
	if planIndex and planIndex >= #plan and not following and not (after and ns:IsGuideVisible(after)) then
		self.frame.nextBtn:Disable()
	else
		self.frame.nextBtn:Enable()
	end

	if browsing or (guide.dungeon and not step.confirm) then
		self.frame.follow:Show()
		self.frame.confirm:Hide()
	elseif step.confirm then
		self.frame.follow:Hide()
		self.frame.confirm:Show()
	else
		self.frame.follow:Hide()
		self.frame.confirm:Hide()
	end
end

function Viewer:ApplySkin()
	local frame = self.frame
	if not frame then
		return
	end
	Skin.Ink(frame.guideName, "route")
	Skin.Ink(frame.planPos, "muted")
	Skin.Ink(frame.advice, "soft")
	if frame.trainersBody then
		Skin.Ink(frame.trainersBody, "text")
	end
	Skin.Ink(frame.guidesHint, "muted")
	Skin.Ink(frame.changeRoute.label, "accent")
	frame.changeRoute:SetWidth((frame.changeRoute.label:GetStringWidth() or 70) + 8)
	if frame.dungeonDetail then
		Skin.Ink(frame.dungeonDetail.title, "text")
		Skin.Ink(frame.dungeonDetail.giver, "text")
		if frame.dungeonDetail.place then
			Skin.Ink(frame.dungeonDetail.place, "muted")
		end
		Skin.Ink(frame.dungeonDetail.status, "muted")
		Skin.Ink(frame.dungeonDetail.about, "text")
		Skin.Ink(frame.dungeonDetail.rewardHead, "text")
		if frame.dungeonDetail.rep then
			Skin.Ink(frame.dungeonDetail.rep, "muted")
		end
	end
	Skin.FitTabs(frame.tabs, PROGRESS_WIDTH, 4)
	if frame.dungeonsScroll then
		frame.dungeonsScroll:UpdateBar()
	end
	self:ShowTab(self.tab)
end
