# Test log

2026-12-28, opus, sonnet judge
- Hard cases added for 9 agents. test-runner has none yet: it needs commands, and the test machine had no sandbox. bug-verifier is only tested by reading, for the same reason.
- designer: effort high -> medium. Score 1.00 -> 1.00 (2 runs each), time about 227s -> 140s, cost about $0.85 -> $0.57. Pages compared by eye, no loss. Kept.
- ai-spotter: effort high -> medium. Core 1.00 (3 runs each), holdout 1.00. The fake-casual case went from about 46s to 28s. Kept.
- code-checker: "look for hidden errors" idea from other review agents. It already passed that case, so nothing was added.
- Two apparent failures were the judge hitting the usage limit, not wrong answers. They passed when graded again.
