# 🐚 Nushell Configuration

My personal Nushell configuration optimized for development workflow on Windows.

## ✨ Features

### 🎯 Smart Completions
- **Fuzzy matching** - Type partial commands and get intelligent suggestions
- Works like VSCode's Ctrl+P fuzzy search

### 📚 Enhanced History
- **SQLite-backed history** with metadata
- Stores timestamps, working directory, hostname, and exit status
- Powerful history querying capabilities
- Shared across all terminal sessions

### 🔧 Custom Commands & Aliases

#### Development Tools
- `i` - Unified development environment CLI (wrapper for PowerShell script)
- `code` - VSCode Insiders
- `lvim` - LazyVim

#### Git Shortcuts
- `g` / `got` → `git`
- `carog` → `cargo` (typo-friendly)
- `celar` → `clear` (typo-friendly)

#### Navigation & File Management
- `z` - Smart directory jumping with zoxide integration
- `ws` - Quick workspace switching
- `ii` - Open Windows Explorer (like PowerShell's Invoke-Item)

#### Search & Utilities
- `rgf` - Search files by name with ripgrep
- `nvf` - Fuzzy find and open files in nvim

### 🌐 Environment
- `MSBUILDMAXCPUCOUNT = 4` - Optimized build performance

## 📦 Installation

### Prerequisites
- [Nushell](https://www.nushell.sh/) v0.111.0+
- [zoxide](https://github.com/ajeetdsouza/zoxide) - For smart directory navigation
- [ripgrep](https://github.com/BurntSushi/ripgrep) - For file search
- [fzf](https://github.com/junegunn/fzf) - For fuzzy finding
- VSCode Insiders (optional)

### Setup

1. **Backup your existing config:**
   ```bash
   mv ~/.config/nushell/config.nu ~/.config/nushell/config.nu.bak
   ```

2. **Clone this repository:**
   ```bash
   git clone https://github.com/YOUR_USERNAME/nushell-config.git
   ```

3. **Copy config files:**

   **Windows:**
   ```powershell
   cp nushell-config/config.nu $env:APPDATA/nushell/config.nu
   ```

   **Linux/macOS:**
   ```bash
   cp nushell-config/config.nu ~/.config/nushell/config.nu
   ```

4. **Initialize zoxide:**
   ```bash
   zoxide init nushell | save -f ~/.zoxide.nu
   ```

5. **Restart Nushell**

## 📖 Usage Examples

### Smart Directory Navigation
```bash
# After visiting directories, jump to them with fuzzy matching
z gateway        # Jump to devolutions-gateway
z proj docs      # Jump to project/docs
z -              # Go back to previous directory
```

### Enhanced History Search
```bash
# Find all git commands you ran today
history | where command =~ "git"
        | where start_timestamp > (date now | format date "%Y-%m-%d")

# Find commands that failed
history | where exit_status != 0

# Most used commands
history | get command | uniq -c | sort-by count --reverse | first 10
```

### Quick File Operations
```bash
# Fuzzy find and open in nvim
nvf

# Search for Rust files
rgf "*.rs"

# Open current directory in Explorer
ii
```

## 🎨 Customization

Edit `config.nu` to:
- Add your own aliases
- Customize completion behavior
- Adjust history settings
- Add custom commands

## 🔗 Integration

### Windows Terminal
The config works seamlessly with Windows Terminal. Set Nushell as default:

```json
{
  "defaultProfile": "{47302f9c-1ac4-566c-aa3e-8cf29889d6ab}"
}
```

### Zed Editor
Configure Zed to use Nushell:

```json
{
  "terminal": {
    "shell": {
      "program": "C:\\Users\\YOUR_USERNAME\\AppData\\Local\\Programs\\nu\\bin\\nu.exe"
    }
  }
}
```

## 🤝 Contributing

Feel free to submit issues or pull requests if you have suggestions for improvements!

## 📝 License

MIT License - Feel free to use and modify as you like.

## 🙏 Credits

- [Nushell](https://www.nushell.sh/) - Amazing shell
- [zoxide](https://github.com/ajeetdsouza/zoxide) - Smart directory navigation
- [ripgrep](https://github.com/BurntSushi/ripgrep) - Fast file search
- [fzf](https://github.com/junegunn/fzf) - Fuzzy finder

---

**Made with ❤️ for productivity**
