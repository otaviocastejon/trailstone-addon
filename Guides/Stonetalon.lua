-- Original Horde Stonetalon guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1442 Stonetalon Mountains, 1413 The Barrens, 1454 Orgrimmar, 1456 Thunder Bluff, 1440 Ashenvale.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "stonetalon-horde",
	title = "Stonetalon Mountains (Horde)",
	minLevel = 17,
	maxLevel = 29,
	only = "Horde",
	next = "southern-barrens-horde",
	text = [[
# Original Trailstone route for a Horde traveler entering Stonetalon.
guide Stonetalon Mountains (Horde)
level 17 29
fits 19
only Horde
next southern-barrens-horde

step
only Horde
note Take the west road from the Crossroads to Seereth Stonebreak on the Stonetalon border.
goto 1413 35.30 27.90

step
only Horde
note Return The Spirits of Stonetalon to Seereth Stonebreak.
turnin 1061
goto 1413 35.30 27.90

step
only Horde
note Accept Goblin Invaders from Seereth Stonebreak.
accept 1062
goto 1413 35.30 27.90

step
only Horde
note Hunt Venture Co. loggers in Windshear Crag.
kill 1062
goto 1442 62.40 54.20

step
only Horde
note Return the logger count to Seereth Stonebreak.
turnin 1062
goto 1413 35.30 27.90

step
only Horde
note Take The Elder Crone from Seereth Stonebreak.
after 1062
accept 1063
goto 1413 35.30 27.90

step
only Horde
note Take Shredding Machines from Seereth Stonebreak.
after 1062
accept 1068
goto 1413 35.30 27.90

step
only Horde
note Take Avenge My Village from Makaba Flathoof near the southeastern pass.
accept 6548
goto 1413 35.20 27.80

step
only Horde
note Kill Grimtotem ruffians and mercenaries at Grimtotem Post.
kill 6548
goto 1442 81.70 86.44

step
only Horde
note Return the Grimtotem count to Makaba Flathoof.
turnin 6548
goto 1413 35.20 27.80

step
only Horde
note Take Kill Grundig Darkcloud from Makaba Flathoof.
after 6548
accept 6629
goto 1413 35.20 27.80

step
only Horde
note Kill Grundig Darkcloud and the Grimtotem brutes around him.
kill 6629
goto 1442 73.40 86.20

step
only Horde
note Return Grundig's defeat to Makaba Flathoof.
turnin 6629
goto 1413 35.20 27.80

step
only Horde
note Stop at Malaka'jin and take Blood Feeders from Xen'Zilla.
accept 6461
goto 1442 73.20 94.80

step
only Horde
note Hunt deepmoss spiders around Malaka'jin.
kill 6461
goto 1442 59.40 75.60

step
only Horde
note Return the spider count to Xen'Zilla.
turnin 6461
goto 1442 73.20 94.80

step
only Horde
note Accept Jin'Zil's Forest Magic from Jin'Zil at Malaka'jin.
opens 20
accept 1058
goto 1442 74.50 97.80

step
only Horde
note Collect Stonetalon sap, twilight whiskers, courser eyes, and a fey dragon scale for Jin'Zil.
collect 1058
goto 1442 46.60 27.13 Courser Eye
also 1442 37.41 20.93 Stonetalon Sap, Courser Eye
also 1442 39.77 13.76 Twilight Whisker, Stonetalon Sap, Courser Eye
also 1442 33.13 13.21 Twilight Whisker, Stonetalon Sap, Courser Eye
also 1442 25.57 11.48 Twilight Whisker

step
only Horde
note Return Jin'Zil's Forest Magic to Jin'Zil.
turnin 1058
goto 1442 74.50 97.80

step
only Horde
note Climb to Sun Rock Retreat and make the inn your home with Innkeeper Jayka.
confirm
goto 1442 47.50 62.10

step
only Horde
note Learn the Sun Rock Retreat flight path from Tharm.
path
goto 1442 45.10 59.80

step
only Horde
note Accept Boulderslide Ravine from Mor'rogal.
accept 6421
goto 1442 47.20 64.00

step
only Horde
note Gather resonite crystals in the Boulderslide cave.
collect 6421
goto 1442 59.60 92.30

step
only Horde
note Return the crystals to Mor'rogal.
turnin 6421
goto 1442 47.20 64.00

step
only Horde
note Accept Cycle of Rebirth from Tammra Windfield.
accept 6301
goto 1442 47.50 58.40

step
only Horde
note Gather Gaea seeds on the ground north of Sun Rock.
collect 6301
goto 1442 48.00 39.80

step
only Horde
note Return the seeds to Tammra Windfield.
turnin 6301
goto 1442 47.50 58.40

step
only Horde
note Take New Life from Tammra Windfield.
after 6301
accept 6381
goto 1442 47.50 58.40

step
only Horde
note Plant the enchanted seeds in the Gaea dirt mounds.
quest 6381
goto 1442 35.90 65.00

step
only Horde
note Return the remaining seeds to Tammra Windfield.
turnin 6381
goto 1442 47.50 58.40

step
only Horde
note Accept Elemental War from Tsunaman above the retreat.
opens 19
accept 6393
goto 1442 47.40 64.20

step
only Horde
note Accept Harpies Threaten from Maggran Earthbinder.
opens 18
accept 6282
goto 1442 47.20 61.20

step
only Horde
note Hunt Bloodfury harpies in the Charred Vale.
kill 6282
goto 1442 32.40 67.20 Bloodfury Ambusher, Bloodfury Slayer, Bloodfury Roguefeather, Bloodfury Harpy
also 1442 32.57 60.66 Bloodfury Ambusher, Bloodfury Harpy

step
only Horde
note Collect incendrites from the fire elementals in the Charred Vale.
collect 6393
goto 1442 32.40 67.20
also 1442 32.64 73.51
also 1442 36.55 51.37

step
only Horde
note Return the harpy count to Maggran Earthbinder.
turnin 6282
goto 1442 47.20 61.20

step
only Horde
note Take Bloodfury Bloodline from Maggran Earthbinder.
group
opens 18
after 6282
accept 6283
goto 1442 47.20 61.20

step
only Horde
note Kill Bloodfury Ripper in the Charred Vale and take the proof Maggran asked for.
collect 6283
goto 1442 30.80 62.40

step
only Horde
note Return Bloodfury Ripper's remains to Maggran Earthbinder.
turnin 6283
goto 1442 47.20 61.20

step
only Horde
note Return the incendrites to Tsunaman.
turnin 6393
goto 1442 47.40 64.20

step
only Horde
note Accept Cenarius' Legacy from Braelyn Firehand.
opens 20
accept 1087
goto 1442 45.90 60.40

step
only Horde
note Kill sons of Cenarius, daughters of Cenarius, and Cenarion botanists on Stonetalon Peak.
kill 1087
goto 1442 36.50 12.40

step
only Horde
note Return the peak count to Braelyn Firehand.
turnin 1087
goto 1442 45.90 60.40

step
only Horde
note Take Ordanus from Braelyn Firehand.
opens 20
after 1087
accept 1088
goto 1442 45.90 60.40

step
only Horde
note Kill Keeper Ordanus at the top of the great tree in Ashenvale's Raynewood.
tip Ordanus is a hard fight. Go in with full health and mana.
collect 1088
goto 1440 61.90 51.00

step
only Horde
note Return Ordanus' head to Braelyn Firehand.
turnin 1088
goto 1442 45.90 60.40

step
only Horde
note Take The Den from Braelyn Firehand.
opens 20
after 1088
accept 1089
goto 1442 45.90 60.40

step
only Horde
note Open Talon Den with the Gatekeeper's Key, then use the three cache keys at the Talon Den Hoard.
collect 1089
goto 1442 26.60 10.90

step
only Horde
note Open the Talon Den Hoard at the back of the den.
quest 1089
goto 1442 26.60 10.90

step
only Horde
note Use the hoard at the back of the Talon Den.
turnin 1089
goto 1442 26.60 10.87

step
only Horde
note Take Gerenzo's Orders from Piznik and guard him while he mines.
optional
accept 1090
goto 1442 71.90 60.10

step
only Horde
note Stay with Piznik and kill what attacks him until he is done mining.
confirm
goto 1442 71.90 60.10

step
only Horde
note Speak with Piznik to get the ore he mined.
turnin 1090
goto 1442 71.90 60.10

step
only Horde
note Take the next part of Gerenzo's Orders from Piznik.
after 1090
optional
accept 1092
goto 1442 71.90 60.10

step
only Horde
note Deliver Gerenzo's Orders to Ziz Fizziks.
turnin 1092
goto 1442 59.00 62.60

step
only Horde
note Take Ziz Fizziks from Sputtervalve when you pass through Ratchet.
accept 1483
unless 1093
goto 1413 62.98 37.22

step
only Horde
note Hand Ziz's Super Reaper to Ziz Fizziks.
turnin 1483
goto 1442 59.00 62.60

step
only Horde
note Take Further Instructions from Ziz Fizziks.
optional
accept 1094
goto 1442 59.00 62.60

step
only Horde
note Carry Ziz's envelope to Sputtervalve in Ratchet.
turnin 1094
goto 1413 63.00 37.20

step
only Horde
note Take Further Instructions from Sputtervalve.
after 1094
accept 1095
goto 1413 63.00 37.20

step
only Horde
note Return Sputtervalve's instructions to Ziz Fizziks.
turnin 1095
goto 1442 59.00 62.60

step
only Horde
note Take Gerenzo Wrenchwhistle from Ziz Fizziks.
after 1095
accept 1096
goto 1442 59.00 62.60

step
only Horde
note Kill Gerenzo Wrenchwhistle near the water wheel above Cragpool Lake.
collect 1096
goto 1442 63.40 39.70

step
only Horde
note Return Gerenzo's defeat to Ziz Fizziks.
turnin 1096
goto 1442 59.00 62.60

step
only Horde
note Hunt the shredders XT:4 and XT:9 in Windshear Crag.
kill 1068
goto 1442 66.40 45.80 XT:4
also 1442 64.09 56.62 XT:9
each

step
only Horde
note Return the shredder work to Seereth Stonebreak.
turnin 1068
goto 1413 35.30 27.90

step
only Horde
note Speak with Magatha Grimtotem on Thunder Bluff's Elder Rise.
turnin 1063
goto 1456 69.80 30.90

step
only Horde
note Take Calling in the Reserves from Maggran Earthbinder.
opens 23
accept 5881
goto 1442 47.20 61.20

step
only Horde
note Stonetalon is done for now.
tip The southern Barrens are next. Take the road out past Malaka'jin into the Barrens, then go south to Camp Taurajo. Calling in the Reserves can wait until Thousand Needles.
confirm
]],
})
