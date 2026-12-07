---
name: c-to-rust-for-dummies-design
description: Apply the locked C to Rust For Dummies (클래식 Wiley 인쇄판) design environment tokens, anti-slop guardrails, and platform contracts when building or modifying UI and 3D scenes in this repository.
---

# C to Rust For Dummies Design Environment Skill

Use this project-specific design environment for every UI or 3D change in **C to Rust For Dummies**.

## Locked Identity
- **Direction**: 클래식 Wiley 인쇄판 (`wiley-classic-print`)
- **Metaphor**: 서점에서 펼치는 정통 Wiley For Dummies 종이책 원서
- **Key Accent**: `#FFD200` (Light) / `#F2C800` (Dark)
- **Source of Truth**: `.design-env/tokens.json` + `DESIGN.md`

## Platform Consumption Rules
- **Web**: Import `.design-env/generated/web/tokens.css` (and `tailwind-theme.css` when using Tailwind v4). Never hardcode hex values or `transition: all`.

## Explicitly Rejected Patterns
- Do NOT introduce `purple-gradients`.
- Do NOT introduce `nested-cards`.
- Do NOT introduce `decorative-badges`.
- Do NOT introduce `heavy-drop-shadows`.
- Do NOT introduce `fixed-font-sizes`.
- Do NOT introduce `excessive-3d-neon-bloom`.
- Do NOT introduce `decorative-step-numbers`.
- Do NOT introduce `cream-terracotta-cliche`.

## Mandatory Verification Before Finishing UI/3D Changes
1. Run `design-workbench sync-check --project .` to verify `DESIGN.md` matches `.design-env/tokens.json`.
2. Run `design-workbench lint --project .` and resolve all hard-blocking errors.
3. If a legitimate exception is required, record `{ "ruleId", "path", "reason" }` in `.design-env/allowlist.json` and prune unused entries.
