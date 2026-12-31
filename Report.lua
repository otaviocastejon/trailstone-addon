-- A short text a tester can paste when a step or the arrow is wrong.
-- It never holds a character, realm, or account name.

local ADDON, ns = ...

ns.Report = {}
local Report = ns.Report
local Compat = ns.Compat
local L = ns.L
local Skin = ns.Skin

local WIDTH = 440

Report.kinds = {
	{ id = "place", name = "Wrong place" },
	{ id = "step", name = "Wrong step" },
	{ id = "offer", name = "Quest not offered" },
}

local function plain(value)
	if value == nil or Compat.IsSecret(value) then
		return "?"
	end
	return tostring(value)
end

local function questState(questId)
	local quest = ns.Quest
	if quest:IsTurnedIn(questId) then
		return "done"
	elseif quest.failed[questId] then
		return "failed"
	elseif quest:IsOnQuest(questId) then
		return quest:IsReadyToTurnIn(questId) and "ready" or "held"
	end
	return "not held"
end

function Report:Text(kind)
	local lines = {}
	local function add(name, value)
		lines[#lines + 1] = name .. ": " .. value
	end
	add("Trailstone", ns.VERSION)
	for i = 1, #self.kinds do
		if self.kinds[i].id == kind then
			add("Problem", self.kinds[i].name)
		end
	end
	local version, build = Compat.Call(GetBuildInfo)
	add("Game", plain(version) .. " " .. plain(build) .. " " .. plain(Compat.Call(GetLocale)))
	add("Character", ("%s %s, level %d"):format(plain(Compat.PlayerRace()), plain(Compat.PlayerClass()), ns:PlayerLevel()))
	local step, guide = ns:GetCurrentStep()
	if step then
		local index, plan = ns:GetPlanIndex()
		add("Route", guide.id)
		add("Step", ("%d, stop %d of %d, %s"):format(step.index, plan[index or 1] and plan[index or 1].stop or 0, plan.stops,
			ns.char.manualHold and "browsing" or "following"))
		add("Says", plain(ns:GetStepTitle(step)))
		local point = ns:GetNavPoint()
		if point then
			add("Arrow", ("%d %.2f %.2f"):format(point.mapId, point.x, point.y))
		end
		local entries = ns:StepQuestEntries(step)
		for i = 1, #entries do
			add("Quest", ("%d %s, %s"):format(entries[i].quest, entries[i].action or "do", questState(entries[i].quest)))
		end
	else
		add("Route", "none")
	end
	local mapId = Compat.PlayerMap()
	local x, y = Compat.PlayerMapPos(mapId)
	add("Standing", x and ("%s %.2f %.2f"):format(plain(mapId), x * 100, y * 100) or plain(mapId))
	if ns.nav then
		add("Errand", plain(ns.nav.kind))
	end
	local skips = ns.recentSkips or {}
	if #skips > 0 then
		add("Skipped", table.concat(skips, ", "))
	end
	local left = {}
	for _, item in ipairs(guide and ns:GetLeftOut(guide) or {}) do
		left[#left + 1] = item.step.index .. " " .. item.reason
	end
	if #left > 0 then
		add("Left out", table.concat(left, ", ", 1, math.min(#left, 20)))
	end
	local errors = ns.Events.errors
	for i = 1, #errors do
		local entry = errors[i]
		add("Error", (entry.count > 1 and entry.count .. " times: " or "") .. entry.text:sub(1, 300))
		if entry.stack then
			lines[#lines + 1] = entry.stack:sub(1, 500)
		end
	end
	if ns.Events.moreErrors then
		add("Other errors", ns.Events.moreErrors)
	end
	if #errors == 0 then
		add("Error", "none")
	end
	return table.concat(lines, "\n")
end

function Report:Create()
	if self.frame then
		return
	end
	local name = "TrailstoneReport" .. Skin.VERSION
	local frame = CreateFrame("Frame", name, UIParent)
	frame:SetWidth(WIDTH)
	frame:SetPoint("CENTER", 0, 80)
	frame:SetFrameStrata("DIALOG")
	frame:SetClampedToScreen(true)
	frame:SetMovable(true)
	frame:EnableMouse(true)
	frame:RegisterForDrag("LeftButton")
	frame:SetScript("OnDragStart", frame.StartMoving)
	frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
	Skin.Panel(frame)
	Skin.CloseOnEscape(name)
	self.frame = frame

	Skin.Header(frame, L["What went wrong?"])

	frame.kinds = {}
	local before
	for i = 1, #self.kinds do
		local kind = self.kinds[i]
		local button = Skin.TextButton(frame, L[kind.name])
		if before then
			button:SetPoint("LEFT", before, "RIGHT", 6, 0)
		else
			button:SetPoint("TOPLEFT", 16, -42)
		end
		button:SetScript("OnClick", function()
			self.kind = kind.id
			self:Fill()
		end)
		button.kind = kind.id
		frame.kinds[i] = button
		before = button
	end

	local function copyBox()
		local box = CreateFrame("EditBox", nil, frame)
		box:SetAutoFocus(false)
		box:SetFontObject(ChatFontNormal)
		box:SetWidth(WIDTH - 48)
		local back = frame:CreateTexture(nil, "BORDER")
		back:SetPoint("TOPLEFT", box, -8, 8)
		back:SetPoint("BOTTOMRIGHT", box, 8, -8)
		Skin.Paint(back, Skin.colors.current)
		Skin.Ink(box, "text")
		box:SetScript("OnEscapePressed", function()
			frame:Hide()
		end)
		return box
	end

	local box = copyBox()
	box:SetMultiLine(true)
	box:SetPoint("TOPLEFT", 24, -86)
	-- It is there to be copied, so typing puts the text back.
	box:SetScript("OnTextChanged", function(_, typed)
		if typed then
			self:Fill()
		end
	end)
	frame.box = box

	frame.hint = Skin.Text(frame, "caption")
	frame.hint:SetPoint("TOPLEFT", box, "BOTTOMLEFT", -8, -16)
	frame.hint:SetText(L["Press Ctrl+C to copy. No names are included."])
	Skin.Ink(frame.hint, "muted")

	-- The address is a second thing to copy: a click selects it.
	local address = copyBox()
	address:SetMultiLine(false)
	address:SetHeight(18)
	address:SetPoint("BOTTOMLEFT", 24, 24)
	address:SetText(ns.REPORTS)
	address:SetScript("OnTextChanged", function(_, typed)
		if typed then
			address:SetText(ns.REPORTS)
			address:HighlightText()
		end
	end)
	address:SetScript("OnEditFocusGained", function()
		address:HighlightText()
	end)
	frame.address = address

	frame.where = Skin.Text(frame, "caption")
	frame.where:SetPoint("BOTTOMLEFT", address, "TOPLEFT", -8, 14)
	frame.where:SetText(L["Then paste it on this page. Click the address to copy it too."])
	Skin.Ink(frame.where, "muted")
	frame:Hide()
end

function Report:Fill()
	local frame = self.frame
	for i = 1, #frame.kinds do
		frame.kinds[i]:SetPrimary(frame.kinds[i].kind == self.kind)
	end
	local text = self:Text(self.kind)
	frame.box:SetText(text)
	local _, breaks = text:gsub("\n", "")
	frame:SetHeight(math.max((breaks + 1) * 15, frame.box:GetHeight() or 0) + 198)
	frame.box:SetFocus()
	frame.box:HighlightText()
end

function Report:Open()
	self:Create()
	self.kind = nil
	self.frame:Show()
	self.frame:Raise()
	self:Fill()
end
