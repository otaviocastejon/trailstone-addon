-- The step card: what to do now, the count, and the next two steps.
-- It is the everyday view. The full window opens from it.

local ADDON, ns = ...

ns.Card = {}
local Card = ns.Card
local Compat = ns.Compat
local L = ns.L
local Skin = ns.Skin

local WIDTH = 300
local TEXT_LEFT = 44
local TEXT_WIDTH = WIDTH - TEXT_LEFT - 12
local MAX_OBJECTIVES = 3
local MAX_HERE = 3
-- In a dungeon there is no route to show, so every quest gets its room.
local INSIDE_OBJECTIVES = 4
local INSIDE_HERE = 7
local NEXT_ROWS = 2
local TOOLTIP_DELAY = 0.4

local DEFAULT = { point = "TOPRIGHT", x = -350, y = -250 }
Card.DEFAULT = DEFAULT

-- "0/10 Pumpkin" and "Pumpkin: 0/10" both become a name and a count.
local function splitObjective(text)
	local count, name = text:match("^(%d+/%d+)%s+(.+)$")
	if not count then
		name, count = text:match("^(.-):%s*(%d+/%d+)$")
	end
	if not count then
		return text, ""
	end
	return name, count
end
Card.SplitObjective = splitObjective

local function objectiveDone(count)
	local have, need = count:match("^(%d+)/(%d+)$")
	return have and tonumber(have) >= tonumber(need)
end

Card.ObjectiveDone = objectiveDone

-- How full a count is. Nil when only one is needed: a bar would say nothing.
function Card.Share(count)
	local have, need = count:match("^(%d+)/(%d+)$")
	have, need = tonumber(have), tonumber(need)
	return need and need > 1 and math.min(1, have / need) or nil
end

-- Work on a quest that has not opened yet, or on one that follows it.
local function closedWork(plan)
	local quests, steps = {}, {}
	for i = 1, #plan do
		local step = plan[i].step
		local closed = ns:OpensAt(step) and true or false
		for a = 1, #(step.after or {}) do
			closed = closed or quests[step.after[a]] or false
		end
		local entries = ns:StepQuestEntries(step)
		for e = 1, #entries do
			if closed and not ns.Quest:IsAcceptedOrDone(entries[e].quest) then
				quests[entries[e].quest] = true
			end
			steps[step] = steps[step] or quests[entries[e].quest]
		end
	end
	return steps
end

-- The next stops with something to do, one line each.
local function upcoming(plan, index)
	local list = {}
	local stop = plan[index].stop
	local closed = closedWork(plan)
	for i = index + 1, #plan do
		local item = plan[i]
		if item.stop ~= stop and not closed[item.step] and not ns:IsStepSkipped(item.step, item.guide) and not ns:IsStepComplete(item.step, item.guide) then
			list[#list + 1] = item.step
			stop = item.stop
			if #list == NEXT_ROWS then
				break
			end
		end
	end
	return list
end

function Card:Upcoming(plan, index)
	return upcoming(plan, index)
end

-- Everything the card shows, worked out apart from the frame that shows it.
function Card:Describe()
	local step, guide = ns:GetCurrentStep()
	local view = { objectives = {}, here = {}, more = 0, next = {}, title = guide and ns:GuideTitle(guide) or L["Trailstone"], progress = 0 }
	local index, plan
	if step then
		index, plan = ns:GetPlanIndex()
		if index and #plan > 0 then
			local stop = plan[index].stop
			view.count = L["%d of %d"]:format(stop, plan.stops)
			view.progress = stop / plan.stops
		end
	end

	if ns.nav then
		local info = ns:DescribeTrainerNav()
		view.text = info.headline
		view.reward = info.detail
		view.body = ns.Trips:Say(ns.Trips:Current()) or ns.Places:Line()
		if ns.nav.kind == "corpse" then
			view.icon = "Interface\\Icons\\INV_Misc_Bone_HumanSkull_01"
			view.button, view.action = L["Spirit healer"], "spirit"
		elseif Compat.IsGhost() then
			view.icon = "Interface\\Icons\\Spell_Holy_Resurrection"
			view.button, view.action = L["Return to your corpse"], "corpse"
		else
			view.icon = "Interface\\Icons\\INV_Misc_Map_01"
			view.button, view.action = L["Back to route"], "follow"
		end
		-- The errand may be the very vendor that must not get everything, and the way there can be dangerous.
		view.need = ns:GetNeed(true)
		return view
	end
	if Compat.IsDead() then
		view.icon = "Interface\\Icons\\INV_Misc_Bone_HumanSkull_01"
		view.text = ns:OneLife() and L["This was your one life. Thank you for walking with Trailstone."] or L["You are dead. Release, then follow the arrow to your corpse."]
		return view
	end
	local inside = ns.Inside:View()
	if inside then
		return inside
	end
	if not step then
		view.icon = "Interface\\Icons\\INV_Misc_Map_01"
		view.text = L["No route for this level yet."]
		view.button, view.action = L["Change route"], "routes"
		return view
	end

	if ns.char.arrived == "now" then
		view.icon = "Interface\\Icons\\Spell_Holy_BlessingOfStrength"
		view.text = L["Level 60. You made it."]
		view.body = L["Routes with quests left stay on the list. Dungeons and professions are in the full guide."]
		view.button, view.action = L["Carry on"], "arrived"
		return view
	end
	local wait = ns:Waiting()
	if wait then
		view.icon = "Interface\\Icons\\INV_Misc_PocketWatch_01"
		view.button, view.action = L["Change route"], "routes"
		view.need = ns:GetNeed(true)
		if wait.guide then
			view.text = L["Nothing is left here until level %d."]:format(wait.level)
			view.reward = ns.Experience:Line(wait.level)
			view.body = L["Then the route goes on in %s. Until then, fight what is near, or try a dungeon."]:format(ns:GuideTitle(wait.guide))
		else
			view.text = L["You reached the end of the written routes."]
		end
		return view
	end

	local info = ns:DescribeStep(step)
	view.info, view.step = info, step
	view.icon, view.text = info.icon, info.text
	view.quest = info.detail
	view.body = info.notice and info.way and info.notice .. " " .. info.way or info.notice or info.way or ns:WayOn(step, guide) or info.place
	if step.action == "turnin" then
		view.reward = info.reward
	else
		view.reward = info.hint
		for i = 1, math.min(MAX_OBJECTIVES, #(info.objectives or {})) do
			view.objectives[i] = info.objectives[i]
		end
		local friends = ns.Party:Lines(step.quest)
		for i = 1, math.min(MAX_OBJECTIVES - #view.objectives, #friends) do
			view.objectives[#view.objectives + 1] = friends[i]
		end
	end
	if index then
		local work = ns:GetStopWork(plan, index)
		for i = 1, #work do
			local other = work[i].step
			local about = ns:DescribeStep(other)
			view.here[i] = { icon = about.icon, note = about.text, text = other.quest and ns.Quest:Title(other.quest) or about.text }
		end
		view.more = math.max(0, #work - MAX_HERE)
		local list = upcoming(plan, index)
		for i = 1, #list do
			local after = ns:DescribeStep(list[i])
			view.next[i] = { icon = after.icon, text = after.text }
		end
	end
	view.browsing = ns.char.manualHold and not guide.dungeon
	if step.confirm and not view.browsing then
		view.button, view.action = L["Done"], "confirm"
	elseif view.browsing then
		view.title = L["Looking ahead"]
		view.button, view.action = L["Follow"], "follow"
	elseif guide.dungeon or guide.class then
		view.button, view.action = L["Back to route"], "follow"
	end
	if not view.button and ns.Nearby:OnDetour() then
		view.button, view.action = L["Back to route"], "follow"
	end
	if not view.button then
		local quest, choice = ns:GroupQuest(step, guide)
		if quest and not choice then
			if ns:OpensAt(step) then
				view.body, view.reward = L["This one wants a group."] .. " " .. info.hint, nil
			else
				view.reward = L["This one wants a group."]
			end
			view.button, view.action, view.target = L["Skip it"], "groupSkip", quest
			view.other, view.otherAction = L["Do it"], "groupDo"
		end
	end
	view.need = ns:GetNeed(true)
	-- One line at most. Worn gear and full bags come before work close by, the rest can wait.
	if not (view.need and view.need.urgent) and not view.browsing then
		local close = ns.Nearby:Line()
		view.need = close and ns.Reminders:Wanted(close) and close or view.need
	end
	return view
end

local function savePosition(frame)
	local scale = frame:GetScale() or 1
	local left, top = Compat.Number(frame:GetLeft()), Compat.Number(frame:GetTop())
	local height = Compat.Number(UIParent:GetHeight())
	if not left or not top or not height then
		return
	end
	-- Anchored by its top edge, the card always grows downward.
	local db = ns.db.card
	db.point, db.x, db.y = "TOPLEFT", left, top - height / scale
	Card:Place()
end

function Card:Place()
	local db = ns.db.card
	self.frame:ClearAllPoints()
	self.frame:SetPoint(db.point or DEFAULT.point, UIParent, db.point or DEFAULT.point, db.x or DEFAULT.x, db.y or DEFAULT.y)
end

function Card:HideTooltip()
	self.hover = nil
	if GameTooltip and self.tooltip then
		GameTooltip:Hide()
	end
	self.tooltip = false
end

function Card:ShowTooltip()
	local view = self.view
	if not GameTooltip or not view then
		return
	end
	self.tooltip = true
	GameTooltip:SetOwner(self.frame, "ANCHOR_NONE")
	GameTooltip:ClearAllPoints()
	GameTooltip:SetPoint("TOPRIGHT", self.frame, "TOPLEFT", -6, 0)
	GameTooltip:SetText(view.text or "", 1, 1, 1, 1, true)
	local info = view.info
	if info then
		if info.detail then
			GameTooltip:AddLine(info.detail, 1, 0.82, 0, true)
		end
		for i = 1, #(info.objectives or {}) do
			GameTooltip:AddLine(info.objectives[i], 1, 1, 1, true)
		end
		for i = 1, #(view.step.tips or {}) do
			GameTooltip:AddLine(ns:Say(view.step.tips[i]), 0.8, 0.8, 0.83, true)
		end
		if info.reward then
			GameTooltip:AddLine(info.reward, 1, 1, 1)
		end
		local unlocks = ns:UnlockLine(view.step.quest)
		if unlocks then
			GameTooltip:AddLine(unlocks, 0.45, 0.68, 1, true)
		end
		if #view.here > 0 then
			GameTooltip:AddLine(L["Also here"], 1, 0.82, 0)
			for i = 1, #view.here do
				GameTooltip:AddLine(view.here[i].note, 1, 1, 1, true)
			end
		end
	end
	if view.inside then
		for i = 1, #view.objectives do
			GameTooltip:AddLine(view.objectives[i], 1, 1, 1, true)
		end
		for i = 1, #view.here do
			GameTooltip:AddLine(view.here[i].note, 0.8, 0.8, 0.83, true)
		end
	end
	GameTooltip:AddLine(L["Click to open the full guide. Right-click to follow again."], 0.68, 0.68, 0.71, true)
	GameTooltip:Show()
end

local function setHover(over)
	local frame = Card.frame
	local walk = over and Card.view and Card.view.step and true or false
	frame.prev:SetShown(walk)
	frame.skip:SetShown(walk)
	frame.count:SetShown(not walk)
end

local function onEnter()
	setHover(true)
	local token = {}
	Card.hover = token
	if C_Timer and C_Timer.After then
		ns.Events.After(TOOLTIP_DELAY, function()
			if Card.hover == token and Card.frame:IsShown() then
				Card:ShowTooltip()
			end
		end)
	end
end

-- Moving onto a button on the card is not leaving the card.
local function onLeave()
	Card:HideTooltip()
	if not Card.frame:IsMouseOver() then
		setHover(false)
	end
end

local function smallButton(parent, text, hint, width)
	local button = Skin.Button(parent, width or 22, 22)
	button:SetText(text)
	button:HookScript("OnEnter", function(self)
		Card:HideTooltip()
		setHover(true)
		local text = hint
		if type(hint) == "function" then
			text = hint()
		end
		if text and GameTooltip then
			GameTooltip:SetOwner(self, "ANCHOR_TOP")
			GameTooltip:SetText(text, 1, 1, 1, 1, true)
			GameTooltip:Show()
		end
	end)
	button:HookScript("OnLeave", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
		onLeave()
	end)
	return button
end

function Card:Create()
	if self.frame then
		return
	end
	local frame = CreateFrame("Button", "TrailstoneCard" .. Skin.VERSION, UIParent)
	frame:SetSize(WIDTH, 150)
	frame:SetFrameStrata("MEDIUM")
	frame:SetClampedToScreen(true)
	frame:SetMovable(true)
	frame:RegisterForDrag("LeftButton")
	frame:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	Skin.Panel(frame)
	self.frame = frame

	frame:SetScript("OnMouseDown", function()
		self.dragged = false
	end)
	frame:SetScript("OnDragStart", function()
		if not ns.db.locked then
			self.dragged = true
			self:HideTooltip()
			frame:StartMoving()
		end
	end)
	frame:SetScript("OnDragStop", function()
		if self.dragged then
			frame:StopMovingOrSizing()
			savePosition(frame)
		end
	end)
	frame:SetScript("OnClick", function(_, button)
		if self.dragged then
			self.dragged = false
		elseif button == "RightButton" then
			ns:ResumeFollow()
		else
			ns.Viewer:Open("guide")
		end
	end)
	frame:SetScript("OnEnter", onEnter)
	frame:SetScript("OnLeave", onLeave)
	frame:SetScript("OnHide", function()
		self:HideTooltip()
		setHover(false)
	end)

	frame.title = Skin.Text(frame, "caption")
	frame.title:SetPoint("TOPLEFT", 12, -7)
	frame.title:SetWidth(WIDTH - 12 - 100)
	frame.title:SetJustifyH("LEFT")
	frame.title:SetWordWrap(false)

	frame.open = smallButton(frame, "", L["Open the full guide"])
	frame.open:SetPoint("TOPRIGHT", -4, -3)
	frame.open:SetScript("OnClick", function()
		ns.Viewer:Open("guide")
	end)
	for i = 1, 3 do
		local line = frame.open:CreateTexture(nil, "OVERLAY")
		line:SetSize(10, 1)
		line:SetPoint("CENTER", 0, (2 - i) * 4)
		frame.open[i] = line
	end
	function frame.open:paintMore(ink)
		for i = 1, 3 do
			Skin.Tone(self[i], ink)
		end
	end
	frame.open:SetQuiet()

	frame.count = Skin.Text(frame, "caption")
	frame.count:SetPoint("TOPRIGHT", -34, -7)
	Skin.Ink(frame.count, "headMuted")

	frame.skip = smallButton(frame, ">", function()
		return ns.char.manualHold and L["Next stop"] or L["Skip this stop"]
	end)
	frame.skip:SetPoint("RIGHT", frame.open, "LEFT", -4, 0)
	frame.skip:SetScript("OnClick", function()
		ns:MovePlan(1, false, true)
	end)
	frame.prev = smallButton(frame, "<", L["Previous stop"])
	frame.prev:SetPoint("RIGHT", frame.skip, "LEFT", -4, 0)
	frame.prev:SetScript("OnClick", function()
		ns:MovePlan(-1, false, true)
	end)
	frame.skip:Hide()
	frame.prev:Hide()

	frame.undo = smallButton(frame, L["Undo"], L["Bring back what you just skipped"], 52)
	frame.undo:SetPoint("RIGHT", frame.prev, "LEFT", -4, 0)
	frame.undo:SetScript("OnClick", function()
		ns:UndoSkip()
	end)
	frame.undo:Hide()

	frame.head = frame:CreateTexture(nil, "BORDER")
	Skin.Inside(frame.head, frame, 1, 28)
	Skin.Tone(frame.head, "header")
	frame.progress = Skin.Bar(frame, true)
	Skin.Inside(frame.progress, frame, 28)

	local now = CreateFrame("Frame", nil, frame)
	Skin.Inside(now, frame, 31)
	Skin.Mark(now)
	frame.now = now
	frame.icon = Skin.Icon(now, 26)
	frame.icon:SetPoint("TOPLEFT", 9, -11)
	frame.text = Skin.Text(now, "title")
	frame.text:SetPoint("TOPLEFT", TEXT_LEFT - 1, -10)
	frame.text:SetWidth(TEXT_WIDTH)
	frame.text:SetJustifyH("LEFT")
	if frame.text.SetMaxLines then
		frame.text:SetMaxLines(3)
	end
	Skin.Ink(frame.text, "text")
	frame.quest = Skin.Text(now, "caption")
	frame.quest:SetJustifyH("LEFT")
	frame.quest:SetWidth(TEXT_WIDTH)
	if frame.quest.SetMaxLines then
		frame.quest:SetMaxLines(2)
	end
	Skin.Ink(frame.quest, "quest")
	frame.body = Skin.Text(now, "body")
	frame.body:SetJustifyH("LEFT")
	frame.body:SetWidth(TEXT_WIDTH)
	Skin.Ink(frame.body, "soft")
	frame.lines = {}
	for i = 1, INSIDE_OBJECTIVES do
		local name = Skin.Text(now, "body")
		name:SetJustifyH("LEFT")
		name:SetWordWrap(false)
		local count = Skin.Text(now, "body")
		count:SetJustifyH("RIGHT")
		frame.lines[i] = { name = name, count = count, bar = Skin.Bar(now, true) }
	end
	frame.here = {}
	for i = 1, INSIDE_HERE do
		local icon = Skin.Icon(now, 14)
		local text = Skin.Text(now, "body")
		text:SetJustifyH("LEFT")
		text:SetWordWrap(false)
		Skin.Ink(text, "text")
		local how = Skin.Text(now, "caption")
		how:SetJustifyH("LEFT")
		how:SetWidth(TEXT_WIDTH)
		if how.SetMaxLines then
			how:SetMaxLines(2)
		end
		Skin.Ink(how, "muted")
		frame.here[i] = { icon = icon, text = text, how = how }
	end
	frame.more = Skin.Text(now, "caption")
	Skin.Ink(frame.more, "muted")
	frame.button = Skin.TextButton(now, "")
	frame.button:SetPrimary(true)
	frame.button:HookScript("OnEnter", function()
		Card:HideTooltip()
		setHover(true)
	end)
	frame.button:HookScript("OnLeave", onLeave)
	frame.button:SetScript("OnClick", function(button)
		ns:RunAction(button.action, button.target)
	end)
	frame.other = Skin.TextButton(now, "")
	frame.other:SetPoint("LEFT", frame.button, "RIGHT", 6, 0)
	frame.other:HookScript("OnEnter", function()
		Card:HideTooltip()
		setHover(true)
	end)
	frame.other:HookScript("OnLeave", onLeave)
	frame.other:SetScript("OnClick", function(button)
		ns:RunAction(button.action, button.target)
	end)

	-- A thin line joins the stops ahead.
	frame.trail = frame:CreateTexture(nil, "BORDER")
	frame.trail:SetWidth(1)
	Skin.Paint(frame.trail, Skin.colors.track)
	frame.next = {}
	for i = 1, NEXT_ROWS do
		local icon = Skin.Icon(frame, 14)
		icon:SetAlpha(0.8)
		local text = Skin.Text(frame, "caption")
		text:SetWidth(TEXT_WIDTH)
		text:SetJustifyH("LEFT")
		text:SetWordWrap(false)
		Skin.Ink(text, i == 1 and "soft" or "muted")
		frame.next[i] = { icon = icon, text = text }
	end

	frame.needLine = frame:CreateTexture(nil, "ARTWORK")
	frame.needLine:SetHeight(1)
	Skin.Tone(frame.needLine, "rule")
	frame.needIcon = Skin.Icon(frame, 18)
	frame.needText = Skin.Text(frame, "caption")
	frame.needText:SetJustifyH("LEFT")
	Skin.Ink(frame.needText, "warn")
	frame.needGo = smallButton(frame, L["Go"], function()
		return frame.needGo.hint
	end, 44)
	frame.needGo:SetScript("OnClick", function(button)
		ns:RunAction(button.action, button.target)
	end)

	frame.needHide = smallButton(frame, "×", L["Hide this one. Right-click to choose your reminders."], 18)
	frame.needHide:SetHeight(18)
	frame.needHide:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	frame.needHide:SetScript("OnClick", function(_, mouse)
		if mouse == "RightButton" then
			ns.Reminders:Toggle()
		else
			ns.Reminders:Hide(Card.view and Card.view.need)
		end
	end)

	self:Place()
	self:CreateWelcome(frame)
	frame:Hide()
end

-- Shown once per account, until a button is pressed. It belongs to the card, so
-- it hides, scales, and fades with it.
function Card:CreateWelcome(card)
	local panel = CreateFrame("Frame", nil, card)
	panel:SetPoint("TOPLEFT", card, "BOTTOMLEFT", 0, -8)
	panel:SetWidth(WIDTH)
	panel:EnableMouse(true)
	Skin.Panel(panel)
	panel.title = Skin.Text(panel, "title")
	panel.title:SetPoint("TOPLEFT", 12, -12)
	panel.title:SetText(L["Your route is ready"])
	Skin.Ink(panel.title, "text")
	panel.body = Skin.Text(panel, "body")
	panel.body:SetPoint("TOPLEFT", panel.title, "BOTTOMLEFT", 0, -6)
	panel.body:SetWidth(WIDTH - 24)
	panel.body:SetJustifyH("LEFT")
	Skin.Ink(panel.body, "soft")
	panel.ok = Skin.TextButton(panel, L["Got it"])
	panel.ok:SetPoint("BOTTOMLEFT", 12, 12)
	panel.ok:SetPrimary(true)
	panel.change = Skin.TextButton(panel, L["Change route"])
	panel.change:SetPoint("LEFT", panel.ok, "RIGHT", 8, 0)
	local function done()
		ns.db.welcomed = true
		panel:Hide()
	end
	panel.ok:SetScript("OnClick", done)
	panel.change:SetScript("OnClick", function()
		done()
		ns.Crossroads:Open()
	end)
	panel:Hide()
	card.welcome = panel
end

function Card:UpdateWelcome()
	local panel = self.frame.welcome
	local guide = ns:GetLiveGuide()
	if ns.db.welcomed or not guide then
		panel:Hide()
		return
	end
	panel.body:SetText(L["Trailstone picked %s for level %d. Follow the arrow. Steps check themselves off."]:format(ns:GuideTitle(guide), ns:PlayerLevel()))
	panel:SetHeight(18 + Skin.Line("title") + Skin.TextHeight(panel.body, "body") + 50)
	panel:Show()
end

local function layoutNow(frame, view)
	local y = 10
	frame.icon:Set(view.icon)
	frame.text:SetText(view.text or "")
	y = y + Skin.TextHeight(frame.text, "title")
	-- The name the quest giver and the quest log use, when the headline does not say it.
	frame.quest:SetShown(view.quest ~= nil)
	if view.quest then
		frame.quest:SetText(view.quest)
		frame.quest:ClearAllPoints()
		frame.quest:SetPoint("TOPLEFT", TEXT_LEFT - 1, -y - 3)
		y = y + 3 + Skin.TextHeight(frame.quest, "caption")
	end
	frame.body:SetShown(view.body ~= nil)
	if view.body then
		frame.body:SetText(view.body)
		frame.body:ClearAllPoints()
		frame.body:SetPoint("TOPLEFT", TEXT_LEFT - 1, -y - 4)
		y = y + 4 + Skin.TextHeight(frame.body, "body")
	end
	local shown = 0
	local function line(name, count, nameInk, countInk, share)
		shown = shown + 1
		local row = frame.lines[shown]
		row.count:SetText(count)
		row.count:ClearAllPoints()
		row.count:SetPoint("TOPRIGHT", -11, -y - 4)
		Skin.Ink(row.count, countInk)
		row.name:SetText(name)
		row.name:ClearAllPoints()
		row.name:SetPoint("TOPLEFT", TEXT_LEFT - 1, -y - 4)
		row.name:SetWidth(TEXT_WIDTH - (count ~= "" and (row.count:GetStringWidth() or 0) + 8 or 0))
		Skin.Ink(row.name, nameInk)
		row.name:Show()
		row.count:Show()
		y = y + Skin.Line("body") + 2
		row.bar:SetShown(share ~= nil)
		if share then
			row.bar:SetPoint("TOPLEFT", TEXT_LEFT - 1, -y - 1)
			row.bar:Set(WIDTH - 2 * Skin.Inset() - TEXT_LEFT - 10, share, countInk == "done" and "done" or "bar")
			y = y + 4
		end
	end
	if view.reward and view.reward ~= "" then
		line(view.reward, "", "soft", "text")
	end
	for i = 1, #view.objectives do
		if shown < (view.inside and INSIDE_OBJECTIVES or MAX_OBJECTIVES) then
			local name, count = splitObjective(view.objectives[i])
			local done = objectiveDone(count)
			line(name, count, done and "done" or "soft", done and "done" or "text", Card.Share(count))
		end
	end
	for i = shown + 1, INSIDE_OBJECTIVES do
		frame.lines[i].name:Hide()
		frame.lines[i].count:Hide()
		frame.lines[i].bar:Hide()
	end
	-- The other work at this stop. A line goes away when it is done.
	local rowHeight = Skin.Line("body") + 4
	if #view.here > 0 then
		y = y + 6
	end
	local bottom = y
	local rows = view.inside and INSIDE_HERE or MAX_HERE
	for i = 1, INSIDE_HERE do
		local row, other = frame.here[i], i <= rows and view.here[i] or nil
		row.icon:SetShown(other ~= nil)
		row.text:SetShown(other ~= nil)
		row.how:SetShown(other ~= nil and other.how ~= nil)
		if other then
			row.icon:Set(other.icon)
			row.icon:ClearAllPoints()
			row.icon:SetPoint("CENTER", frame.now, "TOPLEFT", 22, -y - rowHeight / 2)
			row.text:SetText(other.text)
			row.text:SetWidth(TEXT_WIDTH - (view.more > 0 and i == rows and 60 or 0))
			row.text:ClearAllPoints()
			row.text:SetPoint("LEFT", frame.now, "TOPLEFT", TEXT_LEFT - 1, -y - rowHeight / 2)
			bottom = y + rowHeight / 2
			y = y + rowHeight
			if other.how then
				row.how:SetText(other.how)
				row.how:ClearAllPoints()
				row.how:SetPoint("TOPLEFT", TEXT_LEFT - 1, -y + 1)
				y = y + Skin.TextHeight(row.how, "caption") + 3
			end
		end
	end
	frame.more:SetShown(view.more > 0)
	if view.more > 0 then
		frame.more:SetText(L["+%d more"]:format(view.more))
		frame.more:ClearAllPoints()
		frame.more:SetPoint("RIGHT", frame.now, "TOPRIGHT", -11, -bottom)
	end
	if view.button then
		frame.button.action, frame.button.target = view.action, view.target
		frame.other.action, frame.other.target = view.otherAction, view.target
		frame.other:SetText(view.other or "")
		frame.button:SetText(view.button)
		frame.button:ClearAllPoints()
		frame.button:SetPoint("TOPLEFT", TEXT_LEFT - 1, -y - 8)
		frame.button:Show()
		y = y + 34
	else
		frame.button:Hide()
	end
	frame.other:SetShown(view.other ~= nil)
	-- Room for the icon, however little there is to say.
	y = math.max(y, 38) + 10
	frame.now:SetHeight(y)
	frame.now:SetMark(true, view.browsing and "warn" or "accent")
	return y
end

local function layoutNext(frame, view, y)
	local rowHeight = Skin.Line("caption") + 7
	local count = #view.next
	if count > 0 then
		y = y + 4
		frame.trail:ClearAllPoints()
		frame.trail:SetPoint("TOPLEFT", 23, -y)
		frame.trail:SetHeight(rowHeight * (count - 0.5))
	end
	frame.trail:SetShown(count > 0)
	for i = 1, NEXT_ROWS do
		local row, step = frame.next[i], view.next[i]
		row.icon:SetShown(step ~= nil)
		row.text:SetShown(step ~= nil)
		if step then
			row.icon:Set(step.icon)
			row.icon:ClearAllPoints()
			row.icon:SetPoint("CENTER", frame, "TOPLEFT", 23, -y - rowHeight / 2)
			row.text:SetText(step.text)
			row.text:ClearAllPoints()
			row.text:SetPoint("LEFT", frame, "TOPLEFT", TEXT_LEFT, -y - rowHeight / 2)
			y = y + rowHeight
		end
	end
	return count > 0 and y + 4 or y
end

local function layoutNeed(frame, need, y)
	frame.needLine:SetShown(need ~= nil)
	frame.needIcon:SetShown(need ~= nil)
	frame.needText:SetShown(need ~= nil)
	frame.needGo:SetShown(need ~= nil and need.action and true or false)
	local hides = need ~= nil and ns.Reminders:CanHide(need)
	frame.needHide:SetShown(hides)
	if not need then
		return y
	end
	frame.needLine:ClearAllPoints()
	frame.needLine:SetPoint("TOPLEFT", Skin.Inset(), -y)
	frame.needLine:SetPoint("TOPRIGHT", -Skin.Inset(), -y)
	frame.needText:SetWidth(TEXT_WIDTH - (need.action and 46 or 0) - (hides and 20 or 0))
	frame.needText:SetText(need.text)
	Skin.Ink(frame.needText, need.quiet and "soft" or "warn")
	local height = math.max(30, Skin.TextHeight(frame.needText, "caption") + 12)
	frame.needIcon:Set(need.icon)
	frame.needIcon:ClearAllPoints()
	frame.needIcon:SetPoint("CENTER", frame, "TOPLEFT", 23, -y - height / 2)
	frame.needText:ClearAllPoints()
	frame.needText:SetPoint("LEFT", frame, "TOPLEFT", TEXT_LEFT, -y - height / 2)
	frame.needGo:SetText(need.short or L["Go"])
	frame.needGo.action, frame.needGo.target, frame.needGo.hint = need.action, need.target, need.hint
	frame.needGo:ClearAllPoints()
	frame.needGo:SetPoint("RIGHT", frame, "TOPRIGHT", hides and -28 or -6, -y - height / 2)
	frame.needHide:ClearAllPoints()
	frame.needHide:SetPoint("RIGHT", frame, "TOPRIGHT", -6, -y - height / 2)
	return y + height
end

local function fingerprint(view)
	local parts = { view.title, view.count or "", view.icon or "", view.text or "", view.quest or "", view.body or "", view.reward or "",
		view.button or "", view.browsing and "b" or "", view.need and (view.need.key or view.need.text) or "",
		table.concat(view.objectives, "|") }
	for i = 1, #view.here do
		parts[#parts + 1] = "+" .. view.here[i].text .. (view.here[i].how or "")
	end
	for i = 1, #view.next do
		parts[#parts + 1] = view.next[i].text
	end
	return table.concat(parts, "\n")
end

-- The clock moves every second. Only its own line is written again.
function Card:SetTimeText(text, id)
	local need = self.view and self.view.need
	if text and self.frame and need and need.id == (id or "timer") then
		self.frame.needText:SetText(text)
	end
end

function Card:IsShown()
	return self.frame and self.frame:IsShown() or false
end

function Card:Update()
	local frame = self.frame
	if not frame then
		return
	end
	-- The full window says all of this and more, so only one of them is open.
	local planner = ns.Viewer and ns.Viewer.frame
	if ns.db.card.shown == false or (ns:IsSidelined() and not ns.Inside:Active()) or (planner and planner:IsShown()) then
		frame:Hide()
		return
	end
	local view = self:Describe()
	self.view = view
	local print = fingerprint(view)
	if print ~= self.fingerprint then
		self.fingerprint = print
		frame.title:SetText(view.title)
		Skin.Ink(frame.title, view.browsing and "headWarn" or "headMuted")
		frame.count:SetText(view.count or "")
		frame.progress:Set(WIDTH - 2 * Skin.Inset(), view.progress, view.browsing and "warn" or "bar")
		local y = 31 + layoutNow(frame, view)
		y = layoutNext(frame, view, y)
		y = layoutNeed(frame, view.need, y)
		frame:SetHeight(y + 1)
		if not view.step then
			setHover(false)
		end
		if self.tooltip then
			self:ShowTooltip()
		end
	end
	-- The same words can come to mean another place.
	local need = view.need
	if need then
		frame.needGo.action, frame.needGo.target = need.action, need.target
	end
	frame.undo:SetShown(ns.undo ~= nil)
	frame.title:SetWidth(WIDTH - (ns.undo and 156 or 112))
	self:UpdateWelcome()
	frame:Show()
end

function Card:SetClickable(clickable)
	local frame = self.frame
	if not frame then
		return
	end
	frame:EnableMouse(clickable)
	for _, button in ipairs({ frame.open, frame.prev, frame.skip, frame.undo, frame.button, frame.other, frame.needGo, frame.needHide, frame.welcome, frame.welcome.ok, frame.welcome.change }) do
		button:EnableMouse(clickable)
	end
	if not clickable then
		self:HideTooltip()
		setHover(false)
	end
end

function Card:SetShown(shown)
	ns.db.card.shown = shown and true or false
	self:Update()
	if ns.Arrow then
		ns.Arrow:Update()
	end
end

function Card:ApplySkin()
	self.fingerprint = nil
	self:Update()
end
