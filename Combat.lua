-- What the card, the arrow, and the full window do while the character fights.

local ADDON, ns = ...

ns.Combat = {}
local Combat = ns.Combat
local Skin = ns.Skin

local FADE = 0.2
local RETURN_AFTER = 1.5

Combat.modes = {
	{ id = "dim", name = "Dim", alpha = 0.5 },
	{ id = "hide", name = "Hide", alpha = 0 },
	{ id = "keep", name = "Keep", alpha = 1 },
}

local fader = CreateFrame("Frame")
fader:Hide()
Combat.alpha = 1

local function mode()
	local id = ns.db and ns.db.combat
	for i = 1, #Combat.modes do
		if Combat.modes[i].id == id then
			return Combat.modes[i]
		end
	end
	return Combat.modes[1]
end

local function apply(alpha)
	Combat.alpha = alpha
	if ns.Card and ns.Card.frame then
		ns.Card.frame:SetAlpha(alpha)
	end
	if ns.Arrow and ns.Arrow.frame then
		ns.Arrow.frame:SetAlpha(alpha)
	end
end

fader:SetScript("OnUpdate", function(self, elapsed)
	self.at = math.min(1, self.at + elapsed / FADE)
	apply(self.from + (self.to - self.from) * self.at)
	if self.at >= 1 then
		self:Hide()
	end
end)

local function fadeTo(alpha)
	fader.from, fader.to, fader.at = Combat.alpha, alpha, 0
	fader:Show()
end

function Combat:Refresh()
	local target = self.fighting and mode().alpha or 1
	-- A faded window must never swallow a click meant for the fight.
	local clicks = target == 1
	if ns.Card then
		ns.Card:SetClickable(clicks)
	end
	if ns.Arrow then
		ns.Arrow:SetClickable(clicks)
	end
	fadeTo(target)
end

function Combat:Start()
	self.fighting = true
	local window = ns.Viewer and ns.Viewer.frame
	if window and window:IsShown() and mode().id ~= "keep" then
		window:Hide()
		self.reopen = true
	end
	self:Refresh()
end

function Combat:Stop()
	self.fighting = false
	self:Refresh()
	if self.reopen and C_Timer and C_Timer.After then
		ns.Events.After(RETURN_AFTER, function()
			if Combat.reopen and not Combat.fighting then
				Combat.reopen = false
				ns.Viewer:Open()
			end
		end)
	end
end

ns.Events:On("PLAYER_REGEN_DISABLED", function()
	Combat:Start()
end)
ns.Events:On("PLAYER_REGEN_ENABLED", function()
	Combat:Stop()
end)
