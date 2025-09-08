return {
  "nvim-tree/nvim-tree.lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    require("nvim-tree").setup({
      disable_netrw = true,
      hijack_netrw = true,
      view = {
        width = 30,
        side = "left",
      },
      renderer = {
        icons = {
          show = {
            git = true,
            folder = true,
            file = true,
            folder_arrow = true,
          },
        },
      },
    })

    update_focused_file = {
    	enable = true,
    	update_cwd = true,
    	ignore_list = {},
    },

    vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    local stats = vim.loop.fs_stat(vim.fn.getcwd())
    if stats and stats.type == "directory" and #vim.api.nvim_list_bufs() == 1 and vim.api.nvim_buf_get_name(0) == "" then
      require("nvim-tree.api").tree.open()
    end
  end,
})
  end,
}

