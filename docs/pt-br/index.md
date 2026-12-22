---
title: Launcher e Pesquisa
description: Launcher e Pesquisa — Quickshell/QML + Rust.
slug: de/argvus-launcher/docs/pt-br/index.md
---

O launcher principal usa Quickshell/QML com um motor local de busca em Rust. Pesquisa aplicativos, janelas abertas, configurações, ações, projetos, hosts SSH, arquivos e atalhos. Com a fonte arquivos habilitada, a busca de arquivos varre automaticamente a HOME do usuário e ignora pastas do sistema como .config e .cache. Em todos os modos, escolha Todas para pesquisar nas fontes habilitadas ou Arquivos para buscar apenas arquivos. O índice em disco é atualizado sob demanda e abrange a HOME ou as pastas configuradas. Somente nomes e caminhos são indexados, nunca o conteúdo dos documentos. Arquivos recentes dependem do registro XDG. Arquivos ocultos são excluídos por padrão e links simbólicos de diretórios não são seguidos. SSH e Snippets abrem na interface escolhida em Control Center > Aparência > Estilo dos aplicativos > Interfaces dos aplicativos (GTK 4 por padrão). Em Launcher and Search, escolha a ordem A–Z ou Abertos recentemente; Abertos recentemente é o padrão. A categoria salva continua filtrando os demais resultados; desative a fonte Windows nas configurações de pesquisa para ocultar esse grupo.

- o lançador de aplicativos (`SUPER + D`);
- o seletor de projetos, o seletor de hosts SSH e o seletor de snippets (`argvus projects`, `argvus ssh`, `argvus snippets`);
- o gerenciador de chaves SSH (`argvus keys`), que cria, lista, carrega e apaga pares de chaves;
- o gerenciador de chaves GPG (`argvus gpg`), que lista, cria e exporta chaves e configura o pinentry-gtk para o gpg-agent;
- o seletor de emojis e o menu da calculadora.

Os atalhos são declarados pelo `argvus-hyprland`. Este pacote fornece os comandos e os menus por trás deles.

## Atalhos

| Atalho | Ação | Comando | Seção |
| --- | --- | --- | --- |
| `SUPER + D` | ARGVUS Launcher | `argvus launcher` | Lançador de aplicativos |
| `SUPER + O` | Seletor de projetos | `argvus projects` | Seletor de projetos |
| `SUPER + CTRL + 1` a `9` | Abre o projeto nessa posição | `argvus projects open N` | Seletor de projetos |
| `SUPER + ALT + S` | Seletor de hosts SSH | `argvus ssh` | SSH |
| `SUPER + ALT + N` | Seletor de snippets | `argvus snippets` | Snippets |
| `SUPER + ALT + G` | Seletor de projetos, depois a TUI de git | `argvus git` | Git |
| `SUPER + .` | ARGVUS Emoji | `argvus emoji-picker` | ARGVUS Emoji |
| `SUPER + C` | Calculadora | `argvus calculator` | Calculadora |

## Launcher e Pesquisa

O launcher principal usa Quickshell/QML com um motor local de busca em Rust. Pesquisa aplicativos, janelas abertas, configurações, ações, projetos, hosts SSH, arquivos e atalhos. Com a fonte arquivos habilitada, a busca de arquivos varre automaticamente a HOME do usuário e ignora pastas do sistema como .config e .cache. Em todos os modos, escolha Todas para pesquisar nas fontes habilitadas ou Arquivos para buscar apenas arquivos. O índice em disco é atualizado sob demanda e abrange a HOME ou as pastas configuradas. Somente nomes e caminhos são indexados, nunca o conteúdo dos documentos. Arquivos recentes dependem do registro XDG. Arquivos ocultos são excluídos por padrão e links simbólicos de diretórios não são seguidos. SSH e Snippets abrem na interface escolhida em Control Center > Aparência > Estilo dos aplicativos > Interfaces dos aplicativos (GTK 4 por padrão). Em Launcher and Search, escolha a ordem A–Z ou Abertos recentemente; Abertos recentemente é o padrão. **Open now** vem desativado; ative em Control Center > Preferences > Launcher and Search para mostrar as janelas atuais quando a busca estiver vazia. O histórico de uso pode ser apagado nessa mesma página.

O launcher usa um layout TUI compacto: texto monoespaçado, busca e categorias alinhadas, favoritos compactos e rodapé de ajuda separado. A espessura e o arredondamento das bordas seguem as configurações de layout ativas do ARGVUS.

O launcher segue o idioma da interface do ARGVUS escolhido no Control Center. Aplicativos abertos pelo launcher também iniciam no idioma selecionado no momento, sem precisar sair da sessão.

`argvus launcher` · `argvus control-center launcher`

↑↓ Navegar · Enter Abrir · Esc Voltar · Ctrl+F Favorito

- Configurar pesquisa: Aplicativos, Janelas, Configurações, Ações, Projetos, SSH, arquivos, Ajuda.
- Adicionar pasta indexada / Adicionar exclusão — Caminho absoluto.
- Pausar indexação / Apagar índice e pausar / Reconstruir índice.
- ↑↓ Navegar · Enter Alternar/Adicionar · Delete Remover · Ctrl+↑↓ Reordenar · F5 Atualizar · Esc Voltar

`argvus config get /launcher --effective`

`$XDG_CONFIG_HOME/argvus/config/launcher.json` → `$XDG_CACHE_HOME/argvus/launcher/index.json`

Quickshell: `launcher/Theme.qml`

Configurar pesquisa → `argvus control-center launcher`.

## Seletor de projetos (`SUPER + O`)

`argvus projects` (`SUPER + O`) lista os projetos que você adicionou e abre o escolhido em um workspace próprio do Hyprland, com um `argvus terminal` no diretório dele. Se o workspace do projeto já existir, o seletor apenas o foca.

Para acesso só pelo teclado, `SUPER + CTRL + 1` a `SUPER + CTRL + 9` abrem o projeto dessa posição da lista, sem o menu. As posições são os números mostrados no menu. Elas seguem a ordem da lista, então incluir ou remover um projeto pode mudá-las. `argvus projects open <número ou nome do diretório>` faz o mesmo pelo terminal, e as falhas aparecem como notificação.

A lista efetiva de projetos é limitada a 9, já que é só isso que `SUPER + CTRL + 1..9` conseguem endereçar. `argvus projects add` (e a página Projects do Control Center, que o chama) recusa adicionar um projeto ou raiz que levaria o total além de 9, e mostra o erro correspondente.

Um projeto vem de dois lugares da seção `projects` do `argvus config`:

- `paths`: diretórios de projeto individuais.
- `roots`: diretórios cujos subdiretórios imediatos são projetos. Uma raiz que não existe é ignorada.

Nenhuma raiz ou caminho vem configurado por padrão; adicione pelo menos um antes de o `SUPER + O` ter algo para listar.

Gerencie a lista pelo terminal:

```sh
argvus projects add ~/Work/api          # um projeto
argvus projects add --root ~/Clientes   # todos os subdiretórios de ~/Clientes
argvus projects remove ~/Work/api       # remove de paths e roots
argvus projects list                    # mostra as raízes e os caminhos
```

`argvus projects pick` mostra a mesma lista e imprime o caminho escolhido em vez de abri-lo. Outras ferramentas podem usá-lo, como o `argvus git` faz. Cancelar não imprime nada.

Se nenhuma raiz ou caminho existir, `SUPER + O` informa que nenhum projeto foi encontrado. Um editor opcional, `/projects/editor`, é iniciado no mesmo workspace quando ele é criado.

As entradas são lidas da configuração efetiva; o launcher não mantém cópia delas.

Abrir um projeto também registra o caminho dele como o projeto ativo da sessão, que o bloco de telemetria Dev Dashboard (`argvus widget-telemetry`) lê para relatar o git, as portas em escuta e os containers desse projeto.

## SSH (`SUPER + ALT + S`)

**ARGVUS SSH** · GTK 4 / TUI · `↑` `↓` `Enter` `Esc`

O ARGVUS SSH precisa do serviço SSH local. Quando nem `sshd.service` nem `sshd.socket` estão ativos, nada abre e uma notificação mostra "O serviço de SSH está desabilitado." Inicie-o com `sudo systemctl enable --now sshd`. O seletor abre na interface escolhida para ARGVUS SSH (GTK por padrão); a TUI mostra o endereço, o usuário, a porta e o arquivo de identidade do host, e os botões são **Conectar** e **Copiar comando**.

`SUPER + ALT + S` abre um seletor com os hosts definidos em `~/.ssh/config`. O host escolhido abre em um novo terminal ARGVUS executando `ssh <host>`, no workspace atual.

### Configuração

Adicione uma entrada `Host` para cada servidor em `~/.ssh/config`:

```ini
Host myhost
    HostName myhost.local
    User boss
    IdentityFile ~/.ssh/myhost
    IdentitiesOnly yes
```

Antes, confirme que `ssh myhost` funciona em um terminal comum. O launcher apenas executa `ssh`; autenticação, chaves e verificação do host são feitas pelo OpenSSH.

### Uso

1. Pressione `SUPER + ALT + S`.
2. Digite parte do nome do host, ou use as setas.
3. Pressione `Enter`. O terminal abre e executa `ssh <host>`.

Quando a sessão termina, a janela continua aberta e mostra o status de saída, por exemplo `ssh encerrou com status 0. Pressione Enter para fechar.` Pressione `Enter` para fechá-la. Isso importa para forges como GitHub, GitLab e Gitea: eles autenticam você e encerram a conexão logo em seguida, porque não oferecem shell. A janela mantém a mensagem deles na tela em vez de fechar.

### Regras

- Entradas com wildcard (`Host *`, `Host *.internal`) são blocos de correspondência, não destinos, e nunca aparecem na lista.
- Cada alias em uma linha `Host` aparece separadamente (`Host a b` lista `a` e `b`). Duplicatas são removidas.
- Hosts definidos apenas em arquivos carregados por `Include` não aparecem; o seletor lê somente o arquivo principal.
- Só são abertos aliases formados por letras, dígitos, `.`, `-` e `_`. Qualquer outro nome é recusado com uma notificação.
- Quebras de linha no formato Windows (CRLF) no arquivo de configuração são aceitas.
- `ARGVUS_SSH_CONFIG` substitui o caminho do arquivo de configuração, útil para testes.

### Comandos

```sh
argvus ssh
argvus ssh --tui
argvus ssh list          # mostra os hosts configurados, um por linha
argvus ssh open myhost   # abre um host específico sem o seletor
```

### Solução de problemas

| Sintoma | Causa e solução |
| --- | --- |
| Notificação "nenhum host encontrado em ~/.ssh/config" | O arquivo não existe ou não tem linhas `Host`. Rode `argvus ssh list` para verificar. |
| Notificação "O serviço de SSH está desabilitado." | O sshd está parado. Inicie-o com `sudo systemctl enable --now sshd`. |
| Um host não aparece no seletor | Ele é um wildcard, vem de um arquivo `Include` ou tem caracteres fora do conjunto permitido. Coloque-o no arquivo principal com um alias simples. |
| A janela mostra um status de erro logo de início | Rode `ssh <host>` em um terminal comum para ver a mensagem completa (host inacessível, chave errada etc.). |
| A janela mostra `message.ssh_session_ended` em vez de texto | O pacote `argvus` instalado é mais antigo que esta versão. Atualize o `argvus`. |

Requer `openssh` e `argvus` (o comando `argvus terminal`).

## Chaves SSH (`argvus keys`)

`argvus keys` gerencia os pares de chaves em `~/.ssh` e as chaves carregadas no ssh-agent. Não tem atalho. A página **Chaves SSH** do Control Center (Aplicativos) usa os mesmos comandos.

```sh
argvus keys                              # mostra as opções e um exemplo
argvus keys list                         # um par por linha: nome, tipo, impressão digital, comentário, senha, carregada
argvus keys generate NOME                # cria ~/.ssh/NOME em ed25519, sem senha
argvus keys generate NOME --type rsa     # RSA de 4096 bits
argvus keys generate NOME --comment C    # comentário: letras, dígitos e . _ @ + -
argvus keys generate NOME --passphrase   # o ssh-keygen pede a senha em um terminal ARGVUS
argvus keys load NOME                    # adiciona a chave ao agente; abre um terminal ARGVUS só se ela tiver senha
argvus keys unload NOME                  # remove a chave do agente
argvus keys unload-all                   # remove todas as chaves do agente
argvus keys delete NOME                  # apaga os dois arquivos; recusado enquanto a chave estiver carregada
```

Regras que valem para todos os comandos:

- O nome da chave vira nome de arquivo em `~/.ssh`, então só pode ter letras, dígitos, ponto, hífen e sublinhado. Não pode começar com ponto nem terminar em `.pub`. Um par existente nunca é sobrescrito.
- Só são listados, carregados, descarregados ou apagados os pares que têm arquivo de chave pública (`NOME.pub`).
- A senha nunca é passada como argumento de comando, gravada em log nem exibida no Control Center. `load` e `generate --passphrase` abrem um terminal ARGVUS, e o OpenSSH lê o segredo desse terminal.
- `list` mostra `unknown` na coluna `carregada` quando o agente não pode ser alcançado. Ele nunca adivinha.
- `delete` remove a chave privada de forma definitiva. Guarde uma cópia de qualquer chave que ainda seja necessária.
- `ARGVUS_SSH_DIR` substitui `~/.ssh`, o que é útil para testes.

O agente é o serviço de usuário `argvus-ssh-agent.service`, iniciado pelo `argvus-session`. Na sessão, `SSH_AUTH_SOCK` aponta para ele.

Requer `openssh` (`ssh-keygen` e `ssh-add`) e `argvus` (o comando `argvus terminal`).

| Sintoma | Causa e correção |
| --- | --- |
| `load` abre um terminal, mas a chave não é carregada | Digite a senha nesse terminal. Se ela não foi pedida, rode `ssh-add -l` para ver o que o agente tem. |
| O terminal mostra `Could not open a connection to your authentication agent` | O Hyprland foi iniciado antes do agente, então os terminais dele não têm `SSH_AUTH_SOCK`. O launcher usa `$XDG_RUNTIME_DIR/ssh-agent.socket` como alternativa; atualize o `argvus-launcher` e abra um terminal novo. |
| `list` mostra `unknown` na coluna `carregada` | O agente não está acessível. Verifique `systemctl --user status argvus-ssh-agent.service` e a variável `SSH_AUTH_SOCK`. |
| `delete` informa que a chave está carregada | Rode antes `argvus keys unload NOME` e depois apague de novo. |
| `generate` informa que o nome já existe | Escolha outro nome. Pares existentes nunca são substituídos. |

## Chaves GPG (`argvus gpg`)

`argvus gpg` lista, cria e exporta chaves GPG e importa chaves públicas. O gpg-agent usa sempre o `pinentry-gtk`: o ARGVUS grava esse pinentry no `gpg-agent.conf` antes de gerar uma chave. Não tem atalho. A página **Chaves GPG** do Control Center usa os mesmos comandos.

```sh
argvus gpg                                         # mostra as opções e um exemplo
argvus gpg list                                    # uma chave por linha: impressão digital, id, tipo, validade, secreta, confiança, identidade
argvus gpg generate "Nome <voce@example.com>"      # chave RSA 4096, válida por 2 anos; o pinentry pede a senha
argvus gpg generate "Nome <voce@example.com>" --algo dsa --bits 2048 --expire 2031-06-30
argvus gpg generate "Nome <voce@example.com>" --expire 0                       # nunca expira
printf '%s\n' "$SENHA" | argvus gpg generate "Nome <voce@example.com>" --passphrase-stdin
argvus gpg generate "Nome <voce@example.com>" --no-passphrase --yes   # chave privada sem proteção; --yes é obrigatório
argvus gpg export-public voce@example.com ~/publica.asc   # chave pública em ASCII armor, modo 600
argvus gpg export-public voce@example.com ~/publica.asc --force        # substitui um arquivo existente
argvus gpg import ~/colega.asc                     # importa chaves públicas; chaves privadas são recusadas
argvus gpg status                                  # se o gnupg está instalado e qual pinentry está em uso (argvus, usuário ou padrão)
argvus gpg export-public voce@example.com -         # imprime a chave pública na saída padrão (usada pela ação de copiar)
argvus gpg export-private IMPRESSAO_DIGITAL ~/privada.asc --yes   # chave privada em ASCII armor, modo 600; --yes é obrigatório
argvus gpg import-private ~/privada.asc            # importa um arquivo que contém chave privada
argvus gpg delete IMPRESSAO_DIGITAL --yes         # exclui a chave e a parte secreta; --yes é obrigatório
argvus gpg edit expire IMPRESSAO_DIGITAL 2y        # nova validade da chave e de cada subchave (0, Nd/Nw/Nm/Ny ou AAAA-MM-DD)
argvus gpg edit passwd IMPRESSAO_DIGITAL           # altera a senha; o pinentry pede a antiga e a nova
argvus gpg edit sign IMPRESSAO_DIGITAL ASSINANTE --yes   # certifica a chave com a chave privada de ASSINANTE
argvus gpg edit revoke IMPRESSAO_DIGITAL --reason unused --yes   # revoga; motivo none, compromised, superseded ou unused
argvus gpg edit trust IMPRESSAO_DIGITAL full       # confiança none, marginal, full ou ultimate
argvus gpg keyserver send IMPRESSAO_DIGITAL --yes  # publica a chave no servidor de chaves do gpg.conf
argvus gpg keyserver recv IMPRESSAO_DIGITAL        # busca a chave nesse servidor
```

`generate` aceita estas opções:

- `--algo rsa|dsa` escolhe o algoritmo da chave. O padrão é `rsa`.
- `--bits` escolhe o tamanho da chave. RSA aceita `1024`, `2048`, `3072` e `4096`, com `4096` como padrão. DSA aceita `1024`, `2048` e `3072`, com `2048` como padrão; o gpg não cria chaves DSA maiores, então `4096` é recusado antes de o gpg rodar.
- `--expire` aceita `0` para nenhuma validade, um número seguido de `d`, `w`, `m` ou `y` (como `2y`), ou uma data ISO `AAAA-MM-DD`, que precisa ser uma data real.
- `--passphrase-stdin` lê a senha da primeira linha da entrada padrão. A Control Center usa essa opção. Uma linha vazia é recusada.
- `--no-passphrase --yes` cria uma chave sem proteção. As duas formas de senha não podem ser combinadas.

Toda chave recebe uma chave primária de certificação e assinatura e uma subchave de criptografia, então pode criptografar arquivos além de assinar commits e pacotes. A subchave acompanha a chave primária: `rsa` com o mesmo tamanho para RSA, e `elg` com o mesmo tamanho para DSA, que é o par exigido pelo padrão DSA.

Regras que valem para todos os comandos:

- As senhas nunca são passadas como argumentos de comando, gravadas em log ou exibidas no Control Center. Com `--passphrase-stdin`, a senha vai ao gpg no descritor de arquivo 0, por um pipe. Sem essa opção, o gpg pede a senha à janela do pinentry, que o `gpg-agent` abre.
- `--no-passphrase` grava a chave privada sem proteção. Ela é recusada sem `--yes`.
- `import` recusa qualquer arquivo que contenha um pacote de chave secreta, em ASCII ou binário. Chaves privadas saem do chaveiro só por `export-private`, que exige `--yes` e grava modo `600`; `import-private` as traz de volta.
- Comandos que alteram ou publicam chaves (`export-private`, `delete`, `edit sign`, `edit revoke`, `keyserver send`) exigem `--yes`. A Control Center o passa só depois da própria confirmação.
- Comandos que usam a chave secreta rodam o gpg com `--no-tty`, para que ele nunca tente abrir um terminal. A senha vem da janela do pinentry, exceto em `generate --passphrase-stdin`.
- `generate` faz o gpg-agent usar o `pinentry-gtk`. Ele grava essa linha entre os marcadores `# BEGIN argvus-managed pinentry` e `# END argvus-managed pinentry`, mantém o resto do `gpg-agent.conf` e salva o arquivo anterior como `gpg-agent.conf.bak`. Quando o bloco já indica `pinentry-gtk`, o arquivo e o gpg-agent ficam como estão. O comando se recusa a rodar quando o `gpg-agent.conf` já define `pinentry-program` fora desse bloco, para que dois valores nunca entrem em conflito.
- Instalar o pacote nunca escreve em `~/.gnupg`. A configuração só muda quando uma chave é gerada.
- `GNUPGHOME` substitui `~/.gnupg`, o que é útil para testes.

`gnupg` e `pinentry` são dependências obrigatórias: os comandos de chave precisam do gpg, e a janela de senha é o `pinentry-gtk`.

| Sintoma | Causa e correção |
| --- | --- |
| `generate` não abre a janela de senha | Rode `argvus gpg status`. O `pinentry-gtk` precisa estar instalado, e a sessão precisa expor `WAYLAND_DISPLAY` ou `DISPLAY`. |
| `generate` avisa que o `pinentry-gtk` não está instalado | Instale o pacote `pinentry`. |
| `generate` avisa sobre uma linha `pinentry-program` fora do bloco do ARGVUS | Remova essa linha de `~/.gnupg/gpg-agent.conf` e rode o comando de novo. |
| `generate` avisa que o tamanho da chave não é suportado | Confira o tamanho para o algoritmo: DSA vai até 3072 bits. |
| `generate` avisa que a subchave de criptografia não foi adicionada | A chave foi criada. Adicione a subchave com `gpg --quick-add-key IMPRESSÃO_DIGITAL cv25519 encr 2y`, ou apague a chave com `gpg --delete-secret-and-public-key` e gere de novo. |
| `import` recusa um arquivo | O arquivo contém uma chave privada. Exporte só a chave pública na outra máquina com `argvus gpg export-public`. |
| `list` não mostra chaves | O keyring em `GNUPGHOME` (ou em `~/.gnupg`) está vazio. Rode `argvus gpg generate` para criar uma chave. |

## Trechos (`SUPER + ALT + N`)

**ARGVUS Snippets** · GTK 4 / Wayland · `↑` `↓` `Enter` `Esc`

`SUPER + ALT + N` abre um seletor com seus snippets. O snippet escolhido é digitado na janela de origem assim que ela recupera o foco, na posição do cursor, em vez de passar pela área de transferência.

### Configuração

Adicione um snippet com um nome e o texto dele:

```sh
argvus snippets add "email" "voce@example.com"
```

Confira se ele foi gravado:

```sh
argvus snippets list
```

Os snippets ficam na seção `snippets` do `argvus config`, como entradas `{name, content}`. Você pode lê-los com `argvus config get /snippets/items`.

### Uso

1. Clique no campo de texto do aplicativo que deve receber o texto.
2. Pressione `SUPER + ALT + N`.
3. Selecione o snippet pelo nome e pressione `Enter`. O texto é digitado onde está o cursor.

### Comandos

```sh
argvus snippets add "NOME" "CONTEÚDO"  # adiciona um snippet, ou substitui o de mesmo nome
argvus snippets remove NOME            # remove um snippet
argvus snippets list                   # mostra índice e nome, um por linha
argvus snippets open NOME              # digita um snippet pelo nome
argvus snippets open 2                 # digita o snippet na posição 2 de `list`
argvus snippets                        # abre o seletor (igual ao atalho)
argvus snippets --help                 # mostra as opções e um exemplo
```

### Regras

- Os nomes são únicos e diferenciam maiúsculas de minúsculas. Adicionar um snippet com nome existente substitui o conteúdo dele.
- O conteúdo não pode ser vazio: um snippet vazio é informado como não encontrado.
- `open` trata um nome formado só por dígitos como posição. Use nomes com letras, como `codigo2`, para evitar ambiguidade.
- A posição segue a ordem mostrada por `list`. Remover um snippet desloca as posições dos seguintes.

### Solução de problemas

| Sintoma | Causa e solução |
| --- | --- |
| Notificação "nenhum snippet" ao pressionar o atalho | Nenhum snippet foi adicionado ainda. Rode `argvus snippets add` primeiro. |
| `open` informa que o snippet não foi encontrado | O nome não confere exatamente. Compare com `argvus snippets list`. |
| Nada aparece no aplicativo | A janela em foco não é um campo de texto, ou é um aplicativo X11 rodando sob XWayland, que pode ignorar esse tipo de entrada. Teste com um aplicativo Wayland nativo. |

Requer `wtype`, `jq` e `argvus` (o comando `argvus config`).

O `wtype` simula pressionamentos de tecla no nível de entrada do Wayland. Alguns aplicativos X11 rodando sob XWayland ignoram esses eventos, então o texto pode não aparecer neles mesmo com o snippet encontrado.

## Git (`SUPER + ALT + G`)

`SUPER + ALT + G` abre o mesmo seletor de projetos do `SUPER + O`. Ao escolher um projeto, o `lazygit` (ou o `gitui`) abre direto nele, em um novo terminal ARGVUS no workspace atual. Não há uma etapa separada para escolher o projeto antes.

### Configuração

Instale uma das duas ferramentas. As duas são dependências opcionais deste pacote:

```sh
sudo pacman -S lazygit   # ou: sudo pacman -S gitui
```

### Uso

1. Pressione `SUPER + ALT + G`.
2. Escolha um projeto na lista, ou pressione `Esc` para cancelar. Cancelar não abre nada.
3. O terminal abre no diretório do projeto e inicia a TUI.

Um projeto que não é repositório git mostra uma notificação e não abre nada. Para pular o seletor, passe um diretório:

```sh
argvus git ~/Projects/api
```

### Escolha da ferramenta

O `argvus-git` usa o `lazygit` quando ele está instalado, e o `gitui` caso contrário. Para preferir o `gitui`, defina `ARGVUS_GIT_TUI` no comando:

```sh
ARGVUS_GIT_TUI=gitui argvus git
```

A variável é lida do ambiente do comando que executa o script. Ela não é gravada na configuração do ARGVUS.

### Solução de problemas

| Sintoma | Causa e solução |
| --- | --- |
| Notificação "não é um repositório git" | O projeto escolhido não é um repositório git, ou o diretório foi movido. Remova-o ou corrija-o com `argvus projects remove`. |
| Notificação "instale o lazygit ou o gitui" | Nenhuma das duas ferramentas está no `PATH`. Instale uma delas. |
| O seletor não mostra projetos | Nenhum projeto foi adicionado. Use `argvus projects add`. |

## Seletor de emojis (`SUPER + .`)

`SUPER + .` → **ARGVUS Emoji** (`argvus emoji-picker`). ←↑↓→  Tab   / Busque por nome ou palavra-chave   Enter Inserir   Ctrl+C Copiar   Ctrl+D Favoritos   Esc.

O seletor abre na aba Todos. Tab percorre as categorias e as setas percorrem a grade de emojis.

## Calculadora (`SUPER + C`)

`SUPER + C` → `argvus calculator` (ARGVUS / GTK4).

## Empacotamento e dependências

O pacote `argvus-launcher` é independente de arquitetura e instala:

- `argvus launcher`, `argvus-snippets`, `argvus-git`, no mesmo diretório;

Dependências obrigatórias: `argvus-session`, `argvus-appearance`, `argvus`, `bash`, `jq`, `hyprland`, `libnotify`, `quickshell`, `qt6-declarative`, `wl-clipboard`, `wtype`, `gnupg` e `pinentry` (que fornece o `pinentry-gtk`). Dependências opcionais: `lazygit` e `gitui`, para a TUI de git.

## Solução de problemas

| Sintoma | Causa e solução |
| --- | --- |
| `SUPER + D` não abre nada | `argvus launcher` · `argvus control-center launcher` · `quickshell` · `argvus` |
| `SUPER + D` não lista aplicativos | Os aplicativos não têm entrada de desktop. Só aparecem aplicativos com um arquivo `.desktop`. |
| Os menus usam uma fonte antiga | A linha `font:` é reescrita no início da sessão. Reinicie a sessão depois de mudar a fonte. |
| `SUPER + O` informa que nenhum projeto foi encontrado | Nenhuma raiz ou caminho está configurado, ou os diretórios não existem mais. Rode `argvus projects list`. |
| `SUPER + C` / `SUPER + .` | `argvus`, `wl-clipboard`, `wtype` |
| `SUPER + H` não mostra nada | O histórico está vazio, ou o gravador da área de transferência do `argvus-session` ainda não guardou nada. |

## Componentes relacionados

| Componente | Responsabilidade |
| --- | --- |
| `argvus-hyprland` | Declara os atalhos e as regras de janela dos menus. |
| `argvus` (`argvus config`) | Guarda os projetos, os snippets e a preferência de lançador padrão. |
| `argvus` (`argvus terminal`) | Abre as sessões SSH, os terminais dos projetos e os pedidos de senha do `argvus keys`. |
| `argvus` (`argvus widget-telemetry`) | Lê o projeto ativo gravado pelo `argvus projects`. |
| `argvus` (`argvus i18n`) | Fornece as mensagens traduzidas usadas pelos scripts do launcher. |
| `argvus` (`argvus control-center`) | Edita a lista de projetos por meio do `argvus projects`. |

`/launcher/show_icons`: `true` / `false`.

`/launcher/selected_category`: `""` (All), `applications`, `windows`, `settings`, `actions`, `projects`, `ssh`, `files`, `help`.

`/launcher/application_sort`: `recent` (Abertos recentemente, padrão) ou `alphabetical` (A–Z).

Escolha a apresentação do lançador em Central de Controle > Preferências > Lançador e Pesquisa > Modo de exibição do lançador:

- **Clássico** — o lançador atual. Permanece selecionado para configurações criadas antes desta opção existir.
- **Grade em janela** — um lançador flutuante com grade responsiva de resultados de pesquisa. É o padrão para instalações novas.
- **Grade em tela cheia** — uma grade de resultados de pesquisa em tela cheia inspirada no GNOME, desenhada em uma superfície layer-shell nativa.

Todos os três modos compartilham o mesmo motor de busca Rust, resultados, classificação e ações. O motor de busca continua em execução com o launcher fechado (ocioso, sem uso de CPU), então o launcher abre na hora com os últimos resultados e os atualiza. Aparência e configurações não mudam. O modo é armazenado em `$XDG_CONFIG_HOME/argvus/config/launcher.json` e é aplicado imediatamente, sem reiniciar a sessão nem iniciar um segundo lançador. Nos modos de grade, as setas movem a seleção espacialmente pelas colunas atuais, Enter abre a seleção, Esc fecha o lançador e digitar filtra a grade.

As fontes de pesquisa selecionadas na Central de Controle são obedecidas pelos três modos: aplicativos, janelas, configurações, ações, projetos, SSH, arquivos e ajuda. Desativar uma fonte a remove de todos os modos.

`/launcher/display_mode`: `classic`, `windowed_grid` (padrão) ou `fullscreen_grid`.

Os textos dos aplicativos seguem Applications Font em Control Center → Appearance → Desktop Style → Fonts. Aplicativos GTK herdam gtk-font-name; os tamanhos específicos de números e títulos são preservados. O launcher lê apps_family gerado e acompanha alterações.

**ARGVUS Clipboard** · `argvus clipboard` · `Super + H` · `↑` `↓` (Navegar) · `/` (Buscar) · `Enter` (Copiar) · `Delete` (Limpar histórico) · `Esc` (Fechar)

O Launcher inicia oculto no login e carrega a lista de aplicativos em segundo plano.

**Floating Windows** · `Ctrl+D` / 📌 · Fixar na Dock.

### ARGVUS Launcher (TUI)

```sh
argvus launcher --tui
argvus launcher --gui
```

A TUI do Launcher funciona como o Launcher GTK: um painel Kitty na camada overlay do layer-shell que cobre o monitor inteiro, incluindo a barra de tarefas. Não é uma janela, então não se aplicam regras de janela, borda, sombra, cantos arredondados nem animação de janela. O fundo ao redor do painel é totalmente transparente; com o desfoque ativo, o Hyprland desfoca tudo o que está atrás, incluindo a barra de tarefas, sem tom; com o desfoque desativado, a área de trabalho aparece sem desfoque. A TUI desenha o próprio painel com borda de 115 × 25 células, centralizado na horizontal e com um terço do espaço vertical livre acima. O painel é opaco, como o painel do Launcher GTK, então a configuração de transparência do Launcher não se aplica a ele. O teclado fica capturado enquanto o Launcher estiver aberto. Clicar no fundo ou pressionar Esc fecha o Launcher.

### ARGVUS Snippets (TUI)

```sh
argvus snippets --tui
argvus snippets --gui
```

O launcher segue o ajuste de animações do desktop. Também é possível reduzir o movimento apenas no launcher.

`argvus accessibility contrast on|off`

Os aplicativos abertos são atualizados ao alternar o Alto contraste. Desativá-lo restaura a aparência configurada.

A grade em tela cheia ocupa toda a tela com o wallpaper selecionado em ARGVUS Appearance. Ela exibe o wallpaper com o tom e a transparência configurados para o lançador; aplica o desfoque global quando ele está habilitado. A grade permanece na superfície nativa do layer-shell.
