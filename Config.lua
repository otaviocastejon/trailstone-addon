-- Settings window and game options canvas.

local ADDON, ns = ...

ns.Config = {}
local Config = ns.Config
local L = ns.L
local Skin = ns.Skin

local WINDOW_WIDTH = 360
local WINDOW_HEIGHT = 746

local function refreshOpen()
	if Config.frame and Config.frame:IsShown() then
		Config:Refresh()
	end
	if Config.canvas and Config.canvas:IsShown() then
		Config:RefreshCanvas()
	end
end

local function addToggle(parent, y, label, getter, setter)
	local toggle = Skin.Toggle(parent, label)
	toggle:SetPoint("TOPLEFT", 18, y)
	toggle.onToggle = function(checked)
		setter(checked)
		refreshOpen()
	end
	toggle.getter = getter
	return toggle
end

local function addSection(parent, y, text)
	local label = Skin.Text(parent, "caption")
	label:SetPoint("TOPLEFT", 18, y)
	label:SetText(text)
	Skin.Ink(label, "muted")
	label.skinSection = true
	return label
end

function Config:BuildControls(parent)
	local controls = {}
	addSection(parent, -16, L["Guide"])
	controls.autoSync = addToggle(parent, -40, L["Follow level and quests"], function()
		return ns.char and ns.char.autoSync ~= false
	end, function(checked)
		ns:SetAutoSync(checked)
	end)
	controls.hideDone = addToggle(parent, -64, L["Hide completed steps"], function()
		return ns.db and ns.db.hideCompleted ~= false
	end, function(checked)
		ns.db.hideCompleted = checked and true or false
		if ns.Viewer then
			ns.Viewer.fingerprint = nil
			ns.Viewer:Update()
		end
	end)
	controls.showAdvice = addToggle(parent, -88, L["Show advice"], function()
		return ns.db and ns.db.showAdvice ~= false
	end, function(checked)
		ns.db.showAdvice = checked and true or false
		if ns.Viewer then
			ns.Viewer.fingerprint = nil
		end
		ns:RequestRefresh()
	end)

	local reminders = Skin.TextButton(parent, L["Reminders"])
	reminders:SetPoint("TOPRIGHT", -18, -86)
	reminders:SetScript("OnClick", function()
		ns.Reminders:Toggle()
	end)
	controls.reminders = reminders
	local record = Skin.TextButton(parent, L["Leveling record"])
	record:SetPoint("TOPRIGHT", -18, -118)
	record:SetScript("OnClick", function()
		ns.Record:Toggle()
	end)
	controls.record = record

	addSection(parent, -122, L["Windows"])
	controls.showCard = addToggle(parent, -146, L["Show step card"], function()
		return ns.db and ns.db.card and ns.db.card.shown ~= false
	end, function(checked)
		ns.Card:SetShown(checked)
	end)
	controls.showArrow = addToggle(parent, -170, L["Show arrow"], function()
		return ns.db and ns.db.showArrow ~= false
	end, function(checked)
		ns.db.showArrow = checked and true or false
		if ns.Arrow then
			ns.Arrow:Update()
		end
	end)
	controls.showMinimap = addToggle(parent, -194, L["Show minimap button"], function()
		return not (ns.db and ns.db.minimap and ns.db.minimap.hide)
	end, function(checked)
		ns.db.minimap = ns.db.minimap or {}
		ns.db.minimap.hide = not checked
		if ns.Minimap then
			ns.Minimap:Create()
		end
	end)
	controls.showWaypoints = addToggle(parent, -218, L["Show waypoint pins"], function()
		return ns.db and ns.db.showWaypoints ~= false
	end, function(checked)
		ns.db.showWaypoints = checked and true or false
		if ns.Waypoint then
			ns.Waypoint:Update()
		end
	end)
	controls.lock = addToggle(parent, -242, L["Lock windows"], function()
		return ns.db and ns.db.locked and true or false
	end, function(checked)
		ns:SetLocked(checked)
	end)

	addSection(parent, -276, L["Look"])
	local function addChoices(y, list, width, current, choose)
		local buttons = {}
		for i = 1, #list do
			local choice = list[i]
			local button = Skin.Button(parent, width, 24)
			button:SetPoint("TOPLEFT", 18 + ((i - 1) * (width + 4)), y)
			button:SetText(L[choice.name] or choice.name)
			button.choiceId = choice.id
			button.current = current
			button:SetScript("OnClick", function()
				choose(choice.id)
				refreshOpen()
			end)
			buttons[i] = button
		end
		return buttons
	end
	controls.skins = addChoices(-298, Skin.skins, 105, function()
		return Skin.current
	end, function(id)
		ns:SetSkin(id)
	end)
	for i = 1, #controls.skins do
		local button, colors = controls.skins[i], Skin.skins[i].colors
		button:ClearAllPoints()
		button:SetPoint("TOPLEFT", 18 + ((i - 1) % 3) * 109, -298 - math.floor((i - 1) / 3) * 28)
		-- Ground, accent, and text of the skin, so it can be told before it is tried.
		button.labelRight = 12
		local ground = { colors.bg[1], colors.bg[2], colors.bg[3], 1 }
		for place, color in ipairs({ ground, colors.accent, colors.text }) do
			local patch = button:CreateTexture(nil, "ARTWORK")
			patch:SetSize(7, 12)
			patch:SetPoint("LEFT", 1 + place * 7, 0)
			Skin.Paint(patch, color)
		end
	end

	local function addRow(y, text, list, current, choose)
		local label = Skin.Text(parent, "body")
		label:SetPoint("TOPLEFT", 18, y - 6)
		label:SetText(text)
		Skin.Ink(label, "text")
		local buttons = addChoices(y, list, 74, current, choose)
		for i = 1, #buttons do
			buttons[i]:ClearAllPoints()
			buttons[i]:SetPoint("TOPRIGHT", -18 - ((#buttons - i) * 78), y)
		end
		return buttons
	end
	controls.sizes = addRow(-364, L["Text size"], Skin.textSizes, function()
		return Skin.textSize
	end, function(id)
		ns:SetTextSize(id)
	end)
	controls.combat = addRow(-400, L["In combat"], ns.Combat.modes, function()
		return ns.db and ns.db.combat or "dim"
	end, function(id)
		ns.db.combat = id
		ns.Combat:Refresh()
	end)

	controls.groups = addRow(-436, L["Group quests"], ns.groupModes, function()
		return ns.db and ns.db.groupQuests or "ask"
	end, function(id)
		ns.db.groupQuests = id
		ns:RequestRefresh()
	end)

	controls.autoQuest = addRow(-472, L["Auto quests"], ns.AutoQuest.modes, function()
		return ns.db and ns.db.autoQuest or "off"
	end, function(id)
		ns.db.autoQuest = id
	end)

	controls.hardcore = addRow(-508, L["Hardcore care"], ns.hardcoreModes, function()
		return ns.char and ns.char.hardcore or "auto"
	end, function(id)
		ns.char.hardcore = id
		ns.Keep:Forget()
		ns:SyncProgress("sync")
		ns:RequestRefresh()
	end)

	controls.partyLine = addRow(-544, L["Share counts in party"], ns.Party.modes, function()
		return ns.db and ns.db.partyLine or "off"
	end, function(id)
		ns.db.partyLine = id
		ns.Party.sent = nil
		ns.Party:Note()
		ns:RequestRefresh()
	end)

	local scaleLabel = Skin.Text(parent, "body")
	scaleLabel:SetPoint("TOPLEFT", 18, -590)
	scaleLabel:SetText(L["Window scale"])
	Skin.Ink(scaleLabel, "text")
	controls.scaleLabel = scaleLabel

	local scaleValue = Skin.Text(parent, "caption")
	scaleValue:SetPoint("TOPRIGHT", -18, -590)
	Skin.Ink(scaleValue, "muted")
	scaleValue:SetText("1.00")
	controls.scaleValue = scaleValue

	local slider = CreateFrame("Slider", nil, parent)
	slider:SetPoint("TOPLEFT", 18, -612)
	slider:SetPoint("TOPRIGHT", -18, -612)
	slider:SetHeight(16)
	slider:SetOrientation("HORIZONTAL")
	slider:SetMinMaxValues(0.8, 1.3)
	slider:SetValueStep(0.05)
	slider:SetObeyStepOnDrag(true)
	local track = slider:CreateTexture(nil, "BACKGROUND")
	track:SetPoint("LEFT", 0, 0)
	track:SetPoint("RIGHT", 0, 0)
	track:SetHeight(4)
	Skin.Paint(track, Skin.colors.track)
	local thumb = slider:CreateTexture(nil, "OVERLAY")
	thumb:SetSize(14, 18)
	Skin.Paint(thumb, Skin.colors.accent)
	slider:SetThumbTexture(thumb)
	slider:SetValue(ns.db and ns.db.scale or 1)
	slider:SetScript("OnValueChanged", function(self, value)
		if self.silent then
			return
		end
		ns:SetScale(value)
		refreshOpen()
	end)
	controls.scale = slider

	local report = Skin.Button(parent, 150, 22)
	report:SetPoint("BOTTOMLEFT", 18, 38)
	report:SetText(L["Report a problem"])
	report:SetScript("OnClick", function()
		ns.Report:Open()
	end)
	controls.report = report

	local reset = Skin.Button(parent, 150, 22)
	reset:SetPoint("BOTTOMRIGHT", -18, 38)
	reset:SetText(L["Reset positions"])
	reset:SetScript("OnClick", function()
		ns:ResetPositions()
		refreshOpen()
	end)
	controls.reset = reset

	local madeBy = Skin.Text(parent, "caption")
	madeBy:SetPoint("BOTTOM", 0, 14)
	madeBy:SetText(L["Made by %s"]:format(ns.MADE_BY))
	Skin.Ink(madeBy, "muted")
	controls.madeBy = madeBy

	parent.controls = controls
	return controls
end

function Config:RefreshControls(parent)
	local controls = parent and parent.controls
	if not controls and parent and parent.body then
		controls = parent.body.controls
	end
	if not controls then
		return
	end
	for _, toggle in pairs(controls) do
		if toggle and toggle.getter and toggle.SetChecked then
			toggle:SetChecked(toggle.getter() and true or false)
		end
	end
	local scale = ns.db and ns.db.scale or 1
	if controls.scale then
		controls.scale.silent = true
		controls.scale:SetValue(scale)
		controls.scale.silent = false
	end
	if controls.scaleValue then
		controls.scaleValue:SetFormattedText("%.2f", scale)
	end
	for _, group in ipairs({ controls.skins or {}, controls.sizes or {}, controls.combat or {}, controls.groups or {}, controls.autoQuest or {}, controls.hardcore or {}, controls.partyLine or {} }) do
		for i = 1, #group do
			group[i]:SetChosen(group[i].choiceId == group[i].current())
		end
	end
end

function Config:ApplySkin()
	self:Refresh()
	self:RefreshCanvas()
end

function Config:Refresh()
	self:RefreshControls(self.body or self.frame)
end

function Config:RefreshCanvas()
	self:RefreshControls(self.canvas)
end

function Config:Create()
	if self.frame then
		return
	end

	Skin.RetireOlder("TrailstoneConfigWindow")
	local frameName = "TrailstoneConfigWindow" .. (Skin.VERSION or 6)
	local frame = CreateFrame("Frame", frameName, UIParent)
	frame:SetSize(WINDOW_WIDTH, WINDOW_HEIGHT)
	frame:SetClampedToScreen(true)
	frame:SetPoint("CENTER", UIParent, "CENTER", -220, 20)
	frame:SetMovable(true)
	frame:EnableMouse(true)
	frame:RegisterForDrag("LeftButton")
	frame:SetFrameStrata("DIALOG")
	frame:SetScript("OnDragStart", frame.StartMoving)
	frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
	Skin.Panel(frame)

	Skin.Header(frame, L["Settings"])

	local body = CreateFrame("Frame", nil, frame)
	body:SetPoint("TOPLEFT", 0, -40)
	body:SetPoint("BOTTOMRIGHT", 0, 0)
	self:BuildControls(body)
	frame.body = body
	frame.controls = body.controls

	Skin.CloseOnEscape(frameName)

	frame:Hide()
	self.frame = frame
	self.body = body
	self:Refresh()
end

local function placeSettings(frame)
	frame:ClearAllPoints()
	local guide = ns.Viewer and ns.Viewer.frame
	if guide and guide:IsShown() then
		frame:SetPoint("TOPRIGHT", guide, "TOPLEFT", -8, 0)
	else
		frame:SetPoint("CENTER", UIParent, "CENTER", -220, 20)
	end
end

function Config:Toggle()
	self:Create()
	if self.frame:IsShown() then
		self.frame:Hide()
	else
		placeSettings(self.frame)
		self:Refresh()
		self.frame:Show()
	end
end

function Config:RegisterGameSettings()
	if self.canvas then
		return
	end

	Skin.RetireOlder("TrailstoneSettingsCanvas")
	local canvas = CreateFrame("Frame", "TrailstoneSettingsCanvas" .. (Skin.VERSION or 6), UIParent)
	canvas:SetSize(560, 580)
	canvas.name = L["Trailstone"]
	-- The game's options page is shorter than the list, so it scrolls.
	local scroll, body = Skin.Scroll(canvas, WINDOW_WIDTH)
	scroll:ClearAllPoints()
	scroll:SetPoint("TOPLEFT", 4, -4)
	scroll:SetPoint("BOTTOMRIGHT", -24, 4)
	body:SetHeight(WINDOW_HEIGHT - 40)
	self:BuildControls(body)
	canvas.body = body
	canvas:SetScript("OnShow", function()
		Config:RefreshCanvas()
	end)
	canvas:Hide()
	self.canvas = canvas
	self:RefreshCanvas()

	if Settings and Settings.RegisterCanvasLayoutCategory and Settings.RegisterAddOnCategory then
		local category = Settings.RegisterCanvasLayoutCategory(canvas, L["Trailstone"])
		Settings.RegisterAddOnCategory(category)
		self.category = category
	elseif InterfaceOptions_AddCategory then
		InterfaceOptions_AddCategory(canvas)
	end
end
