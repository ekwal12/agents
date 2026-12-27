---
name: bug-hunt
description: Full, high-precision bug hunt across a Roblox game or a named part of it. Use when the user asks to check their Roblox game for bugs, wants a check before release, or runs /bug-hunt. It is slow and thorough; for a small change use the game-reviewer agent.
---

# Bug hunt

Arguments: $ARGUMENTS

If the arguments contain the word `max`, use max mode. Anything else names the part of the game to check; if nothing does, check the whole game. This reports bugs; do not fix anything unless the user asks.

1. **Find the code.** List all `.luau` and `.lua` files outside `Packages`, `ServerPackages`, `DevPackages` and `node_modules`. If there are none, stop and explain that the scripts are probably still inside Roblox Studio and must be exported to files first, for example with Rojo. A binary `.rbxl` file cannot be read as text.
2. **Map it.** Group every script into systems such as shop, combat, saving or UI. Keep both ends of a remote in the same system. Every file must belong to a system. Show the user the list.
3. **Hunt.** Start one `my-agents:roblox-bug-hunter` agent per system, up to 4 at a time. Give each its file list and a sentence on what the system does. Merge tiny systems. In max mode, follow "Max mode" below instead.
4. **Merge.** Combine duplicates that share one cause. Also look for bugs between systems, such as two scripts writing the same value.
5. **Verify.** Send every candidate to `my-agents:bug-verifier` agents, up to 5 candidates each, up to 4 agents at a time. Pass the location, claim and trigger, but not how sure the hunter was.
6. **Report** only Confirmed and Likely bugs, most severe first. Never upgrade a verdict yourself.

## Max mode

Max mode replaces step 3 and uses far more of the user's limit. Say so in one line before starting, then continue.

1. **List every entry point** in each system: each remote handler, event connection, loop, spawned thread, exported function, and each value that is saved or shared. This is the coverage list.
2. **Round 1.** For each system start three `my-agents:roblox-bug-hunter` agents, one per angle, up to 6 agents at a time overall. Give each its angle, its files and its part of the coverage list:
   - **Cheater:** any value, any order, any speed, through every remote.
   - **Chaos:** leaving, dying, respawning, lag, two things at once, and every yield.
   - **Data and logic:** saving, currency and item totals, state left behind, wrong maths and wrong conditions.
3. **Whole-game hunter.** Start one more on the links between systems: values written in two places, order of startup, and actions that combine two systems, such as trading while buying.
4. **Fill gaps.** Send any entry point that no hunter reported checking to a new hunter.
5. **Repeat.** Run another round on the same systems. Give hunters the bugs already found so they look for different ones. Stop when a round finds nothing new, or after 3 rounds in total.

Then merge and verify as normal. In the report, add how many rounds ran, whether the last one still found new bugs, and any entry points left unchecked.

## Report format
- First line: how many bugs were confirmed and how many are likely.
- For each bug: severity, verdict, `file:line`, steps to reproduce, what the player sees, and the fix.
- **Rejected:** a count, with one line each.
- **Not checked:** files skipped, and what code reading cannot cover: animations, physics feel, visuals, balance and live server behaviour.

Never say the game is bug-free.
