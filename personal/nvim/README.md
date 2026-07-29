# Neovim 配置

基于 [LazyVim](https://www.lazyvim.org/) 的个人开发配置，保留透明的 Tokyo Night 主题，并重点配置 Go 与 Python 开发环境。`gopls` 提供 Go 补全与诊断，`basedpyright` 和 `ruff` 提供 Python 补全、类型检查、诊断与快速修复。

## 首次启动

```bash
nvim
```

首次启动会自动安装插件和语言工具。插件管理使用 `:Lazy`，语言服务器和格式化工具使用 `:Mason`，健康检查使用 `:checkhealth`。

## 常用快捷键

`<leader>` 是空格键。按下空格后稍等片刻，WhichKey 会显示可用操作。

| 快捷键 | 功能 |
| --- | --- |
| `<C-s>` | 保存当前文件 |
| `<C-Space>` | 手动打开补全菜单 |
| `<C-n>` / `<C-p>` | 选择下一个 / 上一个补全项 |
| `<Enter>` | 接受选中的补全项 |
| `<C-k>` | 显示或隐藏函数签名 |
| `<leader>e` | 打开文件浏览器 |
| `<leader>ff` | 查找文件 |
| `<leader>fg` | 全局搜索文本 |
| `<leader>gg` | 打开 Lazygit（已安装时） |
| `gd` / `gr` | 跳转定义 / 查找引用 |
| `<leader>ca` | 代码操作 |
| `<leader>cf` | 格式化代码 |
| `K` | 查看符号文档 |
| `H` / `L` | 上一个 / 下一个缓冲区 |
| `<Esc><Esc>` | 从终端模式返回普通模式 |

用户选项、快捷键和自动命令分别位于 `lua/config/options.lua`、`keymaps.lua` 和 `autocmds.lua`；新增插件放在 `lua/plugins/` 下。
