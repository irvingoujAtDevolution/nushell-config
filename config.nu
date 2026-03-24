# config.nu
#
# Installed by:
# version = "0.111.0"
#
# This file is used to override default Nushell settings, define
# (or import) custom commands, or run any other startup tasks.
# See https://www.nushell.sh/book/configuration.html
#
# Nushell sets "sensible defaults" for most configuration settings,
# so your `config.nu` only needs to override these defaults if desired.
#
# You can open this file in your default editor using:
#     config nu
#
# You can also pretty-print and page through the documentation for configuration
# options using:
#     config nu --doc | nu-highlight | less -R
#

# ============================================
# 迁移自 PowerShell Profile
# ============================================

# -------------------
# 1. 别名 (Aliases)
# -------------------
alias got = git
alias g = git
alias carog = cargo
alias celar = clear

# -------------------
# 2. 自定义命令 (Custom Commands)
# -------------------

# i - 统一开发环境 CLI
def i [...args] {
    pwsh -File C:\Users\jou\Desktop\scripts\bin\i.ps1 ...$args
}

# lvim - LazyVim 启动脚本
def lvim [...args] {
    pwsh -File C:\Users\jou\.local\bin\lvim.ps1 ...$args
}

# rgf - 搜索文件名（支持 glob 模式）
def rgf [...patterns] {
    rg --files -g ...$patterns
}

# nvf - 用 fzf 选择文件后用 nvim 打开
def nvf [] {
    let file = (fzf | str trim)
    if ($file != "") {
        nvim ($file | str replace --all '\\' '/')
    }
}

# ws - workspaces 快速切换目录
def ws [] {
    workspaces
    let result_file = $"($env.USERPROFILE)/AppData/Roaming/workspaces-rs/result.txt"
    if ($result_file | path exists) {
        cd (open $result_file | str trim)
    }
}

# code - VSCode Insiders
def code [...args] {
    code-insiders ...$args
}

# ii - 打开 Windows 文件资源管理器
def ii [path?: string] {
    if ($path == null) {
        explorer .
    } else {
        explorer $path
    }
}

# -------------------
# 3. 环境变量
# -------------------
$env.MSBUILDMAXCPUCOUNT = 4

# -------------------
# 4. 工具集成
# -------------------

# zoxide 集成（目录跳转）
source ~/.zoxide.nu

# -------------------
# 5. 补全和历史优化
# -------------------

# 模糊匹配补全（更智能的命令补全）
$env.config.completions.algorithm = "fuzzy"

# SQLite 历史记录（支持时间戳、工作目录等元数据）
$env.config.history.file_format = "sqlite"
$env.config.history.max_size = 1_000_000  # 最多 100 万条历史
$env.config.history.isolation = false     # 不隔离会话，所有窗口共享历史
