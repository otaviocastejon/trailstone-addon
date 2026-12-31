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
note Take Falkhaan's invitation to Innkeeper Farley if you still carry it.
turnin 2158
goto 1429 43.77 65.80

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
note Speak with Maybell Maclure at the Maclure farm.
accept 106
goto 1429 43.15 89.62

step
only Human
note Carry Maybell's message to Tommy Joe Stonefield.
turnin 106
goto 1429 29.84 86.00

step
only Human
note Take Tommy's letter from Tommy Joe Stonefield.
after 106
accept 111
goto 1429 29.84 86.00

step
only Human
note Ask Gramma Stonefield for help.
turnin 111
goto 1429 34.94 83.86

step
only Human
note Take Note to William from Gramma Stonefield.
after 111
accept 107
goto 1429 34.94 83.86

step
only Human
note Take Princess Must Die from Ma Stonefield.
opens 6
accept 88
goto 1429 34.70 84.50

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
note Return Bernice's necklace to Bernice Stonefield.
turnin 87
goto 1429 34.50 84.20

step
only Human
note Give Gramma's note to William Pestle.
turnin 107
goto 1429 43.32 65.70

step
only Human
note Take Collecting Kelp from William Pestle.
after 107
accept 112
goto 1429 43.32 65.70

step
only Human
note Return Kobold Candles to William Pestle.
turnin 60
goto 1429 43.32 65.70

step
only Human
note Take Shipment to Stormwind from William Pestle.
after 60
accept 61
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
note Collect Crystal Kelp from murlocs at Crystal Lake.
collect 112
goto 1429 54.90 66.80

step
only Human
note Scout Jasperlode Mine north of the Tower of Azora road.
confirm
goto 1429 61.50 53.30

step
only Human
note Geosculptor Yip and Mother Fang in Jasperlode drop the two rare library books. Skip if those books are not needed.
collect 91777
goto 1429 61.40 48.90

step
only Human
note Return the kelp to William Pestle.
turnin 112
goto 1429 43.32 65.70

step
only Human
note Take The Escape from William Pestle.
after 112
accept 114
goto 1429 43.32 65.70

step
only Human
note Take the invisibility liquor to Maybell Maclure.
turnin 114
goto 1429 43.15 89.62

step
only Human
note Hunt Princess at the Brackwell Pumpkin Patch.
kill 88
goto 1429 69.70 79.20

step
only Human
note Return Princess's collar to Ma Stonefield.
turnin 88
goto 1429 34.70 84.50

step
only Human
note Report Jasperlode to Marshal Dughan.
turnin 76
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
note Carry William's shipment to Morgan Pestle in Stormwind's Trade District.
turnin 61
goto 1453 63.20 74.40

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
note Take Red Linen Goods from Sara Timberlain.
accept 83
goto 1429 79.50 68.80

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
note Collect red linen bandanas from Elwynn's Defias camps.
collect 83
goto 1429 48.20 87.40

step
only Human
note Return the wood to Supervisor Raelen.
turnin 5545
goto 1429 81.40 66.10

step
only Human
note Return Red Linen Goods to Sara Timberlain.
turnin 83
goto 1429 79.50 68.80

step
only Human
note Deliver Thomas' report to Marshal Dughan.
turnin 39
goto 1429 42.11 65.93

step
only Human
note Take Cloth and Leather Armor from Marshal Dughan.
opens 7
after 39
accept 59
goto 1429 42.11 65.93

step
only Human
note Give the Stormwind Armor Marker to Sara Timberlain.
turnin 59
goto 1429 79.50 68.80

step
only Human
note Take Bounty on Murlocs from Guard Thomas.
after 39
opens 7
accept 46
goto 1429 73.97 72.18

step
only Human
note Collect torn murloc fins along the eastern shore.
collect 46
goto 1429 78.80 62.40

step
only Human
note Return the murloc bounty to Guard Thomas.
turnin 46
goto 1429 73.97 72.18

step
only Human
note Return the rare books to Brother Paxton in Northshire.
turnin 91777
goto 1429 49.50 40.40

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
note Use the Gold Pickup Schedule in your bags to start The Collector.
opens 7
drop 1307
accept 123

step
only Human
note Take The Collector's schedule to Marshal Dughan.
turnin 123
goto 1429 42.11 65.93

step
only Human
note Take Manhunt from Marshal Dughan.
after 123
optional
opens 7
accept 147
goto 1429 42.11 65.93

step
only Human
note Hunt Morgan the Collector at the Brackwell Pumpkin Patch.
collect 147
goto 1429 71.10 80.70

step
only Human
note Return Morgan's ring to Marshal Dughan.
turnin 147
goto 1429 42.11 65.93

step
only Human
note Find Hogger in the southwestern woods. Bring help if you can.
tip Hogger hits hard. A second player makes this much safer.
collect 176
goto 1429 25.00 92.90

step
only Human
note Return the gnoll bounty to Deputy Rainer.
turnin 11
goto 1429 24.23 74.45

step
only Human
note Take Hogger's defeat to Marshal Dughan.
turnin 176
goto 1429 42.11 65.93

step
only Human
note Ask Marshal Dughan for the Westfall assignment.
opens 9
accept 109
goto 1429 42.11 65.93

step
only Human
note Elwynn is done for now.
tip Westfall is the next Alliance map. Follow the west road to Sentinel Hill.
confirm
]],
})
