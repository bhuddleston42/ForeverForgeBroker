# ForeverForge Broker

Open Forge settings and available ForgeUI layout controls from a LibDataBroker bar in WoW Forever.

![Forge settings and layout shortcuts](https://media.forgecdn.net/attachments/2316/13/foreverforge-broker-png.png)

- Left-click opens ForeverForge settings.
- With ForeverForge UI enabled, right-click opens ForgeUI settings.
- Shift-left-click toggles ForgeUI frame movement when that UI module is available.

## Setup

Requires [ForeverForge](https://www.curseforge.com/wow/addons/foreverforge). ForeverForge UI is optional.

## What's a broker?

A broker is a small icon or live readout from an addon. Hover over **ForeverForge** to check whether UI frames are locked when Forge exposes that status. Click to open Forge settings.

- **Ellesmere UI** — In Data Bars, add a **Broker Plugin** block and choose the source.
- **Daylight** — Pick the broker for a **Data Texts** slot in the Info Panel.
- **Standalone bars** — Try [Broker Steward](https://github.com/bhuddleston42/BrokerWarden), Titan Panel or Bazooka. One display is enough.

[Source code](https://github.com/bhuddleston42/ForeverForgeBroker) · [Report an issue](https://github.com/bhuddleston42/ForeverForgeBroker/issues)

## Publishing

Push a stable annotated version tag matching the TOC, such as `v1.0.1`, to publish. GitHub Actions validates the source and packages a GitHub release; the connected CurseForge native packager handles the CurseForge Release file through its push webhook. No CurseForge publishing token belongs in this repository or its Actions secrets.

## Feedback

[Report an issue](https://github.com/bhuddleston42/ForeverForgeBroker/issues) with the addon version, expected behavior and Lua error if available.

## Testing

Release packaging and Lua syntax are checked automatically. Included regression tests use simulated game APIs. Real gameplay and combinations of third-party addons can expose additional issues; please report them.
