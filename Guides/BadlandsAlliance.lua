-- Original Alliance Badlands guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1418 Badlands, 1432 Loch Modan, 1437 Wetlands, 1445 Dustwallow, 1455 Ironforge, 1417 Arathi, 1434 Stranglethorn.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "badlands-alliance",
	title = "Badlands (Alliance)",
	minLevel = 35,
	maxLevel = 42,
	only = "Alliance",
	next = "shendralas",
	text = [[
# Original Trailstone route for Alliance entering the Badlands.
guide Badlands (Alliance)
level 35 42
fits 37
only Alliance
next shendralas

step
only Alliance
note Take the Theramore boat back to Menethil Harbor.
boat 1437 4.70 63.80
goto 1445 71.70 56.70

step
only Alliance
note Fly to Thelsamar. The Badlands have no Alliance flight path.
fly 1432 33.90 51.00
goto 1437 9.50 59.70

step
only Alliance
note Take Find Agmond from Prospector Ironband at the excavation southeast of Thelsamar.
accept 738
goto 1432 65.90 65.60

step
only Alliance
note Ride south from Thelsamar into the Badlands. Jazzrik repairs by Rigglefuzz on the central rise.
goto 1418 42.50 52.70

step
only Alliance
note Take Study of the Elements: Rock and Coolant Heads Prevail from Lotwil Veriatus.
tip An alchemist can make the Frost Oil. The auction house may have it.
accept 710
accept 713
keep 3829 1 quiet
goto 1418 25.90 44.90

step
only Alliance
note Kill Lesser Rock Elementals west of Lotwil and loot small stone shards.
collect 710
goto 1418 21.00 48.00
also 1418 14.74 41.80

step
only Alliance
note Return the shards to Lotwil Veriatus.
turnin 710
goto 1418 25.90 44.90

step
only Alliance
note Take Study of the Elements: Rock from Lotwil.
after 710
accept 711
goto 1418 25.90 44.90

step
only Alliance
note Kill Rock Elementals along the southern mountains near Mirage Flats and loot large stone slabs.
collect 711
goto 1418 36.00 76.00

step
only Alliance
note Return the slabs to Lotwil Veriatus.
turnin 711
goto 1418 25.90 44.90

step
only Alliance
note Take the next part of Study of the Elements: Rock from Lotwil Veriatus.
after 711
accept 712
goto 1418 25.90 44.90

step
only Alliance
note Kill Greater Rock Elementals southwest of Lotwil and loot the binding bracers.
collect 712
goto 1418 15.02 88.01

step
only Alliance
note Return the bracers and the Frost Oil to Lotwil Veriatus.
turnin 712
turnin 713
goto 1418 25.90 44.90

step
only Alliance
note Take Gyro... What? from Lotwil.
tip An engineer can make the Gyrochronatom. The auction house may have it.
after 713
accept 714
keep 4389 1 quiet
goto 1418 25.90 44.90

step
only Alliance
note Return the Gyrochronatom to Lotwil Veriatus.
turnin 714
goto 1418 25.90 44.90

step
only Alliance
note Take This Is Going to Be Hard from Lotwil Veriatus.
after 712 714
accept 734
goto 1418 25.90 44.20

step
only Alliance
note Speak with Lucien Tosselwrench about the cog.
turnin 734
goto 1418 25.90 44.90

step
only Alliance
note Take the next part of This Is Going to Be Hard from Lucien Tosselwrench.
after 734
accept 777
goto 1418 25.90 44.90

step
only Alliance
note Bring the cog to Lotwil Veriatus.
turnin 777
goto 1418 25.90 44.90

step
only Alliance
note Take the next part of This Is Going to Be Hard from Lotwil Veriatus.
tip Stay for his summon, kill the Fam'retor Guardian, and loot the shackles.
after 777
accept 778
goto 1418 25.90 44.90

step
only Alliance
note Kill the Fam'retor Guardian that Lotwil summons and loot the shackles.
collect 778
goto 1418 25.90 44.90

step
only Alliance
note Return the shackles to Lotwil.
turnin 778
goto 1418 25.90 44.90

step
only Alliance
note Take Barbecued Buzzard Wings from Rigglefuzz.
accept 703
keep 3404 4
goto 1418 42.40 52.70

step
only Alliance
note Kill buzzards on the Badlands flats and loot their wings.
tip Wings drop slowly.
collect 703
goto 1418 16.00 60.00

step
only Alliance
note Return the wings to Rigglefuzz.
turnin 703
goto 1418 42.40 52.70

step
only Alliance
note Take the old helm east of the middle camp for Warug's Conqueror's Crown.
collect 92743
goto 1418 57.10 40.10

step
only Alliance
note Take A Dwarf and His Tools from Prospector Ryedol, south of Hammertoe's Dig Site.
accept 719
goto 1418 53.40 43.40

step
only Alliance
note Take Mirages from Sigrun Ironhew at the same camp.
accept 718
goto 1418 53.80 43.30

step
only Alliance
note Kill Shadowforge dwarves at Hammertoe's Dig Site until the lucky pick drops.
collect 719
goto 1418 53.00 33.00

step
only Alliance
note Take A Sign of Hope from the crumpled map by a table in the dig site's southern tents.
accept 720
goto 1418 53.00 33.80

step
only Alliance
note Return the pick to Ryedol and tell him Hammertoe is alive.
turnin 719
turnin 720
goto 1418 53.40 43.40

step
only Alliance
note Take the next part of A Sign of Hope from Prospector Ryedol.
tip It leads into Uldaman.
after 720
accept 721
goto 1418 53.40 43.40

step
only Alliance
note Find Hammertoe Grez in Uldaman.
turnin 721
goto 1418 37.90 10.59

step
only Alliance
note Take Amulet of Secrets from Hammertoe in Uldaman.
group
after 721
optional
accept 722
goto 1418 37.90 10.59

step
only Alliance
note Kill Magregan Deepshadow, who walks the dig south of Hammertoe, and loot the amulet.
collect 722
goto 1418 39.00 19.70

step
only Alliance
note Bring the amulet back to Hammertoe Grez.
turnin 722
goto 1418 37.90 10.59

step
only Alliance
note Take Prospect of Faith from Hammertoe Grez.
after 722
accept 723
goto 1418 37.90 10.59

step
only Alliance
note Take the supply crate from under a lean-to at Camp Kosh, northeast of the dig site.
collect 718
goto 1418 66.00 22.00

step
only Alliance
note Return the crate to Sigrun Ironhew.
turnin 718
goto 1418 53.80 43.30

step
only Alliance
note Return Hammertoe's amulet to Prospector Ryedol.
turnin 723
goto 1418 53.40 43.20

step
only Alliance
note Take the next part of Prospect of Faith from Prospector Ryedol.
after 723
optional
accept 724
goto 1418 53.40 43.20

step
only Alliance
note Take Scrounging from Sigrun Ironhew.
after 718
accept 733
goto 1418 53.80 43.30

step
only Alliance
note Kill Dustbelcher ogres at Camp Kosh and loot scrap metal.
collect 733
goto 1418 65.00 25.00

step
only Alliance
note Return the scrap to Sigrun Ironhew.
turnin 733
goto 1418 53.80 43.30

step
only Alliance
note Take Fiery Blaze Enchantments from Sigrun Ironhew.
optional
opens 40
accept 706
goto 1418 53.80 43.30

step
only Alliance
note Kill black whelps in Lethlor Ravine until the drake heart drops.
collect 706
goto 1418 79.00 52.00
also 1418 81.03 45.47
also 1418 80.66 37.38

step
only Alliance
note Return the heart to Sigrun.
turnin 706
goto 1418 53.80 43.30

step
only Alliance
note Take Tremors of the Earth from Garek.
opens 40
after 718
accept 732
goto 1418 61.90 54.20

step
only Alliance
note Kill Boss Tho'grun and loot the Sign of the Earth.
tip He walks the southwest of the Badlands with his ogres.
collect 732
goto 1418 12.60 75.50

step
only Alliance
note Bring the Sign of the Earth to Garek.
turnin 732
goto 1418 61.90 54.20

step
only Alliance
note Take the next part of Tremors of the Earth from Garek.
group
opens 40
after 732
accept 717
goto 1418 61.90 54.20

step
only Alliance
note Use the supplied sign at the Diamond, Opal, and Amethyst runestones in Lethlor, then loot both drake bindings.
collect 717
goto 1418 80.00 50.00

step
only Alliance
note Return the bindings to Garek.
turnin 717
goto 1418 61.90 54.20

step
only Alliance
note Search the battered skeleton at Agmond's End, against the east cliff.
tip Ride south past Angor Fortress.
turnin 738
goto 1418 50.60 62.40

step
only Alliance
note Take Murdaloc from the tablet at Agmond's End.
after 738
accept 739
goto 1418 50.60 62.40

step
only Alliance
note Kill Murdaloc and the Stonevault Bonesnappers in the tents south of the skeleton.
kill 739
goto 1418 50.00 66.00

step
only Alliance
note Use the Corroded Black Box to start The Black Box.
accept 708
goto 1418 42.20 53.00

step
only Alliance
note Report Murdaloc to Prospector Ironband in Loch Modan.
turnin 739
goto 1432 65.90 65.60

step
only Alliance
note Take Myzrael's Allies from the Keystone in Arathi.
after 652
accept 653
goto 1417 36.08 58.09

step
only Alliance
note Bring the Keystone's story to Gerrig Bonegrip in Ironforge's Forlorn Cavern.
turnin 653
goto 1455 50.83 5.62

step
only Alliance
note Take Theldurin the Lost from Gerrig Bonegrip.
after 653
accept 687
goto 1455 50.83 5.62

step
only Alliance
note Carry the black box to Pilot Longbeard in Ironforge's Military Ward.
turnin 708
goto 1455 72.73 94.01

step
only Alliance
note Carry Hammertoe's amulet to Historian Karnik in Ironforge.
turnin 724
goto 1455 77.20 11.80

step
only Alliance
note Take Passing Word of a Threat from Historian Karnik.
after 724
accept 725
goto 1455 77.20 11.80

step
only Alliance
note Deliver Karnik's sealed note to Advisor Belgrum.
turnin 725
goto 1455 77.20 10.00

step
only Alliance
note Take the next part of Passing Word of a Threat from Advisor Belgrum.
after 725
accept 726
goto 1455 77.34 9.71

step
only Alliance
note Return Belgrum's reply to Historian Karnik.
turnin 726
goto 1455 77.20 11.80

step
only Alliance
note Take An Ambassador of Evil from Historian Karnik.
group
after 726
accept 762
goto 1455 77.20 11.80

step
only Alliance
note Kill Ambassador Infernus in Angor Fortress and loot his bracer.
collect 762
goto 1418 42.10 28.90

step
only Alliance
note Find Theldurin in the southern Badlands.
turnin 687
goto 1418 51.22 76.78

step
only Alliance
note Take The Lost Fragments from Theldurin the Lost.
after 687
accept 692
goto 1418 51.40 76.90

step
only Alliance
note Kill enraged elementals and loot the torn, crumpled, and singed fragments.
collect 692
goto 1418 53.80 81.79

step
only Alliance
note Return the fragments to Theldurin the Lost.
turnin 692
goto 1418 51.40 76.90

step
only Alliance
note Take Summoning the Princess from Theldurin.
group
after 692
accept 656
goto 1418 51.40 76.90

step
only Alliance
note Use the scroll at the Shards of Myzrael in Arathi, defeat the princess, and bind her shackles to the shards.
quest 656
goto 1417 62.50 33.80

step
only Alliance
note Speak to the Shards of Myzrael once the princess is bound.
turnin 656
goto 1417 62.50 33.80

step
only Alliance
note Take To Ironforge for Yagyin's Digest from Theldurin the Lost.
optional
after 709
accept 727
goto 1418 51.40 76.90

step
only Alliance
note Take Pearl Diving from Rigglefuzz.
accept 705
goto 1418 42.20 53.00

step
only Alliance
note Return Ambassador Infernus's bracer to Advisor Belgrum in Ironforge.
turnin 762
goto 1455 77.20 10.00

step
only Alliance
note Show the sigil to Gerrig Bonegrip in Ironforge.
turnin 727
goto 1455 50.80 5.60

step
only Alliance
note Take The Star, the Hand and the Heart from Gerrig Bonegrip.
after 727
accept 735
goto 1455 50.80 5.60

step
only Alliance
note Kill Grel'borg the Miser in Alterac and loot the Star of Xil'yeh. He is an elite.
group
collect 735
goto 1416 35.58 54.42 Star of Xil'yeh

step
only Alliance
note Kill Mogh the Undying in Stranglethorn and loot the Legacy Heart. He is an elite.
group
collect 735
goto 1434 47.74 44.25 Legacy Heart

step
only Alliance
note Open the clams at Stranglethorn's Vile Reef and take nine blue pearls.
collect 705
goto 1434 26.80 30.80

step
only Alliance
note Kill Dagun the Ravenous in Dustwallow Marsh and loot the Hand of Dagun. He is an elite.
group
collect 735
goto 1445 59.71 10.06 Hand of Dagun

step
only Alliance
note Return the relics to Gerrig.
turnin 735
goto 1455 50.80 5.60

step
only Alliance
note Take Forbidden Knowledge from Gerrig Bonegrip.
after 735
accept 737
goto 1455 50.80 5.60

step
only Alliance
note Carry Yagyin's Digest back to Theldurin in the southern Badlands.
turnin 737
goto 1418 51.40 76.80

step
only Alliance
note Return the pearls to Rigglefuzz.
turnin 705
goto 1418 42.20 53.00

step
only Alliance
note Take Liquid Stone and Stone Is Better than Cloth from Lucien Tosselwrench.
tip He trades for a healing potion with a lesser invisibility potion, and for patterned bronze bracers.
accept 715
keep 929 1
keep 3823 1 quiet
accept 716
goto 1418 25.80 44.40

step
only Alliance
note Get a healing potion and a lesser invisibility potion for Lucien.
collect 715
goto 1418 25.80 44.40

step
only Alliance
note Get patterned bronze bracers for Lucien.
collect 716
goto 1418 25.80 44.40

step
only Alliance
note Return Lucien's trades.
turnin 715
turnin 716
goto 1418 25.80 44.40

step
only Alliance
note The Badlands are done. Shen'dralas, south of Desolace, is next.
tip Fly to Menethil Harbor, take the boat to Theramore, then fly to Nijel's Point.
confirm
]],
})
