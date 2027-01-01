-- Original Dwarf and Gnome Dun Morogh guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1426 Dun Morogh, 1455 Ironforge.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "dunmorogh-dwarfgnome",
	title = "Dun Morogh (Dwarf and Gnome)",
	minLevel = 5,
	maxLevel = 12,
	only = "Dwarf Gnome",
	next = "lochmodan-dwarfgnome",
	text = [[
# Original Trailstone route for a Dwarf or Gnome leaving Coldridge Valley.
guide Dun Morogh (Dwarf and Gnome)
level 5 12
only Dwarf Gnome
next lochmodan-dwarfgnome

step
only Dwarf Gnome
note Meet Eric Brighthammer at the campfire beside Kharanos.
turnin 96628
goto 1426 46.70 53.94

step
only Dwarf Gnome
note Take The Great Outdoors from Eric Brighthammer.
accept 96608
goto 1426 46.70 53.94

step
only Dwarf Gnome
note Sit by the campfire until the rest bonus shows up.
quest 96608
goto 1426 46.68 53.84

step
only Dwarf Gnome
note Tell Eric you are rested.
turnin 96608
goto 1426 46.70 53.94

step
only Dwarf Gnome
note Take Camping 101: Cooking from Eric. It leads to a cooking teacher.
after 96608
accept 96629
goto 1426 46.70 53.94

step
only Dwarf Gnome
note Deliver Thalos's report to Senir Whitebeard in Kharanos.
turnin 420
goto 1426 46.73 53.83

step
only Dwarf Gnome
note Hand Supplies to Tannok over to Tannok Frosthammer.
turnin 2160
goto 1426 47.22 52.19

step
only Dwarf Gnome
note Learn cooking from Gremlock Pilsnor in the inn, then speak with Gremlock again.
turnin 96629
goto 1426 47.67 52.31

step
only Dwarf Gnome
note Make the Kharanos inn your home with Innkeeper Belm.
tip Set your hearth here. Dun Morogh roads all come back to this inn.
confirm
goto 1426 47.38 52.52

step
only Dwarf Gnome
note Take Secure the Mountain from Senir Whitebeard.
accept 98322
goto 1426 46.73 53.83

step
only Dwarf Gnome
note Accept Beer Basted Boar Ribs from Ragnar Thunderbrew.
accept 384
goto 1426 46.83 52.36

step
only Dwarf Gnome
note Buy Rhapsody Malt from Innkeeper Belm inside the inn.
collect 384
goto 1426 47.38 52.52 Rhapsody Malt

step
only Dwarf Gnome
note Take Flintfire's Shipment from Tognus Flintfire.
accept 98321
goto 1426 45.34 51.94

step
only Dwarf Gnome
note Give the tools to Beldin Steelgrill.
held
turnin 400
goto 1426 50.44 49.09

step
only Dwarf Gnome
note Accept Ammo for Rumbleshot from Loslor Rudge.
accept 5541
goto 1426 49.62 48.61

step
only Dwarf Gnome
note Accept Stocking Jetsteam from Pilot Bellowfiz.
accept 317
keep 769 4
goto 1426 49.43 48.00

step
only Dwarf Gnome
note Accept The Grizzled Den from Pilot Stonegear.
accept 313
goto 1426 49.62 48.40

step
only Dwarf Gnome
note Find Mountaineer Gretchen west of Kharanos.
turnin 98322
goto 1426 44.10 57.07

step
only Dwarf Gnome
note Take the next Secure the Mountain from Gretchen.
after 98322
accept 98319
goto 1426 44.10 57.07

step
only Dwarf Gnome
note Collect the ammo crates for Rumbleshot near the depot.
collect 5541
goto 1426 44.10 56.90

step
only Dwarf Gnome
note Gather the jetsteam parts Pilot Bellowfiz asked for.
collect 317
goto 1426 42.80 54.60 Thick Bear Fur, Chunk of Boar Meat
also 1426 41.56 59.90 Thick Bear Fur, Chunk of Boar Meat
also 1426 45.39 49.35 Thick Bear Fur, Chunk of Boar Meat

step
only Dwarf Gnome
note Hunt Crag Boars around Kharanos for ribs.
collect 384
goto 1426 43.80 54.20 Crag Boar Rib

step
only Dwarf Gnome
note Collect wendigo manes in the Grizzled Den west of the depot.
collect 313
goto 1426 42.40 54.00

step
only Dwarf Gnome
note Find Mountaineer Cornelius in the Grizzled Den.
quest 98319
goto 1426 43.03 49.62

step
only Dwarf Gnome
note Pick up 8 Flintfire Shipments in the Grizzled Den.
collect 98321
goto 1426 40.80 49.10

step
only Dwarf Gnome
note Speak with Tundra MacGrann about his stolen stash.
opens 7
accept 312
goto 1426 34.60 51.60

step
only Dwarf Gnome
note Recover MacGrann's dried meats from the locker in Old Icebeard's cave. You do not need to kill Icebeard.
collect 312
goto 1426 38.50 53.90

step
only Dwarf Gnome
note Return the stash to Tundra MacGrann.
turnin 312
goto 1426 34.60 51.60

step
only Dwarf Gnome
note Return Ammo for Rumbleshot to Hegnar Rumbleshot on the road to Anvilmar.
turnin 5541
goto 1426 40.70 65.10

step
only Dwarf Gnome
note Tell Gretchen about Cornelius.
turnin 98319
goto 1426 44.10 57.07

step
only Dwarf Gnome
note Take Gretchen's report.
after 98319
accept 98323
goto 1426 44.10 57.07

step
only Dwarf Gnome
note Bring Gretchen's report to Senir.
turnin 98323
goto 1426 46.73 53.83

step
only Dwarf Gnome
note Return Beer Basted Boar Ribs to Ragnar Thunderbrew.
turnin 384
goto 1426 46.83 52.36

step
only Dwarf Gnome
note Return the shipments to Tognus Flintfire.
turnin 98321
goto 1426 45.34 51.94

step
only Dwarf Gnome
note Return The Grizzled Den to Pilot Stonegear.
turnin 313
goto 1426 49.62 48.40

step
only Dwarf Gnome
note Return Stocking Jetsteam to Pilot Bellowfiz.
turnin 317
goto 1426 49.43 48.00

step
only Dwarf Gnome
note Accept Frostmane Hold from Senir Whitebeard.
opens 7
accept 287
goto 1426 46.73 53.83

step
only Dwarf Gnome
note Explore Frostmane Hold southwest of Brewnall and kill Frostmane Headhunters.
kill 287
goto 1426 24.80 50.80

step
only Dwarf Gnome
note Scout Frostmane Hold for Senir.
confirm
goto 1426 24.80 50.80

step
only Dwarf Gnome
note Kill leper gnomes in the northwest for the cogs and the gears.
held
collect 412
goto 1426 25.31 39.78

step
only Dwarf Gnome
note Accept The Perfect Stout from Rejold Barleybrew if you are back in Brewnall.
accept 315
goto 1426 30.19 45.73

step
only Dwarf Gnome
note Ask Rejold Barleybrew for the cask of Evershine.
held
turnin 318
goto 1426 30.19 45.73

step
only Dwarf Gnome
note Speak with Rejold Barleybrew about the new brew.
held
turnin 415
goto 1426 30.19 45.73

step
only Dwarf Gnome
note Kill 6 Ice Claw Bears here, then 8 Elder Crag Boars and 8 Snow Leopards in the east.
held
kill 319
goto 1426 28.34 47.54 Ice Claw Bear
also 1426 59.02 57.88 Elder Crag Boar
also 1426 59.09 58.64 Snow Leopard

step
only Dwarf Gnome
note Gather Shimmerweed from Frostmane Seers or shimmerweed baskets in the eastern hills.
collect 315
goto 1426 42.50 36.40

step
only Dwarf Gnome
note Return The Perfect Stout to Rejold Barleybrew.
turnin 315
goto 1426 30.19 45.73

step
only Dwarf Gnome
note Take Shimmer Stout from Rejold Barleybrew.
opens 8
after 315
accept 413
goto 1426 30.19 45.73

step
only Dwarf Gnome
note Tell Rejold Barleybrew the hunt is over.
held
turnin 319
goto 1426 30.19 45.73

step
only Dwarf Gnome
note Kill Frosthowl and take back the sack of fish.
held
collect 98326
goto 1426 39.33 48.79

step
only Dwarf Gnome
note Bring the fish to Gretta Ganter in Brewnall.
held
turnin 98326
goto 1426 31.53 44.65

step
only Dwarf Gnome
note Return Frostmane Hold to Senir Whitebeard.
turnin 287
goto 1426 46.73 53.83

step
only Dwarf Gnome
note Bring the parts to Razzle Sprysprocket.
held
turnin 412
goto 1426 45.85 49.37

step
only Dwarf Gnome
note Swap the barrel in the cellar of the Kharanos inn while nobody looks.
held
turnin 310
goto 1426 47.72 52.70

step
only Dwarf Gnome
note Bring the Evershine to Pilot Bellowfiz.
held
turnin 320
goto 1426 49.43 48.41

step
only Dwarf Gnome
note Bring the barrel to Marleth Barleybrew in Brewnall.
held
turnin 311
goto 1426 30.19 45.53

step
only Dwarf Gnome
note Take The Reports from Senir Whitebeard.
after 287
after 98323
accept 291
goto 1426 46.73 53.83

step
only Dwarf Gnome
note Take A Visitor to Dun Morogh from Beldin Steelgrill.
opens 9
accept 96408
unless 96392
goto 1426 50.44 49.09

step
only Dwarf Gnome
note Deliver Senir's report to Senator Barin Redstone in Ironforge's royal chamber.
turnin 291
goto 1455 39.50 57.50

step
only Dwarf Gnome
note Take the candles to Father Gavin at Misty Pine Refuge.
held
turnin 99158
goto 1426 57.73 44.88

step
only Dwarf Gnome
note Pick up 14 pieces of dry firewood.
held
collect 99159
goto 1426 56.56 50.91

step
only Dwarf Gnome
note Bring the firewood to Father Gavin.
held
turnin 99159
goto 1426 57.73 44.88

step
only Dwarf Gnome
note Destroy 10 Minor Ice Elementals.
held
kill 99160
goto 1426 54.30 45.01

step
only Dwarf Gnome
note Find the three lost rifles in the snow.
held
collect 99162
goto 1426 59.92 50.10 Sunhammer's Rifle
also 1426 53.16 58.78 Stoneanvil's Rifle
also 1426 52.10 44.04 Coalbeard's Rifle

step
only Dwarf Gnome
note Tell Father Gavin the elementals are gone.
held
turnin 99160
goto 1426 57.73 44.88

step
only Dwarf Gnome
note Bring the rifles to Father Gavin.
held
turnin 99162
goto 1426 57.73 44.88

step
only Dwarf Gnome
note Kill Avala and take its core.
held
collect 99161
goto 1426 58.34 42.06

step
only Dwarf Gnome
note Bring Avala's core to Father Gavin.
held
turnin 99161
goto 1426 57.73 44.88

step
only Dwarf Gnome
note Accept Protecting the Herd from Rudra Amberstill.
group
opens 6
accept 314
goto 1426 63.10 49.90

step
only Dwarf Gnome
note Kill Vagash above Amberstill Ranch and take his fang.
collect 314
goto 1426 62.60 46.10

step
only Dwarf Gnome
note Return Vagash's fang to Rudra Amberstill.
turnin 314
goto 1426 63.10 49.90

step
only Dwarf Gnome
note Take Never Saddle on Quality from Rudra Amberstill.
opens 7
accept 95212
goto 1426 63.08 49.85

step
only Dwarf Gnome
note Find Earthseer Farsen on the hill above Gol'Bolar Quarry.
turnin 96408
goto 1426 64.87 58.47

step
only Dwarf Gnome
note Take Farsen's Watch from Earthseer Farsen.
opens 9
accept 96392
goto 1426 64.87 58.47

step
only Dwarf Gnome
note Ask Farsen for his far sight and watch until it ends.
quest 96392
goto 1426 64.87 58.47

step
only Dwarf Gnome
note Speak with Farsen again.
turnin 96392
goto 1426 64.87 58.47

step
only Dwarf Gnome
note Take Nip 'Em in the Bud from Farsen.
after 96392
opens 9
accept 96390
goto 1426 64.87 58.47

step
only Dwarf Gnome
note Accept Those Blasted Troggs from Foreman Stonebrow in Gol'Bolar Quarry.
accept 432
goto 1426 69.08 56.33

step
only Dwarf Gnome
note Accept The Public Servant from Senator Mehr Stonehallow.
opens 6
accept 433
goto 1426 68.70 56.00

step
only Dwarf Gnome
note Kill Rockjaw Skullthumpers in the quarry.
kill 432
goto 1426 70.40 56.20

step
only Dwarf Gnome
note Kill Rockjaw Bonesnappers in the quarry.
kill 433
goto 1426 70.40 56.20

step
only Dwarf Gnome
note Use the Empty Powder Keg in your bags to start Stolen Blasting Powder.
drop 268548
opens 7
accept 95213

step
only Dwarf Gnome
note Show the empty keg to Quarrymaster Thesten.
turnin 95213
goto 1426 69.16 54.80

step
only Dwarf Gnome
note Take the next Stolen Blasting Powder from Thesten.
after 95213
opens 7
accept 95214
goto 1426 69.16 54.80

step
only Dwarf Gnome
note Kill troggs east of the quarry for 16 Stolen Blasting Powder.
collect 95214
goto 1426 74.20 56.40
also 1426 79.40 57.80

step
only Dwarf Gnome
note Kill Elder Snow Leopards for 6 pristine pelts.
collect 95212
goto 1426 75.90 58.50

step
only Dwarf Gnome
note Kill 10 Dark Iron Spies.
kill 96390
goto 1426 76.96 60.93

step
only Dwarf Gnome
note Return the blasting powder to Thesten.
turnin 95214
goto 1426 69.16 54.80

step
only Dwarf Gnome
note Return Those Blasted Troggs to Foreman Stonebrow.
turnin 432
goto 1426 69.08 56.33

step
only Dwarf Gnome
note Return The Public Servant to Senator Mehr Stonehallow.
turnin 433
goto 1426 68.70 56.00

step
only Dwarf Gnome
note Tell Farsen the spies are dead.
turnin 96390
goto 1426 64.87 58.47

step
only Dwarf Gnome
note Use the Dark Iron Map in your bags to start Underground Map.
opens 9
drop 274268
accept 96391

step
only Dwarf Gnome
note Turn the Dark Iron Map in to Earthseer Farsen.
turnin 96391
goto 1426 64.80 58.40

step
only Dwarf Gnome
note Take the Hall of Thanes hunt if Farsen offers it.
group
opens 9
after 96391
accept 96393
goto 1426 64.80 58.40

step
only Dwarf Gnome
note Recover Durgen Dirgehammer's head and the Treaty of Understanding from Hall of Thanes if you have a group.
group
quest 96393
goto 1426 64.80 58.40

step
only Dwarf Gnome
note Take the Hall of Thanes returns to King Magni in Ironforge.
turnin 96393
goto 1455 39.40 56.20

step
only Dwarf Gnome
note Take the treaty return to King Magni.
turnin 98423
goto 1455 39.40 56.20

step
only Dwarf Gnome
note Bring the pelts to Rudra Amberstill.
turnin 95212
goto 1426 63.08 49.85

step
only Dwarf Gnome
note Take the Shimmer Stout to Mountaineer Barleybrew at the South Gate tower.
turnin 413
goto 1426 86.28 48.81

step
only Dwarf Gnome
note Find Pilot Hildelve in the hills northwest of the crash.
held
turnin 419
goto 1426 79.67 36.17

step
only Dwarf Gnome
note Kill Mangeclaw and take the claw.
held
collect 417
goto 1426 78.31 37.76

step
only Dwarf Gnome
note Bring the claw and the journal to Pilot Hammerfoot.
held
turnin 417
goto 1426 83.89 39.19

step
only Dwarf Gnome
note Take Stout to Kadrell from Mountaineer Barleybrew.
opens 8
after 413
accept 414
goto 1426 86.28 48.81

step
only Dwarf Gnome
note Dun Morogh is done for now.
tip Loch Modan is the next Dwarf and Gnome map. Carry Kadrell's stout through the South Gate tunnel.
confirm
]],
})
