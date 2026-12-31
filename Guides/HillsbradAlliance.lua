-- Original Alliance Hillsbrad guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1424 Hillsbrad Foothills, 1416 Alterac Mountains, 1417 Arathi Highlands, 1453 Stormwind, 1455 Ironforge.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "hillsbrad-alliance",
	title = "Hillsbrad (Alliance)",
	minLevel = 27,
	maxLevel = 35,
	only = "Alliance",
	next = "desolace-alliance",
	text = [[
# Original Trailstone route for Alliance arriving in Southshore.
guide Hillsbrad (Alliance)
level 27 35
fits 30
only Alliance
next desolace-alliance

step
only NightElf
note Take the Auberdine boat to Menethil Harbor.
tip The south pier is the Menethil ship. Stay aboard if you boarded in Auberdine for the Wetlands stop.
boat 1437 9.60 59.60
goto 1439 32.30 44.10

step
only Human
note Take the Deeprun Tram from Stormwind to Ironforge, then fly to Menethil if the harbor is known.
tip If Menethil is still locked, ride the Wetlands road north from Loch Modan.
tram 1455 76.40 51.10
goto 1453 69.60 30.30

step
only Human
note Fly from Ironforge to Menethil Harbor.
tip If the harbor flight is locked, take the Dun Algaz tunnel and the Wetlands road.
nopath
fly 1437 9.60 59.60
goto 1455 55.50 47.70

step
only Alliance
note Take the Menethil boat to Southshore.
tip The north pier goes to Southshore, then Auberdine. Leave at the first stop.
boat 1424 50.70 70.40
goto 1437 4.50 56.70

step
only Alliance
note Make the Southshore inn your home and learn the flight path before you leave the dock.
tip Robert Aebischer repairs by the inn.
goto 1424 51.00 58.50

step
only Alliance
note Report to Lieutenant Farren Orinelle in the Southshore inn.
turnin 98219
goto 1424 51.50 58.40

step
only Alliance
note Take Hillsbrad's Hoard from Captain McManus.
accept 98059
goto 1424 46.40 50.20

step
only Alliance
note Take Brewer's Trade from Brewmeister Bilger.
accept 98071
goto 1424 52.00 58.40

step
only Alliance
note Take Down the Coast from Lieutenant Farren Orinelle.
accept 536
goto 1424 51.50 58.40

step
only Alliance
note Take Soothing Turtle Bisque from Chef Jessen.
opens 28
accept 555
keep 3712 10
goto 1424 51.90 58.70

step
only Alliance
note Take Hints of a New Plague? from Phin Odelic.
opens 30
accept 659
goto 1424 50.30 59.10

step
only Alliance
note Take Costly Menace from Darren Malvew.
opens 30
accept 564
goto 1424 52.40 56.00

step
only Alliance
note Take Bartolo's Yeti Fur Cloak from Bartolo Ginsetti.
tip He wants yeti fur and cloth. Buy the thread in the same house.
opens 29
accept 565
keep 2997 1
goto 1424 49.40 55.50

step
only Alliance
note Take Syndicate Assassins from Magistrate Henry Maleb.
accept 505
goto 1424 48.10 59.20

step
only Alliance
note Place the sealed request on the bookkeeping table in Hillsbrad Fields town hall.
tip The Southshore hall is the wrong building. Use the quest item from your bags.
quest 98059
goto 1424 29.70 41.70

step
only Alliance
note Report the delivery to Captain McManus.
turnin 98059
goto 1424 46.40 50.20

step
only Alliance
note Kill Torn Fin tidehunters and oracles on the western strand.
tip The ones in the water pull cleaner than the shore packs.
kill 536
goto 1424 44.00 66.00

step
only Alliance
note Report the murloc cull to Farren.
turnin 536
goto 1424 51.50 58.40

step
only Alliance
note Take Farren's Proof from Farren.
after 536
accept 559
goto 1424 51.50 58.40

step
only Alliance
note Kill the murlocs on the western strand and loot their heads.
tip Heads drop better from the coastrunners farther west than from the first camp.
collect 559
goto 1424 36.00 68.00

step
only Alliance
note Hand the heads to Farren.
turnin 559
goto 1424 51.50 58.40

step
only Alliance
note Take Farren's Proof's sack delivery from Farren.
after 559
accept 560
goto 1424 51.50 58.40

step
only Alliance
note Deliver the sack to Marshal Redpath outside the inn.
turnin 560
goto 1424 49.50 58.70

step
only Alliance
note Take the next part of Farren's Proof from Marshal Redpath.
after 560
accept 561
goto 1424 49.50 58.70

step
only Alliance
note Tell Farren that Redpath wants the naga on the eastern strand dealt with.
turnin 561
goto 1424 51.50 58.40

step
only Alliance
note Take Stormwind Ho! from Farren.
after 561
accept 562
goto 1424 51.50 58.40

step
only Alliance
note Kill Daggerspine naga on the eastern shore, south of the docks.
kill 562
goto 1424 57.20 70.70 Daggerspine Shorehunter, Daggerspine Siren
also 1424 54.39 61.98 Daggerspine Shorehunter, Daggerspine Siren

step
only Alliance
note Return to Farren.
turnin 562
goto 1424 51.50 58.40

step
only Alliance
note Take Reassignment from Farren.
after 562
accept 563
goto 1424 51.50 58.40

step
only Alliance
note Kill snapjaw turtles along the river east of Southshore and loot their meat.
tip More of them live upstream toward Lordamere Lake. Buy Soothing Spices from Micha Yance in the house by the flight master.
collect 555
goto 1424 55.00 58.00
also 1424 56.39 50.59
also 1424 61.69 42.82
also 1424 66.06 38.25
also 1424 68.11 28.94
also 1424 68.08 19.23

step
only Alliance
note Bring the meat and spices back to Chef Jessen.
turnin 555
goto 1424 51.90 58.70

step
only Alliance
note Ride into Dun Garok in southeast Hillsbrad. Leave the wine by the fireplace on the bottom floor, then take the hops sack by the stairs.
quest 98071
goto 1424 71.50 79.80

step
only Alliance
note Return the hops to Brewmeister Bilger.
turnin 98071
goto 1424 52.00 58.40

step
only Alliance
note Speak with Quae on the hill by the windmill, above Go'Shek Farm in Arathi.
tip Stay off the farm road if you want them to talk. They are keeping a low profile.
turnin 659
goto 1417 60.20 53.90

step
only Alliance
note Take the next part of Hints of a New Plague? from Quae.
tip The Forsaken Courier who carries the folder walks Arathi's roads with an escort.
opens 30
after 659
accept 658
goto 1417 60.20 53.90

step
only Alliance
note Kill the Forsaken Courier on the road and loot the sealed folder.
collect 658
goto 1417 52.50 61.50

step
only Alliance
note Return the sealed folder to Quae.
turnin 658
goto 1417 60.20 53.90

step
only Alliance
note Take Hints of a New Plague? from Quae.
opens 30
after 658
accept 657
goto 1417 60.20 53.90

step
only Alliance
note Speak with Kinelory beside Quae.
turnin 657
goto 1417 60.20 53.90

step
only Alliance
note Take Hints of a New Plague?'s farm scout from Kinelory.
opens 30
after 657
accept 660
goto 1417 60.20 53.90

step
only Alliance
note Escort Kinelory down to the farm hut and back to Quae.
tip She fights and heals. After she searches the hut, run with her. Stopping to loot can fail the escort.
quest 660
goto 1417 60.20 53.90

step
only Alliance
note Return the farm scout to Quae.
turnin 660
goto 1417 60.20 53.90

step
only Alliance
note Take Hints of a New Plague?'s Southshore report from Quae.
opens 30
after 660
accept 661
goto 1417 60.20 53.90

step
only Alliance
note Take MacKreel's Moonshine from Foggy MacKreel by the Thandol Span, at the south end of Arathi.
opens 28
accept 647
goto 1417 43.20 92.60

step
only Alliance
note Take the brew straight to Brewmeister Bilger in Southshore. It does not keep.
turnin 647
goto 1424 52.10 58.70

step
only Alliance
note Deliver the Arathi news to Phin.
turnin 661
goto 1424 50.30 59.10

step
only Alliance
note Kill the yetis in the Darrow Hill cave north of Southshore and loot their fur.
collect 565
goto 1424 46.00 32.00

step
only Alliance
note Bring Bartolo the fur, a bolt of wool, a Hillman's Cloak, and fine thread.
tip Micha Yance sells the thread. The bolt and cloak come from crafters or the auction house.
turnin 565
goto 1424 49.40 55.50

step
only Alliance
note Kill mountain lions and hulking mountain lions on the Alterac plateaus north of Hillsbrad.
kill 564
goto 1416 38.00 89.00 Hulking Mountain Lion, Mountain Lion
also 1416 45.70 77.72 Hulking Mountain Lion, Mountain Lion
also 1416 75.55 51.67 Hulking Mountain Lion, Mountain Lion
also 1416 83.14 61.07 Hulking Mountain Lion
also 1416 53.61 31.57 Hulking Mountain Lion
also 1416 51.75 23.72 Hulking Mountain Lion

step
only Alliance
note Return Costly Menace to Darren Malvew.
turnin 564
goto 1424 52.40 56.00

step
only Alliance
note Kill Syndicate footpads and thieves at Sofera's Naze, east of the road into Alterac.
kill 505
goto 1416 57.71 67.64

step
only Alliance
note Take Foreboding Plans and Encrypted Letter from the Syndicate table in that camp.
opens 30
accept 510
accept 511
goto 1416 58.32 67.92

step
only Alliance
note Report the assassins to Magistrate Maleb.
turnin 505
goto 1424 48.10 59.20

step
only Alliance
note Return the Foreboding Plans to Magistrate Maleb.
turnin 510
goto 1424 48.10 59.20

step
only Alliance
note Take Noble Deaths from Magistrate Maleb.
after 510
accept 512
goto 1424 48.10 59.20

step
only Alliance
note Take Southshore from Milton Sheaf.
optional
accept 538
goto 1453 77.07 30.21

step
only Alliance
note Return Southshore to Loremaster Dibbs.
turnin 538
goto 1424 50.40 57.00

step
only Alliance
note Take Preserving Knowledge from Loremaster Dibbs.
after 538
accept 540
goto 1424 50.40 57.00

step
only Alliance
note Kill Crushridge ogres in the Ruins of Alterac for the tomes, and take the worn leather book from the bookcase.
group
collect 540
goto 1416 38.00 46.00

step
only Alliance
note Return the books to Dibbs.
turnin 540
goto 1424 50.40 57.00

step
only Alliance
note Take Return to Milton from Loremaster Dibbs.
after 540
accept 542
goto 1424 50.40 57.00

step
only Alliance
note Take the encrypted letter to Loremaster Dibbs in Southshore.
turnin 511
goto 1424 50.40 57.00

step
only Alliance
note Take Letter to Stormpike from Loremaster Dibbs.
opens 30
after 511
accept 514
goto 1424 50.40 57.00

step
only Alliance
note Take the letter to Prospector Stormpike in the Ironforge library.
turnin 514
goto 1455 74.40 11.70

step
only Alliance
note Take Further Mysteries from Prospector Stormpike.
opens 30
after 514
accept 525
goto 1455 74.40 11.70

step
only Alliance
note Carry the decrypted letter back to Magistrate Maleb.
turnin 525
goto 1424 48.10 59.20

step
only Alliance
note Take Dark Council from Magistrate Maleb.
opens 30
after 525
accept 537
goto 1424 48.10 59.20

step
only Alliance
note Kill Syndicate spies and wizards in Strahnbrad and loot their signet rings.
collect 512
goto 1416 62.00 43.00

step
only Alliance
note Kill Argus Shadow Mages in the Uplands camps, then Nagaz in the lakeside house at Dandred's Fold.
kill 537
goto 1416 39.00 15.00 Head of Nagaz
also 1416 60.26 43.98 Argus Shadow Mage

step
only Alliance
note Return the rings and Nagaz's head to Magistrate Maleb.
turnin 512
turnin 537
goto 1424 48.10 59.20

step
only Alliance
note Fly from Southshore to Stormwind.
tip Major Samuelson stands in the keep, in the side room off the throne hall.
fly 1453 71.00 72.60
goto 1424 49.40 52.40

step
only Alliance
note Hand Reassignment to Major Samuelson at Stormwind Keep.
turnin 563
goto 1453 75.83 36.72

step
only Alliance
note Return the Alterac tomes to Milton Sheaf in the library.
turnin 542
goto 1453 77.07 30.21

step
only Alliance
note Take the Deeprun Tram from Stormwind to Ironforge.
tram 1455 76.40 51.10
goto 1453 69.60 30.30

step
only Alliance
note Hillsbrad is done. Desolace is the next Alliance map.
tip Look for Roetten Stonehammer in Ironforge, and train there. Then take the Menethil boat to Auberdine, fly to Astranaar, and go south through Stonetalon into Desolace.
confirm
]],
})
