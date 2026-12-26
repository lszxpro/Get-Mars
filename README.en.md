# Mars

> **Português:** [README.md](README.md) · **English:** `README.en.md` · **Website:** [lszxpro.github.io/Get-Mars](https://lszxpro.github.io/Get-Mars/)

Lightweight BYOK (*Bring Your Own Key*) desktop and CLI client built with **Rust + Slint** for coding with AI agents on **Windows and Linux** — created as an independent alternative to Claude Code, Codex, and Antigravity (AGY).

> Conceived by David Luan on October 30, 2026. Mars runs on top of the OpenCode 1.19.6 core, but is an independent client, unaffiliated with Anomalyco and not maintained by the OpenCode owner or team.

> This repository hosts **compiled releases and installers only** (no source code and no bundled API keys).

![Mars — Workspace](assets/mars.png)

## Downloads (v0.2.4 Experimental)

| Platform | File | Format |
| --- | --- | --- |
| **Windows 10/11 (x64)** | [Mars-Setup-x64.exe](https://github.com/lszxpro/Get-Mars/releases/download/v0.2.4/Mars-Setup-x64.exe) | Installer (GUI + optional CLI) |
| **Windows 10/11 (x64)** | [Mars-Windows-x64.zip](https://github.com/lszxpro/Get-Mars/releases/download/v0.2.4/Mars-Windows-x64.zip) | Portable |
| **Linux Debian / Ubuntu (x64)** | [Mars-linux-amd64.deb](https://github.com/lszxpro/Get-Mars/releases/download/v0.2.4/Mars-linux-amd64.deb) | `.deb` package (GUI + optional CLI) |
| **Linux Universal (x64)** | [Mars-linux-x86_64.AppImage](https://github.com/lszxpro/Get-Mars/releases/download/v0.2.4/Mars-linux-x86_64.AppImage) | Portable AppImage |
| **Linux Portable (x64)** | [Mars-linux-x86_64.tar.gz](https://github.com/lszxpro/Get-Mars/releases/download/v0.2.4/Mars-linux-x86_64.tar.gz) | `.tar.gz` archive |
| **Android Companion** | [MarsCompanion-debug.apk](https://github.com/lszxpro/Get-Mars/releases/download/v0.2.4/MarsCompanion-debug.apk) | Android APK |
| **Checksums** | [SHA256SUMS.txt](https://github.com/lszxpro/Get-Mars/releases/download/v0.2.4/SHA256SUMS.txt) | SHA-256 verification |

All versions are available under [Releases](https://github.com/lszxpro/Get-Mars/releases).

## Features

- **Native BYOK (Bring Your Own Key):** connect your own API key or OAuth on OpenCode-supported providers, or any OpenAI-compatible endpoint (Ollama, LM Studio, vLLM, custom proxies). No keys are pre-configured.
- **Streaming chat & agent control:** incremental responses with syntax highlighting, agent selector (`Build` / `Plan`), reasoning *Effort* selector, and a quick **Turbo** vs **Ask permission** mode with an inline approval card (`Deny`, `Allow session`, `Allow once`).
- **Code review & turn checkpoints:** side-by-side *Review* panel with line-by-line diffs, per-file revert (Git), direct **`↶ Revert`** per turn, and quick `Undo revert`.
- **Built-in MCP Manager:** add, enable/disable, and remove local (`stdio`) or remote (`HTTP/SSE`) MCP servers straight from Settings.
- **Marketplace & Usage dashboard:** Skills/Plugins/MCP catalog, `/` and `@` inline autocomplete, `Ctrl+V` image paste, and a token **Usage** dashboard.
- **Integrated CLI (`mars`):** terminal UI sharing the same local session database and providers as the desktop app.

![Mars — CLI](assets/cli.png)

## Installation

### Windows (x64)
- Run `Mars-Setup-x64.exe` (Windows 10 or newer).
- To install the GUI without adding the CLI to `PATH`, expand **Dependencies · OpenCode (MIT)** in the installer and uncheck the CLI (or run `Mars-Setup-x64.exe /TASKS="!installcli"`).
- For the portable build (`Mars-Windows-x64.zip`), keep the `.tools` folder alongside `Mars.exe`.

### Linux (x86_64)
- **Universal installer (any distro — Ubuntu, Fedora, Arch, etc.):**
  ```bash
  curl -fsSL https://lszxpro.github.io/Get-Mars/install.sh | bash
  # Or skip the CLI:
  MARS_NO_CLI=1 curl -fsSL https://lszxpro.github.io/Get-Mars/install.sh | bash
  ```
- **Debian / Ubuntu (`.deb`):**
  ```bash
  sudo apt install ./Mars-linux-amd64.deb
  # Or skip installing the CLI:
  MARS_NO_CLI=1 sudo -E apt install ./Mars-linux-amd64.deb
  ```
- **AppImage:**
  ```bash
  chmod +x Mars-linux-x86_64.AppImage
  ./Mars-linux-x86_64.AppImage
  ```

### Android Companion (`.apk`)
- Download `MarsCompanion-debug.apk`, allow installation from unknown sources on Android, and pair with Mars on your PC over LAN via QR Code.

## Privacy & Local Data

- Zero telemetry (`OPENCODE_DISABLE_TELEMETRY=true`, `DO_NOT_TRACK=1`, `OTEL_SDK_DISABLED=true`, `OPENCODE_DISABLE_AUTOUPDATE=true`).
- Sessions are stored locally in `%LOCALAPPDATA%\Mars\opencode-v1.db` (Windows) or `~/.local/share/Mars/opencode-v1.db` (Linux).
- Your API keys stay strictly on your machine (`~/.config/opencode/`).

## License & Third-Party Notices

- **Mars:** proprietary free binary license — free for personal, educational, and internal commercial use (companies must notify Mars upon adoption; source code remains closed). See [LICENSE](LICENSE).
- **Execution core & TUI:** [OpenCode 1.19.6](https://github.com/anomalyco/opencode/tree/v1.19.6) — MIT License ([licenses/OpenCode-LICENSE.txt](licenses/OpenCode-LICENSE.txt)).
- **Model icons:** [Lobe Icons](https://github.com/lobehub/lobe-icons) — MIT License ([licenses/Lobe-Icons-LICENSE.txt](licenses/Lobe-Icons-LICENSE.txt)).
