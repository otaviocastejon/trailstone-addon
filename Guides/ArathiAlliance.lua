-- Original Alliance Arathi guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1417 Arathi Highlands, 1437 Wetlands, 1445 Dustwallow Marsh, 1453 Stormwind, 2548 Riverglades.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "arathi-alliance",
	title = "Arathi Highlands (Alliance)",
	minLevel = 35,
	maxLevel = 42,
	only = "Alliance",
	next = "dustwallow-alliance",
	text = [[
# Original Trailstone route for Alliance entering Arathi Highlands.
guide Arathi Highlands (Alliance)
level 35 42
fits 36
only Alliance
next dustwallow-alliance

step
only Alliance
note From Southshore, take the east road into Arathi. Refuge Pointe is the Alliance hub.
tip Refuge Pointe has a flight path and repair. Bind in Southshore, since Arathi has no inn.
goto 1417 45.80 47.60

step
only Alliance
note Learn the Refuge Pointe flight path from Cedrik Prose.
path
goto 1417 45.80 46.10

step
only Alliance
note Give Rhag's plea to Captain Nials.
turnin 634
goto 1417 45.80 47.60

step
only Alliance
note Take Northfold Manor from Captain Nials.
accept 681
goto 1417 45.80 47.60

step
only Alliance
note Take Worth Its Weight in Gold from Apprentice Kryten.
accept 691
goto 1417 46.00 47.80

step
only Alliance
note Take WANTED: Marez Cowl and WANTED: Otto and Falconcrest from the wanted board.
group
accept 684
accept 685
goto 1417 46.00 47.60

step
only Alliance
note Kill Syndicate highwaymen and mercenaries at Northfold Manor, northeast of Stromgarde.
tip Highwaymen stealth along the road and farm.
kill 681
goto 1417 32.00 30.00

step
only Alliance
note Report Northfold to Captain Nials.
turnin 681
goto 1417 45.80 47.60

step
only Alliance
note Take Stromgarde Badges from Captain Nials.
after 681
accept 682
goto 1417 45.80 47.60

step
only Alliance
note Kill Witherbark trolls around the village lake southeast of Refuge Pointe for tusks and medicine pouches.
collect 691
goto 1417 66.00 64.00 Witherbark Tusk, Witherbark Medicine Pouch

step
only Alliance
note Kill shadow hunters in the cave south of the Witherbark lake until the knife drops.
collect 691
goto 1417 68.00 75.00 Shadow Hunter Knife

step
only Alliance
note Return Kryten's reagents to Refuge Pointe.
turnin 691
goto 1417 46.00 47.80

step
only Alliance
note Take Wand over Fist from Skuerto.
after 691
accept 693
goto 1417 46.00 47.80

step
only Alliance
note Kill Syndicate inside Stromgarde Keep and loot Stromgarde Badges.
tip They are elite, so bring a group.
group
collect 682
goto 1417 26.00 59.00

step
only Alliance
note Return the badges to Captain Nials.
turnin 682
goto 1417 45.80 47.60

step
only Alliance
note Kill Marez Cowl in Stromgarde's mage quarter and loot her head.
collect 684
goto 1417 29.00 62.50

step
only Alliance
note Kill Otto and Lord Falconcrest deeper in the keep and loot their heads.
collect 685
goto 1417 26.00 65.00

step
only Alliance
note Return both bounties to Captain Nials.
turnin 684
turnin 685
goto 1417 45.80 47.60

step
only Alliance
note Take Ground to Keep from Groundskeeper Lomar.
group
accept 92867
goto 1417 27.00 57.00

step
only Alliance
note Kill Boulderfist Maulers, Syndicate Conjurors, Syndicate Prowlers, and Witherbark Berserkers in the keep.
kill 92867
goto 1417 25.70 63.30

step
only Alliance
note Return to Lomar.
turnin 92867
goto 1417 27.00 57.00

step
only Alliance
note Take Dutiful Steps from Caretaker Alaric in the Stromgarde crypt.
accept 92872
goto 1417 29.00 59.70

step
only Alliance
note Throw the pouch of tomb dust into the Great Sea from the cliff behind the keep.
quest 92872
goto 1417 19.80 71.30

step
only Alliance
note Report back to Alaric.
turnin 92872
goto 1417 29.00 59.70

step
only Alliance
note Kill Kor'gresh Coldrage in Boulderfist Hall, east of the Thandol Span, and loot Trelane's wand.
collect 693
goto 1417 54.00 81.00

step
only Alliance
note Return the wand to Skuerto.
turnin 693
goto 1417 46.00 47.80

step
only Alliance
note Take Trelane's Defenses from Skuerto.
group
after 693
accept 694
goto 1417 46.00 47.80

step
only Alliance
note Kill Boulderfist shamans until the azure agate drops.
collect 694
goto 1417 21.55 68.36

step
only Alliance
note Bring the agate to Kryten. He enchants it for the tower.
turnin 694
goto 1417 46.00 47.80

step
only Alliance
note Take An Apprentice's Enchantment from Apprentice Kryten.
tip He stands beside Skuerto.
after 694
accept 695
goto 1417 46.00 47.80

step
only Alliance
note Return the enchanted agate to Skuerto.
turnin 695
goto 1417 46.00 47.80

step
only Alliance
note Take Attack on the Tower from Skuerto.
after 695
accept 696
goto 1417 46.00 47.80

step
only Alliance
note Loot the phylactery, the orb, and the agate from the three chests by the tower in the west.
collect 696
goto 1417 18.18 68.14

step
only Alliance
note Return the relics to Skuerto.
turnin 696
goto 1417 46.00 47.80

step
only Alliance
note Take Malin's Request from Skuerto.
after 696
optional
accept 697
goto 1417 46.00 47.80

step
only Alliance
note Use the Pendant of Myzrael in your bags to start Crystal in the Mountains.
drop 4614
accept 635

step
only Alliance
note Hand the pendant to the Shards of Myzrael.
turnin 635
goto 1417 62.50 33.80

step
only Alliance
note Take The Princess Trapped from the Shards of Myzrael.
accept 642
goto 1417 62.50 33.80

step
only Alliance
note Kill Drywhisker kobolds in the eastern gorge and loot 12 motes of Myzrael.
collect 642
goto 1417 80.00 40.00

step
only Alliance
note Lay the motes on the Iridescent Shards at the end of the gorge.
turnin 642
goto 1417 84.30 30.90

step
only Alliance
note Take Stones of Binding from the same shards.
after 642
accept 651
goto 1417 84.30 30.90

step
only Alliance
note Collect a key from each outer binding stone, then take all three to the inner stone.
collect 651
goto 1417 25.46 30.11 Burning Key
also 1417 66.70 29.72 Cresting Key
also 1417 52.04 50.73 Thundering Key
each

step
only Alliance
note Bring the three keys to the inner stone in the west.
turnin 651
goto 1417 36.20 57.50

step
only Alliance
note Take Breaking the Keystone from the inner stone.
tip Fozruk, an elite giant who walks Arathi, holds the Rod of Order.
group
after 651
accept 652
goto 1417 36.20 57.50

step
only Alliance
note Kill Fozruk and loot the Rod of Order.
collect 652
goto 1417 63.90 30.00

step
only Alliance
note Use the rod on the Keystone.
turnin 652
goto 1417 36.10 58.10

step
only Alliance
note Take Myzrael's Allies from the Keystone.
tip It goes to Gerrig Bonegrip in Ironforge. Hold it for the Badlands visit.
after 652
accept 653
goto 1417 36.20 58.00

step
only Alliance
note Take Land Ho! from Lolo the Lookout above Faldir's Cove, on the southwest coast.
accept 663
goto 1417 31.80 82.70

step
only Alliance
note Climb down and speak with Shakes O'Breen.
turnin 663
goto 1417 32.30 81.40

step
only Alliance
note Take Deep Sea Salvage from First Mate Nilzlix.
after 663
accept 662
goto 1417 32.80 81.30

step
only Alliance
note Take Drowned Sorrows from Captain Steelgut.
after 663
optional
accept 664
goto 1417 32.30 81.40

step
only Alliance
note Take the charts and logs from both sunken ships.
tip Daggerspine naga patrol the water.
collect 662
goto 1417 23.00 85.00

step
only Alliance
note Kill Daggerspine raiders and sorceresses around the wrecks.
kill 664
goto 1417 23.00 85.00

step
only Alliance
note Return the salvage and the naga hunt to the cove.
turnin 662
turnin 664
goto 1417 32.80 81.50

step
only Alliance
note Take Sunken Treasure from Professor Phizzlethorpe and protect him while he works.
after 663
accept 665
goto 1417 33.90 80.50

step
only Alliance
note Report to Doctor Draxlegauge in the cove.
turnin 665
goto 1417 33.90 80.50

step
only Alliance
note Take the elven-gem dive from Doctor Draxlegauge.
after 665
accept 666
goto 1417 33.90 80.50

step
only Alliance
note Wear the goggles and find ten elven gems on the sea floor.
collect 666
goto 1417 23.00 88.00

step
only Alliance
note Return the gems to Doctor Draxlegauge.
turnin 666
goto 1417 33.90 80.50

step
only Alliance
note Take the packed gems for Shakes from Draxlegauge.
after 666
accept 668
goto 1417 33.90 80.50

step
only Alliance
note Take the packed gems to Shakes.
turnin 668
goto 1417 32.30 81.40

step
only Alliance
note Take Sunken Treasure from Shakes O'Breen.
after 668
accept 669
goto 1417 32.30 81.40

step
only Alliance
note Take The Riverglades Report from Captain Nials.
tip The report goes to Farholde Keep in the Riverglades. Hold it until you are ready for that map.
opens 36
accept 95315
goto 1417 45.80 47.60

step
only Alliance
note Arathi is done. Dustwallow Marsh is the next Alliance map.
tip Fly to Menethil Harbor and take the south-pier boat to Theramore. Train in Stormwind or Ironforge if skills are waiting.
confirm
]],
})
