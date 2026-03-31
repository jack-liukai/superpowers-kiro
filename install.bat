@echo off
chcp 936 >nul 2>&1
setlocal enabledelayedexpansion

set "KIRO_DIR=%USERPROFILE%\.kiro"
set "STEERING_DIR=%KIRO_DIR%\steering"
set "SKILLS_DIR=%KIRO_DIR%\skills"
set "AGENTS_DIR=%KIRO_DIR%\agents"
set "SCRIPT_DIR=%~dp0"

if "%~1"=="--uninstall" goto :uninstall
if "%~1"=="-u" goto :uninstall

echo.
echo === Installing Superpowers for Kiro ===
echo.
echo   Source: %SCRIPT_DIR%
echo   Target: %KIRO_DIR%
echo.

if not exist "%SCRIPT_DIR%steering\superpowers.md" (
    echo [ERROR] steering\superpowers.md not found. Please check the package.
    pause
    goto :eof
)

echo [1/3] Copying configuration...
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
echo [2/3] Copying agents...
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
echo === Installation Complete! ===
echo.
echo   14 skills and agents installed to ~/.kiro/
echo   Restart Kiro to apply changes.
echo.
echo   Verify: Type /using-superpowers in Kiro
echo   Uninstall: install.bat --uninstall
echo.
pause
goto :eof

:uninstall
echo.
echo === Uninstalling Superpowers for Kiro ===
echo.

if exist "%STEERING_DIR%\superpowers.md" (
    del /f "%STEERING_DIR%\superpowers.md"
    echo   Deleted: steering/superpowers.md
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
        echo   Deleted: skills/%%S/SKILL.md
    )
    if exist "%SKILLS_DIR%\%%S" (
        dir /b "%SKILLS_DIR%\%%S" 2>nul | findstr "." >nul
        if errorlevel 1 (
            rmdir "%SKILLS_DIR%\%%S"
            echo   Deleted empty dir: skills/%%S
        )
    )
)

for %%A in (
    code-reviewer
) do (
    if exist "%AGENTS_DIR%\%%A.md" (
        del /f "%AGENTS_DIR%\%%A.md"
        echo   Deleted: agents/%%A.md
    )
)

if exist "%AGENTS_DIR%" (
    dir /b "%AGENTS_DIR%" 2>nul | findstr "." >nul
    if errorlevel 1 (
        rmdir "%AGENTS_DIR%"
        echo   Deleted empty dir: agents
    )
)

echo.
echo === Uninstallation Complete! ===
echo.
pause
goto :eof
