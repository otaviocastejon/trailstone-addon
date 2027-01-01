-- Original Alliance southern Stranglethorn guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1434 Stranglethorn Vale, 1417 Arathi Highlands, 1445 Dustwallow Marsh, 1435 Swamp of Sorrows, 1425 The Hinterlands, 1416 Alterac Mountains, 1446 Tanaris.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "stranglethorn-south-alliance",
	title = "Southern Stranglethorn (Alliance)",
	minLevel = 33,
	maxLevel = 42,
	only = "Alliance",
	next = "arathi-alliance",
	text = [[
# Original Trailstone route for Alliance leaving northern Stranglethorn for Booty Bay.
guide Southern Stranglethorn (Alliance)
level 33 42
fits 37
only Alliance
next arathi-alliance

step
only Alliance
note Ride the south road to Booty Bay. Bind at the inn and take the Alliance flight path above it.
tip If Rebel Camp is known, fly there first and ride south from the north road.
goto 1434 27.00 77.20

step
only Alliance
note Deliver Kaleb's broken pot to Krazek.
turnin 210
goto 1434 26.90 77.20

step
only Alliance
note Take the stolen shipments to Wharfmaster Lozgil on the Booty Bay docks.
turnin 97328
goto 1434 26.35 73.56

step
only Alliance
note Tell Wharfmaster Lozgil that Zimmix is safe.
turnin 97331
goto 1434 26.35 73.56

step
only Alliance
note Take Supply and Demand from Drizzlik.
accept 575
goto 1434 28.30 77.60

step
only Alliance
note Take Investigate the Camp from Krazek.
accept 201
goto 1434 26.90 77.20

step
only Alliance
note Take Supplies to Private Thorsen from Krazek.
accept 198
goto 1434 26.90 77.20

step
only Alliance
note Take Bloodscalp Ears from Kebok.
accept 189
goto 1434 27.00 77.00

step
only Alliance
note Take Hostile Takeover from Kebok.
accept 213
goto 1434 27.00 77.00

step
only Alliance
note Take Singing Blue Shards from Crank Fizzlebub.
accept 605
goto 1434 27.10 77.30

step
only Alliance
note Take The Haunted Isle from Krazek.
accept 616
goto 1434 26.90 77.20

step
only Alliance
note Relay the haunted-island rumor to Baron Revilgaz.
turnin 616
goto 1434 27.20 76.90

step
only Alliance
note Take The Stone of the Tides from Revilgaz.
after 616
accept 578
goto 1434 27.20 76.90

step
only Alliance
note Deliver the goblin supplies to Private Thorsen at Rebel Camp. He patrols, so wait by the camp fire if he is out.
turnin 198
goto 1434 40.34 8.44

step
only Alliance
note Kill Venture Company geologists around Lake Nazferiti for Tumbled Crystals.
collect 213
goto 1434 43.00 19.00

step
only Alliance
note Kill River Crocolisks along Lake Nazferiti and the river by Nesingwary's camp for Large River Crocolisk Skins.
collect 575
goto 1434 36.90 10.50

step
only Alliance
note Inspect Nesingwary's Expedition camp.
quest 201
goto 1434 35.70 10.80

step
only Alliance
note Kill Bloodscalp trolls in Bal'lal, Tkashi, and Zul'Kunda and loot their ears.
collect 189
goto 1434 29.00 19.20

step
only Alliance
note Kill Crystal Spine Basilisks on the western shore south of Zul'Kunda for Singing Crystal Shards.
collect 605
goto 1434 24.00 17.00

step
only Alliance
note Find the haunted island off the western coast and locate the Stone of the Tides.
quest 578
goto 1434 20.50 22.50

step
only Alliance
note Return the camp report to Krazek.
turnin 201
goto 1434 26.90 77.20

step
only Alliance
note Return the river skins to Drizzlik.
turnin 575
goto 1434 28.30 77.60

step
only Alliance
note Take Some Assembly Required from Drizzlik.
after 575
accept 577
goto 1434 28.30 77.60

step
only Alliance
note Return the ears to Kebok.
turnin 189
goto 1434 27.00 77.00

step
only Alliance
note Return the tumbled crystals to Kebok.
turnin 213
goto 1434 27.00 77.00

step
only Alliance
note Return the shards to Crank Fizzlebub.
turnin 605
goto 1434 27.10 77.30

step
only Alliance
note Return the island survey to Revilgaz.
turnin 578
goto 1434 27.20 76.90

step
only Alliance
note Take Water Elementals from Revilgaz.
after 578
accept 601
goto 1434 27.20 76.90

step
only Alliance
note Take Reduce, Reuse, Reconcile from Gnaz Blunderflame in the east of the vale.
accept 97420
goto 1434 50.98 35.21

step
only Alliance
note Take four Drums of Crude Oil from the Venture Company at Lake Nazferiti.
collect 97420
goto 1434 43.00 19.30

step
only Alliance
note Kill Snapjaw Crocolisks around Lake Nazferiti for the thicker skins.
collect 577
goto 1434 39.90 16.50

step
only Alliance
note Take Shadowmaw Panthers from Sir S. J. Erlgadin.
after 191
accept 192
goto 1434 35.60 10.60

step
only Alliance
note Take Kurzen's Mystery from Brother Nimetz.
after 204 203
accept 207
goto 1434 37.90 3.60

step
only Alliance
note Take Special Forces from Sergeant Yohwa.
after 203 204
accept 574
goto 1434 38.00 3.30

step
only Alliance
note Take The Cook in the Cage from Wendel Mathers in the Kurzen compound.
accept 97047
goto 1434 44.27 7.90

step
only Alliance
note Hunt Kurzen Commandos and Headshrinkers in the Stockpile.
kill 574
goto 1434 46.20 8.00

step
only Alliance
note Take a Kurzen uniform from the supply crate in the compound.
collect 97047
goto 1434 49.58 7.77 Kurzen Fighter's Uniform

step
only Alliance
note Kill Kurzen Elites and Subchiefs until the Compound Cage Key drops.
collect 97047
goto 1434 47.90 6.40 Compound Cage Key

step
only Alliance
note Return the key and the uniform to Wendel Mathers.
turnin 97047
goto 1434 44.27 7.90

step
only Alliance
note Take Returning to Port from Wendel Mathers.
after 97047
accept 97048
goto 1434 44.27 7.90

step
only Alliance
note Report Special Forces to Lieutenant Doren.
turnin 574
goto 1434 38.00 3.10

step
only Alliance
note Take Colonel Kurzen from Lieutenant Doren.
group
after 574
accept 202
goto 1434 38.00 3.10

step
only Alliance
note Kill Kurzen Elites and Subchiefs in the cave above the compound.
kill 202
goto 1434 49.90 3.90

step
only Alliance
note Take Colonel Kurzen's head.
collect 202
goto 1434 49.90 3.90

step
only Alliance
note Return Colonel Kurzen's head to Lieutenant Doren.
turnin 202
goto 1434 38.00 3.10

step
only Alliance
note Kill Shadowmaw Panthers in the eastern jungle.
kill 192
goto 1434 46.45 22.54

step
only Alliance
note Return the Shadowmaw hunt to Sir S. J. Erlgadin.
turnin 192
goto 1434 35.60 10.60

step
only Alliance
note Take Bhag'thera from Sir S. J. Erlgadin.
group
after 192
accept 193
goto 1434 35.60 10.60

step
only Alliance
note Kill Bhag'thera on the eastern ridge and take her fang.
collect 193
goto 1434 49.60 24.00

step
only Alliance
note Return Bhag'thera's fang to Sir S. J. Erlgadin.
turnin 193
goto 1434 35.60 10.60

step
only Alliance
note Read the first tablet at the Bal'lal Ruins.
quest 207
goto 1434 29.50 19.20

step
only Alliance
note Read the tablet at the Vile Reef.
quest 207
goto 1434 24.80 22.80

step
only Alliance
note Kill water elementals on the haunted island and loot their bracers.
collect 601
goto 1434 20.50 22.50

step
only Alliance
note Read the tablet at Zul'Kunda.
quest 207
goto 1434 24.70 8.90

step
only Alliance
note Read the last Kurzen tablet.
quest 207
goto 1434 22.90 12.00

step
only Alliance
note Return the snapjaw skins to Drizzlik.
turnin 577
goto 1434 28.30 77.60

step
only Alliance
note Take Excelsior from Drizzlik.
group
after 577
accept 628
goto 1434 28.30 77.60

step
only Alliance
note Return the bracers to Revilgaz.
turnin 601
goto 1434 27.20 76.90

step
only Alliance
note Take Magical Analysis from Revilgaz.
after 601
accept 602
goto 1434 27.20 76.90

step
only Alliance
note Tell Captain Aransas in Booty Bay about Wendel.
turnin 97048
goto 1434 27.69 76.66

step
only Alliance
note Take Favor for Krazek from Krazek.
accept 627
goto 1434 26.90 77.20

step
only Alliance
note Mine Lesser Bloodstone Ore in Drywhisker Gorge in Arathi, or buy it from a miner.
collect 627
goto 1417 84.60 31.30

step
only Alliance
note Take the bag of bracers to Archmage Ansirem Runeweaver in the Dalaran ruins of Alterac.
turnin 602
goto 1416 14.16 59.73

step
only Alliance
note Take Ansirem's Key from Ansirem.
after 602
accept 603
goto 1416 14.16 59.73

step
only Alliance
note Return the bloodstone ore to Krazek.
turnin 627
goto 1434 26.90 77.20

step
only Alliance
note Take Return to Corporal Kaleb from Krazek.
after 627
optional
accept 622
goto 1434 26.90 77.20

step
only Alliance
note Speak with Catelyn the Blade in Booty Bay.
turnin 603
goto 1434 27.30 77.50

step
only Alliance
note Take "Pretty Boy" Duncan from Catelyn.
after 603
accept 610
goto 1434 27.30 77.50

step
only Alliance
note Kill Pretty Boy Duncan in the cove north of Booty Bay and loot Catelyn's blade.
collect 610
goto 1434 27.30 69.50

step
only Alliance
note Return the blade to Catelyn.
turnin 610
goto 1434 27.30 77.50

step
only Alliance
note Take Venture Company Mining from Crank Fizzlebub.
after 605
accept 600
goto 1434 27.10 77.30

step
only Alliance
note Take Scaring Shaky from "Sea Wolf" MacKinley.
accept 606
goto 1434 27.80 77.10

step
only Alliance
note Take Stranglethorn Fever from Fin Fizracket.
optional
opens 40
accept 348
goto 1434 27.60 76.70

step
only Alliance
note Kill Elder Mistvale Gorillas north of Booty Bay for the gorilla fangs Unbagwa wants.
collect 348
carry 2799 10
goto 1434 34.60 65.40

step
only Alliance
note Kill Elder Mistvale Gorillas and loot 5 Mistvale Giblets.
collect 606
goto 1434 34.60 65.40

step
only Alliance
note Take the giblets to "Shaky" Phillipe on the Booty Bay docks.
turnin 606
goto 1434 26.90 73.59

step
only Alliance
note Find Witch Doctor Unbagwa in the cave northeast of Mistvale. Give him the fangs and keep him alive through the gorilla waves.
quest 348
goto 1434 35.30 60.40

step
only Alliance
note Kill Mokk the Savage on the last wave and take his heart.
collect 348
goto 1434 35.30 60.40

step
only Alliance
note Return Mokk's heart to Fin Fizracket.
turnin 348
goto 1434 27.60 76.70

step
only Alliance
note Take Return to MacKinley from Shaky.
after 606
accept 607
goto 1434 26.90 73.59

step
only Alliance
note Carry Shaky's payment back to MacKinley.
turnin 607
goto 1434 27.80 77.10

step
only Alliance
note Take Voodoo Dues from MacKinley.
after 607
accept 609
goto 1434 27.80 77.10

step
only Alliance
note Take Zanzil's Secret from Crank Fizzlebub.
opens 35
accept 621
goto 1434 27.10 77.30

step
only Alliance
note Kill Jon-Jon the Crow in the Ruins of Jubuwal and loot the golden spyglass.
collect 609
goto 1434 34.90 51.80 Jon-Jon's Golden Spyglass

step
only Alliance
note Kill Maury Wilkins in the same Jubuwal ruins and loot the clubbed foot.
collect 609
goto 1434 35.00 51.30 Maury's Clubbed Foot

step
only Alliance
note Kill Venture Company miners in the hills north of Crystalvein Mine for Singing Blue Crystals.
collect 600
goto 1434 41.00 41.00

step
only Alliance
note Kill Zanzil's undead at the Ruins of Aboraz and loot the mixtures.
tip Jubuwal also works if Aboraz is crowded.
collect 621
goto 1434 39.90 58.20

step
only Alliance
note Kill Chucky Ten Thumbs in the Ruins of Aboraz and loot the huge ring.
collect 609
goto 1434 40.00 58.00 Chucky's Huge Ring

step
only Alliance
note Return the Venture Company crystals to Crank Fizzlebub.
turnin 600
goto 1434 27.10 77.30

step
only Alliance
note Return the voodoo dues to MacKinley.
turnin 609
goto 1434 27.80 77.10

step
only Alliance
note Return Zanzil's mixtures to Crank Fizzlebub.
turnin 621
goto 1434 27.10 77.30

step
only Alliance
note Take Cracking Maury's Foot from MacKinley.
after 609
accept 613
goto 1434 27.80 77.10

step
only Alliance
note Kill Mosh'Ogg elites at their mound in the east of Stranglethorn until Maury's key drops. Bring a group.
group
collect 613
goto 1434 50.77 27.72

step
only Alliance
note Return Maury's key to MacKinley.
turnin 613
goto 1434 27.80 77.10

step
only Alliance
note Take The Curse of the Tides from Catelyn.
after 610
accept 611
goto 1434 27.30 77.50

step
only Alliance
note Take Skullsplitter Tusks from Kebok after the ears are done.
opens 37
after 189
accept 209
goto 1434 27.00 77.00

step
only Alliance
note Carry Krazek's repaired pot back to Corporal Kaleb at Rebel Camp.
turnin 622
goto 1434 37.70 3.30

step
only Alliance
note Return the transcribed legends to Brother Nimetz.
turnin 207
goto 1434 37.90 3.60

step
only Alliance
note Take Troll Witchery from Brother Nimetz.
after 207
accept 205
goto 1434 37.90 3.60

step
only Alliance
note Take Jungle Stalkers from Hemet Nesingwary Jr.
after 195
accept 196
goto 1434 35.70 10.80

step
only Alliance
note Kill Jungle Stalkers in the jungle south of Grom'gol.
kill 196
goto 1434 32.56 37.21

step
only Alliance
note Kill Skullsplitter trolls in the southeastern ruins for the fetishes Nimetz wants.
collect 205
goto 1434 47.80 40.20

step
only Alliance
note Kill Skullsplitter trolls in Ziata'jai, Balia'mah, and Zul'Mamwe and loot their tusks.
collect 209
goto 1434 46.50 40.80

step
only Alliance
note Return the oil to Gnaz Blunderflame.
turnin 97420
goto 1434 50.98 35.21

step
only Alliance
note Return the fetishes to Brother Nimetz.
turnin 205
goto 1434 37.90 3.60

step
only Alliance
note Take Mai'Zoth from Brother Nimetz.
group
after 202 205
accept 206
goto 1434 37.90 3.60

step
only Alliance
note Kill Mai'Zoth at the eastern ogre mound and take his Mind's Eye.
collect 206
goto 1434 52.80 27.80

step
only Alliance
note Return Mai'Zoth's eye to Brother Nimetz.
turnin 206
goto 1434 37.90 3.60

step
only Alliance
note Return the Jungle Stalker hunt to Hemet Nesingwary Jr.
turnin 196
goto 1434 35.70 10.80

step
only Alliance
note Take Tethis from Hemet Nesingwary Jr.
group
after 196
accept 197
goto 1434 35.70 10.80

step
only Alliance
note Take Chapter I from Barnil Stonepot if you have its pages. They drop across the whole vale.
accept 339
keep 2725 1 quiet
keep 2728 1 quiet
keep 2730 1 quiet
keep 2732 1 quiet
goto 1434 35.70 10.60

step
only Alliance
note Take Chapter II if you have that page.
accept 340
keep 2734 1 quiet
keep 2735 1 quiet
keep 2738 1 quiet
keep 2740 1 quiet
goto 1434 35.70 10.60

step
only Alliance
note Take Chapter III if you have that page.
accept 341
keep 2742 1 quiet
keep 2744 1 quiet
keep 2745 1 quiet
keep 2748 1 quiet
goto 1434 35.70 10.60

step
only Alliance
note Take Chapter IV if you have that page.
accept 342
keep 2749 1 quiet
keep 2750 1 quiet
keep 2751 1 quiet
goto 1434 35.70 10.60

step
only Alliance
note Return Chapter I.
turnin 339
goto 1434 35.70 10.60

step
only Alliance
note Return Chapter II.
turnin 340
goto 1434 35.70 10.60

step
only Alliance
note Return Chapter III.
turnin 341
goto 1434 35.70 10.60

step
only Alliance
note Return Chapter IV.
turnin 342
goto 1434 35.70 10.60

step
only Alliance
note Take The Green Hills of Stranglethorn if all four chapters are done.
after 583
accept 338
goto 1434 35.70 10.60

step
only Alliance
note Return the compiled chapters to Barnil Stonepot.
turnin 338
goto 1434 35.70 10.60

step
only Alliance
note Kill Tethis in the southern jungle and take his talon.
collect 197
goto 1434 28.70 43.00

step
only Alliance
note Return Tethis's talon to Hemet Nesingwary Jr.
turnin 197
goto 1434 35.70 10.80

step
only Alliance
note Take Big Game Hunter from Hemet Nesingwary Jr.
group
after 188 193 197
optional
accept 208
goto 1434 35.70 10.80

step
only Alliance
note Kill King Bangalash in the southern jungle and take his head.
collect 208
goto 1434 38.20 35.60

step
only Alliance
note Return King Bangalash's head to Hemet Nesingwary Jr.
turnin 208
goto 1434 35.70 10.80

step
only Alliance
note Use Catelyn's blade on the haunted island altar, then kill Gazban.
quest 611
goto 1434 20.50 22.50

step
only Alliance
note Loot the Stone of the Tides from Gazban.
collect 611
goto 1434 20.50 22.50

step
only Alliance
note Kill the saltwater crocolisks on the west beach until an elder appears, then kill the elder for its skin.
collect 628
goto 1434 29.00 26.00

step
only Alliance
note Return the Stone of the Tides to Baron Revilgaz.
turnin 611
goto 1434 27.20 76.90

step
only Alliance
note Return the elder skin to Drizzlik.
turnin 628
goto 1434 28.30 77.60

step
only Alliance
note Return the tusks to Kebok.
turnin 209
goto 1434 27.00 77.00

step
only Alliance
note Take Akiris by the Bundle from Privateer Bloads.
opens 38
accept 617
goto 1434 26.80 76.40

step
only Alliance
note Take The Bloodsail Buccaneers from First Mate Crazz.
opens 37
accept 595
goto 1434 28.10 76.20

step
only Alliance
note Search the cove north of Booty Bay for the Bloodsail Correspondence on the barrels.
quest 595
goto 1434 27.30 69.50

step
only Alliance
note Read the Bloodsail Correspondence.
turnin 595
goto 1434 27.30 69.50

step
only Alliance
note Take the next part of The Bloodsail Buccaneers from the same letter.
after 595
opens 37
accept 597
goto 1434 27.30 69.50

step
only Alliance
note Kill Naga Explorers on the island northwest of Booty Bay for Akiris Reeds.
collect 617
goto 1434 25.50 63.10

step
only Alliance
note Report the cove findings to First Mate Crazz.
turnin 597
goto 1434 28.10 76.20

step
only Alliance
note Return the reeds to Privateer Bloads.
turnin 617
goto 1434 26.80 76.40

step
only Alliance
note Take the next part of Akiris by the Bundle from Privateer Bloads.
opens 38
after 617
accept 623
goto 1434 26.80 76.40

step
only Alliance
note Take the next part of The Bloodsail Buccaneers from First Mate Crazz.
opens 37
after 597
accept 599
goto 1434 28.10 76.20

step
only Alliance
note Deliver the Bloodsail attack report to Fleet Master Seahorn.
turnin 599
goto 1434 27.20 77.00

step
only Alliance
note Take the next part of The Bloodsail Buccaneers from Fleet Master Seahorn.
opens 37
after 599
accept 604
goto 1434 27.20 77.00

step
only Alliance
note Take Up to Snuff from Deeg after the first Bloodsail reports.
opens 37
after 597
accept 587
goto 1434 26.80 76.80

step
only Alliance
note Take Keep An Eye Out from Dizzy One-Eye after those same reports.
opens 37
after 597
accept 576
goto 1434 28.60 75.90

step
only Alliance
note Kill Bloodsail Swashbucklers on the Wild Shore south of Booty Bay.
kill 604
goto 1434 27.00 83.00

step
only Alliance
note Take the Bloodsail Charts and Orders from the Wild Shore camps or the rowboat.
collect 604
goto 1434 27.00 83.00

step
only Alliance
note Kill Bloodsail pirates and loot 15 shares of snuff.
collect 587
goto 1434 27.00 83.00

step
only Alliance
note Kill Bloodsail pirates until Dizzy's Eye drops.
collect 576
goto 1434 27.00 83.00

step
only Alliance
note Return the charts and orders to Fleet Master Seahorn.
turnin 604
goto 1434 27.20 77.00

step
only Alliance
note Return the snuff to Deeg.
turnin 587
goto 1434 26.80 76.80

step
only Alliance
note Return Dizzy's Eye.
turnin 576
goto 1434 28.60 75.90

step
only Alliance
note Take the hunt for the Bloodsail captains from Fleet Master Seahorn.
group
opens 37
after 604
accept 608
goto 1434 27.20 77.00

step
only Alliance
note Find Cortello's Riddle on one of the Bloodsail ships and use it to start the quest.
opens 35
accept 624
goto 1434 30.00 89.00

step
only Alliance
note Kill Captain Stillwater on the eastern Bloodsail ship.
kill 608
goto 1434 33.00 88.00 Captain Stillwater

step
only Alliance
note Kill Captain Keelhaul on the western ship of the paired group.
kill 608
goto 1434 29.00 88.00 Captain Keelhaul

step
only Alliance
note Kill Fleet Master Firallon on the center ship.
kill 608
goto 1434 30.00 90.00 Fleet Master Firallon

step
only Alliance
note Return the Bloodsail leadership hunt to Fleet Master Seahorn.
turnin 608
goto 1434 27.20 77.00

step
only Alliance
note Take Whiskey Slim's Lost Grog from Whiskey Slim.
opens 40
accept 580
goto 1434 27.10 77.50

step
only Alliance
note Take Dream Dust in the Swamp from Krazek.
optional
after 1115
accept 1116
goto 1434 26.90 77.20

step
only Alliance
note Take Galvan's Finest Pupil from Galvan the Ancient.
optional
opens 40
after 2761
accept 2764
goto 1434 50.60 20.50

step
only Alliance
note Bloodsail recruitment opposes Booty Bay. Leave Avast Ye alone until the port errands are done.
tip Firallon's work drops Booty Bay standing hard. Leave it unless you mean to switch sides.
confirm
goto 1434 27.20 76.90

step
only Alliance
note Kill dragon whelps in the Swamp of Sorrows and loot Dream Dust.
collect 1116
goto 1435 14.20 61.40
also 1435 62.20 41.72
also 1435 83.01 46.00

step
only Alliance
note Find the soggy scroll under the first wooden bridge in the Swamp of Sorrows.
quest 624
goto 1435 22.90 48.20

step
only Alliance
note Read the soggy scroll.
turnin 624
goto 1435 22.90 48.20

step
only Alliance
note Take the next part of Cortello's Riddle from the soggy scroll.
after 624
optional
opens 35
accept 625
goto 1435 22.90 48.20

step
only Alliance
note Find the musty scroll in Bloodfen Burrow in southwest Dustwallow.
quest 625
goto 1445 31.00 66.00

step
only Alliance
note Read the musty scroll.
turnin 625
goto 1445 31.00 66.00

step
only Alliance
note Carry Bloads's bundle to Privateer Groy in Theramore.
turnin 623
goto 1445 68.84 53.22

step
only Alliance
note Take the last part of Cortello's Riddle from the musty scroll.
after 625
optional
opens 35
accept 626
goto 1445 31.00 66.00

step
only Alliance
note Find Cortello's treasure under the Hinterlands falls.
quest 626
goto 1425 80.80 46.80

step
only Alliance
note Open Cortello's treasure.
turnin 626
goto 1425 80.80 46.80

step
only Alliance
note Pick up the Pupellyverbos Port bottles on the Hinterlands eastern shore.
collect 580
goto 1425 81.70 49.30

step
only Alliance
note Return the port to Whiskey Slim.
turnin 580
goto 1434 27.10 77.50

step
only Alliance
note Return the Dream Dust to Krazek.
turnin 1116
goto 1434 26.90 77.20

step
only Alliance
note Deliver Galvan's referral to Trenton Lighthammer in Gadgetzan.
turnin 2764
goto 1446 51.40 28.80

step
only Alliance
note Southern Stranglethorn is done. Arathi Highlands is the next Alliance map.
tip Fly to Refuge Pointe if the path is known, or fly to Southshore and ride south through Hillsbrad.
confirm
]],
})
