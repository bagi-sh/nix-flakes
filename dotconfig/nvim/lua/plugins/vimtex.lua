return {
  "lervag/vimtex",
  lazy = false, -- Carregar imediatamente para arquivos .tex
  init = function()
    -- Define o visualizador (ex: 'zathura', 'skim', 'sumatrapdf', 'mupdf')
    vim.g.vimtex_view_method = "zathura"
    -- Configurações Visuais:
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "tex",
      callback = function()
        vim.opt_local.wrap = true
        vim.opt_local.linebreak = true
        vim.opt_local.breakindent = true
      end,
    })
    -- Define o compilador padrão
    vim.g.vimtex_compiler_method = "latexmk"
    vim.g.vimtex_bibliography_method = "bibtex"
    -- Configurações extras do latexmk (opcional)
    vim.g.vimtex_compiler_latexmk = {
      aux_dir = "",
      out_dir = "build",
      callback = 1,
      continuous = 1, -- Compilação contínua ativada
      executable = "latexmk",
      options = {
        "-shell-escape",
        "-verbose",
        "-file-line-error",
        "-synctex=1", -- Habilita busca reversa entre PDF e Neovim
        "-interaction=nonstopmode",
      },
    }
  end,
}
