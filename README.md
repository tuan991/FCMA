# FCMA

![FCMA visual identity — illustration](docs/assets/fcma-cover.png)

**A personal Windows 11 desktop, in glass.** Dock, Dynamic Island, Launchpad, quick controls and desktop widgets, with English and Vietnamese support.

[Tiếng Việt](README.vi.md) · [Downloads](https://github.com/tuan991/FCMA/releases) · [Build from source](docs/BUILD.md)

## What's new in FCMA 0.2

- Original FCMA monogram, application icon and coordinated branding.
- **Aurora:** violet accents and dark glass. **Pearl:** bright frosted surfaces. **Midnight:** quiet dark surfaces.
- One-click presets in **Settings → Appearance → Theme**. Presets preserve shortcuts, language, dock size, privacy choices and personal settings. Changing an individual appearance setting clears the preset selection.
- A roomier settings window, navy surfaces and softer accent colors.
- Vietnamese on first launch; English remains available in Settings.
- Separate configuration, startup identity, installer ID and update endpoints for FCMA.

## Run

### Actual settings window

![FCMA Aurora running on Windows](docs/assets/fcma-aurora.png)

[Pearl screenshot](docs/assets/fcma-pearl.png) · [Midnight screenshot](docs/assets/fcma-midnight.png)

Download a portable archive from Releases, extract the entire folder and open `fcma.exe`. Keep `fcma-guard.exe`, fonts and branding alongside it. Builds are unsigned. The first FCMA release is a preview; Windows 10 compatibility is inherited and has not been validated.

Settings are stored in `%APPDATA%\FCMA`. FCMA does not import or overwrite an Azr profile. Autostart, taskbar takeover, clipboard history, online lyrics and LAN sharing remain opt-in. Avoid running both apps at once because their desktop features overlap.

## Development

Requires Rust and the Windows MSVC build tools/SDK.

```powershell
cargo test --locked --workspace
./build.ps1
```

The build script creates a portable archive under `dist/`. See [build notes](docs/BUILD.md) for installer packaging. `FCMA_CONFIG_DIR` can point to a separate profile for testing.

## Credits and license

FCMA is a modified, noncommercial fork of [Azr by Ericismee](https://github.com/Ericismee/Azr), maintained here by tuan991. The original implementation and Git history are retained. Changes in this fork cover branding, visual presets, settings styling and packaging identity.

The original [PolyForm Noncommercial 1.0.0 license](LICENSE.md) and [third-party notices](legal/THIRD-PARTY-LICENSES.md) remain applicable. This rebrand does not grant commercial rights or imply endorsement by Ericismee, Apple or Microsoft.

Historical Azr screenshots and planning documents are upstream material, not proof of FCMA's appearance. The inherited `site/` is the original author's support page; its deployment workflow is disabled and it is not an FCMA payment page.
