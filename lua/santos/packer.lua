
return require('packer').startup(function(use)
    -- Packer can manage itself
    use 'wbthomason/packer.nvim'

    use {
        'nvim-telescope/telescope.nvim', tag = '0.1.8',
        requires = { {'nvim-lua/plenary.nvim'} }
    }

    use({
        "rose-pine/neovim",
        as = "rose-pine",
        config = function()
            vim.cmd("colorscheme rose-pine")
        end
    })
    use { 
        "ellisonleao/gruvbox.nvim",
        -- A chave 'config' garante que o código abaixo só será executado 
        -- DEPOIS que o plugin 'gruvbox' estiver instalado e carregado.
        config = function()
            -- Define o plano de fundo (dark ou light)
            vim.o.background = "dark"

            -- Aplica o colorscheme
            vim.cmd.colorscheme("gruvbox")

            -- Se quiser, pode adicionar mais configurações do gruvbox aqui:
            -- require("gruvbox").setup({ ... })
        end
    }
    use('nvim-treesitter/nvim-treesitter', {run = ':TSUpdate'})
    use('nvim-treesitter/playground')
    use('theprimeagen/harpoon')
    use('mbbill/undotree')
    use('tpope/vim-fugitive')
-- Emmet
    use 'mattn/emmet-vim'
    use 'rafamadriz/friendly-snippets'
    -- Auto fechar tags HTML
    use { 'windwp/nvim-ts-autotag' }
    use {
        "nvim-treesitter/nvim-treesitter-textobjects"
    }
    use {
        "windwp/nvim-autopairs",
        config = function()
            require("nvim-autopairs").setup{}
        end
    }

    use{
        'VonHeikemen/lsp-zero.nvim',
        requires = {
            -- LSP Support
            {'neovim/nvim-lspconfig'},
            {'williamboman/mason.nvim'},
            {'williamboman/mason-lspconfig.nvim'},
            -- Autocompletion 
            {'hrsh7th/nvim-cmp'},
            {'hrsh7th/cmp-buffer'},
            {'hrsh7th/cmp-path'},
            {'saadparwaiz1/cmp_luasnip'},
            {'hrsh7th/cmp-nvim-lsp'},
            {'hrsh7th/cmp-nvim-lua'},
            -- Snippets
            {'L3MON4D3/LuaSnip'},
            {'rafamadriz/friendly-snippets'},
        }
    }
end)

