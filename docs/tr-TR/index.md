---
title: Başlatıcı ve Arama
description: Başlatıcı ve Arama — Quickshell/QML + Rust.
---

- uygulama başlatıcıyı (`SUPER + D`);
- proje değiştirici, SSH seçici ve snippet seçici (`argvus projects`, `argvus ssh`, `argvus snippets`);
- SSH anahtar yöneticisi (`argvus keys`), anahtar çiftlerini oluşturur, listeler, yükler ve siler;
- GPG anahtar yöneticisi (`argvus gpg`), anahtarları listeler, oluşturur ve dışa aktarır ve gpg-agent için pinentry-gtk ayarlar;
- emoji seçici, kısayol tablosu görüntüleyici ve hesap makinesi menüsü.

Kısayollar `argvus-hyprland` tarafından beyan edilmiştir. Bu paket, komutları ve bunların arkasındaki menüleri sağlar.

## Kısayollar

| Kısayol | Eylem | Komut | Bölüm |
| --- | --- | --- | --- |
| `SUPER + D` | ARGVUS Launcher | `argvus launcher` | Uygulama başlatıcısı |
| `SUPER + O` | Proje değiştirici | `argvus projects` | Proje değiştirici |
| `SUPER + CTRL + 1` - `9` | Projeyi bu konumda açın | `argvus projects open N` | Proje değiştirici |
| `SUPER + ALT + S` | SSH ana bilgisayar seçici | `argvus ssh` | SSH |
| `SUPER + ALT + N` | Parçacık seçici | `argvus snippets` | Parçacıklar |
| `SUPER + ALT + G` | Proje seçici, ardından git TUI | `argvus git` | Git |
| `SUPER + .` | ARGVUS Emoji | `argvus emoji-picker` | ARGVUS Emoji |
| `SUPER + C` | Hesap Makinesi | `argvus calculator` | Hesap Makinesi |

## Başlatıcı ve Arama

Başlatıcı; eş aralıklı metin, hizalanmış arama ve kategoriler, kompakt favoriler ve ayrı yardım altbilgisiyle kompakt TUI düzenini kullanır. Kenarlık kalınlığı ve yuvarlama etkin ARGVUS ayarlarını izler.

Başlatıcı, Denetim Merkezi’nde seçilen ARGVUS arayüz dilini kullanır.

`argvus launcher` · `argvus control-center launcher`

↑↓ Gezin · Enter Aç · Esc Geri · Ctrl+F Favori

- Aramayı yapılandır: Uygulamalar, Windows, Ayarlar, Eylemler, Projeler, SSH, dosyaları, Yardım.
- Dizinlenecek klasör ekle / Hariç tutma ekle — Mutlak yol.
- Dizinlemeyi duraklat / Dizini temizle ve duraklat / Dizini yeniden oluştur.
- ↑↓ Gezin · Enter Değiştir/Ekle · Delete Kaldır · Ctrl+↑↓ Sırala · F5 Yenile · Esc Geri

`argvus config get /launcher --effective`

`$XDG_CONFIG_HOME/argvus/config/launcher.json` → `$XDG_CACHE_HOME/argvus/launcher/index.json`

Quickshell: `launcher/Theme.qml`

Aramayı yapılandır → `argvus control-center launcher`.

## Proje değiştirici (`SUPER + O`)

`argvus projects` (`SUPER + O`) eklediğiniz projeleri listeler ve seçilen projeyi kendi Hyprland çalışma alanında açar, dizininde bir `argvus terminal` ile birlikte. Projenin çalışma alanı zaten mevcutsa, geçiş aracı sadece ona odaklanır.

Sadece klavye ile erişim için, `SUPER + CTRL + 1`'dan `SUPER + CTRL + 9`'ya listedeki o pozisyondaki projeyi menüsüz açın. Pozisyonlar menüde gösterilen numaralardır. Liste sırasını takip ederler, bu yüzden bir projeyi eklemek veya kaldırmak onları değiştirebilir. `argvus projects open <number or directory name>` aynı şeyi bir terminalden yapar ve hatalar bildirim olarak gösterilir.

Etkili proje listesi 9 ile sınırlıdır, çünkü `SUPER + CTRL + 1..9` yalnızca bu kadarını adresleyebilir. `argvus projects add` (ve bunu çağıran Kontrol Merkezi'nin Projeler sayfası), toplamı 9'un üzerine çıkaracak bir proje veya kök eklemeyi reddeder ve bunun yerine hatayı bildirir.

Bir proje, `projects` bölümündeki `argvus-config` içinde iki yerden gelir:

- `paths`: bireysel proje dizinleri.
- `roots`: hemen alt dizinleri proje olan dizinler. Var olmayan bir kök dikkate alınmaz.

Varsayılan olarak herhangi bir kök veya yol yapılandırılmamıştır; `SUPER + O`'nin listelenecek bir şeyi olmadan önce en az bir tane ekleyin.

Bunları bir terminalden yönetin:

```sh
argvus projects add ~/Work/api          # one project
argvus projects add --root ~/Clients    # every subdirectory of ~/Clients
argvus projects remove ~/Work/api       # removes it from paths and roots
argvus projects list                    # prints the roots and paths
```

`argvus projects pick` aynı listeyi gösterir ve açmak yerine seçilen yolu yazdırır. Diğer araçlar bunu kullanabilir, tıpkı `argvus git` gibi. İptal etmek hiçbir şey yazdırmaz.

Eğer kök veya yol yoksa, `SUPER + O` herhangi bir proje bulunamadığını bildirir. İsteğe bağlı bir editör komutu, `/projects/editor`, çalışma alanı oluşturulduğunda aynı çalışma alanında başlar.

Girdiler etkin yapılandırmadan okunur; başlatıcı bunların hiçbir kopyasını tutmaz.

Bir projeyi açmak aynı zamanda oturum için etkin proje olarak yolunu kaydeder; bu yolu Dev Dashboard telemetri bloğu (`argvus widget-telemetry`), ilgili projenin git, dinleme portları ve konteynerlerini raporlamak için okur.

## SSH ('SÜPER + ALT + S')

**ARGVUS SSH** · GTK 4 / TUI · `↑` `↓` `Enter` `Esc`

ARGVUS SSH yerel SSH hizmetini gerektirir. Ne `sshd.service` ne de `sshd.socket` etkinse hiçbir şey açılmaz ve bir bildirim "SSH hizmeti devre dışı." uyarısını gösterir. `sudo systemctl enable --now sshd` ile başlatın. Seçici, ARGVUS SSH için seçilen arayüzde açılır (varsayılan GTK 4); TUI sunucunun adresini, kullanıcısını, bağlantı noktasını ve kimlik dosyasını gösterir, düğmeler **Bağlan** ve **Komutu kopyala**dır.

 opens a picker with the hosts defined in

. The selected host opens in a new ARGVUS terminal running

, in the current workspace.

### Kurulum

Add a

 entry for each server to

:

```ini
Host myhost
    HostName myhost.local
    User boss
    IdentityFile ~/.ssh/myhost
    IdentitiesOnly yes
```

 ~/.ssh/config  Host  ssh <host>  ~/.ssh/config  `SUPER + ALT + S`  `~/.ssh/config`  `ssh <host>`  `Host`  `~/.ssh/config` `ssh myhost`'nin önce normal bir terminalde çalıştığını doğrulayın. Başlatıcı yalnızca `ssh`'yi çalıştırır; kimlik doğrulama, anahtarlar ve sunucu doğrulaması OpenSSH tarafından yönetilir.

### Kullanım

1. `SUPER + ALT + S` tuşuna basın.
2. Sunucu adının bir kısmını yazın veya ok tuşlarını kullanın.
3. `Enter` tuşuna basın. Terminal açılır ve `ssh <host>`'yi çalıştırır.

Oturum sona erdiğinde, pencere açık kalır ve çıkış durumunu gösterir, örneğin `ssh exited with status 0. Press Enter to close.` Kapatmak için `Enter` tuşuna basın. Bu, GitHub, GitLab ve Gitea gibi platformlar için önemlidir: onlar sizi doğrular ve hemen bağlantıyı kapatır çünkü bir kabuk sağlamazlar. Pencere, mesajlarını ekranda kaybolmak yerine tutar.

### Kurallar

- Joker girişler (`Host *`, `Host *.internal`) hedef değil, eşleşme bloklarıdır ve asla listelenmez.
- Bir `Host` satırındaki her takma ad ayrı ayrı listelenir (`Host a b`, `a` ve `b`'yi listeler). Çoğaltmalar kaldırılır.
- Sadece `Include` ile yüklenen dosyalarda tanımlanan ana makineler listelenmez; seçim aracı yalnızca ana dosyayı okur.
- Yalnızca harflerden, rakamlardan, `.`, `-` ve `_`'den oluşan takma adlar başlatılır. Herhangi bir başka ad, bir bildirimle reddedilir.
- Yapılandırmadaki Windows satır sonları (CRLF) kabul edilir.
- `ARGVUS_SSH_CONFIG`, test etmek için faydalı olan yapılandırma dosyasının yolunu değiştirir.

### Komutlar

```sh
argvus ssh
argvus ssh --tui
argvus ssh list          # prints the configured hosts, one per line
argvus ssh open myhost   # opens a specific host without the picker
```

### Sorun giderme

| Belirti | Nedeni ve çözümü |
| --- | --- |
| Notification "no hosts found in ~/.ssh/config" | The file is missing or has no `Host` lines. Run `argvus ssh list`kontrol etmek için. |
| Bildirim "SSH hizmeti devre dışı." | sshd durdurulmuş. `sudo systemctl enable --now sshd` ile başlatın. |
| Seçicide bir ana makine eksik | Bu bir joker karakterdir, bir `Include` dosyasından gelir veya izin verilen kümenin dışında karakterler içerir. Düz bir takma adla ana dosyaya koyun. |
| Pencere hemen bir hata durumu gösterir | Mesajın tamamını (ulaşılamayan ana bilgisayar, yanlış anahtar vb.) görmek için normal bir terminalde `ssh <host>` komutunu çalıştırın. |
| Pencerede metin yerine `message.ssh_session_ended` gösteriliyor | Kurulu `argvus` paketi bu sürümden daha eski. `argvus`'yu güncelleyin. |

, `openssh`'yu ve `argvus`'yu (`argvus terminal` komutu) gerektirir.

## SSH anahtarları (`argvus keys`)

`argvus keys`, `~/.ssh`'deki anahtar çiftlerini ve ssh-agent tarafından tutulan anahtarları yönetir. Bunun için bir kısayol yoktur. Kontrol Merkezi (Uygulamalar) içindeki **SSH anahtarları** sayfası aynı komutları kullanır.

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

Her komuta uygulanan kurallar:

- Bir anahtar adı, `~/.ssh` altında bir dosya adı olur, bu nedenle yalnızca harf, rakam, nokta, tire ve alt çizgi içerebilir. Nokta ile başlayamaz veya `.pub` ile bitemez. Mevcut bir çift asla üzerine yazılmaz.
- Yalnızca genel bir dosyaya (`NAME.pub`) sahip çiftler listelenir ve yalnızca onlar yüklenebilir, boşaltılabilir veya silinebilir.
- Parola cümleleri hiçbir zaman komut argümanları olarak geçirilmez, bir günlüğe yazılmaz veya Kontrol Merkezi'nde gösterilmez. `load` ve `generate --passphrase` bir ARGVUS terminali açar ve OpenSSH gizli bilgiyi bu terminalden okur.
- `list`, ajan ulaşılamadığında `unknown` değerini `loaded` sütununda bildirir. Asla tahmin etmez.
- `delete` özel anahtarı kalıcı olarak kaldırır. Hâlâ ihtiyaç duyduğunuz herhangi bir anahtarın bir kopyasını saklayın.
- `ARGVUS_SSH_DIR`, test için kullanışlı olan `~/.ssh`'nin yerini alır.

Temsilci, `argvus-ssh-agent.service` kullanıcısı hizmetidir ve `argvus-session` tarafından başlatılır. `SSH_AUTH_SOCK`, oturumda ona işaret eder.

`openssh` (`ssh-keygen` ve `ssh-add`) ve `argvus` (`argvus terminal` komutu) gerektirir.

| Belirti | Nedeni ve çözümü |
| --- | --- |
| `load` bir terminal açar, ancak anahtar yüklenmemiştir | O terminalde parolayı girin. Sorulmadıysa, çalıştırın `ssh-add -l` to see what the agent holds. |
| The terminal shows `Could not open a connection to your authentication agent` | Hyprland started before the agent did, so its terminals lack `SSH_AUTH_SOCK`. Başlatıcı geri düşer `$XDG_RUNTIME_DIR/ssh-agent.socket`, so update `argvus-launcher`ve yeni bir terminal açın. |
| `list` shows `unknown`içinde`loaded` column | The agent is not reachable. Check `systemctl --user status argvus-ssh-agent.service` and the `SSH_AUTH_SOCK` variable. |
| `delete` anahtarın yüklendiğini bildiriyor | Önce `argvus keys unload NAME`'yu çalıştırın, ardından tekrar silin. |
| `generate`adı zaten var | Başka bir ad seçin. Mevcut çiftler asla değiştirilmez |

## GPG anahtarları (`argvus gpg`)

`argvus gpg`, GPG anahtarlarını listeler, oluşturur ve dışa aktarır ve genel anahtarları içe aktarır. gpg-agent her zaman `pinentry-gtk` kullanır: ARGVUS, bir anahtar üretmeden önce pinentry'yi `gpg-agent.conf`'ye yazar. Kısayolu yoktur. Kontrol Merkezi'nin **GPG anahtarları** sayfası aynı komutları kullanır.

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

`generate` bu seçenekleri alır:

- `--algo rsa|dsa` anahtar algoritmasını seçer. Varsayılan `rsa`'dir.
- `--bits` anahtar boyutunu seçer. RSA, `1024`, `2048`, `3072` ve `4096`'yi kabul eder, varsayılan olarak `4096` kullanılır. DSA, `1024`, `2048` ve `3072`'yi kabul eder, varsayılan olarak `2048` kullanılır; gpg daha büyük DSA anahtarları oluşturamaz, bu yüzden `4096` gpg çalışmadan önce reddedilir.
- `--expire`, `0` için son kullanma tarihi olmadan alır, bir sayıdan sonra `d`, `w`, `m` veya `y` (örneğin `2y`) veya gerçek bir tarih olması gereken bir ISO tarihi `YYYY-MM-DD`.
- `--passphrase-stdin`, şifreyi standart girdinin ilk satırından okur. Kontrol Merkezi bunu kullanır. Boş bir satır reddedilir.
- `--no-passphrase --yes` korumasız bir anahtar oluşturur. İki parola modu birleştirilemez.

Her anahtar bir onayla ve imzala birincil anahtar ve bir şifreleme alt anahtarı alır, böylece dosyaları şifreleyebilir ve aynı zamanda commit’leri ve paketleri imzalayabilir. Alt anahtar birincil anahtarla eşleşir: RSA için aynı boyutta olan `rsa` ve DSA için DSA standardının gerektirdiği eşleştirme olan aynı boyutta `elg`.

Her komuta uygulanan kurallar:

- Parolalar asla komut argümanları olarak iletilmez, bir günlük dosyasına yazılmaz veya Kontrol Merkezi'nde gösterilmez. `--passphrase-stdin` ile parola, bir borudan dosya tanımlayıcısı 0 üzerinden gpg'ye gider. Bu seçenek olmadan, gpg pinentry penceresini sorar, `gpg-agent` bunu açar.
- `--no-passphrase` özel anahtarı koruma olmadan depolar. `--yes` de verilmedikçe reddedilir.
- `import`, ASCII veya ikili formda bir gizli anahtar paketini içeren herhangi bir dosyayı reddeder. Özel anahtarlar, yalnızca `export-private` aracılığıyla anahtar halkasından çıkar; bu, `--yes` gerektirir ve `600` yazma modunu kullanır; `import-private` onları geri getirir.
- Anahtarları değiştiren veya yayınlayan komutlar (`export-private`, `delete`, `edit sign`, `edit revoke`, `keyserver send`) `--yes` gerektirir. Kontrol Merkezi bunu yalnızca kendi onayından sonra iletir.
- Gizli anahtarı kullanan komutlar gpg'yi `--no-tty` ile çalıştırır, bu yüzden gpg hiç terminal açmaya çalışmaz. Parola, `generate --passphrase-stdin` dışında pinentry penceresinden gelir.
- `generate`, gpg-agent'in `pinentry-gtk` kullanmasını sağlar. Bu satırı `# BEGIN argvus-managed pinentry` ve `# END argvus-managed pinentry` işaretçileri arasına yazar, `gpg-agent.conf`'nin geri kalanını korur ve önceki dosyayı `gpg-agent.conf.bak` olarak kaydeder. Blok zaten `pinentry-gtk` olarak adlandırılmışsa, dosya ve gpg-agent olduğu gibi bırakılır. Komut, `gpg-agent.conf` zaten o blok dışında `pinentry-program` ayarlamışsa çalışmayı reddeder, böylece iki değer asla çelişmez.
- Paketin kurulumu hiç `~/.gnupg` yazmaz. Yapılandırma yalnızca bir anahtar oluşturulduğunda değişir.
- `GNUPGHOME`, `~/.gnupg`'yi değiştirir, bu test için kullanışlıdır.

`gnupg` ve `pinentry` gerekli bağımlılıklardır: anahtar komutları gpg gerektirir ve parola penceresi `pinentry-gtk`'dur.

| Belirti | Nedeni ve çözümü |
| --- | --- |
| `generate` parola penceresi açmıyor | `argvus gpg status`'yu kontrol edin. `pinentry-gtk` kurulmalı ve oturum `WAYLAND_DISPLAY` veya `DISPLAY`'yu açığa çıkarmalıdır. |
| `generate`, `pinentry-gtk`'nun kurulu olmadığını bildiriyor | `pinentry` paketini yükleyin. |
| `generate`, ARGVUS bloğunun dışında bir `pinentry-program` hattını rapor ediyor | Bu satırı `~/.gnupg/gpg-agent.conf`'dan kaldırın ve ardından komutu yeniden çalıştırın. |
| `generate`, anahtar boyutunun desteklenmediğini bildiriyor | Algoritmanın boyutunu kontrol edin: DSA 3072 bitte durur. |
| `generate`, şifreleme alt anahtarının eklenemediğini bildiriyor | Anahtar oluşturuldu. `gpg --quick-add-key FINGERPRINT cv25519 encr 2y` ile alt anahtarı ekleyin veya `gpg --delete-secret-and-public-key` ile anahtarı silin ve tekrar oluşturun.
| `import` bir dosyayı reddediyor | Dosya özel bir anahtar içeriyor. `argvus gpg export-public` ile yalnızca diğer makinedeki genel anahtarı dışa aktarın. |
| `list`'da anahtar görünmüyor | `GNUPGHOME` (veya `~/.gnupg`) içindeki anahtarlık boş. Bir anahtar oluşturmak için `argvus gpg generate` komutunu çalıştırın. |

## Parçacıklar (`SUPER + ALT + N`)

**ARGVUS Metin parçaları** · GTK 4 / Wayland · `↑` `↓` `Enter` `Esc`

`SUPER + ALT + N` parçacıklarınızla bir seçim aracı açar. Seçilen parçacık, pano aracılığıyla gitmek yerine, odaklı pencereye ve imlecin bulunduğu konuma yazılır.

### Kurulum

Bir parçacık ekleyin, adı ve metniyle birlikte:

```sh
argvus snippets add "email" "you@example.com"
```

Saklandığını kontrol edin:

```sh
argvus snippets list
```

Kesitler, argvus config bölümünün `snippets` kısmında,  `argvus config` `{name, content}` girdileri olarak saklanır. `argvus config get /snippets/items` ile okuyabilirsiniz.

### Kullanım

1. Metni alması gereken uygulamanın metin alanına tıklayın.
2. `SUPER + ALT + N`'ya basın.
3. Kesiti adıyla seçin ve `Enter` tuşuna basın. Metin, imlecin bulunduğu yere yazılır.

### Komutlar

```sh
argvus snippets add "NAME" "CONTENT"   # adds a snippet, or replaces the one with the same name
argvus snippets remove NAME            # removes a snippet
argvus snippets list                   # prints index and name, one per line
argvus snippets open NAME              # types a snippet by name
argvus snippets open 2                 # types the snippet at position 2 of `list`
argvus snippets                        # opens the picker (same as the shortcut)
argvus snippets --help                 # shows the options and an example
```

### Kurallar

- İsimler benzersizdir ve büyük/küçük harfe duyarlıdır. Mevcut bir isimle bir snippet eklemek, onun içeriğini değiştirir.
- İçerik boş olamaz: boş bir snippet bulunamadı olarak raporlanır.
- `open`, sadece rakamlardan oluşan bir ismi pozisyon olarak ele alır. Belirsizlikten kaçınmak için `code2` gibi harf içeren isimler kullanın.
- Bir pozisyon, `list` tarafından gösterilen sıralamayı ifade eder. Bir parçacığı kaldırmak, sonrasındaki pozisyonları kaydırır.

### Sorun giderme

| Belirti | Nedeni ve çözümü |
| --- | --- |
| Kısayola basıldığında "parçacık yok" bildirimi | Henüz herhangi bir bölüm eklenmedi. Önce `argvus snippets add`'yu çalıştırın. |
| `open`parçacığın bulunamadığını bildiriyor | İsim tam olarak eşleşmiyor. İle karşılaştırın`argvus snippets list`. |
| Uygulamada hiçbir şey görünmüyor | Odaklanılan pencere bir metin alanı değildir veya XWayland altında çalışan ve bu tür girdileri göz ardı edebilecek bir X11 uygulamasıdır. Yerel bir Wayland uygulamasıyla test edin. |

Şunu gerektirir: `wtype`, `jq` ve `argvus` (`argvus config` komutu).

`wtype`, Wayland giriş seviyesinde tuş basımlarını simüle eder. XWayland altında çalışan bazı X11 uygulamaları bu olayları göz ardı eder, bu yüzden parça bulunduğu halde metin orada görünmeyebilir.

## Git (`SÜPER + ALT + G`)

`SUPER + ALT + G`, `SUPER + O` ile aynı proje seçim aracını açar. Bir proje seçmek, onu doğrudan `lazygit` (veya `gitui`) içinde açar ve mevcut çalışma alanında yeni bir ARGVUS terminali oluşturur. Projeyi önce seçmek için ayrı bir adım yoktur.

### Kurulum

İki araçtan birini yükleyin. Her ikisi de bu paketin isteğe bağlı bağımlılıklarıdır:

```sh
sudo pacman -S lazygit   # or: sudo pacman -S gitui
```

### Kullanım

1. `SUPER + ALT + G` tuşuna basın.
2. Listeden bir proje seçin veya iptal etmek için `Esc` tuşuna basın. İptal etmek hiçbir şeyi açmaz.
3. Terminal proje dizininde açılır ve TUI'yi başlatır.

Git deposu olmayan bir proje bildirim gösterir ve hiçbir şeyi açmaz. Seçiciyi atlamak için bir dizin geçin:

```sh
argvus git ~/Projects/api
```

### Aracı seçme

`argvus-git`, yüklendiğinde `lazygit`'yi ve aksi takdirde `gitui`'yi kullanır. `gitui`'yi tercih etmek için `ARGVUS_GIT_TUI`'yi komut için ayarlayın:

```sh
ARGVUS_GIT_TUI=gitui argvus git
```

Değişken, betiği çalıştıran komutun ortamından okunur. ARGVUS yapılandırmasında saklanmaz.

### Sorun giderme

| Belirti | Nedeni ve çözümü |
| --- | --- |
| "git deposu değil" bildirimi | Seçilen proje bir git deposu değil veya dizini taşınmış. `argvus projects remove` ile kaldırın veya düzeltin. |
| Bildirim "lazygit veya gitui'yi yükleyin" | `PATH`'da her iki araç da yok. Bunlardan birini yükleyin. |
| Seçici hiçbir proje göstermiyor | Hiçbir proje eklenmedi. `argvus projects add`'yu kullanın. |

## Emoji seçici (`SUPER + .`)

`SUPER + .` → **ARGVUS Emoji** (`argvus emoji-picker`). ←↑↓→  Tab   / Ada veya anahtar sözcüğe göre ara   Enter Ekle   Ctrl+C Kopyala   Ctrl+D Favoriler   Esc.

Seçici Tümü sekmesinde açılır. Tab kategoriler arasında geçiş yapar, ok tuşları emoji ızgarasında gezinir.

## Hesap Makinesi (`SUPER + C`)

`SUPER + C` → `argvus calculator` (ARGVUS / GTK4).

## Paketleme ve bağımlılıklar

`argvus-launcher` paketi mimariden bağımsızdır ve şunları yükler:

- `argvus launcher`, `argvus-snippets`, `argvus-git`, aynı dizin altında;

Gerekli bağımlılıklar: `argvus-session`, `argvus-appearance`, `argvus`, `bash`, `jq`, `hyprland`, `libnotify`, `quickshell`, `qt6-declarative`, `wl-clipboard`, `wtype`, `gnupg` ve `pinentry` (`pinentry-gtk` sağlar). İsteğe bağlı bağımlılıklar: `lazygit` ve `gitui`, git TUI için.

## Sorun giderme

| Belirti | Nedeni ve çözümü |
| --- | --- |
| `SUPER + D`hiçbir şey açmıyor | `argvus launcher` · `argvus control-center launcher` · `quickshell` · `argvus` |
| `SUPER + D` hiç uygulama listelemiyor | Uygulamaların masaüstü girdisi yok. Sadece ile başlayan uygulamalar `.desktop` file are shown. |
| Menüler eski bir yazı tipini kullanıyor | `font:` satırı oturum başlangıcında yeniden yazılır. Yazı tipini değiştirdikten sonra oturumu yeniden başlatın. |
| `SUPER + O` hiçbir proje bulunamadığını bildiriyor | Hiçbir kök veya yol yapılandırılmamış veya dizinler artık mevcut değil. `argvus projects list`'yu çalıştırın. |
| `SUPER + C` / `SUPER + .` | `argvus`, `wl-clipboard`, `wtype` |
| Hile sayfası açılmıyor | Bu ismin ve dilin dosyası mevcut değil. Hile Sayfaları bölümünde açıklanan yolları kontrol edin. |
| `SUPER + H` hiçbir şey göstermiyor | Geçmiş boş veya pano kaydedici şundan `argvus-session` has not stored anything yet. |

## İlgili bileşenler

| Bileşen | Sorumluluk |
| --- | --- |
| `argvus-hyprland` | Menülere ilişkin kısayolları ve Hyprland pencere kurallarını bildirir. |
| `argvus` (`argvus config`) | Projeleri, kod parçacıklarını ve varsayılan başlatıcı ayarını saklar. |
| `argvus` (`argvus terminal`) | SSH oturumlarını, proje terminallerini ve `argvus keys` parola istemlerini açar. |
| `argvus` (`argvus widget-telemetry`) | `argvus projects` tarafından yazılan aktif projeyi okur. |
| `argvus` (`argvus i18n`) | Başlatıcı komut dosyaları tarafından kullanılan çevrilmiş mesajları sağlar. |
| `argvus` (`argvus control-center`) | Proje listesini `argvus projects` aracılığıyla düzenler. |

`/launcher/show_icons`: `true` / `false`.

`/launcher/selected_category`: `""` (All), `applications`, `windows`, `settings`, `actions`, `projects`, `ssh`, `files`, `help`.

`/launcher/application_sort`: `recent` (Son açılanlar, varsayılan) veya `alphabetical` (A–Z).

Başlatıcının sunumunu Kontrol Merkezi > Tercihler > Başlatıcı ve Arama > Başlatıcı Görüntüleme Modu bölümünde seçin:

- **Klasik** — geçerli başlatıcı. Bu ayar var olmadan önce oluşturulan yapılandırmalarda seçili kalır.
- **Pencere Izgarası** — arama sonuçları için uyarlanabilir ızgaraya sahip yüzen başlatıcı. Yeni kurulumlar için varsayılandır.
- **Tam Ekran Izgarası** — GNOME'dan esinlenen arama sonuçları tam ekran ızgarası, yerel bir layer-shell yüzeyine çizilir.

Üç mod da aynı Rust arama motorunu, sonuçları, sıralamayı ve eylemleri paylaşır. Başlatıcı kapalıyken arama motoru çalışmaya devam eder (boşta, CPU kullanmadan); bu yüzden başlatıcı son sonuçlarla hemen açılır ve bunları yeniler. Görünüm ve ayarlar değişmez. Mod `$XDG_CONFIG_HOME/argvus/config/launcher.json` içinde saklanır ve oturum yeniden başlatılmadan veya ikinci bir başlatıcı açılmadan hemen uygulanır. Izgara modlarında ok tuşları seçimi geçerli sütun sayısına göre uzamsal olarak taşır, Enter seçimi açar, Esc başlatıcıyı kapatır ve yazmak ızgarayı süzer.

files kaynağı etkinleştirildiğinde dosya araması kullanıcının HOME klasörünü otomatik tarar ve .config, .cache gibi sistem klasörlerini hariç tutar. Tüm görünüm modlarında etkin kaynaklarda aramak için Tümü, yalnızca dosyaları aramak için Dosyalar seçeneğini kullanın. Disk dizini gerektiğinde güncellenir ve HOME veya yapılandırılan klasörleri kapsar.

Control Center'da seçilen arama kaynakları üç modun tamamında geçerlidir: uygulamalar, pencereler, ayarlar, eylemler, projeler, SSH, dosyalar ve yardım. Bir kaynağı devre dışı bırakmak onu tüm modlardan kaldırır.

`/launcher/display_mode`: `classic`, `windowed_grid` (varsayılan) veya `fullscreen_grid`.

Uygulama metni Control Center → Appearance → Desktop Style → Fonts içindeki Applications Font ayarını izler. GTK gtk-font-name değerini devralır; sayı ve başlık boyutları korunur. Başlatıcı üretilen apps_family değerini okur ve değişiklikleri izler.

**ARGVUS Pano** · `argvus clipboard` · `Super + H` · `↑` `↓` (Gezin) · `/` (Ara) · `Enter` (Kopyala) · `Delete` (Geçmişi temizle) · `Esc` (Kapat)

Launcher oturum açıldığında gizli başlar ve uygulama listesini arka planda yükler.

**Floating Windows** · `Ctrl+D` / 📌 · Dock’a sabitle.

### ARGVUS Launcher (TUI)

```sh
argvus launcher --tui
argvus launcher --gui
```

Başlatıcının TUI'si GTK başlatıcısı gibi çalışır: panel çubuğu dahil tüm monitörü kaplayan layer-shell overlay katmanında bir Kitty paneli. Pencere değildir; bu yüzden pencere kuralları, kenarlık, gölge, yuvarlak köşe ve pencere animasyonu uygulanmaz. Panelin çevresindeki arka plan tamamen saydamdır; bulanıklaştırma etkinken Hyprland, görev çubuğu dahil arkadaki her şeyi tonsuz bulanıklaştırır; kapalıyken masaüstü bulanıklaştırılmadan görünür. TUI, 115 × 25 hücrelik kenarlıklı kendi panelini çizer; panel yatayda ortalanır ve üstteki boş dikey alanın üçte biri kadar boşluk bırakılır. Panel GTK başlatıcı paneli gibi opaktır; başlatıcının saydamlık ayarı buna uygulanmaz. Başlatıcı açıkken klavye yakalanır. Arka plana tıklamak ya da Esc tuşuna basmak başlatıcıyı kapatır.

### ARGVUS Snippets (TUI)

```sh
argvus snippets --tui
argvus snippets --gui
```

Başlatıcı, masaüstünün animasyon ayarına uyar. Hareketi yalnızca başlatıcıda da azaltabilirsiniz.

`argvus accessibility contrast on|off`

Yüksek kontrast değiştirildiğinde açık uygulamalar güncellenir. Kapatıldığında yapılandırılmış görünüm geri yüklenir.

Tam ekran ızgara, ARGVUS Appearance’da seçilen duvar kâğıdını ekranın tamamında gösterir. Duvar kâğıdına yapılandırılmış başlatıcı tonu ve saydamlığı uygulanır; genel bulanıklaştırma etkinse kullanılır. Izgara yerel layer-shell yüzeyinde kalır.
