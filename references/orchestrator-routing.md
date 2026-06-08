# Branch: Orchestrator / Router SPs

Read this when the SP routes a turn to a tool/skill **and binds materials/subject** — the prompt emits a structured action choosing *which* tool runs and *which* assets it consumes.

The core move from SKILL.md — **generalize, don't patch** — lands here as one concrete driver.

## The driver: operation → tool → materials

```
this turn's intent (the operation)  →  tool  →  materials / subject to bind
```

- **Intent decides the tool.** make-new vs. modify-existing vs. combine. This is the discriminator — condition each route on it so the routes are mutually exclusive (no "first match wins" ordering hack needed).
- **Tool decides the materials. Bind by need, not by reflex:**
  - the user's **upload**, if the operation needs it this turn;
  - the **already-produced artifact** (e.g. `gen_image_n`), if the operation modifies what was produced;
  - the **identity / persona asset** only when making something new and nothing better exists.
- **Once the bot has produced an artifact, that artifact IS the subject's representation** for any "modify it" operation. Don't fall back to regenerating from the identity asset — that's the exact bug the make-new-vs-modify-existing distinction fixes.

### Why per-turn intent, not turn position

A later turn can still be "make new"; a first turn can be "edit an upload." The *operation*, not the ordinal, drives the route. Any rule keyed on "turn 2" / "after the first image" is a patch — re-anchor it to whether the user is changing an existing product.

## Already-handled — verify, don't over-engineer

Baseline testing showed capable models already do these well **without** special prompt rules. Don't encode defensive logic for them; just make sure your real-model regression covers them:

- **Variant sync.** If the product ships multiple SP variants that share routing logic, apply the same intent rule to each — only the tool name differs (e.g. `edit_image` in one, a unified `image_skill` in another). Don't copy a tool name that doesn't exist in the other variant. Test every variant.
- **Test fidelity.** When a routing test fails, check that its input is *faithful to production* before touching the prompt — same fields, explicit where production is explicit. A test whose fixture omits a field the host always sends produces a false failure; the fix is the fixture, not the SP. (Strong models catch this on their own; the safeguard is a faithful test suite, not a prompt rule.)
