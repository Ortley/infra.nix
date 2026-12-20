
require("config.lazy")
vim.lsp.enable('rust_analyzer')

vim.lsp.config('nixd', {
  cmd = { 'nixd' },
  filetypes = { 'nix' }, 
  root_markers = { 'flake.nix', 'shell.nix', '.git' },
  settings = {
    ['nixd'] = {
      nixpkgs = {
        expr = 'import <nixpkgs> { }',
      },
      formatting = {
        command = { 'nixfmt' },
      },
    },
  },
})


vim.o.ttyfast = true;


local python_root_markers = {
  'pyproject.toml', 'setup.py', 'setup.cfg',
  'requirements.txt', 'Pipfile', 'pyrightconfig.json', '.git',
}

-- Pyright: type checking / undefined names / import errors
vim.lsp.config('pyright', {
  cmd = { 'pyright-langserver', '--stdio' },
  filetypes = { 'python' },
  root_markers = python_root_markers,
  settings = {
    python = {
      analysis = {
        typeCheckingMode = 'basic', -- 'off' | 'basic' | 'standard' | 'strict'
        autoSearchPaths = true,
        useLibraryCodeForTypeHints = true,
        diagnosticMode = 'openFilesOnly',
      },
    },
  },
})

-- Ruff: fast linting (unused imports, style issues, etc.)
vim.lsp.config('ruff', {
  cmd = { 'ruff', 'server' },
  filetypes = { 'python' },
  root_markers = python_root_markers,
  on_attach = function(client)
    -- let pyright handle hover; ruff is only here for diagnostics
    client.server_capabilities.hoverProvider = false
  end,
})

vim.lsp.enable({ 'nixd', 'pyright', 'ruff' })

vim.opt.number = true
vim.opt.relativenumber = true

local spell_types = { "text", "plaintex", "typst", "markdown" }
vim.opt.spell = false
vim.api.nvim_create_augroup("Spellcheck", { clear = true })
vim.api.nvim_create_autocmd({ "FileType" }, {
  group = "Spellcheck",
  pattern = spell_types,
  callback = function()
    vim.opt_local.spell = true
  end,
  desc = "Enable spellcheck for defined filetypes"
})


vim.opt.wrap = false


vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.expandtab = true
