-- Original Dwarf and Gnome starter guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Map 1426 is Dun Morogh.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "coldridge-dwarfgnome",
	title = "Coldridge Valley (Dwarf and Gnome)",
	minLevel = 1,
	maxLevel = 6,
	only = "Dwarf Gnome",
	next = "dunmorogh-dwarfgnome",
	text = [[
# Original Trailstone route for a new Dwarf or Gnome in Coldridge Valley.
guide Coldridge Valley (Dwarf and Gnome)
level 1 6
only Dwarf Gnome
next dunmorogh-dwarfgnome

step
only Dwarf Gnome
note Speak with Sten Stoutarm on the road below Anvilmar.
accept 179
goto 1426 29.93 71.20

step
only Dwarf Gnome
note Hunt Ragged Young Wolves south of the road and loot Tough Wolf Meat.
collect 179
goto 1426 28.60 74.80

step
only Dwarf Gnome
note Return the wolf meat to Sten Stoutarm.
turnin 179
goto 1426 29.93 71.20

step
only Dwarf Gnome
note Accept A New Threat from Balir Frosthammer beside Sten.
after 179
accept 170
goto 1426 29.71 71.25

step
only Dwarf Gnome
note Accept Coldridge Valley Mail Delivery from Sten Stoutarm.
after 179
accept 233
goto 1426 29.93 71.20

step
only Dwarf Warrior
note Take Sten's Simple Rune to Thran Khorman.
after 179
accept 3106
goto 1426 29.93 71.20

step
only Dwarf Warrior
note Speak with Thran Khorman inside Anvilmar.
turnin 3106
goto 1426 28.83 67.24

step
only Gnome Warrior
note Take Sten's Simple Memorandum to Thran Khorman.
after 179
accept 3112
goto 1426 29.93 71.20

step
only Gnome Warrior
note Speak with Thran Khorman inside Anvilmar.
turnin 3112
goto 1426 28.83 67.24

step
only Dwarf Paladin
note Take Sten's Consecrated Rune to Bromos Grummner.
after 179
accept 3107
goto 1426 29.93 71.20

step
only Dwarf Paladin
note Speak with Bromos Grummner inside Anvilmar.
turnin 3107
goto 1426 28.83 68.33

step
only Dwarf Hunter
note Take Sten's Etched Rune to Thorgas Grimson.
after 179
accept 3108
goto 1426 29.93 71.20

step
only Dwarf Hunter
note Speak with Thorgas Grimson inside Anvilmar.
turnin 3108
goto 1426 29.18 67.46

step
only Dwarf Rogue
note Take Sten's Encrypted Rune to Solm Hargrin.
after 179
accept 3109
goto 1426 29.93 71.20

step
only Dwarf Rogue
note Speak with Solm Hargrin inside Anvilmar.
turnin 3109
goto 1426 28.37 67.51

step
only Gnome Rogue
note Take Sten's Encrypted Memorandum to Solm Hargrin.
after 179
accept 3113
goto 1426 29.93 71.20

step
only Gnome Rogue
note Speak with Solm Hargrin inside Anvilmar.
turnin 3113
goto 1426 28.37 67.51

step
only Dwarf Priest
note Take Sten's Hallowed Rune to Branstock Khalder.
after 179
accept 3110
goto 1426 29.93 71.20

step
only Dwarf Priest
note Speak with Branstock Khalder inside Anvilmar.
turnin 3110
goto 1426 28.60 66.39

step
only Gnome Priest
note Take Sten's Hallowed Memorandum to Branstock Khalder.
after 179
accept 98574
goto 1426 29.93 71.20

step
only Gnome Priest
note Speak with Branstock Khalder inside Anvilmar.
turnin 98574
goto 1426 28.60 66.39

step
only Gnome Mage
note Take Sten's Glyphic Memorandum to Marryk Nurribit.
after 179
accept 3114
goto 1426 29.93 71.20

step
only Gnome Mage
note Speak with Marryk Nurribit inside Anvilmar.
turnin 3114
goto 1426 28.71 66.36

step
only Gnome Warlock
note Take Sten's Tainted Memorandum to Alamar Grimm.
after 179
accept 3115
goto 1426 29.93 71.20

step
only Gnome Warlock
note Speak with Alamar Grimm upstairs in Anvilmar.
turnin 3115
goto 1426 28.65 66.14

step
only Dwarf Shaman
note Take Sten's Archaic Rune to your shaman trainer in Anvilmar.
after 179
accept 98581
goto 1426 29.93 71.20

step
only Dwarf Shaman
note Speak with the shaman trainer inside Anvilmar.
turnin 98581
goto 1426 28.90 66.80

step
only Dwarf Gnome
note Kill Rockjaw Troggs and Burly Rockjaw Troggs in the southern hills.
kill 170
goto 1426 27.80 78.40

step
only Dwarf Gnome
note Return A New Threat to Balir Frosthammer.
turnin 170
goto 1426 29.71 71.25

step
only Dwarf Gnome
note Accept A Refugee's Quandary from Felix Whindlebolt in Anvilmar.
opens 3
accept 3361
goto 1426 28.55 67.65

step
only Dwarf Gnome
note Deliver Sten's letters to Talin Keeneye by the frozen lake.
turnin 233
goto 1426 22.60 71.43

step
only Dwarf Gnome
note Accept The Boar Hunter from Talin Keeneye.
accept 183
goto 1426 22.60 71.43

step
only Dwarf Gnome
note Accept the second Coldridge Valley Mail Delivery from Talin.
after 233
accept 234
goto 1426 22.60 71.43

step
only Dwarf Gnome
note Hunt Small Crag Boars around Talin's camp.
kill 183
goto 1426 21.80 72.60

step
only Dwarf Gnome
note Return The Boar Hunter to Talin Keeneye.
turnin 183
goto 1426 22.60 71.43

step
only Dwarf Gnome
note Find Felix's Bucket of Bolts near the southern troll camps.
collect 3361
goto 1426 26.30 79.30 Felix's Bucket of Bolts

step
only Dwarf Gnome
note Find Felix's Chest west of the first troll camp.
collect 3361
goto 1426 22.80 79.90 Felix's Chest

step
only Dwarf Gnome
note Find Felix's Box farther west along the snow.
collect 3361
goto 1426 20.90 76.10 Felix's Box

step
only Dwarf Gnome
note Return Felix's belongings to Felix Whindlebolt in Anvilmar.
turnin 3361
goto 1426 28.55 67.65

step
only Dwarf Gnome
note Deliver Talin's letter to Grelin Whitebeard.
turnin 234
goto 1426 25.08 75.71

step
only Dwarf Gnome
note Accept The Troll Cave from Grelin Whitebeard.
accept 182
goto 1426 25.08 75.71

step
only Dwarf Gnome
note Accept Scalding Mornbrew Delivery from Nori Pridedrift.
opens 4
accept 3364
goto 1426 24.98 75.96

step
only Dwarf Gnome
note Carry the scalding mornbrew to Durnan Furcutter in Anvilmar before it cools.
turnin 3364
goto 1426 28.77 66.37

step
only Gnome Warlock
note Take Beginnings from Alamar Grimm upstairs in Anvilmar. It leads to your first demon.
accept 1599
goto 1426 28.65 66.14

step
only Dwarf Gnome Shaman
note Take Call of Earth from Teo Hammerstorm in Anvilmar. It leads to your earth totem.
opens 4
accept 94373
goto 1426 28.79 66.18

step
only Dwarf Gnome
note Accept Bring Back the Mug from Durnan Furcutter.
opens 4
after 3364
accept 3365
goto 1426 28.77 66.37

step
only Dwarf Gnome
note Return Nori's mug to Nori Pridedrift.
turnin 3365
goto 1426 24.98 75.96

step
only Dwarf Gnome
note Kill Frostmane Troll Whelps around the southern cave.
kill 182
goto 1426 26.80 79.80

step
only Dwarf Gnome
note Return The Troll Cave to Grelin Whitebeard.
turnin 182
goto 1426 25.08 75.71

step
only Dwarf Gnome
note Accept The Stolen Journal from Grelin.
after 182
accept 218
goto 1426 25.08 75.71

step
only Gnome Warlock
note Kill Frostmane Novices in the troll cave and loot their feather charms.
via 1426 26.80 79.86 Troll cave
collect 1599
goto 1426 29.40 81.00

step
only Dwarf Gnome Shaman
note Kill Frostmane Novices in the troll cave until the Iceclaw Bear Pendant drops.
via 1426 26.80 79.86 Troll cave
collect 94373
goto 1426 29.40 81.00

step
only Dwarf Gnome
note Enter the troll cave and take Grelin's journal from Grik'nir the Cold.
collect 218
via 1426 26.80 79.86 Troll cave
goto 1426 30.50 80.20

step
only Dwarf Gnome
note Bring the journal back to Grelin Whitebeard.
turnin 218
goto 1426 25.08 75.71

step
only Dwarf Gnome
note Accept Senir's Observations from Grelin.
after 218
accept 282
goto 1426 25.08 75.71

step
only Gnome Warlock
note Bring the feather charms to Alamar Grimm.
turnin 1599
goto 1426 28.65 66.14

step
only Dwarf Gnome Shaman
note Bring the pendant to Teo Hammerstorm.
turnin 94373
goto 1426 28.79 66.18

step
only Dwarf Gnome Shaman
note Take the earth sapta from Teo Hammerstorm.
after 94373
accept 94374
goto 1426 28.79 66.18

step
only Dwarf Gnome Shaman
note Drink the sapta here, then speak with the Minor Manifestation of Earth.
tip You only see it while the sapta lasts.
turnin 94374
goto 1426 24.84 61.86

step
only Dwarf Gnome Shaman
note Take the last part of Call of Earth from the manifestation.
after 94374
accept 94375
goto 1426 24.84 61.86

step
only Dwarf Gnome Shaman
note Return to Teo Hammerstorm for your earth totem.
turnin 94375
goto 1426 28.79 66.18

step
only Dwarf Gnome
note Kill the Snow Leopard Prowler at the camp in the hills and take Gozwin's log.
held
kill 97277
collect 97277
goto 1426 27.27 62.86

step
only Dwarf Gnome
note Bring Gozwin's log to Grund Drokda.
held
turnin 97277
goto 1426 28.67 67.52

step
only Dwarf Gnome
note Take Grelin's report to Mountaineer Thalos at Coldridge Pass.
turnin 282
goto 1426 33.48 71.84

step
only Dwarf Gnome
note Accept the next Senir's Observations from Mountaineer Thalos.
after 282
accept 420
goto 1426 33.48 71.84

step
only Dwarf Gnome
note Take The Adventurer from Mountaineer Thalos.
after 282
opens 4
unless 96608
accept 96628
goto 1426 33.48 71.84

step
only Dwarf Gnome
note Accept Supplies to Tannok from Hands Springsprocket.
accept 2160
goto 1426 33.85 72.24

step
only Dwarf Gnome
note Coldridge Valley is done. Follow the tunnel and the east road to Kharanos.
tip Dun Morogh is next. Go through the tunnel and follow the road east to Kharanos.
confirm
]],
})
