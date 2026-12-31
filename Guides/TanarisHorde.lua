-- Original Horde Tanaris guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1446 Tanaris, 1458 Undercity, 1454 Orgrimmar, 1434 Stranglethorn, 1425 Hinterlands.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "tanaris-horde",
	title = "Tanaris (Horde)",
	minLevel = 40,
	maxLevel = 50,
	only = "Horde",
	next = "feralas-horde",
	text = [[
# Original Trailstone route for Horde entering Tanaris.
guide Tanaris (Horde)
level 40 50
fits 43
only Horde
next feralas-horde

step
only Horde
note Take Errand for Apothecary Zinge from Apothecary Zinge in Undercity.
optional
accept 232
goto 1458 50.10 68.00

step
only Horde
note Collect Zinge's kit from Alessandro Luca.
turnin 232
goto 1458 58.70 54.80

step
only Horde
note Take Errand for Apothecary Zinge from Alessandro Luca.
after 232
accept 238
goto 1458 58.70 54.80

step
only Horde
note Bring the kit back to Apothecary Zinge.
turnin 238
goto 1458 50.10 68.00

step
only Horde
note Take Into the Field from Apothecary Zinge.
after 238
accept 243
goto 1458 50.10 68.00

step
only Horde
note Fly to Gadgetzan. The Horde flight master stands on the north side of town.
tip Bind at Innkeeper Fizzgrimble. Krinkle Goodsteel repairs in the square.
fly 1446 51.60 25.50
goto 1446 51.20 27.50

step
only Horde
note Deliver Zinge's kit to Chief Engineer Bilgewhizzle.
turnin 243
goto 1446 52.40 28.50

step
only Horde
note Take Slake That Thirst from Chief Engineer Bilgewhizzle.
after 243
optional
accept 379
keep 8483 5 quiet
goto 1446 52.40 28.50

step
only Horde
note Take Wastewander Justice from Chief Engineer Bilgewhizzle.
accept 1690
goto 1446 52.40 28.50

step
only Horde
note Take Water Pouch Bounty from Spigot Operator Luglunket.
accept 1707
keep 8483 5 quiet
goto 1446 52.50 28.40

step
only Horde
note Take WANTED: Caliph Scorpidsting from the wanted poster by the inn.
accept 2781
goto 1446 51.90 27.00

step
only Horde
note Take Gadgetzan Water Survey from Senior Surveyor Fizzledowser.
accept 992
goto 1446 50.20 27.50

step
only Horde
note Take The Thirsty Goblin from Marin Noggenfogger.
opens 44
accept 2605
goto 1446 51.80 28.60

step
only Horde
note Take Thistleshrub Valley from Tran'rek.
opens 45
accept 3362
goto 1446 51.60 26.80

step
only Horde
note Kill Wastewander bandits and thieves at the camps east of Gadgetzan.
kill 1690
goto 1446 64.40 33.50 Wastewander Bandit, Wastewander Thief
also 1446 60.79 24.20 Wastewander Bandit, Wastewander Thief

step
only Horde
note Collect five water pouches from the same Wastewander camps.
tip Bilgewhizzle wants five as well, so ten is best.
tip Save five extra if Bilgewhizzle still wants them for Zinge's power source.
collect 1707
goto 1446 64.40 33.50

step
only Horde
note Return to Chief Engineer Bilgewhizzle and report the hunt.
turnin 1690
goto 1446 52.40 28.50

step
only Horde
note Take More Wastewander Justice from Chief Engineer Bilgewhizzle.
after 1690
accept 1691
goto 1446 52.40 28.50

step
only Horde
note Collect five more water pouches from the Wastewander camps for Bilgewhizzle.
collect 379
goto 1446 63.60 31.00

step
only Horde
note Return five pouches to Luglunket. Trade five more to Bilgewhizzle for Zinge's power source.
turnin 1707
turnin 379
goto 1446 52.50 28.40

step
only Horde
note Take Tanaris Field Sampling from Bilgewhizzle.
after 379
optional
accept 654
goto 1446 52.40 28.50

step
only Horde
note Use the power source only when you are ready. Collect eight acceptable samples each from basilisks, hyenas, and scorpids within two hours.
quest 654
goto 1446 52.20 26.20

step
only Horde
note Return the field testing kit to Chief Engineer Bilgewhizzle.
turnin 654
goto 1446 52.40 28.50

step
only Horde
note Take Return to Apothecary Zinge from Bilgewhizzle.
after 654
accept 864
goto 1446 52.40 28.50

step
only Horde
note Deliver the sealed kit to Apothecary Zinge.
turnin 864
goto 1458 50.10 68.00

step
only Horde
note Kill Wastewander rogues, assassins, and shadow mages at Noonshade Ruins southeast of town.
kill 1691
goto 1446 60.20 32.40 Wastewander Assassin, Wastewander Rogue, Wastewander Shadow Mage
also 1446 60.52 38.55 Wastewander Assassin, Wastewander Rogue, Wastewander Shadow Mage

step
only Horde
note Kill Caliph Scorpidsting at Noonshade Ruins and loot his head.
collect 2781
goto 1446 61.80 38.20

step
only Horde
note Return the second hunt and the bounty to Bilgewhizzle.
turnin 1691
turnin 2781
goto 1446 52.40 28.50

step
only Horde
note Use the dowsing widget at Sandsorrow Watch.
quest 992
goto 1446 39.00 29.00

step
only Horde
note Return the tapped widget to Senior Surveyor Fizzledowser.
turnin 992
goto 1446 50.20 27.50

step
only Horde
note Take Noxious Lair Investigation from Senior Surveyor Fizzledowser.
after 992
accept 82
goto 1446 50.90 27.00

step
only Horde
note Kill Centipaar insects in the Noxious Lair west of Gadgetzan for five insect parts.
collect 82
goto 1446 34.00 46.20

step
only Horde
note Return the insect parts to Alchemist Pestlezugg.
turnin 82
goto 1446 50.90 27.00

step
only Horde
note Take The Scrimshank Redemption from Senior Surveyor Fizzledowser.
after 82
accept 10
goto 1446 50.20 27.50

step
only Horde
note Recover Scrimshank's surveying gear from the Gaping Chasm.
collect 10
goto 1446 56.00 71.20

step
only Horde
note Return the gear to Senior Surveyor Fizzledowser.
turnin 10
goto 1446 50.20 27.50

step
only Horde
note Take Insect Part Analysis from Fizzledowser.
after 10
accept 110
goto 1446 50.20 27.50

step
only Horde
note Ask Alchemist Pestlezugg about his analysis.
turnin 110
goto 1446 50.90 27.00

step
only Horde
note Take Pestlezugg's report, the second Insect Part Analysis.
after 110
accept 113
goto 1446 50.90 27.00

step
only Horde
note Deliver the report to Senior Surveyor Fizzledowser.
turnin 113
goto 1446 50.20 27.50

step
only Horde
note Take Rise of the Silithid from Fizzledowser.
after 113
accept 32
goto 1446 50.20 27.50

step
only Horde
note Deliver Fizzledowser's report to Zilzibin Drumlore in Orgrimmar.
turnin 32
goto 1454 56.40 46.40

step
only Horde
note Take March of the Silithid from Zilzibin Drumlore.
optional
opens 50
accept 4494
goto 1454 56.40 46.40

step
only Horde
note Carry Zilzibin's warning to Alchemist Pestlezugg.
turnin 4494
goto 1446 50.80 27.00

step
only Horde
note Take Bungle in the Jungle from Alchemist Pestlezugg.
optional
opens 50
accept 4496
keep 11018 5 quiet
goto 1446 50.80 27.00

step
only Horde
note Kill thistleshrub dew collectors in the southwest garden for the laden gland.
collect 2605
goto 1446 29.40 66.30

step
only Horde
note Kill eight gnarled thistleshrubs and eight rootshapers for Tran'rek.
kill 3362
goto 1446 29.60 66.40

step
only Horde
note Return the gland to Marin Noggenfogger.
turnin 2605
goto 1446 51.80 28.60

step
only Horde
note Take In Good Taste from Marin Noggenfogger.
opens 44
after 2605
accept 2606
goto 1446 51.80 28.60

step
only Horde
note Return the thistleshrub hunt to Tran'rek.
turnin 3362
goto 1446 51.60 26.80

step
only Horde
note Deliver Marin's dew to Sprinkle.
turnin 2606
goto 1446 51.10 26.90

step
only Horde
note Take Sprinkle's Secret Ingredient from Sprinkle.
opens 44
after 2606
accept 2641
goto 1446 51.10 26.90

step
only Horde
note Pick up the Violet Tragan underwater in the small Hinterlands lake.
collect 2641
goto 1425 41.00 59.80

step
only Horde
note Return the mushroom to Sprinkle.
turnin 2641
goto 1446 51.10 26.90

step
only Horde
note Take Delivery for Marin from Sprinkle.
opens 44
after 2641
accept 2661
goto 1446 51.10 26.90

step
only Horde
note Give the powder to Marin Noggenfogger.
turnin 2661
goto 1446 51.80 28.60

step
only Horde
note Take Noggenfogger Elixir from Marin Noggenfogger.
opens 44
after 2661
accept 2662
goto 1446 51.80 28.60

step
only Horde
note Stay with Marin while he mixes the Noggenfogger Elixir.
turnin 2662
goto 1446 51.80 28.60

step
only Horde
note Take Gahz'ridian from Marvon Rivetseeker in the desert south of Gadgetzan.
opens 43
accept 3161
goto 1446 52.70 45.90

step
only Horde
note Wear Marvon's detector and collect thirty Gahz'ridian ornaments from the sand.
tip The ornaments only show while the detector is worn.
collect 3161
goto 1446 47.60 57.20

step
only Horde
note Return the ornaments to Marvon.
turnin 3161
goto 1446 52.70 45.90

step
only Horde
note Take Stoley's Debt from "Sea Wolf" MacKinley in Booty Bay.
optional
accept 2872
unless 2873
goto 1434 27.78 77.07

step
only Horde
note Take WANTED: Andre Firebeard from the wanted poster at Steamwheedle Port.
accept 2875
goto 1446 67.10 23.90

step
only Horde
note Speak with Stoley at Steamwheedle Port.
turnin 2872
goto 1446 67.10 24.00

step
only Horde
note Take Southsea Shakedown from Security Chief Bilgewhizzle at Steamwheedle Port.
accept 8366
goto 1446 67.06 23.89

step
only Horde
note Take Pirate Hats Ahoy! from Haughty Modiste at Steamwheedle Port.
accept 8365
goto 1446 66.56 22.27

step
only Horde
note Take Stoley's Shipment from Stoley.
accept 2873
goto 1446 67.10 24.00

step
only Horde
note Pick up Stoley's shipment in the pirate town at Lost Rigger Cove.
collect 2873
goto 1446 72.20 46.80

step
only Horde
note Kill Andre Firebeard in the same pirate town and loot his head.
collect 2875
goto 1446 73.40 47.10

step
only Horde
note Kill ten pirates, ten freebooters, ten dock workers, and ten swashbucklers around Lost Rigger Cove.
kill 8366
goto 1446 70.90 45.90 Southsea Pirate
also 1446 73.00 45.20 Southsea Freebooter
also 1446 74.50 46.50 Southsea Dock Worker, Southsea Swashbuckler

step
only Horde
note Loot twenty Southsea Pirate Hats from the same pirates.
collect 8365
goto 1446 73.00 46.20

step
only Horde
note Use the Ship Schedule in your bags to start Ship Schedules.
drop 9250
accept 2876

step
only Horde
note Deliver the Ship Schedule to Security Chief Bilgewhizzle.
turnin 2876
goto 1446 67.10 23.90

step
only Horde
note Give Firebeard's head to Security Chief Bilgewhizzle and the shipment to Stoley.
turnin 2875
turnin 2873
goto 1446 67.10 23.90

step
only Horde
note Tell Security Chief Bilgewhizzle that the pirates are fewer.
turnin 8366
goto 1446 67.06 23.89

step
only Horde
note Give the hats to Haughty Modiste.
turnin 8365
goto 1446 66.56 22.27

step
only Horde
note Take Dunemaul Dues from Security Chief Bilgewhizzle.
accept 97530
goto 1446 67.06 23.89

step
only Horde
note Take Deliver to MacKinley from Stoley.
after 2873
optional
accept 2874
goto 1446 67.10 24.00

step
only Horde
note Return Stoley's bottle to MacKinley in Booty Bay.
turnin 2874
goto 1434 27.70 77.10

step
only Horde
note Bring the elven gem to Fleet Master Seahorn in Booty Bay.
turnin 669
goto 1434 27.17 77.01

step
only Horde
note Kill ogres at the Dunemaul Compound southwest of Gadgetzan until the Brilliantly Polished Bangle drops.
collect 97530
goto 1446 40.00 54.50

step
only Horde
note Take Tooga's Quest from Tooga in the desert west of Gadgetzan.
tip He walks around, so look near the marked spot. He is slow, so take him when you have time.
accept 1560
goto 1446 29.50 60.50

step
only Horde
note Lead Tooga to his wife Torta at Steamwheedle Port.
quest 1560
goto 1446 29.50 60.50

step
only Horde
note Report Tooga's escort to Torta at Steamwheedle Port.
turnin 1560
goto 1446 66.60 25.70

step
only Horde
note Give the bangle to Security Chief Bilgewhizzle at Steamwheedle Port.
turnin 97530
goto 1446 67.06 23.89

step
only Horde
note Tanaris is done. Feralas is the next Horde map.
tip Fly to Camp Mojache if the path is known, or fly to Freewind and ride west. Zul'Farrak sits northwest of Gadgetzan.
confirm
]],
})
