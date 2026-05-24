---
name: swarmui-development
description: Core SwarmUI server and extension development guidance. Use when modifying C#/.NET server code, WebAPI routes, Settings, Backends, Text2Image, built-in extensions, launch scripts, build flow, runtime bugs, recompilation behavior, or extension integration.
---

# SwarmUI Development

Guide for core SwarmUI work outside a single narrowly scoped frontend-only change.

## Repository Map

- `src/Core/`: startup, settings, web server, installation, and extension management.
- `src/WebAPI/`: API route implementations.
- `src/Backends/`: generation backend integrations.
- `src/Text2Image/`: model classes, parameters, and workflow generation.
- `src/BuiltinExtensions/`: built-in extensions and reliable examples for extension patterns.
- `src/Extensions/`: externally downloaded extensions; only modify when the task is explicitly about an extension there.
- `Data/`, `Models/`, `Output/`, `dlbackend/`: runtime/user data or downloaded upstream code; inspect only when needed and do not modify.

## Instructions

- Work from the repository root.
- Prefer existing SwarmUI helpers and FreneticUtilities helpers before adding new utilities.
- Follow AGENTS.md for syntax: explicit C# types, full braced blocks, XML docs on fields, and no `var`.
- Keep API contract changes paired with source-level documentation where the repo expects it; `docs/APIRoutes` is generated and should not be edited manually.
- For extensions, create a folder under `src/Extensions/<Name>/` with a root class inheriting `Extension`; the class file should match the class name.
- Register extension scripts in `ScriptFiles` and styles in `StyleSheetFiles` during `OnInit` or earlier.
- For extension-provided themes, add CSS to `OtherAssets` in `OnPreInit`, then call `Program.Web.RegisterTheme(...)` in `OnInit`.

## Gotchas

- SwarmUI is compiled; C# changes do not appear in a running app without a rebuild or dev launch by the developer.
- `launch-windows-dev.ps1` removes `src/bin/` and `src/obj/` before compiling; treat it as a human-run command.
- The local app output path is `src/bin/live_release`, including Debug builds in the Windows dev flow.
- The default local server is `http://localhost:7801`; runtime settings can override host and port.
- Extensions and dependencies can execute network calls or installers. Read code before trusting third-party automation.

## Validation

- Agents should not run builds or tests in this repo.
- Validate with static analysis, local reasoning, grep, and targeted file reads.
- Tell the developer which build or manual app flow they should run when the change needs runtime verification.
