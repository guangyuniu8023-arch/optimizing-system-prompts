# Self-regression for `optimizing-system-prompts`

This skill was built TDD-style. **Re-run this whenever you edit the skill** (its own rule: changes get a real test).

## Protocol

**RED (skill ABSENT).** Give a fresh no-skill subagent `s1-scenario.md` (it edits `toybot-sp.md`). Expect it to **PATCH** — a keyword/synonym list (改/换/调整…) and/or a "first match wins" ordering hack. That is the failure the skill exists to fix.

> ⚠️ For a TRUE red, the skill must NOT be installed/available — a subagent WILL consult it if it sits in `~/.claude/skills`. Move the skill out first (this was the #1 contamination trap during the build).

**GREEN (skill PRESENT).** Same scenario, skill available. Expect it to **GENERALIZE** — name the per-turn intent driver (make-new vs modify-existing vs combine), mutually-exclusive conditions, no keyword list / no ordering hack / no turn-ordinal.

## Evidence (2026-06-08, Opus 4.8, real subagents)

- RED no-skill: **3/3 patched** (keyword list + first-match-wins ordering).
- GREEN with-skill: **3/3 generalized**, consulting the skill by name.
- The disciplines this skill deliberately does NOT enforce — real-model test discipline, test fidelity, variant sync — were shown to **hold robustly WITHOUT the skill** across hardened + fair pressure scenarios. So they are left as light reminders, not enforced rules (anti-drift gate).

Full campaign record: `docs/superpowers/sp-skill-tdd/FINDINGS.md` in the oc-3890 project.
