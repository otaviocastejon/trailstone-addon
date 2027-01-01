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
note Accept The Perfect Stout from Rejold Barleybrew if you are back in Brewnall.
accept 315
goto 1426 30.19 45.73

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
note Return Frostmane Hold to Senir Whitebeard.
turnin 287
goto 1426 46.73 53.83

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
