<div align="center">

<img src="docs/assets/fcma-cover.png" alt="FCMA — Next-Gen Glass Workspace for Windows 11" width="100%" />

<br />
<br />

<img src="docs/assets/readme-logo.png" alt="FCMA Logo" width="88" />

# FCMA

**Next-gen glass workspace for Windows 11 — built natively in Rust & DirectComposition.**

[![Version](https://img.shields.io/badge/version-0.3.0-00E5FF?style=for-the-badge&labelColor=0A1022)](https://github.com/tuan991/FCMA/releases)
[![Platform](https://img.shields.io/badge/Windows%2011-x64-6366F1?style=for-the-badge&logo=windows11&logoColor=white&labelColor=0A1022)](https://github.com/tuan991/FCMA/releases)
[![Built with Rust](https://img.shields.io/badge/Rust-Native%20GPU-A855F7?style=for-the-badge&logo=rust&logoColor=white&labelColor=0A1022)](Cargo.toml)
[![License](https://img.shields.io/badge/License-PolyForm%20Noncommercial-10B981?style=for-the-badge&labelColor=0A1022)](LICENSE.md)

<p>
  <a href="README.vi.md"><strong>Tiếng Việt</strong></a> ·
  <a href="https://github.com/tuan991/FCMA/releases"><strong>Downloads</strong></a> ·
  <a href="docs/BUILD.md"><strong>Build from Source</strong></a> ·
  <a href="FCMA-CHANGES.md"><strong>Changelog</strong></a>
</p>

</div>

---

## What's New in FCMA 0.3 — Cyber Glass Edition

- **New High-Tech FCMA Identity:** Sculpted chamfered **F** monogram with luminous cyan-to-violet rim lighting, precision micro-grid glass surface, multi-resolution Windows `.ico`, and vector SVG mark.
- **New `Cyber` Flagship Theme:** Deep obsidian glass surfaces (`#080C16`) accented with electric cyan (`#00C8FF`) and luminous cyan-tinted window edges — set as default on first launch.
- **Redesigned Cyber Glass Settings UI:** Elevated translucent slate cards with hairline light accents, glowing left-bar active sidebar navigation, embedded FCMA logo badge, and refreshed neon-tech icon palette.
- **4 Curated Visual Presets:** Switch instantly between **Cyber**, **Aurora**, **Pearl**, and **Midnight** in **Settings → Appearance → Theme** without touching your shortcuts, language, Dock size, or privacy settings.
- **Native Rust Performance:** DirectComposition hardware-accelerated glass effects with zero Electron overhead and Vietnamese / English bilingual UI.

---

## Core Modules

| Module | Highlights |
| :--- | :--- |
| **Liquid-Glass Dock** | Smooth hover magnification, custom opacity/blur/roundness, Downloads stack, recent apps, and smart auto-hide. |
| **Dynamic Island** | Live media & audio waveform controls, synced lyrics, active downloads, file shelf, and quick LAN drop. |
| **Menu Bar & Quick Controls** | Minimal top system bar with FCMA emblem, Wi-Fi, audio mixer, battery telemetry, and Control Center panel. |
| **Launchpad & Quick Search** | Instant GPU-accelerated app launcher, file/app quick search, and opt-in clipboard history. |
| **Window Stage & Hot Corners** | Visual Alt+Tab window switcher, Stage Manager strips, and customizable 4-corner desktop actions. |
| **Desktop Widgets** | Translucent glass Calendar, Clock, Battery, and System Monitor widgets snapped cleanly to your display grid. |

---

## Live Themes Showcase

<table>
  <tr>
    <td align="center" width="50%">
      <strong>Cyber</strong> — Obsidian glass &amp; electric cyan<br />
      <img src="docs/assets/fcma-cyber.png" alt="FCMA Cyber Theme" width="100%" />
    </td>
    <td align="center" width="50%">
      <strong>Aurora</strong> — Dark glass &amp; neon violet<br />
      <img src="docs/assets/fcma-aurora.png" alt="FCMA Aurora Theme" width="100%" />
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <strong>Pearl</strong> — Bright frosted glass<br />
      <img src="docs/assets/fcma-pearl.png" alt="FCMA Pearl Theme" width="100%" />
    </td>
    <td align="center" width="50%">
      <strong>Midnight</strong> — Deep stealth dark surfaces<br />
      <img src="docs/assets/fcma-midnight.png" alt="FCMA Midnight Theme" width="100%" />
    </td>
  </tr>
</table>

---

## Quick Start

1. Download the latest `FCMA-0.3.0-portable.zip` from [GitHub Releases](https://github.com/tuan991/FCMA/releases).
2. Extract the archive to a permanent folder (for example `%LOCALAPPDATA%\Programs\FCMA`), keeping `fcma.exe`, `fcma-guard.exe`, `vcruntime140*.dll`, `fonts/`, and `brand/` together.
3. Launch `fcma.exe` (or open with `--open-settings` to configure themes and shortcuts immediately).

> **Privacy by default:** Profile settings are stored locally in `%APPDATA%\FCMA`. Autostart, taskbar takeover, clipboard history, online lyrics, and LAN file sharing remain strictly **opt-in** and disabled until you turn them on.

---

## Build from Source

Requires **Windows 11 x64**, **Rust stable**, **Visual Studio C++ x64 Build Tools**, and the **Windows SDK**:

```powershell
git clone https://github.com/tuan991/FCMA.git
cd FCMA
cargo test --locked --workspace
./build.ps1
```

The build script runs the locked test suite, compiles optimized release binaries with Control Flow Guard enabled, and packages a portable ZIP with `SHA256.json` under `dist/`. See [docs/BUILD.md](docs/BUILD.md) for Inno Setup installer packaging (`packaging/installer.iss`).

---

## License

FCMA is distributed under the [PolyForm Noncommercial License 1.0.0](LICENSE.md). See [legal/THIRD-PARTY-LICENSES.md](legal/THIRD-PARTY-LICENSES.md) for third-party notices.
