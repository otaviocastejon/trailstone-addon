-- Shared panels, quiet controls, and player-chosen skins.

local ADDON, ns = ...

ns.Skin = {}
local Skin = ns.Skin

Skin.VERSION = 58
Skin.WHITE = "Interface\\Buttons\\WHITE8X8"
Skin.current = "night"

local function mix(color, amount)
	local out = { color[1] + amount, color[2] + amount, color[3] + amount, 1 }
	for i = 1, 3 do
		out[i] = math.max(0, math.min(1, out[i]))
	end
	return out
end

-- Every skin ends up with every role. A role it leaves out follows its nearest relative.
local function palette(values)
	local colors = {}
	for key, color in pairs(values) do
		colors[key] = { color[1], color[2], color[3], color[4] }
	end
	local function follow(role, other)
		colors[role] = colors[role] or { other[1], other[2], other[3], other[4] }
	end
	follow("quest", colors.muted)
	follow("route", colors.text)
	follow("rule", colors.border)
	follow("headWarn", colors.warn)
	follow("title", colors.text)
	follow("headText", colors.text)
	follow("headMuted", colors.muted)
	follow("buttonText", colors.text)
	follow("buttonDown", colors.inset)
	follow("primaryText", { 1, 1, 1 })
	follow("primaryHover", mix(colors.primary, 0.08))
	follow("arrow", colors.accent)
	follow("bar", colors.accent)
	return colors
end

local function hex(text)
	return { tonumber(text:sub(1, 2), 16) / 255, tonumber(text:sub(3, 4), 16) / 255, tonumber(text:sub(5, 6), 16) / 255 }
end

-- From top to bottom, or from left to right when "across" is set.
-- "last" is the opacity at the far end, when it is not the role's own.
local function fade(from, to, across, last)
	return { from = hex(from), to = hex(to), across = across, alpha = last }
end

-- How a skin is drawn, apart from its colors. Windows never ask which skin is on.
-- rings: lines around a window, "at" units outside its edge. fades: roles drawn as a gradient.
-- mark: width of the bar beside the current row, markIn: how far inside. bar: height of a progress bar.
-- box: lines around the current row and strips, barBox: around a progress bar. outline: the main button is a line, not a fill.
-- toggle: "box", else a switch. arrow: the shape in the world. classColor: the accent is the class's own.
-- edge: border art of the game instead of lines, and how far inside it the ground starts. check: a tick for the box.
-- icon: the role of the line around pictures.
-- font: a file for languages in Latin letters, and how much larger it is set. head: the same, for the names of windows only.
Skin.skins = {
	{
		id = "night",
		name = "Night",
		colors = palette({
			bg = { 0.078, 0.082, 0.102, 0.95 },
			header = { 0.11, 0.118, 0.145, 1 },
			inset = { 0.055, 0.059, 0.075, 0.96 },
			border = { 1.00, 1.00, 1.00, 0.10 },
			shade = { 0.00, 0.00, 0.00, 0.90 },
			text = { 0.953, 0.957, 0.973 },
			muted = { 0.639, 0.659, 0.714 },
			done = { 0.498, 0.796, 0.573 },
			current = { 0.145, 0.161, 0.208, 0.98 },
			hover = { 1.00, 1.00, 1.00, 0.06 },
			button = { 0.165, 0.176, 0.216, 1 },
			buttonHover = { 0.22, 0.235, 0.286, 1 },
			buttonBorder = { 1.00, 1.00, 1.00, 0.14 },
			track = { 0.173, 0.184, 0.227, 1 },
			accent = { 0.455, 0.675, 1.00 },
			soft = { 0.796, 0.808, 0.847 },
			past = { 0.541, 0.561, 0.616 },
			warn = { 0.957, 0.769, 0.392 },
			danger = { 1.00, 0.486, 0.455 },
			primary = { 0.169, 0.384, 0.769 },
			title = { 1.00, 1.00, 1.00 },
			headMuted = { 0.663, 0.682, 0.737 },
			buttonDown = { 0.114, 0.122, 0.153, 1 },
			primaryHover = { 0.22, 0.447, 0.855, 1 },
		}),
		style = {
			rings = {
				{ at = 0, role = "border" },
				{ at = 1, role = "shade" },
				{ at = 2, role = "shade", alpha = 0.35 },
				{ at = 3, role = "shade", alpha = 0.20 },
				{ at = 4, role = "shade", alpha = 0.10 },
			},
			fades = {
				header = fade("22252d", "1a1c22"),
				current = fade("2b3242", "22252f", true),
				button = fade("30343f", "262932"),
				buttonHover = fade("414655", "343845"),
				primary = fade("3470d8", "2558b4"),
				primaryHover = fade("4480e6", "2d63c4"),
				bar = fade("4d8df0", "8cbcff", true),
			},
			mark = 3,
			bar = 4,
		},
	},
	{
		id = "pixel",
		name = "Pixel",
		colors = palette({
			bg = { 0.059, 0.059, 0.063, 0.92 },
			header = { 0.059, 0.059, 0.063, 0.00 },
			inset = { 0.031, 0.031, 0.031, 0.90 },
			border = { 0.18, 0.18, 0.192, 1.00 },
			shade = { 0.00, 0.00, 0.00, 1.00 },
			text = { 0.949, 0.949, 0.949 },
			soft = { 0.812, 0.812, 0.82 },
			muted = { 0.678, 0.678, 0.69 },
			past = { 0.588, 0.588, 0.604 },
			headText = { 0.949, 0.949, 0.949 },
			headMuted = { 0.678, 0.678, 0.69 },
			title = { 0.949, 0.949, 0.949 },
			accent = { 0.247, 0.78, 0.922 },
			arrow = { 0.247, 0.78, 0.922 },
			done = { 0.435, 0.816, 0.435 },
			warn = { 0.949, 0.753, 0.306 },
			danger = { 1.00, 0.478, 0.439 },
			current = { 0.114, 0.114, 0.125, 0.96 },
			hover = { 1.00, 1.00, 1.00, 0.07 },
			button = { 0.102, 0.102, 0.11, 1.00 },
			buttonHover = { 0.165, 0.165, 0.18, 1.00 },
			buttonDown = { 0.047, 0.047, 0.051, 1.00 },
			buttonBorder = { 0.00, 0.00, 0.00, 1.00 },
			buttonText = { 0.949, 0.949, 0.949 },
			primary = { 0.102, 0.102, 0.11, 1.00 },
			primaryHover = { 0.165, 0.165, 0.18, 1.00 },
			primaryText = { 0.247, 0.78, 0.922 },
			track = { 0.18, 0.18, 0.192, 1.00 },
		}),
		style = {
			rings = {
				{ at = 1, role = "shade" },
				{ at = 0, role = "border" },
				{ at = -1, role = "shade" },
			},
			box = {
				{ at = 0, role = "shade" },
				{ at = -1, role = "border" },
			},
			barBox = { { at = 1, role = "shade" } },
			fades = {},
			mark = 2,
			markIn = 2,
			bar = 7,
			outline = true,
			toggle = "box",
			arrow = "chevron",
			classColor = true,
			font = { file = "Fonts\\ARIALN.TTF", add = 1 },
		},
	},
	{
		id = "classic",
		name = "Classic",
		colors = palette({
			bg = { 0.102, 0.09, 0.075, 0.96 },
			header = { 0.169, 0.141, 0.102, 1.00 },
			inset = { 0.063, 0.055, 0.043, 0.90 },
			border = { 0.659, 0.525, 0.29, 1.00 },
			shade = { 0.00, 0.00, 0.00, 0.80 },
			quest = { 0.90, 0.74, 0.33 },
			text = { 0.969, 0.945, 0.89 },
			soft = { 0.863, 0.824, 0.737 },
			muted = { 0.718, 0.667, 0.557 },
			past = { 0.604, 0.557, 0.463 },
			headText = { 1.00, 0.824, 0.29 },
			headMuted = { 0.804, 0.733, 0.58 },
			title = { 1.00, 0.824, 0.29 },
			accent = { 1.00, 0.824, 0.29 },
			arrow = { 1.00, 0.788, 0.235 },
			done = { 0.494, 0.839, 0.494 },
			warn = { 1.00, 0.694, 0.29 },
			danger = { 1.00, 0.498, 0.431 },
			current = { 0.20, 0.165, 0.11, 0.98 },
			hover = { 1.00, 0.824, 0.29, 0.09 },
			button = { 0.173, 0.145, 0.106, 1.00 },
			buttonHover = { 0.251, 0.208, 0.122, 1.00 },
			buttonDown = { 0.106, 0.086, 0.063, 1.00 },
			buttonBorder = { 0.49, 0.396, 0.22, 1.00 },
			buttonText = { 1.00, 0.824, 0.29 },
			primary = { 0.478, 0.09, 0.071, 1.00 },
			primaryHover = { 0.588, 0.129, 0.102, 1.00 },
			primaryText = { 1.00, 0.878, 0.541 },
			track = { 0.043, 0.039, 0.031, 1.00 },
		}),
		style = {
			rings = {},
			edge = { file = "Interface\\Tooltips\\UI-Tooltip-Border", size = 14, inset = 3 },
			box = { { at = 0, role = "buttonBorder", flat = true } },
			barBox = { { at = 1, role = "buttonBorder" } },
			fades = {
				bg = fade("1f1b16", "14110d"),
				header = fade("3a3020", "231c13"),
				current = fade("443618", "2a2212", true),
				button = fade("352c1f", "231d15"),
				buttonHover = fade("4a3d24", "33290f"),
				primary = fade("a8231b", "520b08"),
				primaryHover = fade("bf3025", "6b120d"),
				bar = fade("ffdc6b", "c48f22"),
			},
			mark = 0,
			bar = 7,
			toggle = "box",
			check = "Interface\\Buttons\\UI-CheckBox-Check",
			icon = "buttonBorder",
		},
	},
	{
		id = "journal",
		name = "Journal",
		light = true,
		colors = palette({
			bg = { 0.91, 0.851, 0.722, 0.98 },
			header = { 0.18, 0.118, 0.078, 1.00 },
			inset = { 0.863, 0.792, 0.639, 1.00 },
			border = { 0.765, 0.604, 0.322, 1.00 },
			shade = { 0.114, 0.071, 0.043, 1.00 },
			text = { 0.149, 0.094, 0.047 },
			soft = { 0.271, 0.188, 0.114 },
			muted = { 0.369, 0.275, 0.176 },
			past = { 0.431, 0.341, 0.235 },
			headText = { 0.957, 0.871, 0.651 },
			headWarn = { 1.00, 0.76, 0.40 },
			headMuted = { 0.804, 0.706, 0.533 },
			title = { 0.957, 0.871, 0.651 },
			accent = { 0.557, 0.165, 0.11 },
			arrow = { 0.949, 0.722, 0.294 },
			done = { 0.173, 0.353, 0.133 },
			warn = { 0.478, 0.243, 0.00 },
			danger = { 0.627, 0.118, 0.078 },
			current = { 0.957, 0.914, 0.808, 1.00 },
			hover = { 0.353, 0.227, 0.094, 0.10 },
			button = { 0.839, 0.761, 0.58, 1.00 },
			buttonHover = { 0.788, 0.698, 0.498, 1.00 },
			buttonDown = { 0.749, 0.655, 0.443, 1.00 },
			buttonBorder = { 0.486, 0.373, 0.212, 0.75 },
			buttonText = { 0.149, 0.094, 0.047 },
			primary = { 0.541, 0.165, 0.11, 1.00 },
			primaryHover = { 0.639, 0.208, 0.145, 1.00 },
			primaryText = { 1.00, 0.945, 0.824 },
			track = { 0.776, 0.69, 0.518, 1.00 },
		}),
		style = {
			rings = {
				{ at = 0, role = "border" },
				{ at = 1, role = "header" },
				{ at = 2, role = "header" },
				{ at = 3, role = "header" },
				{ at = 4, role = "shade", alpha = 0.35 },
				{ at = 5, role = "shade", alpha = 0.20 },
				{ at = 6, role = "shade", alpha = 0.10 },
			},
			box = { { at = 0, role = "buttonBorder" } },
			fades = { header = fade("3d291b", "2a1b11") },
			mark = 4,
			bar = 5,
			toggle = "box",
			head = { file = "Fonts\\MORPHEUS.TTF", add = 3 },
		},
	},
	{
		id = "minimal",
		name = "Minimal",
		colors = palette({
			bg = { 0.00, 0.00, 0.00, 0.90 },
			header = { 0.00, 0.00, 0.00, 0.00 },
			inset = { 1.00, 1.00, 1.00, 0.04 },
			border = { 1.00, 1.00, 1.00, 0.10 },
			shade = { 0.00, 0.00, 0.00, 0.00 },
			route = { 0.498, 0.89, 0.769 },
			rule = { 1.00, 1.00, 1.00, 0.00 },
			text = { 1.00, 1.00, 1.00 },
			soft = { 0.867, 0.89, 0.886 },
			muted = { 0.753, 0.784, 0.78 },
			past = { 0.682, 0.718, 0.714 },
			headText = { 0.498, 0.89, 0.769 },
			headMuted = { 0.753, 0.784, 0.78 },
			title = { 1.00, 1.00, 1.00 },
			accent = { 0.498, 0.89, 0.769 },
			arrow = { 1.00, 1.00, 1.00 },
			done = { 0.561, 0.847, 0.627 },
			warn = { 1.00, 0.816, 0.455 },
			danger = { 1.00, 0.647, 0.616 },
			current = { 1.00, 1.00, 1.00, 0.05 },
			hover = { 1.00, 1.00, 1.00, 0.09 },
			button = { 1.00, 1.00, 1.00, 0.10 },
			buttonHover = { 1.00, 1.00, 1.00, 0.20 },
			buttonDown = { 1.00, 1.00, 1.00, 0.05 },
			buttonBorder = { 1.00, 1.00, 1.00, 0.00 },
			buttonText = { 1.00, 1.00, 1.00 },
			primary = { 0.498, 0.89, 0.769, 1.00 },
			primaryHover = { 0.635, 0.941, 0.847, 1.00 },
			primaryText = { 0.043, 0.122, 0.098 },
			track = { 1.00, 1.00, 1.00, 0.16 },
		}),
		style = {
			rings = {},
			-- Lighter than this at the right and captions are lost on snow.
			fades = { bg = fade("000000", "000000", true, 0.78) },
			mark = 2,
			bar = 2,
			arrow = "chevron",
		},
	},
	{
		id = "dusk",
		name = "Dusk",
		colors = palette({
			bg = { 0.118, 0.106, 0.18, 0.97 },
			header = { 0.118, 0.106, 0.18, 0.00 },
			inset = { 0.09, 0.082, 0.141, 1.00 },
			border = { 0.29, 0.267, 0.408, 1.00 },
			shade = { 0.047, 0.039, 0.078, 0.60 },
			rule = { 1.00, 1.00, 1.00, 0.00 },
			text = { 0.929, 0.918, 0.973 },
			soft = { 0.804, 0.784, 0.886 },
			muted = { 0.671, 0.647, 0.776 },
			past = { 0.573, 0.549, 0.682 },
			headText = { 0.929, 0.918, 0.973 },
			headMuted = { 0.671, 0.647, 0.776 },
			title = { 0.929, 0.918, 0.973 },
			accent = { 0.788, 0.671, 0.98 },
			arrow = { 0.788, 0.671, 0.98 },
			done = { 0.604, 0.875, 0.659 },
			warn = { 0.973, 0.835, 0.557 },
			danger = { 0.973, 0.576, 0.659 },
			current = { 0.176, 0.161, 0.271, 1.00 },
			hover = { 0.788, 0.671, 0.98, 0.10 },
			button = { 0.22, 0.20, 0.31, 1.00 },
			buttonHover = { 0.282, 0.259, 0.416, 1.00 },
			buttonDown = { 0.165, 0.149, 0.239, 1.00 },
			buttonBorder = { 1.00, 1.00, 1.00, 0.00 },
			buttonText = { 0.929, 0.918, 0.973 },
			primary = { 0.788, 0.671, 0.98, 1.00 },
			primaryHover = { 0.855, 0.769, 1.00, 1.00 },
			primaryText = { 0.118, 0.09, 0.188 },
			track = { 0.22, 0.20, 0.31, 1.00 },
		}),
		style = {
			rings = {},
			-- Corners are round, and the current row is a card a little inside its row.
			round = true,
			fades = {},
			mark = 0,
			markPad = 4,
			bar = 4,
		},
	},
}

Skin.colors = palette(Skin.skins[1].colors)
Skin.style = Skin.skins[1].style

local ROUND = "Interface\\AddOns\\Trailstone\\Media\\round-"
local painted = {}
local inks = {}
local widgets = {}
local refreshing = false

-- Three type sizes. The file comes from the game, so every client language keeps its letters.
local FONT_SIZES = { caption = 11, body = 12, title = 14, head = 14 }
local FONT_NAMES = { caption = "TrailstoneCaption", body = "TrailstoneBody", title = "TrailstoneTitle", head = "TrailstoneHead" }
local fonts = {}
Skin.textSizes = {
	{ id = "small", name = "Small", add = -1 },
	{ id = "normal", name = "Normal", add = 0 },
	{ id = "large", name = "Large", add = 2 },
}
Skin.textSize = "normal"
Skin.textAdd = 0

local LATIN = { enUS = 1, enGB = 1, ptBR = 1, ptPT = 1, deDE = 1, frFR = 1, esES = 1, esMX = 1, itIT = 1 }
Skin.fontAdd = 0

-- The skin's own letters, only where they hold every letter of the language.
local function skinFont(font)
	if font and LATIN[GetLocale and GetLocale() or ""] then
		return font
	end
end

local function sizeFonts()
	local own, _, flags = GameFontNormal:GetFont()
	own = own or STANDARD_TEXT_FONT
	local special, head = skinFont(Skin.style.font), skinFont(Skin.style.head)
	Skin.fontAdd = special and special.add or 0
	for name, size in pairs(FONT_SIZES) do
		local font = fonts[name]
		if not font then
			font = CreateFont(FONT_NAMES[name])
			font:CopyFontObject(GameFontHighlight)
			fonts[name] = font
		end
		local pick = name == "head" and head or special
		local height = size + Skin.textAdd + (pick and pick.add or 0)
		font:SetFont(own, height, flags or "")
		if pick then
			-- The game does not say whether this worked, so look at what is set, and go back if it is nothing.
			font:SetFont(pick.file, height, flags or "")
			if not font:GetFont() then
				font:SetFont(own, height, flags or "")
			end
		end
		-- A dark shadow behind dark text only smears it.
		font:SetShadowColor(0, 0, 0, Skin.light and 0 or 1)
	end
end
sizeFonts()

function Skin.Text(parent, name, layer)
	local text = parent:CreateFontString(nil, layer or "OVERLAY", FONT_NAMES[name or "body"])
	text:SetSpacing(2)
	return text
end

-- Height of one line. Rows are built from this, never from a fixed number.
function Skin.Line(name)
	return FONT_SIZES[name or "body"] + Skin.textAdd + Skin.fontAdd + 4
end

-- Height the text takes up now, wrapped lines included.
function Skin.TextHeight(font, name)
	local height = ns.Compat and ns.Compat.Number and ns.Compat.Number(font:GetStringHeight()) or 0
	return math.max(Skin.Line(name), height)
end

local function copyColor(dst, src)
	dst[1] = src[1]
	dst[2] = src[2]
	dst[3] = src[3]
	dst[4] = src[4]
end

-- Skins that are gone, and what a character who chose them gets.
local GONE = { forest = "night", ember = "classic", parchment = "journal" }

local function findSkin(id)
	id = GONE[id] or id
	for i = 1, #Skin.skins do
		if Skin.skins[i].id == id then
			return Skin.skins[i]
		end
	end
	return Skin.skins[1]
end

-- Round corners, for the skins that have them. The game keeps the corners of a sliced picture at their size
-- and stretches the rest. Without slices the corners are square.
local function roundOff(texture)
	local radius = Skin.style.round and texture.skinRound
	if radius and texture.SetTextureSliceMargins then
		texture:SetTexture(ROUND .. radius)
		texture:SetTextureSliceMargins(radius, radius, radius, radius)
		texture.skinSliced = true
	elseif texture.skinSliced then
		texture:ClearTextureSlice()
		texture.skinSliced = nil
	end
end

-- radius is 6, 8, or 12: one picture each.
function Skin.Round(texture, radius)
	texture.skinRound = radius
	roundOff(texture)
	return texture
end

function Skin.Paint(texture, color)
	if not texture or not color then
		return
	end
	local width, height = texture:GetWidth(), texture:GetHeight()
	texture:SetTexture(Skin.WHITE)
	roundOff(texture)
	texture:SetVertexColor(color[1], color[2], color[3], color[4] or 1)
	if width and width > 0 then
		texture:SetWidth(width)
	end
	if height and height > 0 then
		texture:SetHeight(height)
	end
	texture.skinColor = color
	texture.skinRole = nil
	painted[texture] = true
end

local function shadeOf(color, alpha)
	return CreateColor(color[1], color[2], color[3], alpha)
end

-- A role of the skin, with its gradient if it has one.
function Skin.Tone(texture, role)
	local color = Skin.colors[role]
	if texture.skinRole == role and not refreshing then
		return
	end
	Skin.Paint(texture, color)
	texture.skinRole = role
	local ends = Skin.style.fades[role]
	if ends and CreateColor and texture.SetGradient then
		if not ends.first then
			local alpha = color[4] or 1
			local start, finish = shadeOf(ends.from, alpha), shadeOf(ends.to, ends.alpha or alpha)
			-- The game counts from the bottom.
			ends.first, ends.last = ends.across and start or finish, ends.across and finish or start
		end
		texture:SetGradient(ends.across and "HORIZONTAL" or "VERTICAL", ends.first, ends.last)
	end
end

function Skin.Ink(font, key)
	if not font then
		return
	end
	font.skinInk = key or "text"
	inks[font] = true
	local color = Skin.colors[font.skinInk] or Skin.colors.text
	font:SetTextColor(color[1], color[2], color[3])
end

function Skin.Hex(color)
	color = color or Skin.colors.text
	return string.format("%02x%02x%02x",
		math.floor((color[1] or 1) * 255 + 0.5),
		math.floor((color[2] or 1) * 255 + 0.5),
		math.floor((color[3] or 1) * 255 + 0.5))
end

local function remember(widget)
	if widget then
		widgets[widget] = true
	end
	return widget
end

function Skin.Retire(name)
	local frame = name and _G[name]
	if not frame then
		return
	end
	frame:Hide()
	if frame.SetParent then
		frame:SetParent(nil)
	end
end

-- Every earlier name of a window: the plain one, and the ones that end in an older version.
function Skin.RetireOlder(prefix)
	Skin.Retire(prefix)
	for version = 1, Skin.VERSION - 1 do
		Skin.Retire(prefix .. version)
	end
end

-- Thin lines around a widget. The list says how far outside, in which role. Lines are made once and used again.
local function drawRings(frame, list)
	local rings = frame.skinRings or {}
	frame.skinRings = rings
	for i = 1, math.max(#list, #rings) do
		local ring, want = rings[i], list[i]
		if want and not ring then
			ring = {}
			for side = 1, 4 do
				ring[side] = frame:CreateTexture(nil, "ARTWORK")
			end
			rings[i] = ring
		end
		if want then
			-- A texture has one opacity: SetAlpha would replace the one in the color.
			ring.color = ring.color or {}
			copyColor(ring.color, Skin.colors[want.role])
			ring.color[4] = (ring.color[4] or 1) * (want.alpha or 1)
			local at = want.at
			local top, bottom, left, right = ring[1], ring[2], ring[3], ring[4]
			top:SetPoint("TOPLEFT", -at, at)
			top:SetPoint("TOPRIGHT", at, at)
			bottom:SetPoint("BOTTOMLEFT", -at, -at)
			bottom:SetPoint("BOTTOMRIGHT", at, -at)
			-- The sides stop short of the corners, or a see-through line would be darker there.
			left:SetPoint("TOPLEFT", -at, at - 1)
			left:SetPoint("BOTTOMLEFT", -at, 1 - at)
			right:SetPoint("TOPRIGHT", at, at - 1)
			right:SetPoint("BOTTOMRIGHT", at, 1 - at)
			top:SetHeight(1)
			bottom:SetHeight(1)
			left:SetWidth(1)
			right:SetWidth(1)
		end
		for side = 1, 4 do
			local line = ring[side]
			-- A flat one has only its top and bottom.
			line:SetShown(want ~= nil and not (want.flat and side > 2))
			if want then
				Skin.Paint(line, ring.color)
			end
		end
	end
end

local ONE_LINE = { { at = 0, role = "border" } }

-- A window's ground and edge. An inner panel gets one line and no shadow.
function Skin.Panel(frame, role, inner)
	if not frame or frame.skinPanel then
		return
	end
	frame.skinPanel = true
	frame.skinBg = frame:CreateTexture(nil, "BACKGROUND")
	frame.skinBg:SetAllPoints()
	if not inner then
		Skin.Round(frame.skinBg, 8)
	end
	Skin.Tone(frame.skinBg, role or "bg")
	function frame:ApplySkin()
		local art = not inner and Skin.style.edge
		local round = not inner and Skin.style.round
		local inside = art and art.inset or round and 1 or 0
		if round and not self.skinRim then
			self.skinShade = Skin.Round(self:CreateTexture(nil, "BACKGROUND", nil, -8), 12)
			self.skinShade:SetPoint("TOPLEFT", -2, 2)
			self.skinShade:SetPoint("BOTTOMRIGHT", 2, -2)
			self.skinRim = Skin.Round(self:CreateTexture(nil, "BACKGROUND", nil, -7), 8)
			self.skinRim:SetAllPoints()
		end
		if self.skinRim then
			self.skinRim:SetShown(round and true or false)
			self.skinShade:SetShown(round and true or false)
			Skin.Tone(self.skinRim, "border")
			Skin.Tone(self.skinShade, "shade")
		end
		self.skinBg:SetPoint("TOPLEFT", inside, -inside)
		self.skinBg:SetPoint("BOTTOMRIGHT", -inside, inside)
		drawRings(self, inner and ONE_LINE or Skin.style.rings)
		if art and not self.skinArt then
			self.skinArt = CreateFrame("Frame", nil, self, "BackdropTemplate")
			self.skinArt:SetAllPoints()
		end
		if self.skinArt then
			self.skinArt:SetShown(art and true or false)
		end
		if art then
			local color = Skin.colors.border
			self.skinArt:SetFrameLevel(self:GetFrameLevel() + 6)
			self.skinArt:SetBackdrop({ edgeFile = art.file, edgeSize = art.size })
			self.skinArt:SetBackdropBorderColor(color[1], color[2], color[3], color[4] or 1)
		end
	end
	frame:ApplySkin()
	return remember(frame)
end

-- The lines a skin draws around a strip, a bar, or the current row, if it draws any.
local function drawBox(frame)
	drawRings(frame, Skin.style.box or {})
end

function Skin.Box(frame)
	frame.ApplySkin = frame.ApplySkin or drawBox
	drawBox(frame)
	return remember(frame)
end

Skin.HEAD = 34

local insides = {}

function Skin.Inset()
	return Skin.style.edge and Skin.style.edge.inset or 1
end

local function placeInside(region, at)
	local inside = Skin.Inset()
	local top = math.max(at.top, inside)
	region:SetPoint("TOPLEFT", at.frame, "TOPLEFT", inside, -top)
	region:SetPoint("TOPRIGHT", at.frame, "TOPRIGHT", -inside, -top)
	if at.bottom then
		region:SetHeight(at.bottom - top)
	end
end

-- A strip from one side of a window to the other, just inside whatever edge the skin draws.
function Skin.Inside(region, frame, top, bottom)
	insides[region] = { frame = frame, top = top, bottom = bottom }
	placeInside(region, insides[region])
end

-- The window opened or clicked last lies on top. Without this, two that overlap mix their text.
local function comeForward(frame)
	frame:SetToplevel(true)
	frame:HookScript("OnShow", frame.Raise)
	frame:Raise()
end

-- The top of a window: its name and the close button.
function Skin.Header(frame, text, onClose)
	comeForward(frame)
	local band = frame:CreateTexture(nil, "BORDER")
	Skin.Inside(band, frame, 1, Skin.HEAD)
	Skin.Tone(band, "header")
	frame.title = Skin.Text(frame, "head")
	frame.title:SetPoint("LEFT", frame, "TOPLEFT", 16, -Skin.HEAD / 2)
	frame.title:SetText(text)
	Skin.Ink(frame.title, "title")
	frame.close = Skin.Close(frame)
	frame.close:SetQuiet()
	frame.close:SetPoint("TOPRIGHT", -6, -4)
	frame.close:SetScript("OnClick", onClose or function()
		frame:Hide()
	end)
	Skin.Hairline(frame, Skin.HEAD)
end

-- A picture in a thin dark frame. Item icons carry their own border, which is cut off. Signs such as "!" get no frame.
function Skin.Icon(parent, size)
	local icon = CreateFrame("Frame", nil, parent)
	icon:SetSize(size, size)
	icon.edge = icon:CreateTexture(nil, "BORDER")
	icon.edge:SetPoint("TOPLEFT", -1, 1)
	icon.edge:SetPoint("BOTTOMRIGHT", 1, -1)
	remember(icon)
	function icon:ApplySkin()
		Skin.Tone(self.edge, Skin.style.icon or "shade")
	end
	icon:ApplySkin()
	icon.picture = icon:CreateTexture(nil, "ARTWORK")
	icon.picture:SetAllPoints()
	function icon:Set(path, coords)
		if path == self.path and coords == self.coords then
			return
		end
		self.path, self.coords = path, coords
		local item = type(path) == "number" or path and path:find("Interface\\Icons\\", 1, true) and true or false
		self.picture:SetTexture(path)
		if coords then
			self.picture:SetTexCoord(coords[1], coords[2], coords[3], coords[4])
		elseif item then
			self.picture:SetTexCoord(0.08, 0.92, 0.08, 0.92)
		else
			self.picture:SetTexCoord(0, 1, 0, 1)
		end
		self.edge:SetShown(item or coords ~= nil)
	end
	icon:Set(nil)
	icon.edge:Hide()
	return icon
end

-- How far something is. A thin one goes under a line of text.
function Skin.Bar(parent, thin)
	local bar = CreateFrame("Frame", nil, parent)
	Skin.Tone(Skin.Fill(bar, Skin.colors.track), "track")
	bar.fill = bar:CreateTexture(nil, "ARTWORK")
	bar.fill:SetPoint("TOPLEFT")
	bar.fill:SetPoint("BOTTOMLEFT")
	bar.fill:SetWidth(1)
	function bar:Set(width, share, role)
		self:SetWidth(width)
		self.fill:SetWidth(math.max(1, width * math.max(0, math.min(1, share))))
		self.fill:SetShown(share > 0)
		Skin.Tone(self.fill, role or "bar")
	end
	function bar:ApplySkin()
		self:SetHeight(thin and 3 or Skin.style.bar)
		drawRings(self, not thin and Skin.style.barBox or {})
	end
	bar:ApplySkin()
	return remember(bar)
end

-- The ground of a row and how it stands out: as the current one, or under the pointer.
function Skin.Mark(row, hovers)
	row.bg = row:CreateTexture(nil, "BACKGROUND")
	Skin.Round(row.bg, 8)
	row.accent = row:CreateTexture(nil, "ARTWORK")
	row.accent:SetPoint("TOPLEFT")
	row.accent:SetPoint("BOTTOMLEFT")
	function row:SetMark(current, role)
		self.current = current and true or false
		if self.current and Skin.style.box and not self.box then
			self.box = CreateFrame("Frame", nil, self)
			self.box:SetAllPoints()
			Skin.Box(self.box)
		end
		if self.box then
			self.box:SetShown(self.current)
		end
		local inside, pad = Skin.style.markIn or 0, Skin.style.markPad or 0
		self.bg:SetPoint("TOPLEFT", pad, 0)
		self.bg:SetPoint("BOTTOMRIGHT", -pad, 0)
		self.accent:SetPoint("TOPLEFT", inside, -inside)
		self.accent:SetPoint("BOTTOMLEFT", inside, inside)
		self.accent:SetWidth(math.max(1, Skin.style.mark))
		self.accent:SetShown(self.current and Skin.style.mark > 0)
		self.bg:SetShown(self.current or self.rest ~= nil)
		Skin.Tone(self.accent, role or "accent")
		Skin.Tone(self.bg, self.current and "current" or self.rest or "hover")
	end
	if hovers then
		row:SetScript("OnEnter", function(self)
			if not self.current then
				Skin.Tone(self.bg, "hover")
				self.bg:Show()
			end
		end)
		row:SetScript("OnLeave", function(self)
			self:SetMark(self.current)
		end)
	end
	row:SetMark(false)
	return row
end

function Skin.Fill(parent, color, layer)
	local tex = parent:CreateTexture(nil, layer or "BACKGROUND")
	tex:SetAllPoints()
	Skin.Paint(tex, color)
	return tex
end

function Skin.Hairline(parent, y)
	local line = parent:CreateTexture(nil, "ARTWORK")
	line:SetHeight(1)
	Skin.Tone(line, "rule")
	Skin.Inside(line, parent, y)
	return line
end

-- state is nil, "hover", or "down".
local function paintButton(button, state)
	local quiet = button.quiet and not state
	button.edge:SetShown(not button.quiet)
	button.bg:SetShown(not quiet)
	Skin.Tone(button.edge, button.primary and Skin.style.outline and "accent" or "buttonBorder")
	local fill, ink = "button", "buttonText"
	if button.primary then
		fill, ink = state == "hover" and "primaryHover" or "primary", "primaryText"
	elseif button.quiet then
		fill, ink = state == "down" and "buttonDown" or "hover", state and "title" or "headMuted"
	else
		if button.choice then
			fill, ink = button.chosen and "current" or "button", button.chosen and "text" or "muted"
			button.line:SetShown(button.chosen)
			local short = Skin.style.round and 12 or 1
			button.line:SetPoint("BOTTOMLEFT", short, 1)
			button.line:SetPoint("BOTTOMRIGHT", -short, 1)
		end
		fill = state == "hover" and "buttonHover" or state == "down" and "buttonDown" or fill
	end
	Skin.Tone(button.bg, fill)
	Skin.Ink(button.label, ink)
	button.label:SetPoint("CENTER", button.labelRight or 0, (button.labelUp or 0) - (state == "down" and 1 or 0))
	if button.paintMore then
		button:paintMore(ink)
	end
end

function Skin.Button(parent, width, height)
	local button = CreateFrame("Button", nil, parent)
	button:SetSize(width or 72, height or 26)
	button.edge = button:CreateTexture(nil, "BACKGROUND")
	button.edge:SetAllPoints()
	local radius = (height or 26) >= 24 and 12 or 8
	Skin.Round(button.edge, radius)
	button.bg = button:CreateTexture(nil, "BORDER")
	button.bg:SetPoint("TOPLEFT", 1, -1)
	button.bg:SetPoint("BOTTOMRIGHT", -1, 1)
	Skin.Round(button.bg, (height or 26) >= 26 and 12 or (height or 26) >= 18 and 8 or 6)
	button.label = Skin.Text(button, "body")
	button:SetScript("OnEnter", function(self)
		if self:IsEnabled() then
			paintButton(self, "hover")
		end
	end)
	button:SetScript("OnLeave", function(self)
		paintButton(self)
	end)
	button:SetScript("OnMouseDown", function(self)
		if self:IsEnabled() then
			paintButton(self, "down")
		end
	end)
	button:SetScript("OnMouseUp", function(self)
		paintButton(self, self:IsEnabled() and self:IsMouseOver() and "hover" or nil)
	end)
	button:HookScript("OnDisable", function(self)
		self:SetAlpha(0.40)
	end)
	button:HookScript("OnEnable", function(self)
		self:SetAlpha(1)
	end)
	function button:SetText(text)
		self.label:SetText(text or "")
		self:Fit()
	end
	function button:Fit()
		if self.autoWidth then
			self:SetWidth(math.max(56, (self.label:GetStringWidth() or 40) + 20))
		end
	end
	function button:SetPrimary(primary)
		self.primary = primary and true or false
		paintButton(self)
	end
	-- For the top of a window: no box until the pointer is on it.
	function button:SetQuiet()
		self.quiet = true
		paintButton(self)
	end
	-- One of several choices. The chosen one is underlined like a tab: the filled button is for the main action.
	function button:SetChosen(chosen)
		if not self.choice then
			self.choice = true
			self.line = self:CreateTexture(nil, "ARTWORK")
			self.line:SetPoint("BOTTOMLEFT", 1, 1)
			self.line:SetPoint("BOTTOMRIGHT", -1, 1)
			self.line:SetHeight(2)
			Skin.Tone(self.line, "accent")
		end
		self.chosen = chosen and true or false
		paintButton(self)
	end
	function button:ApplySkin()
		self:Fit()
		paintButton(self)
	end
	paintButton(button)
	return remember(button)
end

function Skin.TextButton(parent, text)
	local button = Skin.Button(parent, 56, 26)
	button.autoWidth = true
	button:SetText(text or "")
	return button
end

function Skin.Tab(parent, text)
	local tab = CreateFrame("Button", nil, parent)
	tab:SetHeight(24)
	tab.line = tab:CreateTexture(nil, "ARTWORK")
	tab.line:SetPoint("BOTTOMLEFT")
	tab.line:SetPoint("BOTTOMRIGHT")
	tab.line:SetHeight(2)
	Skin.Round(tab.line, 12)
	tab.label = Skin.Text(tab, "caption")
	tab.label:SetPoint("CENTER")
	tab.label:SetText(text or "")
	function tab:SetActive(active)
		self.active = active and true or false
		self.line:SetShown(self.active)
		-- A line under the open one, or a card behind it.
		self.line:SetHeight(Skin.style.round and 24 or 2)
		Skin.Tone(self.line, Skin.style.round and "current" or "accent")
		Skin.Ink(self.label, self.active and "text" or "muted")
		if self.active then
			self:Disable()
		else
			self:Enable()
		end
	end
	tab:SetScript("OnEnter", function(self)
		Skin.Ink(self.label, "text")
	end)
	tab:SetScript("OnLeave", function(self)
		self:SetActive(self.active)
	end)
	function tab:ApplySkin()
		self:SetActive(self.active)
	end
	tab:SetActive(false)
	return remember(tab)
end

-- Tabs share the row. Padding gives way before any label is cut.
function Skin.FitTabs(tabs, width, gap)
	local text = 0
	for i = 1, #tabs do
		text = text + (tabs[i].label:GetStringWidth() or 40)
	end
	local spare = (width - text - (gap * (#tabs - 1))) / #tabs
	local pad = math.max(2, math.min(18, spare))
	for i = 1, #tabs do
		tabs[i]:SetWidth((tabs[i].label:GetStringWidth() or 40) + pad)
	end
end

local function scrollNumber(value)
	return ns.Compat and ns.Compat.Number and ns.Compat.Number(value) or 0
end

-- A scrolling list with a thin bar. The bar hides when everything fits.
function Skin.Scroll(parent, width)
	local scroll = CreateFrame("ScrollFrame", nil, parent)
	scroll:SetPoint("TOPLEFT", 4, -4)
	scroll:SetPoint("BOTTOMRIGHT", -4, 4)
	local content = CreateFrame("Frame", nil, scroll)
	content:SetSize(width, 1)
	scroll:SetScrollChild(content)

	local bar = CreateFrame("Button", nil, parent)
	bar:SetPoint("TOPLEFT", scroll, "TOPRIGHT", 3, 0)
	bar:SetPoint("BOTTOMLEFT", scroll, "BOTTOMRIGHT", 3, 0)
	bar:SetWidth(14)
	local track = bar:CreateTexture(nil, "BACKGROUND")
	track:SetPoint("TOP")
	track:SetPoint("BOTTOM")
	track:SetWidth(4)
	Skin.Paint(track, Skin.colors.track)
	local thumb = bar:CreateTexture(nil, "ARTWORK")
	thumb:SetPoint("TOP")
	thumb:SetSize(4, 24)
	Skin.Paint(thumb, Skin.colors.muted)
	bar:Hide()
	scroll.bar = bar

	function scroll:MaxScroll()
		return math.max(0, scrollNumber(self:GetVerticalScrollRange()))
	end
	function scroll:ScrollTo(value)
		self:SetVerticalScroll(math.max(0, math.min(self:MaxScroll(), value or 0)))
	end
	function scroll:UpdateBar()
		local range = self:MaxScroll()
		local height = scrollNumber(bar:GetHeight())
		if range < 1 or height < 1 then
			bar:Hide()
			return
		end
		bar:Show()
		local size = math.max(24, height * height / (height + range))
		bar.travel = math.max(1, height - size)
		thumb:SetHeight(size)
		thumb:SetPoint("TOP", 0, -bar.travel * math.min(1, scrollNumber(self:GetVerticalScroll()) / range))
	end

	scroll:EnableMouseWheel(true)
	scroll:SetScript("OnMouseWheel", function(self, delta)
		self:ScrollTo(scrollNumber(self:GetVerticalScroll()) - (delta * 48))
	end)
	scroll:SetScript("OnVerticalScroll", function(self, offset)
		self:UpdateBar()
		if self.onScroll then
			self.onScroll(scrollNumber(offset))
		end
	end)
	scroll:SetScript("OnScrollRangeChanged", function(self)
		if scrollNumber(self:GetVerticalScroll()) > self:MaxScroll() then
			self:ScrollTo(self:MaxScroll())
		end
		self:UpdateBar()
	end)
	scroll:SetScript("OnSizeChanged", function(self)
		self:UpdateBar()
	end)

	local function cursor()
		local _, y = GetCursorPosition()
		return scrollNumber(y) / math.max(0.01, scrollNumber(bar:GetEffectiveScale()))
	end
	local function release()
		bar:SetScript("OnUpdate", nil)
		Skin.Paint(thumb, Skin.colors.muted)
	end
	bar:SetScript("OnMouseDown", function(self)
		-- A press beside the thumb brings the thumb to the pointer, then it drags.
		local top = scrollNumber(self:GetTop())
		local range = scroll:MaxScroll()
		local size = scrollNumber(thumb:GetHeight())
		local at = top - cursor()
		local thumbTop = self.travel * scrollNumber(scroll:GetVerticalScroll()) / math.max(1, range)
		local grip = at - thumbTop
		if grip < 0 or grip > size then
			grip = size / 2
		end
		Skin.Paint(thumb, Skin.colors.accent)
		self:SetScript("OnUpdate", function()
			scroll:ScrollTo((top - cursor() - grip) / self.travel * scroll:MaxScroll())
		end)
	end)
	bar:SetScript("OnMouseUp", release)
	bar:SetScript("OnHide", release)
	return scroll, content
end

function Skin.Toggle(parent, text)
	local toggle = CreateFrame("Button", nil, parent)
	toggle:SetHeight(22)
	toggle.border = toggle:CreateTexture(nil, "ARTWORK")
	toggle.border:SetPoint("LEFT", 0, 0)
	Skin.Paint(toggle.border, Skin.colors.track)
	toggle.border:SetSize(32, 18)
	Skin.Round(toggle.border, 8)
	toggle.box = toggle.border
	toggle.mark = toggle:CreateTexture(nil, "OVERLAY")
	toggle.mark:SetPoint("LEFT", toggle.border, "LEFT", 2, 0)
	Skin.Paint(toggle.mark, Skin.colors.text)
	toggle.mark:SetSize(14, 14)
	Skin.Round(toggle.mark, 6)
	toggle.label = Skin.Text(toggle, "body")
	toggle.label:SetPoint("LEFT", toggle.border, "RIGHT", 6, 0)
	toggle.label:SetText(text or "")
	Skin.Ink(toggle.label, "muted")
	toggle:SetWidth(38 + (toggle.label:GetStringWidth() or 40) + 4)
	toggle.checked = false
	function toggle:Refresh()
		local on = self.checked
		self.mark:ClearAllPoints()
		if Skin.style.toggle == "box" then
			self.border:SetSize(16, 16)
			self.mark:SetSize(14, 14)
			self.mark:SetPoint("CENTER", self.border)
			Skin.Tone(self.border, "border")
			Skin.Tone(self.mark, on and not Skin.style.check and "accent" or "inset")
		else
			self.border:SetSize(32, 18)
			self.mark:SetSize(14, 14)
			self.mark:SetPoint(on and "RIGHT" or "LEFT", self.border, on and -2 or 2, 0)
			Skin.Tone(self.border, on and "accent" or "track")
			Skin.Tone(self.mark, "text")
		end
		if Skin.style.check and not self.tick then
			self.tick = self:CreateTexture(nil, "OVERLAY", nil, 1)
			self.tick:SetSize(22, 22)
			self.tick:SetPoint("CENTER", self.border, 1, 1)
			self.tick:SetTexture(Skin.style.check)
		end
		if self.tick then
			self.tick:SetShown(on and Skin.style.check ~= nil)
		end
		Skin.Ink(self.label, on and "text" or "muted")
		self:SetWidth(self.border:GetWidth() + 10 + (self.label:GetStringWidth() or 40))
	end
	function toggle:SetChecked(value)
		self.checked = value and true or false
		self:Refresh()
	end
	function toggle:GetChecked()
		return self.checked
	end
	function toggle:ApplySkin()
		self:Refresh()
	end
	toggle:SetScript("OnClick", function(self)
		self:SetChecked(not self.checked)
		if self.onToggle then
			self.onToggle(self.checked)
		end
	end)
	toggle:Refresh()
	return remember(toggle)
end

function Skin.Close(parent)
	local close = Skin.Button(parent, 26, 26)
	close.label:SetFontObject(FONT_NAMES.title)
	close.labelUp = 1
	close:SetText("×")
	return close
end

function Skin.Refresh()
	if refreshing then
		return
	end
	refreshing = true
	for texture in pairs(painted) do
		if texture.skinRole then
			Skin.Tone(texture, texture.skinRole)
		else
			Skin.Paint(texture, texture.skinColor)
		end
	end
	for font in pairs(inks) do
		Skin.Ink(font, font.skinInk)
	end
	for region, at in pairs(insides) do
		placeInside(region, at)
	end
	for widget in pairs(widgets) do
		if widget.ApplySkin then
			widget:ApplySkin()
		end
	end
	if ns.Viewer and ns.Viewer.ApplySkin then
		ns.Viewer:ApplySkin()
	end
	if ns.Card then
		ns.Card:ApplySkin()
	end
	if ns.Arrow and ns.Arrow.ApplySkin then
		ns.Arrow:ApplySkin()
	end
	if ns.SkillsWindow and ns.SkillsWindow.ApplySkin then
		ns.SkillsWindow:ApplySkin()
	end
	if ns.Minimap and ns.Minimap.ApplySkin then
		ns.Minimap:ApplySkin()
	end
	if ns.Config and ns.Config.ApplySkin then
		ns.Config:ApplySkin()
	end
	refreshing = false
end

function Skin.UseTextSize(id)
	local chosen = Skin.textSizes[2]
	for i = 1, #Skin.textSizes do
		if Skin.textSizes[i].id == id then
			chosen = Skin.textSizes[i]
		end
	end
	Skin.textSize = chosen.id
	Skin.textAdd = chosen.add
	sizeFonts()
	Skin.Refresh()
	return chosen.id
end

function Skin.CloseOnEscape(name)
	if not UISpecialFrames then
		return
	end
	for i = 1, #UISpecialFrames do
		if UISpecialFrames[i] == name then
			return
		end
	end
	UISpecialFrames[#UISpecialFrames + 1] = name
end

local function light(color)
	local sum = 0
	for i, part in ipairs({ 0.2126, 0.7152, 0.0722 }) do
		local v = color[i]
		sum = sum + part * (v <= 0.03928 and v / 12.92 or ((v + 0.055) / 1.055) ^ 2.4)
	end
	return sum
end

-- 4.5 or more can be read.
function Skin.Contrast(a, b)
	local x, y = light(a), light(b)
	return (math.max(x, y) + 0.05) / (math.min(x, y) + 0.05)
end

-- The class's own color, made lighter until it can be read on this skin.
local function classColor()
	local file = ns.Compat and ns.Compat.PlayerClass()
	local found = file and C_ClassColor and C_ClassColor.GetClassColor(file:upper()) or file and RAID_CLASS_COLORS and RAID_CLASS_COLORS[file:upper()]
	if not found then
		return nil
	end
	local color = { found.r, found.g, found.b }
	for _ = 1, 19 do
		if Skin.Contrast(color, Skin.colors.buttonHover) >= 4.5 and Skin.Contrast(color, Skin.colors.current) >= 4.5 then
			break
		end
		for i = 1, 3 do
			color[i] = color[i] + (1 - color[i]) * 0.05
		end
	end
	return color
end

function Skin.Use(id)
	local skin = findSkin(id)
	for key, color in pairs(skin.colors) do
		if Skin.colors[key] then
			copyColor(Skin.colors[key], color)
		else
			Skin.colors[key] = { color[1], color[2], color[3], color[4] }
		end
	end
	Skin.current = skin.id
	Skin.light = skin.light or false
	Skin.style = skin.style
	local own = Skin.style.classColor and classColor()
	if own then
		for _, role in ipairs({ "accent", "arrow", "bar", "title", "primaryText" }) do
			copyColor(Skin.colors[role], own)
		end
	end
	sizeFonts()
	Skin.Refresh()
	return skin.id
end
