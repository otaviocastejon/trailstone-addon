-- Original Horde Hillsbrad guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1424 Hillsbrad Foothills, 1421 Silverpine Forest, 1416 Alterac Mountains, 1417 Arathi Highlands, 1458 Undercity, 1420 Tirisfal Glades, 1434 Stranglethorn.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "hillsbrad-horde",
	title = "Hillsbrad (Horde)",
	minLevel = 25,
	maxLevel = 35,
	only = "Horde",
	next = "desolace-horde",
	text = [[
# Original Trailstone route for Horde arriving in Tarren Mill.
guide Hillsbrad (Horde)
level 25 35
only Horde
next desolace-horde

step
only Horde
note If you are still on Kalimdor, fly to Orgrimmar and take the zeppelin to Undercity.
zeppelin 1424 62.60 20.80
goto 1411 51.00 13.90

step
only Horde
note Take Journey to Hillsbrad Foothills from Apothecary Renferrel at the Sepulcher.
tip Stay on the road. Ambermill mages and a mountain lion are the usual interruptions.
accept 493
goto 1421 42.80 40.80

step
only Horde
note Take Time To Strike from Deathstalker Lesh on the west road into Hillsbrad.
accept 494
goto 1424 20.80 47.40

step
only Horde
note Make the Tarren Mill inn your home and learn the flight path. Ott repairs south of the mill.
goto 1424 62.30 20.40

step
only Horde
note Deliver Lesh's message to High Executor Darthalia.
turnin 494
goto 1424 62.30 20.40

step
only Horde
note Take Battle of Hillsbrad from Darthalia.
accept 527
goto 1424 62.30 20.40

step
only Horde
note Take WANTED: Syndicate Personnel from the wanted poster by the chapel.
accept 549
goto 1424 62.60 20.80

step
only Horde
note Take Dangerous! from the poster in Tarren Mill.
accept 567
goto 1424 62.50 19.70

step
only Horde
note Take The Rescue from Krusk.
accept 498
goto 1424 63.20 20.70

step
only Horde
note Return Journey to Hillsbrad Foothills to Apothecary Lydon.
turnin 493
goto 1424 61.40 19.10

step
only Horde
note Take Elixir of Suffering from Apothecary Lydon.
accept 496
goto 1424 61.40 19.10

step
only Horde
note Take Elixir of Pain from Apothecary Lydon.
accept 501
goto 1424 61.40 19.10

step
only Horde
note Take Blood of Innocents from Apothecary Lydon.
optional
after 1065
accept 1066
goto 1424 61.40 19.10

step
only Horde
note Take Elixir of Agony from Apothecary Lydon.
accept 509
goto 1424 61.40 19.10

step
only Horde
note Kill gray bears and moss creepers in the fields south of Tarren Mill for tongues and ichor.
tip The ichor is the slow drop. Elder bears north of Durnholde and creepers by the south bridge are the usual spots.
collect 496
goto 1424 55.00 35.00 Creeper Ichor, Gray Bear Tongue
also 1424 63.30 36.30 Creeper Ichor, Gray Bear Tongue
also 1424 53.32 42.47 Gray Bear Tongue

step
only Horde
note Kill starving mountain lions between Tarren Mill and the fields and loot their blood.
collect 501
goto 1424 53.30 30.00

step
only Horde
note Kill Hillsbrad farmhands and farmers in the northern farms, with Farmer Ray and Farmer Getz among them.
kill 527
goto 1424 32.00 36.00

step
only Horde
note Report the farms to Darthalia.
turnin 527
goto 1424 62.30 20.40

step
only Horde
note Take the hunt for Hillsbrad Peasants from High Executor Darthalia.
after 527
accept 528
goto 1424 62.30 20.40

step
only Horde
note Return the samples to Lydon.
turnin 496
goto 1424 61.40 19.10

step
only Horde
note Take the next part of Elixir of Suffering from Apothecary Lydon.
after 496
accept 499
goto 1424 61.40 19.10

step
only Horde
note Give Umpi the Elixir of Suffering.
turnin 499
goto 1424 61.40 19.10

step
only Horde
note Return the lion blood to Lydon.
turnin 501
goto 1424 61.40 19.10

step
only Horde
note Take Elixir of Pain's farm delivery from Lydon.
after 501
accept 502
goto 1424 61.40 19.10

step
only Horde
note Take Souvenirs of Death from Deathguard Samsa.
after 527
accept 546
goto 1424 62.00 19.80

step
only Horde
note Give the elixir to Stanley, the dog behind Farmer Ray's house.
tip He turns hostile after he drinks.
turnin 502
goto 1424 32.60 35.40

step
only Horde
note Kill Hillsbrad Peasants in the southern fields and orchards.
kill 528
goto 1424 33.00 42.00

step
only Horde
note Report the peasants to Darthalia.
turnin 528
goto 1424 62.30 20.40

step
only Horde
note Take Scout Support from Darthalia.
after 528
accept 98094
goto 1424 62.30 20.40

step
only Horde
note Take the blacksmith assignment from Darthalia.
after 528
accept 529
goto 1424 62.30 20.40

step
only Horde
note Report to Deathstalker Masoj on the rise north of Nethander Stead.
turnin 98094
goto 1424 64.10 53.90

step
only Horde
note Take the vantage work from Deathstalker Masoj.
after 98094
accept 98095
goto 1424 64.10 53.90

step
only Horde
note Pick Mudsnout Blossoms in the gnoll field at Nethander Stead, south of Tarren Mill across the river.
collect 509
goto 1424 64.00 61.00

step
only Horde
note Kill Syndicate rogues and watchmen in Durnholde Keep.
tip Rogues are rarer. The ruined tower on the road south of the keep is a cleaner pull.
kill 549
goto 1424 67.00 46.00 Syndicate Rogue, Syndicate Watchman
also 1424 77.76 44.18 Syndicate Rogue, Syndicate Watchman

step
only Horde
note Kill the shadow mages in Durnholde and loot vials of innocent blood.
collect 1066
goto 1424 74.90 44.20

step
only Horde
note Free Drull and Tog'thar inside Durnholde. Jailor Eston drops the dull key. Jailor Marlgen drops the gold key.
tip Drull is in the first building on the left. Tog'thar is higher in the keep.
quest 498
goto 1424 77.00 46.00

step
only Horde
note Uncork a vial on the plateau overlooking Durnholde, one in the hills behind Dun Garok, and one on the ridge above the yeti cave.
tip Come up to the ridge from the west side of the hill. The lions up there are much higher level than the quest.
quest 98095
goto 1424 71.60 30.00
also 1424 74.20 73.50
also 1424 42.63 30.78
each

step
only Horde
note Kill Blacksmith Verringtan and his apprentices at the Hillsbrad forge, then take the iron shipment from their stockpile.
kill 529
goto 1424 32.00 45.40

step
only Horde
note Return the iron to Darthalia.
turnin 529
goto 1424 62.30 20.40

step
only Horde
note Take the town hall fight from Darthalia.
after 529
accept 532
goto 1424 62.30 20.40

step
only Horde
note Turn the syndicate work in to Darthalia.
turnin 549
goto 1424 62.30 20.40

step
only Horde
note Report the rescue to Krusk.
turnin 498
goto 1424 63.20 20.70

step
only Horde
note Return the innocent blood to Lydon.
turnin 1066
goto 1424 61.40 19.10

step
only Horde
note Return the blossoms to Lydon.
turnin 509
goto 1424 61.40 19.10

step
only Horde
note Take the next part of Elixir of Agony from Apothecary Lydon and carry it to Undercity.
after 509
accept 513
goto 1424 61.40 19.10

step
only Horde
note Fly from Tarren Mill to Undercity.
fly 1458 63.60 48.60
goto 1424 60.20 18.60

step
only Horde
note Deliver the composite to Master Apothecary Faranell.
turnin 513
goto 1458 48.40 69.40

step
only Horde
note Take the next part of Elixir of Agony from Master Apothecary Faranell.
after 513
accept 515
keep 3388 1
goto 1458 48.40 69.40

step
only Horde
note Fly back to Tarren Mill. Buy a Lesser Troll's Blood Potion if you cannot make one.
fly 1424 60.20 18.60
goto 1458 63.60 48.60

step
only Horde
note Kill Magistrate Burnside and the councilmen in Hillsbrad town hall, destroy the proclamation, and take the registry.
tip Clerk Horrace Whitesteed is inside if Dangerous! is already in your log.
kill 532
goto 1424 30.00 42.80

step
only Horde
note Report the town hall to Darthalia.
turnin 532
goto 1424 62.30 20.40

step
only Horde
note Take the mine assignment from Darthalia.
after 532
accept 539
goto 1424 62.30 20.40

step
only Horde
note Kill Farmer Kalaba in the south field, Citizen Wilkes in the town, the clerk in the town hall, and Miner Hackett in Azureload.
kill 567
goto 1424 35.80 46.20 Farmer Kalaba
also 1424 29.51 42.41 Clerk Horrace Whitesteed, Citizen Wilkes
also 1424 31.80 52.70 Miner Hackett
each

step
only Horde
note Kill Foreman Bonds and the miners in Azureload Mine, south of Hillsbrad.
kill 539
via 1424 26.51 58.61 Azureload Mine
goto 1424 30.40 56.40

step
only Horde
note Loot skulls from the humans you kill around Hillsbrad.
collect 546
goto 1424 33.00 42.00
also 1424 29.60 55.30

step
only Horde
note Kill Daggerspine naga on the eastern strand for scales and Torn Fin murlocs on the western strand for eyes.
collect 515
goto 1424 41.02 69.49 Torn Fin Eye
also 1424 57.20 70.70 Daggerspine Scale

step
only Horde
note Return the vantage work to Masoj.
turnin 98095
goto 1424 64.10 53.90

step
only Horde
note Report the mine to Darthalia.
turnin 539
goto 1424 62.30 20.40

step
only Horde
note Take the attack on Dun Garok from High Executor Darthalia.
after 539
accept 541
goto 1424 62.30 20.40

step
only Horde
note Report the bounties to Darthalia.
turnin 567
goto 1424 62.30 20.40

step
only Horde
note Return the skulls to Deathguard Samsa.
turnin 546
goto 1424 62.00 19.80

step
only Horde
note Return the mixture, potion, scales, and eyes to Lydon.
turnin 515
goto 1424 61.40 19.10

step
only Horde
note Take the Dun Garok keg job from Lydon.
after 515
accept 517
goto 1424 61.40 19.10

step
only Horde
note Take Humbert's Sword from Deathguard Humbert by the mill graveyard.
opens 26
accept 547
goto 1424 62.60 20.20

step
only Horde
note Kill the dwarves of Dun Garok, in southeast Hillsbrad, and Captain Ironhill inside.
tip The dwarves are elite, so bring a group. Humbert's sword is a rare drop from them, and the keg sits in the barracks.
group
kill 541
goto 1424 71.50 79.80

step
only Horde
note Keep killing Dun Garok dwarves until Humbert's sword drops.
collect 547
goto 1424 70.60 72.40

step
only Horde
note Recover the Keg of Shindigger Stout from the barracks.
collect 517
goto 1424 71.50 79.80

step
only Horde
note Report Dun Garok to Darthalia.
turnin 541
goto 1424 62.30 20.40

step
only Horde
note Take the sealed commendation from Darthalia.
after 541
accept 550
goto 1424 62.30 20.40

step
only Horde
note Return the keg to Lydon.
turnin 517
goto 1424 61.40 19.10

step
only Horde
note Take the tainted keg placement from Lydon.
after 517
accept 524
goto 1424 61.40 19.10

step
only Horde
note Set the tainted keg on the Dusty Rug.
turnin 524
goto 1424 62.80 18.80

step
only Horde
note Return Humbert's sword.
turnin 547
goto 1424 62.60 20.20

step
only Horde
note Take Helcular's Revenge from Novice Thaivand.
opens 29
accept 552
goto 1424 63.80 19.60

step
only Horde
note Take the Syndicate missive hunt from Krusk.
opens 29
after 498
accept 533
goto 1424 63.20 20.70

step
only Horde
note Take Prison Break In from Magus Wordeen Voidglare.
opens 30
accept 544
goto 1424 61.60 20.80

step
only Horde
note Take Key to the City from Magus Wordeen Voidglare.
opens 30
accept 93680
goto 1424 61.60 20.80

step
only Horde
note Take Stone Tokens from Keeper Bel'varil.
opens 30
accept 556
goto 1424 61.40 20.80

step
only Horde
note Kill yetis in the cave west of Tarren Mill until Helcular's rod drops.
collect 552
goto 1424 46.00 32.00

step
only Horde
note Kill Dermot, Ricter, Alina, and Kegan Darkmar in the internment camp west of Tarren Mill and loot the bloodstone pieces.
collect 544
goto 1416 20.00 84.00

step
only Horde
note Open the Warden's Footlocker in the internment camp and take the Grimy Key.
collect 93680
goto 1416 16.30 89.30

step
only Horde
note Kill Dalaran shield guards and theurgists and loot their worn stone tokens.
collect 556
goto 1416 18.00 78.00

step
only Horde
note Kill Syndicate footpads and thieves in the camp north of Tarren Mill until the missive drops.
collect 533
goto 1416 58.30 68.00

step
only Horde
note Return the missive to Krusk.
turnin 533
goto 1424 63.20 20.70

step
only Horde
note Take Gol'dir from Krusk.
opens 29
after 533
accept 503
goto 1424 63.20 20.70

step
only Horde
note Return the rod to Novice Thaivand.
turnin 552
goto 1424 63.80 19.60

step
only Horde
note Take the next part of Helcular's Revenge from Novice Thaivand.
opens 29
after 552
accept 553
goto 1424 63.80 19.60

step
only Horde
note Return the camp pieces to Wordeen.
turnin 544
goto 1424 61.60 20.80

step
only Horde
note Return the Grimy Key to Wordeen.
turnin 93680
goto 1424 61.60 20.80

step
only Horde
note Take Dalaran Patrols from Magus Wordeen Voidglare.
after 544 93680
opens 30
accept 545
goto 1424 61.60 20.80

step
only Horde
note Return the tokens to Bel'varil.
turnin 556
goto 1424 61.40 20.80

step
only Horde
note Take Bracers of Binding from Bel'varil.
opens 30
after 556
accept 557
goto 1424 61.40 20.80

step
only Horde
note Take the rusted key from Jailor Borhuin in Strahnbrad and free Gol'dir in the basement of the inn.
tip Jailor Borhuin drops the rusted key.
quest 503
goto 1416 60.00 43.80

step
only Horde
note Speak with Gol'dir once he is free.
turnin 503
goto 1416 60.00 43.80

step
only Horde
note Take Blackmoore's Legacy from Gol'dir.
opens 29
after 503
accept 506
goto 1416 60.00 43.80

step
only Horde
note Carry Gol'dir's account back to Krusk.
turnin 506
goto 1424 63.20 20.70

step
only Horde
note Take Lord Aliden Perenolde from Krusk.
opens 29
after 506
accept 507
goto 1424 63.20 20.70

step
only Horde
note Kill Lord Aliden Perenolde in the manor on Lordamere, then speak with Elysa.
kill 507
goto 1416 39.20 14.40

step
only Horde
note Take Elysa's necklace.
turnin 507
goto 1416 39.20 14.40

step
only Horde
note Take Taretha's Gift from Elysa.
opens 29
after 507
accept 508
goto 1416 39.20 14.40

step
only Horde
note Kill Dalaran summoners and elemental slaves in the ruined outskirts.
kill 545
goto 1416 25.17 62.64 Elemental Slave, Dalaran Summoner
also 1416 22.35 56.06 Elemental Slave, Dalaran Summoner

step
only Horde
note Kill elemental slaves around Dalaran and loot their bracers.
collect 557
goto 1416 22.35 56.06

step
only Horde
note Charge the rod at the Flames of Azel and Veraz in the foothill caverns, then at the Flame of Uzel in the cave farther north.
quest 553
goto 1424 44.00 28.00

step
only Horde
note Drive the rod into Helcular's grave in Southshore.
tip Skirt the river to avoid the town guards. The grave is the first one in the cemetery.
turnin 553
goto 1424 52.00 53.00

step
only Horde
note Deliver Taretha's Gift to Krusk.
turnin 508
goto 1424 63.20 20.70

step
only Horde
note Return the Dalaran patrol to Wordeen.
turnin 545
goto 1424 61.60 20.80

step
only Horde
note Return the bracers to Bel'varil.
turnin 557
goto 1424 61.40 20.80

step
only Horde
note Take The Hammer May Fall from Tallow.
opens 30
accept 676
unless 677
goto 1424 61.80 19.70

step
only Horde
note Take The Crown of Will from Sharlindra in Undercity.
optional
opens 34
accept 495
unless 518
goto 1458 57.40 93.60

step
only Horde
note Report to Melisara in Tarren Mill.
turnin 495
goto 1424 62.60 20.60

step
only Horde
note Take the hunt for Crushridge Maulers from Melisara.
optional
group
opens 34
accept 518
goto 1424 62.60 20.60

step
only Horde
note Kill Crushridge Maulers in the Ruins of Alterac.
kill 518
goto 1416 38.00 46.00

step
only Horde
note Return the mauler count to Melisara.
turnin 518
goto 1424 62.60 20.60

step
only Horde
note Take the hunt for Targ, Muckrake, and Glommus from Melisara.
after 518
optional
group
opens 34
accept 519
goto 1424 62.60 20.60

step
only Horde
note Take WANTED: Baron Vardus from the wanted poster in Tarren Mill.
after 549
optional
opens 35
accept 566
goto 1424 62.60 20.80

step
only Horde
note Kill Targ, Muckrake, and Glommus in the Crushridge camps and loot their heads.
collect 519
goto 1416 40.00 40.00 Glommus's Head
also 1416 39.57 52.89 Targ's Head
also 1416 38.65 46.75 Muckrake's Head, Glommus's Head
each

step
only Horde
note Kill Baron Vardus in the tent camps north of Strahnbrad. If he is not there, search the inn basement.
collect 566
goto 1416 56.28 26.70
also 1416 53.67 20.40
also 1416 47.83 17.11

step
only Horde
note Return Vardus's head to Darthalia.
turnin 566
goto 1424 62.30 20.40

step
only Horde
note Return the heads to Melisara.
turnin 519
goto 1424 62.60 20.60

step
only Horde
note Take the hunt for Mug'thol from Melisara.
after 519
optional
group
opens 34
accept 520
goto 1424 62.60 20.60

step
only Horde
note Kill Mug'thol in the Alterac keep with your group, then loot his head and the Crown of Will.
group
collect 520
goto 1416 39.00 53.00

step
only Horde
note Return the crown to Melisara.
turnin 520
goto 1424 62.60 20.60

step
only Horde
note Take the next part of The Crown of Will from Melisara.
after 520
optional
opens 34
accept 521
goto 1424 62.60 20.60

step
only Horde
note Fly to Undercity.
fly 1458 63.60 48.60
goto 1424 60.20 18.60

step
only Horde
note Hand the Crown of Will to Sharlindra.
turnin 521
goto 1458 56.20 92.60

step
only Horde
note Deliver Darthalia's commendation to Varimathras.
turnin 550
goto 1458 56.20 92.60

step
only Horde
note Take the Undercity zeppelin to Orgrimmar.
tip The tower stands between Brill and Undercity. Orgrimmar and Stranglethorn leave from different platforms, so ask the goblin first.
zeppelin 1411 50.80 13.50
goto 1420 60.70 58.90

step
only Horde
note Hillsbrad is done. Desolace is the next Horde map.
tip Fly to Sun Rock Retreat and ride south through the Charred Vale. The Hammer May Fall can be finished on the way into Arathi later.
confirm
]],
})
