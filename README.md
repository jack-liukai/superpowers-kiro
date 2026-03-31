# Superpowers for Kiro

[English](./README_EN.md) | 简体中文

将 [Superpowers](https://github.com/obra/superpowers) 技能库适配到 [Kiro IDE](https://kiro.dev/)，为 Kiro 提供结构化的 AI 辅助开发工作流。

## ✨ 这是什么

Superpowers 是一套经过验证的 AI 编码工作流技能库，包含 14 个核心技能，覆盖从需求设计、代码实现、测试、调试到代码审查的完整开发流程。

本包将 Superpowers 适配到 Kiro IDE：

- **Steering 引导**：每次对话自动加载核心引导规则
- **技能适配层**：14 个技能文件，Kiro 原生自动发现和激活
- **工具映射**：Claude Code 工具名映射为 Kiro 等价工具

## 📋 前置条件

- [Kiro IDE](https://kiro.dev/downloads/) 已安装
- Windows: CMD 命令提示符
- Mac/Linux: Bash

## 🚀 安装

### Windows

```cmd
:: 1. 解压安装包到任意目录
::    例如解压到: D:\tools\superpowers-kiro

:: 2. 执行：
cd /d D:\tools\superpowers-kiro
install.bat
```

### Mac / Linux

```bash
# 1. 解压安装包到任意目录
#    例如解压到: ~/tools/superpowers-kiro

# 2. 执行安装脚本
cd ~/tools/superpowers-kiro
chmod +x install.sh
./install.sh
```

### 安装过程

脚本会自动完成：

1. **复制 Steering 引导文件** → `~/.kiro/steering/superpowers.md`
2. **复制 14 个技能适配层** → `~/.kiro/skills/*/SKILL.md`
3. **复制代理定义文件** → `~/.kiro/agents/code-reviewer.md`

### 验证安装

重启 Kiro，在聊天中输入 `/using-superpowers`，如果能激活该技能，说明安装成功。

## 📖 使用方法

### 自动激活

Kiro 会根据你的请求自动匹配技能描述并激活：

| 你说的话 | 自动激活的技能 |
|---------|--------------|
| "帮我设计一个新功能" | brainstorming |
| "这个测试失败了" | systematic-debugging |
| "帮我实现这个需求" | test-driven-development |
| "功能做完了" | verification-before-completion |
| "帮我写个实施计划" | writing-plans |

### 手动激活

在聊天输入框中输入 `/` 可以看到所有可用技能：

```
/brainstorming                   - 头脑风暴，设计阶段
/test-driven-development         - TDD 红绿重构
/systematic-debugging            - 系统化调试
/verification-before-completion  - 完成前验证
/writing-plans                   - 编写实施计划
/executing-plans                 - 执行实施计划
/using-git-worktrees             - Git 工作树隔离
/finishing-a-development-branch  - 完成开发分支
/requesting-code-review          - 请求代码审查
/receiving-code-review           - 接收代码审查
/dispatching-parallel-agents     - 并行任务调度
/subagent-driven-development     - 子代理驱动开发
/writing-skills                  - 编写新技能
/using-superpowers               - 技能系统说明
```

### 典型工作流

**开发新功能：**

```
你：我想给项目添加用户认证功能
```

Kiro 自动引导：

1. **brainstorming** → 澄清需求、提出方案、确认设计
2. **writing-plans** → 拆分为细粒度实施任务
3. **executing-plans** → 逐任务执行，带检查点
4. **test-driven-development** → 先写测试再写代码
5. **verification-before-completion** → 完成前验证
6. **finishing-a-development-branch** → 合并/PR/清理

**修复 Bug：**

```
你：登录页面点击提交后白屏了
```

Kiro 自动激活 systematic-debugging，引导系统性排查根因。

## 🎯 技能列表

### 流程技能

| 技能 | 说明 |
|------|------|
| brainstorming | 编码前先设计，一次问一个问题，提出2-3方案 |
| writing-plans | 为工程师编写2-5分钟的细粒度实施任务 |
| executing-plans | 加载计划、逐批执行、人工检查点 |
| finishing-a-development-branch | 验证测试 → 合并/PR/保持/丢弃 |

### 纪律技能

| 技能 | 说明 |
|------|------|
| test-driven-development | RED-GREEN-REFACTOR，先测后码 |
| systematic-debugging | 4阶段根因分析，不修复不调查 |
| verification-before-completion | 没有验证证据 = 不能声明完成 |

### 协作技能

| 技能 | 说明 |
|------|------|
| requesting-code-review | 完成任务后请求代码审查 |
| receiving-code-review | 技术评估反馈，而非盲目实现 |
| dispatching-parallel-agents | 独立问题并行调查（Kiro 回退为顺序执行） |
| subagent-driven-development | 每任务两阶段审查（Kiro 回退为顺序执行） |

### 工具技能

| 技能 | 说明 |
|------|------|
| using-git-worktrees | Git 工作树隔离开发 |
| writing-skills | 编写新技能的方法论 |

### 元技能

| 技能 | 说明 |
|------|------|
| using-superpowers | 技能系统入口，确保 AI 使用技能 |

## ⚙️ Kiro 适配说明

### 工具映射

| 技能引用 | Kiro 等价物 |
|---------|-----------|
| `Read` | 内置 `read` 工具 |
| `Write` | 内置 `write` 工具 |
| `Edit` | 内置 `edit` 工具 |
| `Bash` | 内置 `shell` 工具 |
| `TodoWrite` | 无等价物，在对话上下文中追踪任务 |
| `Skill` 工具 | Kiro 原生自动激活 或 `/skill-name` |
| `Task` 工具（子代理） | 无等价物，回退到单会话执行 |

### 已知限制

1. **无子代理支持**：Kiro 没有子代理调度工具。`subagent-driven-development` 和 `dispatching-parallel-agents` 回退到单会话顺序执行。
2. **无 TodoWrite**：回退到对话上下文中维护任务状态。
3. **无可视化伴侣**：`brainstorming` 的浏览器可视化不可用，自动回退到纯文本。

## 📁 目录结构

### 安装包目录结构

```
superpowers-kiro/
├── install.bat              # Windows 安装脚本（CMD，需管理员权限）
├── install.sh               # Mac/Linux 安装脚本
├── README.md                # 本文件
├── steering/
│   └── superpowers.md       # 全局引导（inclusion: always）
├── skills/                  # 14 个技能适配层（完整内容嵌入）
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
└── agents/                  # 代理定义
    └── code-reviewer.md
```

### 安装后 `~/.kiro/` 目录结构

```
~/.kiro/
├── steering/
│   └── superpowers.md       # 引导文件（副本）
├── skills/
│   └── */SKILL.md           # 14 个技能（副本）
└── agents/
    └── code-reviewer.md     # 代理定义（副本）
```

## 🗑️ 卸载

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

## 🔄 更新

1. 下载新版本安装包
2. 解压覆盖旧版本
3. 重新运行安装脚本

## 🎨 自定义

### 修改引导行为

编辑 `~/.kiro/steering/superpowers.md`。

### 添加项目特定技能

在项目的 `.kiro/skills/` 目录下创建新技能：

```bash
mkdir -p .kiro/skills/my-skill
```

创建 `.kiro/skills/my-skill/SKILL.md`：

```markdown
---
name: my-skill
description: 描述何时使用这个技能
---

# My Custom Skill

你的技能内容...
```

项目级技能优先级高于全局技能。

## 🔧 故障排查

### 技能未自动激活

1. 确认 `~/.kiro/skills/` 下有对应目录和 `SKILL.md`
2. 尝试手动输入 `/skill-name` 激活

### Steering 未加载

1. 确认 `~/.kiro/steering/superpowers.md` 存在
2. 检查文件开头是否有 `--- inclusion: always ---`

## 🙏 致谢

- [Superpowers](https://github.com/obra/superpowers) by Jesse Vincent
- [Kiro](https://kiro.dev/) by AWS
- [Agent Skills](https://agentskills.io) 开放标准

## 📄 License

MIT License - 详见 [LICENSE](./LICENSE) 文件
