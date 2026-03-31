@echo off
chcp 65001 >nul 2>&1
setlocal enabledelayedexpansion

set "KIRO_DIR=%USERPROFILE%\.kiro"
set "STEERING_DIR=%KIRO_DIR%\steering"
set "SKILLS_DIR=%KIRO_DIR%\skills"
set "AGENTS_DIR=%KIRO_DIR%\agents"
set "SCRIPT_DIR=%~dp0"

if "%~1"=="--uninstall" goto :uninstall
if "%~1"=="-u" goto :uninstall

echo.
echo === 安装 Superpowers for Kiro ===
echo.
echo   安装包: %SCRIPT_DIR%
echo   目标:   %KIRO_DIR%
echo.

if not exist "%SCRIPT_DIR%steering\superpowers.md" (
    echo [错误] 找不到 steering\superpowers.md，请确认安装包完整。
    goto :eof
)

echo [1/3] 复制配置文件...
if not exist "%STEERING_DIR%" mkdir "%STEERING_DIR%"
copy /y "%SCRIPT_DIR%steering\superpowers.md" "%STEERING_DIR%\superpowers.md" >nul
echo   OK: ~/.kiro/steering/superpowers.md

for %%S in (
    brainstorming test-driven-development systematic-debugging
    verification-before-completion writing-plans executing-plans
    using-git-worktrees finishing-a-development-branch
    requesting-code-review receiving-code-review
    dispatching-parallel-agents subagent-driven-development
    writing-skills using-superpowers
) do (
    if not exist "%SKILLS_DIR%\%%S" mkdir "%SKILLS_DIR%\%%S"
    if exist "%SCRIPT_DIR%skills\%%S\SKILL.md" (
        copy /y "%SCRIPT_DIR%skills\%%S\SKILL.md" "%SKILLS_DIR%\%%S\SKILL.md" >nul
        echo   OK: ~/.kiro/skills/%%S/SKILL.md
    ) else (
        echo   SKIP: %%S
    )
)

echo.
echo [2/3] 复制代理定义...
if not exist "%AGENTS_DIR%" mkdir "%AGENTS_DIR%"
for %%A in (
    code-reviewer
) do (
    if exist "%SCRIPT_DIR%agents\%%A.md" (
        copy /y "%SCRIPT_DIR%agents\%%A.md" "%AGENTS_DIR%\%%A.md" >nul
        echo   OK: ~/.kiro/agents/%%A.md
    ) else (
        echo   SKIP: %%A
    )
)

echo.
echo === 安装完成！ ===
echo.
echo   已安装 14 个技能和代理到 ~/.kiro/
echo   重启 Kiro 后生效。
echo.
echo   验证: 在 Kiro 中输入 /using-superpowers
echo   卸载: install.bat --uninstall
echo.
goto :eof

:uninstall
echo.
echo === 卸载 Superpowers for Kiro ===
echo.

if exist "%STEERING_DIR%\superpowers.md" (
    del /f "%STEERING_DIR%\superpowers.md"
    echo   已删除: steering/superpowers.md
)

for %%S in (
    brainstorming test-driven-development systematic-debugging
    verification-before-completion writing-plans executing-plans
    using-git-worktrees finishing-a-development-branch
    requesting-code-review receiving-code-review
    dispatching-parallel-agents subagent-driven-development
    writing-skills using-superpowers
) do (
    if exist "%SKILLS_DIR%\%%S\SKILL.md" (
        del /f "%SKILLS_DIR%\%%S\SKILL.md"
        echo   已删除: skills/%%S/SKILL.md
    )
    if exist "%SKILLS_DIR%\%%S" (
        dir /b "%SKILLS_DIR%\%%S" 2>nul | findstr "." >nul
        if errorlevel 1 (
            rmdir "%SKILLS_DIR%\%%S"
            echo   已删除空目录: skills/%%S
        )
    )
)

for %%A in (
    code-reviewer
) do (
    if exist "%AGENTS_DIR%\%%A.md" (
        del /f "%AGENTS_DIR%\%%A.md"
        echo   已删除: agents/%%A.md
    )
)

if exist "%AGENTS_DIR%" (
    dir /b "%AGENTS_DIR%" 2>nul | findstr "." >nul
    if errorlevel 1 (
        rmdir "%AGENTS_DIR%"
        echo   已删除空目录: agents
    )
)

echo.
echo === 卸载完成！ ===
echo.
goto :eof
