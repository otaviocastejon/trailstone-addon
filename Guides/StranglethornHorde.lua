-- Original Horde Stranglethorn guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1434 Stranglethorn Vale, 1420 Tirisfal Glades.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "stranglethorn-horde",
	title = "Stranglethorn (Horde)",
	minLevel = 30,
	maxLevel = 36,
	only = "Horde",
	next = "stranglethorn-south-horde",
	text = [[
# Original Trailstone route for Horde entering northern Stranglethorn.
guide Stranglethorn (Horde)
level 30 36
fits 32
only Horde
next stranglethorn-south-horde

step
only Horde
note Take the Orgrimmar zeppelin to Grom'gol.
tip The tower stands just outside Orgrimmar. If you are in Undercity, the tower near Brill has a zeppelin to Grom'gol too.
zeppelin 1434 31.40 29.90
goto 1411 50.70 12.90

step
only Horde
note Bind at Grom'gol, repair with Krakk, and take the camp flight path.
goto 1434 31.50 29.80

step
only Horde
note Nimboya wants Bloodscalp trophies. Take Hunt for Yenniku.
accept 581
goto 1434 32.20 27.70

step
only Horde
note Commander Aggro'gosh wants Lashtail Raptors thinned around Grom'gol.
opens 33
accept 568
goto 1434 32.20 28.90

step
only Horde
note Follow the river north to Nesingwary's Expedition. Barnil Stonepot sends you to Hemet.
accept 583
goto 1434 35.70 10.60

step
only Horde
note Introduce yourself to Hemet Nesingwary.
turnin 583
goto 1434 35.70 10.80

step
only Horde
note Give Roon's horn to Hemet Nesingwary.
turnin 5763
goto 1434 35.66 10.81

step
only Horde
note Take Tiger Mastery from Ajeck Rouack.
after 583
accept 185
goto 1434 35.60 10.60

step
only Horde
note Take Panther Mastery from Sir S. J. Erlgadin.
after 583
accept 190
goto 1434 35.60 10.60

step
only Horde
note Take Raptor Mastery from Hemet Nesingwary Jr.
after 583
accept 194
goto 1434 35.70 10.80

step
only Horde
note Young Stranglethorn Tigers hunt the jungle just west of the camp.
kill 185
goto 1434 33.60 11.00

step
only Horde
note Young Panthers hunt the jungle east of the camp.
kill 190
goto 1434 42.30 13.20

step
only Horde
note Stranglethorn Raptors hunt the clearings well west of the camp.
kill 194
goto 1434 26.60 16.00

step
only Horde
note Return Tiger Mastery and take the second tiger hunt.
turnin 185
goto 1434 35.60 10.60

step
only Horde
note Take the second tiger hunt from Ajeck Rouack.
after 185
accept 186
goto 1434 35.60 10.60

step
only Horde
note Return Panther Mastery and take the second panther hunt.
turnin 190
goto 1434 35.60 10.60

step
only Horde
note Take the second panther hunt from Sir S. J. Erlgadin.
after 190
accept 191
goto 1434 35.60 10.60

step
only Horde
note Return Raptor Mastery and take the second raptor hunt.
turnin 194
goto 1434 35.70 10.80

step
only Horde
note Take the second raptor hunt from Hemet Nesingwary Jr.
after 194
accept 195
goto 1434 35.70 10.80

step
only Horde
note Ordinary Stranglethorn Tigers hunt east of the camp.
kill 186
goto 1434 46.60 16.00

step
only Horde
note Ordinary Panthers share those eastern paths.
kill 191
goto 1434 30.80 15.80

step
only Horde
note Lashtail Raptors hunt the same eastern clearings. The kills also count for Grom'gol.
kill 195
kill 568
goto 1434 38.80 18.40

step
only Horde
note Return the second tiger hunt and take the elder tigers.
turnin 186
goto 1434 35.60 10.60

step
only Horde
note Take the elder tiger hunt from Ajeck Rouack.
after 186
accept 187
goto 1434 35.60 10.60

step
only Horde
note Return the second panther hunt to Sir S. J. Erlgadin.
turnin 191
goto 1434 35.60 10.60

step
only Horde
note Return the second raptor hunt to Hemet Nesingwary Jr.
turnin 195
goto 1434 35.70 10.80

step
only Horde
note Elder Stranglethorn Tigers hunt the deeper jungle. Take Mok'thardin's fang if a tigress drops it.
kill 187
goto 1434 33.00 18.00

step
only Horde
note Return the elder tiger hunt and take Sin'Dall.
turnin 187
goto 1434 35.60 10.60

step
only Horde
note Take Anything of Value from the scavenged supplies west of Nesingwary's camp.
accept 97328
goto 1434 31.47 12.88

step
only Horde
note Bloodscalp trolls in the northern ruins drop the trophies Nimboya wants.
collect 581
goto 1434 20.00 12.00

step
only Horde
note Take Where's the Key? from Zimmix Sputterspark in the Ruins of Zul'Kunda.
accept 97329
goto 1434 23.46 12.79

step
only Horde
note Kill Bloodscalp trolls in the same ruins until the Primitive Key drops.
collect 97329
goto 1434 23.70 10.90

step
only Horde
note Pick up eight Stolen Shipments in the Ruins of Zul'Kunda.
collect 97328
goto 1434 23.40 10.10

step
only Horde
note Return the key to Zimmix Sputterspark.
turnin 97329
goto 1434 23.46 12.79

step
only Horde
note Take Zimmix's Great Escape from Zimmix Sputterspark once you are ready to walk with him.
after 97329
accept 97331
goto 1434 23.46 12.79

step
only Horde
note Escort Zimmix Sputterspark east out of the ruins and keep him alive.
quest 97331
goto 1434 26.85 11.42

step
only Horde
note Return Hunt for Yenniku and take Headhunting.
turnin 581
goto 1434 32.20 27.70

step
only Horde
note Return the Lashtail defense to Aggro'gosh and take the ogre defense.
turnin 568
goto 1434 32.20 28.90

step
only Horde
note Take the stolen shipments to Wharfmaster Lozgil on the Booty Bay docks.
turnin 97328
goto 1434 26.35 73.56

step
only Horde
note Tell Wharfmaster Lozgil that Zimmix is safe.
turnin 97331
goto 1434 26.35 73.56

step
only Horde
note Take Supply and Demand from Drizzlik.
accept 575
goto 1434 28.30 77.60

step
only Horde
note Take Investigate the Camp from Krazek.
accept 201
goto 1434 26.90 77.20

step
only Horde
note Take Bloodscalp Ears from Kebok.
accept 189
goto 1434 27.00 77.00

step
only Horde
note Take Hostile Takeover from Kebok.
opens 31
accept 213
goto 1434 27.00 77.00

step
only Horde
note Take Singing Blue Shards from Crank Fizzlebub.
accept 605
goto 1434 27.10 77.30

step
only Horde
note Kin'weelay wants Bloody Bone Necklaces from the same Bloodscalp camps.
accept 596
goto 1434 32.20 27.80

step
only Horde
note Take Headhunting from Nimboya.
after 581
accept 582
goto 1434 32.20 27.70

step
only Horde
note Take The Vile Reef from Kin'weelay at Grom'gol.
accept 629
goto 1434 32.27 27.71

step
only Horde
note Take The Defense of Grom'gol's ogre hunt from Aggro'gosh.
opens 33
after 568
accept 569
goto 1434 32.20 28.90

step
only Horde
note Far Seer Mok'thardin starts his enchantment work with Shadowmaw Claws and a Pristine Tigress Fang.
opens 33
accept 570
goto 1434 32.10 29.20

step
only Horde
note Hunt Mosh'Ogg Brutes and Witch Doctors at the Mizjah Ruins.
kill 569
goto 1434 36.50 31.60

step
only Horde
note Kill Venture Company geologists around Lake Nazferiti for Tumbled Crystals.
collect 213
goto 1434 43.00 19.00

step
only Horde
note Kill River Crocolisks along Lake Nazferiti and the river by Nesingwary's camp for Large River Crocolisk Skins.
collect 575
goto 1434 36.90 10.50

step
only Horde
note Inspect Nesingwary's Expedition camp.
quest 201
goto 1434 35.70 10.80

step
only Horde
note Kill Bloodscalp trolls in Bal'lal, Tkashi, and Zul'Kunda and loot their ears.
collect 189
goto 1434 29.00 19.20

step
only Horde
note Kill Crystal Spine Basilisks on the western shore south of Zul'Kunda for Singing Crystal Shards.
collect 605
goto 1434 24.00 17.00

step
only Horde
note The same Bloodscalp camps drop Bloody Bone Necklaces.
collect 596
goto 1434 20.00 12.00

step
only Horde
note Bloodscalp Headhunters drop the Shrunken Heads.
collect 582
goto 1434 24.80 10.60

step
only Horde
note Recover the tablet shard from the Vile Reef.
collect 629
goto 1434 24.60 22.40

step
only Horde
note Return the Bloodscalp necklaces to Kin'weelay.
turnin 596
goto 1434 32.20 27.80

step
only Horde
note Return the heads to Nimboya.
turnin 582
goto 1434 32.20 27.70

step
only Horde
note Return the Vile Reef shard to Kin'weelay.
turnin 629
goto 1434 32.20 27.80

step
only Horde
note Return the ogre defense to Commander Aggro'gosh.
turnin 569
goto 1434 32.20 28.90

step
only Horde
note Take Weed Whacked from Gemmil at Grom'gol.
opens 33
accept 97453
goto 1434 32.77 28.45

step
only Horde
note Kill Carnivorous Weeds just south of Grom'gol.
kill 97453
goto 1434 32.84 28.65

step
only Horde
note Tell Nerrist that the weeds are gone.
turnin 97453
goto 1434 32.70 29.23

step
only Horde
note Take Sin'Dall from Ajeck Rouack.
after 187
accept 188
goto 1434 35.60 10.60

step
only Horde
note Sin'Dall prowls the western hills. Take her paw.
collect 188
goto 1434 32.20 17.40

step
only Horde
note Take Shadowmaw Panthers from Sir S. J. Erlgadin.
after 191
accept 192
goto 1434 35.60 10.60

step
only Horde
note Kill Shadowmaw Panthers in the eastern jungle.
kill 192
goto 1434 46.45 22.54

step
only Horde
note Shadowmaw Panthers also drop the claws Mok'thardin wants.
collect 570
goto 1434 46.45 22.54

step
only Horde
note Take The Cook in the Cage from Wendel Mathers in the Kurzen compound.
accept 97047
goto 1434 44.27 7.90

step
only Horde
note Take a Kurzen uniform from the supply crate in the compound.
collect 97047
goto 1434 49.58 7.77 Kurzen Fighter's Uniform

step
only Horde
note Kill Kurzen Elites and Subchiefs until the Compound Cage Key drops.
collect 97047
goto 1434 47.90 6.40 Compound Cage Key

step
only Horde
note Return the key and the uniform to Wendel Mathers.
turnin 97047
goto 1434 44.27 7.90

step
only Horde
note Take Returning to Port from Wendel Mathers.
after 97047
accept 97048
goto 1434 44.27 7.90

step
only Horde
note Return Sin'Dall's paw to Ajeck Rouack.
turnin 188
goto 1434 35.60 10.60

step
only Horde
note Return the Shadowmaw hunt to Sir S. J. Erlgadin.
turnin 192
goto 1434 35.60 10.60

step
only Horde
note Return the claws and the fang to Far Seer Mok'thardin.
turnin 570
goto 1434 32.10 29.20

step
only Horde
note Return the river skins to Drizzlik.
turnin 575
goto 1434 28.30 77.60

step
only Horde
note Return the camp report to Krazek.
turnin 201
goto 1434 26.90 77.20

step
only Horde
note Return the ears to Kebok.
turnin 189
goto 1434 27.00 77.00

step
only Horde
note Return the tumbled crystals to Kebok.
turnin 213
goto 1434 27.00 77.00

step
only Horde
note Return the shards to Crank Fizzlebub.
turnin 605
goto 1434 27.10 77.30

step
only Horde
note Tell Captain Aransas in Booty Bay about Wendel.
turnin 97048
goto 1434 27.69 76.66

step
only Horde
note Northern Stranglethorn is done for now.
tip The southern half starts here in Booty Bay and suits level 38 and up. Below that, fly to Grom'gol and take the zeppelin to Undercity for Arathi.
confirm
]],
})
