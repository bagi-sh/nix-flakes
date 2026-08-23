# Guia: Como Criar um Novo Tema

Para adicionar um novo tema modular ao sistema, siga os passos abaixo:

### 1. Criar a Estrutura de Diretórios
Substitua `meu-tema` pelo nome desejado (em minúsculas):
```bash
mkdir -p ~/dotfiles/themes/meu-tema/{dark,light,wallpapers}
```

### 2. Copiar os Arquivos do Template
Copie os arquivos de template para ambas as variações (`dark` e `light`):
```bash
cp ~/dotfiles/themes/_template/{style.css,wofi.css,swaync.css,foot.ini,starship.toml,theme.lua} ~/dotfiles/themes/meu-tema/dark/
cp ~/dotfiles/themes/_template/{style.css,wofi.css,swaync.css,foot.ini,starship.toml,theme.lua} ~/dotfiles/themes/meu-tema/light/
```

### 3. Ajustar as Cores
* **`dark/`**: Ajuste as cores e mantenha `[colors-dark]` no `foot.ini` e `background = "dark"` no `theme.lua`.
* **`light/`**: Ajuste as cores claras, altere para `[colors-light]` no `foot.ini` e `background = "light"` no `theme.lua`.

### 4. Adicionar Wallpapers
Adicione imagens (`.png`, `.jpg`, `.jpeg`, `.webp`) na pasta:
```bash
cp minhas-imagens/* ~/dotfiles/themes/meu-tema/wallpapers/
```

### 5. Pronto!
O menu Wofi (`menu-theme` / `Mod+Shift+T`) detectará o novo tema automaticamente. Você também pode aplicá-lo diretamente via terminal:
```bash
theme-apply meu-tema dark
```
