return {
  "catgoose/nvim-colorizer.lua",
  event = "BufReadPre",
  config = function()
    -- Garante o suporte a True Color no terminal
    vim.opt.termguicolors = true

    require("colorizer").setup({
      filetypes = {
        "*", -- Aplica a todos os filetypes por padrão
        -- Você pode desativar especificamente em certos buffers para otimizar desempenho:
        exclude = { "lazy", "netrw", "harpoon", "mason", "trouble" },
      },
      user_default_options = {
        RGB = true,   
        RRGGBB = true, 
        names = false,  
        RRGGBBAA = true,
        AARRGGBB = true,
        rgb_fn = true,   
        hsl_fn = true,    
        css = false,       
        css_fn = false,     

        mode = "background", 
        tailwind = false, 
        sass = false,      
        virtualtext = "■",  
      },
      -- Configurações específicas por tipo de arquivo
      buftypes = {
        "*",
        -- Impede a execução em buffers especiais ou de terminal
        exclude = { "prompt", "telescope", "terminal" },
      },
    })
  end,
}
