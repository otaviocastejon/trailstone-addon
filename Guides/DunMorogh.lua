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
note Accept Tools for Steelgrill from Tharek Blackstone.
accept 400
goto 1426 46.02 51.68

step
only Dwarf Gnome
note Deliver the tools to Beldin Steelgrill at Steelgrill's Depot.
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
note Return Ammo for Rumbleshot to Hegnar Rumbleshot on the road to Anvilmar.
turnin 5541
goto 1426 40.70 65.10

step
only Dwarf Gnome
note Return Stocking Jetsteam to Pilot Bellowfiz.
turnin 317
goto 1426 49.43 48.00

step
only Dwarf Gnome
note Accept Evershine from Pilot Bellowfiz.
after 317
accept 318
goto 1426 49.43 48.00

step
only Dwarf Gnome
note Collect wendigo manes in the Grizzled Den west of the depot.
collect 313
goto 1426 42.40 54.00

step
only Dwarf Gnome
note Return The Grizzled Den to Pilot Stonegear.
turnin 313
goto 1426 49.62 48.40

step
only Dwarf Gnome
note Take Evershine to Rejold Barleybrew in Brewnall Village.
turnin 318
goto 1426 30.19 45.73

step
only Dwarf Gnome
note Accept A Favor for Evershine from Rejold Barleybrew.
after 318
accept 319
goto 1426 30.19 45.73

step
only Dwarf Gnome
note Hunt Ice Claw Bears, Elder Crag Boars, and Snow Leopards for Rejold.
collect 319
goto 1426 28.40 49.80 Ice Claw Bear, Snow Leopard, Elder Crag Boar
also 1426 28.05 43.10 Ice Claw Bear, Snow Leopard, Elder Crag Boar
also 1426 38.12 42.91 Ice Claw Bear, Snow Leopard, Elder Crag Boar

step
only Dwarf Gnome
note Return A Favor for Evershine to Rejold Barleybrew.
turnin 319
goto 1426 30.19 45.73

step
only Dwarf Gnome
note Take Rejold's shipment back to Pilot Bellowfiz.
after 319
accept 320
goto 1426 30.19 45.73

step
only Dwarf Gnome
note Deliver Return to Bellowfiz at Steelgrill's Depot.
turnin 320
goto 1426 49.43 48.00

step
only Dwarf Gnome
note Speak with Marleth Barleybrew about the Thunder Ale rivalry.
accept 310
goto 1426 30.20 45.50

step
only Dwarf Gnome
note Leave Marleth's scalder at the unguarded Thunder Ale barrel in the Kharanos cellar.
quest 310
goto 1426 47.70 52.70

step
only Dwarf Gnome
note Swap the kegs at the unguarded Thunder Ale barrel in the Thunderbrew cellar.
turnin 310
goto 1426 47.72 52.70

step
only Dwarf Gnome
note The deed is done. Take the walk back to Marleth from the same barrel.
after 310
accept 311
goto 1426 47.72 52.70

step
only Dwarf Gnome
note Return the Thunder Ale barrel to Marleth Barleybrew.
turnin 311
goto 1426 30.20 45.50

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
note Hunt Crag Boars around Kharanos for ribs.
collect 384
goto 1426 43.80 54.20 Crag Boar Rib

step
only Dwarf Gnome
note Return Beer Basted Boar Ribs to Ragnar Thunderbrew.
turnin 384
goto 1426 46.83 52.36

step
only Dwarf Gnome
note Accept Operation Recombobulation from Razzle Sprysprocket.
opens 7
accept 412
goto 1426 45.90 49.30

step
only Dwarf Gnome
note Collect restabilization cogs and gyromechanic gears from leper gnomes outside Gnomeregan.
collect 412
goto 1426 26.00 40.80

step
only Dwarf Gnome
note Return the gnome parts to Razzle Sprysprocket.
turnin 412
goto 1426 45.90 49.30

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
note Return Frostmane Hold to Senir Whitebeard.
turnin 287
goto 1426 46.73 53.83

step
only Dwarf Gnome
note Take The Reports from Senir Whitebeard.
after 287
accept 291
goto 1426 46.73 53.83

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
note Accept The Lost Pilot from Pilot Hammerfoot at the northern outpost.
opens 8
accept 419
goto 1426 83.90 39.20

step
only Dwarf Gnome
note Find Mori Hildelve's corpse in the hills.
turnin 419
goto 1426 79.70 36.20

step
only Dwarf Gnome
note Take A Pilot's Revenge from Mori Hildelve's remains.
opens 8
after 419
accept 417
goto 1426 79.70 36.20

step
only Dwarf Gnome
note Kill Mangeclaw and take his claw.
collect 417
goto 1426 78.30 37.80

step
only Dwarf Gnome
note Return A Pilot's Revenge to Pilot Hammerfoot.
turnin 417
goto 1426 83.90 39.20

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
note Take Rejold's New Brew from Pilot Bellowfiz.
opens 8
accept 415
unless 413
goto 1426 49.43 48.00

step
only Dwarf Gnome
note Take Rejold's New Brew back to Rejold Barleybrew.
turnin 415
goto 1426 30.19 45.73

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
note Dun Morogh is done for now.
tip Loch Modan is the next Dwarf and Gnome map. Carry Kadrell's stout through the South Gate tunnel.
confirm
]],
})
