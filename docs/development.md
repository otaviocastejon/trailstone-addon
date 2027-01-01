# Development

Plain Lua, no libraries and no build step. How to send a change is in
[CONTRIBUTING.md](../CONTRIBUTING.md).

## Try it in the game

On Windows, `copy-to-addons.ps1` copies the addon into the game folder. From the
main folder, in PowerShell:

```
powershell -ExecutionPolicy Bypass -File .\copy-to-addons.ps1
```

It expects the game in `C:\Program Files (x86)\World of Warcraft`. If yours is
somewhere else, change the line that starts with `$dst`, but leave that change out
of your pull request. On other systems, copy the folder yourself. In the game it
must be named exactly `Trailstone`.

Then type `/reload`. Look at the card, the arrow, the guide window, and Settings,
and look for errors. `/trailstone report` keeps the first three.

## Where things are

| Files | What they do |
|---|---|
| `Core.lua` | Startup, saved data, slash commands |
| `Events.lua` | Game events, timers, and the errors kept for a report |
| `Compat.lua` | The way to the game's own functions, safe when one is missing or hides a value |
| `Quest.lua`, `Setbacks.lua`, `Drops.lua` | Reads the quest log |
| `Parser.lua`, `Guide.lua`, `Words.lua` | Reads routes, their steps, and their text in other languages |
| `Hunt.lua`, `Keep.lua`, `Nearby.lua` | Hunts with several places, items to keep, work close by |
| `Bank.lua` | What to leave in the bank for a later quest, and what to take out now |
| `LeftOut.lua`, `Carried.lua` | Why a step or a quest is left out |
| `Sync.lua`, `Road.lua`, `Crossroads.lua` | Finds the current step and the next route |
| `Trips.lua`, `Flights.lua`, `Path.lua`, `Places.lua`, `Waypoint.lua` | Travel, flight paths, people on another floor, map pins |
| `Homes.lua` | Which inn to set the hearthstone at, from what is left of the route |
| `Food.lua` | Cooked food in the bags that gives more experience, said at a hunt |
| `Danger.lua` | Elites near the player and maps far above the level. Its own short list: add a place only after a second source agrees |
| `Card.lua`, `Arrow.lua`, `Viewer.lua`, `Config.lua`, `SkillsWindow.lua`, `Minimap.lua` | The windows and the minimap button |
| `Combat.lua` | What the windows do in a fight |
| `Skin.lua` | Colors, fonts, and every shared control |
| `Advice.lua`, `Reminders.lua` | The one line of advice, and how to turn it off |
| `Trainers.lua`, `Skills.lua`, `ClassSpells.lua`, `Professions.lua` | Trainers, what to learn, and the price. `Trainers.lua` also decides where the arrow points |
| `Weapons.lua` | Weapon masters, and what this character can still learn to wield |
| `Riding.lua` | Riding: level, price, teacher, and the money that is missing |
| `Experience.lua` | The experience missing for a level, finished quests counted in |
| `RecipeList.lua`, `Recipes.lua` | Recipes for sale, who sells them, and what is new for this character |
| `Dungeons.lua`, `DungeonCatalog.lua`, `Inside.lua` | Dungeon quests, trips to fetch them, and the card inside |
| `ClassQuests.lua` | Trips for class quests |
| `AutoQuest.lua`, `Party.lua` | Taking quests by itself, and a friend's progress. Both are off at first |
| `Record.lua` | The leveling record: time, experience, and deaths of each level and map |
| `Report.lua`, `Speed.lua` | `/trailstone report` and `/trailstone speed` |
| `Guides/` | The routes, one file each |
| `Locales/` | Window text, and the steps in other languages |

Account settings are saved in `TrailstoneDB` (`ns.db`), character progress in `TrailstoneCharDB` (`ns.char`).
These fields say where the player is, and only make sense together:

| Field | Meaning |
|---|---|
| `currentGuideId`, `currentStep` | The route and step on the card |
| `followGuideId` | The route to go back to |
| `manualHold` | The player picked this place, so the addon does not move on to another route |
| `previewOnly` | The player is only reading. The arrow stays on the route in `followGuideId` |

## Rules for the code

- New calls to the game's functions that can fail or be missing go through `Compat.lua`. The game can hide a
  value from addons, and `Compat` treats a hidden value as missing.
- Never compare the name of a spell, skill, or creature with an English word. The
  game may be in another language.
- The addon never drops a quest, picks a reward, or sells something for the player.
- The card shows one line of advice at a time. A new kind of advice goes into
  `Reminders.lua` too, so players can turn it off.
- Windows use the colors and controls in `Skin.lua`, and never ask which skin is on.
- Text for players goes through `L["..."]`, with a line in `Locales/enUS.lua` and
  one in `Locales/ptBR.lua`.
- Standing still must cost nothing. `tests/idle.lua` checks this.
- The version number is changed only for a release, by the owner.

## Tests

They run outside the game with Lua 5.1, from the main folder. A fresh clone has all
they need. [CONTRIBUTING.md](../CONTRIBUTING.md#run-the-tests) says how to get Lua.

| You changed | Run |
|---|---|
| Anything | `lua5.1 tests/smoke.lua`: everything loads and every window opens |
| A route | `lua5.1 tests/walk.lua`: follows every route from first step to last |
| Step text or a translation | `lua5.1 tests/words.lua`, `lua5.1 tests/locale.lua`, and `lua5.1 tests/wording.lua` |
| Levels, or which route is next | `lua5.1 tests/levels.lua`, and `lua5.1 tests/road.lua` as shown below |
| A window | `lua5.1 tests/layout.lua` and `lua5.1 tests/skins.lua` |

A test that went well has no line that starts with `FAIL`. For `tests/walk.lua`,
the last line must say `lost 0` and `stuck routes 0`.

`tests/client.lua` and `tests/screen.lua` are not tests. They play the part of the
game for the others.

To run them all, in Bash:

```
for t in tests/*.lua; do
  case $t in */client.lua|*/screen.lua) continue ;; esac
  lua5.1 "$t" > /dev/null || echo "failed: $t"
done
for race in 1 2 3 4 5 6 7 8 9 10; do
  lua5.1 tests/road.lua . $race > /dev/null || echo "failed: road, race $race"
done
```

Or in PowerShell:

```
foreach ($t in Get-ChildItem tests\*.lua -Exclude client.lua, screen.lua) {
  lua5.1 "tests/$($t.Name)" > $null
  if ($LASTEXITCODE -ne 0) { "failed: $($t.Name)" }
}
foreach ($race in 1..10) {
  lua5.1 tests/road.lua . $race > $null
  if ($LASTEXITCODE -ne 0) { "failed: road, race $race" }
}
```

Run a failed test again by itself to read why.

## A new route

1. Copy a file in `Guides/` and give the route its own `id` and `title`.
2. Add the file to the `Guides` lines in `Trailstone.toc`.
3. Write the steps.
4. Put the title in the `names` block of `Locales/ptBR_guides.lua`, and the notes
   and tips in a new block with the `id` of your route. If you do not write
   Portuguese, say so in the pull request. `tests/words.lua` will then fail.
5. Add the route to [routes.md](routes.md).
6. Run the tests for a route, for step text, and for levels.

The files `Guides/Class*.lua` are written by a tool that is not in this repository.
Please send an issue for them, not a pull request.

A step looks like this:

```
step
only Horde
note Take Pirate Hats Ahoy! from Haughty Modiste at Steamwheedle Port.
accept 8365
goto 1446 66.56 22.27
```

`/trailstone report` gives the map number and the point where you stand, in the
line `Standing`.

### The top of a route

| Word | Meaning |
|---|---|
| `guide` | The title |
| `level 35 42` | From this level to that one |
| `fits 37` | Best from this level |
| `only Horde` | Who sees it: a side, races, or classes |
| `next`, `nextHorde` | The `id` of the route that follows, and another one for the Horde |
| `side` | Offered only when the main road has nothing left |

`next` stands twice, in the Lua table and in the text, and both must match.

### The words in a step

| Word | Meaning |
|---|---|
| `note`, `tip` | What to do, and a smaller hint under it |
| `accept`, `turnin`, `talk`, `kill`, `collect` | What is done, with the quest number |
| `quest 123` | The quest a step belongs to, when none of the words above fits |
| `goto map x y` | Where. Names after it say what is found there |
| `also map x y` | Another place for the same hunt |
| `each` | Each place gives only one thing |
| `via map x y Name` | A cave mouth or a ramp to pass first. It stands before `goto` |
| `only` | Who sees this step |
| `after 179` | Closed until that quest is handed in |
| `opens 36` | Closed until that level |
| `unless 123` | Left out when that quest was already taken |
| `optional` | The quest may not be offered to everyone |
| `speak` | The goal is met by talking, so the card shows a speech bubble |
| `held` | The route does not ask for this quest. The step shows only to someone who took it anyway |
| `enter id` | The door of a dungeon, on a `confirm` step of a dungeon trip. Done once the character was inside, or has nothing left to do there |
| `ready` | A hand-in that shows only when its quest is done |
| `group`, `deadly` | Needs a group, or cannot be done without dying |
| `keep item count` | After `accept`: do not sell this item |
| `carry item count` | The step ends when this is in the bags |
| `drop item` | The quest starts from an item that a creature may drop |
| `fly`, `boat`, `zeppelin`, `tram`, `hearth` | Travel, with the map and point where it ends. `goto` is where it starts |
| `path` | Learn the flight path here |
| `nopath` | The first tip says how to go without the flight |
| `confirm` | The player says when it is done |

When one quest is split over several `kill` or `collect` steps, put names after
`goto` in each of them. Without names, the first step waits for the whole quest.

### Writing the text

- Start with what to do: "Take", "Kill", "Return".
- Do not write "skip this if". The addon hides what is not open.
- Do not announce the next quest when one is handed in.
- The last tip of a route tells the way to the next map.

## A new language

Take German, `deDE`, as an example. English is shown wherever a line is missing, so
a language can start small.

1. Copy `Locales/ptBR.lua` to `Locales/deDE.lua`. Change `ptBR` near the top to
   `deDE`, and translate the right side of each line.
2. Add `Locales\deDE.lua` to `Trailstone.toc`, under `Locales\ptBR.lua`.
3. For the steps, do the same with `Locales/ptBR_guides.lua`. Its line in
   `Trailstone.toc` goes under `Locales\ptBR_guides.lua`. The list
   `ns.Contractions` at the top is for languages that join small words, as "de" and
   "O" make "do" in Portuguese. Leave it empty if yours does not.
4. Run `lua5.1 tests/smoke.lua` and `lua5.1 tests/layout.lua . deDE`, which looks
   for text that does not fit.

`tests/locale.lua` and `tests/words.lua` look for missing lines, but only in
Portuguese for now.
