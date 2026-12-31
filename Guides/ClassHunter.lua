-- Original hunter class quests. Quest IDs, NPC roles, and coordinates are public Forever facts.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "class-hunter-pets",
	text = [[
guide Class quest: your first pets
level 10 60
class
only Hunter

step
only Orc Troll Hunter
note Report to Thotar in Razor Hill.
turnin 6068
turnin 6069
turnin 6070
goto 1411 51.85 43.49

step
only Orc Troll Hunter
note Take the first Taming the Beast from Thotar.
tip Each beast you tame here is on loan. After the third one you learn to tame your own.
accept 6062
goto 1411 51.85 43.49

step
only Orc Troll Hunter
note Use Thotar's rod on a Dire Mottled Boar, west of Razor Hill.
tip Do not kill it. Stand still and let it hit you until the taming ends.
kill 6062
goto 1411 43.72 46.42

step
only Orc Troll Hunter
note Show Thotar the boar.
turnin 6062
goto 1411 51.85 43.49

step
only Orc Troll Hunter
note Take the second Taming the Beast from Thotar.
after 6062
accept 6083
goto 1411 51.85 43.49

step
only Orc Troll Hunter
note Tame a Surf Crawler on the beach near Sen'jin Village.
tip Dismiss the boar first if it is still with you.
kill 6083
goto 1411 67.26 75.49

step
only Orc Troll Hunter
note Show Thotar the crawler.
turnin 6083
goto 1411 51.85 43.49

step
only Orc Troll Hunter
note Take the third Taming the Beast from Thotar.
after 6083
accept 6082
goto 1411 51.85 43.49

step
only Orc Troll Hunter
note Tame an Armored Scorpid in the dry hills west of Razor Hill.
kill 6082
goto 1411 40.07 45.27

step
only Orc Troll Hunter
note Show Thotar the scorpid.
turnin 6082
goto 1411 51.85 43.49

step
only Orc Troll Hunter
note Take Training the Beast from Thotar.
after 6082
accept 6081
goto 1411 51.85 43.49

step
only Orc Troll Hunter
note Learn to train your pet from Ormak Grimshot in Orgrimmar.
tip On the way, tame a beast you would like to keep.
turnin 6081
goto 1454 66.05 18.53

step
only Tauren Hunter
note Report to Yaw Sharpmane in Bloodhoof Village.
turnin 6065
turnin 6066
turnin 6067
goto 1412 46.93 59.65

step
only Tauren Hunter
note Take the first Taming the Beast from Yaw Sharpmane.
tip Each beast you tame here is on loan. After the third one you learn to tame your own.
accept 6061
goto 1412 46.93 59.65

step
only Tauren Hunter
note Use Yaw's rod on an Adult Plainstrider, southwest of the village.
tip Do not kill it. Stand still and let it hit you until the taming ends.
kill 6061
goto 1412 39.68 68.76

step
only Tauren Hunter
note Show Yaw Sharpmane the plainstrider.
turnin 6061
goto 1412 46.93 59.65

step
only Tauren Hunter
note Take the second Taming the Beast from Yaw Sharpmane.
after 6061
accept 6087
goto 1412 46.93 59.65

step
only Tauren Hunter
note Tame a Prairie Stalker on the plains north of the village.
tip Dismiss the plainstrider first if it is still with you.
kill 6087
goto 1412 50.93 50.24

step
only Tauren Hunter
note Show Yaw Sharpmane the prairie wolf.
turnin 6087
goto 1412 46.93 59.65

step
only Tauren Hunter
note Take the third Taming the Beast from Yaw Sharpmane.
after 6087
accept 6088
goto 1412 46.93 59.65

step
only Tauren Hunter
note Tame a Swoop. They circle over the plains north of the village.
kill 6088
goto 1412 50.22 46.84

step
only Tauren Hunter
note Show Yaw Sharpmane the swoop.
turnin 6088
goto 1412 46.93 59.65

step
only Tauren Hunter
note Take Training the Beast from Yaw Sharpmane.
after 6088
accept 6089
goto 1412 46.93 59.65

step
only Tauren Hunter
note Learn to train your pet from Holt Thunderhorn on Hunter Rise in Thunder Bluff.
tip On the way, tame a beast you would like to keep.
turnin 6089
goto 1456 57.30 89.79

step
only NightElf Hunter
note Report to Dazalar in Dolanaar.
turnin 6071
turnin 6072
turnin 6073
turnin 6721
turnin 6722
goto 1438 56.68 59.49

step
only NightElf Hunter
note Take the first Taming the Beast from Dazalar.
tip Each beast you tame here is on loan. After the third one you learn to tame your own.
accept 6063
goto 1438 56.68 59.49

step
only NightElf Hunter
note Use Dazalar's rod on a Webwood Lurker, east of Dolanaar.
tip Do not kill it. Stand still and let it hit you until the taming ends.
kill 6063
goto 1438 60.77 57.13

step
only NightElf Hunter
note Show Dazalar the spider.
turnin 6063
goto 1438 56.68 59.49

step
only NightElf Hunter
note Take the second Taming the Beast from Dazalar.
after 6063
accept 6101
goto 1438 56.68 59.49

step
only NightElf Hunter
note Tame a Nightsaber Stalker in the woods southwest of Dolanaar.
tip Dismiss the spider first if it is still with you. The stalkers sneak, so look closely.
kill 6101
goto 1438 46.97 75.11

step
only NightElf Hunter
note Show Dazalar the nightsaber.
turnin 6101
goto 1438 56.68 59.49

step
only NightElf Hunter
note Take the third Taming the Beast from Dazalar.
after 6101
accept 6102
goto 1438 56.68 59.49

step
only NightElf Hunter
note Tame a Strigid Screecher, far west of Dolanaar.
kill 6102
goto 1438 39.10 51.36

step
only NightElf Hunter
note Show Dazalar the owl.
turnin 6102
goto 1438 56.68 59.49

step
only NightElf Hunter
note Take Training the Beast from Dazalar.
after 6102
accept 6103
goto 1438 56.68 59.49

step
only NightElf Hunter
note Learn to train your pet from Jocaste in the Cenarion Enclave in Darnassus.
tip On the way, tame a beast you would like to keep.
turnin 6103
goto 1457 40.38 8.55

step
only Dwarf Hunter
note Report to Grif Wildheart in Kharanos.
turnin 6074
turnin 6075
turnin 6076
goto 1426 45.81 53.04

step
only Dwarf Hunter
note Take the first Taming the Beast from Grif Wildheart.
tip Each beast you tame here is on loan. After the third one you learn to tame your own.
accept 6064
goto 1426 45.81 53.04

step
only Dwarf Hunter
note Use Grif's rod on a Large Crag Boar, west of Kharanos.
tip Do not kill it. Stand still and let it hit you until the taming ends.
kill 6064
goto 1426 38.14 50.98

step
only Dwarf Hunter
note Show Grif Wildheart the boar.
turnin 6064
goto 1426 45.81 53.04

step
only Dwarf Hunter
note Take the second Taming the Beast from Grif Wildheart.
after 6064
accept 6084
goto 1426 45.81 53.04

step
only Dwarf Hunter
note Tame a Snow Leopard in the hills southeast of Kharanos.
tip Dismiss the boar first if it is still with you.
kill 6084
goto 1426 59.09 58.64

step
only Dwarf Hunter
note Show Grif Wildheart the leopard.
turnin 6084
goto 1426 45.81 53.04

step
only Dwarf Hunter
note Take the third Taming the Beast from Grif Wildheart.
after 6084
accept 6085
goto 1426 45.81 53.04

step
only Dwarf Hunter
note Tame an Ice Claw Bear, far west of Kharanos.
kill 6085
goto 1426 28.34 47.54

step
only Dwarf Hunter
note Show Grif Wildheart the bear.
turnin 6085
goto 1426 45.81 53.04

step
only Dwarf Hunter
note Take Training the Beast from Grif Wildheart.
after 6085
accept 6086
goto 1426 45.81 53.04

step
only Dwarf Hunter
note Learn to train your pet from Belia Thundergranite in Ironforge.
tip On the way, tame a beast you would like to keep.
turnin 6086
goto 1455 70.86 85.83

step
only Human Gnome Hunter
note Take the first Taming the Beast from Josephine Carson in Goldshire.
tip Each beast you tame here is on loan. After the third one you learn to tame your own.
accept 94792
goto 1429 41.15 66.23

step
only Human Gnome Hunter
note Use Josephine's rod on a Rockhide Boar, southeast of Goldshire.
tip Do not kill it. Stand still and let it hit you until the taming ends.
kill 94792
goto 1429 61.64 78.29

step
only Human Gnome Hunter
note Show Josephine Carson the boar.
turnin 94792
goto 1429 41.15 66.23

step
only Human Gnome Hunter
note Take the second Taming the Beast from Josephine Carson.
after 94792
accept 94863
goto 1429 41.15 66.23

step
only Human Gnome Hunter
note Tame a Gray Forest Wolf along the road east of Goldshire.
tip Dismiss the boar first if it is still with you.
kill 94863
goto 1429 63.19 63.69

step
only Human Gnome Hunter
note Show Josephine Carson the wolf.
turnin 94863
goto 1429 41.15 66.23

step
only Human Gnome Hunter
note Take the third Taming the Beast from Josephine Carson.
after 94863
accept 94864
goto 1429 41.15 66.23

step
only Human Gnome Hunter
note Tame a Young Forest Bear, southeast of Goldshire.
kill 94864
goto 1429 62.80 77.60

step
only Human Gnome Hunter
note Show Josephine Carson the bear.
turnin 94864
goto 1429 41.15 66.23

step
only Human Gnome Hunter
note Take Training the Beast from Josephine Carson.
after 94864
accept 94793
goto 1429 41.15 66.23

step
only Human Gnome Hunter
note Learn to train your pet from Isaac Chan, also in Goldshire.
turnin 94793
goto 1429 41.79 66.37

step
only Skyborne Hunter
note Report to Quel'ana Quickgale in Valanaar.
turnin 94007
goto 2521 59.56 72.63

step
only Skyborne Hunter
note Take the first Taming the Beast from Quel'ana Quickgale in Valanaar.
tip Each beast you tame here is on loan. After the third one you learn to tame your own.
accept 94978
goto 2521 59.56 72.63

step
only Skyborne Hunter
note Use Quel'ana's rod on a Windsong Crawler. They live beside the water.
tip Do not kill it. Stand still and let it hit you until the taming ends.
kill 94978
goto 2521 51.14 59.05

step
only Skyborne Hunter
note Show Quel'ana Quickgale the crawler.
turnin 94978
goto 2521 59.56 72.63

step
only Skyborne Hunter
note Take the second Taming the Beast from Quel'ana Quickgale.
after 94978
accept 94979
goto 2521 59.56 72.63

step
only Skyborne Hunter
note Tame an Ornery Galestrider, just west of Valanaar.
tip Dismiss the crawler first if it is still with you.
kill 94979
goto 2521 56.95 71.44

step
only Skyborne Hunter
note Show Quel'ana Quickgale the galestrider.
turnin 94979
goto 2521 59.56 72.63

step
only Skyborne Hunter
note Take the third Taming the Beast from Quel'ana Quickgale.
after 94979
accept 94013
goto 2521 59.56 72.63

step
only Skyborne Hunter
note Tame a Vuldren Alpha in the Gustberry Lowlands.
kill 94013
goto 2521 49.51 80.97

step
only Skyborne Hunter
note Show Quel'ana Quickgale the alpha.
turnin 94013
goto 2521 59.56 72.63

step
only Skyborne Hunter
note Take Training the Beast from Quel'ana Quickgale.
after 94013
accept 94050
goto 2521 59.56 72.63

step
only Skyborne Hunter
note Learn to train your pet from Quel'dora Quickgale, a few steps away.
turnin 94050
goto 2521 59.92 72.87
]],
})
