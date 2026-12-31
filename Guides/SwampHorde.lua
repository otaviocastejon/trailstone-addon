-- Original Horde Swamp of Sorrows guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1435 Swamp of Sorrows, 1418 Badlands, 1419 Blasted Lands, 2548 Riverglades, 1434 Stranglethorn.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "swamp-horde",
	title = "Swamp of Sorrows (Horde)",
	minLevel = 36,
	maxLevel = 46,
	only = "Horde",
	next = "riverglades-horde",
	text = [[
# Original Trailstone route for Horde entering the Swamp of Sorrows.
guide Swamp of Sorrows (Horde)
level 36 46
fits 39
only Horde
next riverglades-horde

step
only Horde
note Fly to Stonard if the path is known. Otherwise ride north from Booty Bay or south from the Badlands.
fly 1435 46.10 54.70
goto 1435 46.10 54.70

step
only Horde
note Bind at Innkeeper Karakul. Thralosh repairs in town. Take the Stonard flight path.
goto 1435 46.10 54.70

step
only Horde
note Take Neeka Bloodscar from Helgrum the Swift.
accept 1418
unless 1420
goto 1435 47.90 55.20

step
only Horde
note Take Lack of Surplus and Fresh Meat from Dar in Stonard.
accept 698
accept 1430
goto 1435 44.70 57.20

step
only Horde
note Take Draenethyst Crystals from Magtoor at the Harborage.
accept 1389
goto 1435 26.20 31.50

step
only Horde
note Ride east to Misty Reed Post. Tok'Kar and Katar handle the coastal work.
goto 1435 81.30 81.00

step
only Horde
note Speak with Tok'Kar at Misty Reed Post about the sawtooth flanks.
talk 698
goto 1435 81.30 81.00

step
only Horde
note Kill sawtooth crocolisks along the coast and loot unprepared flanks.
collect 698
goto 1435 55.90 41.20
also 1435 56.56 48.02
also 1435 56.07 56.47

step
only Horde
note Return Lack of Surplus to Tok'Kar.
turnin 698
goto 1435 81.30 81.00

step
only Horde
note Take Lack of Surplus from Tok'Kar.
after 698
accept 699
goto 1435 81.30 81.00

step
only Horde
note Kill sawtooth snappers along the coast and loot their claws.
collect 699
goto 1435 77.30 15.10
also 1435 79.44 26.73
also 1435 84.07 33.30

step
only Horde
note Kill monstrous crawlers along the same shore and loot ten legs for Dar.
collect 1430
goto 1435 89.80 9.20

step
only Horde
note Return the claws to Tok'Kar.
turnin 699
goto 1435 81.30 81.00

step
only Horde
note Speak with Katar about the marsh murlocs.
talk 1422
goto 1435 83.80 80.40

step
only Horde
note Report to Katar at Misty Reed Post.
turnin 1422
goto 1435 83.80 80.40

step
only Horde
note Take Threat From the Sea from Katar.
after 1422
accept 1426
goto 1435 83.80 80.40

step
only Horde
note Kill marsh murlocs on the south beach, then inkspewers and flesheaters farther north along the coast.
kill 1426
goto 1435 81.10 92.20 Marsh Murloc, Marsh Inkspewer
also 1435 85.93 84.97 Marsh Murloc, Marsh Inkspewer
also 1435 63.22 84.91 Marsh Flesheater, Marsh Inkspewer

step
only Horde
note Return Threat From the Sea to Katar.
turnin 1426
goto 1435 83.80 80.40

step
only Horde
note Take Threat From the Sea's weapon request from Katar.
after 1426
accept 1427
goto 1435 83.80 80.40

step
only Horde
note Collect the outpost weapon from Tok'Kar.
talk 1427
goto 1435 81.30 81.00

step
only Horde
note Return to Tok'Kar on the swamp's east shore.
turnin 1427
goto 1435 81.32 80.97

step
only Horde
note Take Continued Threat from Katar.
after 1427
accept 1428
goto 1435 83.80 80.40

step
only Horde
note Kill marsh oracles, inkspewers, and flesheaters on the east coast.
kill 1428
goto 1435 61.41 84.34 Marsh Oracle, Marsh Flesheater, Marsh Inkspewer
also 1435 82.95 90.54 Marsh Inkspewer
also 1435 88.19 80.18 Marsh Inkspewer

step
only Horde
note Return the second patrol to Katar.
turnin 1428
goto 1435 83.80 80.40

step
only Horde
note Return Dar's crawler legs in Stonard.
turnin 1430
goto 1435 44.70 57.20

step
only Horde
note Pick up Draenethyst crystals in Fallow Sanctuary.
collect 1389
goto 1435 62.30 23.60

step
only Horde
note Take Galen's Escape from Galen Goodward in Fallow Sanctuary.
accept 1393
goto 1435 65.50 18.20

step
only Horde
note Stay with Galen until he is clear of Fallow Sanctuary.
quest 1393
goto 1435 65.50 18.20

step
only Horde
note Open Galen's Strongbox, north of Stonard, with the hidden latch underneath.
turnin 1393
goto 1435 47.80 39.80

step
only Horde
note Kill Noboru the Cudgel in Fallow Sanctuary and use his cudgel to start the quest.
accept 1392
goto 1435 54.90 34.10

step
only Horde
note Return the crystals and the cudgel to Magtoor.
turnin 1389
turnin 1392
goto 1435 26.20 31.50

step
only Horde
note Speak with Neeka Bloodscar in Kargath.
turnin 1418
goto 1418 6.50 47.20

step
only Horde
note Take Report to Helgrum from Neeka Bloodscar.
optional
accept 1420
goto 1418 6.50 47.20

step
only Horde
note Deliver Neeka's report to Helgrum in Stonard.
turnin 1420
goto 1435 47.90 55.20

step
only Horde
note Take Fall From Grace from the Fallen Hero of the Horde, near the road south of Stonard.
opens 45
accept 2784
goto 1435 34.40 66.00

step
only Horde
note Hear out the Fallen Hero of the Horde on the road south.
turnin 2784
goto 1435 34.29 66.14

step
only Horde
note Take The Disgraced One from the Fallen Hero of the Horde.
opens 45
after 2784
accept 2621
goto 1435 34.29 66.14

step
only Horde
note Report to Dispatch Commander Ruag.
turnin 2621
goto 1435 47.90 55.00

step
only Horde
note Take The Missing Orders from Dispatch Commander Ruag.
opens 45
after 2621
accept 2622
goto 1435 47.90 55.00

step
only Horde
note Ask Bengor about the ambush.
turnin 2622
goto 1435 45.00 57.30

step
only Horde
note Take The Swamp Talker from Bengor.
opens 45
after 2622
accept 2623
goto 1435 45.00 57.30

step
only Horde
note Kill the Swamp Talker in the eastern cave and loot the Warchief's Orders.
collect 2623
via 1435 66.37 76.54 Stagalbog Cave
goto 1435 62.60 88.10

step
only Horde
note Deliver the orders to the Fallen Hero. The monument stands on the swamp side of the Blasted Lands border.
turnin 2623
goto 1435 34.30 66.10

step
only Horde
note Take Pool of Tears from Fel'zerul.
opens 38
accept 1424
goto 1435 48.00 55.00

step
only Horde
note Collect ten Atal'ai Artifacts around the temple island in the Pool of Tears.
collect 1424
goto 1435 72.50 53.10

step
only Horde
note Return the artifacts to Fel'zerul.
turnin 1424
goto 1435 48.00 55.00

step
only Horde
note Take The Atal'ai Exile from Fel'zerul.
opens 38
after 1424
accept 1429
goto 1435 48.00 55.00

step
only Horde
note The swamp work is done. Riverglades is the next Horde map.
tip Ride north through Deadwind and Redridge into Riverglades. Rog'mar is the Horde hub.
confirm
]],
})
