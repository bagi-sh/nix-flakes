 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#171306',
    base01 = '#231f11',
    base02 = '#2e2a1a',
    base03 = '#9a906f',
    base04 = '#d2c6a1',
    base05 = '#ebe2cb',
    base06 = '#ebe2cb',
    base07 = '#ebe2cb',
    base08 = '#ffb4ab',
    base09 = '#dcc66e',
    base0A = '#ffb68f',
    base0B = '#ffb68f',
    base0C = '#dcc66e',
    base0D = '#ffb68f',
    base0E = '#ffb68f',
    base0F = '#93000a',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  hi('TelescopeNormal',         { fg = '#ebe2cb',          bg = '#171306' })
  hi('TelescopeBorder',         { fg = '#9a906f',             bg = '#171306' })
  hi('TelescopePromptNormal',   { fg = '#ebe2cb',          bg = '#171306' })
  hi('TelescopePromptBorder',   { fg = '#9a906f',             bg = '#171306' })
  hi('TelescopePromptPrefix',   { fg = '#ffb68f',             bg = '#171306' })
  hi('TelescopePromptCounter',  { fg = '#d2c6a1',  bg = '#171306' })
  hi('TelescopePromptTitle',    { fg = '#171306',             bg = '#ffb68f' })
  hi('TelescopePreviewTitle',   { fg = '#171306',             bg = '#ffb68f' })
  hi('TelescopeResultsTitle',   { fg = '#171306',             bg = '#dcc66e' })
  hi('TelescopeSelection',      { fg = '#ebe2cb',          bg = '#2e2a1a' })
  hi('TelescopeSelectionCaret', { fg = '#ffb68f',             bg = '#2e2a1a' })
  hi('TelescopeMatching',       { fg = '#ffb68f',             bold = true })
end

 -- Register a signal handler for SIGUSR1 (matugen updates)
 local signal = vim.uv.new_signal()
 signal:start(
   'sigusr1',
   vim.schedule_wrap(function()
     package.loaded['matugen'] = nil
     require('matugen').setup()
   end)
 )

 return M
