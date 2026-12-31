-- Original Alliance Desolace guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1443 Desolace, 1455 Ironforge, 1435 Swamp of Sorrows, 1442 Stonetalon, 1418 Badlands.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "desolace-alliance",
	title = "Desolace (Alliance)",
	minLevel = 30,
	maxLevel = 40,
	only = "Alliance",
	next = "stranglethorn-alliance",
	text = [[
# Original Trailstone route for Alliance entering Desolace.
guide Desolace (Alliance)
level 30 40
fits 31
only Alliance
next stranglethorn-alliance

step
only Alliance
note Take Reclaimers' Business in Desolace from Roetten Stonehammer in Ironforge before you ride west.
accept 1453
goto 1455 69.60 21.00

step
only Alliance
note Take the Menethil boat to Auberdine, fly to Astranaar, then ride south through the Talondeep Path and the Charred Vale into northern Desolace.
tip Nijel's Point sits on the north cliff at 64.70, 10.40.
goto 1443 64.70 10.40

step
only Alliance
note Bind at Innkeeper Lyshaerya, take the Nijel's Point flight path, and repair with Maxton Strang.
goto 1443 64.70 10.40

step
only Alliance
note Take Centaur Bounty from Corporal Melkins.
accept 1387
goto 1443 66.70 10.90

step
only Alliance
note Take Strange Alliance from Captain Pentigast to stand with the Gelkis centaurs.
tip Brutal Politics stands with the Magram instead. Pick one clan before you start killing the other.
accept 1382
goto 1443 66.70 10.90

step
only Alliance
note Take Vahlarriel's Search from Vahlarriel Demonslayer.
accept 1437
goto 1443 66.40 11.80

step
only Alliance
note Report to Kreldig Ungor at Nijel's Point.
turnin 1453
goto 1443 66.20 9.70

step
only Alliance
note Take Reagents for Reclaimers Inc. from Kreldig Ungor.
after 1453
optional
accept 1458
goto 1443 66.20 9.70

step
only Alliance
note Take The Karnitol Shipwreck from Kreldig Ungor.
after 1453
optional
accept 1454
goto 1443 66.20 9.70

step
only Alliance
note Take Bone Collector from Bibbly F'utzbuckle at Kormek's Hut.
opens 33
accept 5501
goto 1443 62.30 39.00

step
only Alliance
note Take Kodo Roundup from Smeed Scrabblescrew near the graveyard.
accept 5561
goto 1443 60.90 61.90

step
only Alliance
note Open the Malem chest by the wrecked wagon in the northern desert.
turnin 1437
goto 1443 56.50 17.80

step
only Alliance
note Take Vahlarriel's Search from the Malem chest.
after 1437
accept 1465
goto 1443 56.50 17.80

step
only Alliance
note Return the pendant to Vahlarriel Demonslayer.
turnin 1465
goto 1443 66.40 11.80

step
only Alliance
note Take the next part of Vahlarriel's Search from Vahlarriel Demonslayer.
after 1465
accept 1438
goto 1443 66.40 11.80

step
only Alliance
note Kill Hatefury satyrs in Sargeron, east of Nijel's Point, and loot ten claws and ten horns.
collect 1458
goto 1443 74.20 14.80

step
only Alliance
note Return the satyr parts to Kreldig Ungor.
turnin 1458
goto 1443 66.20 9.70

step
only Alliance
note Take the next Reagents for Reclaimers Inc. list from Kreldig.
after 1458
optional
accept 1459
goto 1443 66.20 9.70

step
only Alliance
note Inspect Karnitol's chest in the wreck on the northwest coast.
quest 1454
goto 1443 36.10 30.40

step
only Alliance
note Open Karnitol's chest in the wreck on the north shore.
turnin 1454
goto 1443 36.11 30.45

step
only Alliance
note Take the next part of The Karnitol Shipwreck from the empty chest.
after 1454
optional
accept 1455
goto 1443 36.11 30.45

step
only Alliance
note Report the empty chest to Kreldig Ungor.
turnin 1455
goto 1443 66.20 9.70

step
only Alliance
note Take the next part of The Karnitol Shipwreck from Kreldig Ungor.
after 1455
optional
accept 1456
goto 1443 66.20 9.70

step
only Alliance
note Kill Slitherblade Tidehunters and Sea Witches along Ranazjar Isle until Karnitol's Satchel drops.
collect 1456
goto 1443 31.70 16.00

step
only Alliance
note Return Karnitol's satchel to Kreldig Ungor.
turnin 1456
goto 1443 66.20 9.70

step
only Alliance
note Take the last part of The Karnitol Shipwreck from Kreldig Ungor.
tip The satchel goes to Roetten in Ironforge.
after 1456
accept 1457
goto 1443 66.20 9.70

step
only Alliance
note Kill aged kodos around the graveyard for hides and scorpashi on the flats for venom.
collect 1459
goto 1443 53.90 53.10 Aged Kodo Hide, Scorpashi Venom
also 1443 49.37 40.48 Aged Kodo Hide
also 1443 58.63 34.44 Aged Kodo Hide, Scorpashi Venom
also 1443 44.92 19.65 Aged Kodo Hide

step
only Alliance
note Pick up kodo bones in the graveyard south of Kormek's Hut.
collect 5501
goto 1443 52.20 58.60

step
only Alliance
note Use Smeed's kombobulator on ancient, aged, or dying kodos and lead five of them back to him.
quest 5561
goto 1443 53.60 56.70

step
only Alliance
note Return the bones to Bibbly.
turnin 5501
goto 1443 62.30 39.00

step
only Alliance
note Return to Smeed with the kodos tamed.
turnin 5561
goto 1443 60.86 61.86

step
only Alliance
note Return the venom and hides to Kreldig Ungor.
turnin 1459
goto 1443 66.20 9.70

step
only Alliance
note Take Reagents for Reclaimers Inc.'s demon-part collection from Kreldig.
after 1459
optional
accept 1466
goto 1443 66.20 9.70

step
only Alliance
note Kill centaurs of any clan and loot fifteen ears while you travel south.
collect 1387
goto 1443 69.10 42.40

step
only Alliance
note Return the ears to Melkins.
turnin 1387
goto 1443 66.70 10.90

step
only Alliance
note Kill Magram centaurs until the Gelkis will speak with you.
quest 1382
goto 1443 70.90 75.40

step
only Alliance
note Speak with Uthek the Wise in the Gelkis camps in the southwest.
turnin 1382
goto 1443 36.20 79.20

step
only Alliance
note Take Raid on the Kolkar from Uthek.
after 1382
optional
accept 1384
goto 1443 36.20 79.20

step
only Alliance
note Kill the centaurs in the Kolkar village northeast of Ghost Walker Post and loot crude charms.
collect 1384
goto 1443 73.30 46.90

step
only Alliance
note Return the charms to Uthek the Wise.
turnin 1384
goto 1443 36.20 79.20

step
only Alliance
note Take Stealing Supplies from Uthek.
optional
accept 1370
goto 1443 36.20 79.20

step
only Alliance
note Take crudely dried meat from the sacks in the Magram village, on the southeast flats.
collect 1370
goto 1443 70.90 75.40

step
only Alliance
note Return the meat to Uthek the Wise.
turnin 1370
goto 1443 36.20 79.20

step
only Alliance
note Take Ongeku from Uthek the Wise.
tip The shard comes from the Swamp of Sorrows.
after 1370
accept 1373
goto 1443 36.20 79.20

step
only Alliance
note Kill Ongeku in Fallow Sanctuary and loot the Draenethyst Shard.
collect 1373
goto 1435 59.70 24.50

step
only Alliance
note Return the shard to Uthek the Wise.
turnin 1373
goto 1443 36.20 79.20

step
only Alliance
note Take Khan Jehn from Uthek.
after 1373
optional
accept 1374
goto 1443 36.20 79.20

step
only Alliance
note Kill Khan Jehn in the Magram village and loot his head.
collect 1374
goto 1443 66.00 80.40

step
only Alliance
note Return Khan Jehn's head to Uthek the Wise.
turnin 1374
goto 1443 36.20 79.20

step
only Alliance
note Take Khan Hratha from Uthek.
group
after 1374
optional
accept 1380
goto 1443 36.20 79.20

step
only Alliance
note Blow the horn on the high bluff in the Valley of Spears, kill Khan Hratha, and loot his key fragment.
tip Maraudine centaurs drop the mouthpiece for the horn. Khan Hratha is elite.
collect 1380
goto 1443 29.50 52.00

step
only Alliance
note Return the key fragment to Uthek. That closes the Gelkis pledge.
turnin 1380
goto 1443 36.20 79.20

step
only Alliance
note Take Brutal Politics from Captain Pentigast only if you chose the Magram over the Gelkis.
accept 1385
goto 1443 66.70 10.90

step
only Alliance
note Kill Gelkis centaurs until the Magram are friendly to you.
quest 1385
goto 1443 37.90 85.30

step
only Alliance
note Find Warug northeast of the Magram village.
turnin 1385
goto 1443 75.00 68.00

step
only Alliance
note Take Assault on the Kolkar from Warug.
after 1385
optional
accept 1386
goto 1443 75.00 68.00

step
only Alliance
note Kill Kolkar centaurs, scouts, and maulers on the northern flats.
kill 1386
goto 1443 69.10 42.40

step
only Alliance
note Return Assault on the Kolkar to Warug.
turnin 1386
goto 1443 75.00 68.00

step
only Alliance
note Take Broken Tears from Warug.
optional
accept 1369
goto 1443 75.00 68.00

step
only Alliance
note Collect three Broken Tears from Bolgan's Hole in the southern Gelkis cave.
collect 1369
goto 1443 38.00 90.00

step
only Alliance
note Return the tears to Warug.
turnin 1369
goto 1443 75.00 68.00

step
only Alliance
note Take A Conqueror's Crown from Warug. The helm lies in the Badlands, so keep it for later.
optional
accept 92743
after 1369
goto 1443 75.00 68.20

step
only Alliance
note Take Gizmo for Warug from Warug.
tip He wants an Advanced Target Dummy, which engineers make.
after 1369
accept 1371
goto 1443 75.00 68.00

step
only Alliance
note Bring an Advanced Target Dummy to Warug.
collect 1371
goto 1443 75.00 68.00

step
only Alliance
note Hand the dummy to Warug.
turnin 1371
goto 1443 75.00 68.00

step
only Alliance
note Take Khan Shaka from Warug.
after 1371
optional
accept 1375
goto 1443 75.00 68.00

step
only Alliance
note Kill Khan Shaka at the back of the Gelkis cave and loot his head.
collect 1375
goto 1443 40.00 96.00

step
only Alliance
note Return Khan Shaka's head to Warug.
turnin 1375
goto 1443 75.00 68.00

step
only Alliance
note Take Khan Hratha from Warug.
group
after 1375
optional
accept 1381
goto 1443 75.00 68.00

step
only Alliance
note Blow the horn on the high bluff in the Valley of Spears, kill Khan Hratha, and loot his key fragment.
tip Maraudine centaurs drop the mouthpiece for the horn. Khan Hratha is elite.
collect 1381
goto 1443 29.50 52.00

step
only Alliance
note Return the Maraudine key fragment to Warug.
turnin 1381
goto 1443 75.00 68.00

step
only Alliance
note Speak with Dalinda Malem, held in Thunder Axe Fortress.
turnin 1438
goto 1443 54.90 26.10

step
only Alliance
note Take Search for Tyranis from Dalinda.
after 1438
optional
accept 1439
goto 1443 54.90 26.10

step
only Alliance
note Kill Tyranis Malem in the fortress and loot his pendant.
collect 1439
goto 1443 53.00 29.10

step
only Alliance
note Return Tyranis's pendant to Dalinda Malem.
turnin 1439
goto 1443 54.86 26.13

step
only Alliance
note Take Return to Vahlarriel from Dalinda after the escort.
after 1439
optional
accept 1440
goto 1443 54.86 26.13

step
only Alliance
note Kill mana eaters, nether maidens, and doomwarders in Mannoroc Coven for Kreldig's last reagent list.
collect 1466
goto 1443 50.60 69.40 Felhound Brain, Nether Wing
also 1443 51.79 83.52 Doomwarder Blood, Felhound Brain, Nether Wing
also 1443 56.88 75.49 Felhound Brain, Nether Wing

step
only Alliance
note Return the demon parts to Kreldig Ungor.
turnin 1466
goto 1443 66.20 9.70

step
only Alliance
note Tell Vahlarriel in Nijel's Point how the search ended.
turnin 1440
goto 1443 66.44 11.82

step
only Alliance
note Take Reagents for Reclaimers Inc.'s Ironforge package from Kreldig.
after 1466
optional
accept 1467
goto 1443 66.20 9.70

step
only Alliance
note Deliver Leftwitch's Package and Karnitol's Satchel to Roetten Stonehammer in Ironforge.
turnin 1467
turnin 1457
goto 1455 69.90 21.30

step
only Alliance
note Desolace is done. Stranglethorn is the next Alliance map.
tip Train in Ironforge or Stormwind if skills are waiting, then fly to Darkshire.
confirm
]],
})
