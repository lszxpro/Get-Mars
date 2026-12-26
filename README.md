# Mars

> **Português:** `README.md` · **English:** [README.en.md](README.en.md) · **Site:** [lszxpro.github.io/Get-Mars](https://lszxpro.github.io/Get-Mars/)

Cliente desktop e CLI BYOK (*Bring Your Own Key*) em Rust + Slint para programar com agentes de IA no Windows e no Linux — feito como alternativa independente ao Claude Code, Codex e Antigravity (AGY).

> O Mars usa o núcleo do OpenCode 1.19.6 por baixo, mas é um cliente independente, sem afiliação com a Anomalyco e sem ser mantido pelo proprietário ou equipe do OpenCode.

> Este repositório publica apenas as **versões compiladas e instaladores** do Mars (sem código-fonte).

![Mars — Área de trabalho](assets/mars.png)

## Downloads (v0.2.3 Experimental)

| Plataforma | Arquivo | Formato |
| --- | --- | --- |
| **Windows 10/11 (x64)** | [Mars-Setup-x64.exe](https://github.com/lszxpro/Get-Mars/releases/download/v0.2.3/Mars-Setup-x64.exe) | Instalador (GUI + CLI opcional) |
| **Windows 10/11 (x64)** | [Mars-Windows-x64.zip](https://github.com/lszxpro/Get-Mars/releases/download/v0.2.3/Mars-Windows-x64.zip) | Portátil |
| **Linux Debian / Ubuntu (x64)** | [Mars-linux-amd64.deb](https://github.com/lszxpro/Get-Mars/releases/download/v0.2.3/Mars-linux-amd64.deb) | Pacote `.deb` (GUI + CLI opcional) |
| **Linux Universal (x64)** | [Mars-linux-x86_64.AppImage](https://github.com/lszxpro/Get-Mars/releases/download/v0.2.3/Mars-linux-x86_64.AppImage) | AppImage portátil |
| **Linux Portátil (x64)** | [Mars-linux-x86_64.tar.gz](https://github.com/lszxpro/Get-Mars/releases/download/v0.2.3/Mars-linux-x86_64.tar.gz) | Arquivo `.tar.gz` |
| **Android Companion** | [MarsCompanion-debug.apk](https://github.com/lszxpro/Get-Mars/releases/download/v0.2.3/MarsCompanion-debug.apk) | APK Android |
| **Integridade** | [SHA256SUMS.txt](https://github.com/lszxpro/Get-Mars/releases/download/v0.2.3/SHA256SUMS.txt) | Checksums SHA-256 |

Todas as versões ficam disponíveis em [Releases](https://github.com/lszxpro/Get-Mars/releases).

## Recursos

- **BYOK (Bring Your Own Key):** conecte sua própria chave de API ou OAuth nos provedores suportados pelo OpenCode, ou qualquer endpoint compatível com OpenAI (Ollama, LM Studio, vLLM, proxies). Nenhuma chave vem pré-configurada.
- **Chat em streaming e controle do agente:** respostas incrementais com destaque de sintaxe, seletor de agente (`Build` / `Plan`), nível de esforço (*Effort*), modo **Turbo** vs **Pedir permissão** com card inline de aprovação (`Deny`, `Allow session`, `Allow once`).
- **Revisão de código e checkpoints:** painel lateral de *Review* com diff linha a linha, reversão por arquivo, botão **`↶ Revert`** direto por turno e restauração rápida (`Undo revert`).
- **Gerenciador de MCP em Settings:** adicione, ative/desative e remova servidores MCP locais (`stdio`) ou remotos (`HTTP/SSE`) direto pela interface.
- **Marketplace e painel de uso:** catálogo de Skills, Plugins e MCP, autocomplete com `/` e `@`, colagem de imagens (`Ctrl+V`) e tela **Usage** com consumo de tokens.
- **CLI integrada (`mars`):** interface de terminal compartilhando o mesmo banco local de sessões e provedores.

![Mars — CLI](assets/cli.png)

## Instalação

### Windows (x64)
- Execute `Mars-Setup-x64.exe` (Windows 10 ou superior).
- Para instalar apenas a interface gráfica sem adicionar a CLI ao `PATH`, abra **Dependências · OpenCode (MIT)** no instalador e desmarque a CLI (ou rode `Mars-Setup-x64.exe /TASKS="!installcli"`).
- Na versão portátil (`Mars-Windows-x64.zip`), mantenha a pasta `.tools` junto do `Mars.exe`.

### Linux (x86_64)
- **Instalador universal (qualquer distro — Ubuntu, Fedora, Arch, etc.):**
  ```bash
  curl -fsSL https://lszxpro.github.io/Get-Mars/install.sh | bash
  # Ou sem a CLI:
  MARS_NO_CLI=1 curl -fsSL https://lszxpro.github.io/Get-Mars/install.sh | bash
  ```
- **Debian / Ubuntu (`.deb`):**
  ```bash
  sudo apt install ./Mars-linux-amd64.deb
  # Ou sem instalar a CLI:
  MARS_NO_CLI=1 sudo -E apt install ./Mars-linux-amd64.deb
  ```
- **AppImage:**
  ```bash
  chmod +x Mars-linux-x86_64.AppImage
  ./Mars-linux-x86_64.AppImage
  ```

### Android Companion (`.apk`)
- Baixe `MarsCompanion-debug.apk`, permita a instalação de fontes desconhecidas no Android e pareie com o Mars no PC pela rede local via QR Code.

## Privacidade e dados locais

- Sem telemetria (`OPENCODE_DISABLE_TELEMETRY=true`, `DO_NOT_TRACK=1`, `OTEL_SDK_DISABLED=true`, `OPENCODE_DISABLE_AUTOUPDATE=true`).
- Sessões isoladas em `%LOCALAPPDATA%\Mars\opencode-v1.db` (Windows) ou `~/.local/share/Mars/opencode-v1.db` (Linux).
- Suas chaves ficam apenas na sua máquina (`~/.config/opencode/`).

## Licença e componentes de terceiros

- **Mars:** licença proprietária gratuita para binários (uso pessoal, educacional e comercial interno; empresas devem notificar o Mars). Veja [LICENSE](LICENSE).

- **Núcleo de execução e TUI:** [OpenCode 1.19.6](https://github.com/anomalyco/opencode/tree/v1.19.6) — licença MIT ([OpenCode-LICENSE.txt](licenses/OpenCode-LICENSE.txt)).
- **Ícones de modelos:** [Lobe Icons](https://github.com/lobehub/lobe-icons) — licença MIT ([Lobe-Icons-LICENSE.txt](licenses/Lobe-Icons-LICENSE.txt)).
