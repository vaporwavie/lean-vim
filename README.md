A tribute to the era before bloat. Vim, reinterpreted. Fork of [The Golden Vim](https://github.com/neg4n/the-golden-vim).

## Fork Changes

<img width="5106" height="2830" alt="image" src="https://github.com/user-attachments/assets/a5fa38cf-9668-432e-8905-391f3d9c76f3" />
<img width="5106" height="2830" alt="image" src="https://github.com/user-attachments/assets/8e5c1565-371b-4a0e-9a39-ba3b4bc77ea0" />


This fork (lean-vim) adds:

- **Theme** - One Dark (Light and Dark)
- **Simple installation script** for quickly setting up this repository.
- **Modular plugin structure** - each plugin in its own file under `lua/plugins/`
- **Mason-free LSP** - servers and formatters come from Homebrew, wired through native `vim.lsp.enable`
- **External-edit autoread** - buffers reload automatically when files change on disk (agent and CLI edits)
- **`:agent {prompt}`** - ask DeepSeek V4.1 Flash (Fireworks) through pi about the current file or have it make changes, with a statusline spinner
- **Monorepo-tuned vtsls** - `maxTsServerMemory = 8192` plus server-side completion filtering
- `scrolloff = 8` - keeps 8 lines visible above/below cursor
- `gr` - fzf-lua LSP references picker

**Additional plugins:**

| Plugin | Keybind | Description |
|--------|---------|-------------|
| [flash.nvim](https://github.com/folke/flash.nvim) | `s` / `S` | Jump to any location / treesitter node |
| [undotree](https://github.com/mbbill/undotree) | `<leader>u` | Visualize undo history |
| [vim-visual-multi](https://github.com/mg979/vim-visual-multi) | `gb` | Add cursor on word under cursor |
| [no-neck-pain.nvim](https://github.com/shortcuts/no-neck-pain.nvim) | `<leader>z` | Center buffer (zen mode) |

For reference, this fork also uses Ghostty as the terminal emulator. If you need a head start, feel free to use my config:

```
theme = light:Atom One Light,dark:Atom One Dark
macos-titlebar-style = "tabs"
font-family = "0xProto"
font-size = 16
adjust-cell-height = 35%
cursor-style-blink = false
shell-integration-features = no-cursor
keybind = shift+enter=text:\x1b\r
```

If you are unsure on where to find your Ghostty config file, you can try aliasing to a common path:

`alias gfc="vim /Users/$CURRENT_USER/Library/Application\ Support/com.mitchellh.ghostty/config"`

### Install

To install this configuration into your Neovim config directory, run:

```bash
./install.sh
```

Or use the Make target:

```bash
make install
```

You can target a different path with:

```bash
./install.sh --path "$HOME/.config/nvim"
# or
make install INSTALL_PATH="$HOME/.config/nvim"
```

The script validates dependencies, backs up any existing config directory,
and copies the current repository configuration into place.

---

### Features

- Written entirely in [Lua][lua] - the language that stays out of your way.
- Uncomplicated. No lazy-loading nonsense or dependency pyramids that break on edit. In modern "Vim frameworks", even the smallest change can trigger an avalanche.
- Built on NeoVim v0.12 and the [`mini.nvim`](https://github.com/echasnovski/mini.nvim) ecosystem. Because oldschool doesn't mean outdated.
- Enhanced with [LuaFun][luafun] - for `.map()`, `.filter()`, and other table operations, familiar to anyone fluent in functional programming or JavaScript.
- No dopamine-driven plugins. Only what matters for daily work.
- Uses the classic `murphy` theme - already included in Vim and Neovim. Old colors, new context.
- Straightforward, top-to-bottom configuration. No maze of directories or 999 files for 999 plugins.
- Relies on proven tools that already do the job (`rg`, `fzf`, `bat`, and friends). No pointless Lua re-implementations "just because".
- Smart, but never intrusive - LSPs, diagnostics, formatters, Git integration.
- Packed with QoL features: enhanced `:Bdelete` commands, synced terminal colors (`MiniMisc.sync_termbg`), scoped live [`ripgrep`][ripgrep] with [`fzf`][fzf], smarter closing of [`oil`][oil] buffers, and more.
- No attempts to imitate a GUI IDE. No file tree, no icons, no floating clutter.
- Focused and reliable - works in any stack, any size. Tested inside large monorepos.

#### Customization

The codebase is small enough to understand in one sitting, and flexible enough to rebuild from scratch.  
Fork it, strip it down, or change it into something unrecognizable - it’s still yours.
If you wish to use different LSP servers or formatters, search codebase for `conform` and `blink` keywords.

## Installation

### NeoVim

If you're starting with Vim or you're getting back after the years, please install the `0.12` version through [`bob`][bob] _(a NeoVim version manager)_. This brilliant utility will save you a lot of time and struggle to get started.

Once you have [`bob`][bob] installed on your machine run `bob install 0.12` in a terminal of your choice.

### Cloning lean-vim

Clone the configuration into your NeoVim config directory

- Via `git`
    ```bash
    git clone https://github.com/vaporwavie/lean-vim ~/.config/nvim/ && cd ~/.config/nvim/
    ```
- Via [GitHub CLI][gh] (`gh`)
    ```bash
    gh repo clone vaporwavie/lean-vim ~/.config/nvim && cd ~/.config/nvim
    ```

> [!IMPORTANT]
> **It is strongly encouraged to back up your previous configuration to avoid data loss. If `~/.config/nvim/` is empty directory - you're safe to clone. Otherwise - do a backup.**

On first launch, plugins will auto-install. LSP servers and formatters come from Homebrew (`lua-language-server`, `vtsls`, `biome`, `tailwindcss-language-server`, `stylua`, `prettier`) — `install.sh` validates they exist. Subsequent launches are instant.

### Other prerequisities before running 

- [fzf][fzf] `0.60.3` 
- [ripgrep][ripgrep] `14.1.1`
- [bat][bat] `0.26.0`
- [fd][fd] `10.2.0`
- [lstr][lstr] `lstr 0.2.1`
- [lua][lua] `5.1 (LuaJIT 2.1.17x)`
- [tree-sitter][tree-sitter] `0.26.x` (CLI; required by nvim-treesitter `main` to compile parsers)

LSP servers and formatters are plain Homebrew binaries (no mason):

- `lua-language-server` `3.18.x`
- `vtsls` `0.3.x`
- `biome` `2.4.x`
- `tailwindcss-language-server` `0.14.x`
- `stylua` `2.5.x`
- `prettier` `3.8.x`

> [!NOTE]
> The version numbers near the packages do not mean that exactly one particular version is required. The Golden Vim was developed using the mentioned software with these versions and is guaranteed to work there properly. It is extremely likely it will work on other versions as well (depends on the semantic or any local versioning system).

### Optional enhancements

The Golden Vim was created with mind of [Ghostty][ghostty] terminal emulator and [Berkeley Mono][berkeleymono] typeface by [U.S. Graphics Company][usgraphics]. It'll work flawlessly in other setups but if you wish to replicate the look from the media resources - use these!

The port of `murphy` theme for [bat][bat] (previews) can be found on the [`murphy.tmTheme`](https://github.com/neg4n/murphy.tmTheme) repository

### Keymaps and bindings

#### Short intro

- Leader key is `Space`.
- Normal `<leader>n` – open MiniNotify history.
- Normal `-` – toggle the Oil file explorer in a float.
- Normal `gd` – jump to LSP definition.
- Normal `gra` - LSP code action.
- Normal `grn` - LSP rename.
- Normal `<leader>r` – format the current buffer asynchronously.
- Normal `Ctrl+Space` – show the diagnostic at the cursor without moving focus; `Esc` dismisses it.
- Normal `<leader>ld` – fzf-lua diagnostics picker with yank support.
- Normal `<leader>f` – fzf-lua files.
- Normal `<leader>s` – fzf-lua document symbols.
- Normal `<leader>b` – fzf-lua buffers.
- Normal `<leader>/` – scoped live ripgrep.
- Normal `<leader>?` – pick directories, then live ripgrep.
- Normal `<leader>g` – fzf-lua Git diff view.
- Normal `<leader>vh` – fzf-lua help tags.
- Oil buffer `q` / `<Esc>` – close the floating Oil window.

#### Agent

```vim
:agent simplify this function
:agent explain what this file does
:AgentCancel
```

Requires `pi` on `PATH` with Fireworks credentials. The command saves the current
named buffer, sends its path and contents to Fireworks' `deepseek-v4p1-flash` with
low thinking, and runs in the Git root (or the file's directory). The model was picked
for turn latency: about 4 s per small edit, against about 9 s for GPT-6 Luna on fast mode.
pi applies requested edits with no sandbox, so it can touch files outside the workspace.
While the model writes an edit to an open, unmodified buffer, the new text streams
into that buffer live, highlighted with `AgentStream` (linked to `DiffAdd`). When the
edit lands on disk, the buffer reloads, and one `u` restores the pre-agent text.
Typing during the preview stops it and keeps your text, and cancelling restores the buffer.
While it works, the statusline mode section becomes a spinner with the current step
(`⠋ Working · writing file:line`). Runs that edit files finish silently; answers to
questions appear as a toast. Both are kept in notification history (`<leader>n`). Unmodified buffers reload on completion.
Unsaved edits made during a run are preserved, with a warning if the disk changed.
One request runs at a time, with a ten-minute timeout and `:AgentCancel` to stop it.
`:agent` expands to `:Agent` on the command line; use `:Agent` in scripts.

Run `make check-agent` for repeatable editor/process checks, or
`AGENT_LIVE=1 make check-agent` for two real pi requests against temporary files.

#### More

For the Git integration, type `:Git <any-command>` and explore by yourself. Refer to the [`mini.git`](https://github.com/nvim-mini/mini-git) docs eventually. The Golden Vim works best if you are used to manage Git via terminal _(it also respects your git aliases)_ and GitHub via [GitHub CLI](https://cli.github.com)

## Further customization

Here are some utilities that were in The Golden Vim originally but were removed due to clean up purposes. They may be useful if you want to customize the configuration.

<summary>

Smart path shortening function for better visual displays. 

<details>

```lua
F.path = (function()
  local FP = {}

  ---@class ShortenOpts
  ---@field keep_last integer?  -- how many last segments to keep unshortened (default 1)
  ---@field preserve_tilde boolean? -- keep leading "~" untouched (default true)
  ---@field preserve_dot_segments boolean? -- keep "." and ".." untouched (default true)

  ---@param path string
  ---@param opts ShortenOpts|nil
  ---@return string
  FP.shorten = function(path, opts)
    assert(type(path) == "string", "path must be a string")
    -- Add more validation here (opts)?

    opts = opts or {}
    local keep_last = opts.keep_last or 1
    local preserve_tilde = opts.preserve_tilde ~= false
    local preserve_dot_segments = opts.preserve_dot_segments ~= false

    if path == "" or path == "/" then
      return path
    end

    local is_abs = path:sub(1, 1) == "/"
    local has_trailing = path:sub(-1) == "/" and path ~= "/"

    local parts = {}
    for seg in path:gmatch "[^/]+" do
      table.insert(parts, seg)
    end
    local n = #parts
    if n == 0 then
      return is_abs and "/" or ""
    end

    local mapped = fun.iter(parts):enumerate():map(function(i, seg)
      if i > n - keep_last then
        return seg
      end

      if preserve_dot_segments and (seg == "." or seg == "..") then
        return seg
      end

      if preserve_tilde and i == 1 and seg == "~" then
        return seg
      end

      return seg:sub(1, 1)
    end)

    local joined = mapped:reduce(function(acc, seg)
      if acc == "" then
        return seg
      else
        return acc .. "/" .. seg
      end
    end, "")

    if is_abs then
      joined = "/" .. joined
    end
    if has_trailing then
      joined = joined .. "/"
    end
    return joined
  end

  return FP
end)()
```

</details>

</summary>

## Coming soon

- [ ] Detailed technical decisions breakdown
- [ ] More documentation (e.g. keymaps) and extended [**Further Customization**](#further-customization) section. 

# License

The MIT License.

[bob]: https://github.com/MordechaiHadad/bob 
[fzf]: https://github.com/junegunn/fzf
[ripgrep]: https://github.com/BurntSushi/ripgrep
[bat]: https://github.com/sharkdp/bat
[fd]: https://github.com/sharkdp/fd
[lstr]: https://github.com/bgreenwell/lstr
[lua]: https://lua.org/
[tree-sitter]: https://github.com/tree-sitter/tree-sitter
[gh]: https://cli.github.com/
[luafun]: https://luafun.github.io/ 
[oil]: https://github.com/stevearc/oil.nvim 
[ghostty]: https://ghostty.org/
[berkeleymono]: https://usgraphics.com/products/berkeley-mono
[usgraphics]: https://usgraphics.com/
