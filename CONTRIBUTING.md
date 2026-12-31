# Helping Trailstone

Thank you for helping. You do not need to write code: a good report from the
game is one of the most useful things you can send.

| You want to | Send | Checked by |
|---|---|---|
| [Report a wrong step or a bug](#report-something-wrong) | [An issue](../../issues/new/choose) | Looking at the same step |
| [Correct a place or a quest](#correct-a-place-or-a-quest) | An issue, or a pull request | A second look at the place, and the tests |
| [Translate](#translate) | An issue, or a pull request | The tests, and reading it |
| [Write a route](#write-a-route) | An issue first, then a pull request | The tests, and playing it |
| [Change the code](#change-the-code) | An issue first if it is big, then a pull request | The tests, and the game |

Be kind and patient with each other. Write in English or Portuguese.

## Report something wrong

1. Stay at the wrong step and type `/trailstone report`.
2. Click what fits: **Wrong place**, **Wrong step**, or **Quest not offered**.
   For anything else, click none of them.
3. Copy the text with Ctrl+C and paste it into [a new report](../../issues/new/choose).
4. Say what you saw and what you expected.

The text has your race, class, level, step, and place on the map. It has no
character, realm, or account name. A screenshot can show names, and reports are
public, so cut names out of the picture first.

Please look at the [open reports](../../issues) before you send a new one. If
yours is already there, add your text to it.

## Correct a place or a quest

**Without code:** send a report as above. If you know the right place, stand on it
and type `/trailstone report` again. The line `Standing` gives the map number and
the exact point. Paste that line too.

**With a pull request:** the report's `Route` line is, for most routes, the `id` in one
file in `Guides/`. Find the step there and change the number:

```
goto 1426 29.93 71.20
```

That is the map number, then x and y. If you change the English words of a step,
change the same line in `Locales/ptBR_guides.lua` too. If you do not write
Portuguese, say so in the pull request.

Say how you know: you stood there, or where you checked it.

## Translate

- **Window text** is in `Locales/ptBR.lua`. The English is on the left, the
  translation on the right. Keep marks such as `%s` and `%d`, in the same order.
- **Route text** is in `Locales/ptBR_guides.lua`: an English line, then its
  translation. Do not change the English line, because the addon finds the
  translation by it. Keep the braces, as in `{q170|A New Threat}`: the game puts
  its own name there.

To fix one sentence without code, send an issue with the wrong text and the
better one.

For a new language, open an issue first, then follow
[A new language](docs/development.md#a-new-language).

## Write a route

Open an issue first and say which race, map, and levels you have in mind, so two
people do not write the same route. Then follow
[A new route](docs/development.md#a-new-route).

Play the route yourself, or say in the pull request which parts you did not play.

## Change the code

For a small fix, send a pull request. For a new feature or a big change, open an
issue first. [Development](docs/development.md) tells where things are and which
rules the code follows.

## Original work only

Quest numbers, the names and roles of characters in the game, and coordinates are
facts. Anyone may use them.

Everything else must be your own. Do not copy step text, tips, routes, the order
of steps, data files, pictures, or code from another addon, guide, or website, not
even with changed words.

Trailstone is under the [GNU GPL, version 3](LICENSE). When you send a change, you
agree to share it under the same license.

## Run the tests

The tests run outside the game. You need only **Lua 5.1**. Newer versions, such as
5.4, are not the same.

- **Windows:** download `lua-5.1.5_Win64_bin.zip` from
  [LuaBinaries](https://sourceforge.net/projects/luabinaries/files/5.1.5/Tools%20Executables/),
  unzip it into its own folder, and add that folder to your `PATH`.
- **Debian and Ubuntu:** `sudo apt install lua5.1`

From the main folder of the addon, start with this one:

```
lua5.1 tests/smoke.lua
```

If your Lua is called `lua`, write `lua` instead. A line that starts with `FAIL`
says what is wrong. [Tests](docs/development.md#tests) shows which test fits which
change, and how to run them all.

If you cannot run the tests, send the change anyway and say so.

## Send a pull request

1. Fork this repository and make a branch.
2. Make one small change. Two unrelated fixes are two pull requests.
3. Run the tests.
4. Open the pull request. Say what changed and how you checked it.

`otaviocastejon` reviews every change, and is the only one who merges and makes
releases. So please do not change the version number in `Trailstone.toc` or
`Core.lua`. A change can also be turned down, even a good one, if it does not fit
the addon.

## Credit

If your help goes into a release, you are thanked in its release notes, by your
GitHub name. That goes for reports, corrections, and translations as well as code.
If you prefer another name, or none, say so.

Commits are public and show the name and email set in your git. GitHub can
[hide your email](https://docs.github.com/en/account-and-profile/how-tos/email-preferences/setting-your-commit-email-address).
