---
name: astra-check
description: Checks whether OpenAI's GPT-6.3 Astra is connected and ready to work with Claude, and says exactly what is missing. Use when the user runs /astra-check, has just set up Codex, or asks if Astra or ChatGPT is connected.
---

# Astra check

Go in order and stop at the first thing that fails. Explain it in simple words, with the one command that fixes it. Never ask for a password, code or key in chat, and never install or sign in for the user unless they ask you to install it.

1. **Codex installed:** `codex --version`. If missing: `npm install -g @openai/codex` in a terminal. That needs Node.js from https://nodejs.org.
2. **Signed in:** `codex login status`. If not: the user runs `codex login` themselves and signs in with their ChatGPT account in the browser.
3. **Astra answers:** make an empty folder with `mktemp -d`, then run this with a 2 minute timeout. It sends one harmless sentence to OpenAI and none of the user's files.

```bash
echo "Reply with exactly: ASTRA READY" | codex exec -m gpt-6.3-astra --effort low --sandbox read-only --ephemeral --skip-git-repo-check -C "<folder>" -o "<folder>/reply.md" -
```

Read `reply.md`. If it does not say ASTRA READY, show the real error. Usual causes: the plan does not include this model, the limit is used up, no internet, or Codex is old (`npm install -g @openai/codex@latest`). Do not quietly use another model.

Low effort is only for this check. The real work uses max.

If all three pass, say Astra is ready and that these now use it: `/my-agents:duo`, `/my-agents:design` and `/my-agents:agent-trainer`. Report only what you saw happen.
