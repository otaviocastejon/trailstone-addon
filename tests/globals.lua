-- Blocked actions start with an addon writing into the game's own names. Only names that say Trailstone may appear.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level = 12
local before = {}
for key, value in pairs(_G) do before[key] = value end
local ns = Client:Load(root)
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
for _, command in ipairs({ "", "list", "profession", "dungeons", "config", "report", "skills", "status", "lock", "lock", "hide", "hide", "repair", "follow" }) do
	ns:HandleSlash(command)
end
Client.combat = true
Client:Fire("PLAYER_REGEN_DISABLED")
Client.combat = false
Client:Fire("PLAYER_REGEN_ENABLED")

local bad = {}
for key, value in pairs(_G) do
	if before[key] ~= value and not (type(key) == "string" and (key:find("^Trailstone") or key:find("TRAILSTONE", 1, true))) then
		bad[#bad + 1] = tostring(key)
	end
end
table.sort(bad)
print((#bad == 0 and "ok    " or "FAIL  ") .. "no global of the game is touched " .. table.concat(bad, ", "))

-- Buttons that cast or use items are the game's business, and so are its secure frames.
local secure = {}
for line in io.lines(root .. "/Trailstone.toc") do
	local file = line:gsub("\r", ""):match("^[^#].*%.lua$")
	if file and not file:find("^Guides") then
		local handle = assert(io.open(root .. "/" .. file:gsub("\\", "/"), "r"))
		local text = handle:read("*a")
		handle:close()
		for _, word in ipairs({ "SecureAction", "SetOverrideBinding", "ToggleWorldMap", "ShowUIPanel", "HideUIPanel", "UseContainerItem", "CastSpell" }) do
			if text:find(word, 1, true) then secure[#secure + 1] = file .. " " .. word end
		end
	end
end
print((#secure == 0 and "ok    " or "FAIL  ") .. "nothing reaches for protected actions " .. table.concat(secure, ", "))
print((#Client.errors == 0 and "ok    " or "FAIL  ") .. "no errors " .. tostring(Client.errors[1] or ""))
os.exit(#bad == 0 and #secure == 0 and #Client.errors == 0 and 0 or 1)
