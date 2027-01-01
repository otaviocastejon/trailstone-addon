-- Original Alliance Riverglades guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 2548 Riverglades, 1453 Stormwind.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "riverglades-alliance",
	title = "Riverglades (Alliance)",
	minLevel = 36,
	maxLevel = 48,
	only = "Alliance",
	next = "hinterlands-alliance",
	text = [[
# Original Trailstone route for Alliance entering Riverglades.
guide Riverglades (Alliance)
level 36 48
only Alliance
next hinterlands-alliance

step
only Alliance
note Ride north from Redridge or fly to Farholde Keep once the path is known. Demar Brant holds the keep yard.
tip Take the Farholde flight path at 60.60, 81.60. Bind at Barracks Master Harlan. Paige Armstrong repairs in the keep.
fly 2548 60.60 81.60
goto 2548 66.70 81.00

step
only Alliance
note Hand Captain Nials' report to Demar Brant.
turnin 95315
goto 2548 66.70 81.00

step
only Alliance
note Hand Watcher Biggs' second shipment to Demar Brant.
turnin 94929
goto 2548 66.70 81.00

step
only Alliance
note Take My Kingdom for a Horse from Demar Brant.
accept 94613
goto 2548 66.70 81.00

step
only Alliance
note Take Curious Trinkets from Ashe Amberhall.
accept 94881
goto 2548 66.80 81.10

step
only Alliance
note Take Scraps of Knowledge from Ashe Amberhall.
accept 94879
goto 2548 66.80 81.10

step
only Alliance
note Take Stuff 'Em and Stick 'Em from Ember Bladewhisper.
accept 95156
goto 2548 66.20 79.60

step
only Alliance
note Take WANTED: Ghostmaw from the wanted poster in Farholde.
group
opens 38
accept 95991
goto 2548 65.70 80.90

step
only Alliance
note Pick up hay on the fields at Wheeler's Grange.
collect 95156
goto 2548 54.90 75.50

step
only Alliance
note Speak with Benjy Wheeler about the missing horses.
turnin 94613
goto 2548 54.90 73.00

step
only Alliance
note Take the track hunt from Benjy Wheeler.
after 94613
accept 94615
goto 2548 54.90 73.00

step
only Alliance
note Take Freshwater Fiends from Benjy Wheeler.
optional
accept 94614
goto 2548 54.90 73.00

step
only Alliance
note Trace the pawprints in front of the stables.
collect 94615
goto 2548 54.60 78.10

step
only Alliance
note Return the pawprint tracing to Benjy Wheeler.
turnin 94615
goto 2548 54.90 73.00

step
only Alliance
note Take the sootfur hunt from Benjy Wheeler.
after 94615
accept 94617
goto 2548 54.90 73.00

step
only Alliance
note Take Wheeler's Fleeing Steeds from Benjy Wheeler.
after 94615
optional
accept 94618
goto 2548 54.90 73.00

step
only Alliance
note Kill Mudfin oracles and warriors on the river west of Wheeler's Grange.
kill 94614
goto 2548 48.80 73.80

step
only Alliance
note Kill Sootfur in the cave south of the farm and loot its pelt.
collect 94617
goto 2548 54.90 84.90

step
only Alliance
note Find the lost horse by the oxbow pond north of the farm and feed it.
quest 94618
goto 2548 53.40 66.40

step
only Alliance
note Hand the feed to the lost horse.
turnin 94618
goto 2548 53.40 66.40

step
only Alliance
note Take Rescue Roundup from the lost horse.
after 94618
accept 94992
goto 2548 53.40 66.40

step
only Alliance
note Walk the horse south to Wheeler's Grange. Coyotes ambush on the road.
quest 94992
goto 2548 54.90 73.00

step
only Alliance
note Return the murloc hunt, the sootfur pelt, and the rescued horse to Benjy Wheeler.
turnin 94614
turnin 94617
turnin 94992
goto 2548 54.90 73.00

step
only Alliance
note Return the hay to Ember Bladewhisper.
turnin 95156
goto 2548 66.20 79.60

step
only Alliance
note Take the sharpening-stone request from Ember Bladewhisper.
after 95156
accept 95184
keep 7964 8 quiet
goto 2548 66.20 79.60

step
only Alliance
note Get eight Solid Sharpening Stones for Ember.
tip Buy them from a blacksmith or the auction house if you cannot craft them.
collect 95184
goto 2548 66.20 79.60

step
only Alliance
note Return the sharpening stones to Ember Bladewhisper.
turnin 95184
goto 2548 66.20 79.60

step
only Alliance
note Take Eyes for the Watchman from Eleanor Holmsby on the southern ranch.
accept 94999
goto 2548 43.40 82.40

step
only Alliance
note Deliver Eleanor's care package to Watcher Fredericks at Southern Watch.
turnin 94999
goto 2548 36.40 75.80

step
only Alliance
note Take The Lost Scout from Scout Bolain, wounded on the west road into the Bristle Hills.
accept 95147
goto 2548 23.70 67.80

step
only Alliance
note Deliver Bolain's report to Cedric Dalton at Southern Watch.
turnin 95147
goto 2548 39.60 74.70

step
only Alliance
note Take Southern Watch Gnoll Report from Cedric Dalton at Southern Watch.
after 95147
accept 95148
goto 2548 39.60 74.70

step
only Alliance
note Take Gnoll Infestation from Cedric Dalton.
accept 94678
goto 2548 39.60 74.70

step
only Alliance
note Carry Dalton's gnoll report to Demar Brant.
turnin 95148
goto 2548 66.70 81.00

step
only Alliance
note Kill Redridge mystics, trappers, and brutes in the Bristle Hills.
kill 94678
goto 2548 18.40 68.10

step
only Alliance
note Return Gnoll Infestation to Cedric Dalton.
turnin 94678
goto 2548 39.60 74.70

step
only Alliance
note Take Snargl's Snout from Cedric Dalton.
optional
group
accept 94679
goto 2548 39.60 74.70

step
only Alliance
note Kill Snargl in his cave among the Bristle Hills and loot his snout.
tip Pull him away from his guards.
collect 94679
goto 2548 16.00 73.20

step
only Alliance
note Return Snargl's snout to Cedric Dalton.
turnin 94679
goto 2548 39.60 74.70

step
only Alliance
note Take Unsavory Plant Food from Halligan Turner at the logging camp.
accept 94842
goto 2548 41.20 62.90

step
only Alliance
note Pick up fresh manure on Meadowsbrook farm, south of the camp.
collect 94842
goto 2548 45.20 80.10 Fresh Manure

step
only Alliance
note Kill jumbo crawfish along the river and loot their shells.
collect 94842
goto 2548 43.40 51.30 Jumbo Crawfish Shell

step
only Alliance
note Kill Mudfin murlocs and tideskimmers and loot their heads.
collect 94842
goto 2548 42.90 59.00 Mudfin Murloc Head

step
only Alliance
note Return the fertilizer ingredients to Halligan Turner.
turnin 94842
goto 2548 41.20 62.90

step
only Alliance
note Take the planting kit from Halligan Turner.
after 94842
accept 94843
goto 2548 41.20 62.90

step
only Alliance
note Plant five saplings in the loamy soil west of the mill, near the spiders.
quest 94843
goto 2548 38.70 62.60

step
only Alliance
note Return the planting work to Halligan Turner.
turnin 94843
goto 2548 41.20 62.90

step
only Alliance
note Take Saving Sunnyglade from Demar Brant.
accept 94877
goto 2548 66.70 81.00

step
only Alliance
note Kill Twilight raiders, shadowmancers, and neophytes in Sunnyglade.
kill 94877
goto 2548 46.00 49.50

step
only Alliance
note Kill Twilight shadowmancers and neophytes and loot their charms for Ashe.
collect 94881
goto 2548 47.10 48.20

step
only Alliance
note Pick up Twilight pages from the crates inside the ruined houses in Sunnyglade.
collect 94879
goto 2548 45.80 50.10

step
only Alliance
note Return Saving Sunnyglade to Demar Brant.
turnin 94877
goto 2548 66.70 81.00

step
only Alliance
note Take the field report for Cornelius from Demar Brant.
after 94877
accept 95329
goto 2548 66.70 81.00

step
only Alliance
note Return the charms to Ashe Amberhall.
turnin 94881
goto 2548 66.80 81.10

step
only Alliance
note Take the thrall capture from Ashe Amberhall.
after 94881
optional
accept 94907
goto 2548 66.80 81.10

step
only Alliance
note Return the Twilight pages to Ashe Amberhall.
turnin 94879
goto 2548 66.80 81.10

step
only Alliance
note Take Apple of My Eye from Tessa Dawnbright in Farholde.
after 94877
accept 95561
goto 2548 63.80 82.20

step
only Alliance
note Pick up fresh apples under the red apple trees around the keep and near the cathedral.
tip Leave the rotten ones.
collect 95561
goto 2548 63.00 83.80

step
only Alliance
note Return the apples to Tessa Dawnbright.
turnin 95561
goto 2548 63.80 82.20

step
only Alliance
note Take the coyote pelts from Tessa.
after 95561
accept 95913
goto 2548 63.80 82.20

step
only Alliance
note Kill plains coyotes west of Farholde and loot their pelts.
collect 95913
goto 2548 52.80 84.80

step
only Alliance
note Return the pelts to Tessa Dawnbright.
turnin 95913
goto 2548 63.80 82.20

step
only Alliance
note Take the search for Gray Dawnbright from Tessa.
after 95913
accept 95961
goto 2548 63.80 82.20

step
only Alliance
note Take What We Lost from Farmer Elbrim at the ruined farm.
accept 94829
goto 2548 52.80 42.40

step
only Alliance
note Kill Twilight Raiders around Sunnyglade and loot the farmers' mementos.
collect 94829
goto 2548 48.90 49.40

step
only Alliance
note Bury each memento in the loose soil at the graveyard west of Elbrim's farm.
quest 94829
goto 2548 48.33 43.82

step
only Alliance
note Return What We Lost to Farmer Elbrim.
turnin 94829
goto 2548 52.80 42.40

step
only Alliance
note Take the barn search from Farmer Elbrim.
after 94829
accept 94858
goto 2548 52.80 42.40

step
only Alliance
note Take the discarded doll in the barn, behind the converted farmer.
collect 94858
goto 2548 53.70 44.80 Discarded Doll

step
only Alliance
note Kill the Converted Farmer in the barn for the damaged locket.
collect 94858
goto 2548 53.00 44.80 Damaged Locket

step
only Alliance
note Return Elbrim's family belongings to him.
turnin 94858
goto 2548 52.80 42.40

step
only Alliance
note Kill Twilight cultists until the Field Marshal's Log drops.
collect 94885
goto 2548 51.00 46.00

step
only Alliance
note Use the Field Marshal's Log in your bags. It starts a quest.
drop 266427
accept 94885

step
only Alliance
note Return Field Marshal's Log to Demar Brant.
turnin 94885
goto 2548 66.70 81.00

step
only Alliance
note Take the search for Marshal Ryan from Demar Brant.
after 94885
accept 94887
goto 2548 66.70 81.00

step
only Alliance
note Summon a Twilight thrall at the conduit on top of the south tower in Twilight's Shroud, weaken it, then use Amberhall's soulstone.
quest 94907
goto 2548 26.57 47.28

step
only Alliance
note Return the captured thrall to Ashe Amberhall.
turnin 94907
goto 2548 66.80 81.10

step
only Alliance
note Take The Western Front from Demar Brant.
opens 38
after 94879
accept 94886
goto 2548 66.70 81.00

step
only Alliance
note Report to Watcher Cornelius at Terral's Watch.
turnin 95329
goto 2548 59.50 64.00

step
only Alliance
note Take the poacher hunt from Watcher Cornelius.
accept 94924
goto 2548 59.50 64.00

step
only Alliance
note Kill Rog'mar poachers on the central plains north of Terral's Watch.
kill 94924
goto 2548 58.30 53.10

step
only Alliance
note Return Hunting the Hunters to Watcher Cornelius.
turnin 94924
goto 2548 59.50 64.00

step
only Alliance
note Take the trainee hunt from Watcher Cornelius.
after 94924
accept 95064
goto 2548 59.50 64.00

step
only Alliance
note Take the supply raid from Watcher Cornelius.
after 94924
accept 95426
goto 2548 59.50 64.00

step
only Alliance
note Take the lion-hide hunt from Watcher Cornelius.
accept 94925
goto 2548 59.50 64.00

step
only Alliance
note Kill Rog'mar trainees on the grounds north of the Horde camp.
kill 95064
goto 2548 59.80 37.30

step
only Alliance
note Take the Horde supply crates at the training camps north of Rog'mar.
collect 95426
goto 2548 61.10 35.90

step
only Alliance
note Kill Wildplains lions on the central hill and loot prized hides.
collect 94925
goto 2548 58.10 54.70

step
only Alliance
note Return the trainee hunt, the crates, and the lion hides to Watcher Cornelius.
turnin 95064
turnin 95426
turnin 94925
goto 2548 59.50 64.00

step
only Alliance
note Take The Rog'mar Situation from Watcher Cornelius.
after 95064 95426
optional
accept 95066
goto 2548 59.50 64.00

step
only Alliance
note Take the Powderfuse delivery from Watcher Cornelius.
after 94925
accept 94928
goto 2548 59.50 64.00

step
only Alliance
note Deliver the Rog'mar report to Demar Brant.
turnin 95066
goto 2548 66.70 81.00

step
only Alliance
note Deliver the lion pelts to Friz Frazzlespark at Powderfuse Port.
turnin 94928
goto 2548 77.10 52.90

step
only Alliance
note Take the smuggled-goods job from Friz Frazzlespark.
opens 38
accept 95288
goto 2548 77.10 52.90

step
only Alliance
note Kill Eastsea buccaneers and musketeers on the Powderfuse shore and loot the smuggled goods.
collect 95288
goto 2548 85.70 38.00

step
only Alliance
note Return the smuggled goods to Friz Frazzlespark.
turnin 95288
goto 2548 77.10 52.90

step
only Alliance
note Take the crate for Captain Bentcoin from Friz Frazzlespark.
opens 38
after 95288
accept 95293
goto 2548 77.10 52.90

step
only Alliance
note Bring the crate to Captain Bentcoin on his ship along Eastwind Shore.
turnin 95293
goto 2548 91.20 39.70

step
only Alliance
note Take WANTED: Trapclaw from the wanted poster at Powderfuse.
accept 95254
goto 2548 78.50 53.90

step
only Alliance
note Kill the crab Trapclaw on the sea floor under the Powderfuse docks and loot his pincer.
tip Pull him away from the guards.
collect 95254
goto 2548 84.40 51.20

step
only Alliance
note Return Trapclaw's pincer to Fimbo Greasemitz.
turnin 95254
goto 2548 79.00 54.20

step
only Alliance
note Speak with Gray Dawnbright at Powderfuse Port.
turnin 95961
goto 2548 78.80 54.20

step
only Alliance
note Take Goes Down Smooth from Innkeeper Zizplink.
after 95961
accept 95988
goto 2548 78.80 54.00

step
only Alliance
note Kill shore crawlers along the Powderfuse coast and loot crawler spittle.
collect 95988
goto 2548 86.20 34.10 Crawler Spittle

step
only Alliance
note Buy Fresh Chum from Gritta Chumwater, Goblin Degreaser from Kor'gar, and Expired Poison from Krikshank.
collect 95988
goto 2548 78.40 55.00 Fresh Chum, Goblin Degreaser, Expired Poison

step
only Alliance
note Return the ingredients to Innkeeper Zizplink.
turnin 95988
goto 2548 78.80 54.00

step
only Alliance
note Take the mug for Gray from Innkeeper Zizplink.
after 95988
accept 95957
goto 2548 78.80 54.00

step
only Alliance
note Give Zizplink's mug to Gray Dawnbright.
turnin 95957
goto 2548 78.80 54.20

step
only Alliance
note Take Her World from Gray Dawnbright.
after 95957
accept 95975
goto 2548 78.80 54.20

step
only Alliance
note Pick wildflowers on the plains around the central river.
collect 95975
goto 2548 63.10 58.50
also 2548 58.30 56.22
also 2548 70.38 50.54

step
only Alliance
note Deliver the wildflowers to Tessa Dawnbright in Farholde Keep.
turnin 95975
goto 2548 63.80 82.20

step
only Alliance
note Kill Ghostmaw, the white crocolisk that patrols the rivers, and loot the fang.
collect 95991
goto 2548 63.40 37.20

step
only Alliance
note Return Ghostmaw's fang to Wheatley in Farholde Keep.
turnin 95991
goto 2548 63.50 85.10

step
only Alliance
note Find Marshal Ryan outside the northwest house in Twilight's Shroud.
quest 94887
goto 2548 26.20 40.80

step
only Alliance
note Speak with Marshal Ryan again.
turnin 94887
goto 2548 26.20 40.80

step
only Alliance
note Take Dying Wish from Marshal Ryan.
after 94887
accept 94892
goto 2548 26.20 40.80

step
only Alliance
note Report to Sergeant Riftan near Twilight's Shroud.
turnin 94886
goto 2548 30.70 49.10

step
only Alliance
note Take the mine-cave hunt from Sergeant Riftan.
opens 38
after 94886
accept 96015
goto 2548 30.70 49.10

step
only Alliance
note Take the path work from Sergeant Riftan.
opens 38
after 94886
accept 94889
goto 2548 30.70 49.10

step
only Alliance
note Take the rescued-scout hunt from Sergeant Riftan.
opens 38
after 94886
accept 94888
goto 2548 30.70 49.10

step
only Alliance
note Kill ogre miners and Twilight subjugators in the mine cave outside the cult fort.
tip The cave is at the base of the mountains.
kill 96015
goto 2548 27.70 36.80

step
only Alliance
note Return the mine work to Sergeant Riftan.
turnin 96015
goto 2548 30.70 49.10

step
only Alliance
note Kill Twilight fanatics, corrupters, and champions in Twilight's Shroud.
kill 94889
goto 2548 28.50 42.90

step
only Alliance
note Kill Twilight champions and loot the cage keys.
collect 94888
goto 2548 28.40 48.30

step
only Alliance
note Free five Farholde scouts from the cages inside Twilight's Shroud.
quest 94888
goto 2548 28.40 48.30

step
only Alliance
note Return Carving a Path and No Soldier Left Behind to Sergeant Riftan.
turnin 94889
turnin 94888
goto 2548 30.70 49.10

step
only Alliance
note Take Kilgar's hunt from Sergeant Riftan.
group
opens 38
after 94888 94889
accept 94890
goto 2548 30.70 49.10

step
only Alliance
note Kill Overlord Kilgar deep in Twilight's Shroud with your group and loot his head.
collect 94890
goto 2548 25.90 44.20

step
only Alliance
note Return Kilgar's head to Sergeant Riftan.
turnin 94890
goto 2548 30.70 49.10

step
only Alliance
note Take the keep delivery from Sergeant Riftan.
opens 38
after 94890
accept 94891
goto 2548 30.70 49.10

step
only Alliance
note Deliver Kilgar's head to Ashe Amberhall in Farholde Keep.
turnin 94891
goto 2548 66.80 81.10

step
only Alliance
note Return Marshal Ryan's crest to Demar Brant.
turnin 94892
goto 2548 66.70 81.00

step
only Alliance
note Take the Stormwind delivery from Demar Brant.
after 94892
accept 94893
goto 2548 66.70 81.00

step
only Alliance
note Deliver Marshal Ryan's crest to Abigail Lawson in Stormwind's Cathedral Square.
turnin 94893
goto 1453 50.20 51.70

step
only Alliance
note Riverglades is done. The Hinterlands are the next Alliance map.
tip Fly to Aerie Peak if the path is known, or fly to Ironforge and ride north through the Wetlands and Arathi.
confirm
]],
})
