-- Original Horde Searing Gorge guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1427 Searing Gorge, 1446 Tanaris.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "searing-horde",
	title = "Searing Gorge (Horde)",
	minLevel = 43,
	maxLevel = 52,
	only = "Horde",
	next = "azshara-horde",
	text = [[
# Original Trailstone route for Horde entering Searing Gorge.
guide Searing Gorge (Horde)
level 43 52
fits 46
only Horde
next azshara-horde

step
only Horde
note Fly to Thorium Point. The Horde flight master stands on the north rim.
fly 1427 34.80 30.60
goto 1427 39.00 39.20

step
only Horde
note Take Divine Retribution from Velarok Windblade.
accept 3441
goto 1427 39.00 39.20

step
only Horde
note Listen to Velarok's story, then speak with him again.
speak
quest 3441
goto 1427 39.00 39.20

step
only Horde
note Speak with Velarok again.
turnin 3441
goto 1427 39.00 39.20

step
only Horde
note Take The Flawless Flame from Velarok Windblade.
after 3441
accept 3442
goto 1427 39.00 39.20

step
only Horde
note Kill elementals for four Hearts of Flame and war golems for four globes of Golem Oil.
collect 3442
goto 1427 46.80 38.20 Heart of Flame, Golem Oil
also 1427 55.56 43.89 Heart of Flame, Golem Oil
also 1427 52.82 53.41 Heart of Flame, Golem Oil

step
only Horde
note Return the hearts and the oil to Velarok Windblade.
turnin 3442
goto 1427 39.00 39.20

step
only Horde
note Take Forging the Shaft from Velarok Windblade.
after 3442
accept 3443
goto 1427 39.00 39.20

step
only Horde
note Kill Dark Iron dwarves in the Cauldron for eight Thorium Plated Daggers.
collect 3443
goto 1427 42.60 34.50

step
only Horde
note Return the daggers to Velarok Windblade.
turnin 3443
goto 1427 39.00 39.20

step
only Horde
note Take The Flame's Casing from Velarok Windblade.
group
after 3443
accept 3452
goto 1427 39.00 39.20

step
only Horde
note Kill cultists in the Twilight camp until one drops a Symbol of Ragnaros.
tip They are elite, so bring a group.
collect 3452
goto 1427 24.70 35.90

step
only Horde
note Return the symbol to Velarok Windblade.
turnin 3452
goto 1427 39.00 39.20

step
only Horde
note Take The Torch of Retribution from Velarok Windblade.
after 3452
accept 3453
goto 1427 39.00 39.20

step
only Horde
note Wait for Velarok to finish the torch, then speak with him.
quest 3453
goto 1427 38.90 38.90

step
only Horde
note Take the finished torch from Velarok.
turnin 3453
goto 1427 38.90 38.90

step
only Horde
note Take the next part of The Torch of Retribution from Velarok Windblade.
after 3453
accept 3454
goto 1427 38.90 38.90

step
only Horde
note Pick up the Torch of Retribution beside Velarok.
turnin 3454
goto 1427 39.00 39.00

step
only Horde
note Take Squire Maltrake from Velarok Windblade.
after 3454
accept 3462
goto 1427 39.00 39.00

step
only Horde
note Speak with Squire Maltrake.
turnin 3462
goto 1427 39.00 39.00

step
only Horde
note Take Set Them Ablaze! from Squire Maltrake.
after 3462
accept 3463
goto 1427 39.00 39.00

step
only Horde
note Use the torch inside each sentry tower.
quest 3463
goto 1427 35.67 60.68
also 1427 44.03 60.91
also 1427 50.07 54.74
also 1427 33.30 54.48
each

step
only Horde
note Return to Squire Maltrake.
turnin 3463
goto 1427 39.00 39.00

step
only Horde
note Take Trinkets... from the Hoard of the Black Dragonflight, the chest beside Maltrake.
after 3463
accept 3481
goto 1427 39.00 39.00

step
only Horde
note Open the Hoard of the Black Dragonflight.
turnin 3481
goto 1427 39.00 39.00

step
only Horde
note Take Shadoweaver from Nilith Lokrav.
opens 46
accept 3379
goto 1427 41.00 74.80

step
only Horde
note Kill the five Shadowsilk Poachers who wander the central gorge.
kill 3379
goto 1427 59.69 25.52

step
only Horde
note Return the poacher hunt to Nilith Lokrav.
turnin 3379
goto 1427 41.00 74.80

step
only Horde
note Take The Undermarket from Nilith Lokrav.
group
opens 46
after 3379
accept 3385
goto 1427 41.00 74.80

step
only Horde
note Kill Kovic and Clunk in the Cauldron.
kill 3385
goto 1427 34.70 52.00

step
only Horde
note Loot Kovic's satchel.
collect 3385
goto 1427 34.70 52.00

step
only Horde
note Return Kovic's satchel to Nilith Lokrav.
turnin 3385
goto 1427 41.00 74.80

step
only Horde
note Take the next part of The Undermarket from Nilith Lokrav.
after 3385
accept 3402
goto 1427 41.00 74.80

step
only Horde
note Report Kovic's defeat to Vizzklick in Gadgetzan.
turnin 3402
goto 1446 51.00 27.40

step
only Horde
note Use the Grimesilt Outhouse Key on the Wooden Outhouse.
turnin 4451
goto 1427 65.50 62.20

step
only Horde
note Take Caught! from the Wooden Outhouse.
accept 4449
keep 4306 15
goto 1427 65.50 62.20

step
only Horde
note Kill eight Dark Iron geologists around the Grimesilt Dig Site.
kill 4449
goto 1427 63.10 59.60

step
only Horde
note Gather fifteen silk cloth from the same Dark Iron camps.
collect 4449
goto 1427 63.10 59.60

step
only Horde
note Return the fifteen silk cloth to the Wooden Outhouse.
turnin 4449
goto 1427 65.50 62.20

step
only Horde
note Take Ledger from Tanaris from the Wooden Outhouse.
after 4449
accept 4450
goto 1427 65.50 62.20

step
only Horde
note Kill Glassweb spiders around the eastern caves for solid crystal leg shafts.
collect 4450
goto 1427 64.00 57.40 Solid Crystal Leg Shaft

step
only Horde
note Recover the Overdue Package from the damaged crate in Dustwallow Marsh.
collect 4450
goto 1445 54.00 56.00 Overdue Package

step
only Horde
note Kill Jarquia on the Swamp of Sorrows coast and loot Goodsteel's Balanced Flameberge.
collect 4450
goto 1435 94.00 62.00 Goodsteel's Balanced Flameberge

step
only Horde
note Deliver Goodsteel's ledger collection to Krinkle Goodsteel in Gadgetzan.
turnin 4450
goto 1446 51.50 28.70

step
only Horde
note Take Curse These Fat Fingers from Hansel Heavyhands at Thorium Point.
opens 45
accept 7723
goto 1427 38.40 27.90

step
only Horde
note Take Fiery Menace! from Hansel Heavyhands.
opens 45
accept 7724
goto 1427 38.40 27.90

step
only Horde
note Take Incendosaurs? Whateverosaur is More Like It from Hansel Heavyhands.
opens 45
accept 7727
goto 1427 38.40 27.90

step
only Horde
note Take all three quests from the Thorium Point wanted board.
opens 45
accept 7728
accept 7729
accept 7701
goto 1427 37.60 26.50

step
only Horde
note Take What the Flux? from Master Smith Burninate.
opens 45
accept 7722
goto 1427 38.70 28.30

step
only Horde
note Kill twenty Heavy War Golems on the rim and in the Cauldron.
kill 7723
goto 1427 36.00 41.00
also 1427 45.80 41.61
also 1427 36.55 61.46

step
only Horde
note Kill twenty Searing Lava Spiders on the western plateaus and at the lava pools south of Thorium Point.
kill 7724
goto 1427 31.00 55.00
also 1427 27.17 48.55
also 1427 31.02 40.82
also 1427 27.91 66.88

step
only Horde
note Kill twenty Incendosaurs in the lava pools inside the Slag Pit.
kill 7727
via 1427 47.52 46.46 The Slag Pit
goto 1427 49.00 39.00

step
only Horde
note Kill Dark Iron Steamsmiths south of Thorium Point until one drops the Smithing Tuyere.
collect 7728
goto 1427 40.00 50.00 Smithing Tuyere

step
only Horde
note Kill Dark Iron Lookouts at the Cauldron towers until one drops the Lookout's Spyglass.
collect 7728
goto 1427 33.00 53.00 Lookout's Spyglass

step
only Horde
note Kill fifteen Dark Iron Taskmasters and fifteen Slavers in the Cauldron camps and the Slag Pit.
kill 7729
goto 1427 41.00 42.00 Dark Iron Slaver, Dark Iron Taskmaster
also 1427 41.22 53.04 Dark Iron Slaver, Dark Iron Taskmaster
also 1427 43.28 31.10 Dark Iron Slaver, Dark Iron Taskmaster

step
only Horde
note Bring a group to the Slag Pit balcony, kill Overseer Maltorius, and loot his head.
tip Two elite guards stand with him.
group
collect 7701
goto 1427 41.00 36.00

step
only Horde
note Grab the Secret Plans: Fiery Flux from the bench behind Overseer Maltorius.
tip You can grab them and leave without killing him.
collect 7722
goto 1427 40.00 36.00

step
only Horde
note Return the golem hunt to Hansel.
turnin 7723
goto 1427 38.40 27.90

step
only Horde
note Return the spider hunt to Hansel.
turnin 7724
goto 1427 38.40 27.90

step
only Horde
note Return the Incendosaur hunt to Hansel.
turnin 7727
goto 1427 38.40 27.90

step
only Horde
note Return the stolen tools to Taskmaster Scrange.
turnin 7728
goto 1427 38.90 27.70

step
only Horde
note Return the Dark Iron cull to Taskmaster Scrange.
turnin 7729
goto 1427 38.90 27.70

step
only Horde
note Return Overseer Maltorius's head to Lookout Captain Lolo Longstriker.
turnin 7701
goto 1427 37.70 26.60

step
only Horde
note Return the fiery flux plans to Master Smith Burninate.
turnin 7722
goto 1427 38.70 28.30

step
only Horde
note Read the Weathered Etching at the back of the Twilight cave on the western rim to start The Burning Beast.
opens 45
accept 81900
goto 1427 14.50 36.40
tip The Burning Beast chain finishes with Bloodmage Lynnore in the Blasted Lands.

step
only Horde
note Searing Gorge is done. Azshara is the next Horde map.
tip Fly to Undercity and take the zeppelin to Orgrimmar. Fly to Valormok if the path is known, or ride north through Ashenvale.
confirm
]],
})
