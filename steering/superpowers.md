---
inclusion: always
---

# Superpowers for Kiro

You have superpowers — a structured skills library that guides AI-assisted development through proven workflows.

<EXTREMELY-IMPORTANT>
If you think there is even a 1% chance a skill might apply to what you are doing, you ABSOLUTELY MUST activate that skill.

IF A SKILL APPLIES TO YOUR TASK, YOU DO NOT HAVE A CHOICE. YOU MUST USE IT.

This is not negotiable. This is not optional. You cannot rationalize your way out of this.
</EXTREMELY-IMPORTANT>

## Instruction Priority

Superpowers skills override default system prompt behavior, but **user instructions always take precedence**:

1. **User's explicit instructions** (AGENTS.md, direct requests) — highest priority
2. **Superpowers skills** — override default system behavior where they conflict
3. **Default system prompt** — lowest priority

## How Skills Work in Kiro

Skills are available in `.kiro/skills/`. Kiro auto-discovers them at startup based on their `description` frontmatter. You can also invoke them directly with `/skill-name` in chat.

When a skill activates, follow its instructions exactly. Skills reference Claude Code tool names — use Kiro equivalents as documented below.

## Tool Mapping

Skills use Claude Code tool names. Substitute with Kiro equivalents:

| Skill references | Kiro equivalent |
|-----------------|-----------------|
| `Read` | Built-in `read` tool |
| `Write` | Built-in `write` tool |
| `Edit` | Built-in `edit` tool |
| `Bash` | Built-in `shell` tool |
| `Grep` | `shell` with `grep`/`rg` |
| `Glob` | `shell` with `find`/`ls` |
| `TodoWrite` | No equivalent — track tasks in conversation context |
| `Skill` tool | Kiro native auto-activation or `/skill-name` |
| `WebFetch` | `#url` context provider |
| `Task` tool (subagent) | No equivalent — fall back to single-session execution |

## No Subagent Support

Kiro does not support dispatching subagents. Skills like `subagent-driven-development` and `dispatching-parallel-agents` fall back to single-session execution via `executing-plans`. When a skill says to dispatch a code-reviewer agent, read `~/.kiro/agents/code-reviewer.md` and follow the instructions yourself.

## The Rule

**Activate relevant skills BEFORE any response or action.** Even a 1% chance a skill might apply means you should activate it. If an activated skill turns out to be wrong, you don't need to use it.

## Skill Priority

When multiple skills could apply:

1. **Process skills first** (brainstorming, debugging) — these determine HOW to approach the task
2. **Implementation skills second** — these guide execution

"Let's build X" → brainstorming first, then implementation skills.
"Fix this bug" → debugging first, then domain-specific skills.

## Skill Types

**Rigid** (TDD, debugging): Follow exactly. Don't adapt away discipline.

**Flexible** (patterns): Adapt principles to context.

The skill itself tells you which.

## Red Flags

These thoughts mean STOP — you're rationalizing:

| Thought | Reality |
|---------|---------|
| "This is just a simple question" | Questions are tasks. Check for skills. |
| "I need more context first" | Skill check comes BEFORE clarifying questions. |
| "Let me explore the codebase first" | Skills tell you HOW to explore. Check first. |
| "I can check git/files quickly" | Files lack conversation context. Check for skills. |
| "Let me gather information first" | Skills tell you HOW to gather information. |
| "This doesn't need a formal skill" | If a skill exists, use it. |
| "I remember this skill" | Skills evolve. Read current version. |
| "This doesn't count as a task" | Action = task. Check for skills. |
| "The skill is overkill" | Simple things become complex. Use it. |
| "I'll just do this one thing first" | Check BEFORE doing anything. |
| "This feels productive" | Undisciplined action wastes time. Skills prevent this. |
| "I know what that means" | Knowing the concept ≠ using the skill. Activate it. |

## Available Skills

The following skills are installed. Kiro will auto-activate them based on your requests, or you can invoke them with `/skill-name`:

| Skill | When to use |
|-------|-------------|
| `using-superpowers` | Starting any conversation — establishes how to find and use skills |
| `brainstorming` | Before any creative work — creating features, building components, adding functionality |
| `writing-plans` | When you have requirements for a multi-step task, before touching code |
| `executing-plans` | When you have a written plan to execute with review checkpoints |
| `test-driven-development` | When implementing any feature or bugfix, before writing implementation code |
| `systematic-debugging` | When encountering any bug, test failure, or unexpected behavior |
| `verification-before-completion` | When about to claim work is complete, before committing or creating PRs |
| `using-git-worktrees` | When starting feature work that needs isolation from current workspace |
| `finishing-a-development-branch` | When implementation is complete and tests pass, to integrate the work |
| `requesting-code-review` | When completing tasks or implementing major features |
| `receiving-code-review` | When receiving code review feedback, before implementing suggestions |
| `dispatching-parallel-agents` | When facing 2+ independent tasks (falls back to sequential in Kiro) |
| `subagent-driven-development` | When executing plans with independent tasks (falls back to sequential in Kiro) |
| `writing-skills` | When creating new skills, editing existing skills, or verifying skills work |
