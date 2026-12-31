-- Original Loch Modan guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1432 Loch Modan, 1426 Dun Morogh, 1455 Ironforge, 1453 Stormwind City.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "lochmodan-dwarfgnome",
	title = "Loch Modan",
	minLevel = 10,
	maxLevel = 20,
	only = "Alliance",
	next = "wetlands-alliance",
	text = [[
# Original Trailstone route for every Alliance race at 12 to 18.
guide Loch Modan
level 10 20
fits 12
only Alliance
next wetlands-alliance

step
only Human NightElf Skyborne
note Take Stormpike's Delivery from Grimand Elmore in the Dwarven District of Stormwind.
accept 353
goto 1453 59.73 33.78

step
only Human NightElf Skyborne
note Take the Deeprun Tram from Stormwind to Ironforge.
tip From Ironforge, ride east through Dun Morogh. The South Gate tunnel leads into Loch Modan.
tram 1455 76.40 51.10
goto 1453 69.60 30.30

step
only Human NightElf Skyborne
note Ride through the South Gate tunnel into Loch Modan.
goto 1432 19.50 62.70

step
only Dwarf Gnome
note Take the east road from Dun Morogh through the South Gate tunnel into Loch Modan.
tip If you still carry Rejold's stout, the last Dun Morogh stop is the tower before this tunnel.
goto 1432 19.50 62.70

step
only Alliance
note Follow the north road into Thelsamar.
goto 1432 33.90 50.80

step
only Dwarf Gnome
note Give Stout to Kadrell to Mountaineer Kadrell if you still carry the cask.
turnin 414
goto 1432 32.63 49.74

step
only Alliance
note Make the Thelsamar inn your home with Innkeeper Hearthstove.
tip Set your hearth here. Most Loch Modan loops return to this town.
confirm
goto 1432 35.50 48.40

step
only Alliance
note Take the Thelsamar flight path from Thorgrum Borrelson.
tip Ironforge is the trainer hub. Even levels send you back through the tunnel or by air.
path
goto 1432 33.90 51.00

step
only Dwarf Gnome
note Accept Honor Students from Brock Stoneseeker.
accept 6387
goto 1432 37.02 47.81

step
only Dwarf Gnome
note Speak with Thorgrum Borrelson for Honor Students.
turnin 6387
goto 1432 33.90 51.00

step
only Dwarf Gnome
note Take Ride to Ironforge from Thorgrum Borrelson.
after 6387
accept 6391
goto 1432 33.90 51.00

step
only Dwarf Gnome
note Fly from Thelsamar to Ironforge for Honor Students.
tip Stay on the gryphon until you land at the Great Forge.
fly 1455 55.50 47.70
goto 1432 33.90 51.00

step
only Dwarf Gnome
note Speak with Golnir Bouldertoe.
turnin 6391
goto 1455 51.50 26.30

step
only Dwarf Gnome
note Take Gryth Thurden from Golnir Bouldertoe.
after 6391
accept 6388
goto 1455 51.50 26.30

step
only Dwarf Gnome
note Speak with Gryth Thurden at the Ironforge flight master.
turnin 6388
goto 1455 55.50 47.70

step
only Dwarf Gnome
note Take Return to Brock from Gryth Thurden.
after 6388
accept 6392
goto 1455 55.50 47.70

step
only Dwarf Gnome
note Fly back to Thelsamar.
fly 1432 33.90 51.00
goto 1455 55.50 47.70

step
only Dwarf Gnome
note Return Honor Students to Brock Stoneseeker.
turnin 6392
goto 1432 37.02 47.81

step
only Alliance
note Accept Rat Catching from Mountaineer Kadrell.
accept 416
goto 1432 32.63 49.74

step
only Alliance
note Accept Thelsamar Blood Sausages from Vidra Hearthstove.
accept 418
keep 3172 3
keep 3173 3
keep 3174 3
goto 1432 34.80 49.30

step
only Alliance
note Accept Snowbound from Grenhild Darktalon.
accept 86667
goto 1432 36.40 48.20

step
only Alliance
note Accept Mercenaries from Magistrate Bluntnose.
group
opens 15
accept 255
goto 1432 34.60 44.40

step
only Alliance
note Hunt Tunnel Rat kobolds west of Thelsamar for their ears.
tip Scouts drop ears more often than the deeper mine rats.
collect 416
goto 1432 25.40 31.20

step
only Alliance
note Return Rat Catching to Mountaineer Kadrell.
turnin 416
goto 1432 32.63 49.74

step
only Alliance
note Gather bear meat, boar intestines, and spider ichor around Thelsamar.
collect 418
goto 1432 32.80 41.60 Spider Ichor, Boar Intestines
also 1432 28.58 49.10 Spider Ichor
also 1432 32.81 30.61 Spider Ichor, Bear Meat, Boar Intestines
also 1432 43.13 63.73 Bear Meat, Boar Intestines

step
only Alliance
note Return Thelsamar Blood Sausages to Vidra Hearthstove.
turnin 418
goto 1432 34.80 49.30

step
only Alliance
note Collect a jar of snow near the South Gate pass.
collect 86667
goto 1432 19.90 62.60

step
only Alliance
note Carry the snow to Norric Lochthane on the northwest shore.
turnin 86667
goto 1432 41.80 19.00

step
only Alliance
note Accept The Trogg Threat from Captain Rugelfuss in the southern tower.
accept 267
goto 1432 23.20 73.70

step
only Alliance
note Collect trogg stone teeth around Stonesplinter Valley.
collect 267
goto 1432 33.00 75.00

step
only Alliance
note Return The Trogg Threat to Captain Rugelfuss.
turnin 267
goto 1432 23.20 73.70

step
only Alliance
note Accept In Defense of the King's Lands from Mountaineer Cobbleflint.
accept 224
goto 1432 22.10 73.10

step
only Alliance
note Kill Stonesplinter troggs and scouts around the Valley of Kings.
kill 224
goto 1432 30.40 78.60

step
only Alliance
note Return the first defense report to Mountaineer Cobbleflint.
turnin 224
goto 1432 22.10 73.10

step
only Alliance
note Accept the next defense work from Mountaineer Gravelgaw.
after 224
accept 237
goto 1432 23.50 76.40

step
only Alliance
note Kill Stonesplinter skullthumpers and seers in the southern hills.
kill 237
goto 1432 33.80 76.20 Stonesplinter Skullthumper, Stonesplinter Seer
also 1432 35.98 84.66 Stonesplinter Skullthumper, Stonesplinter Seer

step
only Alliance
note Return Gravelgaw's defense work.
turnin 237
goto 1432 23.50 76.40

step
only Alliance
note Accept the next defense work from Mountaineer Wallbang.
after 237
accept 263
goto 1432 23.50 74.50

step
only Alliance
note Kill Stonesplinter shamans and bonesnappers.
kill 263
goto 1432 35.85 92.09

step
only Alliance
note Return Wallbang's defense work.
turnin 263
goto 1432 23.50 74.50

step
only Alliance
note Accept the captain's last defense work from Captain Rugelfuss.
after 263 267
accept 217
goto 1432 23.20 73.70

step
only Alliance
note Kill Grawmug, Gnasher, and Brawler in the cave south of the valley.
tip Clear the ledge first. The three named troggs fight together.
kill 217
goto 1432 34.77 90.45

step
only Alliance
note Return the captain's defense work to Captain Rugelfuss.
turnin 217
goto 1432 23.20 73.70

step
only Alliance
note Speak with Ylva in the southern hills if she offers Banner of the Fallen.
accept 86585
goto 1432 31.80 86.40

step
only Alliance
note Raise Ironforge's standard, then kill the trogg Headsplitter who answers it.
quest 86585
goto 1432 31.20 85.20

step
only Alliance
note Return Banner of the Fallen to Captain Rugelfuss.
turnin 86585
goto 1432 23.20 73.70

step
only Alliance
note Accept Stormpike's Task from Mountaineer Kadrell.
accept 1339
unless 1338
goto 1432 32.63 49.74

step
only Human NightElf Skyborne
note Give the package to Mountaineer Stormpike at Algaz Station.
turnin 353
goto 1432 24.76 18.40

step
only Alliance
note Find Mountaineer Stormpike at Algaz Station.
turnin 1339
goto 1432 24.80 18.40

step
only Alliance
note Take Stormpike's Order from Mountaineer Stormpike.
accept 1338
goto 1432 24.80 18.40

step
only Alliance
note Accept Filthy Paws from Mountaineer Stormpike if the mine work is offered.
accept 307
goto 1432 24.80 18.40

step
only Alliance
note Clear Silver Stream Mine of the kobold miners.
collect 307
goto 1432 35.90 18.20

step
only Alliance
note Return Filthy Paws to Mountaineer Stormpike.
turnin 307
goto 1432 24.80 18.40

step
only Alliance
note Take the Deeprun Tram from Ironforge to Stormwind.
tip Tinker Town holds the Ironforge platform. The tram runs about every minute.
tram 1453 69.60 30.30
goto 1455 76.40 51.10

step
only Alliance
note Carry Stormpike's Order to Furen Longbeard in Stormwind.
turnin 1338
goto 1453 64.62 37.23

step
only Alliance
note Take the tram back to Ironforge, then fly to Thelsamar.
tram 1455 76.40 51.10
goto 1453 69.60 30.30

step
only Alliance
note Return to Thelsamar after the Stormwind delivery.
fly 1432 33.90 51.00
goto 1455 55.50 47.70

step
only Alliance
note Speak with Prospector Ironband at the excavation site.
accept 298
goto 1432 65.90 65.60

step
only Alliance
note Carry Ironband's progress report to Jern Hornhelm in Thelsamar.
turnin 298
goto 1432 37.20 47.40

step
only Alliance
note Take Report to Ironforge from Jern Hornhelm.
after 298
accept 301
goto 1432 37.20 47.40

step
only Alliance
note Take the report to Prospector Stormpike in Ironforge.
turnin 301
goto 1455 74.40 11.70

step
only Alliance
note Take Powder to Ironband from Prospector Stormpike.
after 301
accept 302
goto 1455 74.40 11.70

step
only Alliance
note Bring Ironband's powder back to Jern Hornhelm.
turnin 302
goto 1432 37.20 47.40

step
only Alliance
note Take Resupplying the Excavation from Jern Hornhelm.
after 302
accept 273
goto 1432 37.20 47.40

step
only Alliance
note Speak with Jern Hornhelm in Thelsamar about Ironband's dig.
opens 13
accept 436
unless 297
goto 1432 37.24 47.38

step
only Alliance
note Accept Gathering Idols from Magmar Fellhew.
opens 13
accept 297
goto 1432 64.90 66.70

step
only Alliance
note Recover the excavation tools from the scaffolding.
opens 13
accept 86613
goto 1432 66.10 66.40

step
only Alliance
note Return Excavation Tools to Magmar Fellhew.
turnin 86613
goto 1432 64.90 66.70

step
only Alliance
note Gather carved stone idols around the excavation dig.
collect 297
goto 1432 68.40 64.80

step
only Alliance
note Return Gathering Idols to Magmar Fellhew.
turnin 297
goto 1432 64.90 66.70

step
only Alliance
note Find Huldar at the southern excavation camp and speak with him.
quest 273
goto 1432 52.20 69.30

step
only Alliance
note Finish Resupplying the Excavation with Huldar.
turnin 273
goto 1432 52.20 69.30

step
only Alliance
note Take After the Ambush from Huldar.
after 273
accept 454
goto 1432 52.20 69.30

step
only Alliance
note Speak with Miran after the ambush.
turnin 454
goto 1432 52.20 69.40

step
only Alliance
note Take Protecting the Shipment from Miran.
after 454
accept 309
goto 1432 52.20 69.40

step
only Alliance
note Escort the powder shipment if Miran's wagon is ready.
tip Stay with the cart. If the escort stalls, hearth back and pick up the later excavation work.
confirm
goto 1432 52.20 69.40

step
only Alliance
note Report the shipment to Prospector Ironband at the dig if the escort finished.
turnin 309
goto 1432 65.93 65.62

step
only Alliance
note Return Ironband's Excavation to Magmar Fellhew.
turnin 436
goto 1432 64.90 66.70

step
only Alliance
note Speak with Marek Ironheart at the Farstrider Lodge.
accept 385
keep 2924 5
goto 1432 81.80 61.70

step
only Alliance
note Hunt crocolisks on the south island of the loch.
collect 385
goto 1432 56.40 54.20

step
only Alliance
note Return Crocolisk Hunting to Marek Ironheart.
turnin 385
goto 1432 81.80 61.70

step
only Alliance
note Accept Hunter's Boast from Daryl the Youngling if you want the timed hunt.
tip This is a fifteen-minute loop. Skip it if you would rather keep questing.
opens 11
accept 257
goto 1432 83.50 65.50

step
only Alliance
note Hunt the lodge beasts before Daryl's timer ends.
kill 257
goto 1432 78.40 61.80
also 1432 74.45 72.53

step
only Alliance
note Return Hunter's Boast to Daryl the Youngling.
turnin 257
goto 1432 83.50 65.50

step
only Alliance
note Take Hunter's Challenge from Daryl the Youngling.
opens 11
after 257
accept 258
goto 1432 83.50 65.50

step
only Alliance
note Hunt elder boars north of the lodge before the second timer ends.
kill 258
goto 1432 75.20 46.40
also 1432 64.94 38.83

step
only Alliance
note Return Hunter's Challenge to Daryl the Youngling.
turnin 258
goto 1432 83.50 65.50

step
only Alliance
note Speak with Vyrin Swiftwind at Farstrider Lodge.
group
opens 15
after 258
accept 271
goto 1432 81.70 64.10

step
only Alliance
note Find Ol' Sooty in the hills west of the loch.
kill 271
goto 1432 37.40 62.20

step
only Alliance
note Daryl the Youngling at the Farstrider Lodge takes the bear's hide.
turnin 271
goto 1432 83.47 65.46

step
only Alliance
note Take the last word of the hunt from Daryl the Youngling.
opens 15
after 271
accept 531
goto 1432 83.47 65.46

step
only Alliance
note Return the last Vyrin work at the lodge.
turnin 531
goto 1432 81.70 64.10

step
only Alliance
note Gnoarn in Ironforge's Tinker Town lost touch with Bingles. Take that lead if you pass through. Skip if you are not going to the city.
opens 12
accept 2039
unless 2038
goto 1455 69.18 50.55

step
only Alliance
note Speak with Bingles Blastenheimer on the island.
turnin 2039
goto 1432 63.60 47.90

step
only Alliance
note Take Bingles' Missing Supplies from Bingles Blastenheimer.
opens 12
accept 2038
goto 1432 63.60 47.90

step
only Alliance
note Recover Bingles's tools from the crashed gyrocopter wrecks.
collect 2038
goto 1432 48.40 30.20 Bingles' Wrench
also 1432 48.38 20.51 Bingles' Screwdriver, Bingles' Hammer
also 1432 54.21 26.60 Bingles' Hammer, Bingles' Blastencapper
each

step
only Alliance
note Return Bingles' Missing Supplies to Bingles Blastenheimer.
turnin 2038
goto 1432 63.60 47.90

step
only Alliance
note Kill Mo'grosh ogres in the northeast camps.
collect 255
goto 1432 62.40 22.40 Mo'grosh Ogre, Mo'grosh Enforcer
also 1432 75.09 15.98 Mo'grosh Brute, Mo'grosh Enforcer
also 1432 70.80 25.59 Mo'grosh Brute, Mo'grosh Ogre, Mo'grosh Enforcer

step
only Alliance
note Return Mercenaries to Magistrate Bluntnose.
turnin 255
goto 1432 34.60 44.40

step
only Alliance
note Speak with Chief Engineer Hinderweir at the Stonewrought Dam.
opens 16
accept 250
goto 1432 46.10 13.60

step
only Alliance
note Inspect the dam site Hinderweir marked.
collect 250
goto 1432 56.10 13.20

step
only Alliance
note Look inside the suspicious barrel at the far end of the dam.
turnin 250
goto 1432 56.05 13.24

step
only Alliance
note The barrel is packed with powder. Take the warning back.
opens 16
after 250
accept 199
goto 1432 56.05 13.24

step
only Alliance
note Find the suspicious barrel under the dam works.
collect 199
goto 1432 56.10 13.20

step
only Alliance
note Return the barrel findings to Chief Engineer Hinderweir.
turnin 199
goto 1432 46.10 13.60

step
only Alliance
note Take A Dark Threat Looms's Ashlan Stonesmirk step from Chief Engineer Hinderweir.
opens 16
after 199
accept 161
goto 1432 46.10 13.60

step
only Alliance
note Take the Dun Algaz tunnel north into the Wetlands. Stick to the road.
goto 1432 25.40 10.40

step
only Alliance
note Follow the north road to Dun Modr. Ashlan Stonesmirk stands by the ruined keep.
goto 1437 50.00 18.20

step
only Alliance
note Hand the strange smelling powder to Ashlan Stonesmirk.
turnin 161
goto 1437 50.00 18.20

step
only Alliance
note Take Ashlan's report for Chief Engineer Hinderweir.
opens 16
after 161
accept 274
goto 1437 50.00 18.20

step
only Alliance
note Ride south through Dun Algaz and back to the Stonewrought Dam.
goto 1432 46.10 13.60

step
only Alliance
note Tell Chief Engineer Hinderweir what Ashlan found.
turnin 274
goto 1432 46.10 13.60

step
only Alliance
note Take the disarming-ingredient hunt from Chief Engineer Hinderweir. The Mo'grosh crystal is a rare drop. Skip if that elite collect is too much.
opens 16
after 274
accept 278
goto 1432 46.10 13.60

step
only Alliance
note Loch lurkers around the dam and Thelsamar drop the venom.
collect 278
goto 1432 35.00 20.00 Lurker Venom

step
only Alliance
note Loch crocolisks drop the tear. The south island is the same hunt as Marek's hide work.
collect 278
goto 1432 56.40 54.20 Crocolisk Tear

step
only Alliance
note Mo'grosh ogres in the northeast camps drop the crystal. The stronghold caves are the densest spawn.
collect 278
goto 1432 69.00 23.00 Mo'grosh Crystal

step
only Alliance
note Return the venom, crystal, and tear to Chief Engineer Hinderweir.
turnin 278
goto 1432 46.10 13.60

step
only Alliance
note Take the dam-keg mix from Chief Engineer Hinderweir.
after 278
optional
opens 16
accept 280
goto 1432 46.10 13.60

step
only Alliance
note Swim to the base of the dam and stir the mixture into the powder keg. It sits in the southeast corner of the wall.
quest 280
goto 1432 51.00 14.00

step
only Alliance
note Set the mixture on the powder keg.
turnin 280
goto 1432 50.60 14.30

step
only Alliance
note The keg fizzles. Take the report back for Chief Engineer Hinderweir.
after 280
optional
opens 16
accept 283
goto 1432 51.00 14.00

step
only Alliance
note Tell Chief Engineer Hinderweir the dam is safe.
turnin 283
goto 1432 46.10 13.60

step
only Dwarf Gnome
note Loch Modan is done for now.
tip Below level 20, take the tram to Stormwind: Westfall and Redridge come first. From 20 on, take the Dun Algaz tunnel north into the Wetlands. Menethil Harbor is the hub.
confirm

step
only Human NightElf Skyborne
note Loch Modan is done for now.
tip Redridge Mountains is the next map. Take the tram to Stormwind, then follow the east road through Elwynn to Lakeshire.
confirm
]],
})
