-- Original second visit to Mount Hyjal. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 2482 Mount Hyjal, 1452 Winterspring, 1441 Thousand Needles.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "hyjal-return",
	title = "Return to Hyjal",
	minLevel = 54,
	maxLevel = 60,
	next = "silithus",
	text = [[
# Original Trailstone route for the work that ends back on Mount Hyjal.
guide Return to Hyjal
level 54 60
fits 56
next silithus

step
only NightElf
note Find the carving at the Great Lift in Thousand Needles.
tip Thalanaar has the nearest Alliance flight master.
turnin 92101
goto 1441 31.93 24.00

step
only Orc Troll Tauren Horde Skyborne
note Find the carving at the Great Lift in Thousand Needles.
tip Freewind Post has the nearest Horde flight master.
turnin 92101
goto 1441 31.93 24.00

step
only NightElf
note Take Praise from the veteran's ghost at the carving.
after 92101
accept 92102
goto 1441 31.91 24.48

step
only Orc Troll Tauren Horde Skyborne
note Take Praise from the veteran's ghost at the carving.
after 92101
accept 92102
goto 1441 31.91 24.48

step
only Alliance
note Fly from Everlook to Bluebell in the Tainted Foothills.
fly 2482 55.00 82.80
goto 1452 62.30 36.60

step
only Horde
note Fly from Everlook to Bluebell in the Tainted Foothills.
fly 2482 55.00 82.80
goto 1452 60.50 36.30

step
only NightElf
note Meet the veteran by the broken cannon in Mourning's Rest.
tip Use the Embroidered Scabbard there to call him.
quest 92102
goto 2482 27.50 50.90

step
only NightElf
note Speak with the veteran again.
turnin 92102
goto 2482 27.50 50.90

step
only Orc Troll Tauren Horde Skyborne
note Meet the veteran by the broken cannon in Mourning's Rest.
tip Use the Embroidered Scabbard there to call him.
quest 92102
goto 2482 27.50 50.90

step
only Orc Troll Tauren Horde Skyborne
note Speak with the veteran again.
turnin 92102
goto 2482 27.50 50.90

step
only Human Dwarf Gnome Alliance Skyborne
note Meet the veteran by the broken cannon in Mourning's Rest.
tip Use the Embroidered Scabbard there to call him.
quest 93551
goto 2482 27.50 50.90

step
only Human Dwarf Gnome Alliance Skyborne
note Speak with the veteran again.
turnin 93551
goto 2482 27.50 50.90

step
only Undead
note Meet the veteran by the broken cannon in Mourning's Rest.
tip Use the Embroidered Scabbard there to call him.
quest 93551
goto 2482 27.50 50.90

step
only Undead
note Speak with the veteran again.
turnin 93551
goto 2482 27.50 50.90

step
only NightElf
note Take Ends Meet from the veteran.
after 92102
opens 56
accept 93567
goto 2482 27.50 50.90

step
only Orc Troll Tauren Horde Skyborne
note Take Ends Meet from the veteran.
after 92102
opens 56
accept 93567
goto 2482 27.50 50.90

step
only Human Dwarf Gnome Alliance Skyborne
note Take Ends Meet from the veteran.
after 93551
optional
opens 56
accept 93567
goto 2482 27.50 50.90

step
only Undead
note Take Ends Meet from the veteran.
after 93551
optional
opens 56
accept 93567
goto 2482 27.50 50.90

step
note Speak with the veteran and hear his whole story.
speak
quest 93567
goto 2482 27.50 50.90

step
note Speak with the veteran once the story is told.
turnin 93567
goto 2482 27.50 50.90

step
note Take Soldier's Solace from the veteran.
after 93567
opens 56
accept 96558
goto 2482 27.50 50.90

step
note Put the spirits around the buried Battle Cache to rest.
quest 96558
goto 2482 28.82 52.41

step
note Open the Battle Cache.
turnin 96558
goto 2482 29.00 52.80

step
note Use the Fishing Trip in your bags to start Last Wishes.
after 96558
opens 56
accept 96561

step
note Find the broken fishing basket by the pond in the Cradle of Tranquility.
turnin 96561
goto 2482 35.74 45.16

step
only Horde
note Bring the flag and the scraps to Kal'tinzan in Elderwild.
turnin 91794
goto 2482 13.77 53.06

step
only Alliance
note Bring Shaw's equipment to Johun Dillas.
turnin 96676
goto 2482 43.91 37.81

step
note The work on Mount Hyjal is done. Silithus is the next map.
tip Fly from Bluebell to Everlook. The road goes on through Darnassus for the Alliance and Thunder Bluff for the Horde.
confirm
]],
})
