# androxylo Homebrew Tap

[![tests](https://github.com/androxylo/homebrew-tap/actions/workflows/tests.yml/badge.svg)](https://github.com/androxylo/homebrew-tap/actions/workflows/tests.yml)

[Homebrew](https://brew.sh) tap for **androxylo**'s open-source audio and DSP CLI/MCP tools (macOS universal + Linux static musl).

## Usage

```sh
brew tap androxylo/tap
brew install androxylo/tap/mqa-detector
brew install androxylo/tap/roomfir
```

Or install directly in one command:

```sh
brew install androxylo/tap/mqa-detector
```

## Formulae

| Formula | Version | Platforms | Description |
| --- | --- | --- | --- |
| [mqa-detector](https://github.com/androxylo/mqa_detector) | `0.1.5` | macOS (universal2), Linux (`x86_64`, `arm64`) | Read-only FLAC library auditor and read-only MCP stdio server |
| [roomfir](https://github.com/androxylo/roomfir) | `0.3.6` | macOS (universal2), Linux (`x86_64`) | Measurement-driven room-correction FIR filter generator & passive crossover designer (CLI + MCP; live capture is Windows-only) |

## Trademarks

Third-party names (including MQA) are trademarks of their respective owners and are used only to describe compatibility or format detection. These projects are independent and not affiliated with or endorsed by them.

## License

Formulae and scripts are licensed under `GPL-3.0-or-later` (see [LICENSE](LICENSE)).
