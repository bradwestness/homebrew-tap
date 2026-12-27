# Homebrew Tap (`bradwestness/tap`)

Official [Homebrew](https://brew.sh/) tap for open-source tools by Brad Westness.

## Install

```bash
brew install bradwestness/tap/terrane
```

Or tap first and install normally:

```bash
brew tap bradwestness/tap
brew install terrane
```

## Available Formulae

| Formula | Description | Supported Platforms |
| --- | --- | --- |
| [`terrane`](https://terrane.westness.cc/) | Agent-first, SMT-verified systems language for WebAssembly and native AOT (includes Z3 dependency and bundled `std`/`ext`/`ffi`/`pave_desktop` Plates) | macOS (Apple Silicon), Linux (`x86_64`, `arm64`) |

## Upgrading

```bash
brew update && brew upgrade terrane
```
