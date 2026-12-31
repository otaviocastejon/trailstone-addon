-- Original warrior class quests. Quest IDs, NPC roles, and coordinates are public Forever facts.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "class-warrior-defense",
	text = [[
guide Class quest: the defensive stance
level 10 60
class
only Warrior

step
only Orc Troll Tauren Warrior
note Report to Uzzek at Far Watch Post.
turnin 1505
goto 1413 61.38 21.12

step
only Orc Troll Tauren Warrior
note Take Path of Defense from Uzzek at Far Watch Post, on the Durotar border.
accept 1498
goto 1413 61.38 21.12

step
only Orc Troll Tauren Warrior
note Take 5 singed scales from the lightning lizards of Thunder Ridge in Durotar.
collect 1498
goto 1411 39.24 26.60

step
only Orc Troll Tauren Warrior
note Bring Uzzek the scales and learn the defensive stance.
turnin 1498
goto 1413 61.38 21.12

step
only Orc Troll Tauren Warrior
note Take the way to the smith from Uzzek. A weapon waits at the end.
accept 1502
goto 1413 61.38 21.12

step
only Orc Troll Tauren Warrior
note Find Thun'grim Firegaze in the hills east of The Crossroads.
turnin 1502
goto 1413 57.23 30.34

step
only Orc Troll Tauren Warrior
note Take Forged Steel from Thun'grim Firegaze.
after 1502
accept 1503
goto 1413 57.23 30.34

step
only Orc Troll Tauren Warrior
note Open the stolen iron chest in the quilboar camp.
tip The camp is crowded. Work your way in from the edge.
collect 1503
goto 1413 55.05 26.65

step
only Orc Troll Tauren Warrior
note Bring Thun'grim Firegaze the steel, and choose your weapon.
turnin 1503
goto 1413 57.23 30.34

step
only Undead Warrior
note Report to Deathguard Dillinger in Brill.
turnin 1818
goto 1420 58.20 51.45

step
only Undead Warrior
note Take Ulag the Cleaver from Deathguard Dillinger in Brill.
accept 1819
goto 1420 58.20 51.45

step
only Undead Warrior
note Open the crypt north of Brill, and defeat Ulag the Cleaver.
kill 1819
goto 1420 59.47 48.28

step
only Undead Warrior
note Return to Deathguard Dillinger and learn the defensive stance.
turnin 1819
goto 1420 58.20 51.45

step
only Undead Warrior
note Take Speak with Coleman from Deathguard Dillinger. A weapon waits at the end.
unless 1821
accept 1820
goto 1420 58.20 51.45

step
only Undead Warrior
note Find Coleman Farthing in Brill.
turnin 1820
goto 1420 61.72 52.29

step
only Undead Warrior
note Take Agamand Heirlooms from Coleman Farthing.
accept 1821
goto 1420 61.72 52.29

step
only Undead Warrior
note Take the axe, the dagger, the mace, and the sword from the weapon racks at Agamand Mills.
tip The racks stand in and around the family's houses.
collect 1821
goto 1420 52.66 25.85

step
only Undead Warrior
note Bring Coleman Farthing the four heirlooms.
turnin 1821
goto 1420 61.72 52.29

step
only Undead Warrior
note Ask Coleman Farthing for your weapon.
after 1821
accept 1822
goto 1420 61.72 52.29

step
only Undead Warrior
note Choose your heirloom weapon.
turnin 1822
goto 1420 61.72 52.29

step
only Human Warrior
note Report to Harry Burlguard in Stormwind City.
turnin 1638
goto 1453 77.13 53.26

step
only Human Warrior
note Take Bartleby the Drunk from Harry Burlguard, in the tavern in Old Town in Stormwind City.
accept 1639
goto 1453 77.13 53.26

step
only Human Warrior
note Speak with Bartleby at the bar.
turnin 1639
goto 1453 76.76 52.55

step
only Human Warrior
note Challenge Bartleby. Take Beat Bartleby.
accept 1640
goto 1453 76.76 52.55

step
only Human Warrior
note Beat Bartleby in a fist fight. He gives up before he dies.
kill 1640
goto 1453 76.76 52.55

step
only Human Warrior
note Speak with Bartleby once he gives up.
turnin 1640
goto 1453 76.76 52.55

step
only Human Warrior
note Take Bartleby's Mug.
after 1640
accept 1665
goto 1453 76.76 52.55

step
only Human Warrior
note Bring Harry Burlguard the mug and learn the defensive stance.
turnin 1665
goto 1453 77.13 53.26

step
only Human Warrior
note Take Marshal Haggard from Harry Burlguard. A weapon waits at the end.
after 1665
accept 1666
goto 1453 77.13 53.26

step
only Human Warrior
note Find Marshal Haggard at the eastern logging camp in Elwynn Forest.
turnin 1666
goto 1429 84.61 69.38

step
only Human Warrior
note Take Dead-tooth Jack from Marshal Haggard.
after 1666
accept 1667
goto 1429 84.61 69.38

step
only Human Warrior
note Open Dead-tooth's strongbox in his camp, southeast of here.
collect 1667
goto 1429 89.33 78.88

step
only Human Warrior
note Bring Marshal Haggard his badge, and choose your weapon.
turnin 1667
goto 1429 84.61 69.38

step
only Dwarf Gnome Warrior
note Report to Muren Stormpike in Ironforge.
turnin 1679
goto 1455 70.77 90.27

step
only Dwarf Gnome Warrior
note Take Vejrek from Muren Stormpike in the Military Ward of Ironforge.
accept 1678
goto 1455 70.77 90.27

step
only Dwarf Gnome Warrior
note Defeat Vejrek in the troll camp in southwestern Dun Morogh, and take his head.
collect 1678
goto 1426 27.83 57.96

step
only Dwarf Gnome Warrior
note Return to Muren Stormpike and learn the defensive stance.
turnin 1678
goto 1455 70.77 90.27

step
only Dwarf Gnome Warrior
note Take the way to the smith from Muren Stormpike. A weapon waits at the end.
unless 1681
accept 1680
goto 1455 70.77 90.27

step
only Dwarf Gnome Warrior
note Find Tormus Deepforge at the Great Forge.
turnin 1680
goto 1455 48.64 42.48

step
only Dwarf Gnome Warrior
note Take Ironband's Compound from Tormus Deepforge.
accept 1681
goto 1455 48.64 42.48

step
only Dwarf Gnome Warrior
note Open Ironband's strongbox in the compound in eastern Dun Morogh.
collect 1681
goto 1426 77.96 62.16

step
only Dwarf Gnome Warrior
note Bring Tormus Deepforge the ore.
turnin 1681
goto 1455 48.64 42.48

step
only Dwarf Gnome Warrior
note Ask Tormus Deepforge for your weapon.
after 1681
accept 1682
goto 1455 48.64 42.48

step
only Dwarf Gnome Warrior
note Choose your grey iron weapon.
turnin 1682
goto 1455 48.64 42.48

step
only NightElf Warrior
note Report to Elanaria on the Warrior's Terrace.
turnin 1684
goto 1457 57.30 34.61

step
only NightElf Warrior
note Take Vorlus Vilehoof from Elanaria in Darnassus.
accept 1683
goto 1457 57.30 34.61

step
only NightElf Warrior
note Defeat Vorlus Vilehoof at the moonwell west of the lake in Teldrassil, and take the horn.
collect 1683
goto 1438 47.25 63.60

step
only NightElf Warrior
note Return to Elanaria and learn the defensive stance.
turnin 1683
goto 1457 57.30 34.61

step
only NightElf Warrior
note Take The Shade of Elura from Elanaria. A weapon waits at the end.
accept 1686
goto 1457 57.30 34.61

step
only NightElf Warrior
note Dive off the coast at Auberdine for 8 loads of elunite, and defeat the Shade of Elura.
tip The crates and the shade lie by the sunken ship. Come up for air in time.
collect 1686
goto 1439 31.74 45.96

step
only NightElf Warrior
note Bring Elanaria the ore and the medallion.
turnin 1686
goto 1457 57.30 34.61

step
only NightElf Warrior
note Take Smith Mathiel from Elanaria.
after 1686
accept 1692
goto 1457 57.30 34.61

step
only NightElf Warrior
note Bring the case of elunite to Mathiel.
turnin 1692
goto 1457 59.51 45.38

step
only NightElf Warrior
note Ask Mathiel for your weapon.
after 1692
accept 1693
goto 1457 59.51 45.38

step
only NightElf Warrior
note Choose your elunite weapon.
turnin 1693
goto 1457 59.51 45.38

step
only Skyborne Warrior
note Take The Skybreaker Bulwark from Seena Skybreaker in Valanaar.
accept 94003
goto 2521 59.89 72.87

step
only Skyborne Warrior
note Defeat Zaal Stormshield at the Shrine of Akir, and take the bulwark.
collect 94003
goto 2521 56.63 50.37

step
only Skyborne Warrior
note Bring Seena Skybreaker the bulwark.
turnin 94003
goto 2521 59.89 72.87
]],
})

ns:RegisterGuide({
	id = "class-warrior-berserker",
	text = [[
guide Class quest: the berserker stance
level 30 60
class
only Warrior

step
only Horde Warrior
note Take The Islander from Sorek in Orgrimmar.
accept 1718
goto 1454 80.39 32.38

step
only Alliance Warrior
note Take The Islander from Wu Shen in Stormwind City.
accept 1718
goto 1453 80.55 59.87

step
only Warrior
note Swim to Fray Island, off the coast southeast of Ratchet, and find Klannoc Macleod.
turnin 1718
goto 1413 68.62 49.16

step
only Warrior
note Rest first, then take The Affray. The fights begin when you step into the ring.
after 1718
accept 1719
goto 1413 68.62 49.16

step
only Warrior
note Beat the challengers one after another, and then Big Will.
tip Big Will is level 33. Keep a potion and your longest cooldowns for him.
kill 1719
goto 1413 68.61 48.72

step
only Warrior
note Speak with Klannoc Macleod and learn the berserker stance.
turnin 1719
goto 1413 68.62 49.16
]],
})
