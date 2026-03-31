# Superpowers for Kiro

English | [简体中文](./README_CN.md)

Adapts the [Superpowers](https://github.com/obra/superpowers) skills library to [Kiro IDE](https://kiro.dev/), providing structured AI-assisted development workflows for Kiro.

## ✨ What is This

Superpowers is a proven AI coding workflow skills library containing 14 core skills that cover the complete development process from requirements design, code implementation, testing, debugging to code review.

This package adapts Superpowers to Kiro IDE:

- **Steering Guidance**: Automatically loads core guidance rules in every conversation
- **Skills Adaptation Layer**: 14 skill files with native Kiro auto-discovery and activation
- **Tool Mapping**: Claude Code tool names mapped to Kiro equivalents

## 📋 Prerequisites

- [Kiro IDE](https://kiro.dev/downloads/) installed
- Windows: CMD Command Prompt
- Mac/Linux: Bash

## 🚀 Installation

### Windows

```cmd
:: 1. Extract the package to any directory
::    For example: D:\tools\superpowers-kiro

:: 2. Run:
cd /d D:\tools\superpowers-kiro
install.bat
```

### Mac / Linux

```bash
# 1. Extract the package to any directory
#    For example: ~/tools/superpowers-kiro

# 2. Run the installation script
cd ~/tools/superpowers-kiro
chmod +x install.sh
./install.sh
```

### Installation Process

The script will automatically:

1. **Copy Steering guidance file** → `~/.kiro/steering/superpowers.md`
2. **Copy 14 skill adaptation layers** → `~/.kiro/skills/*/SKILL.md`
3. **Copy agent definition file** → `~/.kiro/agents/code-reviewer.md`

### Verify Installation

Restart Kiro, type `/using-superpowers` in chat. If the skill activates, installation was successful.

## 📖 Usage

### Auto-Activation

Kiro will automatically match and activate skills based on your requests:

| What You Say | Auto-Activated Skill |
|-------------|---------------------|
| "Help me design a new feature" | brainstorming |
| "This test is failing" | systematic-debugging |
| "Help me implement this requirement" | test-driven-development |
| "The feature is done" | verification-before-completion |
| "Help me write an implementation plan" | writing-plans |

### Manual Activation

Type `/` in the chat input to see all available skills:

```
/brainstorming                   - Brainstorming, design phase
/test-driven-development         - TDD red-green-refactor
/systematic-debugging            - Systematic debugging
/verification-before-completion  - Verification before completion
/writing-plans                   - Write implementation plans
/executing-plans                 - Execute implementation plans
/using-git-worktrees             - Git worktree isolation
/finishing-a-development-branch  - Finish development branch
/requesting-code-review          - Request code review
/receiving-code-review           - Receive code review
/dispatching-parallel-agents     - Parallel task dispatch
/subagent-driven-development     - Subagent-driven development
/writing-skills                  - Write new skills
/using-superpowers               - Skill system instructions
```

### Typical Workflows

**Developing a New Feature:**

```
You: I want to add user authentication to the project
```

Kiro automatically guides through:

1. **brainstorming** → Clarify requirements, propose solutions, confirm design
2. **writing-plans** → Break down into fine-grained implementation tasks
3. **executing-plans** → Execute tasks one by one with checkpoints
4. **test-driven-development** → Write tests before code
5. **verification-before-completion** → Verify before completion
6. **finishing-a-development-branch** → Merge/PR/cleanup

**Fixing a Bug:**

```
You: The login page goes blank after clicking submit
```

Kiro automatically activates systematic-debugging to guide systematic root cause analysis.

## 🎯 Skills List

### Process Skills

| Skill | Description |
|-------|-------------|
| brainstorming | Design before coding, ask one question at a time, propose 2-3 solutions |
| writing-plans | Write fine-grained implementation tasks for engineers (2-5 minutes each) |
| executing-plans | Load plan, execute in batches, manual checkpoints |
| finishing-a-development-branch | Verify tests → merge/PR/keep/discard |

### Discipline Skills

| Skill | Description |
|-------|-------------|
| test-driven-development | RED-GREEN-REFACTOR, tests before code |
| systematic-debugging | 4-stage root cause analysis, don't fix without investigation |
| verification-before-completion | No verification evidence = cannot claim completion |

### Collaboration Skills

| Skill | Description |
|-------|-------------|
| requesting-code-review | Request code review after completing tasks |
| receiving-code-review | Technical evaluation of feedback, not blind implementation |
| dispatching-parallel-agents | Independent problems investigated in parallel (falls back to sequential in Kiro) |
| subagent-driven-development | Two-stage review per task (falls back to sequential in Kiro) |

### Tool Skills

| Skill | Description |
|-------|-------------|
| using-git-worktrees | Git worktree isolation for development |
| writing-skills | Methodology for writing new skills |

### Meta Skills

| Skill | Description |
|-------|-------------|
| using-superpowers | Skill system entry point, ensures AI uses skills |

## ⚙️ Kiro Adaptation Notes

### Tool Mapping

| Skill Reference | Kiro Equivalent |
|----------------|-----------------|
| `Read` | Built-in `read` tool |
| `Write` | Built-in `write` tool |
| `Edit` | Built-in `edit` tool |
| `Bash` | Built-in `shell` tool |
| `TodoWrite` | No equivalent, track tasks in conversation context |
| `Skill` tool | Kiro native auto-activation or `/skill-name` |
| `Task` tool (subagent) | No equivalent, falls back to single-session execution |

### Known Limitations

1. **No subagent support**: Kiro doesn't have subagent dispatch tools. `subagent-driven-development` and `dispatching-parallel-agents` fall back to single-session sequential execution.
2. **No TodoWrite**: Falls back to maintaining task state in conversation context.
3. **No visual companion**: `brainstorming` browser visualization unavailable, automatically falls back to plain text.

## 📁 Directory Structure

### Package Directory Structure

```
superpowers-kiro/
├── install.bat              # Windows installation script (CMD, requires admin)
├── install.sh               # Mac/Linux installation script
├── README.md                # This file
├── steering/
│   └── superpowers.md       # Global guidance (inclusion: always)
├── skills/                  # 14 skill adaptation layers (full content embedded)
│   ├── brainstorming/SKILL.md
│   ├── test-driven-development/SKILL.md
│   ├── systematic-debugging/SKILL.md
│   ├── verification-before-completion/SKILL.md
│   ├── writing-plans/SKILL.md
│   ├── executing-plans/SKILL.md
│   ├── using-git-worktrees/SKILL.md
│   ├── finishing-a-development-branch/SKILL.md
│   ├── requesting-code-review/SKILL.md
│   ├── receiving-code-review/SKILL.md
│   ├── dispatching-parallel-agents/SKILL.md
│   ├── subagent-driven-development/SKILL.md
│   ├── writing-skills/SKILL.md
│   └── using-superpowers/SKILL.md
└── agents/                  # Agent definitions
    └── code-reviewer.md
```

### Post-Installation `~/.kiro/` Directory Structure

```
~/.kiro/
├── steering/
│   └── superpowers.md       # Guidance file (copy)
├── skills/
│   └── */SKILL.md           # 14 skills (copies)
└── agents/
    └── code-reviewer.md     # Agent definition (copy)
```

## 🗑️ Uninstallation

### Windows

```cmd
cd /d D:\tools\superpowers-kiro
install.bat --uninstall
```

### Mac / Linux

```bash
cd ~/tools/superpowers-kiro
./install.sh --uninstall
```

## 🔄 Updates

1. Download the new version package
2. Extract and overwrite the old version
3. Re-run the installation script

## 🎨 Customization

### Modifying Guidance Behavior

Edit `~/.kiro/steering/superpowers.md`.

### Adding Project-Specific Skills

Create new skills in your project's `.kiro/skills/` directory:

```bash
mkdir -p .kiro/skills/my-skill
```

Create `.kiro/skills/my-skill/SKILL.md`:

```markdown
---
name: my-skill
description: When to use this skill
---

# My Custom Skill

Your skill content...
```

Project-level skills take precedence over global skills.

## 🔧 Troubleshooting

### Skills Not Auto-Activating

1. Confirm the corresponding directory and `SKILL.md` exist under `~/.kiro/skills/`
2. Try manually activating with `/skill-name`

### Steering Not Loading

1. Confirm `~/.kiro/steering/superpowers.md` exists
2. Check if the file starts with `--- inclusion: always ---`

## 🙏 Acknowledgments

- [Superpowers](https://github.com/obra/superpowers) by Jesse Vincent
- [Kiro](https://kiro.dev/) by AWS
- [Agent Skills](https://agentskills.io) open standard

## 📄 License

MIT License - See [LICENSE](./LICENSE) file for details
