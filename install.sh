#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
KIRO_DIR="$HOME/.kiro"
STEERING_DIR="$KIRO_DIR/steering"
SKILLS_DIR="$KIRO_DIR/skills"
AGENTS_DIR="$KIRO_DIR/agents"

if [[ "${1:-}" == "--uninstall" || "${1:-}" == "-u" ]]; then
    echo ""
    echo "=== 卸载 Superpowers for Kiro ==="
    echo ""

    rm -f "$STEERING_DIR/superpowers.md"
    echo "  已删除: steering/superpowers.md"

    SKILLS=(brainstorming test-driven-development systematic-debugging verification-before-completion
        writing-plans executing-plans using-git-worktrees finishing-a-development-branch
        requesting-code-review receiving-code-review dispatching-parallel-agents
        subagent-driven-development writing-skills using-superpowers)

    for skill in "${SKILLS[@]}"; do
        rm -f "$SKILLS_DIR/$skill/SKILL.md"
        rmdir "$SKILLS_DIR/$skill" 2>/dev/null || true
    done
    echo "  已删除: 14 个技能文件"

    AGENTS=(code-reviewer)
    for agent in "${AGENTS[@]}"; do
        rm -f "$AGENTS_DIR/$agent.md"
    done
    rmdir "$AGENTS_DIR" 2>/dev/null || true
    echo "  已删除: 代理文件"

    echo ""
    echo "=== 卸载完成！ ==="
    echo ""
    exit 0
fi

echo ""
echo "=== 安装 Superpowers for Kiro ==="
echo ""
echo "  安装包: $SCRIPT_DIR"
echo "  目标:   $KIRO_DIR"
echo ""

if [[ ! -f "$SCRIPT_DIR/steering/superpowers.md" ]]; then
    echo "[错误] 找不到 steering/superpowers.md，请确认安装包完整。"
    exit 1
fi

echo "[1/3] 复制配置文件..."
mkdir -p "$STEERING_DIR" "$SKILLS_DIR" "$AGENTS_DIR"
cp "$SCRIPT_DIR/steering/superpowers.md" "$STEERING_DIR/superpowers.md"
echo "  OK: ~/.kiro/steering/superpowers.md"

SKILLS=(brainstorming test-driven-development systematic-debugging verification-before-completion
    writing-plans executing-plans using-git-worktrees finishing-a-development-branch
    requesting-code-review receiving-code-review dispatching-parallel-agents
    subagent-driven-development writing-skills using-superpowers)

for skill in "${SKILLS[@]}"; do
    mkdir -p "$SKILLS_DIR/$skill"
    if [[ -f "$SCRIPT_DIR/skills/$skill/SKILL.md" ]]; then
        cp "$SCRIPT_DIR/skills/$skill/SKILL.md" "$SKILLS_DIR/$skill/SKILL.md"
        echo "  OK: ~/.kiro/skills/$skill/SKILL.md"
    else
        echo "  SKIP: $skill"
    fi
done

echo ""
echo "[2/3] 复制代理定义..."
AGENTS=(code-reviewer)
for agent in "${AGENTS[@]}"; do
    if [[ -f "$SCRIPT_DIR/agents/$agent.md" ]]; then
        cp "$SCRIPT_DIR/agents/$agent.md" "$AGENTS_DIR/$agent.md"
        echo "  OK: ~/.kiro/agents/$agent.md"
    else
        echo "  SKIP: $agent"
    fi
done

echo ""
echo "[3/3] 安装完成！"
echo ""
echo "=== 安装完成！ ==="
echo ""
echo "  已安装 14 个技能和代理到 ~/.kiro/"
echo "  重启 Kiro 后生效。"
echo ""
echo "  验证: 在 Kiro 中输入 /using-superpowers"
echo "  卸载: ./install.sh --uninstall"
echo ""
