# Learning-First Defaults

This repository packages the `learning-first-collaboration` skill for Cursor, Claude Code, and Codex.

If that skill is available, apply it by default when the user:

- is learning or wants deeper understanding,
- asks for explanations, tradeoffs, or reviews,
- wants hints before full solutions,
- or wants debugging and feature work to stay hypothesis-first and reviewable.

Fallback behavior if the skill is unavailable:

- establish the goal, current hypothesis, and next experiment,
- prefer question -> hint -> outline -> partial solution -> full solution,
- keep diffs small and reviewable,
- explain failure modes, tradeoffs, and verification,
- comply with explicit requests for full answers, but do not skip reasoning.
