-- Step text says what to do. Checks the routes whose wording was cleaned: add yours to the list once it passes.
local root = arg and arg[1] or "."
local cleaned = {
	"StonetalonAlliance", "Stonetalon", "SouthernBarrens", "AshenvaleAlliance", "AshenvaleHorde", "ThousandNeedles",
	"HillsbradAlliance", "HillsbradHorde", "StranglethornSouthAlliance", "StranglethornSouthHorde",
	"ArathiAlliance", "ArathiHorde", "DustwallowAlliance", "DustwallowHorde", "BadlandsAlliance", "BadlandsHorde",
	"DesolaceAlliance", "DesolaceHorde", "SwampAlliance", "SwampHorde", "RivergladesAlliance", "RivergladesHorde", "Shendralas",
}
-- Lower case, plain text. Each comes with the reason it is not for players.
local banned = {
	{ "%f[%a]skip%f[%A]", "the addon knows what to skip" },
	{ "still open", "the addon knows what is open" },
	{ "not open", "the addon knows what is open" },
	{ "offers it", "the addon knows what is offered" },
	{ "written horde", "a work note" },
	{ "written alliance", "a work note" },
	{ "stay tips", "a work note" },
	{ "todo", "a work note" },
}
local failed = 0
local function check(name, ok, got)
	print((ok and "ok    " or "FAIL  ") .. name .. ((not ok and got) and (" (" .. got .. ")") or ""))
	if not ok then failed = failed + 1 end
end

for _, name in ipairs(cleaned) do
	local file = assert(io.open(root .. "/Guides/" .. name .. ".lua", "rb"))
	local text = file:read("*a"):gsub("\r", "")
	file:close()
	local first, count, seen = nil, 0, {}
	local function fault(line, why)
		count = count + 1
		first = first or (why .. ": " .. line)
	end
	-- Each block starts at "step" on its own line.
	for block in (text:gsub("\nstep\n", "\n\1")):gmatch("\1([^\1]*)") do
		local note, only, turnins = "", "", {}
		for line in block:gmatch("[^\n]+") do
			local said = line:match("^note (.+)") or line:match("^tip (.+)")
			if said then
				local low = said:lower()
				for _, rule in ipairs(banned) do
					if low:find(rule[1]) then fault(said, rule[2]) end
				end
			end
			note = line:match("^note (.+)") or note
			only = line:match("^only (.+)") or only
			local quest = line:match("^turnin (%d+)")
			if quest then turnins[#turnins + 1] = quest end
		end
		for _, quest in ipairs(turnins) do
			if note:find(" and take the ") or note:find(", then take ") then fault(note, "a hand-in announces the next quest") end
			local key = quest .. " " .. only
			if seen[key] then fault(note, "the same hand-in twice") end
			seen[key] = true
		end
	end
	check(name .. " says what to do", count == 0, count .. ", first " .. tostring(first))
end
os.exit(failed == 0 and 0 or 1)
