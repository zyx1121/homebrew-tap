<!-- 翻譯自 README.md @ 36269a9。只翻 "For AI agents" 以上的章節，英文版更新時一起改。 -->

<div align="center">

<h1>homebrew-tap</h1>

<p><strong>zyx1121 命令列工具的 Homebrew 套件庫。</strong></p>

[![CI](https://img.shields.io/github/actions/workflow/status/zyx1121/homebrew-tap/ci.yml?branch=main&style=flat-square&label=CI)](https://github.com/zyx1121/homebrew-tap/actions)
[![License](https://img.shields.io/github/license/zyx1121/homebrew-tap?style=flat-square)](LICENSE)

[English](README.md) | **繁體中文** | [简体中文](README.zh-CN.md)

</div>

```console
$ brew install zyx1121/tap/ccs
==> Fetching zyx1121/tap/ccs
🍺  /opt/homebrew/Cellar/ccs/0.2.0: 7 files, 1.2MB
```

## 套件列表

| 套件 | 用途 |
|------|------|
| [ccs](https://github.com/zyx1121/ccs) | 一行指令切換 macOS 上的 Claude Code 帳號，並安裝 zsh 自動補全。 |

## 快速開始

```sh
brew install zyx1121/tap/ccs
ccs --version
```

你會看到 `ccs` 和它的版本號。

## 運作方式

每個套件安裝其 repo 最新 GitHub release 附上的執行檔。Bump workflow 每 6 小時檢查一次，並把每個套件指向最新的 release 和它的 SHA-256。

## 其他

給 AI agent 的結構化資訊與開發說明在[英文版](README.md#for-ai-agents)。

## 授權

[MIT](LICENSE)
