-- Original Horde Silverpine guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1421 Silverpine Forest, 1458 Undercity, 1420 Tirisfal Glades, 1413 The Barrens.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "silverpine-horde",
	title = "Silverpine Forest (Horde)",
	minLevel = 10,
	maxLevel = 20,
	only = "Horde",
	next = "barrens-horde",
	text = [[
# Original Trailstone route for a Horde traveler entering Silverpine.
guide Silverpine Forest (Horde)
level 10 20
fits 11
only Horde
next barrens-horde

step
only Orc Troll
note Take the zeppelin from Orgrimmar to Undercity.
tip The tower stands outside the Orgrimmar gate. Ask the zeppelin master for the Undercity platform.
zeppelin 1420 60.70 58.90
goto 1411 50.80 13.60

step
only Orc Troll
note Learn the Undercity flight path from Michael Garrett.
tip Undercity lies under the ruins south of the zeppelin tower. Take a lift down to the Trade Quarter.
path
goto 1458 63.30 48.50

step
only Undead
note Hand Delivery to Silverpine Forest to Apothecary Renferrel if you still carry it.
turnin 445
goto 1421 42.80 40.90

step
only Horde
note Make the Sepulcher inn your home with Innkeeper Bates.
tip Set your hearth here. Most Silverpine loops return to this crypt.
confirm
goto 1421 43.20 41.30

step
only Horde
note Take the flight path from Karos Razok. Undercity is the reliable trainer hub.
tip Even levels are trainer levels. Silverpine has few class trainers.
path
goto 1421 45.60 42.60

step
only Horde
note Accept Lost Deathstalkers from High Executor Hadrec.
accept 428
unless 429
goto 1421 43.40 40.90

step
only Horde
note Accept Prove Your Worth from Dalar Dawnweaver.
accept 421
goto 1421 44.20 39.80

step
only Horde
note Accept A Recipe For Death from Apothecary Renferrel.
accept 447
goto 1421 42.80 40.90

step
only Horde
note Accept Border Crossings from Shadow Priest Allister if he offers it.
optional
accept 477
goto 1421 44.00 40.90

step
only Horde
note Kill Moonrage whitescalps northeast of the Sepulcher.
kill 421
goto 1421 55.70 19.90

step
only Horde
note Collect Skittering Blood from spiders in the Skittering Dark, and grizzled bear hearts around the forest.
collect 447
goto 1421 35.20 9.60 Skittering Blood, Grizzled Bear Heart
also 1421 37.68 16.62 Skittering Blood, Grizzled Bear Heart

step
only Horde
note Find the Dalaran Crate at the supply camp north of Pyrewood.
turnin 477
goto 1421 49.90 60.20

step
only Horde
note Take Maps and Runes from the Dalaran crate.
after 477
optional
accept 478
goto 1421 49.90 60.20

step
only Horde
note Return the rune-inscribed pendant to Allister.
turnin 478
goto 1421 44.00 40.90

step
only Horde
note Take Dalar's Analysis from Shadow Priest Allister.
after 478
accept 481
goto 1421 43.98 40.93

step
only Horde
note Carry the pendant to Dalar Dawnweaver.
turnin 481
goto 1421 44.20 39.80

step
only Horde
note Take Dalaran's Intentions from Dalar.
after 481
optional
accept 482
goto 1421 44.20 39.80

step
only Horde
note Relay Dalar's findings back to Allister.
turnin 482
goto 1421 44.00 40.90

step
only Horde
note Take Ambermill Investigations from Allister.
after 482
optional
accept 479
goto 1421 44.00 40.90

step
only Horde
note Take Watching the Roads from Allister.
after 482
optional
accept 95981
goto 1421 44.00 40.90

step
only Horde
note Find Deathstalker Erland at Malden's Orchard.
accept 435
goto 1421 56.20 9.20

step
only Horde
note Escort Erland through the wolves to Rane Yorick.
tip Stay close. The orchard wolves hit the escort, not just you.
quest 435
goto 1421 53.46 13.44

step
only Horde
note Tell Rane the missing Deathstalkers are found.
turnin 428
goto 1421 53.46 13.44

step
only Horde
note Report Escorting Erland to Rane Yorick.
turnin 435
goto 1421 53.46 13.44

step
only Horde
note Take The Deathstalkers' Report from Rane Yorick.
after 435
accept 449
goto 1421 53.46 13.44

step
only Horde
note Take Wild Hearts from Rane Yorick.
accept 429
keep 3164 3 quiet
goto 1421 53.46 13.44

step
only Horde
note Collect discolored worg hearts around the northern farms.
collect 429
goto 1421 56.80 16.40

step
only Horde
note Return Prove Your Worth to Dalar Dawnweaver.
turnin 421
goto 1421 44.20 39.80

step
only Horde
note Take Arugal's Folly from Dalar Dawnweaver.
after 421
accept 422
goto 1421 44.20 39.80

step
only Horde
note Deliver the Deathstalker report to Hadrec.
turnin 449
goto 1421 43.40 40.90

step
only Horde
note Take Speak with Renferrel from High Executor Hadrec.
after 449
accept 3221
goto 1421 43.40 40.90

step
only Horde
note Speak with Renferrel about the report.
turnin 3221
goto 1421 42.80 40.90

step
only Horde
note Return Wild Hearts to Apothecary Renferrel.
turnin 429
goto 1421 42.80 40.90

step
only Horde
note Take Quinn's Remedy from Apothecary Renferrel.
after 429
accept 430
goto 1421 42.80 40.90

step
only Horde
note Take Zinge's Delivery from Apothecary Renferrel.
after 3221
accept 1359
goto 1421 42.80 40.90

step
only Horde
note Accept The Dead Fields from Hadrec.
accept 437
goto 1421 43.40 40.90

step
only Horde
note Recover Arugal's spellbooks from the farm north of the bridge.
collect 422
goto 1421 52.80 28.60

step
only Horde
note Take Renferrel's remedy to Quinn Yorick.
turnin 430
goto 1421 53.40 12.60

step
only Horde
note Take Wild Eyes from Quinn Yorick.
after 430
accept 91920
goto 1421 53.40 12.60

step
only Horde
note Collect murloc eyes from the Vile Fin murlocs on the shore east of Quinn.
collect 91920
goto 1421 57.60 20.00

step
only Horde
note Scout the Dead Fields and deal with Nightlash if she appears.
collect 437
goto 1421 45.40 21.20

step
only Horde
note Report the Dead Fields to Hadrec.
turnin 437
goto 1421 43.40 40.90

step
only Horde
note Take The Decrepit Ferry from Hadrec.
after 437
accept 438
goto 1421 43.40 40.90

step
only Horde
note Return the first Arugal findings to Dalar.
turnin 422
goto 1421 44.20 39.80

step
only Horde
note Take Arugal's Folly's next step from Dalar Dawnweaver.
after 422
accept 423
goto 1421 44.20 39.80

step
only Horde
note Bring the murloc eyes to Apothecary Renferrel.
turnin 91920
goto 1421 42.80 40.90

step
only Horde
note Take the second potion for Quinn from Apothecary Renferrel.
after 91920
accept 91921
goto 1421 42.80 40.90

step
only Horde
note Take the second potion to Quinn Yorick.
turnin 91921
goto 1421 53.40 12.60

step
only Horde
note Ask Rane for the hunt on Ivar the Foul.
after 91921
optional
accept 425
goto 1421 53.46 13.44

step
only Horde
note Kill Ivar the Foul at the northern farm.
kill 425
goto 1421 51.50 13.90

step
only Horde
note Return Ivar's defeat to Rane Yorick.
turnin 425
goto 1421 53.46 13.44

step
only Horde
note Search the Decrepit Ferry east of the Sepulcher.
turnin 438
goto 1421 58.50 34.90

step
only Horde
note Take Rot Hide Clues from the corpse-laden boat.
after 438
accept 439
goto 1421 58.50 34.90

step
only Horde
note Loot shackles from the worgen east of the road for Dalar.
collect 423
goto 1421 57.83 44.67

step
only Horde
note Return Deliah's ring to Hadrec.
turnin 439
goto 1421 43.40 40.90

step
only Horde
note Take The Engraved Ring from Hadrec.
after 439
accept 440
goto 1421 43.40 40.90

step
only Horde
note Return the second Arugal report to Dalar.
turnin 423
goto 1421 44.20 39.80

step
only Horde
note Take Arugal's Folly's later step from Dalar Dawnweaver.
after 423
accept 424
goto 1421 44.20 39.80

step
only Horde
note Take Rot Hide Ichor from High Executor Hadrec.
after 439
accept 443
goto 1421 43.42 40.86

step
only Horde
note Collect Rot Hide ichor from Fenris Isle's gnolls.
collect 443
goto 1421 65.80 24.60

step
only Horde
note Kill Grimson the Pale in the Deep Elem Mine and take his head.
collect 424
goto 1421 58.58 44.86

step
only Horde
note Return Rot Hide Ichor to Apothecary Renferrel.
turnin 443
goto 1421 42.80 40.90

step
only Horde
note Bring Grimson's head to Dalar Dawnweaver.
turnin 424
goto 1421 44.20 39.80

step
only Horde
note Take the next Arugal's Folly from Dalar Dawnweaver.
after 424
optional
accept 99
goto 1421 44.20 39.80

step
only Horde
note Take Rot Hide Origins from Apothecary Renferrel.
after 443
accept 444
goto 1421 42.80 40.90

step
only Horde
note Carry Deliah's ring to Magistrate Sevren in Brill.
turnin 440
goto 1420 61.20 50.80

step
only Horde
note Take Raleigh and the Undercity from Magistrate Sevren.
after 440
accept 441
goto 1420 61.20 50.80

step
only Horde
note Carry the ring from Sevren to Raleigh Andrean in Undercity.
turnin 441
goto 1458 62.00 43.00

step
only Horde
note Take A Husband's Revenge from Raleigh Andrean.
after 441
accept 530
goto 1458 62.00 43.00

step
only Horde
note Take the recipe samples to Master Apothecary Faranell in Undercity.
turnin 447
goto 1458 48.80 69.30

step
only Horde
note Take A Recipe for Death from Master Apothecary Faranell.
after 447
accept 450
goto 1458 48.80 69.30

step
only Horde
note Take Zinge's Delivery to Apothecary Zinge in Undercity.
turnin 1359
goto 1458 50.10 68.00

step
only Horde
note Take Sample for Helbrim from Apothecary Zinge.
after 1359
accept 1358
goto 1458 50.10 68.00

step
only Horde
note Carry the ichor sample to Bethor Iceshard in Undercity.
turnin 444
goto 1458 84.20 17.40

step
only Horde
note Take Thule Ravenclaw from Bethor Iceshard.
after 444
accept 446
goto 1458 84.20 17.40

step
only Horde
note Return Bethor's scroll to Renferrel.
turnin 446
goto 1421 42.80 40.90

step
only Horde
note Take Report to Hadrec from Renferrel.
after 446
accept 448
goto 1421 42.80 40.90

step
only Horde
note Speak with Hadrec about Bethor's scroll.
turnin 448
goto 1421 43.40 40.90

step
only Horde
note Take Assault on Fenris Isle from Hadrec.
after 448
accept 442
goto 1421 43.40 40.90

step
only Horde
note Collect Dalaran pendants in Ambermill.
collect 479
goto 1421 60.80 63.70

step
only Horde
note Kill the Dalaran Watchers and Wizards on the road east of Ambermill.
kill 95981
goto 1421 64.20 58.20

step
only Horde
note Take Berard's Journal from the bookshelf in the inn of Pyrewood Village.
tip Berard and the villagers are elite. Go with a friend, or sneak in and take only the journal.
group
collect 450
goto 1421 42.98 73.18

step
only Horde
note Kill the villagers of Pyrewood for their shackles.
group
tip Every villager is elite. Bring friends.
collect 99
goto 1421 44.60 72.80

step
only Horde
note Find Valdred near the Greymane Wall and collect his hands.
collect 530
goto 1421 45.20 83.90

step
only Horde
note Hearth to the Sepulcher if the stone is bound there.
tip If the stone is cooling down or bound elsewhere, take the road north.
hearth 1421 43.20 41.30
goto 1421 43.20 41.30

step
only Horde
note Return Ambermill Investigations to Allister.
turnin 479
goto 1421 44.00 40.90

step
only Horde
note Tell Allister the road is clear.
turnin 95981
goto 1421 44.00 40.90

step
only Horde
note Bring the Pyrewood shackles to Dalar Dawnweaver.
turnin 99
goto 1421 44.20 39.80

step
only Horde
note Take Arugal's Folly from Dalar Dawnweaver.
after 99
accept 98298
goto 1421 44.20 39.80

step
only Horde
note Take Stop the Spread from Dalar Dawnweaver.
after 99
accept 98299
goto 1421 44.20 39.80

step
only Horde
note Take The Weaver from Allister if Ambermill is done.
optional
after 479 95981
accept 480
goto 1421 44.00 40.90

step
only Horde
note Bring Berard's Journal to Apothecary Renferrel at the Sepulcher.
turnin 450
goto 1421 42.80 40.86

step
only Horde
note Apothecary Renferrel has one more delivery for the recipe.
after 450
optional
accept 451
goto 1421 42.80 40.86

step
only Horde
note Defeat Archmage Ataeric. This is a later fight.
collect 480
goto 1421 63.40 64.30

step
only Horde
note Kill Moonrage Bloodhowlers for 6 worgen bits.
collect 98298
goto 1421 50.80 77.00

step
only Horde
note Kill 5 Sickly and 5 Haggard Refugees by the Greymane Wall.
kill 98299
goto 1421 44.40 84.50

step
only Horde
note Return Ataeric's staff to Allister.
turnin 480
goto 1421 44.00 40.90

step
only Horde
note Report to Dalar Dawnweaver.
turnin 98298
turnin 98299
goto 1421 44.20 39.80

step
only Horde
note Assault Fenris Isle and take Thule Ravenclaw's head. Bring a group.
tip Thule is elite. Shadowfang Keep is nearby if you want a dungeon.
group
collect 442
goto 1421 65.70 24.60

step
only Horde
note Return Thule's head to Hadrec.
turnin 442
goto 1421 43.40 40.90

step
only Horde
note Collect lake skulker moss, lake creeper moss, and a hardened tumor around Lake Lordamere.
collect 451
goto 1421 70.50 35.10 Lake Skulker Moss, Hardened Tumor
also 1421 76.70 23.41 Lake Creeper Moss, Hardened Tumor

step
only Horde
note Use the Talking Head in your bags to start Resting in Pieces.
opens 12
drop 3317
accept 460

step
only Horde
note Bury the Talking Head at the Shallow Grave near Fenris.
turnin 460
goto 1421 67.80 24.90

step
only Horde
note Take The Hidden Niche from the grave.
after 460
optional
opens 12
accept 461
goto 1421 67.80 24.90

step
only Horde
note Carry Alaric's remains to the Dusty Shelf in Fenris Keep.
turnin 461
goto 1421 65.30 24.80

step
only Horde
note Take Wand to Bethor from the Dusty Shelf.
after 461
optional
opens 12
accept 491
goto 1421 65.30 24.80

step
only Horde
note Return the last recipe collection to Faranell in Undercity.
turnin 451
goto 1458 48.80 69.30

step
only Horde
note Return Valdred's hands to Raleigh Andrean.
turnin 530
goto 1458 62.00 43.00

step
only Horde
note Carry the wand to Bethor Iceshard in Undercity.
turnin 491
goto 1458 84.20 17.40

step
only Undead Orc Troll
note Take the Undercity zeppelin to Orgrimmar.
tip Climb the tower between Brill and Undercity. The Orgrimmar zeppelin leaves from the west platform.
zeppelin 1413 52.00 29.90
goto 1420 60.60 58.90

step
only Horde
note Carry Helbrim's sample toward the Barrens when you are ready to leave.
tip Sample for Helbrim is the Kalimdor handoff. Take the zeppelin from Undercity.
turnin 1358
goto 1413 51.40 30.20

step
only Horde
note Silverpine is done for now.
tip The Barrens are next. Take the zeppelin from the tower outside Undercity to Orgrimmar, then the road west past Far Watch Post to the Crossroads.
confirm
]],
})
