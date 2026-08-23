return {
  {
    name = "theme-sync",
    dir = vim.fn.stdpath("config"),
    lazy = false,
    priority = 1000,
    config = function()
      local transparency_file = vim.fn.stdpath("config") .. "/plugin/after/transparency.lua"
      local theme_config_path = vim.fn.expand("~/.config/themes/active/theme.lua")

      local function apply_theme()
        if vim.fn.filereadable(theme_config_path) ~= 1 then
          return
        end

        local chunk, err = loadfile(theme_config_path)
        if not chunk then
          return
        end

        local ok, theme = pcall(chunk)
        if not ok or type(theme) ~= "table" then
          return
        end

        if theme.background then
          vim.o.background = theme.background
        end

        if theme.colorscheme then
          pcall(vim.cmd.colorscheme, theme.colorscheme)
        end

        if vim.fn.filereadable(transparency_file) == 1 then
          vim.defer_fn(function()
            vim.cmd.source(transparency_file)
            vim.api.nvim_exec_autocmds("ColorScheme", { modeline = false })
            vim.cmd("redraw!")
          end, 10)
        end
      end

      -- Apply at startup
      vim.api.nvim_create_autocmd("VimEnter", {
        callback = function()
          apply_theme()
        end,
      })

      -- Auto-reload when window gains focus
      vim.api.nvim_create_autocmd("FocusGained", {
        callback = function()
          apply_theme()
        end,
      })

      -- User command :ThemeReload
      vim.api.nvim_create_user_command("ThemeReload", function()
        apply_theme()
        vim.notify("Neovim theme reloaded from active theme", vim.log.levels.INFO)
      end, {})

      -- Apply immediately on module load
      apply_theme()
    end,
  },
}
