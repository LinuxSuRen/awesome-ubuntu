#!yaml-readme -p data/*.yaml --output README.md --group-by kind

{{- $icons := dict "Input Method" "🧩" "Terminal" "⌨️" "CLI Tool" "🔧" "Developer" "🧑‍💻" "Desktop" "🖥️" "Network" "🌐" "System" "🧰" "Container" "📦" "Media" "🎬" "AI" "🤖" "Font" "🔤" "Resource" "📚"}}
{{- $descs := dict "Input Method" "中文输入法、码表与键盘输入增强" "Terminal" "终端模拟器、复用器与 Shell 体验" "CLI Tool" "搜索、查看、监控等命令行小工具" "Developer" "编辑器、IDE、语言运行时与开发配套" "Desktop" "桌面效率、截图、笔记与 GNOME 增强" "Network" "代理、远程访问与网络排障" "System" "快照、备份、电源、磁盘与系统维护" "Container" "容器、虚拟机与隔离环境" "Media" "影音播放、图像处理与录屏剪辑" "AI" "本地模型、AI 编程与对话客户端" "Font" "中文字体、等宽字体与图标字体" "Resource" "文档、问答与资讯"}}
{{- $total := 0}}
{{- $creators := dict}}
{{- range $key, $val := .}}
{{- $total = add $total (len $val)}}
{{- range $item := $val}}
{{- if not (hasKey $creators $item.creator)}}{{$_ := set $creators $item.creator true}}{{end}}
{{- end}}
{{- end}}
<div align="center">

<img src="docs/logo.svg" width="110" alt="awesome-ubuntu logo" />

# 🐧 Awesome Ubuntu

**给把 Ubuntu 当工作电脑的人：软件、配置与踩坑清单，持续更新**

已收录 **{{$total}}** 个条目 · 覆盖 **{{len $creators}}** 个团队 / 作者 · **{{len .}}** 个分类（见[目录](#目录)）

[![Stars](https://img.shields.io/github/stars/LinuxSuRen/awesome-ubuntu?style=flat-square)](https://github.com/LinuxSuRen/awesome-ubuntu/stargazers)
[![Last Commit](https://img.shields.io/github/last-commit/LinuxSuRen/awesome-ubuntu?style=flat-square)](https://github.com/LinuxSuRen/awesome-ubuntu/commits)
[![Entries](https://img.shields.io/badge/entries-{{$total}}-blue?style=flat-square)](#目录)
[![License](https://img.shields.io/badge/license-Apache--2.0-green?style=flat-square)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen?style=flat-square)](CONTRIBUTING.md)
[![Validate](https://github.com/LinuxSuRen/awesome-ubuntu/actions/workflows/validate.yaml/badge.svg)](https://github.com/LinuxSuRen/awesome-ubuntu/actions/workflows/validate.yaml)

</div>

## 快速开始

新装 Ubuntu 24.04 / 26.04，先装这些就能用得顺手：

| 场景 | 建议先装 |
|---|---|
| 中文输入 | 🧩 [WowType](https://github.com/Gloridust/WowType) + `fcitx5` |
| 终端体验 | ⌨️ `tmux`、`Starship`、`fzf`、`zoxide` |
| 开发环境 | 🧑‍💻 `VS Code` 或 `Neovim`、`mise`、`uv` |
| 系统保命 | 🧰 `Timeshift`（升级前快照）、`Restic`（异地备份） |
| 远程与组网 | 🌐 `Tailscale`、`RustDesk` |
| 本地 AI | 🤖 `Ollama` + `Open WebUI` |

## 目录

{{- range $key, $val := .}}
- {{index $icons $key}} [{{$key}}](#{{lower $key | replace " " "-"}})（{{len $val}}）
{{- end}}

## 如何选型

| 你的场景 | 建议从哪类看起 |
|---|---|
| 中文输入不顺、候选不准 | 🧩 [Input Method](#input-method) |
| 想让终端分屏、断线不丢 | ⌨️ [Terminal](#terminal) |
| 找 `ls`/`cat`/`find` 的现代替代 | 🔧 [CLI Tool](#cli-tool) |
| 配一台开发机 | 🧑‍💻 [Developer](#developer) |
| 桌面截图、笔记、办公 | 🖥️ [Desktop](#desktop) |
| 代理、远程桌面、内网穿透 | 🌐 [Network](#network) |
| 备份、电源、磁盘维护 | 🧰 [System](#system) |
| 跑容器或其他发行版 | 📦 [Container](#container) |
| 影音、图像、录屏剪辑 | 🎬 [Media](#media) |
| 本地模型与 AI 编程 | 🤖 [AI](#ai) |
| 中文显示与等宽字体 | 🔤 [Font](#font) |
| 官方文档、问答与资讯 | 📚 [Resource](#resource) |

{{range $key, $val := .}}
<a id="{{lower $key | replace " " "-"}}"></a>
## {{index $icons $key}} {{$key}}({{len $val}})

> {{index $descs $key}}

| 名称 | 说明 | 安装 | 作者 |
|---|---|---|---|
{{- range $item := $val}}
| [{{$item.name}}]({{$item.link}}) | {{$item.desc}} | {{if $item.install}}`{{$item.install}}`{{else}}—{{end}} | {{$item.creator}} |
{{- end}}
{{end}}

{{printStarHistory "LinuxSuRen" "awesome-ubuntu"}}

## 贡献

欢迎推荐新的软件、配置或踩坑经验，步骤与字段规范见 [CONTRIBUTING.md](CONTRIBUTING.md)。要点：

1. 在 [data](data) 目录新增一个 YAML 文件（如 `data/my-tool.yaml`），**请勿直接编辑 README.md**；
2. `kind` 请使用现有分类，README 由 [generator workflow](.github/workflows/generator.yaml) 自动重新生成；
3. **收录门槛**：在 Ubuntu 24.04/26.04 上可用、链接真实可访问、优先官方来源；破解版、灰色 API 转售与仿冒链接不收，详见 [CONTRIBUTING.md](CONTRIBUTING.md#收录条件不符合的-pr-将被拒绝)。

## 许可

本清单以 [Apache-2.0](LICENSE) 发布；各软件与项目的版权、许可归其作者所有。清单只做索引，不代表对其功能、安全性与合规性的背书。
