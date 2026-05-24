-- This file can be loaded by calling `lua require('plugins')` from your init.vim

-- Only required if you have packer configured as `opt`
vim.cmd [[packadd packer.nvim]]

return require('packer').startup(function(use)
    -- Packer can manage itself
    use ('wbthomason/packer.nvim')

    use ({
        'nvim-telescope/telescope.nvim', tag = '0.1.8',
        -- or                            , branch = '0.1.x',
        requires = { {'nvim-lua/plenary.nvim'} }
    })

    -- Assorted Themes
    -- Uncomment here and also the relevant files in nvim/after/plugin/
    use ({
        'scottmckendry/cyberdream.nvim',
    })

    use { "catppuccin/nvim", as = "catppuccin" }

    use ({
        'tiagovla/tokyodark.nvim',
        as = 'tokyodark',
    })

    use ({
        'rose-pine/neovim',
        as = 'rose-pine',
    })

    use({
        "craftzdog/solarized-osaka.nvim",
        lazy = false,
        priority = 1000,
        opts = function () return { transparent = true, } end,
    })

    use ({
        "maxmx03/solarized.nvim",
    })

    use ({
        "rebelot/kanagawa.nvim",
    })

    use ({
        "ellisonleao/gruvbox.nvim",
    })

    use('nvim-treesitter/nvim-treesitter', {run = ':TSUpdate'})
    use('nvim-treesitter/playground')
    use('ThePrimeagen/harpoon')
    use('mbbill/undotree')
    use('tpope/vim-fugitive')
    use({
        'vim-airline/vim-airline',
        config = function()
            require('disconnect75.airline.themes').setup()
        end,
    })
    use('vim-airline/vim-airline-themes')
    use('sharkdp/fd')
    use('BurntSushi/ripgrep')
    use('preservim/nerdtree')
    use ({'mfussenegger/nvim-dap'})
    use ({ "rcarriga/nvim-dap-ui", requires = {"mfussenegger/nvim-dap"}, {"nvim-neotest/nvim-nio"}  })

    use ({
        'VonHeikemen/lsp-zero.nvim',
        requires = {
            -- LSP Support
            {'neovim/nvim-lspconfig'},             -- Required
            {'williamboman/mason.nvim'},           -- Optional
            {'williamboman/mason-lspconfig.nvim'}, -- Optional

            -- Autocompletion
            {'hrsh7th/nvim-cmp'},         -- Required
            {'hrsh7th/cmp-buffer'},       -- Optional
            {'hrsh7th/cmp-path'},         -- Optional
            {'saadparwaiz1/cmp_luasnip'}, -- Optional
            {'hrsh7th/cmp-nvim-lsp'},     -- Optional
            {'hrsh7th/cmp-nvim-lua'},     -- Optional
            {'hrsh7th/cmp-cmdline'},     -- Optional


            -- Snippets
            { "hrsh7th/vim-vsnip" },
            { "hrsh7th/cmp-vsnip" },
            {'L3MON4D3/LuaSnip'},             -- Required
            {'rafamadriz/friendly-snippets'}, -- Optional
        }
    })

    use {'easymotion/vim-easymotion'}

    use {'rmagatti/auto-session'}

    use {'stevearc/oil.nvim'}

    use { "cseickel/diagnostic-window.nvim", requires = { "MunifTanjim/nui.nvim" } }

    use {'DaikyXendo/nvim-material-icon', as = 'nvim-web-devicons'}

    use {'ryanoasis/vim-devicons'}

    use {'tiagofumo/vim-nerdtree-syntax-highlight'}
end)

