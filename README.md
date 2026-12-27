# Dragon Quest Enhanced

**The Nintendo DS Dragon Quest games as native PC games, built from your own cartridges.**

Each game's code is recompiled into native PC code, with the DS's hardware rebuilt around it.
That means it isn't an emulator. It plays exactly like the original, and it can also do things the DS never
could: put back what was cut, fix what was broken, and fit a PC.

Nothing from the games is included in any of these projects: no code, no graphics, no music, no
text. You build each game on your own PC from a ROM of your own cartridge.

## The games

| | Game | What it adds | Status |
|---|---|---|---|
| **[DQIX Enhanced](https://github.com/sackchief/dqix-enhanced)** | Dragon Quest IX: Sentinels of the Starry Skies | Online tag mode and co-op, the Wi-Fi shop and quests restored, sharper 3D, widescreen, HD text, mods | Mature: Windows, Linux (beta), macOS (experimental). **[Download](https://github.com/sackchief/dqix-enhanced/releases)** |
| **[DQIV Enhanced](https://github.com/sackchief/dqiv-enhanced)** | Dragon Quest IV: Chapters of the Chosen | **Party chat back in English** (cut from the Western DS release), the DS Lite screen, save slots, fast forward | New: v0.1, Windows. European ROM. **[Download](https://github.com/sackchief/dqiv-enhanced/releases)** |
| | More to come | | |

## What the series stands for

- **Your own copy.** Every game is built from your own cartridge's ROM, on your own PC. No ROMs,
  game files or anything made from them are ever shared here, and issues or pull requests that
  contain them are deleted.
- **The original first.** By default each game looks and plays like it did on a DS. Every
  enhancement is a choice you can turn off.
- **Restore what was lost.** Content that was cut from a release, or that went away with a
  shut-down service, comes back where it can: DQIV's party chat, DQIX's online world.
- **A real PC game.** It has a window with menus, any keyboard or controller, save slots, fast forward and
  updates from inside the game. It runs on everyday PCs.
- **Fixed together.** Press F10 in any game when something goes wrong. It saves a report that
  replays your session exactly, so one report is usually enough to find and fix the problem.
- **Stable and nightly.** Each game has a stable release for your main save and a nightly with
  the newest work.

Each game also has its own design rules. For example, DQIV Enhanced keeps the DS's two screens as
two screens, while DQIX Enhanced offers a one-screen widescreen view. These are listed in each
game's README.

## Helping

- **Play and report.** This helps most, especially for the newer games. Each game's repo has a
  bug report template; attach the F10 report. For DQIV, see
  [how to help test](https://github.com/sackchief/dqiv-enhanced/blob/main/docs/TESTING.md).
- **Code.** Each game's CONTRIBUTING file has the rules. In short: never any game content, only
  code you have the right to share under GPL-3.0, and the tests must still pass.
- **Community.** The [DQIX Enhanced Discord](https://discord.gg/CczgRv36NK) is where players meet.

## How it works

The games share one foundation, which started as DQIX Enhanced. It has a DS hardware layer
(graphics, sound, input, saves, the second CPU), a static recompiler that turns the game's ARM machine code
into C, and the PC frontend. Each game adds its own map of its code, generated from the ROM, plus
its own features.

## Legal

These are fan projects, not affiliated with or endorsed by Square Enix or Nintendo. Dragon Quest
is a trademark of Square Enix. Nintendo DS is a trademark of Nintendo. The projects contain only
original code, under the GPL-3.0 licence. They need a game you own to do anything.
