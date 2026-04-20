# Learning-First Agent Skill

A portable skill making AI help you think more, not less.

This repo packages the same learning-first behavior for:

- Cursor
- Claude Code
- Codex

The goal is simple: keep your own reasoning engaged by default. The skill pushes agents to ask for your hypothesis, prefer hints before full solutions, keep changes small and reviewable, and explain tradeoffs and verification instead of only dumping output.

## Repo layout

This follows the portable pattern used by cross-agent skill setups:

- `.cursor/skills/learning-first-collaboration/` is the canonical skill
- `.claude/skills/` points to the same skill directory
- `.agents/skills/` points to the same skill directory
- `AGENTS.md`, `CLAUDE.md`, and `.cursor/rules/learning-first-collaboration.mdc` provide optional stronger shims when you want this behavior to apply by default

## Installation

Clone this repo somewhere stable on the machine you want to use:

```bash
git clone <your-remote-url> ~/agent-skills/learning-first-agent-skill
cd ~/agent-skills/learning-first-agent-skill
```

### Global install

This makes the skill available in all projects on that machine:

```bash
./scripts/install.sh global
```

That creates symlinks for:

- `~/.cursor/skills/learning-first-collaboration`
- `~/.claude/skills/learning-first-collaboration`
- `~/.agents/skills/learning-first-collaboration`

### Project install

This installs the skill into one specific repo:

```bash
./scripts/install.sh project /path/to/project
```

### Project install with stronger defaults

If you also want project-level instruction files and the Cursor always-apply rule:

```bash
./scripts/install.sh project /path/to/project --with-shims
```

That additionally links:

- `/path/to/project/AGENTS.md`
- `/path/to/project/CLAUDE.md`
- `/path/to/project/.cursor/rules/learning-first-collaboration.mdc`

### Overwriting existing links

If the target paths already exist and you want to replace them:

```bash
./scripts/install.sh global --force
./scripts/install.sh project /path/to/project --with-shims --force
```

## Using the skill

### Cursor

Cursor will discover the skill from `.cursor/skills`. If you want to invoke it explicitly, use the skill picker or slash command UI.

### Claude Code

Claude Code will discover the skill from `.claude/skills`. The project `CLAUDE.md` shim can make the learning-first behavior more persistent when installed with `--with-shims`.

### Codex

Codex will discover the skill from `.agents/skills`. The project `AGENTS.md` shim can make the learning-first behavior more persistent when installed with `--with-shims`.

## Uninstall

Remove a global install:

```bash
./scripts/uninstall.sh global
```

Remove a project install:

```bash
./scripts/uninstall.sh project /path/to/project
```

## Notes

- The canonical skill lives in one place to avoid drift.
- The install scripts use symlinks so edits in this repo immediately apply everywhere the skill is linked.
- This repo is initialized as its own git repository, but no commit is created automatically.
