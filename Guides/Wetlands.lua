-- Original Alliance Wetlands guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1437 Wetlands, 1432 Loch Modan, 1424 Hillsbrad Foothills.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "wetlands-alliance",
	title = "Wetlands (Alliance)",
	minLevel = 20,
	maxLevel = 30,
	only = "Alliance",
	next = "duskwood-return",
	text = [[
# Original Trailstone route for the Alliance, by way of Loch Modan or the Menethil dock.
guide Wetlands (Alliance)
level 20 30
fits 21
only Alliance
next duskwood-return

step
only Human Dwarf Gnome Skyborne
note Take Kadrell's referral to Mountaineer Rockgar if Thelsamar sent you north.
accept 468
unless 455
goto 1432 32.63 49.74

step
only Human Dwarf Gnome Skyborne
note Cross Dun Algaz. Speak with Rockgar at the north mouth.
turnin 468
goto 1432 25.44 10.38

step
only Human Dwarf Gnome Skyborne
note Take The Algaz Gauntlet from Mountaineer Rockgar.
accept 455
goto 1432 25.44 10.38

step
only Human Dwarf Gnome Skyborne
note Dragonmaw scouts and grunts hold the Algaz pass. Kill them on the way west.
kill 455
goto 1437 48.19 74.03

step
only Human Dwarf Gnome Skyborne
note Einar Stonegrip stands on the east road with a bundle for Menethil.
accept 469
unless 484
goto 1437 49.90 39.40

step
only Alliance
note Follow the road west to Menethil Harbor.
tip Bind at Innkeeper Helbrek. The flight master is on the dock.
goto 1437 10.60 60.00

step
only Human Dwarf Gnome Skyborne
note Report the Algaz fight to Valstag Ironjaw.
turnin 455
goto 1437 9.90 57.50

step
only Alliance
note Take The Greenwarden from First Mate Fitzsimmons by the inn.
accept 463
unless 276
goto 1437 10.90 59.60

step
only Alliance
note Take Claws from the Deep from Karl Boran on the dock.
accept 279
goto 1437 8.30 58.60

step
only Alliance
note Deliver Einar's bundle to James Halloran.
turnin 469
goto 1437 8.60 55.70

step
only Alliance
note Take Young Crocolisk Skins from James Halloran.
accept 484
goto 1437 8.60 55.70

step
only Alliance
note Take Spoils of War from Valstag Ironjaw in the keep.
accept 98197
goto 1437 10.10 56.90

step
only Alliance
note Take Alchemical Hazards from Caitlin Grassman.
accept 98282
goto 1437 11.90 58.80

step
only Alliance
note Sida in Menethil wants her bag from the oozes at Ironbeard's Tomb near Dun Modr.
accept 470
goto 1437 11.80 58.00

step
only Alliance
note Take In Search of the Excavation Team from Tarrel Rockweaver on the north bridge.
opens 21
accept 305
goto 1437 11.50 52.20

step
only Alliance
note Young crocolisks are in the harbor water just outside town. The skins are a slow drop.
collect 484
goto 1437 12.00 52.00

step
only Alliance
note Timber and iron lie scattered around the harbor and along its shore. You need far more iron than timber.
collect 98197
goto 1437 8.10 50.60 Khaz Modan Timber
also 1437 14.7 56.1 Khaz Modan Iron
also 1437 6.8 51.5 Khaz Modan Iron
also 1437 6 61.8 Khaz Modan Timber

step
only Alliance
note Return the skins to James Halloran.
turnin 484
goto 1437 8.60 55.70

step
only Alliance
note Bring Valstag the timber and iron.
turnin 98197
goto 1437 10.10 56.90

step
only Alliance
note Bluegill Murlocs and Gobbler are in the marsh north of the first bridge.
kill 279
goto 1437 16.50 40.00

step
only Alliance
note Bring Gobbler's head back to Karl Boran.
turnin 279
goto 1437 8.30 58.60

step
only Alliance
note Take Reclaiming Goods from Karl Boran.
after 279
accept 281
goto 1437 8.30 58.60

step
only Alliance
note Search the coastal murloc hovels. The Damaged Crate starts the next search.
turnin 281
goto 1437 13.50 41.40

step
only Alliance
note Take The Search Continues from the Damaged Crate.
after 281
accept 284
goto 1437 13.50 41.40

step
only Alliance
note The Sealed Barrel is farther north among the hovels.
turnin 284
goto 1437 13.60 38.22

step
only Alliance
note Take Search More Hovels from the Sealed Barrel.
after 284
accept 285
goto 1437 13.60 38.22

step
only Alliance
note The Half-buried Barrel holds the Menethil Statuette.
turnin 285
goto 1437 13.94 34.81

step
only Alliance
note Take Return the Statuette from the Half-buried Barrel.
after 285
accept 286
goto 1437 13.94 34.81

step
only Alliance
note Return the statuette to Karl Boran.
turnin 286
goto 1437 8.30 58.60

step
only Alliance
note Take Return the Statuette from Karl.
after 286
accept 98189
goto 1437 8.30 58.60

step
only Alliance
note Show Captain Stoutfist the statuette.
turnin 98189
goto 1437 9.90 57.50

step
only Alliance
note Take A Friend of the Family from Stoutfist. It can wait until you are next in Stormwind.
after 98189
accept 98190
goto 1437 9.90 57.50

step
only Alliance
note The excavation entrance is east of the road, past the ponds. Merrin is in the cave at the top of the left ramp.
turnin 305
goto 1437 38.80 52.30

step
only Alliance
note Take In Search of the Excavation Team from Merrin.
opens 21
after 305
accept 306
goto 1437 38.80 52.30

step
only Alliance
note Take Ormer's Revenge from Ormer Ironbraid outside that cave.
opens 22
accept 294
goto 1437 38.20 50.90

step
only Alliance
note Mottled Raptors and Screechers are west of the bluff, between the road and the hills.
kill 294
goto 1437 28.00 48.00 Mottled Screecher, Mottled Raptor
also 1437 24.22 52.53 Mottled Screecher, Mottled Raptor

step
only Alliance
note Return to Ormer.
turnin 294
goto 1437 38.20 50.90

step
only Alliance
note The spiders of Thelgen Rock carry the glands. The cave is southeast of the excavation.
collect 98282
goto 1437 49.00 61.40

step
only Alliance
note Rethiel the Greenwarden stands behind the rock east of the Dun Modr fork.
turnin 463
goto 1437 56.40 40.40

step
only Alliance
note Take Tramping Paws from Rethiel the Greenwarden.
accept 276
goto 1437 56.40 40.40

step
only Alliance
note Mosshide gnolls and mongrels camp south of the Greenwarden, toward the Algaz gate.
kill 276
goto 1437 61.30 71.30

step
only Alliance
note Return to Rethiel.
turnin 276
goto 1437 56.40 40.40

step
only Alliance
note Take Fire Taboo from Rethiel the Greenwarden.
after 276
accept 277
goto 1437 56.40 40.40

step
only Alliance
note Crude Flint drops from the larger Mosshides. Fenrunners are a poor drop. Try the trappers around the north camps.
collect 277
goto 1437 42.00 32.00

step
only Alliance
note Bring the flint back to Rethiel.
turnin 277
goto 1437 56.40 40.40

step
only Alliance
note Oozes at Ironbeard's Tomb drop Sida's bag.
collect 470
goto 1437 44.00 25.00

step
only Alliance
note Take Blisters on the Land from Rethiel the Greenwarden.
after 277
accept 275
goto 1437 56.40 40.40

step
only Alliance
note Fen creepers walk the Wetlands waterways. Kill them along the marsh channels.
kill 275
goto 1437 48.00 36.00
also 1437 54.98 37.16
also 1437 37.41 33.39
also 1437 25.33 35.52
also 1437 20.79 28.35

step
only Alliance
note Return to Rethiel.
turnin 275
goto 1437 56.40 40.40

step
only Alliance
note Carry Merrin's letter back to Tarrel on the Menethil bridge.
turnin 306
goto 1437 11.50 52.20

step
only Alliance
note Hand Caitlin the gland.
turnin 98282
goto 1437 11.90 58.80

step
only Alliance
note Return the bag to Sida.
turnin 470
goto 1437 11.80 58.00

step
only Alliance
note Take Apprentice's Duties from James Halloran.
after 484
accept 471
goto 1437 8.60 55.70

step
only Human Dwarf Gnome Skyborne
note Take Report to Captain Stoutfist from Valstag Ironjaw.
opens 23
after 455
accept 473
unless 464
goto 1437 9.90 57.50

step
only Human Dwarf Gnome Skyborne
note Speak with Captain Stoutfist in the keep war room.
turnin 473
goto 1437 9.90 57.50

step
only Alliance
note Take War Banners from Captain Stoutfist.
opens 23
accept 464
goto 1437 9.90 57.50

step
only Alliance
note Take From the Ashes from Captain Stoutfist. The four attack plans sit in Angerfang.
opens 23
accept 98221
goto 1437 9.90 57.50

step
only Alliance
note Take Highland Hides from James Halloran if he offers it.
after 484
optional
opens 24
accept 98815
goto 1437 8.60 55.70

step
only Alliance
note Fitzsimmons wants a flagon of honeymead for The Third Fleet.
tip Innkeeper Helbrek sells it in the Menethil inn.
opens 22
accept 288
goto 1437 10.90 59.60

step
only Alliance
note Buy the honeymead in Menethil if the vendor has it, then return to Fitzsimmons.
turnin 288
goto 1437 10.90 59.60

step
only Alliance
note Giant crocolisks sit farther north along the coast past the murloc camps.
collect 471
goto 1437 18.00 32.00

step
only Alliance
note Return the giant skins to James Halloran.
turnin 471
goto 1437 8.60 55.70

step
only Alliance
note Take Crocs of the Sky from James Halloran if he offers it.
after 471
optional
accept 98072
goto 1437 8.60 55.70

step
only Alliance
note Prospector Whelgar wants the four Goaz stone fragments from the excavation.
opens 22
accept 299
goto 1437 38.80 52.20

step
only Alliance
note Take the scytheclaw hunt from Ormer Ironbraid.
opens 22
after 294
accept 295
goto 1437 38.20 50.90

step
only Alliance
note Mottled Scytheclaws and Razormaws nest below the excavation.
kill 295
goto 1437 32.00 42.00 Mottled Razormaw, Mottled Scytheclaw
also 1437 35.30 49.49 Mottled Razormaw, Mottled Scytheclaw

step
only Alliance
note Return to Ormer.
turnin 295
goto 1437 38.20 50.90

step
only Alliance
note Collect the Ados, Modr, Golm, and Neru fragments while you hunt the excavation.
collect 299
goto 1437 38.00 50.00

step
only Alliance
note Return the Goaz fragments to Prospector Whelgar.
turnin 299
goto 1437 38.80 52.20

step
only Alliance
note Dragonmaw banners drop in Angerfang Encampment, northeast of Menethil.
collect 464
goto 1437 57.41 42.68

step
only Alliance
note Destroy the Ironforge, Menethil, Southshore, and Thelsamar attack plans in Angerfang.
quest 98221
goto 1437 45.60 42.80

step
only Alliance
note Thicket raptors live in the excavation marsh east of Menethil. The hides drop while that job is active.
collect 98815
goto 1437 47.80 56.20

step
only Alliance
note Crimson whelps along the Green Belt drop the scales James wants. Dragonmaw orcs patrol the hills.
collect 98072
goto 1437 65.50 40.10

step
only Alliance
note Return the banners to Stoutfist.
turnin 464
goto 1437 9.90 57.50

step
only Alliance
note Return the destroyed plans to Stoutfist.
turnin 98221
goto 1437 9.90 57.50

step
only Alliance
note Return the thicket hides to James Halloran.
turnin 98815
goto 1437 8.60 55.70

step
only Alliance
note Return the scales to James.
turnin 98072
goto 1437 8.60 55.70

step
only Alliance
note The first part of the Wetlands is done. Stormwind and Duskwood come next.
tip Fly from Menethil Harbor to Stormwind. If you do not know that path, fly to Ironforge and ride the Deeprun Tram.
confirm
]],
})
