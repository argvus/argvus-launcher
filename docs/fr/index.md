---
title: Lanceur et recherche
description: Lanceur et recherche — Quickshell/QML + Rust.
---

- le lanceur d'applications (`SUPER + D`) ;
- le sélecteur de projet, le sélecteur SSH et le sélecteur de snippets (`argvus projects`, `argvus ssh`, `argvus snippets`) ;
- le gestionnaire de clés SSH (`argvus keys`), qui crée, liste, charge et supprime des paires de clés ;
- le gestionnaire de clés GPG (`argvus gpg`), qui liste, crée et exporte des clés et configure pinentry-gtk pour gpg-agent ;
- le sélecteur d’emoji et le menu de calculatrice.

Les raccourcis sont déclarés par `argvus-hyprland`. Ce paquet fournit les commandes et les menus qui les accompagnent.

## Raccourcis

| Raccourci | Action | Commande | Section |
| --- | --- | --- | --- |
| `SUPER + D` | ARGVUS Launcher | `argvus launcher` | Lanceur d'application |
| `SUPER + O` | Sélecteur de projet | `argvus projects` | Sélecteur de projet |
| `SUPER + CTRL + 1` à `9` | Ouvrir le projet à cette position | `argvus projects open N` | Sélecteur de projet |
| `SUPER + ALT + S` | Sélecteur d'hôte SSH | `argvus ssh` | SSH |
| `SUPER + ALT + N` | Sélecteur de snippet | `argvus snippets` | Snippets |
| `SUPER + ALT + G` | Sélecteur de projet, puis TUI git | `argvus git` | Git |
| `SUPER + .` | ARGVUS Emoji | `argvus emoji-picker` | ARGVUS Emoji |
| `SUPER + C` | Calculatrice | `argvus calculator` | Calculatrice |

## Lanceur et recherche

title: Lanceur et recherche
description: Lanceur et recherche — Quickshell/QML + Rust.
---

Le lanceur utilise une présentation TUI compacte : texte à chasse fixe, recherche et catégories alignées, favoris compacts et aide séparée en bas. Les bordures suivent les réglages actifs d’ARGVUS.

Le lanceur utilise la langue d’interface d’ARGVUS choisie dans le Centre de contrôle. Les applications ouvertes depuis le lanceur démarrent aussi dans la langue actuellement choisie, sans se déconnecter.

`argvus launcher` · `argvus control-center launcher`

↑↓ Naviguer · Enter Ouvrir · Esc Retour · Ctrl+F Favori

- Configurer la recherche: Applications, Fenêtres, Paramètres, Actes, Projets, SSH, fichiers, Aide.
- Ajouter un dossier indexé / Ajouter une exclusion — Chemin absolu.
- Suspendre l’indexation / Effacer l’index et suspendre / Reconstruire l’index.
- ↑↓ Naviguer · Enter Basculer/Ajouter · Delete Supprimer · Ctrl+↑↓ Réordonner · F5 Actualiser · Esc Retour

`argvus config get /launcher --effective`

`$XDG_CONFIG_HOME/argvus/config/launcher.json` → `$XDG_CACHE_HOME/argvus/launcher/index.json`

Quickshell: `launcher/Theme.qml`

Configurer la recherche → `argvus control-center launcher`.

## Sélecteur de projet (`SUPER + O`)

`argvus projects` (`SUPER + O`) répertorie les projets que vous avez ajoutés et ouvre celui sélectionné dans son propre espace de travail Hyprland, avec un `argvus terminal` dans son répertoire. Si l'espace de travail du projet existe déjà, le sélecteur se contente de le focaliser.

Pour un accès uniquement au clavier, `SUPER + CTRL + 1` à `SUPER + CTRL + 9` ouvrent le projet à cette position dans la liste, sans le menu. Les positions correspondent aux numéros affichés dans le menu. Ils suivent l'ordre de la liste, donc ajouter ou supprimer un projet peut les modifier. `argvus projects open <number or directory name>` fait de même depuis un terminal, et les échecs sont affichés sous forme de notification.

La liste effective des projets est limitée à 9, puisque c'est tout ce que `SUPER + CTRL + 1..9` peut gérer. `argvus projects add` (ainsi que la page Projets du Centre de Contrôle, qui l'appelle) refuse d'ajouter un projet ou un répertoire racine qui ferait dépasser le total de 9, et signale l'erreur à la place.

Un projet provient de deux endroits dans la section `projects` de `argvus-config` :

- `paths` : répertoires de projet individuels.
- `roots` : répertoires dont les sous-répertoires immédiats sont des projets. Une racine qui n'existe pas est ignorée.

Aucune racine ni chemin n'est configuré par défaut ; ajoutez au moins un avant que `SUPER + O` ait quelque chose à lister.

Gérez-les depuis un terminal :

```sh
argvus projects add ~/Work/api          # one project
argvus projects add --root ~/Clients    # every subdirectory of ~/Clients
argvus projects remove ~/Work/api       # removes it from paths and roots
argvus projects list                    # prints the roots and paths
```
`argvus projects pick` affiche la même liste et imprime le chemin choisi au lieu de l'ouvrir. D'autres outils peuvent l'utiliser, comme le fait `argvus git`. Annuler n'imprime rien.

Si aucune racine ou chemin n'existe, `SUPER + O` signale qu'aucun projet n'a été trouvé. Une commande d'éditeur optionnelle, `/projects/editor`, démarre dans le même espace de travail lorsque l'espace de travail est créé.

Les entrées sont lues à partir de la configuration effective ; le lanceur n'en garde aucune copie.

Ouvrir un projet enregistre également son chemin comme projet actif pour la session, que le bloc de télémétrie du Dev Dashboard (`argvus widget-telemetry`) lit pour signaler le git de ce projet, les ports d'écoute et les conteneurs.

## SSH (`SUPER + ALT + S`)

**ARGVUS SSH** · GTK 4 / TUI · `↑` `↓` `Enter` `Esc`

ARGVUS SSH nécessite le service SSH local. Si ni `sshd.service` ni `sshd.socket` ne sont actifs, rien ne s'ouvre et une notification affiche « Le service SSH est désactivé. ». Démarrez-le avec `sudo systemctl enable --now sshd`. Le sélecteur s'ouvre dans l'interface choisie pour ARGVUS SSH (GTK 4 par défaut) ; le TUI affiche l'adresse, l'utilisateur, le port et le fichier d'identité de l'hôte, et les boutons **Se connecter** et **Copier la commande**.

`SUPER + ALT + S` ouvre un sélecteur avec les hôtes définis dans `~/.ssh/config`. L'hôte sélectionné s'ouvre dans un nouveau terminal ARGVUS exécutant `ssh <host>`, dans l'espace de travail actuel.

### Configuration

Ajoutez une entrée `Host` pour chaque serveur à `~/.ssh/config` :

```ini
Host myhost
    HostName myhost.local
    User boss
    IdentityFile ~/.ssh/myhost
    IdentitiesOnly yes
```
Confirmez que `ssh myhost` fonctionne d'abord dans un terminal normal. Le lanceur ne lance que `ssh` ; l'authentification, les clés et la vérification de l'hôte sont gérées par OpenSSH.

### Utilisation

1. Appuyez sur `SUPER + ALT + S`.
2. Tapez une partie du nom de l'hôte, ou utilisez les touches fléchées.
3. Appuyez sur `Enter`. Le terminal s'ouvre et exécute `ssh <host>`.

Lorsque la session se termine, la fenêtre reste ouverte et affiche le statut de sortie, par exemple `ssh exited with status 0. Press Enter to close.`. Appuyez sur `Enter` pour la fermer. Cela est important pour des plateformes comme GitHub, GitLab et Gitea : elles vous authentifient et ferment la connexion immédiatement car elles ne fournissent pas de shell. La fenêtre conserve leur message à l'écran au lieu de disparaître.

### Règles

- Les entrées génériques (`Host *`, `Host *.internal`) sont des blocs de correspondance, pas des cibles, et ne sont jamais listées.
- Chaque alias sur une ligne `Host` est listé séparément (`Host a b` liste `a` et `b`). Les doublons sont supprimés.
- Les hôtes définis uniquement dans des fichiers chargés avec `Include` ne sont pas listés ; le sélecteur lit seulement le fichier principal.
- Seuls les alias composés de lettres, chiffres, `.`, `-` et `_` sont lancés. Tout autre nom est refusé avec une notification.
- Les fins de ligne Windows (CRLF) dans la configuration sont acceptées.
- `ARGVUS_SSH_CONFIG` remplace le chemin du fichier de configuration, ce qui est utile pour les tests.

### Commandes

```sh
argvus ssh
argvus ssh --tui
argvus ssh list          # prints the configured hosts, one per line
argvus ssh open myhost   # opens a specific host without the picker
```
### Dépannage

| Symptom | Cause et solution |
| --- | --- |
| Notification "aucun hôte trouvé dans ~/.ssh/config" | Le fichier est manquant ou ne contient pas de lignes `Host`. Exécutez `argvus ssh list` pour vérifier. |
| Notification « Le service SSH est désactivé. » | sshd est arrêté. Démarrez-le avec `sudo systemctl enable --now sshd`. |
| Un hôte est manquant dans le sélecteur | C'est un caractère générique, provient d'un fichier `Include`, ou contient des caractères en dehors du jeu autorisé. Mettez-le dans le fichier principal avec un alias simple. |
| La fenêtre montre immédiatement un statut d'erreur | Exécutez `ssh <host>` dans un terminal normal pour voir le message complet (hôte inaccessible, mauvaise clé, etc.). |
| La fenêtre affiche `message.ssh_session_ended` au lieu du texte | Le paquet `argvus` installé est plus ancien que cette version. Mettez à jour `argvus`. |

Nécessite `openssh` et `argvus` (la commande `argvus terminal`).

## Clés SSH (`argvus keys`)

`argvus keys` gère les paires de clés dans `~/.ssh` et les clés détenues par l'agent ssh. Il n'a pas de raccourci. La page **Clés SSH** du Centre de Contrôle (Applications) utilise les mêmes commandes.

```sh
argvus keys                              # shows the options and an example
argvus keys list                         # one pair per line: name, type, fingerprint, comment, passphrase, loaded
argvus keys generate NAME                # creates ~/.ssh/NAME as ed25519, without a passphrase
argvus keys generate NAME --type rsa     # RSA with 4096 bits
argvus keys generate NAME --comment C    # comment: letters, digits and . _ @ + -
argvus keys generate NAME --passphrase   # ssh-keygen asks for the passphrase in an ARGVUS terminal
argvus keys load NAME                    # adds the key to the agent; opens an ARGVUS terminal only if it has a passphrase
argvus keys unload NAME                  # removes the key from the agent
argvus keys unload-all                   # removes every key from the agent
argvus keys delete NAME                  # deletes both files; refused while the key is loaded
```
Règles qui s'appliquent à chaque commande :

- Un nom de clé devient un nom de fichier sous `~/.ssh`, il ne peut donc contenir que des lettres, des chiffres, un point, un tiret et un underscore. Il ne peut pas commencer par un point ni se terminer par `.pub`. Une paire existante n'est jamais écrasée.
- Seules les paires avec un fichier public (`NAME.pub`) sont listées, et seules celles-ci peuvent être chargées, déchargées ou supprimées.
- Les phrases de passe ne sont jamais passées en tant qu'arguments de commande, écrites dans un journal ou affichées dans le centre de contrôle. `load` et `generate --passphrase` ouvrent un terminal ARGVUS, et OpenSSH lit le secret à partir de ce terminal.
- `list` rapporte `unknown` dans la colonne `loaded` lorsque l'agent est injoignable. Il ne fait jamais de suppositions.
- `delete` supprime définitivement la clé privée. Conservez une copie de toute clé dont vous avez encore besoin.
- `ARGVUS_SSH_DIR` remplace `~/.ssh`, ce qui est utile pour les tests.

L'agent est le service utilisateur `argvus-ssh-agent.service` démarré par `argvus-session`. `SSH_AUTH_SOCK` pointe vers lui dans la session.

Nécessite `openssh` (`ssh-keygen` et `ssh-add`) et `argvus` (la commande `argvus terminal`).

| Symptôme | Cause et solution |
| --- | --- |
| `load` ouvre un terminal, mais la clé n'est pas chargée | Tapez la phrase de passe dans ce terminal. Si elle n'a pas été demandée, exécutez `ssh-add -l` pour voir ce que l'agent contient. |
| Le terminal affiche `Could not open a connection to your authentication agent` | Hyprland a démarré avant l'agent, donc ses terminaux n'ont pas `SSH_AUTH_SOCK`. Le lanceur revient à `$XDG_RUNTIME_DIR/ssh-agent.socket`, donc mettez à jour `argvus-launcher` et ouvrez un nouveau terminal. |
| `list` montre `unknown` dans la colonne `loaded` | L'agent n'est pas accessible. Vérifiez `systemctl --user status argvus-ssh-agent.service` et la variable `SSH_AUTH_SOCK`. |
| `delete` rapporte que la clé est chargée | Exécutez d'abord `argvus keys unload NAME`, puis supprimez-la de nouveau. |
| `generate` rapporte que le nom existe déjà | Choisissez un autre nom. Les paires existantes ne sont jamais remplacées. |

## Clés GPG (`argvus gpg`)

`argvus gpg` liste, crée et exporte des clés GPG et importe des clés publiques. gpg-agent utilise toujours `pinentry-gtk` : ARGVUS écrit ce pinentry dans `gpg-agent.conf` avant de générer une clé. Il n'a pas de raccourci. La page **Clés GPG** du Centre de Contrôle utilise les mêmes commandes.

```sh
argvus gpg                                         # shows the options and an example
argvus gpg list                                    # one key per line: fingerprint, key id, type, expires, secret, validity, user ID
argvus gpg generate "Name <you@example.com>"       # RSA 4096 key, expires in 2 years, the pinentry asks for the passphrase
argvus gpg generate "Name <you@example.com>" --algo dsa --bits 2048 --expire 2031-06-30
argvus gpg generate "Name <you@example.com>" --expire 0                        # never expires
printf '%s\n' "$PASSPHRASE" | argvus gpg generate "Name <you@example.com>" --passphrase-stdin
argvus gpg generate "Name <you@example.com>" --no-passphrase --yes   # unprotected private key; --yes is required
argvus gpg export-public you@example.com ~/public.asc   # public key in ASCII armor, mode 600
argvus gpg export-public you@example.com ~/public.asc --force        # replaces an existing file
argvus gpg import ~/colleague.asc                  # imports public keys; private keys are refused
argvus gpg status                                  # gnupg installed, and the pinentry in use (argvus, user or default)
argvus gpg export-public you@example.com -          # prints the public key to standard output (used by the copy action)
argvus gpg export-private FINGERPRINT ~/private.asc --yes   # private key in ASCII armor, mode 600; --yes is required
argvus gpg import-private ~/private.asc            # imports a file that holds a private key
argvus gpg delete FINGERPRINT --yes               # deletes the key and its secret part; --yes is required
argvus gpg edit expire FINGERPRINT 2y              # new expiry for the key and each subkey (0, Nd/Nw/Nm/Ny or YYYY-MM-DD)
argvus gpg edit passwd FINGERPRINT                 # changes the passphrase; the pinentry asks for the old and the new one
argvus gpg edit sign FINGERPRINT SIGNER --yes     # certifies the key with the secret key of SIGNER
argvus gpg edit revoke FINGERPRINT --reason unused --yes   # revokes; reason none, compromised, superseded or unused
argvus gpg edit trust FINGERPRINT full            # trust none, marginal, full or ultimate
argvus gpg keyserver send FINGERPRINT --yes       # publishes the key to the keyserver set in gpg.conf
argvus gpg keyserver recv FINGERPRINT             # fetches the key from that keyserver
```
`generate` prend ces options :

- `--algo rsa|dsa` choisit l'algorithme de clé. Par défaut, c'est `rsa`.
- `--bits` choisit la taille de la clé. RSA accepte `1024`, `2048`, `3072` et `4096`, avec `4096` par défaut. DSA accepte `1024`, `2048` et `3072`, avec `2048` par défaut ; gpg ne peut pas créer de clés DSA plus grandes, donc `4096` est refusé avant l'exécution de gpg.
- `--expire` prend `0` pour aucune expiration, un nombre suivi de `d`, `w`, `m` ou `y` (tel que `2y`), ou une date ISO `YYYY-MM-DD`, qui doit être une date réelle.
- `--passphrase-stdin` lit la phrase de passe depuis la première ligne de l'entrée standard. Le Centre de Contrôle l'utilise. Une ligne vide est refusée.
- `--no-passphrase --yes` crée une clé non protégée. Les deux modes de phrase de passe ne peuvent pas être combinés.

Chaque clé reçoit une clé principale de certification et de signature et une sous-clé de chiffrement, afin qu'elle puisse à la fois chiffrer des fichiers et signer des commits et des paquets. La sous-clé correspond à la clé principale : `rsa` avec la même taille pour RSA, et `elg` avec la même taille pour DSA, ce qui est le couplage requis par la norme DSA.

Règles qui s'appliquent à chaque commande :

- Les phrases de passe ne sont jamais passées comme arguments de commande, écrites dans un journal ou affichées dans le Centre de Contrôle. Avec `--passphrase-stdin`, la phrase de passe est transmise à gpg sur le descripteur de fichier 0 depuis un pipe. Sans cette option, gpg demande la fenêtre pinentry, que `gpg-agent` ouvre.
- `--no-passphrase` stocke la clé privée sans protection. Elle est refusée à moins que `--yes` soit également fourni.
- `import` refuse tout fichier contenant un paquet de clé secrète, en forme ASCII ou binaire. Les clés privées quittent le trousseau uniquement via `export-private`, qui nécessite `--yes` et le mode d’écriture `600` ; `import-private` les ramène.
- Les commandes qui modifient ou publient des clés (`export-private`, `delete`, `edit sign`, `edit revoke`, `keyserver send`) nécessitent `--yes`. Le Centre de Contrôle ne le transmet qu'après sa propre confirmation.
- Les commandes qui utilisent la clé secrète exécutent gpg avec `--no-tty`, donc gpg n'essaie jamais d'ouvrir un terminal. La phrase de passe provient de la fenêtre pinentry, sauf dans `generate --passphrase-stdin`.
- `generate` fait en sorte que gpg-agent utilise `pinentry-gtk`. Il écrit cette ligne entre les marqueurs `# BEGIN argvus-managed pinentry` et `# END argvus-managed pinentry`, conserve le reste de `gpg-agent.conf`, et sauvegarde le fichier précédent sous `gpg-agent.conf.bak`. Lorsque le bloc nomme déjà `pinentry-gtk`, le fichier et gpg-agent sont laissés tels quels. La commande refuse de s'exécuter lorsque `gpg-agent.conf` définit déjà `pinentry-program` en dehors de ce bloc, afin que deux valeurs ne soient jamais en conflit.
- L'installation du paquet n'écrit jamais dans `~/.gnupg`. La configuration ne change que lorsqu'une clé est générée. 
- `GNUPGHOME` remplace `~/.gnupg`, ce qui est utile pour les tests.

`gnupg` et `pinentry` sont des dépendances requises : les commandes de clé nécessitent gpg, et la fenêtre de mot de passe est `pinentry-gtk`.

| Symptôme | Cause et solution |
| --- | --- |
| `generate` n'ouvre pas de fenêtre de mot de passe | Vérifiez `argvus gpg status`. `pinentry-gtk` doit être installé, et la session doit exposer `WAYLAND_DISPLAY` ou `DISPLAY`. |
| `generate` indique que `pinentry-gtk` n'est pas installé | Installez le paquet `pinentry`. |
| `generate` signale une ligne `pinentry-program` en dehors du bloc ARGVUS | Supprimez cette ligne de `~/.gnupg/gpg-agent.conf`, puis exécutez à nouveau la commande. |
| `generate` indique que la taille de la clé n'est pas prise en charge | Vérifiez la taille pour l'algorithme : DSA s'arrête à 3072 bits. |
| `generate` signale que le sous-clé de chiffrement n'a pas pu être ajoutée | La clé a été créée. Ajoutez le sous-clé avec `gpg --quick-add-key FINGERPRINT cv25519 encr 2y`, ou supprimez la clé avec `gpg --delete-secret-and-public-key` et générez-la à nouveau. |
| `import` refuse un fichier | Le fichier contient une clé privée. Exportez uniquement la clé publique sur l'autre machine avec `argvus gpg export-public`. |
| `list` ne montre aucune clé | L'anneau de clés dans `GNUPGHOME` (ou `~/.gnupg`) est vide. Exécutez `argvus gpg generate` pour créer une clé. |

## Extraits (`SUPER + ALT + N`)

**ARGVUS Extraits** · GTK 4 / Wayland · `↑` `↓` `Enter` `Esc`

`SUPER + ALT + N` ouvre un sélecteur avec vos extraits. L'extrait sélectionné est saisi dans la fenêtre active, au niveau du curseur, au lieu de passer par le presse-papier.

### Configuration

Ajoutez un extrait avec un nom et son texte:

```sh
argvus snippets add "email" "you@example.com"
```
Vérifiez qu'il a été stocké :

```sh
argvus snippets list
```
Les extraits sont stockés dans la section `snippets` de `argvus config`, en tant qu'entrées `{name, content}`. Vous pouvez les lire avec `argvus config get /snippets/items`.

### Utilisation

1. Cliquez dans le champ de texte de l'application qui doit recevoir le texte.
2. Appuyez sur `SUPER + ALT + N`.
3. Sélectionnez l'extrait par nom et appuyez sur `Enter`. Le texte est tapé à l'endroit du curseur.

### Commandes

```sh
argvus snippets add "NAME" "CONTENT"   # adds a snippet, or replaces the one with the same name
argvus snippets remove NAME            # removes a snippet
argvus snippets list                   # prints index and name, one per line
argvus snippets open NAME              # types a snippet by name
argvus snippets open 2                 # types the snippet at position 2 of `list`
argvus snippets                        # opens the picker (same as the shortcut)
argvus snippets --help                 # shows the options and an example
```
### Règles

- Les noms sont uniques et sensibles à la casse. Ajouter un extrait avec un nom existant remplace son contenu.
- Le contenu ne peut pas être vide : un extrait vide est signalé comme introuvable.
- `open` considère qu'un nom composé uniquement de chiffres est une position. Utilisez des noms avec des lettres, tels que `code2`, pour éviter toute ambiguïté.
- Une position fait référence à l'ordre affiché par `list`. Supprimer un extrait décale les positions de ceux qui suivent.

### Dépannage

| Symptôme | Cause et solution |
| --- | --- |
| Notification "pas d'extraits" lors de l'appui sur le raccourci | Aucun extrait n'a encore été ajouté. Exécutez `argvus snippets add` d'abord. |
| `open` signale que l'extrait est introuvable | Le nom ne correspond pas exactement. Comparez avec `argvus snippets list`. |
| Rien n'apparaît dans l'application | La fenêtre focalisée n'est pas un champ de texte, ou il s'agit d'une application X11 fonctionnant sous XWayland, qui peut ignorer ce type d'entrée. Testez avec une application native Wayland. |

Nécessite `wtype`, `jq` et `argvus` (la commande `argvus config`).

`wtype` simule des pressions de touches au niveau de l'entrée Wayland. Certaines applications X11 exécutées sous XWayland ignorent ces événements, donc le texte peut ne pas apparaître là-même si l'extrait a été trouvé.

## Git (`SUPER + ALT + G`)

`SUPER + ALT + G` ouvre le même sélecteur de projet que `SUPER + O`. Choisir un projet ouvre `lazygit` (ou `gitui`) directement dans celui-ci, dans un nouveau terminal ARGVUS sur l'espace de travail actuel. Il n'y a pas d'étape séparée pour sélectionner d'abord le projet.

### Configuration

Installez l'un des deux outils. Les deux sont des dépendances optionnelles de ce paquet :

```sh
sudo pacman -S lazygit   # or: sudo pacman -S gitui
```
### Utilisation

1. Appuyez sur `SUPER + ALT + G`.
2. Choisissez un projet dans la liste, ou appuyez sur `Esc` pour annuler. Annuler n'ouvre rien.
3. Le terminal s'ouvre dans le répertoire du projet et démarre l'interface TUI.

Un projet qui n'est pas un dépôt git affiche une notification et n'ouvre rien. Pour sauter le sélecteur, passez un répertoire :

```sh
argvus git ~/Projects/api
```
### Choisir l'outil

`argvus-git` utilise `lazygit` lorsqu'il est installé, et `gitui` sinon. Pour préférer `gitui`, définissez `ARGVUS_GIT_TUI` pour la commande :

```sh
ARGVUS_GIT_TUI=gitui argvus git
```
La variable est lue depuis l'environnement de la commande qui exécute le script. Elle n'est pas stockée dans la configuration ARGVUS.

### Dépannage

| Symptôme | Cause et solution |
| --- | --- |
| Notification "not a git repository" | Le projet choisi n'est pas un dépôt git, ou son répertoire a été déplacé. Supprimez-le ou corrigez-le avec `argvus projects remove`. |
| Notification "install lazygit or gitui" | Aucun des outils n'est sur le `PATH`. Installez-en un. |
| Le sélecteur n'affiche aucun projet | Aucun projet n'a été ajouté. Utilisez `argvus projects add`. |

## Sélecteur d'emojis (`SUPER + .`)

`SUPER + .` → **ARGVUS Emoji** (`argvus emoji-picker`). ←↑↓→  Tab   / Rechercher par nom ou mot-clé   Enter Insérer   Ctrl+C Copier   Ctrl+D Favoris   Esc.

Le sélecteur s’ouvre sur Tous. Tab parcourt les catégories et les flèches parcourent la grille.

## Calculatrice (`SUPER + C`)

`SUPER + C` → `argvus calculator` (ARGVUS / GTK4).

## Emballage et dépendances

Le paquet `argvus-launcher` est indépendant de l'architecture et installe :  

- `argvus launcher`, `argvus-snippets`, `argvus-git`, dans le même répertoire ;

Dépendances requises : `argvus-session`, `argvus-appearance`, `argvus`, `bash`, `jq`, `hyprland`, `libnotify`, `quickshell`, `qt6-declarative`, `wl-clipboard`, `wtype`, `gnupg` et `pinentry` (qui fournit `pinentry-gtk`). Dépendances optionnelles : `lazygit` et `gitui`, pour le TUI git.

## Dépannage

| Symptôme | Cause et solution |
| --- | --- |
| `SUPER + D` n'ouvre rien | `argvus launcher` · `argvus control-center launcher` · `quickshell` · `argvus` |
| `SUPER + D` ne liste aucune application | Les applications n'ont pas d'entrée sur le bureau. Seules les applications avec un fichier `.desktop` sont affichées. |
| Les menus utilisent une ancienne police | La ligne `font:` est réécrite au démarrage de la session. Redémarrez la session après avoir changé la police. |
| `SUPER + O` indique qu'aucun projet n'a été trouvé | Aucun root ou chemin n'est configuré, ou les répertoires n'existent plus. Exécutez `argvus projects list`. |
| `SUPER + C` / `SUPER + .` | `argvus`, `wl-clipboard`, `wtype` |
| Une fiche de référence ne s'ouvre pas | Le fichier pour ce nom et cette langue n'existe pas. Vérifiez les chemins décrits dans la section Fiches de référence. |
| `SUPER + H` ne montre rien | L'historique est vide, ou l'enregistreur de presse-papiers de `argvus-session` n'a encore rien stocké. |

## Composants associés

| Composant | Responsabilité |
| --- | --- |
| `argvus-hyprland` | Déclare les raccourcis et les règles de fenêtres Hyprland pour les menus. |
| `argvus` (`argvus config`) | Stocke les projets, les extraits de code et le paramètre de lanceur par défaut. |
| `argvus` (`argvus terminal`) | Ouvre des sessions SSH, des terminaux de projet et les invites de mot de passe de `argvus keys`. |
| `argvus` (`argvus widget-telemetry`) | Lit le projet actif écrit par `argvus projects`. |
| `argvus` (`argvus i18n`) | Fournit les messages traduits utilisés par les scripts du lanceur. |
| `argvus` (`argvus control-center`) | Modifie la liste des projets via `argvus projects`. |

`/launcher/show_icons`: `true` / `false`.

`/launcher/selected_category`: `""` (All), `applications`, `windows`, `settings`, `actions`, `projects`, `ssh`, `files`, `help`.

`/launcher/application_sort` : `recent` (Récemment ouvertes, par défaut) ou `alphabetical` (A–Z).

Choisissez la présentation du lanceur dans Centre de contrôle > Préférences > Lanceur et recherche > Mode d'affichage du lanceur :

- **Classique** — le lanceur actuel. Il reste sélectionné pour les configurations créées avant l'existence de cette option.
- **Grille en fenêtre** — un lanceur flottant avec une grille adaptative de résultats de recherche. C'est la valeur par défaut pour les nouvelles installations.
- **Grille plein écran** — une grille de résultats de recherche plein écran inspirée de GNOME, dessinée sur une surface layer-shell native.

Les trois modes partagent le même moteur de recherche Rust, les mêmes résultats, le même classement et les mêmes actions. Le moteur de recherche continue de tourner lorsque le lanceur est fermé (inactif, sans utiliser de CPU), si bien que le lanceur s'ouvre aussitôt avec les derniers résultats et les actualise. L'apparence et les réglages ne changent pas. Le mode est stocké dans `$XDG_CONFIG_HOME/argvus/config/launcher.json` et s'applique immédiatement, sans redémarrer la session ni lancer un second lanceur. Dans les modes grille, les flèches déplacent la sélection spatialement selon le nombre actuel de colonnes, Entrée ouvre la sélection, Échap ferme le lanceur et la saisie filtre la grille.

Lorsque la source Fichiers est activée, la recherche de fichiers analyse automatiquement le dossier HOME de l'utilisateur et exclut les dossiers système comme .config et .cache. Dans tous les modes, choisissez Tout pour rechercher dans les sources activées ou Fichiers pour limiter la recherche aux fichiers. L’index sur disque est actualisé à la demande et couvre HOME ou les dossiers configurés.

Les sources de recherche sélectionnées dans le Centre de contrôle sont respectées par les trois modes : applications, fenêtres, paramètres, actions, projets, SSH, fichiers et aide. Désactiver une source la supprime partout.

`/launcher/display_mode`: `classic`, `windowed_grid` (par défaut) ou `fullscreen_grid`.

Le texte suit Applications Font dans Control Center → Appearance → Desktop Style → Fonts. Les applications GTK héritent de gtk-font-name ; les tailles des nombres et titres sont conservées. Le lanceur lit apps_family généré et suit les modifications.

**ARGVUS Presse-papiers** · `argvus clipboard` · `Super + H` · `↑` `↓` (Naviguer) · `/` (Rechercher) · `Enter` (Copier) · `Delete` (Effacer l’historique) · `Esc` (Fermer)

Le lanceur démarre masqué à la connexion et charge la liste des applications en arrière-plan.

**Floating Windows** · `Ctrl+D` / 📌 · Épingler au Dock.

### ARGVUS Launcher (TUI)

```sh
argvus launcher --tui
argvus launcher --gui
```

La TUI du lanceur fonctionne comme le lanceur GTK : un panneau Kitty sur la couche overlay de layer-shell qui couvre tout le moniteur, barre des tâches comprise. Ce n’est pas une fenêtre : aucune règle de fenêtre, bordure, ombre, coin arrondi ni animation de fenêtre ne s’applique. Le fond autour du panneau est entièrement transparent ; lorsque le flou est activé, Hyprland floute tout ce qui se trouve derrière, barre des tâches comprise, sans teinte ; sans flou, le bureau apparaît non flouté. La TUI dessine son propre panneau encadré de 115 × 25 cellules, centré horizontalement avec un tiers de l’espace vertical libre au-dessus. Le panneau est opaque, comme le panneau du lanceur GTK ; le réglage de transparence du lanceur ne s’applique pas. Le clavier est capturé pendant que le lanceur est ouvert. Un clic sur le fond ou la touche Échap ferme le lanceur.

### ARGVUS Snippets (TUI)

```sh
argvus snippets --tui
argvus snippets --gui
```

Le lanceur respecte le réglage d’animation du bureau. Vous pouvez aussi réduire les animations uniquement dans le lanceur.

`argvus accessibility contrast on|off`

Les applications ouvertes se mettent à jour lorsque le contraste élevé change. Sa désactivation rétablit l’apparence configurée.

La grille plein écran occupe tout l’écran avec le fond d’écran choisi dans ARGVUS Appearance. Elle affiche ce fond avec la teinte et la transparence configurées pour le lanceur ; le flou global est appliqué s’il est activé. La grille reste sur la surface native layer-shell.
