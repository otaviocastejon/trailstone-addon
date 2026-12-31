-- Cooked food: said at a hunt only, with a food that gives experience, and silent once eaten.
local root = arg and arg[1] or "."
local Client = dofile(root .. "/tests/client.lua")
Client.level, Client.faction, Client.race, Client.raceFile, Client.class, Client.classFile = 15, "Horde", "Undead", "Scourge", "Priest", "PRIEST"
local bag, fed, spells = {}, nil, { [19705] = "Well Fed", [433] = "Food" }
local SIT = "Use: Restores 72 health over 18 sec. Must remain seated while eating. "
local ITEMS = {
	[1] = { "Crispy Bat Wing", 5, 1, SIT .. "If you spend at least 10 sec eating, you will become well fed and gain 1 Intellect for 15 min. Additionally, experience gained from kills is increased by 5%. (1 Sec Cooldown)" },
	[2] = { "Clams", 10, 1, SIT .. "If you spend at least 10 sec eating, you will become well fed and gain 15 Stamina for 15 min." },
	[3] = { "Festival Cake", 10, 1, "Use: Restores 5% of your health per second for 20 sec." },
	[4] = { "Big Roast", 25, 20, SIT .. "If you spend at least 10 sec eating, you will become well fed. Additionally, experience gained from kills is increased by 5%." },
	[5] = { "Asa de Morcego", 5, 1, "Uso: Coma por 10 s para ficar satisfeito. A experiência obtida aumenta em 5 %." },
	[6] = { "Elixir", 5, 1, "Use: Increases your haste by 5% for 10 min." },
	[7] = { "Bread", 5, 1, SIT },
	[8] = { "Strong Stew", 5, 1, SIT .. "If you spend at least 10 sec eating, you will become well fed. Damage is increased by 15%." },
}
C_Container = {
	GetContainerNumSlots = function(b) return b == 0 and #bag or 0 end,
	GetContainerNumFreeSlots = function() return 10, 0 end,
	GetContainerItemInfo = function(b, s) return bag[s] and { itemID = bag[s], stackCount = 2, quality = 1 } end,
}
local tooltips = 0
C_TooltipInfo = { GetItemByID = function(id)
	tooltips = tooltips + 1
	return ITEMS[id] and { lines = { { leftText = ITEMS[id][1] }, { leftText = ITEMS[id][4] } } }
end }
C_Item = {
	GetItemInfo = function(id) local i = ITEMS[id] if i then return i[1], "|Hitem:" .. id .. "|h", 1, i[2], i[3] end end,
	GetItemSpell = function(id) return id == 6 and "Elixir" or id == 5 and "Comida" or "Food", 1 end,
}
C_Spell = { GetSpellInfo = function(id) return spells[id] and { name = spells[id], spellID = id } end }
C_UnitAuras = { GetAuraDataByIndex = function(_, i) if i == 1 then return { name = "Fortitude" } end return i == 2 and fed and { name = fed } or nil end }
local ns = Client:Load(root)
Client.map, Client.x, Client.y = 1421, 0.50, 0.50
Client:Fire("ADDON_LOADED", "Trailstone")
Client:Fire("PLAYER_LOGIN")
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got ~= nil) and (" (got " .. tostring(got) .. ")") or ""))
	if not ok then failed = failed + 1 end
end
Client:Accept(1)
ns:RegisterGuide({ id = "hunt", title = "hunt", minLevel = 10, maxLevel = 20, text = "\nstep\nkill 1\ngoto 1421 50.00 50.00\n\nstep\nturnin 1\ngoto 1421 50.00 50.00\n" })
ns:LoadGuide("hunt")
ns.char.currentStep = 1
local function hold(...) bag = { ... } Client:Fire("BAG_UPDATE_DELAYED") end
local function need() return ns.Food:Need() end
local function onList() for _, n in ipairs(ns:GetNeeds()) do if n.id == "food" then return n end end end
check("empty bags, no word", not need())
hold(7, 2, 3, 6, 8)
check("food without the experience, and other things with 5%, stay silent", not need(), need() and need().text)
hold(7, 1)
check("the bat wing is said", need() and need().text:find("Crispy Bat Wing", 1, true) and need().text:find("5% more", 1, true) and need().card, need() and need().text)
check("and stands on the list", onList())
hold(1, 4)
check("not the one for level 20", need() and need().text:find("Bat Wing", 1, true), need() and need().text)
Client.level = 20
check("the better one once it can be eaten", need() and need().text:find("Big Roast", 1, true), need() and need().text)
Client.level = 60
check("nothing at 60", not need())
Client.level = 15
hold(1)
Client.x = 0.90
check("not on the way", not need())
Client.x = 0.50
Client.combat = true
check("not in a fight", not onList())
Client.combat = false
local real = ns.GetLiveStep
ns.GetLiveStep = function() return ns.guidesById.hunt.steps[2], ns.guidesById.hunt end
check("not for an errand", not need())
ns.GetLiveStep = real

need()
local refreshes, request = 0, ns.RequestRefresh
ns.RequestRefresh = function() refreshes = refreshes + 1 end
Client:Fire("UNIT_AURA", "player")
Client:Fire("UNIT_AURA", "target")
check("another buff is not news", refreshes == 0, refreshes)
ns.Reminders:Hide(onList())
check("waved off, it is hidden", not ns.Reminders:Wanted(need()))
refreshes, fed = 0, "Well Fed"
Client:Fire("UNIT_AURA", "player")
check("eating is", refreshes == 1, refreshes)
check("well fed, no word", not need())
refreshes, fed = 0, nil
Client:Fire("UNIT_AURA", "player")
check("hungry again", refreshes == 1 and need() and ns.Reminders:Wanted(need()))
ns.RequestRefresh = request

local before = tooltips
for _ = 1, 20 do need() end
check("each description is read once", tooltips == before, tooltips - before)
spells = { [19705] = "Bem Alimentado", [433] = "Comida" }
hold(5)
check("another language, with other words", need() and need().text:find("Asa de Morcego", 1, true), need() and need().text)
fed = "Bem Alimentado"
check("and its own name for the buff", not need())
fed = nil
local auras = C_UnitAuras
C_UnitAuras = nil
check("a game that does not tell is not guessed at", not need())
C_UnitAuras = { GetAuraDataByIndex = function() error("not now") end }
check("nor one that refuses", not need())
C_UnitAuras = auras
ns.Reminders:SetOff("food", true)
check("the kind can be turned off", not ns.Reminders:Wanted(need()))
check("no errors", #Client.errors == 0, Client.errors[1])
os.exit(failed == 0 and 0 or 1)
