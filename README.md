# my-agents

Focused agents for [Claude Code](https://code.claude.com/docs), including a Roblox bug hunt that tries to disprove every bug before reporting it.

## Install

Run these two commands inside Claude Code:

```
/plugin marketplace add ekwal12/agents
```

```
/plugin install my-agents@my-agents-marketplace
```

## Agents

| Agent | What it does | Can change files? |
|---|---|---|
| game-reviewer | Reviews Unity, Unreal and Roblox code | No |
| code-checker | Finds bugs, and code that can be shorter or faster | No |
| test-runner | Runs tests and explains failures | Told not to, but it can run commands |
| security-checker | Looks for security holes in app code | No |
| roblox-bug-hunter | Deep bug hunt in one system of a Roblox game | No |
| bug-verifier | Tries to disprove each reported bug | Told not to, but it can run commands |
| ai-spotter | Reacts like a 16-year-old who spots AI slop in Roblox UI, images and text, and helps make it unique | No |
| idea-checker | Tests an idea against competitors and evidence | No |
| source-checker | Researches and fact-checks with links | No |

Ask for one by name, for example: "Use the game-reviewer agent on PlayerController.cs".

## Full Roblox bug hunt

Run `/my-agents:bug-hunt`, or `/my-agents:bug-hunt shop` for one part. Add `max`, as in `/my-agents:bug-hunt max`, for more hunters and repeat rounds; it uses much more of your Claude limit. It needs your scripts as files, for example through Rojo.

Install the free [Luau command-line tool](https://github.com/luau-lang/luau/releases) if you want bugs proven by running code. Without it, findings are marked "likely" instead of "confirmed".

## Teach ai-spotter your style

Put a `my-style.md` file in your project with your phrases, jokes, game colours, fonts and theme. ai-spotter reads it each time and matches its fixes to it. You can ask Claude to add to the file whenever you like or reject a suggestion.

## License

MIT
