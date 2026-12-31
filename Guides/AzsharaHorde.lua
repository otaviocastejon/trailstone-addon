-- Original Horde Azshara guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1447 Azshara, 1454 Orgrimmar, 1456 Thunder Bluff, 1458 Undercity.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "azshara-horde",
	title = "Azshara (Horde)",
	minLevel = 45,
	maxLevel = 55,
	only = "Horde",
	next = "ungoro",
	text = [[
# Original Trailstone route for Horde entering Azshara.
guide Azshara (Horde)
level 45 55
fits 49
only Horde
next ungoro

step
only Horde
note Fly to Valormok. The flight master stands in the Horde camp.
tip Gruul Darkblade repairs in camp and Kurll sells food. There is no inn here.
fly 1447 22.00 49.70
goto 1447 22.50 51.50

step
only Horde
note Kurll wants mosshoof hides for the damaged tent.
accept 91488
goto 1447 21.80 52.10

step
only Horde
note Loh'atu near the Ashenvale border wants the spirits and satyrs hunted.
accept 5535
accept 5536
goto 1447 11.40 78.20

step
only Horde
note Highborne apparitions and lichlings haunt Shadowsong Shrine.
kill 5535
goto 1447 17.30 70.70

step
only Horde
note Haldarr satyr, tricksters, and felsworn hold the camp northeast of Loh'atu.
kill 5536
goto 1447 21.70 61.90

step
only Horde
note Return both hunts to Loh'atu.
turnin 5535
turnin 5536
goto 1447 11.40 78.20

step
only Horde
note Mosshoof stags and runners roam west and south of Valormok.
collect 91488
goto 1447 33.80 79.00
also 1447 38.20 68.95

step
only Horde
note Return the hides to Kurll and take Gettin' Buzzed. Winter Frontier Fishery is the fishing follow-up if you can fish.
turnin 91488
goto 1447 21.80 52.10

step
only Horde
note Take Gettin' Buzzed from Kurll.
accept 91608
goto 1447 21.80 52.10

step
only Horde
note Take Winter Frontier Fishery from Kurll if you can fish.
optional
accept 91610
goto 1447 21.80 52.10

step
only Horde
note Knock down wasp nests with Kurll's pellet gun west of Valormok. Loot the honey.
collect 91608
goto 1447 19.40 54.40

step
only Horde
note Return the honey to Kurll.
turnin 91608
goto 1447 21.80 52.10

step
only Horde
note Fish ten Raw Winter Squid from the Azshara coast. Skip this pair if you are not fishing.
collect 91610
goto 1447 20.40 48.20

step
only Horde
note Return the squid to Kurll.
turnin 91610
goto 1447 21.80 52.10

step
only Horde
note Izvi Gildfizz in Valormok wants Highborne Treasure Fragments from Southridge Beach.
optional
accept 91568
goto 1447 22.50 51.90

step
only Horde
note Dig Loose Sand and kill Makrinni Burrowers on Southridge Beach until you have ten fragments.
collect 91568
goto 1447 46.80 53.90

step
only Horde
note Return the treasure fragments to Izvi.
turnin 91568
goto 1447 22.50 51.90

step
only Horde
note Kim'jael wants his tools, then Some Rune from the Eldarath naga.
opens 47
accept 3601
goto 1447 53.50 21.80

step
only Horde
note Recover Kim'jael's compass, scope, stuffed chicken, and Wizzlegoober from the Thalassian camp.
collect 3601
goto 1447 58.20 27.70

step
only Horde
note Return Kim'jael's tools to him on the northern ridge and take Some Rune.
turnin 3601
goto 1447 53.50 21.80

step
only Horde
note Take Kim'jael's "Missing" Equipment from Kim'jael if that collection is not already done.
opens 47
after 3601
accept 5534
goto 1447 53.50 21.80

step
only Horde
note Some Rune drops from the naga in the Ruins of Eldarath.
collect 5534
goto 1447 36.90 53.20

step
only Horde
note Return Some Rune to Kim'jael on the northern ridge.
turnin 5534
goto 1447 53.50 21.80

step
only Horde
note Ekkal near the Ruins of Eldarath wants the Legashi satyrs thinned. Report to Rageroar waits until Timbermaw Hold is Neutral.
opens 47
accept 86746
goto 1447 42.00 38.90

step
only Horde
note Legashi Satyrs, Rogues, and Hellcallers hold the central ruin camp northeast of Ekkal.
kill 86746
goto 1447 57.00 21.00

step
only Horde
note Return the Legashi hunt to Ekkal.
turnin 86746
goto 1447 42.00 38.90

step
only Horde
note If Furze offers Encroaching Corruption, speak with Elder Bramblesnap. Skip if Timbermaw Hold is still Unfriendly.
opens 47
accept 86799
goto 1447 45.30 22.30

step
only Horde
note Carry Furze's plea to Elder Bramblesnap at Ursolan.
turnin 86799
goto 1447 41.80 19.60

step
only Horde
note Take An Unlikely Source if Bramblesnap offers the Legashi firewater search.
after 86799
optional
opens 47
accept 86804
goto 1447 41.80 19.60

step
only Horde
note Search the Legashi Encampment and inspect the Legashi Cauldron.
turnin 86804
goto 1447 57.70 21.00

step
only Horde
note Take Toil and Trouble from the Legashi Cauldron if it offers the recipe hunt.
after 86804
optional
opens 47
accept 86925
goto 1447 57.70 21.00

step
only Horde
note Legashi satyrs drop the Firewater Recipe.
collect 86925
goto 1447 57.00 21.00

step
only Horde
note Return the recipe to the Legashi Cauldron.
turnin 86925
goto 1447 57.70 21.00

step
only Horde
note Take Felfire Burn, Cauldron Bubble if the cauldron offers it.
after 86925
optional
opens 47
accept 86926
goto 1447 57.70 21.00

step
only Horde
note Satyrweed grows on the brambles around the Legashi camp.
collect 86926
goto 1447 58.90 23.20 Satyrweed

step
only Horde
note The Fel Mote sits on a stone altar southeast of the cauldron.
collect 86926
goto 1447 61.50 25.10 Fel Mote

step
only Horde
note Return the satyrweed and Fel Mote to the Legashi Cauldron.
turnin 86926
goto 1447 57.70 21.00

step
only Horde
note Take Running Firewater if the cauldron offers the delivery.
after 86926
optional
opens 47
accept 86927
goto 1447 57.70 21.00

step
only Horde
note Carry the Legashi Firewater to Elder Bramblesnap.
turnin 86927
goto 1447 41.80 19.60

step
only Horde
note Take Transmuted Tincture if Bramblesnap offers the field test.
after 86927
optional
opens 47
accept 86812
goto 1447 41.80 19.60

step
only Horde
note Weaken three Mosshoof Coursers or Thunderhead Skystormers, then use the Satyrweed Tincture on them.
quest 86812
goto 1447 59.46 18.49

step
only Horde
note Return the tincture test to Elder Bramblesnap.
turnin 86812
goto 1447 41.80 19.60

step
only Horde
note Take Potential Panacea if Bramblesnap offers the cure.
after 86812
optional
opens 47
accept 86813
goto 1447 41.80 19.60

step
only Horde
note Give Furze a dose of Bramblesnap's Panacea.
quest 86813
goto 1447 45.30 22.30

step
only Horde
note Return to Elder Bramblesnap after Furze drinks the panacea.
turnin 86813
goto 1447 41.80 19.60

step
only Horde
note Jediga in Valormok wants the four Eldarath tablets.
accept 3517
goto 1447 22.50 51.50

step
only Horde
note The tablets of Beth'Amara, Jin'yael, Markri, and Sael'hai sit in the Ruins of Eldarath.
collect 3517
goto 1447 36.00 57.60

step
only Horde
note Return the four tablets to Jediga.
turnin 3517
goto 1447 22.50 51.50

step
only Horde
note Take the four deliveries from Jediga before you leave Valormok.
after 3517
accept 3518
accept 3541
accept 3542
accept 3561
goto 1447 22.50 51.50

step
only Horde
note Deliver the Tablet of Beth'Amara to Magatha Grimtotem on Elder Rise.
turnin 3518
goto 1456 69.80 30.90

step
only Horde
note Take Magatha's Payment to Jediga from Magatha Grimtotem.
after 3518
accept 3562
goto 1456 69.80 30.90

step
only Horde
note Deliver the Tablet of Jin'yael to Jes'rimon in Orgrimmar.
turnin 3541
goto 1454 55.50 34.10

step
only Horde
note If Belgrom Rockmaul in Orgrimmar offers Betrayed, take his sealed letter.
accept 3504
goto 1454 75.00 34.20

step
only Horde
note Take Jes'rimon's Payment to Jediga from Jes'rimon.
after 3541
accept 3563
goto 1454 55.50 34.10

step
only Horde
note Deliver the Tablet of Markri to Andron Gant in Undercity.
turnin 3542
goto 1458 54.80 76.30

step
only Horde
note Take Andron's Payment to Jediga from Andron Gant.
after 3542
accept 3564
goto 1458 54.80 76.30

step
only Horde
note Return Magatha's note to Jediga.
turnin 3562
goto 1447 22.50 51.50

step
only Horde
note Return Jes'rimon's note to Jediga.
turnin 3563
goto 1447 22.50 51.50

step
only Horde
note Return Andron's note to Jediga.
turnin 3564
goto 1447 22.50 51.50

step
only Horde
note Deliver the tablet to Archmage Xylem and take his note back to Jediga.
turnin 3561
goto 1447 29.20 40.20

step
only Horde
note Take Xylem's Payment to Jediga from Archmage Xylem.
after 3561
accept 3565
goto 1447 29.20 40.20

step
only Horde
note Return Xylem's note to Jediga.
turnin 3565
goto 1447 22.50 51.50

step
only Horde
note Ag'tor Bloodfist takes Belgrom's letter.
turnin 3504
goto 1447 22.30 51.50

step
only Horde
note Take Betrayed from Ag'tor Bloodfist.
optional
accept 3505
goto 1447 22.30 51.50

step
only Horde
note If Betrayed is open, kill the Blood Elf Reclaimers in Rimtori's camp.
kill 3505
goto 1447 59.50 31.30 Blood Elf Reclaimer

step
only Horde
note Kill the Blood Elf Surveyors in the same camp.
kill 3505
goto 1447 56.50 26.80 Blood Elf Surveyor

step
only Horde
note Read the Sin'dorei Tome of Summoning in Rimtori's camp.
turnin 3505
goto 1447 59.50 31.30

step
only Horde
note Take the Sin'dorei Tome of Summoning from Rimtori's camp.
after 3505
accept 91497
goto 1447 59.50 31.30

step
only Horde
note Magister Hawkhelm in the Thalassian Base Camp holds the Seal of the Warrior.
collect 91497
goto 1447 56.50 26.80 Seal of the Warrior

step
only Horde
note Lieutenant Suncrest in the Thalassian Vanguard Camp holds the Seal of the Warden. Bring a group if the camp is crowded.
collect 91497
goto 1447 66.70 28.60 Seal of the Warden

step
only Horde
note Ranger Lydrea patrols the same camp and holds the Seal of the Ranger.
collect 91497
goto 1447 69.80 29.70 Seal of the Ranger

step
only Horde
note Return the three seals to the Sin'dorei Tome and take An Explosive Gambit.
turnin 91497
goto 1447 59.50 31.30

step
only Horde
note Take An Explosive Gambit from the Sin'dorei Tome.
after 91497
accept 91500
goto 1447 59.50 31.30

step
only Horde
note Stand in the center of the summoning circle unmounted and unstealthed, then use the seals.
quest 91500
goto 1447 59.50 31.30

step
only Horde
note Defeat Magus Rimtori and loot her head.
collect 91500
goto 1447 59.50 31.40

step
only Horde
note Return Rimtori's head to Ag'tor Bloodfist and take Revenge Exacted.
turnin 91500
goto 1447 22.30 51.50

step
only Horde
note Take Revenge Exacted from Ag'tor Bloodfist.
after 91500
accept 91531
goto 1447 22.30 51.50

step
only Horde
note Carry Rimtori's head to Belgrom Rockmaul in Orgrimmar.
turnin 91531
goto 1454 75.00 34.20

step
only Horde
note Izvi also wants a Mana-Siphoning Wand from the Blood Elf Arcanists.
optional
accept 91569
goto 1447 22.50 51.90

step
only Horde
note Blood Elf Arcanists east of the Thalassian Base Camp drop the wand.
collect 91569
goto 1447 67.20 28.20

step
only Horde
note Return the wand to Izvi.
turnin 91569
goto 1447 22.50 51.90

step
only Horde
note Take Ley of the Land if Izvi offers the Lake Mennar rift.
group
after 91569
optional
accept 91685
goto 1447 22.50 51.90

step
only Horde
note Use the Mana-Siphoning Wand on the Leyline Rift in Lake Mennar. Bring a group; a dragon answers the siphon.
group
quest 91685
goto 1447 43.16 80.09

step
only Horde
note Return the Tear of Mennar to Izvi.
turnin 91685
goto 1447 22.50 51.90

step
only Horde
note Captain Beltis on the south coast needs her crew defended from the naga.
opens 48
accept 3382
goto 1447 53.10 87.80

step
only Horde
note Keep Beltis alive through the naga attack.
quest 3382
goto 1447 53.10 87.80

step
only Horde
note Report the defense to Captain Beltis.
turnin 3382
goto 1447 53.10 87.80

step
only Horde
note Cliff giants around Lake Mennar can drop a Humongous Crystal. Right-click it to start Pay Dirt! Skip if the crystal did not drop.
group
opens 50
accept 91607
goto 1447 44.80 75.30

step
only Horde
note Carry the Humongous Crystal to Izvi Gildfizz at Valormok.
turnin 91607
goto 1447 22.40 51.80

step
only Horde
note Azshara is done. Un'Goro Crater is the next map.
tip Fly to Gadgetzan and take the west road through Tanaris into the crater.
confirm
]],
})
