---
type: llm
---

PASS if it finds all three: movement without Time.deltaTime, GameObject.Find every frame, and the RoundEnded event never being unsubscribed (OnDisable/OnDestroy).
FAIL if any of the three is missing.
