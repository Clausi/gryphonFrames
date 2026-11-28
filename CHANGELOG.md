# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.4.1] - 2026-11-28

### Fixed

- After the GryphonFrames options page was shown, changing a Blizzard setting such as an action
  bar could taint Edit Mode: opening it then failed with errors about secret values and blocked
  targeting. The options page now uses its own controls instead of Blizzard's settings list. The
  page can no longer be found with the search of the settings, and the subpages "Tooltips" and
  "Unit Frames" are now sections on the main page.

## [0.4.0] - 2026-11-23

### Added

- Item level in tooltips: equippable items can show their item level, including upgrades
  (`/gryphonframes itemlevel on|off` or Options > AddOns > GryphonFrames > Tooltips, per
  character, off by default).

## [0.3.0] - 2026-11-23

### Removed

- The combo points on the target's nameplate, with their options (GryphonFrames > Nameplates) and
  the command `/gryphonframes combo`. They are no longer needed, and their hooks on the nameplate
  cast bars caused "attempt to compare a secret number value (execution tainted by
  'GryphonFrames')" errors on all nameplates after the nameplate preview in the options showed its
  cast bar.

### Fixed

- The target cast bar no longer hooks the bar's OnShow script, which could carry taint into
  Blizzard's cast bar code.

## [0.2.0] - 2026-11-21

### Removed

- The loot roll features (choices of the group next to the roll frames, results window and the
  commands `/gryphonframes rolls` and `/gryphonframes rollresults`) moved to the new addon
  GryphonLoot. Their settings are not taken over.

## [0.1.1] - 2026-11-15

### Changed

- The loot roll results window already shows a roll after your own choice, with the players still
  to choose, and updates it until the result is in. It does not close by itself while a roll runs.

## [0.1.0] - 2026-11-08

First release, for WoW Forever.

### Added

- Addon skeleton: saved variables, module system and the slash commands
  `/gryphonframes version`, `/gryphonframes chat on|off` and `/gryphonframes debug`.
- The cast bar of the target frame can be moved in Edit Mode, separately for each layout. "Lock to
  Target Frame" or "Reset Position" puts it back below the target frame.
- Combo points of rogues and cat druids can also be shown on the target's nameplate
  (`/gryphonframes combo on|off`, per character, off by default). Size, position (above the name
  or below the nameplate), gap and left/right position can be changed in the options.
- Nameplate combo points: new style option "Modern" (like the combo points of the modern unit
  frames) or "Classic", with an animation when a point fills.
- Five second rule on the player frame: after a spell that costs mana, also a free one
  (Clearcasting), a red line runs from right to left for the 5 seconds without mana regeneration
  (`/gryphonframes mana on|off`, per character, off by default).
- IDs in tooltips: spells, buffs and debuffs show their spell ID
  (`/gryphonframes spellids on|off`), items their item ID (`/gryphonframes itemids on|off`) and
  NPCs their NPC ID (`/gryphonframes npcids on|off`), each per character and off by default.
- Loot rolls: a panel next to each roll frame shows who chose need, greed or pass
  (`/gryphonframes rolls on|off`), and a small scrolling window keeps finished rolls grouped by item
  (`/gryphonframes rollresults on|off`), both per character and on by default. The window can
  be moved and sized with the mouse, also in combat, or in Edit Mode, and can close by itself
  after a set time. Edit Mode also sets padding, opacity, background, text size, item icons and
  class colors, per layout, and shows a sample while the window is empty.
- Addon options in Options > AddOns > GryphonFrames, or with `/gryphonframes options`. Nameplate
  options are in the subcategory "Nameplates", tooltip options in "Tooltips", unit frame options
  in "Unit Frames", loot roll options in "Loot Rolls".
