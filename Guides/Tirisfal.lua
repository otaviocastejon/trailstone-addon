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
note Accept At War With The Scarlet Crusade from Executor Zygand.
accept 427
goto 1420 60.60 51.80

step
only Undead
note Accept A Putrid Task from Deathguard Dillinger.
accept 404
goto 1420 58.20 51.40

step
only Undead
note Accept Graverobbers from Magistrate Sevren.
accept 358
goto 1420 61.30 50.80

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
note Collect Tirisfal Pumpkins at Solliden Farmstead.
collect 365
goto 1420 37.80 51.60

step
only Undead
note Return to Calvin Montague on the Deathknell road and take his duel.
after 8
accept 590
goto 1420 38.20 56.80

step
only Undead
note Defeat Calvin Montague. Let him surrender and do not kill him.
tip Attacking him flags you for PvP. Stop when he yields.
kill 590
confirm
goto 1420 38.20 56.80

step
only Undead
note Collect Calvin's payment after the duel.
turnin 590
goto 1420 38.20 56.80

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
note Accept Sticks and Bones from Deathguard Bartholomew.
accept 86784
goto 1420 58.47 51.39

step
only Undead
note Collect Doom Weed around the mass graves north of the graveyard.
collect 5482
goto 1420 56.20 45.80

step
only Undead
note Gather Dry Branches around Brill for Bartholomew.
collect 86784
goto 1420 58.80 50.40

step
only Undead
note Return Doom Weed to Holland.
turnin 5482
goto 1420 57.40 48.80

step
only Undead
note Deliver the branches to Eleanor Shackleton.
turnin 86784
goto 1420 57.20 55.40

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
note Deliver the laced pumpkin in the Gallows End cellar.
turnin 407
goto 1420 61.00 50.80

step
only Undead
note Kill Scarlet Warriors at the tower west of Solliden.
kill 427
goto 1420 34.14 51.40

step
only Undead
note Collect Putrid Claws from the undead west of Brill.
collect 404
goto 1420 52.40 54.60

step
only Undead
note Clear Rot Hide gnolls and collect Embalming Ichor at the mass graves.
kill 358
goto 1420 54.80 42.60 Rot Hide Graverobber, Embalming Ichor
also 1420 59.35 33.69 Rot Hide Mongrel, Embalming Ichor

step
only Undead
note Return the first Scarlet patrol to Zygand.
turnin 427
goto 1420 60.60 51.80

step
only Undead
note Accept Proof of Demise from Deathguard Burgess.
tip Burgess only offers this after the first Scarlet patrol is turned in.
after 427
accept 374
goto 1420 60.90 52.00

step
only Undead
note Collect Scarlet Insignia Rings from Crusaders around Tirisfal.
collect 374
goto 1420 51.40 67.40

step
only Undead
note Accept the next Scarlet patrol from Zygand.
after 427
accept 370
goto 1420 60.60 51.80

step
only Undead
note Kill Captain Perrine and his escort at the ruined tower southwest of Brill.
kill 370
goto 1420 51.80 67.60

step
only Undead
note Return to Zygand.
turnin 370
goto 1420 60.60 51.80

step
only Undead
note Accept the Balnir tower patrol.
after 370
accept 371
goto 1420 60.60 51.80

step
only Undead
note Kill Captain Vachon and the friars at the southeastern tower.
kill 371
goto 1420 78.80 56.20

step
only Undead
note Return to Zygand.
turnin 371
goto 1420 60.60 51.80

step
only Undead
note Accept the northern tower patrol.
after 371
accept 372
goto 1420 60.60 51.80

step
only Undead
note Kill Captain Melrache and his bodyguards past Faol's Rest.
kill 372
goto 1420 79.20 25.40

step
only Undead
note Return the last patrol to Zygand.
turnin 372
goto 1420 60.60 51.80

step
only Undead
note Turn Proof of Demise in to Deathguard Burgess.
turnin 374
goto 1420 60.90 52.00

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
note Take Sevren's orders to Bethor Iceshard in Undercity.
turnin 405
goto 1458 84.00 17.50

step
only Undead
note Accept The Lich's Identity from Bethor.
after 405
accept 357
goto 1458 84.00 17.50

step
only Undead
note Recover the stolen spellbook from the island camp on Brightwater Lake.
collect 357
goto 1420 68.20 41.90

step
only Undead
note Return the spellbook to Bethor.
turnin 357
goto 1458 84.00 17.50

step
only Undead
note Accept Return the Book from Bethor.
after 357
accept 366
goto 1458 84.00 17.50

step
only Undead
note Deliver Gunther's Spellbook to Gunther Arcanus on the island.
turnin 366
goto 1420 68.20 41.90

step
only Undead
note Accept A New Plague from Apothecary Johaan.
opens 6
accept 367
goto 1420 59.40 52.40

step
only Undead
note Collect Darkhound Blood west of Brill.
collect 367
goto 1420 54.20 56.80

step
only Undead
note Return the blood to Johaan.
turnin 367
goto 1420 59.40 52.40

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
note Return the scales to Johaan.
turnin 368
goto 1420 59.40 52.40

step
only Undead
note Accept the venom sample.
opens 6
after 368
accept 369
goto 1420 59.40 52.40

step
only Undead
note Collect Vicious Night Web Spider Venom in eastern Tirisfal.
collect 369
goto 1420 82.40 54.60

step
only Undead
note Return the venom to Johaan.
turnin 369
goto 1420 59.40 52.40

step
only Undead
note Take Johaan's Special Drink to the captured mountaineer in the tavern cellar.
opens 6
after 369
accept 492
goto 1420 59.40 52.40

step
only Undead
note Deliver the drink in the Gallows End cellar.
turnin 492
goto 1420 61.20 50.90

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
goto 1420 58.40 48.20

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
