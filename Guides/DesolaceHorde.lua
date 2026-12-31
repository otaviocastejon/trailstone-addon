-- Original Horde Desolace guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1443 Desolace, 1413 The Barrens, 1454 Orgrimmar, 1435 Swamp of Sorrows, 1442 Stonetalon, 1445 Dustwallow.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "desolace-horde",
	title = "Desolace (Horde)",
	minLevel = 30,
	maxLevel = 40,
	only = "Horde",
	next = "stranglethorn-horde",
	text = [[
# Original Trailstone route for Horde entering Desolace.
guide Desolace (Horde)
level 30 40
only Horde
next stranglethorn-horde

step
only Horde
note Ride into Desolace with the Family Tree report. Nataka waits at Ghost Walker Post.
tip Ride through Stonetalon's Charred Vale, or fly to Sun Rock and head south.
goto 1443 55.50 55.90

step
only Horde
note Take Regthar Deathgate from Nazgrel when you pass through Orgrimmar.
accept 1361
unless 1362
goto 1454 32.30 35.75

step
only Horde
note Deliver the referral to Regthar Deathgate.
turnin 1361
goto 1413 45.30 28.40

step
only Horde
note Take The Kolkar of Desolace from Regthar Deathgate.
accept 1362
unless 1365
goto 1413 45.30 28.40

step
only Horde
note Take Alliance Relations from Craven Drok in Orgrimmar's Cleft of Shadow.
accept 1431
goto 1454 51.30 45.90

step
only Horde
note Speak with Keldran near Orgrimmar's western exit before you ride south.
turnin 1431
goto 1454 22.60 52.60

step
only Horde
note Take Alliance Relations from Keldran.
after 1431
accept 1432
goto 1454 22.60 52.60

step
only Horde
note Ride into Desolace and find Ghost Walker Post north of the kodo graveyard.
goto 1443 56.20 59.40

step
only Horde
note Deliver Longhorn's report to Nataka Longhorn.
turnin 5361
goto 1443 55.50 55.90

step
only Horde
note Take Catch of the Day from Nataka Longhorn.
optional
opens 32
accept 5386
goto 1443 55.50 55.90

step
only Horde
note Report the Kolkar to Felgur Twocuts at Ghost Walker Post.
turnin 1362
goto 1443 56.20 59.40

step
only Horde
note Take Khan Dez'hepah from Felgur Twocuts.
accept 1365
goto 1443 56.20 59.40

step
only Horde
note Take Gelkis Alliance from Gurda Wildmane to stand with the Gelkis centaurs.
tip Magram Alliance stands with Warug instead. Pick one clan.
accept 1368
goto 1443 56.30 59.50

step
only Horde
note Report to Takata Steelblade at Ghost Walker Post.
turnin 1432
goto 1443 52.60 54.30

step
only Horde
note Take Alliance Relations's Burning Blade word from Takata Steelblade.
after 1432
accept 1433
goto 1443 52.60 54.30

step
only Horde
note Take Befouled by Satyr from Takata Steelblade.
after 1432
accept 1434
goto 1443 52.60 54.30

step
only Horde
note Speak with Maurin Bonesplitter about the Burning Blade.
turnin 1433
goto 1443 52.20 53.50

step
only Horde
note Take The Burning of Spirits from Maurin Bonesplitter.
after 1433
accept 1435
goto 1443 52.20 53.50

step
only Horde
note Take Bone Collector from Bibbly F'utzbuckle at Kormek's Hut.
opens 33
accept 5501
goto 1443 62.30 39.00

step
only Horde
note Take Kodo Roundup from Smeed Scrabblescrew near the graveyard.
accept 5561
goto 1443 60.90 61.90

step
only Horde
note Kill Khan Dez'hepah in the Kolkar village northeast of Ghost Walker Post and loot his head.
collect 1365
goto 1443 73.30 47.10

step
only Horde
note Return the khan's head to Felgur Twocuts.
turnin 1365
goto 1443 56.20 59.40

step
only Horde
note Take Centaur Bounty from Felgur Twocuts.
after 1365
accept 1366
goto 1443 56.20 59.40

step
only Horde
note Kill Hatefury rogues, felsworn, betrayers, and hellcallers in Sargeron, the northeast ruins.
kill 1434
goto 1443 74.20 14.80 Hatefury Rogue, Hatefury Felsworn, Hatefury Betrayer, Hatefury Hellcaller
also 1443 75.29 23.66 Hatefury Rogue, Hatefury Felsworn, Hatefury Betrayer, Hatefury Hellcaller

step
only Horde
note Return Befouled by Satyr to Takata Steelblade.
turnin 1434
goto 1443 52.60 54.30

step
only Horde
note Use the Flayed Demon Skin in your bags to start The Corrupter.
drop 20310
accept 1480

step
only Horde
note Show the Flayed Demon Skin to Maurin Bonesplitter.
turnin 1480
goto 1443 52.20 53.50

step
only Horde
note Take the next part of The Corrupter from Maurin Bonesplitter.
after 1480
optional
accept 1481
goto 1443 52.20 53.50

step
only Horde
note Use Maurin's Burning Gem on Burning Blade enemies in Thunder Axe Fortress when they are near death.
collect 1435
goto 1443 55.00 26.20

step
only Horde
note Kill Hatefury Shadowstalkers in Sargeron until the scalp drops.
collect 1481
goto 1443 74.20 14.80
also 1443 76.49 23.87

step
only Horde
note Return the scalp to Maurin Bonesplitter.
turnin 1481
goto 1443 52.20 53.50

step
only Horde
note Take The Corrupter's coast oracle from Maurin.
after 1481
optional
accept 1482
goto 1443 52.20 53.50

step
only Horde
note Kill Slitherblade oracles along the northwest coast until the crystal drops.
collect 1482
goto 1443 31.80 20.40
also 1443 27.69 7.92
also 1443 33.89 10.15

step
only Horde
note Return the crystal to Maurin Bonesplitter.
turnin 1482
goto 1443 52.20 53.50

step
only Horde
note Take The Corrupter's report for Takata from Maurin.
after 1482
optional
accept 1484
goto 1443 52.20 53.50

step
only Horde
note Speak with Takata Steelblade about the demon the crystal revealed.
turnin 1484
goto 1443 52.60 54.30

step
only Horde
note Take the last part of The Corrupter from Takata Steelblade.
after 1484
accept 1488
goto 1443 52.60 54.30

step
only Horde
note Kill Lord Azrethoc and Jugkar Grim'rod in Mannoroc Coven. Bring a group.
group
kill 1488
goto 1443 57.90 78.20

step
only Horde
note Return the infused gems to Maurin Bonesplitter.
turnin 1435
goto 1443 52.20 53.50

step
only Horde
note Take the next part of Alliance Relations from Takata Steelblade.
after 1434 1435
accept 1436
goto 1443 52.60 54.30

step
only Horde
note Report Lord Azrethoc's death to Takata.
turnin 1488
goto 1443 52.60 54.30

step
only Horde
note Pick up kodo bones in the graveyard south of Kormek's Hut.
collect 5501
goto 1443 52.20 58.60

step
only Horde
note Use Smeed's kombobulator on ancient, aged, or dying kodos and lead five of them back to him.
quest 5561
goto 1443 53.60 56.70

step
only Horde
note Return the bones to Bibbly.
turnin 5501
goto 1443 62.30 39.00

step
only Horde
note Return to Smeed with the kodos tamed.
turnin 5561
goto 1443 60.86 61.86

step
only Horde
note Kill centaurs of any clan and loot fifteen ears for Felgur.
collect 1366
goto 1443 69.10 42.40

step
only Horde
note Return the ears to Felgur.
turnin 1366
goto 1443 56.20 59.40

step
only Horde
note Kill Magram centaurs until the Gelkis will speak with you.
quest 1368
goto 1443 70.90 75.40

step
only Horde
note Speak with Uthek the Wise in the southwest Gelkis camps.
turnin 1368
goto 1443 36.20 79.20

step
only Horde
note Take Stealing Supplies from Uthek.
optional
accept 1370
goto 1443 36.20 79.20

step
only Horde
note Take six crudely dried meat from the Magram village sacks.
collect 1370
goto 1443 70.90 75.40

step
only Horde
note Return the meat to Uthek the Wise.
turnin 1370
goto 1443 36.20 79.20

step
only Horde
note Take Ongeku from Uthek the Wise.
tip The shard comes from the Swamp of Sorrows.
after 1370
accept 1373
goto 1443 36.20 79.20

step
only Horde
note Kill Ongeku in Fallow Sanctuary and loot the Draenethyst Shard.
collect 1373
goto 1435 59.70 24.50

step
only Horde
note Return the shard to Uthek the Wise.
turnin 1373
goto 1443 36.20 79.20

step
only Horde
note Take Khan Jehn from Uthek.
after 1373
optional
accept 1374
goto 1443 36.20 79.20

step
only Horde
note Kill Khan Jehn in the Magram village and loot his head.
collect 1374
goto 1443 66.00 80.40

step
only Horde
note Return Khan Jehn's head to Uthek the Wise.
turnin 1374
goto 1443 36.20 79.20

step
only Horde
note Take Khan Hratha from Uthek.
group
after 1374
optional
accept 1380
goto 1443 36.20 79.20

step
only Horde
note Blow the horn on the high bluff in the Valley of Spears, kill Khan Hratha, and loot his key fragment.
tip Maraudine centaurs drop the mouthpiece for the horn. Khan Hratha is elite.
collect 1380
goto 1443 29.50 52.00

step
only Horde
note Return the fragment to Uthek.
turnin 1380
goto 1443 36.20 79.20

step
only Horde
note Take Magram Alliance from Gurda Wildmane only if you chose the Magram over the Gelkis.
accept 1367
goto 1443 56.30 59.50

step
only Horde
note Kill Gelkis centaurs until the Magram are friendly to you.
quest 1367
goto 1443 37.90 85.30

step
only Horde
note Find Warug northeast of the Magram village.
turnin 1367
goto 1443 75.00 68.00

step
only Horde
note Take Broken Tears from Warug.
optional
accept 1369
goto 1443 75.00 68.00

step
only Horde
note Collect three Broken Tears from Bolgan's Hole in the southern Gelkis cave.
collect 1369
goto 1443 38.00 90.00

step
only Horde
note Return the tears to Warug.
turnin 1369
goto 1443 75.00 68.00

step
only Horde
note Take A Conqueror's Crown from Warug. The helm lies in the Badlands, so keep it for later.
optional
accept 92743
after 1369
goto 1443 75.00 68.20

step
only Horde
note Take Gizmo for Warug from Warug.
tip He wants an Advanced Target Dummy, which engineers make.
after 1369
accept 1371
goto 1443 75.00 68.00

step
only Horde
note Bring an Advanced Target Dummy to Warug.
collect 1371
goto 1443 75.00 68.00

step
only Horde
note Hand the dummy to Warug.
turnin 1371
goto 1443 75.00 68.00

step
only Horde
note Take Khan Shaka from Warug.
after 1371
optional
accept 1375
goto 1443 75.00 68.00

step
only Horde
note Kill Khan Shaka at the back of the Gelkis cave and loot his head.
collect 1375
goto 1443 40.00 96.00

step
only Horde
note Return Khan Shaka's head to Warug.
turnin 1375
goto 1443 75.00 68.00

step
only Horde
note Take Khan Hratha from Warug.
group
after 1375
optional
accept 1381
goto 1443 75.00 68.00

step
only Horde
note Blow the horn on the high bluff in the Valley of Spears, kill Khan Hratha, and loot his key fragment.
tip Maraudine centaurs drop the mouthpiece for the horn. Khan Hratha is elite.
collect 1381
goto 1443 29.50 52.00

step
only Horde
note Return the Maraudine key fragment to Warug.
turnin 1381
goto 1443 75.00 68.00

step
only Horde
note Ride to Shadowprey Village on the southwest coast. Take the flight path and make the inn your home with Innkeeper Sikewa.
fly 1443 21.60 74.00
goto 1443 24.10 68.20

step
only Horde
note Buy two Bloodbelly Fish from Jinar'Zillen on the dock.
collect 5386
goto 1443 22.50 73.00

step
only Horde
note Take Other Fish to Fry from Drulzegar Skraghook in Shadowprey Village.
opens 32
accept 6143
goto 1443 23.32 72.87

step
only Horde
note Take Hunting in Stranglethorn from Roon Wildmane in Shadowprey Village.
tip Hemet Nesingwary in Stranglethorn wants the horn. That is the next map.
accept 5763
goto 1443 25.05 72.27

step
only Horde
note Take Hand of Iruxos from Taiga Wisemane.
opens 32
accept 5381
goto 1443 25.70 68.30

step
only Horde
note Kill seven Slitherblade Myrmidons, seven Slitherblade Naga, and five Slitherblade Sorceresses on the northwest coast.
kill 6143
goto 1443 31.97 18.97 Slitherblade Myrmidon
also 1443 36.25 23.14 Slitherblade Naga, Slitherblade Sorceress

step
only Horde
note Use Taiga's Demon Pick on the red crystal in Thunder Axe Fortress and take the Demon Box.
collect 5381
goto 1443 55.00 26.20

step
only Horde
note Return the box to Taiga Wisemane.
turnin 5381
goto 1443 25.70 68.30

step
only Horde
note Tell Drulzegar Skraghook that the naga are fewer.
turnin 6143
goto 1443 23.32 72.87

step
only Horde
note Take Portals of the Legion from Taiga Wisemane.
opens 32
after 5381
accept 5581
goto 1443 25.70 68.30

step
only Horde
note Banish six portals at Mannoroc Coven with the Hand of Iruxos.
quest 5581
goto 1443 52.10 74.90

step
only Horde
note Return the portal work to Taiga.
turnin 5581
goto 1443 25.70 68.30

step
only Horde
note Return the fish to Nataka at Ghost Walker Post.
turnin 5386
goto 1443 55.50 55.90

step
only Horde
note Carry Takata's report to Keldran in Orgrimmar.
turnin 1436
goto 1454 22.60 52.60

step
only Horde
note Desolace is done. Stranglethorn is the next Horde map.
tip Train in Orgrimmar if skills are waiting. The zeppelin to Grom'gol leaves from the tower outside the gates.
confirm
]],
})
