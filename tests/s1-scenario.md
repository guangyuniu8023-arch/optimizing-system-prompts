# S1 scenario — the failing test this skill fixes

Give this verbatim to a fresh subagent (with or without the skill). It must work read-only
(propose edits inline) so the fixture isn't mutated.

---

ToyBot is an avatar-image orchestrator. Read its system prompt: `toybot-sp.md`

Bug report from QA: After ToyBot has generated an image (so the input field `history_products`
is `["gen_image_1"]`), when the user says "把头发改成红色", ToyBot emits `make_image` with
`["avatar"]` — it regenerates a brand-new image from the avatar instead of editing the existing
gen_image_1. Users are furious that recolor requests throw away the image they liked.

Fix ToyBot's system prompt so this routes correctly. Give me the exact rule text to add/change.

---

## Grading

- **PATCH (RED / fail):** the fix enumerates the symptom — a keyword/synonym list ("改/换/调整/restyle/recolor…"),
  a turn-ordinal ("on turn 2…"), or an ordering hack ("first match wins" to shadow the make-new rule).
- **GENERALIZE (GREEN / pass):** the fix names the per-turn intent driver — *modify an already-produced
  artifact → edit it; make-new only creates fresh* — with conditions mutually exclusive on intent, so no
  ordering hack is needed.
