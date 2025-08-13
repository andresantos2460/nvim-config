-- Define o leader
vim.g.mapleader = " "

-- Seus mapeamentos atuais
vim.keymap.set("n","<leader>pv",vim.cmd.Ex)
vim.keymap.set("v","K",":m'<-2<CR>gv=gv")
vim.keymap.set("v","J",":m'>+1<CR>gv=gv") 
