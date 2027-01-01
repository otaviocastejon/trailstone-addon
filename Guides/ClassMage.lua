-- Original mage class quests. Quest IDs, NPC roles, and coordinates are public Forever facts.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "class-mage-first",
	text = [[
guide Class quest: a mage's errand
level 10 60
class
only Mage

step
only Human Mage
note Report to Jennea Cannon in the Wizard's Sanctum.
turnin 1860
goto 1453 49.56 85.80

step
only Human Mage
note Take Mirror Lake from Jennea Cannon in Stormwind City.
accept 1861
goto 1453 49.56 85.80

step
only Human Mage
note Take a sample at the waterfall at Mirror Lake in Elwynn Forest.
collect 1861
goto 1429 28.57 61.39

step
only Human Mage
note Bring Jennea Cannon the sample.
turnin 1861
goto 1453 49.56 85.80

step
only Gnome Mage
note Report to Bink in the Mystic Ward.
turnin 1879
goto 1455 27.25 8.30

step
only Gnome Mage
note Take Mage-tastic Gizmonitor from Bink in Ironforge.
accept 1880
goto 1455 27.25 8.30

step
only Gnome Mage
note Open Bink's toolbox near Gnomeregan in Dun Morogh.
collect 1880
goto 1426 27.72 36.42

step
only Gnome Mage
note Bring Bink the gizmo.
turnin 1880
goto 1455 27.25 8.30

step
only Orc Troll Mage
note Report to Un'Thuwa in Sen'jin Village.
turnin 1883
goto 1411 56.31 75.11

step
only Orc Troll Mage
note Take Ju-Ju Heaps from Un'Thuwa in Sen'jin Village.
accept 1884
goto 1411 56.31 75.11

step
only Orc Troll Mage
note Destroy 4 Ju-Ju Heaps on the Echo Isles.
collect 1884
goto 1411 68.53 84.18

step
only Orc Troll Mage
note Return to Un'Thuwa.
turnin 1884
goto 1411 56.31 75.11

step
only Undead Mage
note Report to Anastasia Hartwell in the Magic Quarter.
turnin 1881
goto 1458 85.14 10.03

step
only Undead Mage
note Take The Balnir Farmstead from Anastasia Hartwell in Undercity.
accept 1882
goto 1458 85.14 10.03

step
only Undead Mage
note Pick snapdragons at the Balnir Farmstead in eastern Tirisfal Glades.
collect 1882
goto 1420 77.58 61.76

step
only Undead Mage
note Bring Anastasia Hartwell the flowers.
turnin 1882
goto 1458 85.14 10.03

step
only Alliance Skyborne Mage
note Take Speak with Belann from Anathamaas Aetherwind.
accept 93791
goto 2521 65.91 80.57

step
only Alliance Skyborne Mage
note Find Belann Windwood in Valanaar.
turnin 93791
goto 2521 62.89 77.44

step
only Alliance Skyborne Mage
note Take Boughs in the Wind from Belann Windwood.
after 93791
accept 93797
goto 2521 62.89 77.44

step
only Alliance Skyborne Mage
note Pick up a wind-infused bough in the highlands west of Valanaar.
collect 93797
goto 2521 48.37 67.48

step
only Alliance Skyborne Mage
note Bring Belann Windwood the bough.
turnin 93797
goto 2521 62.89 77.44
]],
})

ns:RegisterGuide({
	id = "class-mage-robe",
	text = [[
guide Class quest: a robe of your own
level 15 60
class
only Mage

step
only Human Gnome Mage
note Report to Jennea Cannon in the Wizard's Sanctum.
turnin 1919
goto 1453 49.56 85.80

step
only Human Gnome Mage
note Take Investigate the Blue Recluse from Jennea Cannon in Stormwind City.
tip Pick up the chest of coffers and the cantation behind her before you go.
accept 1920
goto 1453 49.56 85.80

step
only Human Gnome Mage
note Fight rift spawn in the cellar of the Blue Recluse, and catch 3 of them in coffers.
tip Read the cantation to see them. Weaken one, then use a coffer on it.
collect 1920
goto 1453 51.30 93.33

step
only Human Gnome Mage
note Bring Jennea Cannon the 3 filled coffers.
turnin 1920
goto 1453 49.56 85.80

step
only Human Gnome Mage
note Take Gathering Materials from Jennea Cannon.
after 1920
accept 1921
keep 2589 10
goto 1453 49.56 85.80

step
only Human Gnome Mage
note Take 6 rift gems from the crates in northern Loch Modan, and bring 10 linen cloth.
collect 1921
goto 1432 34.90 23.44

step
only Human Gnome Mage
note Bring everything to Wynne Larson, the robe seller by the tower.
turnin 1921
goto 1453 51.84 83.51

step
only Human Gnome Mage
note Ask Wynne Larson for the robe.
after 1921
accept 1941
goto 1453 51.84 83.51

step
only Human Gnome Mage
note Put on your new robe.
turnin 1941
goto 1453 51.84 83.51

step
only Orc Undead Troll Mage
note Report to Anastasia Hartwell in the Magic Quarter.
turnin 1959
goto 1458 85.14 10.03

step
only Orc Undead Troll Mage
note Take Investigate the Alchemist Shop from Anastasia Hartwell in Undercity.
tip Pick up the chest of coffers and the cantation behind her before you go.
accept 1960
goto 1458 85.14 10.03

step
only Orc Undead Troll Mage
note Fight rift spawn in the Apothecarium, and catch 3 of them in coffers.
tip Read the cantation to see them. Weaken one, then use a coffer on it.
collect 1960
goto 1458 53.29 74.56

step
only Orc Undead Troll Mage
note Bring Anastasia Hartwell the 3 filled coffers.
turnin 1960
goto 1458 85.14 10.03

step
only Orc Undead Troll Mage
note Take Gathering Materials from Anastasia Hartwell.
after 1960
accept 1961
keep 2589 10
goto 1458 85.14 10.03

step
only Orc Undead Troll Mage
note Take 6 mana gems from the Dalaran mages around Ambermill, and bring 10 linen cloth.
collect 1961
goto 1421 61.30 62.56

step
only Orc Undead Troll Mage
note Bring everything to Josef Gregorian in Undercity.
turnin 1961
goto 1458 70.76 30.69

step
only Orc Undead Troll Mage
note Ask Josef Gregorian for the robe.
after 1961
accept 1962
goto 1458 70.76 30.69

step
only Orc Undead Troll Mage
note Put on your new robe.
turnin 1962
goto 1458 70.76 30.69
]],
})
