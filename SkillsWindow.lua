-- Floating list of class skills ready to train.

local ADDON, ns = ...

ns.SkillsWindow = {}
local SkillsWindow = ns.SkillsWindow
local L = ns.L
local Skin = ns.Skin
local Compat = ns.Compat

local WIDTH = 292
local MAX_ROWS = 8
local ICON = 28
local ROW_GAP = 6

local function saveFrame(frame)
	local point, _, _, x, y = frame:GetPoint(1)
	ns.db.skills = ns.db.skills or {}
	ns.db.skills.point = point
	ns.db.skills.x = x
	ns.db.skills.y = y
end

function SkillsWindow:Create()
	if self.frame and self.frame.skinVersion == Skin.VERSION then
		return
	end
	Skin.RetireOlder("TrailstoneSkills")
	local db = ns.db.skills or { point = "LEFT", x = 24, y = 40 }
	local frame = CreateFrame("Frame", "TrailstoneSkills" .. Skin.VERSION, UIParent)
	frame:SetSize(WIDTH, 168)
	frame:SetClampedToScreen(true)
	frame:SetPoint(db.point or "LEFT", UIParent, db.point or "LEFT", db.x or 24, db.y or 40)
	frame:SetMovable(true)
	frame:SetToplevel(true)
	frame:EnableMouse(true)
	frame:RegisterForDrag("LeftButton")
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
	frame:Hide()
	Skin.Panel(frame)
	frame.skinVersion = Skin.VERSION

	Skin.Header(frame, L["Skills to learn"], function()
		SkillsWindow:Dismiss()
	end)

	local hint = Skin.Text(frame, "body")
	hint:SetPoint("TOPLEFT", 16, -42)
	hint:SetPoint("TOPRIGHT", -16, -42)
	hint:SetJustifyH("LEFT")
	Skin.Ink(hint, "muted")
	frame.hint = hint

	frame.rows = {}
	for i = 1, MAX_ROWS do
		local row = CreateFrame("Frame", nil, frame)
		row.icon = Skin.Icon(row, ICON)
		row.icon:SetPoint("LEFT", 0, 0)
		row.cost = Skin.Text(row, "body")
		row.cost:SetPoint("RIGHT", 0, 0)
		row.cost:SetJustifyH("RIGHT")
		Skin.Ink(row.cost, "muted")
		row.name = Skin.Text(row, "body")
		row.name:SetPoint("TOPLEFT", ICON + 8, -1)
		row.name:SetPoint("RIGHT", row.cost, "LEFT", -6, 0)
		row.name:SetWordWrap(false)
		row.name:SetJustifyH("LEFT")
		Skin.Ink(row.name, "text")
		row.meta = Skin.Text(row, "caption")
		row.meta:SetPoint("TOPLEFT", row.name, "BOTTOMLEFT", 0, -2)
		Skin.Ink(row.meta, "muted")
		row:Hide()
		frame.rows[i] = row
	end

	local more = Skin.Text(frame, "body")
	Skin.Ink(more, "muted")
	frame.more = more

	-- Like a receipt: the sum and the purse stand under the costs.
	frame.sumLine = frame:CreateTexture(nil, "ARTWORK")
	frame.sumLine:SetHeight(1)
	Skin.Paint(frame.sumLine, Skin.colors.border)
	local function sum(label, role)
		local name, amount = Skin.Text(frame, "body"), Skin.Text(frame, "body")
		name:SetText(label)
		amount:SetJustifyH("RIGHT")
		Skin.Ink(name, role)
		Skin.Ink(amount, role)
		return name, amount
	end
	frame.totalName, frame.total = sum(L["Total"], "text")
	frame.purseName, frame.purse = sum(L["You have"], "muted")

	local go = Skin.TextButton(frame, L["Take me there"])
	go:SetPoint("BOTTOMRIGHT", -16, 14)
	go:SetText(L["Take me there"])
	go:SetPrimary(true)
	go:SetScript("OnClick", function()
		ns:GuideToClassTrainer()
	end)
	frame.go = go

	self.frame = frame
	if ns.ApplyScale then
		ns:ApplyScale()
	end
end

function SkillsWindow:ApplySkin()
	local frame = self.frame
	if not frame then
		return
	end
	Skin.Ink(frame.hint, "muted")
	Skin.Ink(frame.more, "muted")
	for i = 1, #(frame.rows or {}) do
		local row = frame.rows[i]
		Skin.Ink(row.name, "text")
		Skin.Ink(row.meta, "muted")
		Skin.Ink(row.cost, "muted")
	end
	self:Update()
end

function SkillsWindow:Dismiss()
	if self.frame then
		ns.Skills:Told()
		self.frame:Hide()
		ns:RequestRefresh()
	end
end

function SkillsWindow:IsShown()
	return self.frame and self.frame:IsShown() or false
end

-- It opens by itself for new lessons, in a quiet moment. Closing it lasts until there is something new.
function SkillsWindow:Wanted()
	return ns.Crossroads.settled and not ns.Crossroads:IsShown() and not ns.db.hidden and not ns.Reminders:IsOff("skills")
		and ns.db.showAdvice ~= false and not Compat.IsDead() and not Compat.OnTaxi() and not Compat.InInstance() and ns.Skills:HasNews()
end

function SkillsWindow:ShowNow()
	self:Update(true)
end

function SkillsWindow:Update(force)
	if not self.frame then
		self:Create()
	end
	local frame = self.frame
	if not frame or not ns.Skills then
		return
	end
	local list = ns.Skills:Pending()
	if #list == 0 then
		frame:Hide()
		-- Everything is learned, so the errand is over.
		if ns.nav and ns.nav.kind == "class" and ns.nav.learning then
			ns:ClearTrainerNav()
			ns:RequestRefresh()
		end
		return
	end
	if not force then
		if ns.Combat.fighting then
			frame:Hide()
			return
		end
		if not frame:IsShown() and not self:Wanted() then
			return
		end
	end

	local trainer = ns.Trainers:FindNearest("class")
	local way = trainer and ns.Trips:Say(ns.Trips:Plan(trainer))
	local hint = trainer and L["%s in %s teaches these."]:format(trainer.name, trainer.town) or L["Ready at your class trainer."]
	frame.hint:SetWidth(WIDTH - 32)
	frame.hint:SetText(way and hint .. " " .. way or hint)
	frame.go:SetShown(trainer ~= nil and not (ns.nav and ns.nav.kind == "class"))
	local shown = math.min(#list, MAX_ROWS)
	local top = 44 + Skin.TextHeight(frame.hint, "body")
	local rowHeight = math.max(ICON, Skin.Line("body") + Skin.Line("caption") - 4)
	for i = 1, MAX_ROWS do
		local row = frame.rows[i]
		row:SetSize(WIDTH - 32, rowHeight)
		row:ClearAllPoints()
		row:SetPoint("TOPLEFT", 16, -top - ((i - 1) * (rowHeight + ROW_GAP)))
		local skill = list[i]
		if skill and i <= shown then
			row.icon:Set(skill.icon or "Interface\\Icons\\INV_Misc_QuestionMark")
			row.name:SetText(skill.name or L["Unknown skill"])
			local level = L["Level %d"]:format(skill.level or 0)
			row.meta:SetText(skill.rank and skill.rank ~= "" and skill.rank .. " · " .. level or level)
			if skill.cost then
				local text = ns:FormatMoney(skill.cost)
				if skill.exact == false then
					text = L["about %s"]:format(text)
				end
				row.cost:SetText(text)
			else
				row.cost:SetText(L["See trainer"])
			end
			row:Show()
		else
			row:Hide()
		end
	end
	if #list > MAX_ROWS then
		frame.more:SetText(L["%d more at the trainer."]:format(#list - MAX_ROWS))
		frame.more:Show()
	else
		frame.more:SetText("")
		frame.more:Hide()
	end
	local total, exact = ns.Skills:TotalCost()
	if total > 0 then
		local text = ns:FormatMoney(total)
		if not exact then
			text = L["about %s"]:format(text)
		end
		local money = Compat.Money()
		frame.total:SetText(text)
		Skin.Ink(frame.total, money < total and "warn" or "text")
		frame.purse:SetText(ns:FormatMoney(money))
	else
		frame.total:SetText("")
		frame.purse:SetText("")
	end
	local line = Skin.Line("body")
	local y = top + shown * (rowHeight + ROW_GAP)
	if #list > MAX_ROWS then
		frame.more:SetPoint("TOPLEFT", 16, -y)
		y = y + line + ROW_GAP
	end
	for _, part in ipairs({ frame.sumLine, frame.totalName, frame.purseName }) do
		part:SetShown(total > 0)
	end
	if total > 0 then
		frame.sumLine:SetPoint("TOPLEFT", 16, -y - 2)
		frame.sumLine:SetPoint("TOPRIGHT", -16, -y - 2)
		y = y + 10
		frame.totalName:SetPoint("TOPLEFT", 16, -y)
		frame.total:SetPoint("TOPRIGHT", -16, -y)
		y = y + line
		frame.purseName:SetPoint("TOPLEFT", 16, -y)
		frame.purse:SetPoint("TOPRIGHT", -16, -y)
		y = y + line
	end
	frame:SetHeight(y + (frame.go:IsShown() and 44 or 0) + 10)
	frame:Show()
end

-- Out of the way in a fight, and back after it.
ns.Events:On("PLAYER_REGEN_DISABLED", function() ns:RequestRefresh() end)
ns.Events:On("PLAYER_REGEN_ENABLED", function() ns:RequestRefresh() end)
