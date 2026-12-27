---
name: bug-hunt
description: Full, high-precision bug hunt across a Roblox game or a named part of it. Use when the user asks to check their Roblox game for bugs, wants a check before release, or runs /bug-hunt. It is slow and thorough; for a small change use the game-reviewer agent.
---

# Bug hunt

Scope: $ARGUMENTS (if empty, the whole game). This reports bugs; do not fix anything unless the user asks.

1. **Find the code.** List all `.luau` and `.lua` files outside `Packages`, `ServerPackages`, `DevPackages` and `node_modules`. If there are none, stop and explain that the scripts are probably still inside Roblox Studio and must be exported to files first, for example with Rojo. A binary `.rbxl` file cannot be read as text.
2. **Map it.** Group every script into systems such as shop, combat, saving or UI. Keep both ends of a remote in the same system. Every file must belong to a system. Show the user the list.
3. **Hunt.** Start one `my-agents:roblox-bug-hunter` agent per system, up to 4 at a time. Give each its file list and a sentence on what the system does. Merge tiny systems.
4. **Merge.** Combine duplicates that share one cause. Also look for bugs between systems, such as two scripts writing the same value.
5. **Verify.** Send every candidate to `my-agents:bug-verifier` agents, up to 5 candidates each, up to 4 agents at a time. Pass the location, claim and trigger, but not how sure the hunter was.
6. **Report** only Confirmed and Likely bugs, most severe first. Never upgrade a verdict yourself.

Report format:
- First line: how many bugs were confirmed and how many are likely.
- For each bug: severity, verdict, `file:line`, steps to reproduce, what the player sees, and the fix.
- **Rejected:** a count, with one line each.
- **Not checked:** files skipped, and what code reading cannot cover: animations, physics feel, visuals, balance and live server behaviour.

Never say the game is bug-free.
