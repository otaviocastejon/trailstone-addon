-- Original Human Elwynn guide. Quest IDs, NPC roles, and coordinates are public Forever facts.
-- Maps: 1429 Elwynn Forest, 1453 Stormwind City.

local ADDON, ns = ...

ns:RegisterGuide({
	id = "elwynn-human",
	title = "Elwynn Forest (Human)",
	minLevel = 5,
	maxLevel = 12,
	only = "Human",
	next = "westfall-alliance",
	text = [[
# Original Trailstone route for a Human leaving Northshire.
guide Elwynn Forest (Human)
level 5 12
only Human
next westfall-alliance

step
only Human
note Meet Sam Sarsaparilla at the campfire north of Goldshire.
turnin 96627
goto 1429 44.90 63.36

step
only Human
note Take The Great Outdoors from Sam Sarsaparilla.
accept 95998
goto 1429 44.90 63.36

step
only Human
note Sit by the campfire until the rest bonus shows up.
quest 95998
goto 1429 44.90 63.36

step
only Human
note Tell Sam you are rested.
turnin 95998
goto 1429 44.90 63.36

step
only Human
note Take Camping 101: Cooking from Sam. It leads to a cooking teacher.
after 95998
accept 96626
goto 1429 44.90 63.36

step
only Human
note Take Falkhaan's invitation to Innkeeper Farley if you still carry it.
turnin 2158
goto 1429 43.77 65.80

step
only Human
note Learn cooking from Tomas in the inn, then speak with Tomas again.
turnin 96626
goto 1429 44.37 65.99

step
only Human
note Report to Marshal Dughan in Goldshire.
turnin 54
goto 1429 42.11 65.93

step
only Human
note Make the Lion's Pride Inn your home with Innkeeper Farley.
tip Set your hearth here. Goldshire roads loop back to this inn.
confirm
goto 1429 43.77 65.80

step
only Human
note Learn new skills from your Goldshire class trainer before leaving town.
tip Even levels are trainer levels. Train before the mines.
confirm
goto 1429 41.70 65.60

step
only Human
note If Tordrin gave you the tracking kit, follow the kobold tracks south toward Goldshire.
quest 91772
goto 1429 45.80 56.50

step
only Human
note Report the kobold trail to Marshal Dughan.
turnin 91772
goto 1429 42.11 65.93

step
only Human
note Take Book Return from Marshal Dughan.
optional
accept 91775
goto 1429 42.11 65.93

step
only Human
note Accept Kobold Candles from William Pestle in the inn.
accept 60
goto 1429 43.32 65.70

step
only Human
note Accept The Fargodeep Mine from Marshal Dughan.
accept 62
goto 1429 42.11 65.93

step
only Human
note Accept Gold Dust Exchange from Remy Two Times.
accept 47
goto 1429 42.14 67.26

step
only Human
note Take A Net Disaster from Jason Mathers at Crystal Lake.
accept 99127
goto 1429 47.46 62.18

step
only Human
note Take Bottles and Baubles from Lee Brown.
accept 99143
goto 1429 47.61 62.32

step
only Human
note Check the fishing traps in the lake.
collect 99127
goto 1429 47.80 63.90

step
only Human
note Show Jason the half-eaten fish.
turnin 99127
goto 1429 47.46 62.18

step
only Human
note Take Slimy Menace from Jason Mathers.
after 99127
accept 99128
goto 1429 47.46 62.18

step
only Human
note Pick up 6 pieces of shiny junk in the murloc camp.
collect 99143
goto 1429 54.00 66.60

step
only Human
note Kill 7 Murlocs and 4 Murloc Streamrunners along the lake.
kill 99128
goto 1429 53.70 66.76 Murloc
also 1429 51.98 66.25 Murloc Streamrunner

step
only Human
note Bring the shiny junk to Lee Brown.
turnin 99143
goto 1429 47.61 62.32

step
only Human
note Tell Jason the murlocs are beaten.
turnin 99128
goto 1429 47.46 62.18

step
only Human
note Take A Man About a Murloc from Jason Mathers.
after 99128
accept 99129
goto 1429 47.46 62.18

step
only Human
note Ask Remy "Two Times" about the murlocs.
turnin 99129
goto 1429 42.14 67.26

step
only Human
note Take An Enticing Offer from Remy.
after 99129
accept 99130
goto 1429 42.14 67.26

step
only Human
note Speak with "Auntie" Bernice Stonefield about Billy's missing necklace.
accept 85
goto 1429 34.50 84.20

step
only Human
note Speak with Billy Maclure about the necklace.
turnin 85
goto 1429 43.10 85.70

step
only Human
note Take Pie for Billy from Billy Maclure.
after 85
accept 86
keep 769 4
goto 1429 43.10 85.70

step
only Human
note Hunt boars near the farms for pie meat.
collect 86
goto 1429 34.50 84.20

step
only Human
note Return the pie meat to Bernice Stonefield.
turnin 86
goto 1429 34.50 84.20

step
only Human
note Take Back to Billy from Bernice Stonefield.
after 86
accept 84
goto 1429 34.50 84.20

step
only Human
note Give Maybell's letter to Tommy Joe Stonefield.
held
turnin 106
goto 1429 29.84 86.00

step
only Human
note Speak with Gramma Stonefield.
held
turnin 111
goto 1429 34.94 83.86

step
only Human
note Deliver the pie to Billy Maclure.
turnin 84
goto 1429 43.10 85.70

step
only Human
note Take Goldtooth from Billy Maclure.
after 84
accept 87
goto 1429 43.10 85.70

step
only Human
note Collect Kobold Candles in Fargodeep Mine south of Goldshire.
collect 60
via 1429 38.97 82.33 Fargodeep Mine
goto 1429 40.50 82.30

step
only Human
note Collect Gold Dust from the Fargodeep kobolds.
collect 47
via 1429 38.97 82.33 Fargodeep Mine
goto 1429 40.50 82.30

step
only Human
note Kill Goldtooth in Fargodeep and take Bernice's necklace.
kill 87
via 1429 38.97 82.33 Fargodeep Mine
goto 1429 40.50 82.30

step
only Human
note Scout Fargodeep Mine for Marshal Dughan.
confirm
via 1429 38.97 82.33 Fargodeep Mine
goto 1429 40.50 82.30

step
only Human
note Nimsy in Fargodeep holds the stolen library books.
collect 91775
via 1429 38.97 82.33 Fargodeep Mine
goto 1429 41.60 79.90

step
only Human
note Pick duskweed petals, and kill boars and young bears for their blood.
collect 99130
goto 1429 40.10 86.40 Duskweed Petal, Vial of Animal Blood
also 1429 31.90 84.60 Duskweed Petal, Vial of Animal Blood

step
only Human
note Return Bernice's necklace to Bernice Stonefield.
turnin 87
goto 1429 34.50 84.20

step
only Human
note Return Kobold Candles to William Pestle.
turnin 60
goto 1429 43.32 65.70

step
only Human
note Take Gramma's note to William Pestle.
held
turnin 107
goto 1429 43.32 65.70

step
only Human
note Return Gold Dust to Remy Two Times.
turnin 47
goto 1429 42.14 67.26

step
only Human
note Take A Fishy Peril from Remy Two Times.
opens 7
accept 40
goto 1429 42.14 67.26

step
only Human
note Bring the bait to Remy.
turnin 99130
goto 1429 42.14 67.26

step
only Human
note Take Baited for Success from Remy.
after 99130
accept 99131
goto 1429 42.14 67.26

step
only Human
note Report the Fargodeep scout to Marshal Dughan.
turnin 62
goto 1429 42.11 65.93

step
only Human
note Take The Jasperlode Mine from Marshal Dughan.
after 62
accept 76
goto 1429 42.11 65.93

step
only Human
note Tell Marshal Dughan about the murloc threat.
turnin 40
goto 1429 42.11 65.93

step
only Human
note Take Further Concerns from Marshal Dughan.
opens 7
after 40
accept 35
goto 1429 42.11 65.93

step
only Human
note Return recovered library books to Marshal Dughan.
turnin 91775
goto 1429 42.11 65.93

step
only Human
note Take Rare Books from Marshal Dughan.
after 91775
accept 91777
goto 1429 42.11 65.93

step
only Human
note Bring the murloc bait to Jason Mathers.
turnin 99131
goto 1429 47.46 62.18

step
only Human
note Kill murlocs along Crystal Lake for 4 kelp fronds.
held
collect 112
goto 1429 54.41 66.33

step
only Human
note Take Delicate Instruments from Hamish Bergwort in the Tower of Azora.
opens 6
accept 91723
goto 1429 65.10 69.84

step
only Human
note Take Stolen Enchanting Supplies from Blixie Fitzwink near the tower.
opens 7
accept 91725
goto 1429 63.20 72.60

step
only Human
note Scout Jasperlode Mine north of the Tower of Azora road.
confirm
goto 1429 61.50 53.30

step
only Human
note Kill 8 Kobold Geomancers in Jasperlode Mine.
kill 91723
goto 1429 61.50 52.50
also 1429 64.80 56.90

step
only Human
note Geosculptor Yip and Mother Fang in Jasperlode drop the two rare library books.
collect 91777
goto 1429 61.40 48.90

step
only Human
note Take back 5 enchanting supplies from the gnoll camps by Stone Cairn Lake.
collect 91725
goto 1429 68.00 41.50
also 1429 67.90 49.50

step
only Human
note Tell Hamish the geomancers are dead.
turnin 91723
goto 1429 65.10 69.84

step
only Human
note Take the second Delicate Instruments from Hamish.
after 91723
opens 7
accept 91724
goto 1429 65.10 69.84

step
only Human
note Return the supplies to Blixie Fitzwink.
turnin 91725
goto 1429 63.20 72.60

step
only Human
note Speak with Guard Thomas at the eastern bridge.
turnin 35
goto 1429 73.97 72.18

step
only Human
note Take Find the Lost Guards from Guard Thomas.
opens 7
after 35
accept 37
goto 1429 73.97 72.18

step
only Human
note Take Protect the Frontier from Guard Thomas.
opens 7
accept 52
goto 1429 73.97 72.18

step
only Human
note Find Malakai's remains on the shore of Stone Cairn Lake.
turnin 37
goto 1429 72.70 60.30

step
only Human
note Take Discover Rolf's Fate from the remains.
opens 7
after 37
accept 45
goto 1429 72.70 60.30

step
only Human
note Kill 8 Defias Rogue Wizards at Stone Cairn Lake.
kill 91724
goto 1429 74.20 50.90

step
only Human
note Kill Defias for 6 red bandanas.
held
collect 83
goto 1429 73.63 51.16
also 1429 29.13 60.88

step
only Human
note Search the murloc village for Rolf.
turnin 45
goto 1429 79.80 55.50

step
only Human
note Take Report to Thomas from Rolf's remains.
opens 7
after 45
accept 71
goto 1429 79.80 55.50

step
only Human
note Protect the frontier by hunting bears and wolves near Eastvale.
kill 52
goto 1429 79.50 62.00

step
only Human
note Take A Bundle of Trouble from Supervisor Raelen.
accept 5545
goto 1429 81.40 66.10

step
only Human
note Recover bundles of wood north of Eastvale.
collect 5545
goto 1429 80.20 60.00

step
only Human
note Return the wood to Supervisor Raelen.
turnin 5545
goto 1429 81.40 66.10

step
only Human
note Bring the bandanas to Sara Timberlain in Eastvale.
held
turnin 83
goto 1429 79.46 68.79

step
only Human
note Take 4 Mining Tools from Jasperlode Mine.
held
collect 91732
goto 1429 60.61 50.92

step
only Human
note Bring the mining tools to Hagar Lowe in Eastvale.
held
turnin 91732
goto 1429 82.47 63.83

step
only Human
note Take Downstream from Ormin Pelford in Eastvale.
opens 7
accept 91733
goto 1429 76.54 71.92

step
only Human
note Pick up the axe, the saw, and the toolbox along the stream south of the camp.
collect 91733
goto 1429 76.71 82.42 Waterlogged Axe
also 1429 77.29 86.77 Waterlogged Toolbox
also 1429 74.25 76.34 Waterlogged Saw
each

step
only Human
note Return the tools to Ormin Pelford.
turnin 91733
goto 1429 76.54 71.92

step
only Human
note Take Croaky's head to Merell Ross at Ridgepoint Tower.
held
turnin 91740
goto 1429 84.75 79.30

step
only Human
note Kill Princess at the Brackwell farm and take the collar.
held
collect 88
goto 1429 69.66 79.25

step
only Human
note Return Report to Thomas to Guard Thomas.
turnin 71
goto 1429 73.97 72.18

step
only Human
note Return Protect the Frontier to Guard Thomas.
turnin 52
goto 1429 73.97 72.18

step
only Human
note Take Deliver Thomas' Report from Guard Thomas.
opens 7
after 71
accept 39
goto 1429 73.97 72.18

step
only Human
note Tell Hamish the wizards are dead.
turnin 91724
goto 1429 65.10 69.84

step
only Human
note Report Jasperlode to Marshal Dughan.
turnin 76
goto 1429 42.11 65.93

step
only Human
note Deliver Thomas' report to Marshal Dughan.
turnin 39
goto 1429 42.11 65.93

step
only Human
note Ask Marshal Dughan for the Westfall assignment.
opens 9
accept 109
goto 1429 42.11 65.93

step
only Human
note Take Westbrook Garrison Needs Help! from Marshal Dughan.
opens 6
after 76
accept 239
unless 11
goto 1429 42.11 65.93

step
only Human
note Bring both library books to Brother Paxton in Northshire Abbey.
ready
turnin 91777
goto 1429 49.61 40.41

step
only Human
note Bring the kelp to William Pestle.
held
turnin 112
goto 1429 43.32 65.70

step
only Human
note Take the invisibility liquor to Maybell Maclure.
held
turnin 114
goto 1429 43.15 89.62

step
only Human
note Bring the collar to Ma Stonefield.
held
turnin 88
goto 1429 34.66 84.48

step
only Human
note Take Elmpaw's head to Helene Peltskinner.
held
turnin 91746
goto 1429 46.24 62.24

step
only Human
note Show the gold schedule to Marshal Dughan.
held
turnin 123
goto 1429 42.11 65.93

step
only Human
note Kill Morgan the Collector at the Brackwell farm and take the ring.
held
collect 147
goto 1429 71.09 80.65

step
only Human
note Kill murlocs in the southeast for 8 torn fins.
held
collect 46
goto 1429 78.48 83.99

step
only Human
note Bring the fins to Guard Thomas.
held
turnin 46
goto 1429 73.97 72.18

step
only Human
note Give the armor marker to Sara Timberlain in Eastvale.
held
turnin 59
goto 1429 79.46 68.79

step
only Human
note Bring the Collector's ring to Marshal Dughan.
held
turnin 147
goto 1429 42.11 65.93

step
only Human
note Take William's shipment to Morgan Pestle in Stormwind.
held
turnin 61
goto 1453 63.16 74.41

step
only Human
note Report to Deputy Rainer at Westbrook Garrison.
turnin 239
goto 1429 24.23 74.45

step
only Human
note Take Riverpaw Gnoll Bounty from Deputy Rainer.
opens 6
after 76
accept 11
goto 1429 24.23 74.45

step
only Human
note Read the wanted poster for Hogger.
group
accept 176
goto 1429 24.55 74.67

step
only Human
note Hunt Riverpaw gnolls west of Goldshire.
collect 11
goto 1429 26.40 88.40

step
only Human
note Return the gnoll bounty to Deputy Rainer.
turnin 11
goto 1429 24.23 74.45

step
only Human
note Find Hogger in the southwestern woods. Bring help if you can.
tip Hogger hits hard. A second player makes this much safer.
collect 176
goto 1429 25.00 92.90

step
only Human
note Take Hogger's defeat to Marshal Dughan.
turnin 176
goto 1429 42.11 65.93

step
only Human
note Take the deed to Farmer Furlbrow in Westfall.
held
turnin 184
goto 1436 59.95 19.36

step
only Human
note Elwynn is done for now.
tip Westfall is the next Alliance map. Follow the west road to Sentinel Hill.
confirm
]],
})
