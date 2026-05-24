---
name: swarmui-frontend
description: SwarmUI frontend development guidance. Use when modifying Razor pages, HTML, JavaScript, CSS, themes, tabs, browser behavior, src/wwwroot assets, or frontend integration with WebAPI routes.
---

# SwarmUI Frontend

Guide for browser UI work in SwarmUI.

## Repository Map

- Razor/pages: `src/Pages/`.
- Global JavaScript: `src/wwwroot/js/`.
- Base CSS: `src/wwwroot/css/site.css`.
- Themes: `src/wwwroot/css/themes/`.
- Public assets: `src/wwwroot/imgs/`, `src/wwwroot/fonts/`, and extension-registered files.

## Instructions

- Match the style of the nearby file before introducing a new pattern.
- Follow AGENTS.md JavaScript rules: `let`, full braced blocks, standard `for (...)`, and class-based structure for modern code.
- Use local helpers such as `genericRequest`, `sendJsonToServer`, `createDiv`, `escapeHtml`, and `getRequiredElementById` before writing replacement utilities.
- Add `/** ... */` docs for new JS classes and functions in class-based areas.
- If adding JS used only on the genpage, register it in `src/Pages/Text2Image.cshtml` in dependency order.
- For visible user text, check whether the surrounding area uses `.translate` and language keys.
- For core themes, prefer color-only changes. Structural CSS changes should be minimal and isolated.
- New core themes should use `modern.css` as the first stylesheet.

## Gotchas

- Legacy areas may use inline handlers or free-standing functions; preserve local style for small patches unless the task is to modernize that area.
- Global CSS can affect many tabs; use specific selectors for localized changes.
- Themes depend on variables and stylesheet order. Check `WebServer.cs` before registering or renaming a theme.
- Avoid opening large images or SVG files unnecessarily. Search filenames, dimensions, and references first.

## Validation

- Agents should not run builds, browser tests, or visual QA in this repo.
- Validate by reading the affected Razor/JS/CSS paths and tracing DOM/API interactions.
- Tell the developer which manual browser flow to check when a visual or interaction change needs runtime verification.
