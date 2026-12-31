-- Original Alliance Azshara guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1447 Azshara, 1455 Ironforge, 1457 Darnassus.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "azshara-alliance",
	title = "Azshara (Alliance)",
	minLevel = 45,
	maxLevel = 55,
	only = "Alliance",
	next = "ungoro",
	text = [[
# Original Trailstone route for Alliance entering Azshara.
guide Azshara (Alliance)
level 45 55
fits 49
only Alliance
next ungoro

step
only Alliance
note If you never placed the city owls for Sentinel Dalia Sunblade, finish Eyes of the Sentinels in Darnassus before Sisters In Duty will open.
accept 98067
goto 1457 39.60 89.50

step
only Alliance
note Place a sentinel owl at the Cenarion Enclave tunnels.
quest 98067
goto 1457 33.40 16.80

step
only Alliance
note Place a sentinel owl at the Darnassus bank.
quest 98067
goto 1457 41.00 43.50

step
only Alliance
note Place a sentinel owl at the Craftsman's Terrace inn.
quest 98067
goto 1457 66.50 15.30

step
only Alliance
note Place a sentinel owl at the city gate.
quest 98067
goto 1457 89.10 34.80

step
only Alliance
note Return Eyes of the Sentinels to Sentinel Dalia Sunblade.
turnin 98067
goto 1457 39.60 89.50

step
only Alliance
note Take Sisters In Duty from Sentinel Dalia Sunblade.
after 98067
accept 98096
goto 1457 39.60 89.50

step
only Alliance
note Fly to Talrendis Point. The flight master stands in the southwest camp.
tip Bind at Berdun Cliffbrew. Brinna Valanaar repairs in camp.
fly 1447 11.90 77.50
goto 1447 11.90 77.50

step
only Alliance
note Commander Truesong at Talrendis Point takes Sisters In Duty and opens the Spitelash work.
turnin 98096
goto 1447 11.80 78.20

step
only Alliance
note Take The Spitelash Threat from Commander Truesong.
accept 88807
goto 1447 11.80 78.20

step
only Alliance
note Berdun Cliffbrew wants mosshoof hides for the travel lodge tent.
accept 89001
goto 1447 12.60 77.40

step
only Alliance
note Loh'atu near Talrendis wants the Highborne spirits and the Haldarr satyrs cut down.
accept 5535
accept 5536
goto 1447 11.40 78.20

step
only Alliance
note Mosshoof stags and runners roam north of Talrendis Point and along the Ashenvale border.
collect 89001
goto 1447 18.40 70.20

step
only Alliance
note Return the hides to Berdun and take Gettin' Buzzed. Winter Frontier Fishery is the fishing follow-up if you can fish.
turnin 89001
goto 1447 12.60 77.40

step
only Alliance
note Take Gettin' Buzzed from Berdun.
accept 89013
goto 1447 12.60 77.40

step
only Alliance
note Take Winter Frontier Fishery from Berdun if you can fish.
optional
accept 89228
goto 1447 12.60 77.40

step
only Alliance
note Knock down wasp nests with Berdun's pellet gun north of the Haldarr camp and west of Valormok. Loot the honey.
collect 89013
goto 1447 19.40 54.40

step
only Alliance
note Return the honey to Berdun.
turnin 89013
goto 1447 12.60 77.40

step
only Alliance
note Fish ten Raw Winter Squid from the Azshara coast. Skip this pair if you are not fishing.
collect 89228
goto 1447 20.40 88.60

step
only Alliance
note Return the squid to Berdun.
turnin 89228
goto 1447 12.60 77.40

step
only Alliance
note Highborne apparitions and lichlings haunt Shadowsong Shrine.
kill 5535
goto 1447 17.30 70.70

step
only Alliance
note Haldarr satyr, tricksters, and felsworn hold the camp northeast of Loh'atu.
kill 5536
goto 1447 21.70 61.90

step
only Alliance
note Sentinel Keldara Sunblade is feigning injury in the Haldarr Encampment.
accept 88857
goto 1447 19.20 62.40

step
only Alliance
note Stay with Keldara until she is clear of the Haldarr Encampment.
quest 88857
goto 1447 19.20 62.40

step
only Alliance
note Report Keldara's rescue to Commander Truesong.
turnin 88857
goto 1447 11.80 78.20

step
only Alliance
note Return both hunts to Loh'atu.
turnin 5535
turnin 5536
goto 1447 11.40 78.20

step
only Alliance
note Spitelash Warriors and Screamers hold the outskirts of the Ruins of Eldarath.
kill 88807
goto 1447 25.00 55.90 Spitelash Screamer, Spitelash Warrior
also 1447 31.09 52.89 Spitelash Screamer, Spitelash Warrior
also 1447 31.11 60.98 Spitelash Screamer, Spitelash Warrior

step
only Alliance
note Return the first Spitelash hunt to Truesong.
turnin 88807
goto 1447 11.80 78.20

step
only Alliance
note Take Making Contact from Commander Truesong.
opens 47
after 88807
accept 88821
goto 1447 11.80 78.20

step
only Alliance
note Kim'jael on the northern ridge wants his stolen tools recovered from the Thalassian camp.
opens 47
accept 3601
goto 1447 53.50 21.80

step
only Alliance
note The compass, scope, stuffed chicken, and Wizzlegoober sit in the Thalassian Base Camp.
collect 3601
goto 1447 58.20 27.70

step
only Alliance
note Return Kim'jael's tools to him on the northern ridge and take Some Rune.
turnin 3601
goto 1447 53.50 21.80

step
only Alliance
note Take Kim'jael's "Missing" Equipment from Kim'jael if that collection is not already done.
opens 47
after 3601
accept 5534
goto 1447 53.50 21.80

step
only Alliance
note Some Rune drops from the naga in the Ruins of Eldarath.
collect 5534
goto 1447 36.90 53.20

step
only Alliance
note Return Some Rune to Kim'jael on the northern ridge.
turnin 5534
goto 1447 53.50 21.80

step
only Alliance
note Ekkal near the Ruins of Eldarath wants the Legashi satyrs thinned. Report to Rageroar waits until Timbermaw Hold is Neutral.
opens 47
accept 86746
goto 1447 42.00 38.90

step
only Alliance
note Legashi Satyrs, Rogues, and Hellcallers hold the central ruin camp northeast of Ekkal.
kill 86746
goto 1447 57.00 21.00

step
only Alliance
note Return the Legashi hunt to Ekkal.
turnin 86746
goto 1447 42.00 38.90

step
only Alliance
note If Furze offers Encroaching Corruption, speak with Elder Bramblesnap. Skip if Timbermaw Hold is still Unfriendly.
opens 47
accept 86799
goto 1447 45.30 22.30

step
only Alliance
note Carry Furze's plea to Elder Bramblesnap at Ursolan.
turnin 86799
goto 1447 41.80 19.60

step
only Alliance
note Take An Unlikely Source if Bramblesnap offers the Legashi firewater search.
after 86799
optional
opens 47
accept 86804
goto 1447 41.80 19.60

step
only Alliance
note Search the Legashi Encampment and inspect the Legashi Cauldron.
turnin 86804
goto 1447 57.70 21.00

step
only Alliance
note Take Toil and Trouble from the Legashi Cauldron if it offers the recipe hunt.
after 86804
optional
opens 47
accept 86925
goto 1447 57.70 21.00

step
only Alliance
note Legashi satyrs drop the Firewater Recipe. Return it to the cauldron.
collect 86925
goto 1447 57.00 21.00

step
only Alliance
note Return the recipe to the Legashi Cauldron.
turnin 86925
goto 1447 57.70 21.00

step
only Alliance
note Take Felfire Burn, Cauldron Bubble if the cauldron offers it.
after 86925
optional
opens 47
accept 86926
goto 1447 57.70 21.00

step
only Alliance
note Satyrweed grows on the brambles around the Legashi camp.
collect 86926
goto 1447 58.90 23.20 Satyrweed

step
only Alliance
note The Fel Mote sits on a stone altar southeast of the cauldron.
collect 86926
goto 1447 61.50 25.10 Fel Mote

step
only Alliance
note Return the satyrweed and Fel Mote to the Legashi Cauldron.
turnin 86926
goto 1447 57.70 21.00

step
only Alliance
note Take Running Firewater if the cauldron offers the delivery.
after 86926
optional
opens 47
accept 86927
goto 1447 57.70 21.00

step
only Alliance
note Carry the Legashi Firewater to Elder Bramblesnap.
turnin 86927
goto 1447 41.80 19.60

step
only Alliance
note Take Transmuted Tincture if Bramblesnap offers the field test.
after 86927
optional
opens 47
accept 86812
goto 1447 41.80 19.60

step
only Alliance
note Weaken three Mosshoof Coursers or Thunderhead Skystormers, then use the Satyrweed Tincture on them.
quest 86812
goto 1447 59.46 18.49

step
only Alliance
note Return the tincture test to Elder Bramblesnap.
turnin 86812
goto 1447 41.80 19.60

step
only Alliance
note Take Potential Panacea if Bramblesnap offers the cure.
after 86812
optional
opens 47
accept 86813
goto 1447 41.80 19.60

step
only Alliance
note Give Furze a dose of Bramblesnap's Panacea.
quest 86813
goto 1447 45.30 22.30

step
only Alliance
note Return to Elder Bramblesnap after Furze drinks the panacea.
turnin 86813
goto 1447 41.80 19.60

step
only Alliance
note Find Saria Fairmoon on the Shattered Strand.
turnin 88821
goto 1447 50.60 42.70

step
only Alliance
note Take The Staff of Eldara from Saria Fairmoon.
opens 47
after 88821
accept 88917
goto 1447 50.60 42.70

step
only Alliance
note Lady Sesspira patrols the Ruins of Eldarath. Loot her key.
collect 88917
carry 238345
goto 1447 37.10 51.00

step
only Alliance
note Open Sesspira's Hoard in the side building north of the round temple. Loot the staff out of combat.
collect 88917
goto 1447 40.90 50.40

step
only Alliance
note Return the staff to Saria and take Highborne Tablets.
turnin 88917
goto 1447 50.60 42.70

step
only Alliance
note Take Highborne Tablets from Saria Fairmoon.
opens 47
after 88917
accept 88884
goto 1447 50.60 42.70

step
only Alliance
note Tablet of Creation sits in a shrine on Southridge Beach.
collect 88884
goto 1447 49.20 49.70 Tablet of Creation

step
only Alliance
note Tablet of Manipulation sits farther south along the same beach.
collect 88884
goto 1447 48.90 55.20 Tablet of Manipulation

step
only Alliance
note Tablet of Power sits at the southern end of Southridge Beach.
collect 88884
goto 1447 50.00 63.80 Tablet of Power

step
only Alliance
note Return the tablets to Saria and take Murloc Thieves.
turnin 88884
goto 1447 50.60 42.70

step
only Alliance
note Take Murloc Thieves from Saria Fairmoon.
opens 47
after 88884
accept 89037
goto 1447 50.60 42.70

step
only Alliance
note Razorgill holds the Memory Crystal near the Tower of Eldara. Climb the cliffs west of Saria's camp.
collect 89037
goto 1447 87.40 31.50

step
only Alliance
note Return the Memory Crystal to Saria.
turnin 89037
goto 1447 50.60 42.70

step
only Alliance
note Take Preserving Eldarath from Commander Truesong.
after 88807
accept 88809
goto 1447 11.80 78.20

step
only Alliance
note Spitelash Serpent Guards, Sirens, and Myrmidons in Eldarath drop the relics.
collect 88809
goto 1447 34.80 54.00 Eldarath Relic

step
only Alliance
note Lord Sarthiss waits in the Temple of Zin-Malor. Loot his head.
collect 88809
goto 1447 38.00 56.30 Lord Sarthiss' Head

step
only Alliance
note Return the relics and Sarthiss's head to Truesong.
turnin 88809
goto 1447 11.80 78.20

step
only Alliance
note Historian Karnik in Ironforge's library starts Passing the Burden.
accept 3448
goto 1455 77.50 11.80

step
only Alliance
note Carry Karnik's referral to Tymor in the Mystic Ward and take Arcane Runes.
turnin 3448
goto 1455 31.20 4.60

step
only Alliance
note Take Arcane Runes from Tymor.
after 3448
accept 3449
goto 1455 31.20 4.60

step
only Alliance
note Use the drawing kit on the runes of Beth'Amara, Jin'yael, Markri, and Sael'hai.
quest 3449
goto 1447 36.91 53.17 Beth'Amara
also 1447 39.56 50.25 Jin'yael
also 1447 39.36 55.48 Markri
also 1447 42.38 64.15 Sael'hai
each

step
only Alliance
note Signal Pilot Xiggs Fuselighter on the southern peninsula and deliver the rubbings.
turnin 3449
goto 1447 77.80 91.40

step
only Alliance
note Take Return to Tymor from Pilot Xiggs Fuselighter.
after 3449
accept 3461
goto 1447 77.80 91.40

step
only Alliance
note Return the drawing kit to Tymor in Ironforge.
turnin 3461
goto 1455 31.20 4.60

step
only Alliance
note Take Reclaiming Ravencrest from Commander Truesong.
opens 47
after 88807
accept 88812
goto 1447 11.80 78.20

step
only Alliance
note Take A Monumental Task from Saria Fairmoon.
opens 47
after 89037
accept 89038
goto 1447 50.60 42.70

step
only Alliance
note Spitelash Battlemasters and Enchantresses hold the Ravencrest cliffs.
kill 88812
goto 1447 71.00 86.00

step
only Alliance
note Use the Nullifying Ward on the three Naga Power Stones around the Ravencrest Monument.
quest 88812
goto 1447 70.60 81.40

step
only Alliance
note Nullify the second power stone farther south along the cliffs.
quest 88812
goto 1447 66.00 91.00

step
only Alliance
note Nullify the third power stone near the monument tip.
quest 88812
goto 1447 71.00 86.00

step
only Alliance
note Recover the Mark of the Queen from the Ravencrest Monument ruins.
collect 89038
goto 1447 71.20 89.50

step
only Alliance
note Return Reclaiming Ravencrest to Truesong and take The Head of the Serpent.
turnin 88812
goto 1447 11.80 78.20

step
only Alliance
note Take The Head of the Serpent from Commander Truesong.
opens 47
after 88809 88812
accept 88813
goto 1447 11.80 78.20

step
only Alliance
note Warlord Krellian holds the Temple of Zin-Malor. Loot his head.
collect 88813
goto 1447 41.10 53.00

step
only Alliance
note Return Krellian's head to Commander Truesong.
turnin 88813
goto 1447 11.80 78.20

step
only Alliance
note Return the Mark of the Queen to Saria and take Your Final Reward.
turnin 89038
goto 1447 50.60 42.70

step
only Alliance
note Take Your Final Reward from Saria Fairmoon.
opens 47
after 89038
accept 89053
goto 1447 50.60 42.70

step
only Alliance
note Hear Saria out. She reveals herself as a naga. Defeat her.
quest 89053
goto 1447 50.00 42.30

step
only Alliance
note Loot Saria's Knapsack and take Ill Tidings.
turnin 89053
goto 1447 49.40 41.80

step
only Alliance
note Take Ill Tidings from Saria's Knapsack.
opens 47
after 89053
accept 89470
goto 1447 49.40 41.80

step
only Alliance
note Carry Saria's Knapsack to Commander Truesong.
turnin 89470
goto 1447 11.80 78.20

step
only Alliance
note Captain Vanessa Beltis on the south coast needs her crew defended from the naga.
opens 48
accept 3382
goto 1447 53.10 87.80

step
only Alliance
note Keep Beltis alive through the naga attack.
quest 3382
goto 1447 53.10 87.80

step
only Alliance
note Report the defense to Captain Vanessa Beltis.
turnin 3382
goto 1447 53.10 87.80

step
only Alliance
note Cliff giants around Lake Mennar can drop a Humongous Crystal. Right-click it to start Pay Dirt! Skip if the crystal did not drop.
group
opens 50
accept 90813
goto 1447 59.30 83.40

step
only Alliance
note Carry the Humongous Crystal to Berdun Cliffbrew at Talrendis Point.
turnin 90813
goto 1447 12.60 77.40

step
only Alliance
note Azshara is done. Un'Goro Crater is the next map.
tip Fly to Gadgetzan and take the west road through Tanaris into the crater.
confirm
]],
})
