require("santos")
print("hello")


-- No modo visual, Shift+" copia para clipboard
vim.api.nvim_set_keymap('v', '"', '"+y', { noremap = true, silent = true })

