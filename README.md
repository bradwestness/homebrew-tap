# Homebrew Tap (`bradwestness/tap`)

Official [Homebrew](https://brew.sh/) tap for open-source tools by Brad Westness.

## Install

```bash
brew tap bradwestness/tap
brew install terrane
```

Or install any formula directly without tapping first:

```bash
brew install bradwestness/tap/terrane
brew install bradwestness/tap/redstart
brew install bradwestness/tap/folio-mcp
brew install bradwestness/tap/plimsoll
brew install bradwestness/tap/storeypole
brew install bradwestness/tap/obs-homerun
```

## Available Formulae

| Formula | Version | Install Type | Description |
| --- | --- | --- | --- |
| [`terrane`](https://terrane.westness.cc/) | `0.14.0` | Prebuilt (macOS ARM64, Linux x64/ARM64) | Agent-first, SMT-verified systems language for WebAssembly and native AOT (with `z3`) |
| [`redstart`](https://redstart.westness.cc/) | `0.11.0` | Prebuilt (macOS & Linux x64/ARM64) | Tailscale-native ACP coding agent host bridge & Web UI (`brew services` supported) |
| [`folio-mcp`](https://folio-mcp.westness.cc/) | `0.6.0` | Prebuilt (macOS & Linux x64/ARM64) | Token-blind, read-only-by-default MCP server for Mail, Calendar, Contacts & Tasks |
| [`plimsoll`](https://plimsoll.westness.cc/) | `0.9.0` | Source build (Rust + `z3`) | `cargo plimsoll` VerifiedMark specs, capability confinement & Z3 formal proofs for Rust |
| [`storeypole`](https://storeypole.westness.cc/) | `0.6.0` | Source build (Go + `z3`) | VerifiedMark executable Markdown specs & Z3 formal proofs for Go |
| [`obs-homerun`](https://obshomerun.westness.cc/) | `1.2.0` | Source build (Rust + `ffmpeg`) | Virtual HDTV tuner bridging OBS Studio streams to Smart TVs (`brew services` supported) |

## Upgrading

```bash
brew update && brew upgrade
```
