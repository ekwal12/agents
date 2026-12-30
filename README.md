# my-agents

Agents for [Claude Code](https://code.claude.com/docs) that help with code, websites, apps, games, design, research and business ideas.

## Install

Run these two commands inside Claude Code:

```
/plugin marketplace add ekwal12/agents
```

```
/plugin install my-agents@my-agents-marketplace
```

## Only want one part?

`my-agents` has everything. Each group also has its own repo, so you can install just that one. Do not install both, or you get every agent twice.

- [code-tools](https://github.com/ekwal12/code-tools): bugs, tests, security, prompts, making repos and training agents
- [design-team](https://github.com/ekwal12/design-team): designing screens and catching AI slop
- [game-tools](https://github.com/ekwal12/game-tools): game reviews and the Roblox bug hunt
- [research-tools](https://github.com/ekwal12/research-tools): checking ideas and facts
- [ai-duo](https://github.com/ekwal12/ai-duo): Claude and Astra working together

## Start here

Not sure which one to use? Type anything, as messy as you like:

```
/my-agents:prompt yo my shop thing is kinda broken idk ppl get stuff free??
```

It works out what you mean, picks the right agent, writes a proper prompt and starts it. Add "just write it" to get only the prompt, for example to use in another AI.

## What is inside

**Any code**

| Name | What it does |
|---|---|
| code-checker | Finds bugs, and code that can be shorter or faster |
| test-runner | Runs tests and explains failures |
| security-checker | Looks for security holes in web and app code |
| `/my-agents:duo` | Claude and OpenAI's Astra plan, argue and build together |
| `/my-agents:astra-check` | Checks if OpenAI's Astra is connected, and what is missing |
| `/my-agents:new-repo` | Creates GitHub repos with your own sign-in, after you say yes |

**Design**

| Name | What it does |
|---|---|
| designer | Designs and builds website, app and game screens |
| ai-spotter | Reacts like a 16-year-old who spots AI slop in designs, images and text |
| `/my-agents:design` | designer, Astra and ai-spotter working as a team |

**3D models**

| Name | What it does |
|---|---|
| `/my-agents:blender` | Makes and improves 3D models in Blender, looks at them, checks them and exports for Roblox and other uses |

**Ideas and research**

| Name | What it does |
|---|---|
| idea-checker | Tests an idea against competitors and evidence |
| source-checker | Researches and fact-checks with links |

**Games**

| Name | What it does |
|---|---|
| game-reviewer | Reviews Unity, Unreal and Roblox code |
| `/my-agents:bug-hunt` | Full bug hunt across a Roblox game, using roblox-bug-hunter and bug-verifier |

**Making agents**

| Name | What it does |
|---|---|
| `/my-agents:agent-trainer` | Makes new agents and rebuilds old ones by testing them; can improve itself the same way *(tested on small examples)* |

Only designer and duo are meant to change your files, blender saves new model files, new-repo can create GitHub repos and upload to them, and agent-trainer edits agent files on a separate branch. test-runner and bug-verifier can run commands but are told not to edit your project. The rest can only read.

Ask for one by name, for example: "Use the game-reviewer agent on PlayerController.cs".

## Full Roblox bug hunt

Run `/my-agents:bug-hunt`, or `/my-agents:bug-hunt shop` for one part. Add `max`, as in `/my-agents:bug-hunt max`, for more hunters and repeat rounds; it uses much more of your Claude limit. It needs your scripts as files, for example through Rojo.

Install the free [Luau command-line tool](https://github.com/luau-lang/luau/releases) if you want bugs proven by running code. Without it, findings are marked "likely" instead of "confirmed".

## Design a screen

*Tested on small sample projects. The Astra step was tested with a stand-in, not yet with the real model.*

Run `/my-agents:design` and say what you want, for example `/my-agents:design home page for my bakery` or `/my-agents:design bait shop for my fishing game`. Three helpers work together:

1. **designer** builds the screen.
2. **GPT-6.3 Astra** at max effort gives a second opinion.
3. **ai-spotter** says what still looks AI-made, and designer fixes it.

Astra is optional. It needs OpenAI's [Codex CLI](https://github.com/openai/codex) and your own OpenAI account: install it with `npm install -g @openai/codex`, then run `codex login`. Using it sends that screen's design notes, UI code and screenshots to OpenAI. Add "no astra" to skip it.

## Make 3D models

Run `/my-agents:blender` and say what you want, for example `/my-agents:blender bait bucket for my swamp fishing game`. It needs [Blender](https://www.blender.org/download) on your computer. It builds the model with a script, takes pictures, fixes what looks bad, checks it against Roblox's rules (20,000 triangles per mesh, no holes, no flipped faces) and exports an FBX. Say what it is for, such as Unity, a website or 3D printing, to get other formats. If Blender is connected to Claude, it works in the open window; otherwise it works in the background and opens the result.

## Claude and Astra working together

*Tested on small sample projects. The Astra step was tested with a stand-in, not yet with the real model.*

Run `/my-agents:duo` with a goal, for example `/my-agents:duo make sign-up faster` or `/my-agents:duo make trading safe from scams`. Claude and Astra plan separately, argue about it, then Claude builds it, Astra reviews it and checking agents test it. Needs Codex, as above. Roblox scripts must be files on disk, for example through Rojo. It sends the files it needs to OpenAI and uses both your Claude and OpenAI limits.

## Train the agents

Run `/my-agents:agent-trainer` with what you want, for example `new: agent that checks my Discord posts`, `rebuild game-reviewer` or `self`. It writes tests first, changes one thing at a time, and keeps a change only if the scores go up. If Astra is connected, it writes extra test cases and suggests fixes too, and the scores decide whose ideas stay. That sends the agent's prompt, sample cases and failed answers to OpenAI; add "no astra" to skip it. Add `quick` for one small fix. Tell it what an agent got wrong and that case becomes a permanent test. It asks before publishing unless you have told it to work without asking, and it always asks before giving an agent more tools or deleting one. Testing uses a lot of your Claude limit. The tests live in `evals/`.

## Teach them your style

Put a `my-style.md` file in your project with your phrases, jokes, colours, fonts and theme. designer and ai-spotter read it each time and match it. You can ask Claude to add to the file whenever you like or reject a suggestion.

## License

MIT
