# Security Policy — FCMA

FCMA is an active Windows 11 desktop workspace built in Rust.

## Reporting a Vulnerability

Report reproducible, non-sensitive defects in [GitHub Issues](https://github.com/tuan991/FCMA/issues). Do not post credentials, private files, or exploit details publicly. For sensitive vulnerabilities, use GitHub's private vulnerability reporting feature or contact the repository maintainer directly.

## Privacy & Opt-In Features

- **Autostart**, **taskbar takeover**, **clipboard history**, **online lyrics**, and **LAN file sharing** are strictly opt-in and disabled by default on first launch.
- LAN file sharing operates over local HTTP and should only be enabled on trusted private networks.
- Community builds are currently unsigned; verify release integrity using the published `SHA256SUMS.txt` and bundled `SHA256.json`.
