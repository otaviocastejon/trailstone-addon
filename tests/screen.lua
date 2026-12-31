-- The screen of the stand-in game. Widgets know only the methods the game gives their kind, and they
-- know where they are: anchors, sizes, wrapped text. So a misspelled method fails, and so does text on text.

local Screen = { turn = 0 }

local function set(text)
	local list = {}
	for word in text:gmatch("%S+") do list[word] = true end
	return list
end

local REGION = "SetPoint ClearAllPoints SetAllPoints SetSize SetWidth SetHeight GetWidth GetHeight GetSize GetLeft GetRight GetTop GetBottom GetCenter GetRect GetPoint GetNumPoints Show Hide SetShown IsShown IsVisible SetParent GetParent GetName GetObjectType IsObjectType SetAlpha GetAlpha SetScale GetScale GetEffectiveScale EnableMouse EnableMouseWheel IsMouseOver IsMouseEnabled SetScript GetScript HookScript HasScript SetIgnoreParentAlpha SetIgnoreParentScale IsForbidden "
local TEXTURE = REGION .. "SetTexture GetTexture SetTexCoord GetTexCoord SetVertexColor GetVertexColor SetColorTexture SetGradient SetRotation GetRotation SetBlendMode SetDesaturated SetDesaturation SetAtlas SetDrawLayer GetDrawLayer SetHorizTile SetVertTile SetTextureSliceMargins SetTextureSliceMode ClearTextureSlice "
local FRAME = REGION .. "CreateTexture CreateFontString CreateMaskTexture CreateLine CreateAnimationGroup RegisterEvent RegisterUnitEvent UnregisterEvent UnregisterAllEvents IsEventRegistered SetFrameStrata GetFrameStrata SetFrameLevel GetFrameLevel SetMovable IsMovable SetResizable SetUserPlaced SetClampedToScreen SetClampRectInsets SetToplevel StartMoving StartSizing StopMovingOrSizing RegisterForDrag Raise Lower GetChildren GetRegions GetNumChildren GetNumRegions SetHitRectInsets SetClipsChildren SetID GetID SetPropagateKeyboardInput EnableKeyboard SetAttribute GetAttribute "
local FONT = "SetFont GetFont SetFontObject GetFontObject CopyFontObject SetTextColor GetTextColor SetShadowColor SetShadowOffset SetSpacing SetJustifyH SetJustifyV "
local KNOWN = {
	Texture = set(TEXTURE .. "AddMaskTexture RemoveMaskTexture"),
	MaskTexture = set(TEXTURE),
	FontString = set(REGION .. FONT .. "SetText GetText SetFormattedText SetWordWrap SetNonSpaceWrap SetMaxLines GetMaxLines GetStringHeight GetStringWidth GetUnboundedStringWidth GetWrappedWidth GetNumLines GetLineHeight IsTruncated SetDrawLayer SetTextHeight SetVertexColor SetAlphaGradient"),
	Font = set(FONT .. "GetName"),
	Frame = set(FRAME),
	Button = set(FRAME .. "SetText GetText SetFormattedText GetFontString SetFontString SetNormalFontObject SetHighlightFontObject SetDisabledFontObject SetNormalTexture SetPushedTexture SetHighlightTexture SetDisabledTexture GetNormalTexture GetHighlightTexture Enable Disable SetEnabled IsEnabled RegisterForClicks Click SetButtonState GetTextWidth LockHighlight UnlockHighlight"),
	ScrollFrame = set(FRAME .. "SetScrollChild GetScrollChild SetVerticalScroll GetVerticalScroll GetVerticalScrollRange SetHorizontalScroll GetHorizontalScroll UpdateScrollChildRect"),
	Slider = set(FRAME .. "SetValue GetValue SetMinMaxValues GetMinMaxValues SetValueStep SetObeyStepOnDrag SetOrientation SetThumbTexture GetThumbTexture Enable Disable SetEnabled IsEnabled SetStepsPerPage"),
	EditBox = set(FRAME .. FONT .. "SetText GetText Insert SetFocus ClearFocus HasFocus HighlightText SetMultiLine SetAutoFocus SetMaxLetters SetNumeric SetTextInsets SetCursorPosition GetNumLetters Enable Disable SetEnabled IsEnabled"),
	PlayerModel = set(FRAME .. "SetUnit SetCreature SetDisplayInfo ClearModel SetModel SetPosition SetFacing SetCamera SetPortraitZoom SetCamDistanceScale SetAnimation RefreshUnit SetRotation SetModelScale GetModelFileID"),
	GameTooltip = set(FRAME .. "SetOwner GetOwner SetText AddLine AddDoubleLine ClearLines NumLines GetItem SetHyperlink SetItemByID FadeOut IsOwned"),
}

local POINTS = {
	TOPLEFT = { 0, 1 }, TOP = { 0.5, 1 }, TOPRIGHT = { 1, 1 }, LEFT = { 0, 0.5 }, CENTER = { 0.5, 0.5 }, RIGHT = { 1, 0.5 },
	BOTTOMLEFT = { 0, 0 }, BOTTOM = { 0.5, 0 }, BOTTOMRIGHT = { 1, 0 },
}

local function moved() Screen.turn = Screen.turn + 1 end

local function plain(text)
	text = tostring(text or "")
	return (text:gsub("|T.-|t", "WW"):gsub("|A.-|a", "WW"):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|H.-|h(.-)|h", "%1"))
end

local NARROW, WIDE = set("i j l t f r I . , : ; ' ! | ( ) [ ]"), set("m w M W @ % O Q G D H N U")
local widths = {}
-- Close to the game's own font: narrow letters a third of the size, wide ones four fifths.
local function widthOfPlain(text, size)
	local sum = widths[text]
	if not sum then
		sum = 0
		for ch in text:gmatch("[%z\1-\127\194-\244][\128-\191]*") do
			sum = sum + (ch == " " and 0.3 or NARROW[ch] and 0.32 or WIDE[ch] and 0.8 or #ch > 2 and 1 or 0.55)
		end
		widths[text] = sum
	end
	return sum * size
end

local rect

-- The lines a text takes, and the width of the longest.
local function measure(font)
	local size = font.fontSize or font.font and font.font.fontSize or 12
	local text = plain(font.text)
	if text == "" then return 0, 0, size end
	-- Arial Narrow is about a sixth narrower than the game's own letters.
	local file = font.fontFile or font.font and font.font.fontFile
	local narrow = file and file:find("ARIALN") and 0.84 or 1
	local function widthOf(part) return widthOfPlain(part, size) * narrow end
	local limit = font.wordWrap ~= false and font.width or nil
	if font.wordWrap ~= false and not limit and #font.points > 1 then
		local r = rect(font, true)
		limit = r and r.sized and r.right - r.left or nil
	end
	if font.measured and font.measured[6] == narrow and font.measured[1] == text and font.measured[2] == size and font.measured[3] == limit then
		return font.measured[4], font.measured[5], size
	end
	local lines, longest = 0, 0
	for part in (text .. "\n"):gmatch("(.-)\n") do
		local full = widthOf(part, size)
		if not limit or limit <= 0 or full <= limit then
			lines, longest = lines + 1, math.max(longest, full)
		else
			local now = 0
			lines = lines + 1
			for word, gap in part:gmatch("(%S+)(%s*)") do
				local w = widthOf(word, size)
				if now > 0 and now + w > limit then
					lines, now = lines + 1, 0
				end
				now = now + w
				longest = math.max(longest, math.min(now, limit))
				now = now + widthOf(gap, size)
			end
		end
	end
	if font.maxLines and font.maxLines > 0 then lines = math.min(lines, font.maxLines) end
	font.measured = { text, size, limit, lines, longest, narrow }
	return lines, longest, size
end

local function textSize(font)
	local lines, longest, size = measure(font)
	return longest, lines > 0 and lines * size + (lines - 1) * (font.spacing or 0) or 0
end

-- Where a widget is, in units from the lower left of the screen. Nil when nothing anchors it: the game would not draw it.
function rect(self, bare)
	if self.root then return self.root end
	if not bare and self.rectTurn == Screen.turn then return self.rect or nil end
	if self.busy then error("anchored to itself: " .. tostring(self.name or self.kind), 0) end
	local width, height = self.width, self.height
	if self.kind == "FontString" and not bare and not (width and height) then
		local w, h = textSize(self)
		width, height = width or w, height or h
	end
	self.busy = true
	width, height = width or 0, height or 0
	local x0, x1, y0, y1, xm, ym
	local points = self.points
	if #points == 0 and self.scrolledBy then
		points = { { "TOPLEFT", self.scrolledBy, "TOPLEFT", 0, self.scrolledBy.scroll or 0 } }
	end
	for i = 1, #points do
		local p = points[i]
		local other = p[2] and rect(p[2]) or not p[2] and Screen.whole
		if other then
			local at, to = POINTS[p[1]], POINTS[p[3]]
			local x = other.left + (other.right - other.left) * to[1] + p[4]
			local y = other.bottom + (other.top - other.bottom) * to[2] + p[5]
			if at[1] == 0 then x0 = x elseif at[1] == 1 then x1 = x else xm = x end
			if at[2] == 0 then y0 = y elseif at[2] == 1 then y1 = y else ym = y end
		end
	end
	self.busy = nil
	local result = false
	if (x0 or x1 or xm) and (y0 or y1 or ym) then
		local sized = x0 and x1 and true or false
		if not x0 then x0 = x1 and x1 - width or xm - width / 2 end
		if not x1 then x1 = x0 + width end
		if not y1 then y1 = y0 and y0 + height or ym + height / 2 end
		if not y0 then y0 = y1 - height end
		result = { left = x0, right = x1, bottom = y0, top = y1, sized = sized }
	end
	if bare then return result or nil end
	self.rect, self.rectTurn = result, Screen.turn
	return result or nil
end

local M = {}
function M:SetScript(name, fn) self.scripts[name] = fn end
function M:GetScript(name) return self.scripts[name] end
function M:HasScript() return true end
function M:HookScript(name, fn)
	local old = self.scripts[name]
	self.scripts[name] = old and function(...) old(...) fn(...) end or fn
end
function M:RegisterEvent(event) self.events[event] = true end
function M:UnregisterEvent(event) self.events[event] = nil end
local function reveal(self, v)
	local was = self.shown
	self.shown = v
	local fn = was ~= v and self.scripts[v and "OnShow" or "OnHide"]
	if fn then fn(self) end
end
function M:Show() reveal(self, true) end
function M:Hide() reveal(self, false) end
function M:SetShown(v) reveal(self, v and true or false) end
function M:IsShown() return self.shown end
function M:IsVisible()
	local at = self
	while at do
		if not at.shown then return false end
		at = at.parent
	end
	return true
end
function M:SetText(v)
	if v ~= nil and type(v) ~= "string" and type(v) ~= "number" then error("SetText wants text, got " .. type(v), 2) end
	self.text = v
	Screen.client.textWrites = (Screen.client.textWrites or 0) + 1
	moved()
end
function M:SetFormattedText(f, ...) self:SetText(f:format(...)) end
function M:GetText() return self.text end
function M:GetParent() return self.parent end
function M:SetParent(p)
	if type(p) == "string" then p = _G[p] end
	local old = self.parent and (self.parent.children)
	for i = old and #old or 0, 1, -1 do if old[i] == self then table.remove(old, i) end end
	self.parent = p
	if p then p.children[#p.children + 1] = self end
	moved()
end
function M:SetPoint(point, a, b, c, d)
	if not POINTS[point] then error("no such point: " .. tostring(point), 2) end
	local relative, to, x, y = self.parent, point, 0, 0
	if type(a) == "number" then
		x, y = a, b or 0
	else
		if type(a) == "string" then a = _G[a] or error("no such frame: " .. a, 2) end
		relative = a or self.parent
		if type(b) == "number" then x, y = b, c or 0 else to, x, y = b or point, c or 0, d or 0 end
	end
	if not POINTS[to] then error("no such point: " .. tostring(to), 2) end
	if type(x) ~= "number" or type(y) ~= "number" or x ~= x or y ~= y then error("an offset is not a number", 2) end
	local entry = { point, relative, to, x, y }
	moved()
	for i = 1, #self.points do
		if self.points[i][1] == point then self.points[i] = entry return end
	end
	self.points[#self.points + 1] = entry
end
function M:SetAllPoints(other)
	self.points = {}
	self:SetPoint("TOPLEFT", other or self.parent, "TOPLEFT", 0, 0)
	self:SetPoint("BOTTOMRIGHT", other or self.parent, "BOTTOMRIGHT", 0, 0)
end
function M:ClearAllPoints() self.points = {} moved() end
function M:GetNumPoints() return #self.points end
function M:GetPoint(i)
	local p = self.points[i or 1]
	if p then return p[1], p[2], p[3], p[4], p[5] end
end
function M:SetWidth(v) if type(v) ~= "number" then error("a width is not a number", 2) end self.width = v > 0 and v or nil moved() end
function M:SetHeight(v) if type(v) ~= "number" then error("a height is not a number", 2) end self.height = v > 0 and v or nil moved() end
function M:SetSize(w, h) self:SetWidth(w) self:SetHeight(h) end
function M:GetWidth()
	local r = rect(self)
	return r and r.right - r.left or self.width or self.kind == "FontString" and (textSize(self)) or 0
end
function M:GetHeight()
	local r = rect(self)
	return r and r.top - r.bottom or self.height or self.kind == "FontString" and select(2, textSize(self)) or 0
end
function M:GetSize() return self:GetWidth(), self:GetHeight() end
function M:GetLeft() local r = rect(self) return r and r.left end
function M:GetRight() local r = rect(self) return r and r.right end
function M:GetTop() local r = rect(self) return r and r.top end
function M:GetBottom() local r = rect(self) return r and r.bottom end
function M:GetCenter() local r = rect(self) if r then return (r.left + r.right) / 2, (r.top + r.bottom) / 2 end end
function M:GetRect() local r = rect(self) if r then return r.left, r.bottom, r.right - r.left, r.top - r.bottom end end
function M:SetScale(v) if type(v) ~= "number" or v <= 0 then error("a scale must be above zero", 2) end self.scale = v end
function M:GetScale() return self.scale or 1 end
function M:GetEffectiveScale() return (self.scale or 1) * (self.parent and self.parent:GetEffectiveScale() or 1) end
function M:SetAlpha(v)
	self.alpha = v
	-- As in the game: a texture has one opacity, shared with its color.
	if self.kind == "Texture" and self.color then self.color[4] = v end
end
function M:GetAlpha() return self.alpha or 1 end
function M:IsMouseOver() return false end
function M:EnableMouse(v) self.mouse = v and true or false end
function M:GetName() return self.name end
function M:GetObjectType() return self.kind end
function M:SetFrameLevel(v) self.level = v end
function M:GetFrameLevel() return self.level or 1 end
function M:SetFrameStrata(v) self.strata = v end
local front = 0
function M:Raise() front = front + 1 self.front = front end
function M:SetToplevel(v) self.toplevel = v end
function M:GetFrameStrata() return self.strata or "MEDIUM" end
local function childrenOf(self, regions)
	local list = {}
	for i = 1, #self.children do
		local kind = self.children[i].kind
		local region = kind == "Texture" or kind == "FontString" or kind == "MaskTexture"
		if region == regions then list[#list + 1] = self.children[i] end
	end
	return (table.unpack or unpack)(list)
end
function M:GetChildren() return childrenOf(self, false) end
function M:GetRegions() return childrenOf(self, true) end
function M:Enable() self.disabled = nil end
function M:Disable() self.disabled = true end
function M:SetEnabled(v) self.disabled = not v or nil end
function M:IsEnabled() return not self.disabled end

function M:SetTexture(v) self.texture = v end
function M:GetTexture() return self.texture end
function M:SetVertexColor(r, g, b, a) self.color = { r, g, b, a or 1 } end
function M:GetVertexColor() local c = self.color or { 1, 1, 1, 1 } return c[1], c[2], c[3], c[4] end
function M:SetRotation(v) if type(v) ~= "number" then error("a rotation is not a number", 2) end self.rotation = v end
function M:GetRotation() return self.rotation or 0 end

function M:SetFont(file, size) self.fontFile, self.fontSize = file, size moved() end
function M:GetFont() return self.fontFile or self.font and self.font.fontFile or "Fonts\\FRIZQT__.TTF", self.fontSize or self.font and self.font.fontSize or 12, "" end
function M:CopyFontObject(other) self.fontFile, self.fontSize = other.fontFile, other.fontSize end
function M:SetFontObject(other) self.font = type(other) == "string" and _G[other] or other moved() end
function M:SetTextColor(r, g, b, a) self.ink = { r, g, b, a or 1 } end
function M:SetSpacing(v) self.spacing = v moved() end
function M:SetWordWrap(v) self.wordWrap = v moved() end
function M:SetMaxLines(v) self.maxLines = v self.measured = nil moved() end
function M:SetJustifyH(v) self.justify = v end
function M:GetStringWidth() return (textSize(self)) end
function M:GetStringHeight() return (select(2, textSize(self))) end
function M:GetNumLines() return (measure(self)) end

function M:SetScrollChild(child) self.child = child child.scrolledBy = self moved() end
function M:GetScrollChild() return self.child end
function M:GetVerticalScroll() return self.scroll or 0 end
function M:GetVerticalScrollRange() return self.child and math.max(0, self.child:GetHeight() - self:GetHeight()) or 0 end
function M:SetVerticalScroll(v)
	self.scroll = v
	moved()
	if self.scripts.OnVerticalScroll then self.scripts.OnVerticalScroll(self, v) end
end
function M:SetValue(v)
	local was = self.value
	self.value = v
	if was ~= v and self.scripts.OnValueChanged then self.scripts.OnValueChanged(self, v) end
end
function M:GetValue() return self.value or 0 end

local function noop() end
local shared = {}
for kind, known in pairs(KNOWN) do
	local list = {}
	for name in pairs(known) do list[name] = M[name] or noop end
	list.CreateTexture = known.CreateTexture and function(self, name) return Screen.new("Texture", name, self) end or nil
	list.CreateMaskTexture = known.CreateMaskTexture and function(self, name) return Screen.new("MaskTexture", name, self) end or nil
	list.CreateFontString = known.CreateFontString and function(self, name, _, font)
		local text = Screen.new("FontString", name, self)
		if font then
			if not _G[font] then error("no such font: " .. tostring(font), 2) end
			text.font = _G[font]
		end
		return text
	end or nil
	shared[kind] = { __index = list }
end

function Screen.new(kind, name, parent)
	if not shared[kind] then error("no such widget: " .. tostring(kind), 2) end
	if type(parent) == "string" then parent = _G[parent] end
	local frame = { kind = kind, name = name, parent = parent, scripts = {}, events = {}, points = {}, children = {}, shown = true }
	setmetatable(frame, shared[kind])
	if parent then parent.children[#parent.children + 1] = frame end
	Screen.client.frames[#Screen.client.frames + 1] = frame
	if name then _G[name] = frame end
	return frame
end

function Screen.start(client, width, height)
	Screen.client = client
	Screen.whole = { left = 0, right = width, bottom = 0, top = height, sized = true }
end

-- What the eye sees of a text: its letters, not the box around them.
local function letters(font)
	local r = rect(font)
	if not r then return nil end
	local w, h = textSize(font)
	local box = r.right - r.left
	w = math.min(w, box > 0 and box or w)
	local left = font.justify == "LEFT" and r.left or font.justify == "RIGHT" and r.right - w or (r.left + r.right - w) / 2
	local mid = (r.top + r.bottom) / 2
	return { left = left, right = left + w, bottom = mid - h / 2, top = mid + h / 2 }
end

local function cut(r, by)
	return { left = math.max(r.left, by.left), right = math.min(r.right, by.right), bottom = math.max(r.bottom, by.bottom), top = math.min(r.top, by.top) }
end

local SLACK = 1.5

local function meet(a, b)
	return math.min(a.right, b.right) - math.max(a.left, b.left) > SLACK and math.min(a.top, b.top) - math.max(a.bottom, b.bottom) > SLACK
end

-- Texts and buttons of a window that lie on one another, and texts that leave their window or are never placed.
function Screen.clashes(window)
	local seen, found = {}, {}
	local function gather(widget, panel, view, inside)
		if not widget.shown or widget:GetAlpha() == 0 then return end
		if widget.skinBg then panel = widget end
		if widget.kind == "ScrollFrame" then view = rect(widget) end
		local button = widget.kind == "Button" and widget.label ~= nil
		if widget.kind == "FontString" and plain(widget.text):find("%S") then
			local where = letters(widget)
			if not where then
				found[#found + 1] = "never placed: " .. plain(widget.text)
			else
				if not view and panel then
					local p = rect(panel)
					if where.left < p.left - SLACK or where.right > p.right + SLACK or where.bottom < p.bottom - SLACK or where.top > p.top + SLACK then
						found[#found + 1] = "outside its window: " .. plain(widget.text)
					end
				end
				seen[#seen + 1] = { at = view and cut(where, view) or where, text = plain(widget.text), inside = inside }
			end
		elseif button and rect(widget) then
			local r = rect(widget)
			if (textSize(widget.label)) > r.right - r.left + SLACK then
				found[#found + 1] = "wider than its button: " .. plain(widget.label.text)
			end
			seen[#seen + 1] = { at = view and cut(rect(widget), view) or rect(widget), text = "[" .. plain(widget.label.text) .. "]", button = widget, inside = inside }
		end
		for i = 1, #widget.children do gather(widget.children[i], panel, view, button and widget or inside) end
	end
	gather(window, window, nil, nil)
	for i = 1, #seen do
		for j = i + 1, #seen do
			local a, b = seen[i], seen[j]
			if a.inside ~= (b.button or false) and b.inside ~= (a.button or false) and meet(a.at, b.at) then
				found[#found + 1] = a.text .. " / " .. b.text
			end
		end
	end
	return found
end

Screen.letters, Screen.rect = letters, rect
return Screen
