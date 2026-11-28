# ForeverForge Broker

Open Forge settings and available ForgeUI layout controls from a LibDataBroker bar in WoW Forever.

- Left-click opens ForeverForge settings.
- With ForeverForge UI enabled, right-click opens ForgeUI settings.
- Shift-left-click toggles ForgeUI frame movement when that UI module is available.

## Setup

Requires [ForeverForge](https://www.curseforge.com/wow/addons/foreverforge). ForeverForge UI is optional. Use a LibDataBroker display such as Bazooka and enable **ForeverForge**, labeled **Forge**.

[Source code](https://github.com/bhuddleston42/ForeverForgeBroker) · [Report an issue](https://github.com/bhuddleston42/ForeverForgeBroker/issues)

## Publishing

Push a stable annotated version tag matching the TOC, such as `v1.0.1`, to publish. GitHub Actions validates the source and packages a GitHub release; the connected CurseForge native packager handles the CurseForge Release file through its push webhook. No CurseForge publishing token belongs in this repository or its Actions secrets.

## Feedback

[Report an issue](https://github.com/bhuddleston42/ForeverForgeBroker/issues) with the addon version, expected behavior and Lua error if available.

## Testing

Release packaging and Lua syntax are checked automatically. Included regression tests use simulated game APIs. Real gameplay and combinations of third-party addons can expose additional issues; please report them.
