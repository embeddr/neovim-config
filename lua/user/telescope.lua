-- Telescope setup and configuration
local telescope = require'telescope'
local actions = require'telescope.actions'
local fb_actions = require'telescope._extensions.file_browser.actions'

telescope.setup {
 defaults = {
   theme = "dropdown",
   layout_strategy = "vertical",
   layout_config = {
      prompt_position = "top",
      vertical = {
        mirror = true,
      },
   },
   mappings = {
     i = {
       -- Send selection (or everything, if no selection) to quickfix list and open it
       ['<C-q>'] = actions.smart_send_to_qflist + actions.open_qflist,
       ['<C-j>'] = actions.move_selection_next,
       ['<C-k>'] = actions.move_selection_previous,
     }
   }
 },
 extensions = {
   file_browser = {
     initial_mode = "normal",
     mappings = {
       -- Normal mode mappings
       ["n"] = {
         -- Navigation
         ["h"] = fb_actions.goto_parent_dir,
         ["l"] = actions.select_default,
         ["q"] = actions.close,
         -- Visibility
         ["v"] = fb_actions.toggle_hidden,
         -- Selection
         ["s"] = actions.toggle_selection,
         -- Manipulation
         ["c"] = fb_actions.copy,
         ["x"] = fb_actions.move,
         ["d"] = fb_actions.remove,
         ["n"] = fb_actions.create,
       }
     }
   }
 }
}

local file_browser = telescope.load_extension("file_browser").file_browser

-- Open file browser at current buffer directory
vim.keymap.set('n', '<leader>v', function()
  file_browser({ path = vim.fn.expand('%:p:h'), select_buffer = true })
end, { desc = 'Browse current file directory' })
-- Open file browser at current working directory
vim.keymap.set('n', '<leader>V', function()
  file_browser()
end, { desc = 'Browse working directory' })

-- General Telescope keymappings
local builtin = require'telescope.builtin'
vim.keymap.set('n', '<leader>f', builtin.git_files, {})
vim.keymap.set('n', '<leader>F', builtin.find_files, {})
vim.keymap.set('n', '<leader>l', builtin.live_grep, {})
vim.keymap.set('n', '<leader>r', builtin.lsp_references, {})
vim.keymap.set('n', '<leader>s', function()
  builtin.lsp_document_symbols({
    ignore_symbols = "variable",
    initial_mode = "normal",
  })
end, {})
vim.keymap.set('n', '<leader>S', function()
  builtin.lsp_document_symbols({
    initial_mode = "normal",
  })
end, {})

