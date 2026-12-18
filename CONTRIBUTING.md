# Contribution

欢迎推荐适合 Ubuntu 工作电脑的软件、配置与踩坑经验！本仓库的 README 由 [generator workflow](.github/workflows/generator.yaml) 基于 `data/` 目录下的 YAML 文件自动生成，请按以下规范提交。

## 收录条目

在 [data](data) 目录新增一个 YAML 文件，文件名用名称的 kebab-case（如 `my-tool.yaml`）：

```yaml
name: My Tool
link: https://example.com/my-tool
kind: Developer
creator: Example Inc
desc: 一句话说明它解决什么问题
install: apt install my-tool
```

| 字段 | 必填 | 说明 |
|---|---|---|
| `name` | ✅ | 软件名称 |
| `link` | ✅ | 项目官网或官方仓库，须为可访问的 HTTPS 页面 |
| `kind` | ✅ | 分类，必须使用下方现有分类之一 |
| `creator` | ✅ | 作者、团队或公司 |
| `desc` | ✅ | 一句话中文说明，≤ 42 字，不写营销话术 |
| `install` | 可选 | 最短可用的安装方式，如 `apt install tmux`、`flatpak md.obsidian.Obsidian` |

## 分类（kind）白名单

`AI`、`CLI Tool`、`Container`、`Desktop`、`Developer`、`Font`、`Input Method`、`Media`、`Network`、`Resource`、`System`、`Terminal`

白名单与 README.tpl 的 `$icons` / `$descs` 必须同步修改；不新增分类——单独为某个工具开设新板块会让目录结构变得零散，不好归类时请选最接近的一类。

## 收录条件（不符合的 PR 将被拒绝）

1. **在 Ubuntu 24.04 / 26.04 上确实可用**：优先收录官方支持 Linux 的软件，或社区维护良好的方案；不收录只有 Windows/macOS 版本的软件。
2. **链接真实可访问**：必须是官方主页或官方仓库，能正常打开；无法访问的死链、需要登录才能看的页面不予收录。
3. **优先官方来源**：不使用第三方转载、网盘或来路不明的安装包；破解版、激活工具、灰色 API 转售站一律不收。
4. **描述克制**：一句话说清用途，不堆关键词、不使用「最强」「颠覆」等营销词。
5. **不重复**：提交前 `grep` 一下 `data/`，确认没有重复条目。

## 本地校验

```bash
python3 -m pip install --quiet pyyaml
python3 .github/scripts/validate_data.py   # 字段、分类白名单、文件名、链接唯一性
python3 .github/scripts/check_links.py     # 链接可访问性（需要联网，较慢）
```

## 注意事项

- **请勿直接编辑 `README.md`**，它是生成产物，直接编辑的 PR 会被关闭；
- 每个条目一个文件，不要在别人的文件里追加；
- README 会在合并后由 CI 自动重新生成，无需手动更新；
- 涉及多个条目的改动请拆成多个 PR，方便 review。
