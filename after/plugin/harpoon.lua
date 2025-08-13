local mark = require("harpoon.mark")
local ui = require("harpoon.ui")

vim.keymap.set("n","<leader>a",mark.add_file)
vim.keymap.set("n","<D-e>",ui.toggle_quick_menu)
vim.keymap.set("n","<D-h>",function() ui.nav_file(1) end)
vim.keymap.set("n","<D-t>",function() ui.nav_file(2) end)
vim.keymap.set("n","<D-n>",function() ui.nav_file(3) end)
vim.keymap.set("n","<D-s>",function() ui.nav_file(4) end)

