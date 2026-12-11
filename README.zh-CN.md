<!-- 翻译自 README.md @ 36269a9。只翻译 "For AI agents" 之前的章节，英文版更新时一起改。 -->

<div align="center">

<h1>homebrew-tap</h1>

<p><strong>zyx1121 命令行工具的 Homebrew 软件源。</strong></p>

[![CI](https://img.shields.io/github/actions/workflow/status/zyx1121/homebrew-tap/ci.yml?branch=main&style=flat-square&label=CI)](https://github.com/zyx1121/homebrew-tap/actions)
[![License](https://img.shields.io/github/license/zyx1121/homebrew-tap?style=flat-square)](LICENSE)

[English](README.md) | [繁體中文](README.zh-TW.md) | **简体中文**

</div>

```console
$ brew install zyx1121/tap/ccs
==> Fetching zyx1121/tap/ccs
🍺  /opt/homebrew/Cellar/ccs/0.2.0: 7 files, 1.2MB
```

## 软件包列表

| 软件包 | 用途 |
|------|------|
| [ccs](https://github.com/zyx1121/ccs) | 一条命令切换 macOS 上的 Claude Code 账号，并安装 zsh 自动补全。 |

## 快速开始

```sh
brew install zyx1121/tap/ccs
ccs --version
```

你会看到 `ccs` 和它的版本号。

## 工作原理

每个软件包安装其仓库最新 GitHub release 附带的可执行文件。Bump workflow 每 6 小时检查一次，并把每个软件包指向最新的 release 及其 SHA-256。

## 其他

给 AI agent 的结构化信息与开发说明见[英文版](README.md#for-ai-agents)。

## 许可证

[MIT](LICENSE)
