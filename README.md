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
| designer | Designs and builds Roblox UI | Yes, UI files |
| ai-spotter | Reacts like a 16-year-old who spots AI slop in Roblox UI, images and text, and helps make it unique | No |
| idea-checker | Tests an idea against competitors and evidence | No |
| source-checker | Researches and fact-checks with links | No |

Ask for one by name, for example: "Use the game-reviewer agent on PlayerController.cs".

## Full Roblox bug hunt

Run `/my-agents:bug-hunt`, or `/my-agents:bug-hunt shop` for one part. Add `max`, as in `/my-agents:bug-hunt max`, for more hunters and repeat rounds; it uses much more of your Claude limit. It needs your scripts as files, for example through Rojo.

Install the free [Luau command-line tool](https://github.com/luau-lang/luau/releases) if you want bugs proven by running code. Without it, findings are marked "likely" instead of "confirmed".

## Design a Roblox screen

*New and still being tested.*

Run `/my-agents:design` and say what you want, for example `/my-agents:design bait shop for my fishing game`. Three helpers work together:

1. **designer** builds the screen.
2. **GPT-6.3 Astra** at max effort gives a second opinion.
3. **ai-spotter** says what still looks AI-made, and designer fixes it.

Astra is optional. It needs OpenAI's [Codex CLI](https://github.com/openai/codex) and your own OpenAI account: install it with `npm install -g @openai/codex`, then run `codex login`. Using it sends that screen's design notes, UI code and screenshots to OpenAI. Add "no astra" to skip it.

## Claude and Astra working together

*New and still being tested.*

Run `/my-agents:duo` with a goal, for example `/my-agents:duo make trading safe from scams`. Claude and Astra plan separately, argue about it, then Claude builds it, Astra reviews it and the bug agents check it. Needs Codex, as above, and script files on disk, for example through Rojo. It sends the scripts it needs to OpenAI and uses both your Claude and OpenAI limits.

## Teach them your style

Put a `my-style.md` file in your project with your phrases, jokes, game colours, fonts and theme. designer and ai-spotter read it each time and match it. You can ask Claude to add to the file whenever you like or reject a suggestion.

## License

MIT
