-- Original Alliance return to Stormwind and Duskwood. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1453 Stormwind City, 1431 Duskwood, 1436 Westfall, 1429 Elwynn Forest, 1437 Wetlands, 1424 Hillsbrad Foothills.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "duskwood-return",
	title = "Return to Duskwood (Alliance)",
	minLevel = 24,
	maxLevel = 33,
	only = "Alliance",
	next = "hillsbrad-alliance",
	text = [[
# Original Trailstone route for the Alliance between the Wetlands and Hillsbrad.
guide Return to Duskwood (Alliance)
level 24 33
fits 25
only Alliance
next hillsbrad-alliance

step
only Alliance
note Take the flight from Menethil Harbor to Stormwind.
tip Without that path, fly to Ironforge and ride the Deeprun Tram.
nopath
fly 1453 71.00 72.60
goto 1437 9.60 59.60

step
only Alliance
note Show the Menethil Statuette to Highlord Bolvar Fordragon in Stormwind Keep.
turnin 98190
goto 1453 80.20 38.40

step
only Alliance
note Take the statuette on toward Lord Grayson Shadowbreaker. The cathedral is on your way later.
accept 98191
goto 1453 80.20 38.40

step
only Alliance
note Fly to Darkshire.
tip On foot, go south to Goldshire, follow the road east to the edge of Redridge, then turn south.
nopath
fly 1431 77.5 44.3
goto 1453 71.00 72.60

step
only Alliance
note Accept The Totem of Infliction from Madame Eva.
accept 101
goto 1431 75.80 45.30

step
only Alliance
note Accept Look To The Stars from Viktori Prism'Antras.
accept 174
keep 4371 1
goto 1431 79.80 48.00

step
only Alliance
note Take The Night Watch's next count from Commander Althea.
after 56
accept 57
goto 1431 73.50 46.80

step
only Alliance
note Buy a bronze tube from the vendor beside Viktori if you do not already have one.
tip Darkshire's neighbor sells the tube. Stormwind trade-goods vendors do too.
collect 174
goto 1431 78.09 48.31

step
only Alliance
note Return the bronze tube to Viktori Prism'Antras.
turnin 174
goto 1431 79.80 48.00

step
only Alliance
note Take Look To The Stars from Viktori Prism'Antras.
after 174
accept 175
goto 1431 79.80 48.00

step
only Alliance
note Speak with Blind Mary about the looking glass.
turnin 175
goto 1431 82.00 59.10

step
only Alliance
note Take Look To The Stars from Blind Mary.
after 175
accept 177
goto 1431 82.00 59.10

step
only Alliance
note Recover Blind Mary's looking glass from the Insane Ghoul in Tranquil Gardens.
collect 177
goto 1431 80.90 72.00

step
only Alliance
note Gather ghoul fangs, skeleton fingers, and spider venom for Madame Eva's totem.
collect 101
goto 1431 80.10 70.00 Skeleton Finger
also 1431 77.86 33.54 Ghoul Fang
also 1431 68.62 20.24 Vial of Spider Venom

step
only Alliance
note Return the looking glass to Viktori Prism'Antras.
turnin 177
goto 1431 79.80 48.00

step
only Alliance
note Return the totem reagents to Madame Eva.
turnin 101
goto 1431 75.80 45.30

step
only Alliance
note The lost stalkers in the woods can drop a dagger. Use it to start Ira's Dagger.
optional
accept 96137
goto 1431 54.00 60.70

step
only Alliance
note Young black ravagers roam south of the road. The grown ones keep to the woods farther out.
kill 96137
goto 1431 54.60 63.80 Young Black Ravager
also 1431 66.1 28.7 Black Ravager
also 1431 59.7 57.8 Black Ravager

step
only Alliance
note The lost defenders by Addle's Stead can drop a sword. Use it to start Silvia's Sword.
optional
accept 79363
goto 1431 21.50 67.80

step
only Alliance
note The same yard holds the night blades and enchanters. Interrupt the enchanters when you can.
kill 79363
goto 1431 22.60 71.60 Defias Night Blade
also 1431 21.4 73.4 Defias Enchanter

step
only Alliance
note Take Sven's Revenge from Sven Yorgen.
accept 95
goto 1431 7.80 34.10

step
only Alliance
note The flesh eaters in Raven Hill Cemetery can drop an old book. Read it to start An Old History Book.
optional
accept 337
goto 1431 25.40 36.00

step
only Alliance
note The lost knights in the cemetery can drop a shield. Use it to start Grant's Shield.
optional
accept 79362
goto 1431 19.70 37.20

step
only Alliance
note One of the skeletons in the cemetery still carries the mace.
collect 79362
goto 1431 20.60 46.40

step
only Alliance
note Hunt the tougher skeletons for the second Night Watch count.
kill 57
goto 1431 79.67 61.87 Skeletal Horror
also 1431 22.93 43.46 Skeletal Fiend, Skeletal Horror
also 1431 15.28 46.38 Skeletal Fiend, Skeletal Horror

step
only Alliance
note Take Ghoulish Effigy from Abercrombie.
after 159
accept 133
goto 1431 28.10 31.50

step
only Alliance
note Gather ghoul ribs around Raven Hill for Abercrombie's effigy.
collect 133
goto 1431 20.40 34.90

step
only Alliance
note Return the ghoul ribs to Abercrombie.
turnin 133
goto 1431 28.10 31.50

step
only Alliance
note Search Sven's farm for what was buried behind the old stump.
turnin 95
goto 1431 49.90 77.70

step
only Alliance
note Take Sven's Camp from the farm stash.
after 95
accept 230
goto 1431 49.90 77.70

step
only Alliance
note Take the farm book back to Sven.
turnin 230
goto 1431 7.80 34.10

step
only Alliance
note Take The Shadowy Figure from Sven Yorgen.
after 230
accept 262
goto 1431 7.80 34.10

step
only Alliance
note Show the farm book to Madame Eva in Darkshire.
turnin 262
goto 1431 75.80 45.30

step
only Alliance
note Take The Shadowy Search Continues from Madame Eva.
after 262
accept 265
goto 1431 75.80 45.30

step
only Alliance
note Return the second Night Watch count to Commander Althea.
turnin 57
goto 1431 73.50 46.80

step
only Alliance
note Ask Clerk Daltry about the shadowy figure.
turnin 265
goto 1431 72.50 46.90

step
only Alliance
note Take Inquire at the Inn from Clerk Daltry.
after 265
accept 266
goto 1431 72.50 46.90

step
only Alliance
note Ask Tavernkeep Smitts what the inn remembers.
turnin 266
goto 1431 73.80 44.50

step
only Alliance
note Take Finding the Shadowy Figure from Tavernkeep Smitts.
after 266
accept 453
goto 1431 73.80 44.50

step
only Alliance
note Take The Legend of Stalvan from Madame Eva. It is a long story with little fighting.
accept 66
goto 1431 75.80 45.30

step
only Alliance
note Ask Clerk Daltry in the town hall about Stalvan.
turnin 66
goto 1431 72.50 46.90

step
only Alliance
note Take the next part of the story from Daltry. It leads to Moonbrook in Westfall.
after 66
accept 67
goto 1431 72.50 46.90

step
only Alliance
note Hunt Nightbane worgen for Calor in Darkshire.
accept 173
goto 1431 75.80 47.60

step
only Alliance
note Kill the Nightbane Shadow Weavers east of the road.
kill 173
goto 1431 61.90 52.00
also 1431 63.39 44.21
also 1431 63.46 37.17
also 1431 63.30 70.26

step
only Alliance
note Return the first worgen count to Calor.
turnin 173
goto 1431 75.80 47.60

step
only Alliance
note Take Worgen in the Woods from Calor.
after 173
accept 221
goto 1431 75.80 47.60

step
only Alliance
note Hunt Nightbane Dark Runners south of Darkshire.
kill 221
goto 1431 65.10 67.40

step
only Alliance
note Return the second worgen count to Calor.
turnin 221
goto 1431 75.80 47.60

step
only Alliance
note Follow the inn clues back to Jitters at Raven Hill.
turnin 453
goto 1431 18.40 56.40

step
only Alliance
note Take Return to Sven from Jitters.
after 453
accept 268
goto 1431 18.40 56.40

step
only Alliance
note Return Jitters' finished journal to Sven.
turnin 268
goto 1431 7.80 34.10

step
only Alliance
note Sven has one more test for you. Take Proving Your Worth.
after 268
accept 323
goto 1431 7.80 34.10

step
only Alliance
note Raiders, healers, and warders crowd the northwest mausoleum. Drop the healers first.
kill 323
goto 1431 17.20 34.90 Skeletal Raider
also 1431 16.7 37.8 Skeletal Healer
also 1431 16 34.6 Skeletal Warder

step
only Alliance
note Tell Sven it is done.
turnin 323
goto 1431 7.80 34.10

step
only Alliance
note Take Seeking Wisdom from Sven.
after 323
accept 269
goto 1431 7.80 34.10

step
only Alliance
note Westfall is just across the river. Search the old footlocker in the Moonbrook schoolhouse.
turnin 67
goto 1436 41.50 66.70

step
only Alliance
note Take the unsent letter from the footlocker.
after 67
accept 68
goto 1436 41.50 66.70

step
only Alliance
note Fly from Sentinel Hill back to Darkshire.
fly 1431 77.5 44.3
goto 1436 56.50 52.60

step
only Alliance
note Show Daltry the letter.
turnin 68
goto 1431 72.50 46.90

step
only Alliance
note Take the next part of the story. It leads to the Goldshire inn.
after 68
accept 69
goto 1431 72.50 46.90

step
only Alliance
note Tell Sirra about the dagger.
turnin 96137
goto 1431 72.60 47.60

step
only Alliance
note Tell Sirra about the sword.
turnin 79363
goto 1431 72.60 47.60

step
only Alliance
note Show Sirra the shield and the mace.
turnin 79362
goto 1431 72.60 47.60

step
only Alliance
note Fly to Stormwind.
fly 1453 71 72.6
goto 1431 77.50 44.30

step
only Alliance
note Bring the statuette to Lord Grayson Shadowbreaker in the cathedral.
turnin 98191
goto 1453 48.40 50.20

step
only Alliance
note Take The Shamed Lieutenant from Lord Grayson. It ends in Southshore.
after 98191
accept 98219
unless 536
goto 1453 48.40 50.20

step
only Alliance
note Show Bishop Farthing the journal.
turnin 269
goto 1453 49.90 46.00

step
only Alliance
note Take The Doomed Fleet from Bishop Farthing.
after 269
accept 270
goto 1453 49.90 46.00

step
only Alliance
note Return the old book to Milton Sheaf in the keep library.
turnin 337
goto 1453 77.10 30.20

step
only Alliance
note Take The Missing Diplomat from Thomas in the Cathedral of Light.
opens 28
accept 1274
goto 1453 49.60 44.50

step
only Alliance
note Speak with Bishop DeLavey, also in the keep.
turnin 1274
goto 1453 80.20 44.10

step
only Alliance
note Take the search for Jorgen from Bishop DeLavey.
opens 28
after 1274
accept 1241
goto 1453 80.20 44.10

step
only Alliance
note Jorgen fishes on the south side of the city.
turnin 1241
goto 1453 76.30 85.10

step
only Alliance
note Take Jorgen's sealed note.
opens 28
after 1241
accept 1242
goto 1453 76.30 85.10

step
only Alliance
note Elling Trias runs the cheese shop in the Trade District.
turnin 1242
goto 1453 66.00 74.10

step
only Alliance
note Take Elling's note for Darkshire.
opens 28
after 1242
accept 1243
goto 1453 66.00 74.10

step
only Alliance
note Walk down to Goldshire and ask Innkeeper Farley about Stalvan.
turnin 69
goto 1429 43.80 65.80

step
only Alliance
note Take the next part from Farley.
after 69
accept 70
goto 1429 43.80 65.80

step
only Alliance
note The chest with the letter is upstairs in the inn.
collect 70
goto 1429 44.30 65.80

step
only Alliance
note Bring the letter to Caretaker Folsom by the Stormwind canals.
turnin 70
goto 1453 42.50 72.40

step
only Alliance
note Take the next part from Folsom.
after 70
accept 72
goto 1453 42.50 72.40

step
only Alliance
note The sealed crate is right beside Folsom.
turnin 72
goto 1453 42.50 72.10

step
only Alliance
note Take the torn journal page from the crate.
after 72
accept 74
goto 1453 42.50 72.10

step
only Alliance
note Follow the Elwynn road east to Eastvale and speak with Marshal Haggard.
turnin 74
goto 1429 84.60 69.40

step
only Alliance
note Take the next part from Haggard.
after 74
accept 75
goto 1429 84.60 69.40

step
only Alliance
note Haggard's chest is upstairs in the house.
collect 75
goto 1429 85.70 69.50

step
only Alliance
note Show Haggard the faded page.
turnin 75
goto 1429 84.60 69.40

step
only Alliance
note Take the page on to Darkshire.
after 75
accept 78
goto 1429 84.60 69.40

step
only Alliance
note Take the road east, then south at the Redridge border. Show Tavernkeep Smitts the page.
turnin 78
goto 1431 73.80 44.50

step
only Alliance
note Take the muddy page from Smitts.
after 78
accept 79
goto 1431 73.80 44.50

step
only Alliance
note Bring the page to Commander Althea Ebonlocke.
turnin 79
goto 1431 73.50 46.80

step
only Alliance
note Take the bloodstained page from the commander.
after 79
accept 80
goto 1431 73.50 46.80

step
only Alliance
note Show Daltry the last page.
turnin 80
goto 1431 72.50 46.90

step
only Alliance
note Take Daltry's findings back.
after 80
accept 97
goto 1431 72.50 46.90

step
only Alliance
note Tell the commander what Daltry found.
turnin 97
goto 1431 73.50 46.80

step
only Alliance
note Give the note to Watcher Backus on the Darkshire road.
turnin 1243
goto 1431 74.80 44.20

step
only Alliance
note Take the hunt for the Defias docket from Backus.
opens 28
after 1243
accept 1244
goto 1431 74.80 44.20

step
only Alliance
note Take the last worgen hunt from Calor.
after 221
accept 222
goto 1431 75.80 47.60

step
only Alliance
note The worgen hold Brightwood Grove and the south edge of the forest. They hit hard, so pull one at a time.
kill 222
goto 1431 71.60 71.70 Nightbane Vile Fang
also 1431 63.1 80.3 Nightbane Tainted One

step
only Alliance
note Report the hunt to Calor.
turnin 222
goto 1431 75.80 47.60

step
only Alliance
note Take Calor's note for Jonathan Carevin.
after 222
accept 223
goto 1431 75.80 47.60

step
only Alliance
note Carevin's house is just down the street.
turnin 223
goto 1431 75.30 49.00

step
only Alliance
note Take The Night Watch's last count from Commander Althea.
after 57
accept 58
goto 1431 73.50 46.80

step
only Alliance
note Take Look To The Stars from Viktori Prism'Antras.
after 177
accept 181
goto 1431 79.80 48.00

step
only Alliance
note The lost watchers farther west can drop a bow. Use it to start Merrick's Bow.
optional
accept 96138
goto 1431 42.80 69.40

step
only Alliance
note The docket is in a strongbox at Addle's Stead. Clear the yard before you open it.
collect 1244
goto 1431 23.90 72.10

step
only Alliance
note Clear the plague spreaders in the eastern Raven Hill mausoleum.
kill 58
goto 1431 23.40 36.80

step
only Alliance
note Take Ogre Thieves from Abercrombie.
after 133
accept 134
goto 1431 28.10 31.50

step
only Alliance
note Warriors and taskmasters stand around the ogre mound.
kill 96138
goto 1431 35.30 79.30 Splinter Fist Warrior
also 1431 36.6 72.4 Splinter Fist Taskmaster

step
only Alliance
note Find Zzarc'Vul in the Vul'Gol ogre cave south of Darkshire and take his monocle. Skip if you are not ready for that cave.
tip Zzarc'Vul sits in the lower chamber.
collect 181
via 1431 34.10 76.80 Ogre cave
goto 1431 37.00 82.80

step
only Alliance
note Recover Abercrombie's crate from the Vul'Gol ogre mound.
collect 134
goto 1431 36.20 73.30

step
only Alliance
note Return the ogre crate to Abercrombie.
turnin 134
goto 1431 28.10 31.50

step
only Alliance
note Take Note to the Mayor from Abercrombie.
after 134
accept 160
goto 1431 28.10 31.50

step
only Alliance
note Tell Sirra about the bow.
turnin 96138
goto 1431 72.60 47.60

step
only Alliance
note Return the last Night Watch count to Commander Althea.
turnin 58
goto 1431 73.50 46.80

step
only Alliance
note Return Look To The Stars to Viktori Prism'Antras.
turnin 181
goto 1431 79.80 48.00

step
only Alliance
note Give Backus the docket.
turnin 1244
goto 1431 74.80 44.20

step
only Alliance
note Take Backus's word back to Elling Trias.
opens 28
after 1244
accept 1245
goto 1431 74.80 44.20

step
only Alliance
note Take Abercrombie's letter to Lord Ello Ebonlocke.
turnin 160
goto 1431 71.90 46.40

step
only Alliance
note Take Translate Abercrombie's Note from Lord Ello Ebonlocke.
after 160
accept 251
goto 1431 71.90 46.40

step
only Alliance
note Ask Sirra Von'Indi to read the letter.
turnin 251
goto 1431 72.60 47.60

step
only Alliance
note Take Wait for Sirra to Finish from Sirra Von'Indi.
after 251
accept 401
goto 1431 72.60 47.60

step
only Alliance
note Wait a moment, then speak with Sirra again.
turnin 401
goto 1431 72.60 47.60

step
only Alliance
note Take Translation to Ello from Sirra Von'Indi.
after 401
accept 252
goto 1431 72.60 47.60

step
only Alliance
note Carry the translation back to Lord Ello Ebonlocke.
turnin 252
goto 1431 71.90 46.40

step
only Alliance
note Take Bride of the Embalmer from Lord Ello Ebonlocke.
group
after 252
accept 253
goto 1431 71.90 46.40

step
only Alliance
note Take the hunt for Stalvan Mistmantle.
after 97
accept 98
goto 1431 73.50 46.80

step
only Alliance
note Stalvan lives in Manor Mistmantle, north of Darkshire. He is level 32, so save your strongest abilities for him.
collect 98
goto 1431 77.40 36.20

step
only Alliance
note Show Madame Eva the family ring.
turnin 98
goto 1431 75.80 45.30

step
only Alliance
note Find Eliza's grave in Raven Hill Cemetery and recover the embalmer's heart.
tip Eliza is a hard fight. Bring a partner if the graveyard packs overwhelm you.
collect 253
goto 1431 28.80 31.80

step
only Alliance
note Return the embalmer's heart to Lord Ello Ebonlocke.
turnin 253
goto 1431 71.90 46.40

step
only Alliance
note Fly to Stormwind.
fly 1453 71 72.6
goto 1431 77.50 44.30

step
only Alliance
note Give Elling the docket.
turnin 1245
goto 1453 66.00 74.10

step
only Alliance
note Elling names a man in the Old Town. Take the next part.
opens 28
after 1245
accept 1246
goto 1453 66.00 74.10

step
only Alliance
note Speak with Dashel Stonefist.
turnin 1246
goto 1453 74.30 59.20

step
only Alliance
note Dashel will not talk without a fight, and he has friends. Be at full health before you accept.
opens 28
after 1246
accept 1447
goto 1453 74.30 59.20

step
only Alliance
note Beat Dashel until he gives up.
kill 1447
goto 1453 74.30 59.20

step
only Alliance
note Speak with Dashel again.
turnin 1447
goto 1453 74.30 59.20

step
only Alliance
note Take Dashel's answer.
opens 28
after 1447
accept 1247
goto 1453 74.30 59.20

step
only Alliance
note Tell Elling what Dashel said.
turnin 1247
goto 1453 66.00 74.10

step
only Alliance
note The trail leads to Menethil Harbor. Take the next part and hold it for later.
opens 28
after 1247
accept 1248
goto 1453 66.00 74.10

step
only Alliance
note Fly from Stormwind to Menethil Harbor.
tip Without that path, take the Deeprun Tram to Ironforge and fly from there.
nopath
fly 1437 9.6 59.6
goto 1453 71.00 72.60

step
only Alliance
note Speak with Glorin Steelbrow in the Menethil inn.
turnin 270
goto 1437 10.60 60.60

step
only Alliance
note Take Lightforge Iron from Glorin.
after 270
accept 321
goto 1437 10.60 60.60

step
only Alliance
note Take Bloom of the Heavens from Sylessa Duskwhisper on the north side of the harbor.
accept 98208
goto 1437 7.90 55.80

step
only Alliance
note Search the waterlogged chest in the wreck south of the harbor.
turnin 321
goto 1437 12.10 64.20

step
only Alliance
note Take The Lost Ingots from the chest.
after 321
accept 324
goto 1437 12.10 64.20

step
only Alliance
note The Bluegill raiders on the shore to the south took the ingots.
collect 324
goto 1437 10.20 66.30

step
only Alliance
note Nord'el rests in the sunken wreck south of the harbor.
collect 98208
goto 1437 12.20 63.80

step
only Alliance
note Return the ingots to Glorin.
turnin 324
goto 1437 10.60 60.60

step
only Alliance
note Return Nord'el to Sylessa.
turnin 98208
goto 1437 7.90 55.80

step
only Alliance
note Take The Cursed Crew from First Mate Fitzsimmons.
after 288
accept 289
goto 1437 10.90 59.60

step
only Alliance
note Cursed sailors and marines hold the wrecked ships off the northern coast. Snellig's snuffbox is on one of them.
kill 289
goto 1437 14.00 24.00 Cursed Sailor, Cursed Marine
also 1437 13.79 30.18 Snellig's Snuffbox, Cursed Sailor, Cursed Marine

step
only Alliance
note Return to Fitzsimmons.
turnin 289
goto 1437 10.90 59.60

step
only Alliance
note Take Lifting the Curse from First Mate Fitzsimmons.
after 289
accept 290
goto 1437 10.90 59.60

step
only Alliance
note Captain Halyndor holds the strongbox key on the Intrepid. Use it on the locked strongbox.
collect 290
goto 1437 14.40 23.80

step
only Alliance
note Open the locked strongbox with the key.
turnin 290
goto 1437 14.40 24.00

step
only Alliance
note Take the Cursed Eye of Paleth to Glorin Steelbrow in Menethil.
after 290
accept 292
goto 1437 14.40 23.80

step
only Alliance
note Deliver the eye to Glorin.
turnin 292
goto 1437 10.58 60.59

step
only Alliance
note Take Cleansing the Eye from Glorin Steelbrow.
after 292
accept 293
goto 1437 10.58 60.59

step
only Alliance
note Take the Crimson Crate to Howin Kindfeather east of the excavation if James offers it.
after 98072
optional
accept 98240
unless 98245
goto 1437 8.60 55.70

step
only Alliance
note Take Nek'rosh's Gambit from Captain Stoutfist.
after 464 98221
accept 465
goto 1437 9.90 57.50

step
only Alliance
note Take Sarltooth from Ormer Ironbraid.
after 295
accept 296
goto 1437 38.20 50.90

step
only Alliance
note Sarltooth is the named raptor around the excavation. Loot the talon.
collect 296
goto 1437 33.26 51.51

step
only Alliance
note Return Sarltooth's talon to Ormer.
turnin 296
goto 1437 38.20 50.90

step
only Alliance
note Howin Kindfeather waits off the east road, past Whelgar's excavation.
turnin 98240
goto 1437 49.40 42.00

step
only Alliance
note Take the incisor hunt from Howin Kindfeather.
optional
accept 98245
goto 1437 49.40 42.00

step
only Alliance
note Take the egg hunt from Howin Kindfeather.
optional
accept 98246
goto 1437 49.40 42.00

step
only Alliance
note Highland and Elder Razormaw drop the incisors. The cave at Raptor Ridge is the best nest.
collect 98245
goto 1437 69.10 35.70

step
only Alliance
note Perfect Razormaw eggs sit in the same nests at Raptor Ridge and Saltspray Glen.
collect 98246
goto 1437 64.90 31.50

step
only Alliance
note Return the incisors to Howin.
turnin 98245
goto 1437 49.40 42.00

step
only Alliance
note Return the eggs to Howin.
turnin 98246
goto 1437 49.40 42.00

step
only Alliance
note Take Carnage from Rethiel the Greenwarden if he offers it.
group
after 275
optional
accept 98283
goto 1437 56.40 40.40

step
only Alliance
note Maddened Rotclaw bears drop the flesh Carnage wants. The cave entrance is northeast of Raptor Ridge.
collect 98283
goto 1437 59.80 30.60 Malignant Rotclaw Flesh

step
only Alliance
note Place the flesh in Carnage's cave and kill the elite raptor. Bring a partner if you can.
tip The cave path starts near 66.5, 40.8.
collect 98283
goto 1437 69.50 34.70 Carnage's Head

step
only Alliance
note Return Carnage's head to Rethiel.
turnin 98283
goto 1437 56.40 40.40

step
only Alliance
note Take Death to the Dragonmaw from Howin Kindfeather.
after 98245 98246
optional
accept 98291
goto 1437 49.40 42.00

step
only Alliance
note Dragonmaw Retreat holds Reclaimers, Soulbinders, and Infiltrators. Bring a group.
group
kill 98291
goto 1437 58.80 45.20

step
only Alliance
note Loot a crate of Dragonmaw Armaments to start Forced Disarmament. Each crate holds several weapons.
accept 98293
goto 1437 58.80 45.20

step
only Alliance
note Keep looting crates in the retreat until you have thirty armaments.
collect 98293
goto 1437 63.10 45.70

step
only Alliance
note Return the elite Dragonmaw work to Howin.
turnin 98291
goto 1437 49.40 42.00

step
only Alliance
note Burn the Dragonmaw catapult with the supplied tinder, then take the Nek'rosh hunt from the wreck.
quest 465
goto 1437 47.46 47.01

step
only Alliance
note Finish the catapult job at the wreck.
turnin 465
goto 1437 47.46 47.01

step
only Alliance
note The Dragonmaw catapult in the camp starts Defeat Nek'rosh.
group
after 465
accept 474
goto 1437 47.46 47.01

step
only Alliance
note Kill Chieftain Nek'rosh at Angerfang, take his head, and pick up the Tattered Spellbook beside him.
after 98221
accept 98223
goto 1437 53.49 54.53

step
only Alliance
note Return the armaments to Stoutfist.
turnin 98293
goto 1437 9.90 57.50

step
only Alliance
note Return Nek'rosh's head to Stoutfist.
turnin 474
goto 1437 9.90 57.50

step
only Alliance
note Return the Tattered Spellbook to Stoutfist if it dropped beside Nek'rosh.
turnin 98223
goto 1437 9.90 57.50

step
only Alliance
note Take This Land Was Their Land if Stoutfist offers it.
after 474 98223
optional
accept 98230
goto 1437 9.90 57.50

step
only Alliance
note Mikhail tends the bar in the same inn.
turnin 1248
goto 1437 10.60 60.80

step
only Alliance
note Slim runs as soon as you accept. Stand near the door and be ready.
opens 28
after 1248
accept 1249
goto 1437 10.60 60.80

step
only Alliance
note Catch Slim before he gets away and fight him until he gives up.
kill 1249
goto 1437 10.50 60.30

step
only Alliance
note Speak with Mikhail.
turnin 1249
goto 1437 10.60 60.80

step
only Alliance
note Hear what Slim has to say.
opens 28
after 1249
accept 1250
goto 1437 10.50 60.30

step
only Alliance
note Tell Mikhail what you learned.
turnin 1250
goto 1437 10.60 60.80

step
only Alliance
note Take the next part from Mikhail. It waits for you in Dustwallow Marsh.
opens 28
after 1250
accept 1264
goto 1437 10.60 60.80

step
only Alliance
note Harlo Barnaby in Menethil wants word sent that Dun Modr still stands.
opens 25
accept 472
unless 304
goto 1437 10.85 55.90

step
only Alliance
note Tell Howin about the Wildhammer return if Stoutfist sent you.
turnin 98230
goto 1437 49.40 42.00

step
only Alliance
note Take the Dragonmaw Gates hunt from Howin if he offers it.
after 98291
optional
accept 98297
goto 1437 49.40 42.00

step
only Alliance
note At the Dragonmaw Gates, kill the warlocks holding the dragonspawn, then kill the subdued spawn.
kill 98297
goto 1437 77.20 46.60

step
only Alliance
note Return the Dragonmaw Gates hunt to Howin.
turnin 98297
goto 1437 49.40 42.00

step
only Alliance
note Take Word to Ironforge from Howin Kindfeather.
after 98297
optional
accept 98300
goto 1437 49.40 42.00

step
only Alliance
note Find Longbraid the Grim near Dun Modr and report that Harlo survived.
turnin 472
goto 1437 49.80 18.20

step
only Alliance
note Hand the dam powder to Ashlan Stonesmirk if Loch Modan sent you north with it.
turnin 161
goto 1437 50.00 18.20

step
only Alliance
note Take Bring Back a Bang from Ashlan Stonesmirk. Skip if the Dark Iron camps on Direforge Hill are too much.
opens 25
accept 88756
goto 1437 50.00 18.20

step
only Alliance
note Stolen Explosives sit as red-marked barrels in the Dark Iron camps on Direforge Hill.
collect 88756
goto 1437 61.60 26.80

step
only Alliance
note Return the stolen explosives to Ashlan.
turnin 88756
goto 1437 50.00 18.20

step
only Alliance
note Take A Grim Task from Longbraid the Grim.
group
opens 26
accept 304
goto 1437 49.80 18.20

step
only Alliance
note Motley Garmason wants the Dark Iron dwarves at Dun Modr thinned.
group
accept 303
goto 1437 49.70 18.30

step
only Alliance
note Dark Iron dwarves, tunnelers, saboteurs, and demolitionists hold Dun Modr.
kill 303
goto 1437 48.00 16.00 Dark Iron Demolitionist, Dark Iron Dwarf, Dark Iron Saboteur, Dark Iron Tunneler
also 1437 60.45 24.86 Dark Iron Demolitionist, Dark Iron Dwarf, Dark Iron Saboteur, Dark Iron Tunneler

step
only Alliance
note Balgaras the Foul is the named Dark Iron at Dun Modr. Loot his ear.
collect 304
goto 1437 47.40 15.20
also 1437 61.60 29.80

step
only Alliance
note Return the Dark Iron work to Motley and Longbraid.
turnin 303
turnin 304
goto 1437 49.70 18.30

step
only Alliance
note A captive fire elemental is held inside Dun Modr. Clear the way out first, then take Spark of Freedom.
opens 25
accept 87491
goto 1437 45.70 16.70

step
only Alliance
note Stay close to the elemental until it is out of Dun Modr.
quest 87491
goto 1437 45.70 16.70

step
only Alliance
note Tell Roggo Harlbarrow the elemental is free.
turnin 87491
goto 1437 49.90 18.10

step
only Alliance
note Rhag Garmason wants the Thandol Span searched for Rustlocke's body.
opens 26
accept 631
goto 1437 49.90 18.20

step
only Alliance
note Ebenezer Rustlocke's corpse lies on the eastern span. Take his orders.
turnin 631
goto 1437 51.30 8.00

step
only Alliance
note Take The Thandol Span from Ebenezer Rustlocke's orders.
opens 26
after 631
accept 632
goto 1437 51.30 8.00

step
only Alliance
note Return the orders to Rhag.
turnin 632
goto 1437 49.90 18.20

step
only Alliance
note Take The Thandol Span's cache from Rhag Garmason.
opens 26
after 632
accept 633
goto 1437 49.90 18.20

step
only Alliance
note The cache sits on the Arathi side of the Thandol Span.
quest 633
goto 1417 44.00 92.00

step
only Alliance
note Report the cache to Rhag.
turnin 633
goto 1437 49.90 18.20

step
only Alliance
note Take Plea to the Alliance from Rhag Garmason.
opens 28
after 633
accept 634
goto 1437 49.90 18.20

step
only Alliance
note Deliver Howin's missive to King Magni in Ironforge before you leave the wetlands for good.
turnin 98300
goto 1455 39.10 56.20

step
only Alliance
note Take the Menethil boat to Southshore.
tip The north pier goes to Southshore, then Auberdine. Leave at the first stop.
boat 1424 50.7 70.4
goto 1437 4.50 56.70

step
only Alliance
note Duskwood is settled. Hillsbrad is next.
tip Take the north pier boat from Menethil Harbor and leave at Southshore, its first stop.
confirm
]],
})