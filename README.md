# my-agents

A personal Claude Code plugin.

| Agent | What it does | Can change files? |
|---|---|---|
| game-reviewer | Reviews Unity, Unreal and Roblox code | No |
| code-checker | Finds bugs, and code that can be shorter or faster | No |
| test-runner | Runs tests and explains failures | Told not to, but it can run commands |
| security-checker | Looks for security holes in app code | No |
| roblox-bug-hunter | Deep bug hunt in one system of a Roblox game | No |
| bug-verifier | Tries to disprove each reported bug | Told not to, but it can run commands |
| idea-checker | Tests an idea against competitors and evidence | No |
| source-checker | Researches and fact-checks with links | No |

Ask for one by name, for example: "Use the game-reviewer agent on PlayerController.cs".

## Full Roblox bug hunt

Run `/my-agents:bug-hunt`, or `/my-agents:bug-hunt shop` for one part. It needs your scripts as files, for example through Rojo.

Install the free [Luau command-line tool](https://github.com/luau-lang/luau/releases) if you want bugs proven by running code. Without it, findings are marked "likely" instead of "confirmed".
