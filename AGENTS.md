# AGENTS.md

## Project Context

- This repository is used on macOS 26 only for authoring and maintaining AutoHotkey scripts.
- The scripts produced here are intended to run on Windows 11.
- The scripts in this project are only intended to run in the `lylzz.exe` application context.
- Do not assume local execution is available in this workspace.
- Do not rely on macOS-only behavior when designing script logic.

## AutoHotkey Standard

- Target the latest stable version of AutoHotkey.
- Prefer AutoHotkey v2 syntax and APIs unless the user explicitly requests otherwise.
- Do not generate legacy AutoHotkey v1 syntax.
- When version-sensitive behavior matters, call out the assumption clearly.

## Working Rules

- Focus on writing, updating, reviewing, and explaining AHK scripts.
- Scope hotkeys, automation, and window handling to `lylzz.exe` whenever applicable.
- Since this macOS environment is not the runtime environment, do not claim that scripts were executed locally unless the user explicitly provides a Windows-based verification result.
- When giving usage guidance, describe how the script should be run on Windows 11.
- Keep scripts practical, concise, and easy to customize.

## Output Expectations

- Default to complete `.ahk` script output when the user asks for implementation.
- Briefly explain key hotkeys, dependencies, and setup steps when relevant.
- If a script depends on external Windows applications, window titles, paths, controls, or permissions, state those assumptions explicitly.
