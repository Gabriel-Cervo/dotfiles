# joao-dot-files

Configurações portáveis gerenciadas com [**chezmoi**](https://www.chezmoi.io/) e [**mise**](https://mise.jdx.dev/) para **macOS (Zsh)** e **Windows nativo (PowerShell 7)**.

## O que está incluído

- **Zsh (macOS):** modular em `~/.config/zsh/` (`env`, `options`, `history`, `completions` com cache de 24h, `keybindings`, `tools`, `prompt`, `plugins`) + plugins baixados automaticamente via `.chezmoiexternal.toml` (`zsh-autosuggestions`, `fast-syntax-highlighting`, `zsh-completions`).
- **PowerShell 7 (Windows nativo):** perfil equivalente em `Documents\PowerShell\Microsoft.PowerShell_profile.ps1` com `PSReadLine` (sugestões inline e busca por prefixo), Starship, `mise` e CLIs modernas.
- **Starship:** prompt compartilhado (`~/.config/starship.toml`), 2 linhas com duração à direita, cores ANSI do terminal, indicadores completos de Git e símbolos 100% Unicode (sem depender de Nerd Font).
- **Rex:** configuração única em `home/.chezmoitemplates/rex_init.lua`, aplicada automaticamente em `~/.config/rex/init.lua` (macOS) e `%AppData%\rex\init.lua` (Windows).
- **mise:** runtimes globais em `~/.config/mise/config.toml` (`node`, `bun`, `python`, `uv` e `ruby` no macOS).

> **Integrações opcionais:** as integrações de CLIs modernas (`zoxide`, `fzf`, `eza`, `bat`, `fd`, `rex`) são carregadas condicionalmente — o shell funciona normalmente mesmo em máquinas onde nem todas estiverem instaladas.

---

## Setup em uma máquina nova

### macOS

1. Instale o `chezmoi` e o `mise` (e opcionalmente `starship` + CLIs modernas):
   ```zsh
   brew install chezmoi mise starship zoxide fzf eza bat ripgrep fd
   ```
2. Aplique os dotfiles:
   ```zsh
   chezmoi init --apply https://github.com/Gabriel-Cervo/dotfiles.git
   ```
3. Instale os runtimes configurados no `mise`:
   ```zsh
   mise install
   ```
4. Se usar Rex, instale o terminfo uma vez na conta:
   ```zsh
   rex terminfo setup
   ```

### Windows nativo (PowerShell 7)

1. Instale o `chezmoi` e o `mise` via `winget` (e opcionalmente `starship` + CLIs modernas):
   ```powershell
   winget install twpayne.chezmoi jdx.mise Starship.Starship
   # Opcionais (integração automática no perfil):
   winget install ajeetdsouza.zoxide junegunn.fzf eza-community.eza sharkdp.bat BurntSushi.ripgrep.MSVC sharkdp.fd
   ```
2. Aplique os dotfiles:
   ```powershell
   chezmoi init --apply https://github.com/Gabriel-Cervo/dotfiles.git
   ```
   > Se sua pasta `Documents` estiver redirecionada pelo OneDrive, ajuste ou aponte seu `$PROFILE` para o arquivo gerado.
3. Instale os runtimes configurados no `mise`:
   ```powershell
   mise install
   ```

---

## Uso no dia a dia

- **Editar um arquivo gerenciado:** edite neste repositório (ou rode `chezmoi edit <arquivo>`) e aplique com `chezmoi apply`.
- **Ver o que vai mudar antes de aplicar:** `chezmoi diff`
- **Puxar atualizações em outra máquina:** `chezmoi update`
- **Overrides locais por máquina (não versionados):**
  - macOS: `~/.config/zsh/local.zsh`
  - Windows: `~\.config\powershell\local.ps1`
- **Configurar o Rex:** edite `home/.chezmoitemplates/rex_init.lua` e rode `chezmoi apply` (atualiza macOS e Windows a partir da mesma fonte).
