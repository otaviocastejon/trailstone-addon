-- Original Alliance Stranglethorn guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Map 1434 is Stranglethorn Vale.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "stranglethorn-alliance",
	title = "Stranglethorn (Alliance)",
	minLevel = 30,
	maxLevel = 36,
	only = "Alliance",
	next = "stranglethorn-south-alliance",
	text = [[
# Original Trailstone route for Alliance entering northern Stranglethorn.
guide Stranglethorn (Alliance)
level 30 36
fits 31
only Alliance
next stranglethorn-south-alliance

step
only Alliance
note Fly from Ironforge to Darkshire.
tip If Darkshire is locked, fly to Stormwind and ride through Duskwood.
fly 1431 77.50 44.30
goto 1455 55.50 47.70

step
only Alliance
note Take the Cursed Eye to Archbishop Benedictus in Stormwind Cathedral if you still carry it.
turnin 293
goto 1453 50.31 45.47

step
only Alliance
note Take the south road from Darkshire into Stranglethorn. Rebel Camp is the first Alliance stop.
goto 1434 38.00 3.30

step
only Alliance
note Restock at Corporal Bluth and take the Rebel Camp flight path if it is still locked.
goto 1434 38.00 3.00

step
only Alliance
note Sergeant Yohwa wants Kurzen's jungle fighters thinned.
accept 203
goto 1434 38.00 3.30

step
only Alliance
note Yohwa also wants Jungle Remedies and Venom Fern Extract.
accept 204
goto 1434 38.00 3.30

step
only Alliance
note If Private Thorsen offers Jungle Secrets, take it.
optional
accept 215
goto 1434 40.34 8.44

step
only Alliance
note Hunt Kurzen Jungle Fighters and Medicine Men at the compound.
kill 203
goto 1434 44.80 10.10

step
only Alliance
note Search the compound supply crates for Jungle Remedies and Venom Fern Extract.
collect 204
goto 1434 44.80 10.10

step
only Alliance
note Return The Second Rebellion to Sergeant Yohwa.
turnin 203
goto 1434 38.00 3.30

step
only Alliance
note Return Bad Medicine to Sergeant Yohwa.
turnin 204
goto 1434 38.00 3.30

step
only Alliance
note Speak with Lieutenant Doren about Jungle Secrets.
turnin 215
goto 1434 38.00 3.10

step
only Alliance
note Take Bookie Herod's Records from Lieutenant Doren.
after 215
optional
accept 200
goto 1434 38.00 3.10

step
only Alliance
note Inspect Bookie Herod's Records on the top floor of the two-story house.
quest 200
goto 1434 47.80 8.80

step
only Alliance
note Hand in Bookie Herod's Records at the book itself.
turnin 200
goto 1434 43.67 9.37

step
only Alliance
note Take The Hidden Key from Bookie Herod's Records.
after 200
optional
accept 328
goto 1434 43.67 9.37

step
only Alliance
note Find the brass key named in Herod's records.
quest 328
goto 1434 49.60 7.70

step
only Alliance
note Open the Stockpile strongbox with the brass key and take Bookie Herod's Records follow-up.
turnin 328
goto 1434 49.60 7.70

step
only Alliance
note Take the Stockpile strongbox follow-up.
after 328
optional
accept 329
goto 1434 49.60 7.70

step
only Alliance
note Take the muddy note to Lieutenant Doren.
turnin 329
goto 1434 38.00 3.10

step
only Alliance
note Take Patrol Schedules from Lieutenant Doren.
after 329
optional
accept 330
goto 1434 38.00 3.10

step
only Alliance
note Ask Corporal Sethman about the patrol schedule.
turnin 330
goto 1434 38.00 3.10

step
only Alliance
note Take Report to Doren from Corporal Sethman.
after 330
optional
accept 331
goto 1434 38.00 3.10

step
only Alliance
note Report the patrol schedule to Lieutenant Doren.
turnin 331
goto 1434 38.00 3.10

step
only Alliance
note Corporal Kaleb wants his broken cooking pot carried to Booty Bay.
opens 32
accept 210
goto 1434 37.70 3.30

step
only Alliance
note Follow the river south to Nesingwary's Expedition. Barnil Stonepot sends you to Hemet.
accept 583
goto 1434 35.70 10.60

step
only Alliance
note Introduce yourself to Hemet Nesingwary.
turnin 583
goto 1434 35.70 10.80

step
only Alliance
note Take Tiger Mastery from Ajeck Rouack.
after 583
accept 185
goto 1434 35.60 10.60

step
only Alliance
note Take Panther Mastery from Sir S. J. Erlgadin.
after 583
accept 190
goto 1434 35.60 10.60

step
only Alliance
note Take Raptor Mastery from Hemet Nesingwary Jr.
after 583
accept 194
goto 1434 35.70 10.80

step
only Alliance
note Young Stranglethorn Tigers hunt the jungle just west of the camp.
kill 185
goto 1434 33.60 11.00

step
only Alliance
note Young Panthers hunt the jungle east of the camp.
kill 190
goto 1434 42.30 13.20

step
only Alliance
note Stranglethorn Raptors hunt the clearings well west of the camp.
kill 194
goto 1434 26.60 16.00

step
only Alliance
note Return Tiger Mastery and take the second tiger hunt.
turnin 185
goto 1434 35.60 10.60

step
only Alliance
note Take the second tiger hunt from Ajeck Rouack.
after 185
accept 186
goto 1434 35.60 10.60

step
only Alliance
note Return Panther Mastery and take the second panther hunt.
turnin 190
goto 1434 35.60 10.60

step
only Alliance
note Take the second panther hunt from Sir S. J. Erlgadin.
after 190
accept 191
goto 1434 35.60 10.60

step
only Alliance
note Return Raptor Mastery and take the second raptor hunt.
turnin 194
goto 1434 35.70 10.80

step
only Alliance
note Take the second raptor hunt from Hemet Nesingwary Jr.
after 194
accept 195
goto 1434 35.70 10.80

step
only Alliance
note Ordinary Stranglethorn Tigers hunt east of the camp.
kill 186
goto 1434 46.60 16.00

step
only Alliance
note Ordinary Panthers share those eastern paths.
kill 191
goto 1434 30.80 15.80

step
only Alliance
note Lashtail Raptors hunt the same eastern clearings.
kill 195
goto 1434 38.80 18.40

step
only Alliance
note Return the second tiger hunt and take the elder tigers.
turnin 186
goto 1434 35.60 10.60

step
only Alliance
note Take the elder tiger hunt from Ajeck Rouack.
after 186
accept 187
goto 1434 35.60 10.60

step
only Alliance
note Return the second panther hunt to Sir S. J. Erlgadin.
turnin 191
goto 1434 35.60 10.60

step
only Alliance
note Return the second raptor hunt to Hemet Nesingwary Jr.
turnin 195
goto 1434 35.70 10.80

step
only Alliance
note Elder Stranglethorn Tigers hunt the deeper jungle south of camp.
kill 187
goto 1434 33.00 18.00

step
only Alliance
note Return the elder tiger hunt and take Sin'Dall.
turnin 187
goto 1434 35.60 10.60

step
only Alliance
note Take Sin'Dall from Ajeck Rouack.
after 187
accept 188
goto 1434 35.60 10.60

step
only Alliance
note Sin'Dall prowls the western hills. Take her paw.
collect 188
goto 1434 32.20 17.40

step
only Alliance
note Return Sin'Dall's paw to Ajeck Rouack.
turnin 188
goto 1434 35.60 10.60

step
only Alliance
note Take Anything of Value from the scavenged supplies west of Nesingwary's camp.
accept 97328
goto 1434 31.47 12.88

step
only Alliance
note Take Where's the Key? from Zimmix Sputterspark in the Ruins of Zul'Kunda.
accept 97329
goto 1434 23.46 12.79

step
only Alliance
note Kill Bloodscalp trolls in the same ruins until the Primitive Key drops.
collect 97329
goto 1434 23.70 10.90

step
only Alliance
note Pick up eight Stolen Shipments in the Ruins of Zul'Kunda.
collect 97328
goto 1434 23.40 10.10

step
only Alliance
note Return the key to Zimmix Sputterspark.
turnin 97329
goto 1434 23.46 12.79

step
only Alliance
note Take Zimmix's Great Escape from Zimmix Sputterspark once you are ready to walk with him.
after 97329
accept 97331
goto 1434 23.46 12.79

step
only Alliance
note Escort Zimmix Sputterspark east out of the ruins and keep him alive.
quest 97331
goto 1434 26.85 11.42

step
only Alliance
note Northern Stranglethorn is done for now.
tip Booty Bay is the next Alliance stop. Take the south road, or fly if the bay path is known. Carry Kaleb's pot if you have it.
confirm
]],
})
