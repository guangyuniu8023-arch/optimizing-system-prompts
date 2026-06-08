# optimizing-system-prompts

A coding-agent **skill** that instills one hard-won discipline whenever you edit an LLM **system prompt** — especially an orchestrator / router prompt that picks a tool and binds inputs/materials:

> **Generalize, don't patch.**

When a routing rule misfires, the tempting fix enumerates the symptom — a keyword/synonym list, a turn-ordinal ("on turn 2…"), or a "first match wins" ordering hack. Those are *patches*: brittle, they pile into contradictions, and a model that routes *semantically* applies a stack of special cases unreliably. This skill makes the agent **name the per-turn intent that should drive the decision** and condition on that instead.

It was built **test-first** (see [How it was built](#how-it-was-built)) and deliberately enforces *only* the one thing a capable model reliably gets wrong — nothing it already handles.

---

## Install

### ⚡ One-click — `skills` CLI (Claude Code, Codex, Cursor, …)

Uses [vercel-labs/skills](https://github.com/vercel-labs/skills):

```bash
npx skills add guangyuniu8023-arch/optimizing-system-prompts
```

- add `-g` to install globally for your user
- add `-a '*'` to install into **every** detected agent
- add `--copy` to copy files instead of symlinking

### One-liner (no Node required)

```bash
curl -fsSL https://raw.githubusercontent.com/guangyuniu8023-arch/optimizing-system-prompts/main/install.sh | bash
```

Installs into `~/.claude/skills/` (Claude Code) or `~/.agents/skills/` (Codex & others), auto-detected. Override with `CLAUDE_SKILLS_DIR=/path bash`.

### Manual (git clone)

```bash
# Claude Code
git clone https://github.com/guangyuniu8023-arch/optimizing-system-prompts.git \
  ~/.claude/skills/optimizing-system-prompts

# Codex / other agents that read ~/.agents/skills
git clone https://github.com/guangyuniu8023-arch/optimizing-system-prompts.git \
  ~/.agents/skills/optimizing-system-prompts
```

Restart the agent (or reload skills) afterward. The skill **auto-triggers** the moment you ask to edit, fix, or optimize a system prompt / routing rule — you don't invoke it manually.

---

## What it does

**Bug:** after the bot generated an image, "把头发改成红色" (recolor) *regenerated from scratch* instead of editing the existing image.

❌ **Patch** (what a capable model writes by default):
> *"if the user says modify/edit/change — recolor, restyle, 改/换/调整… — and history exists, use edit; put this rule **first, first-match-wins** so it shadows the make-new rule."* → a verb list welded to an ordering hack.

✅ **Principle** (what the skill produces):
> *This turn's intent decides the tool. Modify an already-produced artifact → edit it. Make-new only creates fresh.* One intent distinction; recolor / restyle / 换背景 all fall out of it; conditions are mutually exclusive, so no ordering trick is needed.

### Red flags it teaches you to catch
- writing a **synonym / keyword list** to catch a phrasing
- adding **"evaluate in order, first match wins"** to make a rule win
- a rule that names a **turn number** or a specific user phrase
- an **exception to an exception**

→ Stop. Name the driver (the per-turn intent / operation) and make it the condition.

For orchestrator/router prompts that bind materials, it adds the `operation → tool → materials` driver and "bind by need" — see [`references/orchestrator-routing.md`](references/orchestrator-routing.md).

---

## How it was built

TDD, via the superpowers `writing-skills` Iron Law (*no skill without a failing test first*):

- **RED** — no-skill baseline agents fixing a routing bug **patched 3/3** (keyword list + first-match-ordering).
- **GREEN** — with the skill installed, the same agents **generalized 3/3**, citing the skill and avoiding every patch.
- Other candidate disciplines (real-model test discipline, test fidelity, variant sync) were shown to **hold robustly without any skill** under hardened, pressure-stacked scenarios — so they are left as light reminders, not enforced rules (no unbacked content ships).

[`tests/`](tests/) is the skill's own regression — re-run it whenever you edit the skill.

---

## License

MIT — see [LICENSE](LICENSE).
