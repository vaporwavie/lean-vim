-- LSP configuration: blink.cmp + native vim.lsp.enable
-- Server binaries come from Homebrew (see install.sh), not mason:
-- lua-language-server, vtsls, biome, tailwindcss-language-server
local add, do_now = MiniDeps.add, MiniDeps.now

add {
  source = "saghen/blink.cmp",
  depends = {
    {
      source = "neovim/nvim-lspconfig",
      checkout = "ed19590a3a9792901553c388d1aadafce012f80d",
    },
  },
  checkout = "78336bc89ee5365633bcf754d93df01678b5c08f",
}

do_now(function()
  require("blink.cmp").setup {
    sources = {
      default = { "lsp", "path" },
    },
    keymap = { preset = "enter", ["<CR>"] = { "select_and_accept", "fallback" } },
  }

  vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })
  vim.lsp.commands.setContext = function() end

  vim.lsp.config("vtsls", {
    settings = {
      typescript = {
        tsserver = { maxTsServerMemory = 8192 },
      },
      vtsls = {
        experimental = {
          -- Filter completions server-side: smaller payloads on big monorepos
          completion = { enableServerSideFuzzyMatch = true },
        },
      },
    },
  })

  vim.lsp.enable { "lua_ls", "vtsls", "biome", "tailwindcss" }

  vim.keymap.set("n", "gd", function()
    vim.lsp.buf.definition()
  end, { desc = "Go to definition" })
  vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic" })
  local diagnostic_win
  vim.keymap.set({ "n", "i" }, "<C-Space>", function()
    local _, win = vim.diagnostic.open_float { focus = false, scope = "cursor" }
    diagnostic_win = win or diagnostic_win
  end, { desc = "Show diagnostic at cursor" })

  -- Close the unfocused popup without replacing Escape's usual behavior.
  local escape = vim.keycode "<Esc>"
  vim.on_key(function(key, typed)
    if diagnostic_win and (key == escape or typed == escape) then
      local win = diagnostic_win
      diagnostic_win = nil
      vim.schedule(function()
        if vim.api.nvim_win_is_valid(win) then
          vim.api.nvim_win_close(win, true)
        end
      end)
    end
  end, vim.api.nvim_create_namespace "lean-vim.diagnostic-float")
  -- grn = vim.lsp.buf.rename()
  -- gra = vim.lsp.buf.code_action()
end)
