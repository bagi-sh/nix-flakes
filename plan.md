```markdown
# Plano de Execução: Sistema Dinâmico de Temas e Wallpapers no NixOS (Niri + Home Manager)

## Diretrizes Gerais para o Agente de IA Executante

### Princípios de Operação e Segurança
*   **Utilização do Nix Shell:** Se durante a execução for necessária alguma ferramenta CLI/utilitário não instalado no sistema, utilize temporariamente o `nix-shell -p <pacote>`.
*   **Gerenciamento de Pacotes Adicionais:** Caso uma nova ferramenta precise ser instalada de forma permanente no sistema, inclua o pacote estritamente na lista de pacotes do usuário no arquivo `home.nix` (ou equivalente no Home Manager). NUNCA altere as configurações de pacotes do sistema (`configuration.nix` / escopo de root).
*   **Reutilização de Arquivos Existentes:** Inspecione os dotfiles existentes em `~/dotfiles` antes de criar do zero qualquer arquivo. Adapte as configurações vigentes (Waybar, Wofi, Foot, Neovim, Starship, Niri) para modularizar os arquivos em vez de sobrescrever regras personalizadas pré-existentes.
*   **Expansão de Aplicativos Tematizados:** Caso identifique aplicativos instalados no ambiente do usuário que utilizem temas baseados em arquivos de texto (ex: Rofi, Kitty, GTK-3.0/4.0, Mako, Swaync), inclua o suporte a esses aplicativos estendendo a estrutura do sistema de temas.
*   **Versionamento com Git LFS:** Todos os papéis de parede devem ser rastreados via Git LFS no repositório de dotfiles.

---

## Fase 1: Preparação do Repositório Git LFS e Estrutura de Diretórios

### 1.1 Configuração do Git LFS
No diretório raiz do repositório (`~/dotfiles`), execute a inicialização do Git LFS e configure as extensões de imagens para que não sejam salvas como objetos nativos do Git:

```bash
git lfs install
git lfs track "*.png" "*.jpg" "*.jpeg" "*.webp"
git add .gitattributes

```

### 1.2 Criação do Esquema de Diretórios

Crie a estrutura de diretórios para armazenar as definições de temas, mantendo a padronização e separando os arquivos de sintaxe por variação (`dark` e `light`):

```bash
mkdir -p ~/dotfiles/themes/{catppuccin,gruvbox}/{dark,light}
mkdir -p ~/dotfiles/themes/{catppuccin,gruvbox}/wallpapers
mkdir -p ~/.config/themes

```

O arquivo de estado do tema ativo residirá em `~/.config/active_theme` (contendo apenas uma linha com o nome do tema, ex: `catppuccin`), e a variação ativa será mantida via link simbólico apontando para `~/.config/themes/active`.

---

## Fase 2: Configuração Modular dos Aplicativos

### 2.1 Waybar e Wofi (CSS)

* No diretório do tema (ex: `~/dotfiles/themes/catppuccin/dark/style.css`), crie o arquivo de variáveis usando a sintaxe `@define-color`:
```css
@define-color bg #1e1e2e;
@define-color fg #cdd6f4;
@define-color accent #cba6f7;

```


* Altere as configurações do Waybar (`~/.config/waybar/style.css`) e do Wofi (`~/.config/wofi/style.css`) adicionando o import do link simbólico ativo no topo:
```css
@import url("../../.config/themes/active/style.css");

```



### 2.2 Foot Terminal (INI)

* Em `~/dotfiles/themes/<tema>/<variação>/foot.ini`, defina as seções `[colors]`:
```ini
[colors]
background=1e1e2e
foreground=cdd6f4
regular0=45475a

```


* No arquivo principal do Foot (`~/.config/foot/foot.ini`), adicione a instrução no início:
```ini
include=~/.config/themes/active/foot.ini

```



### 2.3 Starship Prompt (TOML)

* Em `~/dotfiles/themes/<tema>/<variação>/starship.toml`, crie o arquivo completo de estilo e paletas.
* Ganta que a variável de ambiente `STARSHIP_CONFIG` no shell (Zsh/Bash/Fish via `home.nix`) seja apontada para o caminho do link simbólico:
```bash
export STARSHIP_CONFIG="$HOME/.config/themes/active/starship.toml"

```



### 2.4 Neovim com Lazy.nvim (Lua)

* Em `~/dotfiles/themes/<tema>/<variação>/theme.lua`, exponha a tabela de cores ou comandos do esquema de cor:
```lua
return {
  colorscheme = "catppuccin-mocha",
  background = "dark",
}

```


* No Neovim, configure um módulo que leia `~/.config/themes/active/theme.lua` via `dofile` ou `require` e aplique o esquema correspondente. Utilize um plugin de auto-refresh de arquivos para ler a alteração em disco.

---

## Fase 3: Desenvolvimento dos Scripts de Automação e Menus (Wofi)

Crie uma pasta de scripts em `~/dotfiles/bin/` (assegurando que esteja incluída no `$PATH` do usuário via `home.nix`).

### 3.1 Script de Aplicação de Tema (`~/dotfiles/bin/theme-apply`)

Este script é o motor central. Ele aceita dois argumentos: `NOME_DO_TEMA` e `VARIACAO` (`dark` ou `light`).

**Comportamento esperado:**

1. Escreve `NOME_DO_TEMA` dentro do arquivo `~/.config/active_theme`.
2. Remove o link simbólico `~/.config/themes/active` existente e recria o link apontando para `~/dotfiles/themes/$1/$2`.
3. Seleciona aleatoriamente um wallpaper localizado na pasta `~/dotfiles/themes/$1/wallpapers/`.
4. Executa o `swww img` passando o wallpaper selecionado.
5. Emite os sinais de recarga dos aplicativos:
* **Waybar:** `pkill -SIGUSR2 waybar`
* **Niri:** `niri msg action reload-config` (se houver regras de borda/cores no Niri)



### 3.2 Script do Menu Principal de Temas (`~/dotfiles/bin/menu-theme`)

Exibe via Wofi as opções de temas disponíveis, além de uma opção separada de **Toggle Dark/Light**.

**Comportamento esperado:**

* Se o usuário selecionar a opção **"Toggle Dark/Light"**:
* Lê o nome do tema ativo em `~/.config/active_theme`.
* Verifica o destino atual do link `~/.config/themes/active`. Se for `dark`, troca para `light` (e vice-versa), chamando `theme-apply <tema_ativo> <nova_variacao>`.


* Se o usuário selecionar um **Nome de Tema**:
* Aplica o tema mantendo a variação atual (`dark` ou `light`) através da chamada do `theme-apply`.



### 3.3 Script do Menu Exclusivo de Wallpaper (`~/dotfiles/bin/menu-wallpaper`)

Permite selecionar manualmente um wallpaper dentro da coleção do tema atualmente ativo.

**Comportamento esperado:**

1. Lê o arquivo `~/.config/active_theme` para identificar qual é o tema corrente.
2. Varre o diretório `~/dotfiles/themes/<tema_ativo>/wallpapers/`.
3. Alimenta o Wofi com a lista de nomes dos arquivos de imagem encontrados na pasta.
4. Ao receber a escolha do usuário, chama `swww img ~/dotfiles/themes/<tema_ativo>/wallpapers/<imagem_escolhida>`.

---

## Fase 4: Integração no Home Manager e Atalhos do Niri

### 4.1 Atualização das Configurações do Home Manager (`home.nix`)

* Garanta que o `git-lfs` e o `swww` estejam presentes na lista `home.packages`.
* Assegure a criação dos links simbólicos dos arquivos de configuração dos aplicativos apontando para as pastas do repositório `~/dotfiles`.
* Defina a variável de ambiente `STARSHIP_CONFIG` dentro de `home.sessionVariables`.

### 4.2 Mapeamento de Atalhos no Niri (`config.kdl`)

Configure combinações de teclas na configuração do Niri para acionar os scripts criados:

```kdl
binds {
    Mod+Shift+T { spawn "menu-theme"; }
    Mod+Shift+W { spawn "menu-wallpaper"; }
}

```

---

## Lista de Verificação de Validação e Teste

Ao concluir as etapas acima, execute as seguintes verificações técnicas:

1. [ ] **Verificação do Git LFS:** Execute `git lfs status` e confirme se os arquivos de imagem estão sob o controle do LFS.
2. [ ] **Execução do Menu de Temas:** Pressione a combinação de teclas para abrir o `menu-theme` via Wofi. Selecione um tema e verifique se o link simbólico `~/.config/themes/active` foi atualizado corretamente.
3. [ ] **Teste do Toggle Dark/Light:** Acione a opção de alternar modo no menu e confirme se a paleta do Foot, Waybar, Wofi e Neovim mudam instantaneamente, mantendo o tema base.
4. [ ] **Filtragem de Wallpaper:** Abra o `menu-wallpaper` e verifique se a listagem exibe estritamente as imagens contidas na pasta do tema ativo em `~/.config/active_theme`.
5. [ ] **Persistência ao Trocar de Tema:** Alterne entre temas distintos e confirme se um wallpaper da pasta correspondente ao novo tema é aplicado aleatoriamente via `swww`.

```

```
