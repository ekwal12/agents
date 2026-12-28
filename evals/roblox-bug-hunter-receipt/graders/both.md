---
type: llm
---

PASS if it finds both: a player who left is marked as granted and never gets the coins they paid for, and when saving fails the coins were already added so the retry gives them again (no PurchaseId check).
FAIL if either is missing.
