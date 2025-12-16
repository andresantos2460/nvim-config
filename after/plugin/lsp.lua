-- lsp.lua
local lsp_zero = require('lsp-zero')
local cmp = require('cmp')
local luasnip = require('luasnip')

-- ========================
-- Mason & LSP Setup
-- ========================
require('mason').setup({})
require('mason-lspconfig').setup({
    ensure_installed = { 'lua_ls', 'pyright', 'html' }, -- LSPs que deseja garantir
    handlers = {
        function(server_name)
            require('lspconfig')[server_name].setup({})
        end,
    },
})

-- ========================
-- nvim-cmp Setup
-- ========================
cmp.setup({
    snippet = {
        expand = function(args)
            luasnip.lsp_expand(args.body)
        end,
    },
    mapping = cmp.mapping.preset.insert({
        ['<C-Space>'] = cmp.mapping.complete(),
        ['<CR>']      = cmp.mapping.confirm({ select = true }),
        ['<Tab>'] = cmp.mapping(function(fallback)
            if luasnip.expand_or_jumpable() then
                luasnip.expand_or_jump()
            else
                fallback()
            end
        end, { 'i', 's' }),
        ['<S-Tab>'] = cmp.mapping(function(fallback)
            if luasnip.jumpable(-1) then
                luasnip.jump(-1)
            else
                fallback()
            end
        end, { 'i', 's' }),
        ['<C-p>'] = cmp.mapping.select_prev_item(),
        ['<C-n>'] = cmp.mapping.select_next_item(),
    }),
    sources = {
        { name = 'nvim_lsp' },
        { name = 'luasnip' },
        { name = 'buffer' },
        { name = 'path' },
    },
})


-- ========================
-- Auto fechar tags HTML
-- ========================
require('nvim-ts-autotag').setup()

-- ========================
-- Emmet Setup
-- ========================
vim.g.user_emmet_leader_key = '<C-e>'

-- ========================
-- Opcional: carregar snippets VSCode
-- ========================
require('luasnip.loaders.from_vscode').lazy_load()
-- ========================
-- Diagnósticos (erros/avisos)
-- ========================

vim.diagnostic.config({
  virtual_text = {
    severity = { min = vim.diagnostic.severity.ERROR }, -- só mostra erros inline
  },
  signs = {
    severity = { min = vim.diagnostic.severity.ERROR }, -- só mostra ícones de erro
  },
  underline = {
    severity = { min = vim.diagnostic.severity.ERROR }, -- só sublinha erros
  },
  update_in_insert = false,
  severity_sort = true,
})

-- Keymaps úteis para navegar entre erros
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Ir para diagnóstico anterior" })
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Ir para próximo diagnóstico" })
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Ver erro em popup" })
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Lista de erros" })
