-- Original Horde Burning Steppes guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1428 Burning Steppes, 1418 Badlands, 1427 Searing Gorge.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "burning-horde",
	title = "Burning Steppes (Horde)",
	minLevel = 50,
	maxLevel = 58,
	only = "Horde",
	next = "plaguelands-horde",
	text = [[
# Original Trailstone route for Horde entering Burning Steppes.
guide Burning Steppes (Horde)
level 50 58
fits 51
only Horde
next plaguelands-horde

step
only Horde
note Take Dreadmaul Rock from Thal'trak Proudtusk in Kargath.
accept 3821
goto 1418 3.40 48.10

step
only Horde
note Take The Rise of the Machines from Hierophant Theodora Mulvadania.
opens 52
accept 4061
goto 1418 3.00 47.80

step
only Horde
note Fly to Flame Crest. The flight master stands in the Horde camp.
tip Yuka Screwspigot repairs in the cave. Gruna sells food. There is no inn here.
fly 1428 65.60 24.20
goto 1428 65.20 23.80

step
only Horde
note Take Tablet of the Seven from Maxwort Uberglint.
accept 4296
goto 1428 65.20 23.80

step
only Horde
note Take Broodling Essence from Tinkee Steamboil.
accept 4726
goto 1428 65.20 23.80

step
only Horde
note Take Grark Lorkrub from Lexlort in Kargath.
optional
opens 52
after 4082
accept 4122
goto 1418 5.80 47.60

step
only Horde
note Copy the Tablet of the Seven in the Ruins of Thaurissan.
quest 4296
goto 1428 54.10 40.80

step
only Horde
note Take the Tablet Transcript from the tablet.
collect 4296
goto 1428 54.10 40.80

step
only Horde
note Return the Tablet Transcript to Maxwort Uberglint.
turnin 4296
goto 1428 65.20 23.80

step
only Horde
note Kill golems and elementals around the ruins for ten Fractured Elemental Shards.
collect 4061
goto 1428 56.70 41.20
also 1428 67.43 37.57

step
only Horde
note Use Tinkee's Draco-Incarcinatrix on living broodlings.
quest 4726
goto 1428 88.30 29.80

step
only Horde
note Collect eight broodling essences.
collect 4726
goto 1428 88.30 29.80
also 1428 81.01 28.20
also 1428 90.57 47.39

step
only Horde
note Climb Dreadmaul Rock and click Sha'ni's remains on the altar to call her ghost.
tip The remains lie between four pillars.
turnin 3821
goto 1428 80.10 45.40

step
only Horde
note Take Krom'Grul from Sha'ni Proudtusk.
after 3821
accept 3822
goto 1428 80.10 45.40

step
only Horde
note Kill Krom'Grul in the caves under Dreadmaul Rock and loot Sha'ni's nose-ring.
collect 3822
goto 1428 79.20 47.10

step
only Horde
note Use Lexlort's shackles on Grark Lorkrub in the Blackrock fortress and start the escort.
quest 4122
goto 1428 40.20 34.20

step
only Horde
note Speak with Grark Lorkrub once he is captured.
turnin 4122
goto 1428 40.20 34.20

step
only Horde
note Take Precarious Predicament from Grark Lorkrub.
opens 52
after 4122
accept 4121
goto 1428 40.20 34.20

step
only Horde
note Escort Grark through Blackrock Mountain to Lexlort's men on the Searing Gorge side.
quest 4121
goto 1428 25.73 27.10

step
only Horde
note Report Grark's capture to Lexlort in Kargath.
turnin 4121
goto 1418 5.88 47.63

step
only Horde
note Return the broodling essences to Tinkee Steamboil.
turnin 4726
goto 1428 65.20 23.80

step
only Horde
note Take Felnok Steelspring from Tinkee Steamboil.
after 4726
accept 4808
goto 1428 65.20 23.80

step
only Horde
note Return the shards to Hierophant Theodora Mulvadania in Kargath.
turnin 4061
goto 1418 3.00 47.80

step
only Horde
note Take the next part of The Rise of the Machines from Theodora Mulvadania.
opens 52
after 4061
accept 4062
goto 1418 3.00 47.80

step
only Horde
note Deliver the Elemental Shard Sample to Lotwil Veriatus at the eastern Badlands camp.
turnin 4062
goto 1418 25.90 44.90

step
only Horde
note Return Sha'ni's nose-ring to Thal'trak Proudtusk in Kargath.
turnin 3822
goto 1418 3.40 48.10

step
only Horde
note Take A Taste of Flame from Cyrus Therepentous.
tip This one needs the Black Dragonflight Molt from the chest at the end of Velarok's work in Searing Gorge.
group
opens 52
accept 4022
goto 1428 94.40 31.80

step
only Horde
note Show the molt to Cyrus.
turnin 4022
goto 1428 94.40 31.80

step
only Horde
note Take A Taste of Flame from Cyrus Therepentous.
tip Without a molt, an elite Frenzied Black Drake attacks you outside the cave. The drake resists fire.
optional
group
opens 52
accept 4023
goto 1428 94.40 31.80

step
only Horde
note Kill the Frenzied Black Drake and take its molt.
collect 4023
goto 1428 95.00 31.60

step
only Horde
note Show the drake's molt to Cyrus.
turnin 4023
goto 1428 94.40 31.80
tip Bael'Gar in Blackrock Depths finishes A Taste of Flame. Use the Dungeons tab for that fight.

step
only Horde
note Deliver Tinkee's letter to Felnok Steelspring in Everlook.
turnin 4808
goto 1452 61.60 38.60

step
only Horde
note Take Chillwind Horns from Felnok Steelspring.
after 4808
accept 4809
goto 1452 61.60 38.60

step
only Horde
note Kill Chillwind chimaeras and fledglings around Everlook for eight uncracked horns.
collect 4809
goto 1452 60.40 21.80

step
only Horde
note Return the horns to Felnok Steelspring.
turnin 4809
goto 1452 61.60 38.60

step
only Horde
note Take Return to Tinkee from Felnok Steelspring.
after 4809
accept 4810
goto 1452 61.60 38.60

step
only Horde
note Return Felnok's package to Tinkee Steamboil at Flame Crest.
turnin 4810
goto 1428 65.20 23.80

step
only Horde
note The Burning Steppes are done. The Western Plaguelands are the next Horde map.
tip Fly to Undercity and ride east to The Bulwark.
confirm
]],
})
