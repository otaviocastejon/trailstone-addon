-- Original paladin class quests. Quest IDs, NPC roles, and coordinates are public Forever facts.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "class-paladin-redemption",
	text = [[
guide Class quest: bringing back the dead
level 12 60
class
only Paladin

step
only Human Paladin
note Report to Duthorian Rall in the Cathedral of Light.
turnin 2998
turnin 3681
goto 1453 50.48 47.49

step
only Human Paladin
note Speak with Duthorian Rall in the Cathedral of Light in Stormwind City. Then use the tome he gives you, and take the quest inside.
accept 1642
goto 1453 50.48 47.49

step
only Human Paladin
note Speak with Duthorian Rall again.
turnin 1642
goto 1453 50.48 47.49

step
only Human Paladin
note Take the next part from Duthorian Rall.
after 1642
accept 1643
goto 1453 50.48 47.49

step
only Human Paladin
note Find Stephanie Turner in the Trade District.
turnin 1643
goto 1453 63.84 72.21

step
only Human Paladin
note Stephanie Turner needs cloth. Take it.
after 1643
accept 1644
keep 2589 10
goto 1453 63.84 72.21

step
only Human Paladin
note Gather 10 linen cloth. The Defias east of Goldshire drop plenty.
tip You can also buy it at the auction house, in the same district as Stephanie.
collect 1644
goto 1429 73.63 51.16

step
only Human Paladin
note Hand Stephanie Turner the cloth.
turnin 1644
goto 1453 63.84 72.21

step
only Human Paladin
note Take the news back from Stephanie Turner.
after 1644
accept 1780
goto 1453 63.84 72.21

step
only Human Paladin
note Return to Duthorian Rall.
turnin 1780
goto 1453 50.48 47.49

step
only Human Paladin
note Take the Symbol of Life from Duthorian Rall.
after 1780
accept 1781
goto 1453 50.48 47.49

step
only Human Paladin
note Speak with Gazin Tenorm, also in the cathedral.
turnin 1781
goto 1453 49.53 44.99

step
only Human Paladin
note Take the search for Henze Faulk from Gazin Tenorm.
after 1781
accept 1786
goto 1453 49.53 44.99

step
only Human Paladin
note Use the symbol on Henze Faulk's body in eastern Elwynn Forest.
quest 1786
goto 1429 72.60 51.41

step
only Human Paladin
note Speak with Henze Faulk.
turnin 1786
goto 1429 72.60 51.41

step
only Human Paladin
note Take the next part from Henze Faulk.
after 1786
accept 1787
goto 1429 72.60 51.41

step
only Human Paladin
note Take a script from the Defias rogue wizards around him.
collect 1787
goto 1429 73.63 51.16

step
only Human Paladin
note Bring the script to Gazin Tenorm in Stormwind City.
turnin 1787
goto 1453 49.53 44.99

step
only Human Paladin
note Take the last part from Gazin Tenorm.
after 1787
accept 1788
goto 1453 49.53 44.99

step
only Human Paladin
note See Duthorian Rall and learn to raise the dead.
turnin 1788
goto 1453 50.48 47.49

step
only Dwarf Paladin
note Report to Tiza Battleforge in the Mystic Ward.
turnin 2997
turnin 2999
turnin 3000
goto 1455 27.63 12.18

step
only Dwarf Paladin
note Speak with Tiza Battleforge in the Mystic Ward of Ironforge. Then use the tome she gives you, and take the quest inside.
accept 1646
goto 1455 27.63 12.18

step
only Dwarf Paladin
note Speak with Tiza Battleforge again.
turnin 1646
goto 1455 27.63 12.18

step
only Dwarf Paladin
note Take the next part from Tiza Battleforge.
after 1646
accept 1647
goto 1455 27.63 12.18

step
only Dwarf Paladin
note Find John Turner on the outer ring of the city.
turnin 1647
goto 1455 23.34 61.86

step
only Dwarf Paladin
note John Turner needs cloth. Take it.
after 1647
accept 1648
keep 2589 10
goto 1455 23.34 61.86

step
only Dwarf Paladin
note Gather 10 linen cloth. Humanoids of your level drop it.
tip You can also buy it at the auction house in the Commons.
collect 1648
goto 1426 76.96 60.93

step
only Dwarf Paladin
note Hand John Turner the cloth.
turnin 1648
goto 1455 23.34 61.86

step
only Dwarf Paladin
note Take the news back from John Turner.
after 1648
accept 1778
goto 1455 23.34 61.86

step
only Dwarf Paladin
note Return to Tiza Battleforge.
turnin 1778
goto 1455 27.63 12.18

step
only Dwarf Paladin
note Take the Symbol of Life from Tiza Battleforge.
after 1778
accept 1779
goto 1455 27.63 12.18

step
only Dwarf Paladin
note Speak with Muiredon Battleforge, close by.
turnin 1779
goto 1455 23.54 8.30

step
only Dwarf Paladin
note Take the search for Narm Faulk from Muiredon Battleforge.
after 1779
accept 1783
goto 1455 23.54 8.30

step
only Dwarf Paladin
note Use the symbol on Narm Faulk's body near Helm's Bed Lake.
quest 1783
goto 1426 78.32 58.09

step
only Dwarf Paladin
note Speak with Narm Faulk.
turnin 1783
goto 1426 78.32 58.09

step
only Dwarf Paladin
note Take the next part from Narm Faulk.
after 1783
accept 1784
goto 1426 78.32 58.09

step
only Dwarf Paladin
note Take a script from the Dark Iron spies by the lake.
collect 1784
goto 1426 76.96 60.93

step
only Dwarf Paladin
note Bring the script to Muiredon Battleforge in Ironforge.
turnin 1784
goto 1455 23.54 8.30

step
only Dwarf Paladin
note Take the last part from Muiredon Battleforge.
after 1784
accept 1785
goto 1455 23.54 8.30

step
only Dwarf Paladin
note See Tiza Battleforge and learn to raise the dead.
turnin 1785
goto 1455 27.63 12.18

step
only Undead Horde Paladin
note Take A Lesson in Divinity from Danitha Morr at Bandarion Keep in western Tirisfal Glades.
accept 94427
goto 1420 22.09 44.66

step
only Undead Horde Paladin
note Find Tanis Alderwood in Undercity.
turnin 94427
goto 1458 65.48 37.49

step
only Undead Horde Paladin
note Tanis Alderwood needs cloth. Take it.
after 94427
accept 94434
keep 2589 10
goto 1458 65.48 37.49

step
only Undead Horde Paladin
note Gather 10 linen cloth. Humanoids of your level drop it.
tip You can also buy it at the auction house in Undercity.
collect 94434
goto 1420 12.33 63.42

step
only Undead Horde Paladin
note Hand Tanis Alderwood the cloth.
turnin 94434
goto 1458 65.48 37.49

step
only Undead Horde Paladin
note Take the news back from Tanis Alderwood.
after 94434
accept 94435
goto 1458 65.48 37.49

step
only Undead Horde Paladin
note Return to Danitha Morr at Bandarion Keep.
turnin 94435
goto 1420 22.09 44.66

step
only Undead Horde Paladin
note Take the Symbol of Life from Danitha Morr.
after 94435
accept 94436
goto 1420 22.09 44.66

step
only Undead Horde Paladin
note Speak with Deathguard Billmuth, a few steps away.
turnin 94436
goto 1420 21.92 44.50

step
only Undead Horde Paladin
note Take the search for Falgan from Deathguard Billmuth.
after 94436
accept 94438
goto 1420 21.92 44.50

step
only Undead Horde Paladin
note Use the symbol on Deathguard Falgan at Venomweb Vale in the east, then speak with him.
turnin 94438
goto 1420 86.73 47.72

step
only Undead Horde Paladin
note Take the next part from Deathguard Falgan.
after 94438
accept 94440
goto 1420 86.73 47.72

step
only Undead Horde Paladin
note Take the attack plans from the Scarlet Crusaders around the vale.
collect 94440
goto 1420 86.73 47.72

step
only Undead Horde Paladin
note Bring the plans to Deathguard Billmuth at Bandarion Keep.
turnin 94440
goto 1420 21.92 44.50

step
only Undead Horde Paladin
note Take the last part from Deathguard Billmuth.
after 94440
accept 94441
goto 1420 21.92 44.50

step
only Undead Horde Paladin
note See Danitha Morr and learn to raise the dead.
turnin 94441
goto 1420 22.09 44.66
]],
})
