# Development

Plain Lua, no libraries and no build step. `copy-to-addons.ps1` copies the addon
into the game folder; then type `/reload`.

## Where things are

| Files | What they do |
|---|---|
| `Core.lua` | Startup, saved data, slash commands |
| `Compat.lua` | The only place that calls the game's own functions |
| `Quest.lua`, `Setbacks.lua`, `Drops.lua` | Reads the quest log |
| `Parser.lua`, `Guide.lua` | Reads routes and their steps |
| `Sync.lua`, `Road.lua`, `Crossroads.lua` | Finds the current step and the next route |
| `Trips.lua`, `Flights.lua`, `Path.lua`, `Waypoint.lua` | Travel, flight paths, map pins |
| `Card.lua`, `Arrow.lua`, `Viewer.lua`, `Config.lua`, `SkillsWindow.lua` | The windows |
| `Skin.lua` | Colors, fonts, and every shared control |
| `Advice.lua`, `Reminders.lua` | The one line of advice, and how to turn it off |
| `Guides/` | The routes, one file each |
| `Locales/` | Window text, and the steps in other languages |

Account settings are saved in `TrailstoneDB`, character progress in `TrailstoneCharDB`.

## Tests

They run outside the game with any Lua 5.1, from the addon folder:

```
lua tests/smoke.lua    # everything loads and every window opens
lua tests/walk.lua     # follows every route from first step to last
lua tests/layout.lua   # no text overlaps or leaves its window
```

Every file in `tests/` except `client.lua` and `screen.lua` works the same way.

## A new route

Copy a file in `Guides/`, give it its own `id`, and add it to `Trailstone.toc`. A step
looks like this:

```
step
only Horde
note Take Pirate Hats Ahoy! from Haughty Modiste at Steamwheedle Port.
accept 8365
goto 1446 66.56 22.27
```

`next` names the route that follows. It stands twice, in the Lua table and in the
text, and both must match.

## A new language

Copy `Locales/ptBR.lua`, change the language at its top, and add it to
`Trailstone.toc`. `tests/locale.lua` and
`tests/words.lua` show how the Portuguese is checked for missing lines.
