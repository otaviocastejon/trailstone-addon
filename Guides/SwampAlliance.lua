-- Original Alliance Swamp of Sorrows guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1435 Swamp of Sorrows, 1431 Duskwood, 1419 Blasted Lands, 2548 Riverglades.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "swamp-alliance",
	title = "Swamp of Sorrows (Alliance)",
	minLevel = 36,
	maxLevel = 46,
	only = "Alliance",
	next = "riverglades-alliance",
	text = [[
# Original Trailstone route for Alliance entering the Swamp of Sorrows.
guide Swamp of Sorrows (Alliance)
level 36 46
only Alliance
next riverglades-alliance

step
only Alliance
note Ride east from Darkshire into the swamp. Watcher Biggs camps at the west road.
tip The Harborage sits a little north of Biggs.
goto 1435 26.70 59.80

step
only Alliance
note Take Encroaching Wildlife from Watcher Biggs.
accept 1396
goto 1435 26.70 59.80

step
only Alliance
note Take Draenethyst Crystals from Magtoor at the Harborage.
accept 1389
goto 1435 26.20 31.50

step
only Alliance
note Take This Light of Mine from Father Tuttle at Splinterspear Junction and walk him to the Harborage.
accept 93585
goto 1435 22.30 50.40

step
only Alliance
note Stay with Father Tuttle until he reaches the Harborage.
quest 93585
goto 1435 22.30 50.40

step
only Alliance
note Report Father Tuttle's escort to Magtoor at the Harborage.
turnin 93585
goto 1435 26.20 31.50

step
only Alliance
note Kill young sawtooth crocolisks, sorrow spinners, and swamp jaguars in the west marsh.
kill 1396
goto 1435 33.20 43.50 Young Sawtooth Crocolisk, Swamp Jaguar
also 1435 29.32 36.40 Young Sawtooth Crocolisk, Swamp Jaguar
also 1435 35.72 36.86 Young Sawtooth Crocolisk, Sorrow Spinner, Swamp Jaguar
also 1435 24.61 42.55 Young Sawtooth Crocolisk, Sorrow Spinner, Swamp Jaguar
also 1435 27.10 55.13 Young Sawtooth Crocolisk, Sorrow Spinner, Swamp Jaguar
also 1435 36.55 30.86 Young Sawtooth Crocolisk, Sorrow Spinner, Swamp Jaguar

step
only Alliance
note Return the wildlife count to Biggs.
turnin 1396
goto 1435 26.70 59.80

step
only Alliance
note Take The Lost Caravan from Watcher Biggs.
after 1396
accept 1421
goto 1435 26.70 59.80

step
only Alliance
note Take the wizards' reagents from the caravan chest in Fallow Sanctuary.
collect 1421
goto 1435 64.50 18.30

step
only Alliance
note Pick up Draenethyst crystals among the Lost One huts in Fallow Sanctuary.
collect 1389
goto 1435 62.30 23.60

step
only Alliance
note Take Galen's Escape from Galen Goodward in Fallow Sanctuary.
accept 1393
goto 1435 65.50 18.20

step
only Alliance
note Stay with Galen until he is clear of Fallow Sanctuary.
quest 1393
goto 1435 65.50 18.20

step
only Alliance
note Open Galen's Strongbox with the hidden latch underneath.
turnin 1393
goto 1435 47.80 39.80

step
only Alliance
note Kill Noboru the Cudgel in Fallow Sanctuary and use his cudgel to start the quest.
accept 1392
goto 1435 54.90 34.10

step
only Alliance
note Return the crystals and the cudgel to Magtoor.
turnin 1389
turnin 1392
goto 1435 26.20 31.50

step
only Alliance
note Return the reagents to Watcher Biggs.
turnin 1421
goto 1435 26.70 59.80

step
only Alliance
note Take Driftwood from Biggs.
after 1421
accept 1398
goto 1435 26.70 59.80

step
only Alliance
note Pick up sundried driftwood on the east coast, north of Misty Reed.
collect 1398
goto 1435 94.90 52.10
also 1435 94.90 59.79
also 1435 91.88 68.64
also 1435 94.45 41.50
also 1435 86.35 81.45

step
only Alliance
note Return the driftwood to Watcher Biggs.
turnin 1398
goto 1435 26.70 59.80

step
only Alliance
note Take Deliver the First Shipment from Watcher Biggs.
after 1398
accept 1425
goto 1435 26.70 59.80

step
only Alliance
note Take Deliver the Second Shipment from Watcher Biggs.
tip It goes to Farholde Keep in the Riverglades.
after 1398
optional
accept 94929
goto 1435 26.70 59.80

step
only Alliance
note Deliver the first shipment to Quartermaster Lungertz at Nethergarde Keep, southeast in the Blasted Lands.
turnin 1425
goto 1419 66.50 21.40

step
only Alliance
note Take In Search of The Temple from Brohann Caskbelly in Stormwind.
opens 38
accept 1448
goto 1453 69.45 40.40

step
only Alliance
note Walk the temple on the island in the Pool of Tears until the search finishes.
quest 1448
goto 1435 70.00 53.50

step
only Alliance
note Report the temple search to Brohann Caskbelly.
turnin 1448
goto 1453 69.45 40.40

step
only Alliance
note Take To The Hinterlands from Brohann Caskbelly.
opens 38
after 1448
accept 1449
goto 1453 69.45 40.40

step
only Alliance
note The swamp work is done. Riverglades is the next Alliance map.
tip Ride north through Deadwind Pass and Redridge, or fly from Darkshire. Farholde Keep is the Alliance hub on the south shore.
confirm
]],
})
