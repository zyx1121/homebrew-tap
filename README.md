<div align="center">

<h1>homebrew-tap</h1>

<p><strong>Homebrew formulas for zyx1121 command-line tools.</strong></p>

[![CI](https://img.shields.io/github/actions/workflow/status/zyx1121/homebrew-tap/ci.yml?branch=main&style=flat-square&label=CI)](https://github.com/zyx1121/homebrew-tap/actions)
[![License](https://img.shields.io/github/license/zyx1121/homebrew-tap?style=flat-square)](LICENSE)

[**English**](README.md) | [繁體中文](README.zh-TW.md) | [简体中文](README.zh-CN.md)

</div>

```console
$ brew install zyx1121/tap/ccs
==> Fetching zyx1121/tap/ccs
🍺  /opt/homebrew/Cellar/ccs/0.2.0: 7 files, 1.2MB
```

## Formulas

| Formula | Does |
|---------|------|
| [ccs](https://github.com/zyx1121/ccs) | Switch Claude Code accounts on macOS with one command. Installs zsh completion. |

## Quick start

```sh
brew install zyx1121/tap/ccs
ccs --version
```

You see `ccs` and its version.

## How it works

Each formula installs the binary attached to the latest GitHub release of its repo. The Bump workflow checks every 6 hours and points each formula at the newest release and its SHA-256.

## For AI agents

- **Summary**: Homebrew tap with formulas for zyx1121 tools
- **Type**: library
- **Interfaces**: `brew install zyx1121/tap/<formula>`
- **Install**: `brew install zyx1121/tap/ccs`
- **Run**: none
- **Verify**: `brew test zyx1121/tap/ccs`
- **Config**: none
- **Secrets**: none
- **Limits**: macOS only. A new release reaches the tap within 6 hours, or at once with `gh workflow run bump.yml -R zyx1121/homebrew-tap`.

## Development

```sh
git clone https://github.com/zyx1121/homebrew-tap && cd homebrew-tap
scripts/bump.sh ccs zyx1121/ccs ccs-macos.tar.gz
```

CI installs and tests every formula on macOS.

## License

[MIT](LICENSE)
