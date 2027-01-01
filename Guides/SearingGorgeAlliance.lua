-- Original Alliance Searing Gorge guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1427 Searing Gorge, 1455 Ironforge, 1457 Darnassus, 1446 Tanaris, 1445 Dustwallow, 1435 Swamp of Sorrows.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "searing-alliance",
	title = "Searing Gorge (Alliance)",
	minLevel = 43,
	maxLevel = 52,
	only = "Alliance",
	next = "azshara-alliance",
	text = [[
# Original Trailstone route for Alliance entering Searing Gorge.
guide Searing Gorge (Alliance)
level 43 52
fits 46
only Alliance
next azshara-alliance

step
only Alliance
note Fly to Thorium Point. The Alliance flight master stands on the north rim.
fly 1427 37.90 30.40
goto 1427 39.00 39.20

step
only Alliance
note Take Divine Retribution from Velarok Windblade.
accept 3441
goto 1427 39.00 39.20

step
only Alliance
note Listen to Velarok's story, then speak with him again.
speak
quest 3441
goto 1427 39.00 39.20

step
only Alliance
note Speak with Velarok again.
turnin 3441
goto 1427 39.00 39.20

step
only Alliance
note Take The Flawless Flame from Velarok Windblade.
after 3441
accept 3442
goto 1427 39.00 39.20

step
only Alliance
note Kill elementals for four Hearts of Flame and war golems for four globes of Golem Oil.
collect 3442
goto 1427 46.80 38.20 Heart of Flame, Golem Oil
also 1427 55.56 43.89 Heart of Flame, Golem Oil
also 1427 52.82 53.41 Heart of Flame, Golem Oil

step
only Alliance
note Return the hearts and the oil to Velarok Windblade.
turnin 3442
goto 1427 39.00 39.20

step
only Alliance
note Take Forging the Shaft from Velarok Windblade.
after 3442
accept 3443
goto 1427 39.00 39.20

step
only Alliance
note Kill Dark Iron dwarves in the Cauldron for eight Thorium Plated Daggers.
collect 3443
goto 1427 42.60 34.50

step
only Alliance
note Return the daggers to Velarok Windblade.
turnin 3443
goto 1427 39.00 39.20

step
only Alliance
note Take The Flame's Casing from Velarok Windblade.
group
after 3443
accept 3452
goto 1427 39.00 39.20

step
only Alliance
note Kill cultists in the Twilight camp until one drops a Symbol of Ragnaros.
tip They are elite, so bring a group.
collect 3452
goto 1427 24.70 35.90

step
only Alliance
note Return the symbol to Velarok Windblade.
turnin 3452
goto 1427 39.00 39.20

step
only Alliance
note Take The Torch of Retribution from Velarok Windblade.
after 3452
accept 3453
goto 1427 39.00 39.20

step
only Alliance
note Wait for Velarok to finish the torch, then speak with him.
quest 3453
goto 1427 38.90 38.90

step
only Alliance
note Take the finished torch from Velarok.
turnin 3453
goto 1427 38.90 38.90

step
only Alliance
note Take the next part of The Torch of Retribution from Velarok Windblade.
after 3453
accept 3454
goto 1427 38.90 38.90

step
only Alliance
note Pick up the Torch of Retribution beside Velarok.
turnin 3454
goto 1427 39.00 39.00

step
only Alliance
note Take Squire Maltrake from Velarok Windblade.
after 3454
accept 3462
goto 1427 39.00 39.00

step
only Alliance
note Speak with Squire Maltrake.
turnin 3462
goto 1427 39.00 39.00

step
only Alliance
note Take Set Them Ablaze! from Squire Maltrake.
after 3462
accept 3463
goto 1427 39.00 39.00

step
only Alliance
note Use the Torch of Retribution inside the north, south, east, and west sentry towers.
quest 3463
goto 1427 35.67 60.68
also 1427 44.03 60.91
also 1427 50.07 54.74
also 1427 33.30 54.48
each

step
only Alliance
note Return to Squire Maltrake.
turnin 3463
goto 1427 39.00 39.00

step
only Alliance
note Take Trinkets... from the Hoard of the Black Dragonflight, the chest beside Maltrake.
after 3463
accept 3481
goto 1427 39.00 39.00

step
only Alliance
note Open the Hoard of the Black Dragonflight.
turnin 3481
goto 1427 39.00 39.00

step
only Alliance
note Take Suntara Stones from Dorius Stonetender at the Grimesilt Dig Site.
accept 3367
goto 1427 63.90 61.00

step
only Alliance
note Escort Dorius to the end of his walk, then pick up the singed letter.
turnin 3367
goto 1427 74.40 19.40

step
only Alliance
note Take the next part of Suntara Stones from the singed letter.
after 3367
accept 3368
goto 1427 74.40 19.40

step
only Alliance
note Deliver the letter to Curator Thorius in the Hall of Explorers.
turnin 3368
goto 1455 71.40 16.20

step
only Alliance
note Take Dwarven Justice from Curator Thorius.
after 3368
accept 3371
goto 1455 71.40 16.20

step
only Alliance
note Return to the Dying Archaeologist at the Suntara altar.
turnin 3371
goto 1427 41.10 25.60

step
only Alliance
note Take Release Them from the Dying Archaeologist.
after 3371
accept 3372
goto 1427 41.10 25.60

step
only Alliance
note Pick up the Mysterious Artifact at the Twilight camp in the northwest.
collect 3372
goto 1427 29.10 25.90

step
only Alliance
note Place the artifact on the Altar of Suntara.
turnin 3372
goto 1427 41.10 25.60

step
only Alliance
note Take Rise, Obsidion! from Dying Archaeologist beside the altar.
group
opens 45
after 3372
accept 3566
goto 1427 41.10 25.60

step
only Alliance
note Kill Lathoric the Black and Obsidion at the altar and loot both trophies.
collect 3566
goto 1427 41.30 25.50

step
only Alliance
note Return Lathoric's head and Obsidion's heart to Curator Thorius.
turnin 3566
goto 1455 71.40 16.20

step
only Alliance
note Take Prayer to Elune from Zamael Lunthistle at the Twilight camp.
accept 3377
goto 1427 29.40 26.40

step
only Alliance
note Listen to Zamael's tale, then speak with him again.
speak
quest 3377
goto 1427 29.40 26.40

step
only Alliance
note Speak with Zamael again.
turnin 3377
goto 1427 29.40 26.40

step
only Alliance
note Take the next part of Prayer to Elune from Zamael Lunthistle.
group
after 3377
accept 3378
goto 1427 29.40 26.40

step
only Alliance
note Kill elite Twilight cultists around the gorge until one drops the Prayer to Elune.
collect 3378
goto 1427 29.10 25.90

step
only Alliance
note Carry the Prayer to Elune to Astarii Starseeker in Darnassus.
turnin 3378
goto 1457 38.40 80.80

step
only Alliance
note Use the Grimesilt Outhouse Key on the Wooden Outhouse.
turnin 4451
goto 1427 65.50 62.20

step
only Alliance
note Take Caught! from the Wooden Outhouse.
accept 4449
keep 4306 15
goto 1427 65.50 62.20

step
only Alliance
note Kill eight Dark Iron geologists around the Grimesilt Dig Site.
kill 4449
goto 1427 63.10 59.60

step
only Alliance
note Gather fifteen silk cloth from the same Dark Iron camps.
collect 4449
goto 1427 63.10 59.60

step
only Alliance
note Return the fifteen silk cloth to the Wooden Outhouse.
turnin 4449
goto 1427 65.50 62.20

step
only Alliance
note Take Ledger from Tanaris from the Wooden Outhouse.
after 4449
accept 4450
goto 1427 65.50 62.20

step
only Alliance
note Kill Glassweb spiders around the eastern caves for solid crystal leg shafts.
collect 4450
goto 1427 64.00 57.40 Solid Crystal Leg Shaft

step
only Alliance
note Recover the Overdue Package from the damaged crate in Dustwallow Marsh.
collect 4450
goto 1445 54.00 56.00 Overdue Package

step
only Alliance
note Kill Jarquia on the Swamp of Sorrows coast and loot Goodsteel's Balanced Flameberge.
collect 4450
goto 1435 94.00 62.00 Goodsteel's Balanced Flameberge

step
only Alliance
note Deliver the ledger collection to Krinkle Goodsteel in Gadgetzan.
turnin 4450
goto 1446 51.50 28.70

step
only Alliance
note Take Shadoweaver from Nilith Lokrav.
opens 46
accept 3379
goto 1427 41.00 74.80

step
only Alliance
note Kill the five Shadowsilk Poachers who wander the central gorge.
kill 3379
goto 1427 59.69 25.52

step
only Alliance
note Return the poacher hunt to Nilith Lokrav.
turnin 3379
goto 1427 41.00 74.80

step
only Alliance
note Take The Undermarket from Nilith Lokrav.
group
opens 46
after 3379
accept 3385
goto 1427 41.00 74.80

step
only Alliance
note Kill Kovic and Clunk in the Cauldron.
kill 3385
goto 1427 34.70 52.00

step
only Alliance
note Loot Kovic's satchel.
collect 3385
goto 1427 34.70 52.00

step
only Alliance
note Return Kovic's satchel to Nilith Lokrav.
turnin 3385
goto 1427 41.00 74.80

step
only Alliance
note Take the next part of The Undermarket from Nilith Lokrav.
after 3385
accept 3402
goto 1427 41.00 74.80

step
only Alliance
note Report Kovic's defeat to Vizzklick in Gadgetzan.
turnin 3402
goto 1446 51.00 27.40

step
only Alliance
note Take Curse These Fat Fingers from Hansel Heavyhands at Thorium Point.
opens 45
accept 7723
goto 1427 38.40 27.90

step
only Alliance
note Take Fiery Menace! from Hansel Heavyhands.
opens 45
accept 7724
goto 1427 38.40 27.90

step
only Alliance
note Take Incendosaurs? Whateverosaur is More Like It from Hansel Heavyhands.
opens 45
accept 7727
goto 1427 38.40 27.90

step
only Alliance
note Take all three quests from the Thorium Point wanted board.
opens 45
accept 7728
accept 7729
accept 7701
goto 1427 37.60 26.50

step
only Alliance
note Take What the Flux? from Master Smith Burninate.
opens 45
accept 7722
goto 1427 38.70 28.30

step
only Alliance
note Kill twenty Heavy War Golems on the rim and in the Cauldron.
kill 7723
goto 1427 36.00 41.00
also 1427 45.80 41.61
also 1427 36.55 61.46

step
only Alliance
note Kill twenty Searing Lava Spiders on the western plateaus and at the lava pools south of Thorium Point.
kill 7724
goto 1427 31.00 55.00
also 1427 27.17 48.55
also 1427 31.02 40.82
also 1427 27.91 66.88

step
only Alliance
note Kill twenty Incendosaurs in the lava pools inside the Slag Pit.
kill 7727
via 1427 47.52 46.46 The Slag Pit
goto 1427 49.00 39.00

step
only Alliance
note Kill Dark Iron Steamsmiths south of Thorium Point until one drops the Smithing Tuyere.
collect 7728
goto 1427 40.00 50.00 Smithing Tuyere

step
only Alliance
note Kill Dark Iron Lookouts at the Cauldron towers until one drops the Lookout's Spyglass.
collect 7728
goto 1427 33.00 53.00 Lookout's Spyglass

step
only Alliance
note Kill fifteen Dark Iron Taskmasters and fifteen Slavers in the Cauldron camps and the Slag Pit.
kill 7729
goto 1427 41.00 42.00 Dark Iron Slaver, Dark Iron Taskmaster
also 1427 41.22 53.04 Dark Iron Slaver, Dark Iron Taskmaster
also 1427 43.28 31.10 Dark Iron Slaver, Dark Iron Taskmaster

step
only Alliance
note Bring a group to the Slag Pit balcony, kill Overseer Maltorius, and loot his head.
tip Two elite guards stand with him.
group
collect 7701
goto 1427 41.00 36.00

step
only Alliance
note Grab the Secret Plans: Fiery Flux from the bench behind Overseer Maltorius.
tip You can grab them and leave without killing him.
collect 7722
goto 1427 40.00 36.00

step
only Alliance
note Return the golem hunt to Hansel.
turnin 7723
goto 1427 38.40 27.90

step
only Alliance
note Return the spider hunt to Hansel.
turnin 7724
goto 1427 38.40 27.90

step
only Alliance
note Return the Incendosaur hunt to Hansel.
turnin 7727
goto 1427 38.40 27.90

step
only Alliance
note Return the stolen tools to Taskmaster Scrange.
turnin 7728
goto 1427 38.90 27.70

step
only Alliance
note Return the Dark Iron cull to Taskmaster Scrange.
turnin 7729
goto 1427 38.90 27.70

step
only Alliance
note Return Overseer Maltorius's head to Lookout Captain Lolo Longstriker.
turnin 7701
goto 1427 37.70 26.60

step
only Alliance
note Return the fiery flux plans to Master Smith Burninate.
turnin 7722
goto 1427 38.70 28.30

step
only Alliance
note Read the Weathered Etching at the back of the Twilight cave on the western rim to start The Burning Beast.
opens 45
accept 81900
goto 1427 14.50 36.40
tip The Burning Beast chain finishes with Bloodmage Lynnore in the Blasted Lands.

step
only Alliance
note Searing Gorge is done. Azshara is the next Alliance map.
tip Fly to Menethil Harbor, take the boat to Auberdine, then fly to Talrendis Point if the path is known. Otherwise ride east from Astranaar.
confirm
]],
})
