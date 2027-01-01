-- Original Alliance Burning Steppes guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Map 1428 is Burning Steppes.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "burning-alliance",
	title = "Burning Steppes (Alliance)",
	minLevel = 50,
	maxLevel = 58,
	only = "Alliance",
	next = "plaguelands-alliance",
	text = [[
# Original Trailstone route for Alliance entering Burning Steppes.
guide Burning Steppes (Alliance)
level 50 58
fits 51
only Alliance
next plaguelands-alliance

step
only Alliance
note Fly to Morgan's Vigil. The flight master stands on the southeast ridge.
fly 1428 84.40 68.30
goto 1428 84.60 68.70

step
only Alliance
note Take Extinguish the Firegut from Oralius.
accept 3823
goto 1428 84.60 68.70

step
only Alliance
note Take Tablet of the Seven from Maxwort Uberglint at Flame Crest.
accept 4296
goto 1428 65.20 23.80

step
only Alliance
note Take Broodling Essence from Tinkee Steamboil at Flame Crest.
accept 4726
goto 1428 65.20 23.80

step
only Alliance
note Kill Firegut ogre-mages, ogres, and brutes at Dreadmaul Rock.
kill 3823
goto 1428 76.30 45.10

step
only Alliance
note Return the ogre hunt to Oralius.
turnin 3823
goto 1428 84.60 68.70

step
only Alliance
note Take Gor'tesh the Brute Lord from Oralius.
after 3823
accept 3824
goto 1428 84.60 68.70

step
only Alliance
note Kill Gor'tesh at the Blackrock structure west of Dreadmaul Rock and loot his head.
collect 3824
goto 1428 39.30 55.30

step
only Alliance
note Return Gor'tesh's head to Oralius.
turnin 3824
goto 1428 84.60 68.70

step
only Alliance
note Take Ogre Head On A Stick = Party from Oralius.
after 3824
accept 3825
goto 1428 84.60 68.70

step
only Alliance
note Plant Oralius's head on the soft dirt mound atop Dreadmaul Rock.
quest 3825
goto 1428 81.00 46.80

step
only Alliance
note Tell Oralius the head is planted.
turnin 3825
goto 1428 84.60 68.70

step
only Alliance
note Take FIFTY! YEP! from Oralius.
accept 4283
goto 1428 84.60 68.70

step
only Alliance
note Kill Blackrock orcs across the Steppes for fifty Blackrock Medallions.
collect 4283
goto 1428 56.70 51.40

step
only Alliance
note Return the orcish medallions to Oralius.
turnin 4283
goto 1428 84.60 68.70

step
only Alliance
note Copy the Tablet of the Seven in the Ruins of Thaurissan.
quest 4296
goto 1428 54.10 40.80

step
only Alliance
note Take the Tablet Transcript from the tablet.
collect 4296
goto 1428 54.10 40.80

step
only Alliance
note Return the Tablet Transcript to Maxwort Uberglint.
turnin 4296
goto 1428 65.20 23.80

step
only Alliance
note Use Tinkee's Draco-Incarcinatrix on living broodlings.
quest 4726
goto 1428 88.30 29.80

step
only Alliance
note Collect eight broodling essences.
collect 4726
goto 1428 88.30 29.80
also 1428 81.01 28.20
also 1428 90.57 47.39

step
only Alliance
note Return the broodling essences to Tinkee Steamboil.
turnin 4726
goto 1428 65.20 23.80

step
only Alliance
note Take Felnok Steelspring from Tinkee Steamboil.
after 4726
accept 4808
goto 1428 65.20 23.80

step
only Alliance
note Deliver Tinkee's letter to Felnok Steelspring in Everlook.
turnin 4808
goto 1452 61.60 38.60

step
only Alliance
note Take Chillwind Horns from Felnok Steelspring.
after 4808
accept 4809
goto 1452 61.60 38.60

step
only Alliance
note Kill Chillwind chimaeras and fledglings around Everlook for eight uncracked horns.
collect 4809
goto 1452 60.40 21.80

step
only Alliance
note Return the horns to Felnok Steelspring.
turnin 4809
goto 1452 61.60 38.60

step
only Alliance
note Take Return to Tinkee from Felnok Steelspring.
after 4809
accept 4810
goto 1452 61.60 38.60

step
only Alliance
note Return Felnok's package to Tinkee Steamboil at Flame Crest.
turnin 4810
goto 1428 65.20 23.80

step
only Alliance
note Take Dragonkin Menace from Helendis Riverhorn at Morgan's Vigil.
group
accept 4182
goto 1428 85.60 69.00

step
only Alliance
note Hunt black broodlings, dragonspawn, a drake, and wyrmkin around the eastern ridges.
kill 4182
goto 1428 88.90 37.60 Black Broodling, Black Wyrmkin, Black Dragonspawn
also 1428 89.94 43.86 Black Broodling, Black Dragonspawn
also 1428 84.90 28.47 Black Broodling, Black Wyrmkin, Black Dragonspawn
also 1428 89.50 56.96 Black Wyrmkin, Black Dragonspawn
also 1428 77.32 61.90 Black Wyrmkin
also 1428 57.59 60.56 Black Wyrmkin, Black Dragonspawn

step
only Alliance
note Return the dragonkin hunt to Helendis Riverhorn.
turnin 4182
goto 1428 85.60 69.00

step
only Alliance
note Take The True Masters from Helendis Riverhorn.
after 4182
accept 4183
goto 1428 85.60 69.00

step
only Alliance
note Deliver Helendis's letter to Magistrate Solomon in Lakeshire.
turnin 4183
goto 1433 24.90 44.50

step
only Alliance
note Take the next part of The True Masters from Magistrate Solomon.
after 4183
accept 4184
goto 1433 24.90 44.50

step
only Alliance
note Deliver Solomon's plea to Highlord Bolvar Fordragon in Stormwind Keep.
turnin 4184
goto 1453 80.20 38.40

step
only Alliance
note Take The True Masters from Highlord Bolvar Fordragon.
after 4184
accept 4185
goto 1453 80.20 38.40

step
only Alliance
note Ask Lady Prestor for advice in Stormwind Keep.
speak
quest 4185
goto 1453 80.20 38.40

step
only Alliance
note Report Lady Prestor's advice to Highlord Bolvar Fordragon.
turnin 4185
goto 1453 80.20 38.40

step
only Alliance
note Take the next part of The True Masters from Highlord Bolvar Fordragon.
after 4185
accept 4186
goto 1453 80.20 38.40

step
only Alliance
note Take The Smoldering Ruins of Thaurissan from Royal Historian Archesonus in Ironforge.
accept 3702
goto 1455 38.60 55.40

step
only Alliance
note Listen to Archesonus tell the history of Thaurissan, then speak again.
speak
quest 3702
goto 1455 38.60 55.40

step
only Alliance
note Speak with Archesonus again.
turnin 3702
goto 1455 38.60 55.40

step
only Alliance
note Take the next part of The Smoldering Ruins of Thaurissan from Royal Historian Archesonus.
after 3702
accept 3701
goto 1455 38.60 55.40

step
only Alliance
note Deliver Bolvar's decree to Magistrate Solomon.
turnin 4186
goto 1433 24.90 44.50

step
only Alliance
note Take the next part of The True Masters from Magistrate Solomon.
after 4186
accept 4223
goto 1433 24.90 44.50

step
only Alliance
note Report to Marshal Maxwell at Morgan's Vigil.
turnin 4223
goto 1428 84.60 68.80

step
only Alliance
note Take the next part of The True Masters from Marshal Maxwell.
after 4223
accept 4224
goto 1428 84.60 68.80

step
only Alliance
note Listen to Ragged John's story in the cave at Flame Crest.
speak
quest 4224
goto 1428 65.10 23.90

step
only Alliance
note Return Ragged John's story to Marshal Maxwell at Morgan's Vigil.
turnin 4224
goto 1428 84.60 68.80

step
only Alliance
note Take A Taste of Flame from Cyrus Therepentous.
tip This one needs the Black Dragonflight Molt from the chest at the end of Velarok's work in Searing Gorge.
group
opens 52
accept 4022
goto 1428 94.40 31.80

step
only Alliance
note Show the molt to Cyrus.
turnin 4022
goto 1428 94.40 31.80

step
only Alliance
note Take A Taste of Flame from Cyrus Therepentous.
tip Without a molt, an elite Frenzied Black Drake attacks you outside the cave.
optional
group
opens 52
accept 4023
goto 1428 94.40 31.80

step
only Alliance
note Kill the Frenzied Black Drake and take its molt.
collect 4023
goto 1428 95.00 31.60

step
only Alliance
note Show the drake's molt to Cyrus.
turnin 4023
goto 1428 94.40 31.80
tip Bael'Gar in Blackrock Depths finishes A Taste of Flame. Use the Dungeons tab for that fight.

step
only Alliance
note Recover twelve Thaurissan Relics from the ruins. Stay along the edges if the guardians are too dense.
collect 3701
goto 1428 55.00 40.00
also 1428 59.64 37.69
also 1428 66.11 40.44

step
only Alliance
note Return the Thaurissan relics to Royal Historian Archesonus.
turnin 3701
goto 1455 38.60 55.40
tip Kharan Mighthammer and the rest of the Thaurissan line wait inside Blackrock Depths. Use the Dungeons tab.

step
only Alliance
note The Burning Steppes are done. The Western Plaguelands are the next Alliance map.
tip Fly to Chillwind Camp if the path is known, or fly to Southshore and ride north.
confirm
]],
})
