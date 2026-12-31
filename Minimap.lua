-- Minimap button that toggles the guide window.

local ADDON, ns = ...

ns.Minimap = {}
local MinimapButton = ns.Minimap
local L = ns.L

local BUTTON_NAME = "TrailstoneMinimapButton"
-- Upper left of the ring, counted from the right, against the clock.
local DEFAULT_ANGLE = 135
local EDGE_GAP = 8

local function paint(texture, r, g, b, a)
	if texture.SetColorTexture then
		texture:SetColorTexture(r, g, b, a)
	else
		texture:SetTexture(r, g, b, a)
	end
end

local function shown()
	return not (ns.db and ns.db.minimap and ns.db.minimap.hide)
end

local function place(button)
	if not button then
		return
	end
	button:ClearAllPoints()
	local angle = ns.db and ns.db.minimap and ns.Compat.Number(ns.db.minimap.degrees) or DEFAULT_ANGLE
	local reach = Minimap and ns.Compat.Number(Minimap:GetWidth()) or 0
	if reach > 0 then
		reach = reach / 2 + EDGE_GAP
		local x, y = math.cos(math.rad(angle)) * reach, math.sin(math.rad(angle)) * reach
		-- The button keeps its own size, so the minimap's scale goes into the distance.
		local ratio = Minimap:GetEffectiveScale() / button:GetEffectiveScale()
		button:SetPoint("CENTER", Minimap, "CENTER", x * ratio, y * ratio)
	else
		button:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -168, -28)
	end
	button:SetAlpha(ns.db and ns.db.hidden and 0.45 or 1)
	button:SetScale(1)
	button:Raise()
end

local function applyVisibility(button)
	if not button then
		return
	end
	if shown() then
		button:Show()
	else
		button:Hide()
	end
end

-- The button follows the mouse around the edge of the minimap.
function MinimapButton:FollowMouse()
	local scale = Minimap:GetEffectiveScale()
	local x, y = GetCursorPosition()
	local cx, cy = Minimap:GetCenter()
	x, y = ns.Compat.Number(x), ns.Compat.Number(y)
	if x and y and cx and scale > 0 then
		ns.db.minimap.degrees = math.floor(math.deg(math.atan2(y / scale - cy, x / scale - cx)) + 0.5) % 360
		place(self.button)
	end
end

function MinimapButton:Create()
	if self.button then
		place(self.button)
		applyVisibility(self.button)
		return
	end

	local button = _G[BUTTON_NAME]
	if not button then
		button = CreateFrame("Button", BUTTON_NAME, UIParent)
	end
	button:SetParent(UIParent)
	button:SetSize(32, 32)
	button:SetFrameStrata("DIALOG")
	button:SetFrameLevel(200)
	button:SetAlpha(1)
	button:SetClampedToScreen(true)
	button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	button:EnableMouse(true)

	if not button.trailstoneBorder then
		button.trailstoneBorder = button:CreateTexture(nil, "BACKGROUND")
		button.trailstoneBack = button:CreateTexture(nil, "BORDER")
		button.icon = button:CreateTexture(nil, "ARTWORK")
	end
	button.trailstoneBorder:SetAllPoints()
	if ns.Skin then
		ns.Skin.Paint(button.trailstoneBorder, ns.Skin.colors.border)
		button.trailstoneBack:ClearAllPoints()
		button.trailstoneBack:SetPoint("TOPLEFT", 2, -2)
		button.trailstoneBack:SetPoint("BOTTOMRIGHT", -2, 2)
		ns.Skin.Paint(button.trailstoneBack, ns.Skin.colors.bg)
	else
		paint(button.trailstoneBorder, 0.85, 0.68, 0.22, 1)
		button.trailstoneBack:ClearAllPoints()
		button.trailstoneBack:SetPoint("TOPLEFT", 2, -2)
		button.trailstoneBack:SetPoint("BOTTOMRIGHT", -2, 2)
		paint(button.trailstoneBack, 0.08, 0.07, 0.05, 0.95)
	end
	button.icon:SetSize(22, 22)
	button.icon:ClearAllPoints()
	button.icon:SetPoint("CENTER")
	button.icon:SetTexture("Interface\\AddOns\\Trailstone\\Media\\logo.tga")
	if button.GetRegions then
		local regions = { button:GetRegions() }
		for i = 1, #regions do
			local region = regions[i]
			local texture = region and region.GetTexture and region:GetTexture()
			if type(texture) == "string" then
				local ok, matched = pcall(string.find, texture, "MiniMap%-TrackingBorder")
				if ok and matched then
					region:Hide()
				end
			end
		end
	end
	button:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square")

	button:SetScript("OnClick", function(_, mouse)
		if ns.db.hidden or (IsControlKeyDown and IsControlKeyDown()) then
			ns:SetHidden(not ns.db.hidden)
		elseif mouse == "RightButton" then
			ns:ResumeFollow()
		elseif IsShiftKeyDown and IsShiftKeyDown() and ns.Config then
			ns.Config:Toggle()
		elseif ns.Viewer then
			ns.Viewer:Toggle()
		end
	end)
	button:RegisterForDrag("LeftButton")
	button:SetScript("OnDragStart", function(self)
		if Minimap then
			GameTooltip:Hide()
			self:SetScript("OnUpdate", function() MinimapButton:FollowMouse() end)
		end
	end)
	button:SetScript("OnDragStop", function(self)
		self:SetScript("OnUpdate", nil)
	end)
	button:SetScript("OnHide", function(self)
		self:SetScript("OnUpdate", nil)
	end)
	button:SetScript("OnEnter", function(self)
		if not GameTooltip then
			return
		end
		GameTooltip:SetOwner(self, "ANCHOR_LEFT")
		GameTooltip:SetText(L["Trailstone"])
		if ns.db.hidden then
			GameTooltip:AddLine(L["Click to show everything again"], 1, 1, 1)
			GameTooltip:Show()
			return
		end
		GameTooltip:AddLine(L["Left-click to show or hide the guide"], 1, 1, 1)
		GameTooltip:AddLine(L["Right-click to follow your quests again"], 1, 1, 1)
		GameTooltip:AddLine(L["Shift-click to open settings"], 1, 1, 1)
		GameTooltip:AddLine(L["Ctrl-click to hide or show everything"], 1, 1, 1)
		GameTooltip:AddLine(L["Drag to move it around the minimap"], 1, 1, 1)
		GameTooltip:Show()
	end)
	button:SetScript("OnLeave", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
	end)

	place(button)
	if C_Timer and C_Timer.After then
		ns.Events.After(0.5, function()
			place(button)
			applyVisibility(button)
		end)
	end
	applyVisibility(button)
	self.button = button
end

function MinimapButton:ShowState()
	place(self.button)
end

function MinimapButton:ApplySkin()
	local button = self.button
	if not button or not ns.Skin then
		return
	end
	if button.trailstoneBorder then
		ns.Skin.Paint(button.trailstoneBorder, ns.Skin.colors.border)
	end
	if button.trailstoneBack then
		ns.Skin.Paint(button.trailstoneBack, ns.Skin.colors.bg)
	end
end

function MinimapButton:Toggle()
	if not self.button then
		self:Create()
	end
	if not self.button then
		return
	end
	ns.db.minimap.hide = shown()
	applyVisibility(self.button)
end
