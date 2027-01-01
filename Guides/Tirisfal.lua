-- Original Undead Tirisfal guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1420 Tirisfal Glades, 1458 Undercity, 1421 Silverpine Forest.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "tirisfal-undead",
	title = "Tirisfal Glades (Undead)",
	minLevel = 5,
	maxLevel = 12,
	only = "Undead",
	next = "silverpine-horde",
	text = [[
# Original Trailstone route for an Undead leaving Deathknell.
guide Tirisfal Glades (Undead)
level 5 12
only Undead
next silverpine-horde

step
only Undead
note If you skipped Calvin on the road, take his letter now.
accept 8
goto 1420 38.20 56.80

step
only Undead
note Deliver Calvin's letter to Innkeeper Renee in Brill.
turnin 8
goto 1420 60.96 51.52

step
only Undead
note Accept Graverobbers from Magistrate Sevren.
accept 358
goto 1420 61.30 50.80

step
only Undead
note Take Patience from Executor Zygand.
accept 99141
goto 1420 60.59 51.76

step
only Undead
note Take Discipline from Executor Zygand.
accept 99134
goto 1420 60.59 51.76

step
only Undead
note Accept A Putrid Task from Deathguard Dillinger.
accept 404
goto 1420 58.20 51.40

step
only Undead
note Ask Deathguard Dillinger for the report.
speak
collect 99141
goto 1420 58.20 51.45 Dillinger's Report

step
only Undead
note Accept Sticks and Bones from Deathguard Bartholomew.
accept 86784
goto 1420 58.47 51.39

step
only Undead
note Use the quest item on 5 Deathguards around Brill.
quest 99134
goto 1420 59.20 52.00

step
only Undead
note Gather Dry Branches around Brill for Bartholomew.
collect 86784
goto 1420 58.80 50.40

step
only Undead
note Deliver the branches to Eleanor Shackleton.
turnin 86784
goto 1420 57.20 55.40

step
only Undead
note Meet Eleanor Shackleton at her campfire south of Brill.
turnin 96656
goto 1420 57.28 55.49

step
only Undead
note Take The Great Outdoors from Eleanor Shackleton.
accept 96607
goto 1420 57.28 55.49

step
only Undead
note Sit by the campfire until the rest bonus shows up.
quest 96607
goto 1420 57.17 55.55

step
only Undead
note Tell Eleanor you are rested.
turnin 96607
goto 1420 57.28 55.49

step
only Undead
note Take Camping 101: Cooking from Eleanor. It leads to a cooking teacher.
after 96607
accept 96658
goto 1420 57.28 55.49

step
only Undead
note Accept Fields of Grief from Deathguard Simmer west of Brill.
accept 365
goto 1420 40.90 54.20

step
only Undead
note Accept Gordo's Task from Gordo on the road.
accept 5481
goto 1420 43.10 54.70

step
only Undead
note Ask Gordo for the report.
speak
collect 99141
goto 1420 43.06 54.69 Gordo's Report

step
only Undead
note Collect Tirisfal Pumpkins at Solliden Farmstead.
collect 365
goto 1420 37.80 51.60

step
only Undead
note Kill 10 Scarlet Warriors west of the pumpkin farm.
held
kill 427
goto 1420 33.64 49.24

step
only Undead
note Kill Scarlet Warriors for 10 insignia rings.
held
collect 374
goto 1420 33.64 49.24
also 1420 53.66 66.00

step
only Undead
note Lead Bareth Dawnstone out of the Crusader Outpost.
held
tip Stay close to Bareth.
quest 99144
goto 1420 31.97 46.33

step
only Undead
note Gather Gloom Weed near the road for Gordo's delivery.
collect 5481
goto 1420 42.40 54.10

step
only Undead
note Deliver the gloom weed to Junior Apothecary Holland in the Brill graveyard.
turnin 5481
goto 1420 57.40 48.80

step
only Undead
note Accept Doom Weed from Holland.
after 5481
accept 5482
goto 1420 57.40 48.80

step
only Undead
note Collect Doom Weed around the mass graves north of the graveyard.
collect 5482
goto 1420 56.20 45.80

step
only Undead
note Collect Putrid Claws from the undead west of Brill.
collect 404
goto 1420 52.40 54.60

step
only Undead
note Return Doom Weed to Holland.
turnin 5482
goto 1420 57.40 48.80

step
only Undead
note Bring the pumpkins to Apothecary Johaan.
turnin 365
goto 1420 59.40 52.40

step
only Undead
note Take Johaan's Laced Pumpkin to the captured zealot in the tavern cellar.
after 365
accept 407
goto 1420 59.40 52.40

step
only Undead
note Tell Shari Stilwell that Bareth is safe.
held
turnin 99144
goto 1420 60.22 52.66

step
only Undead
note Tell Executor Zygand about the Deathguards.
turnin 99134
goto 1420 60.59 51.76

step
only Undead
note Tell Executor Zygand the warriors are dead.
held
turnin 427
goto 1420 60.59 51.76

step
only Undead
note Give the rings to Deathguard Burgess.
held
turnin 374
goto 1420 60.93 52.01

step
only Undead
note Deliver the laced pumpkin in the Gallows End cellar.
turnin 407
goto 1420 61.00 50.80

step
only Undead
note Learn cooking from William Pickman in the tavern, then speak with Pickman again.
turnin 96658
goto 1420 61.75 51.44

step
only Undead
note Clear Rot Hide gnolls and collect Embalming Ichor at the mass graves.
kill 358
goto 1420 54.80 42.60 Rot Hide Graverobber, Embalming Ichor
also 1420 59.35 33.69 Rot Hide Mongrel, Embalming Ichor

step
only Undead
note Return the putrid claws to Dillinger.
turnin 404
goto 1420 58.20 51.40

step
only Undead
note Accept The Mills Overrun from Dillinger.
opens 6
after 404
accept 426
goto 1420 58.20 51.40

step
only Undead
note Collect ribs and skulls at Agamand Mills.
collect 426
goto 1420 47.40 40.80

step
only Undead
note Give Thurman's letter to Yvette Farthing.
held
turnin 361
goto 1420 61.58 52.60

step
only Undead
note Return the mill parts to Dillinger.
turnin 426
goto 1420 58.20 51.40

step
only Undead
note Return Graverobbers to Magistrate Sevren.
turnin 358
goto 1420 61.30 50.80

step
only Undead
note Accept Forsaken Duties from Sevren.
opens 6
after 358
accept 359
goto 1420 61.30 50.80

step
only Undead
note Accept The Prodigal Lich from Sevren.
after 358
accept 405
goto 1420 61.30 50.80

step
only Undead
note Speak with Deathguard Linnea at the eastern waystation.
turnin 359
goto 1420 65.50 60.30

step
only Undead
note Accept Return to the Magistrate from Linnea.
opens 6
after 359
accept 360
goto 1420 65.50 60.30

step
only Undead
note Accept Rear Guard Patrol from Linnea.
opens 6
accept 356
goto 1420 65.50 60.30

step
only Undead
note Take Hides for the Forsaken from Shelene Rhobart.
opens 6
accept 97558
goto 1420 65.43 60.12

step
only Undead
note Ask Deathguard Kristof for the report.
speak
collect 99141
goto 1420 65.25 60.20 Kristof's Report

step
only Undead
note Hunt Bleeding Horrors and Wandering Spirits around Balnir Farmstead.
kill 356
goto 1420 76.40 61.20

step
only Undead
note Return the patrol to Linnea.
turnin 356
goto 1420 65.50 60.30

step
only Undead
note Deliver Linnea's report to Sevren.
turnin 360
goto 1420 61.30 50.80

step
only Undead
note Bring the three reports to Executor Zygand.
turnin 99141
goto 1420 60.59 51.76

step
only Undead
note Take Sevren's orders to Bethor Iceshard in Undercity.
turnin 405
goto 1458 84.00 17.50

step
only Undead
note Take Prompt Potion Runner from Alessandro Luca in Undercity.
tip The time runs from the moment you take it. Go straight to the Apothecarium.
opens 9
accept 97891
goto 1458 58.61 54.68

step
only Undead
note Bring the potion to Doctor Martin Felben in the Apothecarium.
turnin 97891
goto 1458 46.61 74.09

step
only Undead
note Take the Lich's Spellbook from Gunther's books on the island.
held
collect 357
goto 1420 67.96 42.09

step
only Undead
note Bring the spellbook to Bethor Iceshard in Undercity.
held
turnin 357
goto 1458 84.07 17.45

step
only Undead
note Return the book to Gunther Arcanus on the island.
held
turnin 366
goto 1420 68.20 41.92

step
only Undead
note Take a candle from the crate beside Gunther, use it at Lillith's table, and kill Lillith Nefara.
held
kill 409
goto 1420 66.64 44.88

step
only Undead
note Return to Gunther Arcanus.
held
turnin 409
goto 1420 68.20 41.92

step
only Undead
note Bring the Nether Gem to Bethor Iceshard in Undercity.
held
turnin 411
goto 1458 84.07 17.45

step
only Undead
note Accept A New Plague from Apothecary Johaan.
opens 6
accept 367
goto 1420 59.40 52.40

step
only Undead
note Take That Shadowvale Green Elixir from Carolai Anise in Brill.
opens 7
accept 95314
goto 1420 59.43 52.19

step
only Undead
note Kill darkhounds around Brill for their blood.
collect 367
goto 1420 64.54 53.54
also 1420 48.62 53.68
also 1420 56.62 64.36
also 1420 47.33 50.98

step
only Undead
note Kill Captain Perrine, 3 Scarlet Zealots, and 3 Scarlet Missionaries.
held
kill 370
goto 1420 51.14 67.80

step
only Undead
note Return the blood to Johaan.
turnin 367
goto 1420 59.40 52.40

step
only Undead
note Tell Executor Zygand that Perrine is dead.
held
turnin 370
goto 1420 60.59 51.76

step
only Undead
note Accept the next plague sample.
opens 6
after 367
accept 368
goto 1420 59.40 52.40

step
only Undead
note Collect Vile Fin Scales from murlocs on the coast.
collect 368
goto 1420 58.80 32.40

step
only Undead
note Kill Vile Fin murlocs, duskbats, and darkhounds for their hides.
collect 97558
goto 1420 60.90 27.20 Vile Fin Murloc Skin
also 1420 62.30 43.90 Duskbat Wing Membrane
also 1420 63.60 41.70 Darkhound Hide
also 1420 65.10 54.60 Duskbat Wing Membrane
also 1420 66.10 55.60 Darkhound Hide

step
only Undead
note Return the scales to Johaan.
turnin 368
goto 1420 59.40 52.40

step
only Undead
note Accept The Chill of Death from Gretchen Dedmar.
opens 7
accept 375
goto 1420 61.90 52.70

step
only Undead
note Collect Duskbat Pelts. Buy Coarse Thread from a vendor if needed.
collect 375
goto 1420 58.00 55.20

step
only Undead
note Return the pelts and thread to Gretchen.
turnin 375
goto 1420 61.90 52.70

step
only Undead
note Read the Wanted notice in Brill.
opens 6
accept 398
goto 1420 60.70 51.50

step
only Undead
note Kill Maggot Eye near Garren's Haunt and take his paw.
collect 398
goto 1420 58.70 31.80

step
only Undead
note Turn Maggot Eye's Paw in to Executor Zygand.
turnin 398
goto 1420 60.60 51.80

step
only Undead
note Pick 5 Tomb Weed around Balnir Farmstead.
held
collect 99142
goto 1420 74.28 60.22

step
only Undead
note Bring the Tomb Weed to Junior Apothecary Holland.
held
turnin 99142
goto 1420 57.44 48.85

step
only Undead
note Accept The Haunted Mills from Coleman Farthing.
opens 7
accept 362
goto 1420 61.70 52.30

step
only Undead
note Accept Deaths in the Family from Coleman.
opens 7
accept 354
goto 1420 61.70 52.30

step
only Undead
note Recover the Agamand family remains at the mills.
collect 362
goto 1420 47.60 39.80

step
only Undead
note Collect Gregor's, Nissa's, and Thurman's remains.
collect 354
goto 1420 45.79 29.39 Gregor's Remains, Thurman's Remains
also 1420 49.74 36.34 Nissa's Remains
each

step
only Undead
note Return Devlin's remains to Coleman.
turnin 362
goto 1420 61.70 52.30

step
only Undead
note Return the family remains to Coleman.
turnin 354
goto 1420 61.70 52.30

step
only Undead
note Accept Speak with Sevren from Coleman.
opens 7
after 354 362
accept 355
goto 1420 61.70 52.30

step
only Undead
note Speak with Magistrate Sevren.
turnin 355
goto 1420 61.30 50.80

step
only Undead
note Accept The Family Crypt from Sevren.
opens 7
after 355
accept 408
goto 1420 61.30 50.80

step
only Undead
note Clear the Agamand Family Crypt and take Captain Dargol's skull.
kill 408
goto 1420 52.20 26.40

step
only Undead
note Return Dargol's skull to Sevren.
turnin 408
goto 1420 61.30 50.80

step
only Undead
note Kill Vicious Night Web Spiders for 4 samples of venom.
held
collect 369
goto 1420 85.97 52.54

step
only Undead
note Bring the venom to Apothecary Johaan.
held
turnin 369
goto 1420 59.45 52.40

step
only Undead
note Give the drink to the captured mountaineer in the tavern cellar.
held
turnin 492
goto 1420 61.94 51.40

step
only Undead
note Kill Captain Vachon and 5 Scarlet Friars in the tower to the east.
held
kill 371
goto 1420 78.82 56.13

step
only Undead
note Tell Executor Zygand that Vachon is dead.
held
turnin 371
goto 1420 60.59 51.76

step
only Undead
note Kill Captain Melrache and the two bodyguards in the northeast.
held
kill 372
goto 1420 79.52 25.15

step
only Undead
note Tell Executor Zygand that Melrache is dead.
held
turnin 372
goto 1420 60.59 51.76

step
only Undead
note Take The Argent Emissary from Deathguard Terrence.
opens 10
accept 96895
goto 1420 61.50 53.50

step
only Undead
note Bring the hides to Shelene Rhobart.
turnin 97558
goto 1420 65.43 60.12

step
only Undead
note Meet Hadric Harlson near the entrance of Undercity.
turnin 96895
goto 1420 65.93 61.13

step
only Undead
note Take The Cult of the Damned from Hadric Harlson.
after 96895
opens 10
accept 96897
goto 1420 65.93 61.13

step
only Undead
note Take Remnants of War from Hadric Harlson.
after 96895
opens 10
accept 96898
goto 1420 65.93 61.13

step
only Undead
note Kill Dark Neophytes and Dark Enforcers, and take their crystal fragments.
kill 96897
collect 96898
goto 1420 67.60 64.00

step
only Undead
note Tell Hadric the cult is beaten.
turnin 96897
goto 1420 65.93 61.13

step
only Undead
note Hand the crystal fragments to Hadric.
turnin 96898
goto 1420 65.93 61.13

step
only Undead
note Take Bandarion Keep from Hadric Harlson.
after 96897 96898
opens 10
accept 96899
goto 1420 65.93 61.13

step
only Undead
note Meet Leonid Barthalomew at Bandarion Keep, in the far west.
turnin 96899
goto 1420 22.03 44.73

step
only Undead
note Take A Righteous Cause from Leonid.
after 96899
opens 10
accept 96896
goto 1420 22.03 44.73

step
only Undead
note Listen to Leonid and Danitha Morr, then speak with Leonid again.
turnin 96896
goto 1420 22.03 44.73

step
only Undead
note Take As Above, So Below from Hilda the Breaker.
after 96896
opens 10
accept 99152
goto 1420 21.96 47.25

step
only Undead
note Take The One That Got Away from Ephram Barbaro.
after 96896
opens 10
accept 99153
goto 1420 20.17 46.49

step
only Undead
note Pick up 8 Bottles of Whispering Elixir in Shadowvale.
collect 95314
goto 1420 8.90 64.80

step
only Undead
note Kill the undead of Shadowvale for 6 glowing bones.
collect 99152
goto 1420 10.30 65.80

step
only Undead
note Find the hidden crystal fragment beneath Shadowvale.
collect 99153
goto 1420 9.74 69.43

step
only Undead
note Bring the crystal to Ephram Barbaro.
turnin 99153
goto 1420 20.17 46.49

step
only Undead
note Bring the bones to Hilda the Breaker.
turnin 99152
goto 1420 21.96 47.25

step
only Undead
note Bring the elixir bottles to Carolai Anise.
turnin 95314
goto 1420 59.43 52.19

step
only Undead
note Bring the residue to Father Lankester in Undercity.
held
turnin 95328
goto 1458 49.37 15.88

step
only Undead
note Give Leonid's letter to Glix Xizzix in Undercity.
held
turnin 98545
goto 1458 70.03 47.31

step
only Undead
note Accept Delivery to Silverpine Forest from Apothecary Johaan.
opens 9
accept 445
goto 1420 59.40 52.40

step
only Undead
note Follow the road south of Undercity into Silverpine and find Apothecary Renferrel.
turnin 445
goto 1421 42.80 40.90

step
only Undead
note Tirisfal is done for now.
tip Silverpine Forest is the next Undead map. Follow the road south of Undercity.
confirm
]],
})
