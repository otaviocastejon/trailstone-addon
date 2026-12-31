-- Original Horde Arathi guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1417 Arathi Highlands, 1424 Hillsbrad Foothills, 2548 Riverglades.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "arathi-horde",
	title = "Arathi Highlands (Horde)",
	minLevel = 35,
	maxLevel = 42,
	only = "Horde",
	next = "badlands-horde",
	text = [[
# Original Trailstone route for Horde entering Arathi Highlands.
guide Arathi Highlands (Horde)
level 35 42
only Horde
next badlands-horde

step
only Horde
note Fly to Tarren Mill if you are not already in Hillsbrad.
fly 1424 60.20 18.60
goto 1424 60.20 18.60

step
only Horde
note Take The Hammer May Fall from Tallow in Tarren Mill.
accept 676
unless 677
goto 1424 61.80 19.70

step
only Horde
note Ride east from Tarren Mill into Arathi. The Boulderfist cave sits northeast of Stromgarde.
goto 1417 34.00 44.00

step
only Horde
note Kill Boulderfist Ogres outside the cave and Boulderfist Enforcers inside it.
kill 676
goto 1417 34.00 44.00

step
only Horde
note Make the Hammerfall inn, on the east rise, your home and learn the flight path.
goto 1417 73.80 32.50

step
only Horde
note Report the ogres to Drum Fel on the platform by the inn.
turnin 676
goto 1417 74.00 33.80

step
only Horde
note Take Call to Arms from Drum Fel.
accept 677
goto 1417 74.00 33.80

step
only Horde
note Take Hammerfall from Gor'mul, southeast of the inn.
accept 655
goto 1417 72.64 33.93

step
only Horde
note Tell Tor'gan about Gor'mul.
turnin 655
goto 1417 74.70 36.40

step
only Horde
note Take Raising Spirits from Tor'gan.
after 655
accept 672
goto 1417 74.70 36.40

step
only Horde
note Take Silky Sutures from Doctor Gregory Victor.
accept 97539
goto 1417 73.40 36.80

step
only Horde
note Take Sigil of Strom from Zengu.
group
accept 639
goto 1417 73.00 32.70

step
only Horde
note Kill Highland Striders and Thrashers west and south of Hammerfall and loot their eyes.
collect 672
goto 1417 64.00 40.00

step
only Horde
note Return the raptor eyes to Tor'gan.
turnin 672
goto 1417 74.70 36.40

step
only Horde
note Take the Raptor Talon Amulet from Tor'gan for Gor'mul.
after 672
accept 674
goto 1417 74.70 36.40

step
only Horde
note Give the Raptor Talon Amulet to Gor'mul.
turnin 674
goto 1417 72.64 33.93

step
only Horde
note Take the next part of Raising Spirits from Gor'mul.
after 674
accept 675
goto 1417 72.64 33.93

step
only Horde
note Take Gor'mul's answer to Tor'gan.
turnin 675
goto 1417 74.70 36.40

step
only Horde
note Take Guile of the Raptor from Tor'gan.
after 675
accept 701
goto 1417 74.70 36.40

step
only Horde
note Take Foul Magics from Tor'gan.
accept 671
goto 1417 74.70 36.40

step
only Horde
note Kill Witherbark Axe Throwers, Headhunters, and Witch Doctors in the village south of Hammerfall.
kill 677
goto 1417 66.00 64.00 Witherbark Witch Doctor, Witherbark Axe Thrower, Witherbark Headhunter
also 1417 71.56 67.11 Witherbark Witch Doctor, Witherbark Axe Thrower, Witherbark Headhunter
also 1417 64.73 71.64 Witherbark Witch Doctor, Witherbark Axe Thrower, Witherbark Headhunter

step
only Horde
note Loot a mallet from the Witherbark trolls, strike the cave gong with it, and kill the Goliath for his wristguards.
group
accept 92707
via 1417 68.32 75.18 Witherbark cave
goto 1417 69.00 81.00

step
only Horde
note Report the Witherbark fight and the wristguards to Drum Fel.
turnin 677
turnin 92707
goto 1417 74.00 33.80

step
only Horde
note Take the next Call to Arms from Drum Fel.
after 677
accept 678
goto 1417 74.00 33.80

step
only Horde
note Kill Boulderfist Brutes and Magi in the camps southwest of Hammerfall, toward the dwarven bridge.
kill 678
goto 1417 54.00 72.00

step
only Horde
note Report the brutes to Drum Fel.
turnin 678
goto 1417 74.00 33.80

step
only Horde
note Take Call to Arms's Stromgarde shaman hunt from Drum Fel.
group
after 678
accept 679
goto 1417 74.00 33.80

step
only Horde
note Take The Real Threat from Korin Fel.
group
after 678
accept 680
goto 1417 74.04 33.07

step
only Horde
note Kill Highland Fleshstalkers south of Hammerfall and loot their hearts.
tip The hearts drop slowly.
collect 701
goto 1417 51.00 70.00
also 1417 46.84 78.73

step
only Horde
note Kill plains creepers and loot their surgical silk.
tip Giant creepers help if the smaller ones run dry.
collect 97539
goto 1417 54.20 44.10
also 1417 45.71 34.81

step
only Horde
note Return the silk to Doctor Gregory Victor.
turnin 97539
goto 1417 73.40 36.80

step
only Horde
note Take Ward Restocking from Doctor Victor.
after 97539
optional
accept 92519
goto 1417 73.40 36.80

step
only Horde
note Take the packaged tonics from the wooden case at Go'Shek Farm.
tip The case is on the bench by the mailbox or inside the house.
collect 92519
goto 1417 60.30 58.90

step
only Horde
note Return the tonics to Doctor Victor.
turnin 92519
goto 1417 73.40 36.80

step
only Horde
note Kill Syndicate at Northfold Manor and loot bloodstone amulets.
collect 671
goto 1417 32.00 30.00

step
only Horde
note Return the hearts and amulets to Tor'gan.
turnin 701
turnin 671
goto 1417 74.70 36.40

step
only Horde
note Take Tor'gan's orb for Gor'mul.
after 701
accept 702
goto 1417 74.70 36.40

step
only Horde
note Take the next part of Foul Magics from Tor'gan.
group
after 671
optional
accept 673
goto 1417 74.70 36.40

step
only Horde
note Give Tor'gan's orb to Gor'mul.
turnin 702
goto 1417 72.64 33.93

step
only Horde
note Take the next part of Guile of the Raptor from Gor'mul.
after 702
accept 847
goto 1417 72.64 33.93

step
only Horde
note Report Gor'mul to Tor'gan.
turnin 847
goto 1417 74.70 36.40

step
only Horde
note Kill Boulderfist Shamans and Lords in Stromgarde's ruins.
tip They are elite, and so are Or'Kalar and Marez Cowl.
kill 679
goto 1417 24.00 64.00 Boulderfist Lord, Boulderfist Shaman
also 1417 19.22 67.66 Boulderfist Lord, Boulderfist Shaman

step
only Horde
note Kill Or'Kalar for his head and Marez Cowl for her befouled orb.
collect 680
collect 673
goto 1417 29.00 62.50 Befouled Bloodstone Orb
also 1417 18.59 66.41 Or'Kalar's Head

step
only Horde
note Return Call to Arms to Drum Fel.
turnin 679
goto 1417 74.24 33.92

step
only Horde
note Tell Korin Fel what the keep is hiding.
turnin 680
goto 1417 74.04 33.07

step
only Horde
note Return Foul Magics to Tor'gan.
turnin 673
goto 1417 74.72 36.29

step
only Horde
note Kill Syndicate in Stromgarde until the Sigil of Strom drops.
collect 639
goto 1417 26.00 62.00

step
only Horde
note Return the sigil to Zengu.
turnin 639
goto 1417 73.00 32.70

step
only Horde
note Take The Broken Sigil from Zengu.
group
after 639
optional
accept 640
goto 1417 73.00 32.70

step
only Horde
note Kill the defenders of Stromgarde and loot eleven sigil fragments.
collect 640
goto 1417 26.00 60.00

step
only Horde
note Take the fragments to Tor'gan.
turnin 640
goto 1417 74.70 36.40

step
only Horde
note Take the repaired Sigil of Thoradin from Tor'gan.
after 640
accept 641
goto 1417 74.70 36.40

step
only Horde
note Return Sigil of Thoradin to Zengu.
turnin 641
goto 1417 73.00 32.70

step
only Horde
note Take Sigil of Arathor from Zengu.
group
after 641
accept 643
goto 1417 73.00 32.70

step
only Horde
note Kill Lieutenant Valorcall, who rides with the Stromgarde cavalry, and loot the sigil.
collect 643
goto 1417 33.47 52.08

step
only Horde
note Return Sigil of Arathor to Zengu.
turnin 643
goto 1417 73.00 32.70

step
only Horde
note Take Sigil of Trollbane from Zengu.
after 643
accept 644
goto 1417 73.00 32.70

step
only Horde
note Kill Prince Galen Trollbane in the chapel with your group and loot his sigil.
group
collect 644
goto 1417 29.60 63.00

step
only Horde
note Return Sigil of Trollbane to Zengu.
turnin 644
goto 1417 73.00 32.70

step
only Horde
note Take Trol'kalar from Zengu.
after 644
accept 645
goto 1417 73.00 32.70

step
only Horde
note Open Trollbane's Tomb behind the chapel for the sheathed sword.
turnin 645
goto 1417 28.90 59.60

step
only Horde
note Take the next part of Trol'kalar from the tomb.
after 645
accept 646
goto 1417 28.90 59.60

step
only Horde
note Return Trol'kalar to Zengu.
turnin 646
goto 1417 73.00 32.70

step
only Horde
note Use the Pendant of Myzrael in your bags to start Crystal in the Mountains.
drop 4614
accept 635

step
only Horde
note Hand the pendant to the Shards of Myzrael.
turnin 635
goto 1417 62.50 33.80

step
only Horde
note Take The Princess Trapped from the Shards of Myzrael.
accept 642
goto 1417 62.50 33.80

step
only Horde
note Kill Drywhisker kobolds in the eastern gorge and loot 12 motes of Myzrael.
collect 642
goto 1417 80.00 40.00

step
only Horde
note Lay the motes on the Iridescent Shards at the end of the gorge.
turnin 642
goto 1417 84.30 30.90

step
only Horde
note Take Stones of Binding from the same shards.
after 642
accept 651
goto 1417 84.30 30.90

step
only Horde
note Collect a key from each outer stone of binding.
collect 651
goto 1417 66.70 29.72 Cresting Key
also 1417 52.04 50.73 Thundering Key
also 1417 25.46 30.11 Burning Key
each

step
only Horde
note Bring the three keys to the inner stone in the west.
turnin 651
goto 1417 36.20 57.50

step
only Horde
note Take Breaking the Keystone from the inner stone.
tip Fozruk, an elite giant who walks the highlands with guards, holds the rod.
after 651
accept 652
group
goto 1417 36.20 57.50

step
only Horde
note Kill Fozruk and loot the Rod of Order.
collect 652
goto 1417 63.90 30.00

step
only Horde
note Open the Keystone with the rod.
turnin 652
goto 1417 36.10 58.10

step
only Horde
note Take Myzrael's Allies from the Keystone.
tip It goes to Zaruk in Hammerfall.
after 652
accept 688
goto 1417 36.20 58.00

step
only Horde
note Take Land Ho! from Lolo the Lookout above Faldir's Cove, on the southwest coast.
tip The pirates there trade with both factions.
accept 663
goto 1417 31.80 82.70

step
only Horde
note Climb down to Shakes O'Breen.
turnin 663
goto 1417 32.30 81.40

step
only Horde
note Take Deep Sea Salvage from First Mate Nilzlix.
after 663
accept 662
goto 1417 32.80 81.30

step
only Horde
note Take Drowned Sorrows from Captain Steelgut.
after 663
optional
accept 664
goto 1417 32.30 81.40

step
only Horde
note Dive to the wrecks southwest of the cove and take the charts and logs from both ships.
tip Naga guard the wrecks.
collect 662
goto 1417 23.00 85.00

step
only Horde
note Kill Daggerspine raiders and sorceresses around the wrecks.
kill 664
goto 1417 23.00 85.00

step
only Horde
note Bring the cargo to Nilzlix.
turnin 662
goto 1417 32.80 81.50

step
only Horde
note Report the naga to Captain Steelgut.
turnin 664
goto 1417 32.30 81.40

step
only Horde
note Take Sunken Treasure from Professor Phizzlethorpe and guard him while he works.
after 663
accept 665
goto 1417 33.90 80.50

step
only Horde
note Stay by the professor until he is done.
quest 665
goto 1417 33.90 80.50

step
only Horde
note Tell Doctor Draxlegauge that the professor is safe.
turnin 665
goto 1417 33.90 80.50

step
only Horde
note Take the next part of Sunken Treasure from Doctor Draxlegauge.
after 665
accept 666
goto 1417 33.90 80.50

step
only Horde
note Wear the goggles and pick up 10 elven gems on the sea floor.
collect 666
goto 1417 23.00 88.00

step
only Horde
note Bring the gems to Draxlegauge.
turnin 666
goto 1417 33.90 80.50

step
only Horde
note Take the next part of Sunken Treasure from Doctor Draxlegauge.
after 666
accept 668
goto 1417 33.90 80.50

step
only Horde
note Hand the gems to Shakes O'Breen.
turnin 668
goto 1417 32.30 81.40

step
only Horde
note Take Sunken Treasure from Shakes O'Breen. It ends in Booty Bay, on a later visit.
after 668
accept 669
goto 1417 32.30 81.40

step
only Horde
note Take Finding Tan'jani from Tor'gan.
tip Tan'jani, his brother, is at Rog'mar in the Riverglades.
opens 36
accept 95143
goto 1417 74.70 36.40

step
only Horde
note Arathi is done. The Badlands are the next Horde map.
tip Fly to Kargath if the path is known, or ride south through the Wetlands and Loch Modan. Train in Orgrimmar or Undercity if skills are waiting.
confirm
]],
})
