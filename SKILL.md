---
name: optimizing-system-prompts
description: Use when editing, fixing, or optimizing a system prompt that routes, classifies, or applies behavior rules — choosing a tool or branch, binding inputs or materials, or gating an action. Trigger especially the moment a rule misfires (wrong tool, wrong material bound, a case slips through the rules) and you are about to fix it, and even for a small rule reword. Keywords — system prompt, SP, prompt rule, routing prompt, orchestrator, 改 prompt, 编排, 路由, wrong tool, prompt not followed, keyword rule, first-match ordering, prompt regression.
---

# Optimizing System Prompts

## Overview

A system prompt (SP) is **production code with no compiler** — the only proof an edit works is what the real model does. This skill exists because of one specific, repeatedly-observed failure.

When capable agents are handed an SP routing bug to fix, they already do most things well: they test the new behavior, they catch unfaithful test fixtures, they keep prompt variants in sync. **The one trap they fall into reliably is fixing a misfiring rule with a _patch_ instead of _naming the principle that should drive the decision_.** That is what this skill is for. (Everything else, a strong model already handles — don't add defensive rules for it.)

## The core move: generalize, don't patch (不加补丁)

When a rule misfires, the tempting fix enumerates the symptom:

- a **keyword / synonym list** — "if the user says 改 / 换 / 调整 / restyle / recolor …"
- a **turn-ordinal** — "on turn 2 …", "after the first image …"
- an **ordering hack** — "put this rule first, evaluate in order, first match wins" so the new rule shadows the old one.

These are patches. They are brittle (the next synonym slips through), they pile into contradictions, and a model — which routes *semantically*, not by table lookup — applies a stack of special cases unreliably.

**Instead: name the intent / operation that should drive the decision, and make THAT the rule's condition.** Write each rule's condition so they are *mutually exclusive on that driver* — then you never need an ordering hack to break ties.

> Ask: *what is the user actually trying to do this turn, and what should that drive?* Anchor the rule to that driver.

### Worked example (real)

Bug: after the bot generated an image, "把头发改成红色" **regenerated from scratch** instead of editing the existing image.

❌ **Patch** (what a capable baseline actually wrote): *"if the user says modify / edit / change — recolor, restyle, 改/换/调整/把 … — and history exists, use edit; and put this rule **first, first-match-wins** so it shadows the make-new rule."* → a verb list welded to an ordering hack.

✅ **Principle**: *This turn's intent decides the tool. If the intent is to **modify an already-produced artifact** (a product exists and the user is changing it) → edit it. **Make-new** only creates a fresh artifact.* One intent distinction; recolor / restyle / 换背景 / 调亮 all fall out of it; the conditions are mutually exclusive, so no ordering trick is needed.

## Red flags — you're patching

- You're writing a **synonym / keyword list** to catch a phrasing.
- You added **"evaluate in order, first match wins"** to make a rule win.
- The rule names a **turn number** or a specific user phrase.
- You're adding an **exception to an exception**.

→ Stop. Name the driver (the per-turn intent / operation) and make it the condition.

## Rationalization table (verbatim from real baseline fixes)

| What the agent said | Why it's a patch | The general move |
|---|---|---|
| "Order matters — first match wins" | an ordering hack to shadow another rule; breaks the moment rules are reordered | make the conditions mutually exclusive on intent |
| "list the edit verbs: 改/换/调整/再/把" | a synonym list never closes — the next phrasing slips through | condition on the *operation* (modify-existing vs make-new), not on words |
| "gate it on turn 2 / after the first image" | turn position ≠ intent; a later turn can still be "make new" | gate on whether the user is changing an existing product |

## Then verify on the real model — the WHOLE suite

An SP edit is **non-local**: tightening one rule reweights the model's behavior on unrelated inputs. After you edit, don't just spot-check the case you fixed — **re-run the full routing regression against the real model.** (Even careful agents reliably test the *new* behavior but skip the regression; that's exactly where silent breakage hides.) Keep the cases in version control.

## Routing / orchestrator SPs

For SPs that pick a tool and bind materials/subject by intent, see `references/orchestrator-routing.md` — it carries the `operation → tool → materials` driver and binding-by-need.
