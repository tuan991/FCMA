# FCMA 0.2.0 preview

Based on Azr 0.1.11 by Ericismee. See LICENSE.md for the unchanged noncommercial license.

## Changes

- Rebranded executables, crates, window classes, configuration directories, installer GUID and update URLs.
- Added an original F monogram and coordinated violet brand assets.
- Added Aurora, Pearl and Midnight appearance presets with automatic custom-state detection.
- Enlarged settings from 780 × 560 to 860 × 620 logical pixels and introduced navy dark surfaces.
- Selected Vietnamese and Aurora for new profiles; existing FCMA profiles continue to load normally.
- Disabled the inherited support-site deployment and removed the unconfigured funding link.

## Verification

- Full workspace tests: 333 passed, 3 ignored by the upstream suite.
- Preset regression tests verify unrelated configuration is preserved, settings survive serialization, and manual changes clear preset matching.
- Brand geometry tests cover the top bar, middle bar, open base and premultiplied transparency.
- Release build succeeded on Windows x64. Runtime inspection confirmed Aurora, Pearl and Midnight render correctly, switch immediately, and clear the preset selection after an individual accent change. Actual screenshots are in `docs/assets/fcma-*.png`.
- Settings now has a native window title and an Alt+Tab entry.

This is an initial preview, not a claim of exhaustive compatibility across monitors, Windows versions or graphics drivers.
