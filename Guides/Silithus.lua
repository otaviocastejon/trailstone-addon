-- Original Silithus opening guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1451 Silithus, 1450 Moonglade, 1457 Darnassus, 1456 Thunder Bluff, 1455 Ironforge, 1454 Orgrimmar.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "silithus",
	title = "Silithus",
	minLevel = 55,
	maxLevel = 60,
	text = [[
# Original Trailstone route for Silithus.
guide Silithus
level 55 60

step
only Alliance
note Take Taking Back Silithus from Cenarion Emissary Jademoon in Ironforge.
optional
accept 8275
unless 8280
goto 1455 58.50 47.30

step
only Alliance
note Take The New Frontier from Courier Hammerfall in Ironforge.
unless 1015 1047
accept 1019
goto 1455 55.92 81.39

step
only Horde
note Take Taking Back Silithus from Cenarion Emissary Blackhoof in Orgrimmar.
optional
accept 8276
unless 8280
goto 1454 47.60 65.80

step
only Horde
note Take The New Frontier from Warcaller Gorlach in Orgrimmar.
unless 1000 1004
accept 1018
goto 1454 37.68 75.16

step
only Alliance
note Report to Arch Druid Fandral Staghelm in the Cenarion Enclave.
turnin 1015
turnin 1019
turnin 1047
goto 1457 34.81 9.26

step
only Alliance
note Take the next part of The New Frontier from Fandral Staghelm.
accept 6761
goto 1457 34.81 9.26

step
only Alliance
note Report to Mathrengyl Bearwalker in the Cenarion Enclave.
turnin 6761
goto 1457 35.40 8.40

step
only Alliance
note Take Rabine Saturna from Mathrengyl Bearwalker.
after 6761
accept 6762
goto 1457 35.40 8.40

step
only Alliance
note Take Mathrengyl's referral to Rabine Saturna in Nighthaven.
turnin 6762
goto 1450 51.60 44.80

step
only Alliance
note Take Wasteland from Rabine Saturna.
after 6762
accept 1124
goto 1450 51.60 44.80

step
only Horde
note Report to Arch Druid Hamuul Runetotem on Elder Rise.
turnin 1000
turnin 1004
turnin 1018
goto 1456 78.40 28.40

step
only Horde
note Take Rabine Saturna from Hamuul Runetotem.
accept 1123
goto 1456 78.40 28.40

step
only Horde
note Take Hamuul's referral to Rabine Saturna in Nighthaven.
turnin 1123
goto 1450 51.60 44.80

step
only Horde
note Take Wasteland from Rabine Saturna.
after 1123
accept 1124
goto 1450 51.60 44.80

step
note Take A Reliquary of Purity from Rabine Saturna.
opens 56
accept 5527
goto 1450 51.69 45.10

step
only Alliance
note Fly to Cenarion Hold.
tip Bind at the Hold inn. Silithus sits southwest of Tanaris.
fly 1451 50.70 34.60
goto 1450 48.00 67.30

step
only Horde
note Fly to Cenarion Hold.
tip Bind at the Hold inn. Silithus sits southwest of Tanaris.
fly 1451 50.70 34.60
goto 1450 32.10 66.60

step
note Deliver Rabine's letter to Layo Starstrike at Valor's Rest.
turnin 1124
goto 1451 81.90 18.80

step
note Take The Spirits of Southwind from Layo Starstrike.
after 1124
accept 1125
goto 1451 81.90 18.80

step
note Kill eight Tortured Druids and eight Tortured Sentinels in Southwind Village.
kill 1125
goto 1451 63.40 53.80

step
note Tell Layo Starstrike that the Southwind spirits are at rest.
turnin 1125
goto 1451 81.90 18.80

step
note Take Hive in the Tower from Layo Starstrike.
after 1125
accept 1126
goto 1451 81.90 18.80

step
note Climb Southwind Village's tower and kill Hive'Ashi Ambushers for the Encrusted Silithid Object.
collect 1126
goto 1451 60.20 52.40

step
note Find the dusty reliquary in the ruins of Southwind Village.
collect 5527
goto 1451 63.23 55.35

step
note Return the Encrusted Silithid Object to Layo Starstrike.
turnin 1126
goto 1451 81.90 18.80

step
note Take Umber, Archivist from Layo Starstrike.
after 1126
accept 6844
goto 1451 81.90 18.80

step
note Take Deadly Desert Venom from Beetix Ficklespragg at Cenarion Hold.
accept 8277
goto 1451 51.60 38.60

step
note Kill Stonelash scorpids for eight stingers and sand skitterers for eight fangs north of the Hold.
collect 8277
goto 1451 57.30 21.10 Sand Skitterer Fang, Stonelash Scorpid Stinger
also 1451 61.10 17.23 Sand Skitterer Fang, Stonelash Scorpid Stinger
also 1451 51.62 13.90 Sand Skitterer Fang, Stonelash Scorpid Stinger

step
note Return the stingers and fangs to Beetix Ficklespragg.
turnin 8277
goto 1451 51.60 38.60

step
note Take Noggle's Last Hope from Beetix Ficklespragg.
after 8277
accept 8278
goto 1451 51.60 38.60

step
note Kill Stonelash pincers, Stonelash flayers, and rock stalkers for three samples of each.
collect 8278
goto 1451 39.40 80.30 Rock Stalker Fang, Stonelash Flayer Stinger
also 1451 37.00 61.27 Stonelash Pincer Stinger

step
note Return the second samples to Beetix Ficklespragg.
turnin 8278
goto 1451 51.60 38.60

step
note Take Noggle's Lost Satchel from Beetix Ficklespragg.
after 8278
accept 8282
goto 1451 51.60 38.60

step
note Take Dearest Natalia from Commander Mar'alith at Cenarion Hold.
opens 58
accept 8304
goto 1451 49.20 34.18

step
note Recover Noggle's satchel from the southern mountains.
collect 8282
goto 1451 44.60 91.40

step
note Question Frankal Stonebridge and Rutgar Glyphshaper at the dwarves' camp in the south.
quest 8304
goto 1451 40.81 88.86 Frankal
each
also 1451 41.28 88.45 Rutgar

step
note Return Noggle's satchel to him at Cenarion Hold.
turnin 8282
goto 1451 51.60 38.50

step
note Tell Commander Mar'alith what the dwarves know.
turnin 8304
goto 1451 49.20 34.18

step
only Alliance
note Report Taking Back Silithus to Windcaller Proudhorn.
turnin 8275
goto 1451 51.10 38.30

step
only Horde
note Report Taking Back Silithus to Windcaller Proudhorn.
turnin 8276
goto 1451 51.10 38.30

step
note Take Securing the Supply Lines from Windcaller Proudhorn.
accept 8280
goto 1451 51.20 38.30

step
note Kill fifteen Dredge Strikers north of the Hold.
kill 8280
goto 1451 54.10 28.10
also 1451 52.93 16.91
also 1451 59.04 15.72

step
note Tell Windcaller Proudhorn that the strikers are dead.
turnin 8280
goto 1451 51.20 38.30

step
note Take Stepping Up Security from Windcaller Proudhorn.
after 8280
accept 8281
goto 1451 51.20 38.30

step
note Kill twenty Dredge Crushers west of the Hold.
kill 8281
goto 1451 39.50 50.80

step
note Return the crusher hunt to Windcaller Proudhorn.
turnin 8281
goto 1451 51.20 38.30

step
note Take The Twilight Mystery from Geologist Larksbane at Cenarion Hold.
accept 8284
goto 1451 49.70 37.50

step
note Pick up eight Twilight Tablet Fragments around the northern Twilight camp.
collect 8284
goto 1451 23.10 12.60

step
note Return the tablet fragments to Geologist Larksbane.
turnin 8284
goto 1451 49.70 37.50

step
note Take The Deserter from Geologist Larksbane.
after 8284
accept 8285
goto 1451 49.70 37.50

step
note Carry the restored tablet to Hermit Ortell in southeastern Silithus.
turnin 8285
goto 1451 67.20 69.80

step
note Take The Twilight Lexicon from Hermit Ortell.
after 8285
accept 8279
goto 1451 67.20 69.80

step
note Kill Twilight Keeper Mayna and loot chapter 1 of the Twilight Lexicon.
collect 8279
goto 1451 26.40 36.60 Twilight Lexicon - Chapter 1

step
note Kill Twilight Keeper Exeter and loot chapter 2 of the Twilight Lexicon.
collect 8279
goto 1451 16.10 86.40 Twilight Lexicon - Chapter 2

step
note Kill Twilight Keeper Havunth and loot chapter 3 of the Twilight Lexicon.
collect 8279
goto 1451 40.90 42.20 Twilight Lexicon - Chapter 3

step
note Return the three Twilight Lexicon chapters to Hermit Ortell.
turnin 8279
goto 1451 67.20 69.80

step
note Take A Terrible Purpose from Hermit Ortell.
after 8279
accept 8287
goto 1451 67.20 69.80

step
note Carry Ortell's decoded purpose to Commander Mar'alith at Cenarion Hold.
turnin 8287
goto 1451 49.20 34.20

step
note Take True Believers from Hermit Ortell.
after 8279
optional
accept 8323
goto 1451 67.20 69.80

step
note Kill Twilight's Hammer cultists around Silithus for ten Encrypted Twilight Texts.
collect 8323
goto 1451 26.40 36.60

step
note Return the encrypted texts to Hermit Ortell.
turnin 8323
goto 1451 67.20 69.80

step
note Take Secret Communication from Bor Wildmane at Cenarion Hold.
optional
opens 57
accept 8318
goto 1451 48.60 37.80

step
note Kill Twilight's Hammer cultists for ten more Encrypted Twilight Texts.
collect 8318
goto 1451 26.40 36.60

step
note Return the texts to Bor Wildmane.
turnin 8318
goto 1451 48.60 37.80

step
note Take WANTED: Deathclasp, Terror of the Sands from the wanted poster at Cenarion Hold.
accept 8283
goto 1451 51.40 38.30

step
note Kill Deathclasp in the southern sands and loot its pincer. Bring a group.
group
collect 8283
goto 1451 45.10 92.30

step
note Deliver Deathclasp's pincer to Vish Kozus.
turnin 8283
goto 1451 50.80 33.70

step
note Take Desert Recipe from Calandrath at the Cenarion Hold inn.
tip It needs cooking 285.
accept 8307
goto 1451 51.90 39.20

step
note Find the Sandy Cookbook on a crate in the Twilight's Hammer camp west of Cenarion Hold.
quest 8307
goto 1451 37.90 45.30

step
note Open the Sandy Cookbook to finish Desert Recipe.
turnin 8307
goto 1451 37.90 45.30

step
note Take Sharing the Knowledge from the Sandy Cookbook.
after 8307
optional
accept 8313
goto 1451 37.90 45.30

step
note Return the torn recipe page to Calandrath.
turnin 8313
goto 1451 51.90 39.20

step
note Take Kitchen Assistance from Calandrath.
tip It needs cooking 285.
after 8313
accept 8317
goto 1451 51.90 39.20

step
note Buy ten Soothing Spices from a Cenarion Hold trade vendor and cook ten dumplings with Sandworm Meat from the dredge worms.
collect 8317
goto 1451 51.90 39.20

step
note Return the dumplings to Calandrath.
turnin 8317
goto 1451 51.90 39.20

step
note Take the Encrusted Silithid Object to Umber in Nighthaven.
turnin 6844
goto 1450 44.90 35.60

step
note Take Uncovering Past Secrets from Umber.
after 6844
accept 6845
goto 1450 44.90 35.60

step
note Report what Umber found to Rabine Saturna.
turnin 6845
goto 1450 51.60 44.80

step
note Give the reliquary to Rabine Saturna.
turnin 5527
goto 1450 51.69 45.10

step
note Take Under the Chitin Was... from Umber.
after 6845
accept 1185
goto 1450 44.90 35.60

step
note Speak with Umber again to finish Under the Chitin Was...
turnin 1185
goto 1450 44.90 35.60

step
note The work in Silithus is done.
tip Cenarion Hold keeps offering field duty and hive reports.
confirm
]],
})
