-- Original Horde southern Stranglethorn guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1434 Stranglethorn Vale, 1435 Swamp of Sorrows, 1445 Dustwallow Marsh, 1425 The Hinterlands, 1416 Alterac Mountains, 1446 Tanaris, 2548 Riverglades.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "stranglethorn-south-horde",
	title = "Southern Stranglethorn (Horde)",
	minLevel = 35,
	maxLevel = 45,
	only = "Horde",
	next = "arathi-horde",
	text = [[
# Original Trailstone route for Horde leaving Grom'gol for Booty Bay.
guide Southern Stranglethorn (Horde)
level 35 45
fits 38
only Horde
next arathi-horde

step
only Horde
note Fly from Grom'gol to Booty Bay if the path is known, otherwise take the south road.
tip Bind at the inn. The Horde flight master stands above the bay.
fly 1434 27.50 77.80
goto 1434 27.00 77.20

step
only Horde
note Take Supply and Demand from Drizzlik.
accept 575
goto 1434 28.30 77.60

step
only Horde
note Take Investigate the Camp from Krazek.
accept 201
goto 1434 26.90 77.20

step
only Horde
note Take Bloodscalp Ears from Kebok.
accept 189
goto 1434 27.00 77.00

step
only Horde
note Take Hostile Takeover from Kebok.
accept 213
goto 1434 27.00 77.00

step
only Horde
note Take Singing Blue Shards from Crank Fizzlebub.
accept 605
goto 1434 27.10 77.30

step
only Horde
note Kill Venture Company geologists around Lake Nazferiti for Tumbled Crystals.
collect 213
goto 1434 43.00 19.00

step
only Horde
note Kill River Crocolisks along Lake Nazferiti and the river by Nesingwary's camp for Large River Crocolisk Skins.
collect 575
goto 1434 36.90 10.50

step
only Horde
note Inspect Nesingwary's Expedition camp.
quest 201
goto 1434 35.70 10.80

step
only Horde
note Kill Bloodscalp trolls in Bal'lal, Tkashi, and Zul'Kunda and loot their ears.
collect 189
goto 1434 29.00 19.20

step
only Horde
note Kill Crystal Spine Basilisks on the western shore south of Zul'Kunda for Singing Crystal Shards.
collect 605
goto 1434 24.00 17.00

step
only Horde
note Return the river skins to Drizzlik.
turnin 575
goto 1434 28.30 77.60

step
only Horde
note Return the camp report to Krazek.
turnin 201
goto 1434 26.90 77.20

step
only Horde
note Return the ears to Kebok.
turnin 189
goto 1434 27.00 77.00

step
only Horde
note Return the tumbled crystals to Kebok.
turnin 213
goto 1434 27.00 77.00

step
only Horde
note Return the shards to Crank Fizzlebub.
turnin 605
goto 1434 27.10 77.30

step
only Horde
note Take Some Assembly Required from Drizzlik.
after 575
accept 577
goto 1434 28.30 77.60

step
only Horde
note Take Venture Company Mining from Crank Fizzlebub.
after 605
accept 600
goto 1434 27.10 77.30

step
only Horde
note Take Skullsplitter Tusks from Kebok after the ears are done.
opens 37
after 189
accept 209
goto 1434 27.00 77.00

step
only Horde
note Take Scaring Shaky from "Sea Wolf" MacKinley.
accept 606
goto 1434 27.80 77.10

step
only Horde
note Take Stranglethorn Fever from Fin Fizracket.
optional
opens 40
accept 348
goto 1434 27.60 76.70

step
only Horde
note Kill Elder Mistvale Gorillas north of Booty Bay for the gorilla fangs Unbagwa wants.
collect 348
carry 2799 10
goto 1434 34.60 65.40

step
only Horde
note Kill Elder Mistvale Gorillas and loot 5 Mistvale Giblets.
collect 606
goto 1434 34.60 65.40

step
only Horde
note Take the giblets to "Shaky" Phillipe on the Booty Bay docks.
turnin 606
goto 1434 26.90 73.59

step
only Horde
note Find Witch Doctor Unbagwa in the cave northeast of Mistvale. Give him the fangs and keep him alive through the gorilla waves.
quest 348
goto 1434 35.30 60.40

step
only Horde
note Kill Mokk the Savage on the last wave and take his heart.
collect 348
goto 1434 35.30 60.40

step
only Horde
note Return Mokk's heart to Fin Fizracket.
turnin 348
goto 1434 27.60 76.70

step
only Horde
note Take Return to MacKinley from Shaky.
after 606
accept 607
goto 1434 26.90 73.59

step
only Horde
note Carry Shaky's payment back to MacKinley.
turnin 607
goto 1434 27.80 77.10

step
only Horde
note Take Mok'thardin's Enchantment from Far Seer Mok'thardin.
after 570
accept 572
goto 1434 32.10 29.20

step
only Horde
note Take Bloodscalp Clan Heads from Nimboya.
after 582
accept 584
goto 1434 32.20 27.70

step
only Horde
note Take Jungle Stalkers from Hemet Nesingwary Jr.
after 195
accept 196
goto 1434 35.70 10.80

step
only Horde
note Take Bhag'thera from Sir S. J. Erlgadin.
group
after 192
accept 193
goto 1434 35.60 10.60

step
only Horde
note Take Chapter I from Barnil Stonepot if you have its pages. They drop across the whole vale.
accept 339
keep 2725 1 quiet
keep 2728 1 quiet
keep 2730 1 quiet
keep 2732 1 quiet
goto 1434 35.70 10.60

step
only Horde
note Take Chapter II if you have that page.
accept 340
keep 2734 1 quiet
keep 2735 1 quiet
keep 2738 1 quiet
keep 2740 1 quiet
goto 1434 35.70 10.60

step
only Horde
note Take Chapter III if you have that page.
accept 341
keep 2742 1 quiet
keep 2744 1 quiet
keep 2745 1 quiet
keep 2748 1 quiet
goto 1434 35.70 10.60

step
only Horde
note Take Chapter IV if you have that page.
accept 342
keep 2749 1 quiet
keep 2750 1 quiet
keep 2751 1 quiet
goto 1434 35.70 10.60

step
only Horde
note Return Chapter I.
turnin 339
goto 1434 35.70 10.60

step
only Horde
note Return Chapter II.
turnin 340
goto 1434 35.70 10.60

step
only Horde
note Return Chapter III.
turnin 341
goto 1434 35.70 10.60

step
only Horde
note Return Chapter IV.
turnin 342
goto 1434 35.70 10.60

step
only Horde
note Take The Green Hills of Stranglethorn if all four chapters are done.
after 583
accept 338
goto 1434 35.70 10.60

step
only Horde
note Return the compiled chapters to Barnil Stonepot.
turnin 338
goto 1434 35.70 10.60

step
only Horde
note Kill Snapjaw Crocolisks around Lake Nazferiti for the thicker skins.
collect 577
goto 1434 39.90 16.50

step
only Horde
note Kill Bhag'thera on the eastern ridge and take her fang.
collect 193
goto 1434 49.60 24.00

step
only Horde
note Kill Gan'zulah and Nezzliok in the Bloodscalp ruins and take both heads.
collect 584
goto 1434 23.40 9.50

step
only Horde
note Place both heads in the Bubbling Cauldron at Grom'gol.
quest 584
goto 1434 32.20 27.80

step
only Horde
note Return Bloodscalp Clan Heads at the Bubbling Cauldron.
turnin 584
goto 1434 32.20 27.80

step
only Horde
note Take Speaking with Nezzliok from the Bubbling Cauldron.
after 584
accept 585
goto 1434 32.20 27.70

step
only Horde
note Take Split Bone Necklace from Kin'weelay.
after 596 629
accept 598
goto 1434 32.20 27.80

step
only Horde
note Kill Jungle Stalkers in the jungle south of Grom'gol.
kill 196
goto 1434 32.56 37.21

step
only Horde
note Kill Jungle Stalkers south of Grom'gol for their feathers.
collect 572
goto 1434 35.40 42.20

step
only Horde
note Take the Ziata'jai trophy skull from the pile inside those ruins.
collect 585
goto 1434 42.20 36.10 Ziata'jai Trophy

step
only Horde
note Take the Balia'mah trophy skull from the pile inside those ruins.
collect 585
goto 1434 46.10 32.30 Balia'mah Trophy

step
only Horde
note Take the Zul'Mamwe trophy skull from the pile outside the northern entrance.
collect 585
goto 1434 47.60 39.50 Zul'Mamwe Trophy

step
only Horde
note Kill Venture Company miners in the hills north of Crystalvein Mine for Singing Blue Crystals.
collect 600
goto 1434 41.00 41.00

step
only Horde
note Kill Skullsplitter trolls and loot their Split Bone Necklaces.
collect 598
goto 1434 46.80 40.60

step
only Horde
note Return the trophy skulls to the Bubbling Cauldron.
turnin 585
goto 1434 32.20 27.80

step
only Horde
note Return the Split Bone Necklaces to Kin'weelay.
turnin 598
goto 1434 32.20 27.80

step
only Horde
note Return the feathers to Far Seer Mok'thardin.
turnin 572
goto 1434 32.10 29.20

step
only Horde
note Take Mok'thardin's Enchantment's sinew hunt from Far Seer Mok'thardin.
after 572
accept 571
goto 1434 32.10 29.20

step
only Horde
note Take Speaking with Gan'zulah from the Bubbling Cauldron.
after 584
accept 586
goto 1434 32.20 27.70

step
only Horde
note Return the Jungle Stalker hunt to Hemet Nesingwary Jr.
turnin 196
goto 1434 35.70 10.80

step
only Horde
note Take Tethis from Hemet Nesingwary Jr.
group
after 196
accept 197
goto 1434 35.70 10.80

step
only Horde
note Return Bhag'thera's fang to Sir S. J. Erlgadin.
turnin 193
goto 1434 35.60 10.60

step
only Horde
note Kill Tethis in the southern jungle and take his talon.
collect 197
goto 1434 28.70 43.00

step
only Horde
note Return Tethis's talon to Hemet Nesingwary Jr.
turnin 197
goto 1434 35.70 10.80

step
only Horde
note Take Big Game Hunter from Hemet Nesingwary Jr.
group
after 188 193 197
optional
accept 208
goto 1434 35.70 10.80

step
only Horde
note Kill King Bangalash in the southern jungle and take his head.
collect 208
goto 1434 38.20 35.60

step
only Horde
note Return King Bangalash's head to Hemet Nesingwary Jr.
turnin 208
goto 1434 35.70 10.80

step
only Horde
note Hunt Skullsplitter Hunters, Headhunters, and Berserkers in Zul'Mamwe.
kill 586
goto 1434 47.00 43.00

step
only Horde
note Recover Ana'thek's broken armor from the cave in Zul'Mamwe.
collect 586
goto 1434 44.00 44.00

step
only Horde
note Kill Skullsplitter trolls in Ziata'jai, Balia'mah, and Zul'Mamwe and loot their tusks.
collect 209
goto 1434 46.50 40.80

step
only Horde
note Return Ana'thek's broken armor to the Bubbling Cauldron.
turnin 586
goto 1434 32.20 27.80

step
only Horde
note Take The Fate of Yenniku from the Bubbling Cauldron.
after 585 586
accept 588
goto 1434 32.20 27.80

step
only Horde
note Report the cauldron's findings to Kin'weelay.
turnin 588
goto 1434 32.20 27.80

step
only Horde
note Take The Singing Crystals from Kin'weelay.
after 588
accept 589
goto 1434 32.20 27.80

step
only Horde
note Take Grim Message from Nimboya.
accept 2932
goto 1434 32.20 27.70

step
only Horde
note Kill Ironjaw Basilisks in Crystalvein Mine for Pulsing Blue Shards.
collect 589
goto 1434 41.80 49.40

step
only Horde
note Kill Elder Mistvale Gorillas until an Aged Gorilla Sinew drops.
collect 571
goto 1434 31.35 60.70

step
only Horde
note Return the snapjaw skins to Drizzlik.
turnin 577
goto 1434 28.30 77.60

step
only Horde
note Take Excelsior from Drizzlik.
group
after 577
accept 628
goto 1434 28.30 77.60

step
only Horde
note Return the Venture Company crystals to Crank Fizzlebub.
turnin 600
goto 1434 27.10 77.30

step
only Horde
note Return the tusks to Kebok.
turnin 209
goto 1434 27.00 77.00

step
only Horde
note Take Voodoo Dues from MacKinley.
after 607
accept 609
goto 1434 27.80 77.10

step
only Horde
note Take Zanzil's Secret from Crank Fizzlebub.
accept 621
goto 1434 27.10 77.30

step
only Horde
note Take Akiris by the Bundle from Privateer Bloads. The later Theramore bundle is Alliance work.
opens 38
accept 617
goto 1434 26.80 76.40

step
only Horde
note Kill the saltwater crocolisks on the west beach until an elder appears, then kill the elder for its skin.
collect 628
goto 1434 29.00 26.00

step
only Horde
note Return the sinew to Far Seer Mok'thardin.
turnin 571
goto 1434 32.10 29.20

step
only Horde
note Take Mok'thardin's Enchantment's last collection from Far Seer Mok'thardin.
after 571
accept 573
goto 1434 32.10 29.20

step
only Horde
note Return the singing crystals to Kin'weelay.
turnin 589
goto 1434 32.20 27.80

step
only Horde
note Take The Mind's Eye from Kin'weelay.
group
after 589
accept 591
goto 1434 32.20 27.80

step
only Horde
note Kill Mai'Zoth at the eastern ogre mound and take the Mind's Eye.
collect 591
goto 1434 52.80 27.80

step
only Horde
note Return the Mind's Eye to Kin'weelay.
turnin 591
goto 1434 32.20 27.70

step
only Horde
note Take Saving Yenniku from Kin'weelay.
after 591
accept 592
goto 1434 32.20 27.70

step
only Horde
note Kill Jon-Jon the Crow in the Ruins of Jubuwal and loot the golden spyglass.
collect 609
goto 1434 34.90 51.80 Jon-Jon's Golden Spyglass

step
only Horde
note Kill Maury Wilkins in the same Jubuwal ruins and loot the clubbed foot.
collect 609
goto 1434 35.00 51.30 Maury's Clubbed Foot

step
only Horde
note Kill Zanzil's undead at the Ruins of Aboraz and loot the mixtures.
tip Jubuwal also works if Aboraz is crowded.
collect 621
goto 1434 39.90 58.20

step
only Horde
note Kill Chucky Ten Thumbs in the Ruins of Aboraz and loot the huge ring.
collect 609
goto 1434 40.00 58.00 Chucky's Huge Ring

step
only Horde
note Use the Soul Gem on Yenniku. He stands with Zanzil's followers at the Ruins of Aboraz.
quest 592
goto 1434 39.02 58.35

step
only Horde
note Collect Holy Spring Water at the Wellspring on the southern western-coast bluffs.
collect 573
goto 1434 24.40 63.80

step
only Horde
note Hunt Naga Explorers along that same coast.
kill 573
goto 1434 24.40 63.80

step
only Horde
note Kill Naga Explorers on the island northwest of Booty Bay for Akiris Reeds.
collect 617
goto 1434 25.50 63.10

step
only Horde
note Return the voodoo dues to MacKinley.
turnin 609
goto 1434 27.80 77.10

step
only Horde
note Return Zanzil's mixtures to Crank Fizzlebub.
turnin 621
goto 1434 27.10 77.30

step
only Horde
note Return the reeds to Privateer Bloads.
turnin 617
goto 1434 26.80 76.40

step
only Horde
note Return the elder skin to Drizzlik.
turnin 628
goto 1434 28.30 77.60

step
only Horde
note Take Cracking Maury's Foot from MacKinley.
after 609
accept 613
goto 1434 27.80 77.10

step
only Horde
note Kill Mosh'Ogg elites at their mound in the east of Stranglethorn until Maury's key drops. Bring a group.
group
collect 613
goto 1434 50.77 27.72

step
only Horde
note Return Maury's key to MacKinley.
turnin 613
goto 1434 27.80 77.10

step
only Horde
note Take The Bloodsail Buccaneers from First Mate Crazz.
opens 37
accept 595
goto 1434 28.10 76.20

step
only Horde
note Search the cove north of Booty Bay for the Bloodsail Correspondence on the barrels.
quest 595
goto 1434 27.30 69.50

step
only Horde
note Read the Bloodsail Correspondence.
turnin 595
goto 1434 27.30 69.50

step
only Horde
note Take the next part of The Bloodsail Buccaneers from the same letter.
after 595
opens 37
accept 597
goto 1434 27.30 69.50

step
only Horde
note Report the cove findings to First Mate Crazz.
turnin 597
goto 1434 28.10 76.20

step
only Horde
note Take the next part of The Bloodsail Buccaneers from First Mate Crazz.
opens 37
after 597
accept 599
goto 1434 28.10 76.20

step
only Horde
note Deliver the Bloodsail attack report to Fleet Master Seahorn.
turnin 599
goto 1434 27.20 77.00

step
only Horde
note Take the next part of The Bloodsail Buccaneers from Fleet Master Seahorn.
opens 37
after 599
accept 604
goto 1434 27.20 77.00

step
only Horde
note Take Up to Snuff from Deeg after the first Bloodsail reports.
opens 37
after 597
accept 587
goto 1434 26.80 76.80

step
only Horde
note Take Keep An Eye Out from Dizzy One-Eye after those same reports.
opens 37
after 597
accept 576
goto 1434 28.60 75.90

step
only Horde
note Kill Bloodsail Swashbucklers on the Wild Shore south of Booty Bay.
kill 604
goto 1434 27.00 83.00

step
only Horde
note Take the Bloodsail Charts and Orders from the Wild Shore camps or the rowboat.
collect 604
goto 1434 27.00 83.00

step
only Horde
note Kill Bloodsail pirates and loot 15 shares of snuff.
collect 587
goto 1434 27.00 83.00

step
only Horde
note Kill Bloodsail pirates until Dizzy's Eye drops.
collect 576
goto 1434 27.00 83.00

step
only Horde
note Return the charts and orders to Fleet Master Seahorn.
turnin 604
goto 1434 27.20 77.00

step
only Horde
note Return the snuff to Deeg.
turnin 587
goto 1434 26.80 76.80

step
only Horde
note Return Dizzy's Eye.
turnin 576
goto 1434 28.60 75.90

step
only Horde
note Take the hunt for the Bloodsail captains from Fleet Master Seahorn.
group
opens 37
after 604
accept 608
goto 1434 27.20 77.00

step
only Horde
note Find Cortello's Riddle on one of the Bloodsail ships and use it to start the quest.
accept 624
goto 1434 30.00 89.00

step
only Horde
note Kill Captain Stillwater on the eastern Bloodsail ship.
kill 608
goto 1434 33.00 88.00 Captain Stillwater

step
only Horde
note Kill Captain Keelhaul on the western ship of the paired group.
kill 608
goto 1434 29.00 88.00 Captain Keelhaul

step
only Horde
note Kill Fleet Master Firallon on the center ship.
kill 608
goto 1434 30.00 90.00 Fleet Master Firallon

step
only Horde
note Return the Bloodsail leadership hunt to Fleet Master Seahorn.
turnin 608
goto 1434 27.20 77.00

step
only Horde
note Take Whiskey Slim's Lost Grog from Whiskey Slim.
opens 40
accept 580
goto 1434 27.10 77.50

step
only Horde
note Take Dream Dust in the Swamp from Krazek.
optional
after 1115
accept 1116
goto 1434 26.90 77.20

step
only Horde
note Take Galvan's Finest Pupil from Galvan the Ancient.
optional
opens 40
after 2761
accept 2764
goto 1434 50.60 20.50

step
only Horde
note Bloodsail recruitment opposes Booty Bay. Leave Avast Ye alone until the port errands are done.
tip Firallon's work drops Booty Bay standing hard. Leave it unless you mean to switch sides.
confirm
goto 1434 27.20 76.90

step
only Horde
note Kill dragon whelps in the Swamp of Sorrows and loot Dream Dust.
collect 1116
goto 1435 14.20 61.40
also 1435 62.20 41.72
also 1435 83.01 46.00

step
only Horde
note Find the soggy scroll under the first wooden bridge in the Swamp of Sorrows.
quest 624
goto 1435 22.90 48.20

step
only Horde
note Read the soggy scroll.
turnin 624
goto 1435 22.90 48.20

step
only Horde
note Take the next part of Cortello's Riddle from the soggy scroll.
after 624
optional
accept 625
goto 1435 22.90 48.20

step
only Horde
note Find the musty scroll in Bloodfen Burrow in southwest Dustwallow.
quest 625
goto 1445 31.00 66.00

step
only Horde
note Read the musty scroll.
turnin 625
goto 1445 31.00 66.00

step
only Horde
note Take the last part of Cortello's Riddle from the musty scroll.
after 625
optional
accept 626
goto 1445 31.00 66.00

step
only Horde
note Find Cortello's treasure under the Hinterlands falls.
quest 626
goto 1425 80.80 46.80

step
only Horde
note Open Cortello's treasure.
turnin 626
goto 1425 80.80 46.80

step
only Horde
note Pick up the Pupellyverbos Port bottles on the Hinterlands eastern shore.
collect 580
goto 1425 81.70 49.30

step
only Horde
note Kill Witherbark trolls in the Hinterlands and loot their skulls for Nimboya.
collect 2932
goto 1425 23.30 58.80

step
only Horde
note Plant Nimboya's Laden Pike in Zun'watha.
quest 2932
goto 1425 23.41 58.06

step
only Horde
note Return the grim message to Nimboya at Grom'gol.
turnin 2932
goto 1434 32.20 27.70

step
only Horde
note Return the filled gem to Nimboya.
turnin 592
goto 1434 32.20 27.70

step
only Horde
note Return the holy water and naga hunt to Far Seer Mok'thardin.
turnin 573
goto 1434 32.10 29.20

step
only Horde
note Take Report to Rog'mar from Commander Aggro'gosh.
optional
opens 36
accept 95141
goto 1434 32.20 28.90

step
only Horde
note Return the port to Whiskey Slim.
turnin 580
goto 1434 27.10 77.50

step
only Horde
note Return the Dream Dust to Krazek.
turnin 1116
goto 1434 26.90 77.20

step
only Horde
note Deliver Galvan's referral to Trenton Lighthammer in Gadgetzan.
turnin 2764
goto 1446 51.40 28.80

step
only Horde
note Report to Krom'rosh in Riverglades when you next pass that camp.
turnin 95141
goto 2548 59.40 45.80

step
only Horde
note Southern Stranglethorn is done.
tip If Arathi Highlands is still ahead of you, fly to Hammerfall if the path is known, or fly to Tarren Mill and ride south through Hillsbrad.
confirm
]],
})
