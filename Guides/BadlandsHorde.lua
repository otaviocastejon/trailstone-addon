-- Original Horde Badlands guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1418 Badlands, 1417 Arathi, 1458 Undercity, 1428 Burning Steppes.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "badlands-horde",
	title = "Badlands (Horde)",
	minLevel = 35,
	maxLevel = 42,
	only = "Horde",
	next = "dustwallow-horde",
	text = [[
# Original Trailstone route for Horde entering the Badlands.
guide Badlands (Horde)
level 35 42
fits 37
only Horde
next dustwallow-horde

step
only Horde
note Fly to Kargath from Hammerfall if the path is known. Otherwise ride south through the Wetlands and Loch Modan.
fly 1418 4.10 44.90
goto 1417 73.80 32.50

step
only Horde
note Take the Kargath flight path from Gorrik.
tip Bind at Innkeeper Shul'kar. Sranda repairs by the inn.
path
goto 1418 4.10 44.90

step
only Horde
note Take Coyote Thieves and Report to Helgrum from Neeka Bloodscar.
accept 1419
accept 1420
goto 1418 6.50 47.20

step
only Horde
note Take Badlands Reagent Run from Jarkal Mossmeld.
opens 36
accept 2258
goto 1418 2.40 46.00

step
only Horde
note Take Study of the Elements: Rock and Coolant Heads Prevail from Lotwil Veriatus, east of Kargath.
tip An alchemist can make the Frost Oil. The auction house may have it.
accept 710
accept 713
keep 3829 1 quiet
goto 1418 25.90 44.90

step
only Horde
note Kill Crag Coyotes on the flats east of Kargath and loot their jawbones.
collect 1419
goto 1418 16.00 55.00
also 1418 21.41 56.33

step
only Horde
note Kill buzzards at Apocryphan's Rest, crag coyotes, and rock elementals for Jarkal's reagents.
collect 2258
goto 1418 16.00 61.00 Buzzard Gizzard, Crag Coyote Fang
also 1418 21.20 45.88 Rock Elemental Shard

step
only Horde
note Kill Lesser Rock Elementals west of Lotwil and loot small stone shards.
collect 710
goto 1418 21.00 48.00
also 1418 14.74 41.80

step
only Horde
note Return the jawbones to Neeka Bloodscar.
turnin 1419
goto 1418 6.49 47.20

step
only Horde
note Bring the reagents to Jarkal Mossmeld.
turnin 2258
goto 1418 2.42 46.06

step
only Horde
note Return the shards to Lotwil Veriatus.
turnin 710
goto 1418 25.90 44.90

step
only Horde
note Take the next part of Study of the Elements: Rock from Lotwil Veriatus.
after 710
accept 711
goto 1418 25.90 44.90

step
only Horde
note Kill Rock Elementals along the southern mountains and loot large stone slabs.
collect 711
goto 1418 36.00 76.00

step
only Horde
note Return the slabs to Lotwil Veriatus.
turnin 711
goto 1418 25.90 44.90

step
only Horde
note Take the next part of Study of the Elements: Rock from Lotwil Veriatus.
after 711
accept 712
goto 1418 25.90 44.90

step
only Horde
note Kill Greater Rock Elementals and loot the binding bracers.
collect 712
goto 1418 15.02 88.01

step
only Horde
note Return the bracers and the Frost Oil to Lotwil Veriatus.
turnin 712
turnin 713
goto 1418 25.90 44.90

step
only Horde
note Take Gyro... What? from Lotwil.
tip An engineer can make the Gyrochronatom. The auction house may have it.
after 713
accept 714
keep 4389 1 quiet
goto 1418 25.90 44.90

step
only Horde
note Return the Gyrochronatom to Lotwil Veriatus.
turnin 714
goto 1418 25.90 44.90

step
only Horde
note Take This Is Going to Be Hard from Lotwil Veriatus.
after 712 714
accept 734
goto 1418 25.90 44.20

step
only Horde
note Speak with Lucien Tosselwrench about the cog.
turnin 734
goto 1418 25.90 44.90

step
only Horde
note Take the next part of This Is Going to Be Hard from Lucien Tosselwrench.
after 734
accept 777
goto 1418 25.90 44.90

step
only Horde
note Return Lotwil's shackles.
turnin 777
goto 1418 25.90 44.90

step
only Horde
note Take the next part of This Is Going to Be Hard from Lotwil Veriatus.
tip Stay for his summon, kill the Fam'retor Guardian, and loot the shackles.
after 777
accept 778
goto 1418 25.90 44.90

step
only Horde
note Kill the Fam'retor Guardian that Lotwil summons and loot the shackles.
collect 778
goto 1418 25.90 44.90

step
only Horde
note Return Lotwil's shackles.
turnin 778
goto 1418 25.90 44.90

step
only Horde
note Take Barbecued Buzzard Wings from Rigglefuzz at the central goblin camp.
accept 703
keep 3404 4
goto 1418 42.40 52.70

step
only Horde
note Take the old helm east of the middle camp for Warug's Conqueror's Crown.
collect 92743
goto 1418 57.10 40.10

step
only Horde
note Kill buzzards across the flats and loot their wings.
collect 703
goto 1418 16.00 60.00

step
only Horde
note Return the wings to Rigglefuzz.
turnin 703
goto 1418 42.40 52.70

step
only Horde
note Take Broken Alliances from Gorn.
opens 40
accept 782
goto 1418 2.90 47.40

step
only Horde
note Kill Boss Tho'grun and loot the Sign of the Earth.
tip He walks the southwest of the Badlands with his ogres.
collect 782
goto 1418 12.60 75.50

step
only Horde
note Bring the Sign of the Earth to Gorn.
turnin 782
goto 1418 2.90 47.40

step
only Horde
note Take Broken Alliances from Gorn.
group
opens 40
after 782
accept 793
goto 1418 2.90 47.40

step
only Horde
note Use the Sign of the Earth at the three runestones in Lethlor Ravine, then kill Blacklash and Hematus and loot their bindings.
collect 793
goto 1418 80.00 50.00

step
only Horde
note Return the bindings to Gorn.
turnin 793
goto 1418 2.90 47.40

step
only Horde
note Take Myzrael's Allies from the Keystone in Arathi.
after 652
accept 688
goto 1417 36.08 58.09

step
only Horde
note Report the Keystone's story to Zaruk in Hammerfall.
turnin 688
goto 1417 74.54 35.64

step
only Horde
note Take Theldurin the Lost from Zaruk.
after 688
accept 687
goto 1417 74.54 35.64

step
only Horde
note Find Theldurin in the southern Badlands.
turnin 687
goto 1418 51.22 76.78

step
only Horde
note Take The Lost Fragments from Theldurin the Lost.
after 687
accept 692
goto 1418 51.40 76.90

step
only Horde
note Kill enraged elementals and loot the torn, crumpled, and singed fragments.
collect 692
goto 1418 53.80 81.79

step
only Horde
note Return the fragments to Theldurin the Lost.
turnin 692
goto 1418 51.40 76.90

step
only Horde
note Take Summoning the Princess from Theldurin.
group
after 692
accept 656
goto 1418 51.40 76.90

step
only Horde
note Use the scroll at the Shards of Myzrael in Arathi, defeat the princess, and bind her shackles to the shards.
quest 656
goto 1417 62.50 33.80

step
only Horde
note Speak to the Shards of Myzrael once the princess is bound.
turnin 656
goto 1417 62.50 33.80

step
only Horde
note Take To the Undercity for Yagyin's Digest from Theldurin the Lost.
optional
after 709
accept 728
goto 1418 51.40 76.90

step
only Horde
note Show the sigil to Keeper Bel'dugur in Undercity.
turnin 728
goto 1458 53.70 54.50

step
only Horde
note Take The Star, the Hand and the Heart from Keeper Bel'dugur.
after 728
accept 736
goto 1458 53.70 54.50

step
only Horde
note Kill Grel'borg the Miser in Alterac and loot the Star of Xil'yeh. He is an elite.
group
collect 736
goto 1416 35.58 54.42 Star of Xil'yeh

step
only Horde
note Kill Mogh the Undying in Stranglethorn and loot the Legacy Heart. He is an elite.
group
collect 736
goto 1434 47.74 44.25 Legacy Heart

step
only Horde
note Kill Dagun the Ravenous in Dustwallow Marsh and loot the Hand of Dagun. He is an elite.
group
collect 736
goto 1445 59.71 10.06 Hand of Dagun

step
only Horde
note Return the relics to Bel'dugur.
turnin 736
goto 1458 53.70 54.50

step
only Horde
note Take Forbidden Knowledge from Keeper Bel'dugur.
after 736
accept 737
goto 1458 53.70 54.50

step
only Horde
note Carry Yagyin's Digest back to Theldurin in the southern Badlands.
turnin 737
goto 1418 51.40 76.80

step
only Horde
note Take Pearl Diving from Rigglefuzz.
accept 705
goto 1418 42.20 53.00

step
only Horde
note Open the clams at Stranglethorn's Vile Reef and take nine blue pearls.
collect 705
goto 1434 26.80 30.80

step
only Horde
note Return the pearls to Rigglefuzz.
turnin 705
goto 1418 42.20 53.00

step
only Horde
note The Badlands work is done. Dustwallow Marsh is the next Horde map.
tip Fly to Brackenwall if the path is known, or fly to Orgrimmar and ride through the Barrens. Train in Orgrimmar before you leave.
confirm
]],
})
