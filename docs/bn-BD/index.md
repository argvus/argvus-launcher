---
title: লঞ্চার ও অনুসন্ধান
description: লঞ্চার ও অনুসন্ধান — Quickshell/QML + Rust.
---

- অ্যাপ্লিকেশন লঞ্চার (`SUPER + D`);
- রফি কনফিগারেশন এবং থিমগুলি যা প্রতিটি ARGVUS রফি মেনু দ্বারা শেয়ার করা হয়;
- প্রজেক্ট সুইচার, এসএসএইচ পিকার এবং স্নিপেট পিকার (`argvus projects`, `argvus ssh`, `argvus snippets`);
- এসএসএইচ কী ম্যানেজার (`argvus keys`), যা কী জুটি তৈরি করে, তালিকাভুক্ত করে, লোড করে এবং মুছে ফেলে;
- জিপিজি কী ম্যানেজার (`argvus gpg`), যা কী তালিকাভুক্ত করে, তৈরি করে এবং রপ্তানি করে এবং gpg-এজেন্টের জন্য pinentry-gtk সেটআপ করে;
- ইমোজি পিকার, চিটশিট ভিউয়ার এবং ক্যালকুলেটর মেনু।

শর্টকাটগুলি `argvus-hyprland` দ্বারা ঘোষণা করা হয়েছে। এই প্যাকেজটি কমান্ড এবং তাদের পিছনের মেনুগুলি সরবরাহ করে।

## শর্টকাট

| শর্টকাট | কর্ম | আদেশ | বিভাগ |
| --- | --- | --- | --- |
| `SUPER + D` | ARGVUS Launcher | `argvus launcher` | অ্যাপ্লিকেশন লঞ্চার |
| `SUPER + O` | প্রজেক্ট সুইচার | `argvus projects` | প্রজেক্ট সুইচার |
| `SUPER + CTRL + 1` to `9` | প্রকল্পটি সেই অবস্থানে খুলুন | `argvus projects open N` | প্রজেক্ট সুইচার |
| `SUPER + ALT + S` | SSH হোস্ট পিকার | `argvus ssh` | SSH |
| `SUPER + ALT + N` | স্নিপেট বাছাইকারী | `argvus snippets` | স্নিপেট |
| `SUPER + ALT + G` | প্রজেক্ট পিকার, তারপর git TUI | `argvus git` | Git |
| `SUPER + .` | ARGVUS Emoji | `argvus emoji-picker` | ARGVUS Emoji |
| `SUPER + C` | ক্যালকুলেটর | `argvus calculator` | ক্যালকুলেটর |

## লঞ্চার ও অনুসন্ধান

লঞ্চারে কমপ্যাক্ট TUI বিন্যাস রয়েছে: মনোস্পেস লেখা, সারিবদ্ধ অনুসন্ধান ও বিভাগ, ছোট প্রিয় বোতাম এবং আলাদা সহায়তা ফুটার। বর্ডারের পুরুত্ব ও গোলাকার কোণ সক্রিয় ARGVUS সেটিং অনুসরণ করে।

লঞ্চার কন্ট্রোল সেন্টারে নির্বাচিত ARGVUS ইন্টারফেসের ভাষা অনুসরণ করে। লঞ্চার থেকে খোলা অ্যাপও লগআউট না করেই বর্তমানে নির্বাচিত ভাষায় শুরু হয়।

`argvus launcher` · `argvus control-center launcher`

↑↓ চলুন · Enter খুলুন · Esc ফিরুন · Ctrl+F প্রিয়

- অনুসন্ধান সেট করুন: অ্যাপ্লিকেশন পরিচিত, উইন্ডো, বৈশিষ্ট্য, কাজ, প্রজেক্ট, SSH, ফাইল, সাহায্য.
- সূচিবদ্ধ ফোল্ডার যোগ করুন / ব্যতিক্রম যোগ করুন — পূর্ণ পথ.
- সূচিকরণ থামান / সূচি মুছুন ও থামান / সূচি আবার তৈরি করুন.
- ↑↓ চলুন · Enter বদলান/যোগ · Delete সরান · Ctrl+↑↓ সাজান · F5 হালনাগাদ · Esc ফিরুন

`argvus config get /launcher --effective`

`$XDG_CONFIG_HOME/argvus/config/launcher.json` → `$XDG_CACHE_HOME/argvus/launcher/index.json`

Quickshell: `launcher/Theme.qml`

অনুসন্ধান সেট করুন → `argvus control-center launcher`.

## প্রকল্প সুইচার (`SUPER + O`)

`argvus projects` (`SUPER + O`) আপনি যে প্রকল্পগুলো যোগ করেছেন সেগুলো তালিকাভুক্ত করে এবং নির্বাচিতটিকে তার নিজস্ব Hyprland কর্মক্ষেত্রে খুলে, যার ডিরেক্টরিতে একটি `argvus terminal` থাকে। যদি প্রকল্পের কর্মক্ষেত্র ইতিমধ্যেই বিদ্যমান থাকে, সুইচার কেবল এটিকে ফোকাস করে।

কীবোর্ড-শুধু অ্যাক্সেসের জন্য, `SUPER + CTRL + 1` থেকে `SUPER + CTRL + 9` পর্যন্ত সেই পজিশনে প্রজেক্টটি তালিকায় খুলুন, মেনু ব্যবহার না করে। পজিশনগুলি মেনুতে প্রদর্শিত সংখ্যাগুলি। এগুলি তালিকার ক্রম অনুসরণ করে, তাই একটি প্রজেক্ট যোগ বা মুছে ফেলা এগুলিকে পরিবর্তন করতে পারে। `argvus projects open <number or directory name>` টার্মিনাল থেকে একই কাজ করে, এবং ব্যর্থতা একটি নোটিফিকেশন হিসেবে দেখানো হয়।

কার্যকর প্রকল্পের তালিকাটি ৯-এর মধ্যে সীমাবদ্ধ, কারণ এটিই `SUPER + CTRL + 1..9` ঠিক করতে পারে। `argvus projects add` (এবং নিয়ন্ত্রণ কেন্দ্রের প্রকল্প পৃষ্ঠা, যা এটিকে কল করে) এমন কোনো প্রকল্প বা মূল যোগ করতে অস্বীকার করে যা মোট সংখ্যা ৯-এর বেশি করবে, এবং পরিবর্তে ত্রুটির রিপোর্ট করে।

একটি প্রকল্প `projects` অংশের `argvus-config`-এর দুটি স্থান থেকে আসে:

- `paths`: ব্যক্তিগত প্রকল্পের ডিরেক্টরিগুলি।
- `roots`: সেই ডিরেক্টরিগুলি যাদের সরাসরি সাবডিরেক্টরি প্রকল্প। বিদ্যমান নয় এমন একটি রুট উপেক্ষিত হয়।

ডিফল্টভাবে কোনো রুট বা পথ কনফিগার করা নেই; কমপক্ষে একটি যোগ করুন, তারপরে `SUPER + O` এর কিছু তালিকাভুক্ত করতে।

এগুলি একটি টার্মিনাল থেকে পরিচালনা করুন:

```sh
argvus projects add ~/Work/api          # one project
argvus projects add --root ~/Clients    # every subdirectory of ~/Clients
argvus projects remove ~/Work/api       # removes it from paths and roots
argvus projects list                    # prints the roots and paths
```

`argvus projects pick` একই তালিকা দেখায় এবং এটি খুলার পরিবর্তে নির্বাচিত পথটি মুদ্রণ করে। অন্যান্য সরঞ্জাম এটি ব্যবহার করতে পারে, যেমন `argvus git` করে। বাতিল করলে কিছুই মুদ্রিত হয় না।

যদি কোনো মূল বা পথ না থাকে, `SUPER + O` জানায় যে কোনো প্রকল্প পাওয়া যায়নি। একটি ঐচ্ছিক সম্পাদক কমান্ড, `/projects/editor`, যখন ওয়ার্কস্পেস তৈরি করা হয় তখন একই ওয়ার্কস্পেসে শুরু হয়।

এন্ট্রিগুলি কার্যকর কনফিগারেশন থেকে পড়া হয়; লঞ্চার কোনো কপি রাখে না।

একটি প্রকল্প খুললেও তার পথকে সেশনের সক্রিয় প্রকল্প হিসেবে রেকর্ড করে, যা ডেভ ড্যাশবোর্ড টেলিমেট্রি ব্লক (`argvus widget-telemetry`) পড়ে সেই প্রকল্পটির গিট, শুননো পোর্ট এবং কন্টেইনার রিপোর্ট করতে।

## এসএসএইচ (`SUPER + ALT + S`)

**ARGVUS SSH** · GTK 4 / TUI · `↑` `↓` `Enter` `Esc`

ARGVUS SSH-এর জন্য স্থানীয় SSH সার্ভিস দরকার। `sshd.service` ও `sshd.socket` কোনোটিই সক্রিয় না থাকলে কিছু খোলে না এবং একটি বিজ্ঞপ্তি "SSH পরিষেবা নিষ্ক্রিয়।" দেখায়। `sudo systemctl enable --now sshd` দিয়ে এটি চালু করুন। পিকার ARGVUS SSH-এর জন্য নির্বাচিত ইন্টারফেসে খোলে (ডিফল্ট GTK 4); TUI হোস্টের ঠিকানা, ব্যবহারকারী, পোর্ট ও শনাক্তকরণ ফাইল দেখায়, আর বোতাম দুটি **সংযুক্ত হন** ও **কমান্ড কপি করুন**।

`SUPER + ALT + S` `~/.ssh/config`-এ সংজ্ঞায়িত হোস্টগুলির সাথে একটি পিকার খুলে। নির্বাচিত হোস্টটি বর্তমান ওয়ার্কস্পেসে `ssh <host>` চালানো একটি নতুন ARGVUS টার্মিনালে খোলে।

### সেটআপ

~/.ssh/config-এ প্রতিটি সার্ভারের জন্য একটি `Host` এন্ট্রি যোগ করুন:

```ini
Host myhost
    HostName myhost.local
    User boss
    IdentityFile ~/.ssh/myhost
    IdentitiesOnly yes
```

প্রথমে নিশ্চিত করুন যে  `~/.ssh/config` `ssh myhost` একটি সাধারণ টার্মিনালে কাজ করে। লঞ্চারটি শুধুমাত্র `ssh` চালায়; প্রমাণীকরণ, কী এবং হোস্ট যাচাই OpenSSH দ্বারা পরিচালিত হয়।

### ব্যবহার করুন

1. `SUPER + ALT + S` টিপুন।
2. হোস্টের নামের কিছু অংশ টাইপ করুন, অথবা তীর চিহ্ন ব্যবহার করুন।
3. `Enter` চাপুন। টার্মিনাল খুলে যায় এবং `ssh <host>` চালায়।

যখন সেশন শেষ হয়, উইন্ডোটি খোলা থাকে এবং এক্সিট স্ট্যাটাস দেখায়, উদাহরণস্বরূপ `ssh exited with status 0. Press Enter to close.` বন্ধ করার জন্য `Enter` চাপুন। এটি GitHub, GitLab এবং Gitea-এর মতো ফোরজগুলির জন্য গুরুত্বপূর্ণ: তারা আপনাকে প্রমাণীকরণ করে এবং সাথে সাথেই সংযোগ বন্ধ করে দেয় কারণ তারা শেল প্রদান করে না। উইন্ডোটি তাদের বার্তা স্ক্রিনে রাখে, হারিয়ে যায় না।

### নিয়ম

- ওয়াইল্ডকার্ড এন্ট্রিগুলি (`Host *`, `Host *.internal`) ম্যাচ ব্লক, লক্ষ্য নয়, এবং কখনও তালিকাভুক্ত হয় না।
- একটি `Host` লাইনের প্রতিটি অ্যালিয়াস আলাদাভাবে তালিকাভুক্ত করা হয় (`Host a b` তে `a` এবং `b` তালিকাভুক্ত রয়েছে)। ডুপ্লিকেটগুলিকে মুছে ফেলা হয়।
- `Include` দিয়ে লোড করা ফাইলে শুধুমাত্র সংজ্ঞায়িত হোস্টগুলি তালিকাভুক্ত করা হয় না; পিকার শুধুমাত্র মূল ফাইলটি পড়ে।
- শুধুমাত্র অক্ষর, সংখ্যা, `.`, `-` এবং `_` দিয়ে তৈরি ছদ্মনামগুলি চালু করা হয়। অন্য কোনো নাম নোটিফিকেশনের সাথে প্রত্যাখ্যাত হয়।
- কনফিগে উইন্ডোজ লাইন সমাপ্তি (CRLF) গ্রহণযোগ্য।
- `ARGVUS_SSH_CONFIG` কনফিগারেশন ফাইলের পথ প্রতিস্থাপন করে, যা পরীক্ষা করার জন্য উপকারী।

### কমান্ড

```sh
argvus ssh
argvus ssh --tui
argvus ssh list          # prints the configured hosts, one per line
argvus ssh open myhost   # opens a specific host without the picker
```

### সমস্যা সমাধান

| উপসর্গ | কারণ এবং সংশোধন |
| --- | --- |
| বিজ্ঞপ্তি "~/.ssh/config-এ কোনো হোস্ট পাওয়া যায়নি" | ফাইলটি অনুপস্থিত বা এতে কিছু নেই`Host`লাইন। চালাও`argvus ssh list`পরীক্ষা করতে। |
| বিজ্ঞপ্তি "SSH পরিষেবা নিষ্ক্রিয়।" | sshd বন্ধ আছে। `sudo systemctl enable --now sshd` দিয়ে চালু করুন। |
| পিকার থেকে একটি হোস্ট অনুপস্থিত | এটি একটি ওয়াইল্ডকার্ড, যা আসে একটি `Include`ফাইল, অথবা অনুমোদিত সেটের বাইরে অক্ষর রয়েছে। এটি একটি সাধারণ ছদ্মনামে মূল ফাইলে রাখুন। |
| উইন্ডোটি সঙ্গে সঙ্গে একটি ত্রুটি স্থিতি দেখায় | চালান `ssh <host>`সাধারণ টার্মিনালে সম্পূর্ণ বার্তা দেখতে (অপ্রাপ্য হোস্ট, ভুল কি, ইত্যাদি)। |
| জানালাটি দেখায়`message.ssh_session_ended`পাঠ্য এর পরিবর্তে | ইনস্টল করা হয়েছে`argvus`প্যাকেজটি এই সংস্করণের থেকে পুরনো। আপডেট করুন`argvus`. |

`openssh` এবং `argvus` (`argvus terminal` কমান্ড) প্রয়োজন।

## SSH কীস (`argvus keys`)

`argvus keys` `~/.ssh`-এ কী জোড়াগুলি এবং ssh-agent দ্বারা রাখা কীগুলির ব্যবস্থাপনা করে। এটির কোনো শর্টকাট নেই। কন্ট্রোল সেন্টারের (অ্যাপ্লিকেশন) **SSH কী** পৃষ্ঠা একই কমান্ডগুলি ব্যবহার করে।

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

প্রতিটি কমান্ডে প্রযোজ্য নিয়ম:

- একটি কী নাম `~/.ssh` এর অধীনে একটি ফাইল নাম হয়ে যায়, তাই এতে শুধুমাত্র অক্ষর, সংখ্যা, ডট, হাইফেন এবং আন্ডারস্কোর থাকতে পারে। এটি একটি ডট দিয়ে শুরু হতে পারে না বা `.pub` দিয়ে শেষ হতে পারে না। একটি বিদ্যমান জোড়া কখনও ওভাররাইট করা হয় না।
- শুধুমাত্র একটি পাবলিক ফাইলের (`NAME.pub`) সাথে থাকা জোড়াগুলি তালিকাভুক্ত করা হয়, এবং শুধুমাত্র সেগুলিই লোড, আনলোড বা মুছে ফেলা যেতে পারে।
- পাসফ্রেজ কখনই কমান্ড আর্গুমেন্ট হিসেবে পাঠানো হয় না, লগে লেখা হয় না বা কন্ট্রোল সেন্টারে দেখানো হয় না। `load` এবং `generate --passphrase` একটি ARGVUS টার্মিনাল খুলে, এবং OpenSSH সেই টার্মিনাল থেকে সিক্রেট পড়ে।
- `list` রিপোর্ট করে `unknown` `loaded` কলামে যখন এজেন্ট পৌঁছানো যায় না। এটি কখনই অনুমান করে না।
- `delete` স্থায়ীভাবে প্রাইভেট কীটি মুছে দেয়। আপনার যদি এখনও কোন কী প্রয়োজন হয় তবে তার একটি কপি রাখুন।
- `ARGVUS_SSH_DIR` `~/.ssh` প্রতিস্থাপন করে, যা পরীক্ষার জন্য উপকারী।

এজেন্ট হল `argvus-ssh-agent.service` ব্যবহারকারী সেবা যা `argvus-session` দ্বারা শুরু করা হয়েছে। `SSH_AUTH_SOCK` সেশনে এটিকে নির্দেশ করে।

`openssh` (`ssh-keygen` এবং `ssh-add`) এবং `argvus` (`argvus terminal` কমান্ড) প্রয়োজন।

| উপসর্গ | কারণ এবং সংশোধন |
| --- | --- |
| `load`একটি টার্মিনাল খুলে, কিন্তু কী লোড হয়নি | সেই টার্মিনালে পাসফ্রেজ টাইপ করুন। যদি এটি জিজ্ঞাসা করা না হয়, তাহলে চালান`ssh-add -l`দেখতে যে এজেন্টের কাছে কী আছে। |
| টার্মিনাল দেখাচ্ছে `Could not open a connection to your authentication agent` | Hyprland এজেন্টের আগে শুরু হয়েছিল, তাই এর টার্মিনালে অভাব রয়েছে `SSH_AUTH_SOCK`. লঞ্চার ফিরে আসে `$XDG_RUNTIME_DIR/ssh-agent.socket`, তাই আপডেট করুন`argvus-launcher`এবং একটি নতুন টার্মিনাল খুলুন। |
| `list` shows `unknown`এতে`loaded`কলাম | এজেন্টটি পৌঁছানো যাচ্ছে না। পরীক্ষা করুন`systemctl --user status argvus-ssh-agent.service`এবং`SSH_AUTH_SOCK` variable. |
| `delete`রিপোর্ট করে যে চাবিটি লোড হয়েছে | চালান `argvus keys unload NAME`প্রথমে, তারপর আবার এটি মুছে দিন। |
| `generate`রিপোর্ট করে যে নামটি ইতিমধ্যে বিদ্যমান | অন্য একটি নাম বেছে নিন। বিদ্যমান জোড়াগুলি কখনো প্রতিস্থাপিত হয় না। |

## GPG কী (`argvus gpg`)

`argvus gpg` তালিকা তৈরি করে এবং GPG কী রপ্তানি করে এবং পাবলিক কী আমদানি করে। gpg-agent সর্বদা `pinentry-gtk` ব্যবহার করে: ARGVUS যে pinentry টি `gpg-agent.conf` তে লিখে, কী তৈরি করার আগে। এর কোনো শর্টকাট নেই। কন্ট্রোল সেন্টারের **GPG কী** পাতা একই কমান্ড ব্যবহার করে।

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

`generate` এই অপশনগুলো নেয়:

- `--algo rsa|dsa` কী অ্যালগরিদম বেছে নেয়। ডিফল্ট হল `rsa`।
- `--bits` কী সাইজ নির্বাচন করে। RSA `1024`, `2048`, `3072` এবং `4096` গ্রহণ করে, যেখানে `4096` ডিফল্ট। DSA `1024`, `2048` এবং `3072` গ্রহণ করে, যেখানে `2048` ডিফল্ট; gpg বড় DSA কী তৈরি করতে পারে না, তাই `4096` gpg চালানোর আগে অগ্রহণযোগ্য।
- `--expire` কোনো মেয়াদ শেষ ছাড়া `0` নেয়, একটি সংখ্যা যা `d`, `w`, `m` বা `y` দ্বারা অনুসরণ করা হয় (যেমন `2y`), অথবা একটি ISO তারিখ `YYYY-MM-DD`, যা অবশ্যই একটি বাস্তব তারিখ হতে হবে।
- `--passphrase-stdin` স্ট্যান্ডার্ড ইনপুটের প্রথম লাইন থেকে পাসফ্রেজ পড়ে। কন্ট্রোল সেন্টার এটি ব্যবহার করে। খালি লাইন প্রত্যাখ্যাত হয়।
- `--no-passphrase --yes` একটি অরক্ষিত কী তৈরি করে। দুটি পাসফ্রেজ মোড একত্রিত করা যায় না।

প্রত্যেকটি কী получает একটি সার্টিফাই-এবং-স্বাক্ষর প্রাইমারি কী এবং একটি এনক্রিপশন সাবকী, তাই এটি ফাইল এনক্রিপ্ট করতে এবং কমিট এবং প্যাকেজ স্বাক্ষর করতে পারে। সাবকীটি প্রাইমারি কীর সাথে মিলে: `rsa` একই আকার সহ RSA এর জন্য, এবং `elg` একই আকার সহ DSA এর জন্য, যা DSA স্ট্যান্ডার্ডের জন্য প্রয়োজনীয় জুটি।

প্রতিটি কমান্ডে প্রযোজ্য নিয়ম:

- পাসফ্রেজ কখনো কমান্ড আর্গুমেন্ট হিসেবে পাঠানো হয় না, লগে লেখা হয় না বা কন্ট্রোল সেন্টারে প্রদর্শিত হয় না। `--passphrase-stdin` এর মাধ্যমে পাসফ্রেজ পাইপ থেকে ফাইল ডিসক্রিপ্টর 0 এর মাধ্যমে gpg তে যায়। ওই বিকল্প না থাকলে, gpg pinentry উইন্ডো জিজ্ঞেস করে, যা `gpg-agent` খোলে।
- `--no-passphrase` প্রাইভেট কী নিরাপত্তা ছাড়া সংরক্ষণ করে। এটি প্রত্যাখ্যান করা হয় যদি না `--yes` দেওয়া হয়।
- `import` যেকোনো ফাইল বাতিল করে যা একটি গোপন চাবির প্যাকেট ধারণ করে, ASCII বা বাইনারি ফর্মে। প্রাইভেট কী শুধুমাত্র `export-private` এর মাধ্যমে কীরিং থেকে বের হয়, যা `--yes` প্রয়োজন এবং মোড `600` এ লেখে; `import-private` এটি আবার ফিরিয়ে আনে।
- যে কমান্ডগুলি কী পরিবর্তন বা প্রকাশ করে (`export-private`, `delete`, `edit sign`, `edit revoke`, `keyserver send`) তাদের `--yes` প্রয়োজন। কন্ট্রোল সেন্টার এটি কেবল নিজের নিশ্চিতকরণের পরে প্রদান করে।
- গোপন কী ব্যবহার করে যে কমান্ডগুলো চালানো হয় তা gpg-কে `--no-tty` দিয়ে চালায়, তাই gpg কখনোই টার্মিনাল খোলার চেষ্টা করে না। পাসফ্রেজটি পিনএন্ট্রি উইন্ডো থেকে আসে, `generate --passphrase-stdin` ব্যতীত।
- `generate` `pinentry-gtk` ব্যবহার করতে gpg-agent কে তৈরি করে। এটি সেই লাইনটি `# BEGIN argvus-managed pinentry` এবং `# END argvus-managed pinentry` মার্কারের মধ্যে লিখে, বাকিগুলি `gpg-agent.conf` রাখে, এবং পূর্ববর্তী ফাইলটি `gpg-agent.conf.bak` হিসেবে সংরক্ষণ করে। যখন ব্লকটি ইতিমধ্যেই `pinentry-gtk` নামে থাকে, ফাইল এবং gpg-agent যেভাবে আছে তেমনই থাকায়। কমান্ডটি চলতে অস্বীকার করে যখন `gpg-agent.conf` ইতিমধ্যেই সেই ব্লক এর বাইরে `pinentry-program` সেট করে, যাতে দুটি মান কখনো সংঘর্ষ না করে।
- প্যাকেজ ইনস্টল করা কখনও `~/.gnupg`-তে লিখে না। কনফিগারেশন কেবল তখনই পরিবর্তিত হয় যখন একটি কী তৈরি করা হয়।
- `GNUPGHOME` `~/.gnupg`-কে প্রতিস্থাপন করে, যা পরীক্ষা করার জন্য ব্যবহারযোগ্য।

`gnupg` এবং `pinentry` আবশ্যকীয় নির্ভরশীলতা: কী কমান্ডগুলির জন্য gpg প্রয়োজন, এবং পাসফ্রেজ উইন্ডোটি হল `pinentry-gtk`।

| উপসর্গ | কারণ এবং সংশোধন |
| --- | --- |
| `generate`পাসফ্রেজ উইন্ডো খোলে না | চেক করুন`argvus gpg status`. `pinentry-gtk`ইনস্টল করা আবশ্যক, এবং সেশনটি প্রকাশ করতে হবে`WAYLAND_DISPLAY` or `DISPLAY`. |
| `generate`প্রতিবেদন জানায় যে`pinentry-gtk`ইনস্টল করা হয়নি | ইনস্টল করুন `pinentry` package. |
| `generate` reports a `pinentry-program`ARGVUS ব্লকের বাইরের লাইন | সেই লাইনটি সরান `~/.gnupg/gpg-agent.conf`, তারপর আবার কমান্ডটি চালান। |
| `generate`রিপোর্ট করে যে কী সাইজ সমর্থিত নয় | অ্যালগরিদমের জন্য সাইজ পরীক্ষা করুন: DSA 3072 বিটে থেমে যায়। |
| `generate`রিপোর্ট করে যে এনক্রিপশন সাবকি যোগ করা যায়নি | কী তৈরি করা হয়েছে। সাবকি যোগ করুন`gpg --quick-add-key FINGERPRINT cv25519 encr 2y`, অথবা কীটি মুছে দিন `gpg --delete-secret-and-public-key`এবং এটি আবার তৈরি করুন। |
| `import`একটি ফাইল প্রত্যাখ্যান করে | ফাইলটিতে একটি ব্যক্তিগত কী রয়েছে। অন্য যন্ত্রে কেবলমাত্র পাবলিক কী রপ্তানি করুন`argvus gpg export-public`. |
| `list` কোন চাবি দেখাচ্ছে না | চাবির গুচ্ছটি `GNUPGHOME` (or `~/.gnupg`) খালি। চালান `argvus gpg generate`একটি কী তৈরি করতে। |

## স্নিপেটস (`SUPER + ALT + N`)

**ARGVUS স্নিপেট** · GTK 4 / Wayland · `↑` `↓` `Enter` `Esc`

`SUPER + ALT + N` আপনার স্নিপেটসের সাথে একটি পিকার খুলে। নির্বাচিত স্নিপেটটি ক্লিপবোর্ডের মাধ্যমে না গিয়ে কার্সরের স্থানে ফোকাস করা উইন্ডোতে টাইপ করা হয়।

### সেটআপ

একটি নাম এবং তার টেক্সট দিয়ে একটি স্নিপেট যোগ করুন:

```sh
argvus snippets add "email" "you@example.com"
```

এটি সংরক্ষিত হয়েছে কিনা পরীক্ষা করুন:

```sh
argvus snippets list
```

স্নিপেটগুলি argvus config এর `snippets` অংশে,  `argvus config` `{name, content}` এন্ট্রিরূপে রাখা হয়। আপনি এগুলি `argvus config get /snippets/items` দিয়ে পড়তে পারেন।

### ব্যবহার করুন

1. সেই অ্যাপ্লিকেশনের টেক্সট ফিল্ডে ক্লিক করুন যা টেক্সটটি পেতে হবে।
2. `SUPER + ALT + N` টিপুন।
3. নামে স্নিপেটটি নির্বাচন করুন এবং `Enter` চাপুন। টেক্সটটি কার্সরের স্থানে টাইপ করা হবে।

### কমান্ড

```sh
argvus snippets add "NAME" "CONTENT"   # adds a snippet, or replaces the one with the same name
argvus snippets remove NAME            # removes a snippet
argvus snippets list                   # prints index and name, one per line
argvus snippets open NAME              # types a snippet by name
argvus snippets open 2                 # types the snippet at position 2 of `list`
argvus snippets                        # opens the picker (same as the shortcut)
argvus snippets --help                 # shows the options and an example
```

### নিয়ম

- নামগুলো অনন্য এবং কেস-সংবেদনশীল। একটি বিদ্যমান নামের সাথে একটি স্নিপেট যোগ করলে তার বিষয়বস্তু প্রতিস্থাপিত হয়।
- বিষয়বস্তু খালি হতে পারবে না: একটি খালি স্নিপেটকে পাওয়া যায়নি হিসাবে রিপোর্ট করা হয়।
- `open` শুধুমাত্র সংখ্যা দিয়ে তৈরি একটি নামকে একটি অবস্থান হিসেবে বিবেচনা করে। অস্পষ্টতা এড়াতে এমন নাম ব্যবহার করুন যেগুলিতে অক্ষর আছে, যেমন `code2`।
- একটি অবস্থান বোঝায় `list` দ্বারা প্রদর্শিত ক্রম। একটি অংশ সরালে তার পরে থাকা অংশগুলির অবস্থান পরিবর্তিত হয়।

### সমস্যা সমাধান

| উপসর্গ | কারণ এবং সংশোধন |
| --- | --- |
| শর্টকাট চাপলে "কোনো স্নিপেট নেই" নোটিফিকেশন | এখনো কোনো স্নিপেট যোগ করা হয়নি। চালান `argvus snippets add` first. |
| `open`প্রতিবেদন অনুসন্ধান করা অংশটি পাওয়া যায়নি | নামটি সম্পূর্ণ মিলছে না। তুলনা করুন `argvus snippets list`. |
| অ্যাপ্লিকেশনে কিছুই প্রদর্শিত হচ্ছে না | ফোকাস করা উইন্ডোটি একটি টেক্সট ফিল্ড নয়, অথবা এটি একটি X11 অ্যাপ্লিকেশন যা XWayland-এর অধীনে চলছে, যা এই ধরনের ইনপুট উপেক্ষা করতে পারে। একটি নেটিভ ওয়েইল্যান্ড অ্যাপ্লিকেশনের সাথে পরীক্ষা করুন। |

প্রয়োজন `wtype`, `jq` এবং `argvus` (`argvus config` কমান্ড)।

`wtype` ওয়াইল্যান্ড ইনপুট স্তরে কি প্রেস সিমুলেট করে। কিছু X11 অ্যাপ্লিকেশন যেগুলো XWayland-এর অধীনে চলে, এই ইভেন্টগুলো উপেক্ষা করে, তাই টেক্সট সেখানে প্রদর্শিত নাও হতে পারে যদিও স্নিপেটটি পাওয়া গিয়েছে।

## গিট (`SUPER + ALT + G`)

`SUPER + ALT + G` `SUPER + O` এর মতো একই প্রজেক্ট পিকার খুলে। একটি প্রজেক্ট নির্বাচন করলে `lazygit` (বা `gitui`) সরাসরি এতে খুলে, বর্তমান ওয়ার্কস্পেসে একটি নতুন ARGVUS টার্মিনালে। প্রজেক্টটি আগে নির্বাচন করার জন্য আলাদা কোনো ধাপ নেই।

### সেটআপ

দুটি টুলের একটি ইনস্টল করুন। এই উভয়ই এই প্যাকেজের ঐচ্ছিক ডিপেনডেন্সি:

```sh
sudo pacman -S lazygit   # or: sudo pacman -S gitui
```

### ব্যবহার করুন

1. `SUPER + ALT + G` টিপুন।
2. তালিকায় একটি প্রকল্প বেছে নিন, অথবা বাতিল করতে `Esc` চাপুন। বাতিল করলে কিছু খুলবে না।
3. টার্মিনাল প্রকল্প ডিরেক্টরিতে খোলে এবং TUI শুরু করে।

একটি প্রকল্প যা git রিপোজিটরি নয়, একটি নোটিফিকেশন দেখায় এবং কিছু খোলে না। পিকার এড়ানোর জন্য, একটি ডিরেক্টরি পাস করুন:

```sh
argvus git ~/Projects/api
```

### টুল নির্বাচন করা

`argvus-git` ইনস্টল হলে `lazygit` ব্যবহার করে, এবং অন্যথায় `gitui` ব্যবহার করে। `gitui` পছন্দ করতে, এই কমান্ডের জন্য `ARGVUS_GIT_TUI` সেট করুন:

```sh
ARGVUS_GIT_TUI=gitui argvus git
```

। ভেরিয়েবলটি সেই কমান্ডের পরিবেশ থেকে পড়া হয় যা স্ক্রিপ্ট চালায়। এটি ARGVUS কনফিগারেশনে সংরক্ষিত নেই।

### সমস্যা সমাধান

| উপসর্গ | কারণ এবং সংশোধন |
| --- | --- |
| নোটিফিকেশন "গিট রেপোজিটরি নয়" | নির্বাচিত প্রকল্পটি একটি গিট রেপোজিটরি নয়, অথবা এর ডিরেক্টরি স্থানান্তরিত হয়েছে। এটি সরান বা ঠিক করুন `argvus projects remove`. |
| বিজ্ঞপ্তি "lazygit বা gitui ইনস্টল করুন" | উভয় টুলই নেই `PATH`. তাদের মধ্যে একটি ইনস্টল করুন। |
| পিকারের কোনো প্রকল্প দেখায় না | কোনো প্রকল্প যোগ করা হয়নি। ব্যবহার করুন `argvus projects add`. |

## ইমোজি পিকার (`SUPER + .`)

`SUPER + .` → **ARGVUS Emoji** (`argvus emoji-picker`). ←↑↓→  Tab   / নাম বা কীওয়ার্ড দিয়ে খুঁজুন   Enter সন্নিবেশ   Ctrl+C কপি   Ctrl+D প্রিয়   Esc.

শুরুতে সব ট্যাব খোলে। Tab দিয়ে বিভাগ এবং তীরচিহ্ন দিয়ে ইমোজি বদলান।

## ক্যালকুলেটর (`SUPER + C`)

`SUPER + C` → `argvus calculator` (ARGVUS / GTK4).

## প্যাকেজিং এবং ডিপেন্ডেন্সি

`argvus-launcher` প্যাকেজটি স্থাপত্য-নিরপেক্ষ এবং এটি ইনস্টল করে:

- `argvus launcher`, `argvus-snippets`, `argvus-git`, একই ডিরেক্টরির অধীনে;

প্রয়োজনীয় নির্ভরতা: `argvus-session`, `argvus-appearance`, `argvus`, `bash`, `jq`, `hyprland`, `libnotify`, `quickshell`, `qt6-declarative`, `wl-clipboard`, `wtype`, `gnupg` এবং `pinentry` (যা `pinentry-gtk` প্রদান করে)। ঐচ্ছিক নির্ভরতা: `lazygit` এবং `gitui`, git TUI-এর জন্য।

## সমস্যা সমাধান

| উপসর্গ | কারণ এবং সংশোধন |
| --- | --- |
| `SUPER + D`কিছুই খুলছে না | `argvus launcher` · `argvus control-center launcher` · `quickshell` · `argvus` |
| `SUPER + D`কোনো অ্যাপ্লিকেশন তালিকাভুক্ত নয় | অ্যাপ্লিকেশনগুলির কোনো ডেস্কটপ এন্ট্রি নেই। শুধুমাত্র অ্যাপ্লিকেশন যা একটি`.desktop`ফাইল দেখানো হয়েছে। |
| মেনুগুলো একটি পুরোনো ফন্ট ব্যবহার করে | `font:`সেশন শুরুতে লাইনটি পুনরায় লেখা হয়। ফন্ট পরিবর্তনের পরে সেশনটি পুনরায় শুরু করুন। |
| `SUPER + O`প্রতিবেদন করে যে কোনো প্রকল্প পাওয়া যায়নি | কোনো মূল বা পথ কনফিগার করা নেই, অথবা ডিরেক্টরি আর বিদ্যমান নেই। চালান `argvus projects list`. |
| `SUPER + C` / `SUPER + .` | `argvus`, `wl-clipboard`, `wtype` |
| একটি চিটশিট খোলা যায় না | সেই নাম এবং ভাষার জন্য ফাইলটি বিদ্যমান নয়। চিটশিটস القسمে বর্ণিত পথগুলি পরীক্ষা করুন। |
| `SUPER + H`কিছু দেখায় না | ইতিহাস খালি, বা ক্লিপবোর্ড রেকর্ডার থেকে`argvus-session`এখনও কিছু সংরক্ষণ করা হয়নি। |

## সম্পর্কিত উপাদানসমূহ

| উপাদান | দায়িত্ব |
| --- | --- |
| `argvus-hyprland` | মেনুগুলির জন্য শর্টকাট এবং হাইপ্রল্যান্ড উইন্ডো নিয়মগুলি ঘোষণা করে। |
| `argvus` (`argvus config`) | প্রকল্পগুলি, স্নিপেটগুলি এবং ডিফল্ট লঞ্চার সেটিং সংরক্ষণ করে। |
| `argvus` (`argvus terminal`) | SSH সেশন, প্রজেক্ট টার্মিনাল এবং পাসফ্রেজ প্রম্পট খুলে`argvus keys`. |
| `argvus` (`argvus widget-telemetry`) | `argvus projects` দ্বারা লিখিত সক্রিয় প্রকল্প পড়ে। |
| `argvus` (`argvus i18n`) | লঞ্চার স্ক্রিপ্টগুলিতে ব্যবহৃত অনুবাদিত বার্তাগুলি সরবরাহ করে। |
| `argvus` (`argvus control-center`) | `argvus projects` এর মাধ্যমে প্রকল্প তালিকা সম্পাদনা করে। |

`/launcher/show_icons`: `true` / `false`.

`/launcher/selected_category`: `""` (All), `applications`, `windows`, `settings`, `actions`, `projects`, `ssh`, `files`, `help`.

`/launcher/application_sort`: `recent` (সম্প্রতি খোলা, ডিফল্ট) বা `alphabetical` (A–Z)।

নিয়ন্ত্রণ কেন্দ্র > পছন্দসমূহ > লঞ্চার ও অনুসন্ধান > লঞ্চার প্রদর্শন মোড-এ লঞ্চারের উপস্থাপনা বেছে নিন:

- **ক্লাসিক** — বর্তমান লঞ্চার। এই সেটিং তৈরি হওয়ার আগে তৈরি কনফিগারেশনেও নির্বাচিত থাকে।
- **উইন্ডো গ্রিড** — অনুসন্ধান ফলাফলের প্রতিক্রিয়াশীল গ্রিডসহ ভাসমান লঞ্চার। নতুন ইনস্টলেশনের জন্য এটি ডিফল্ট।
- **ফুলস্ক্রিন গ্রিড** — GNOME অনুপ্রাণিত অনুসন্ধান ফলাফলের ফুলস্ক্রিন গ্রিড, যা একটি নেটিভ layer-shell সারফেসে আঁকা হয়।

তিনটি মোডই একই Rust অনুসন্ধান ইঞ্জিন, ফলাফল, র‍্যাঙ্কিং এবং ক্রিয়া ভাগ করে। লঞ্চার বন্ধ থাকলেও সার্চ ইঞ্জিন চালু থাকে (নিষ্ক্রিয় অবস্থায়, CPU ব্যবহার ছাড়া), তাই লঞ্চার সাথে সাথে শেষ ফলাফল নিয়ে খোলে এবং সেগুলো নতুন করে। চেহারা ও সেটিংস অপরিবর্তিত থাকে। মোডটি `$XDG_CONFIG_HOME/argvus/config/launcher.json`-এ সংরক্ষিত হয় এবং সেশন পুনরায় চালু না করে বা দ্বিতীয় লঞ্চার না শুরু করে সাথে সাথে প্রযোজ্য হয়। গ্রিড মোডে তীর চিহ্নগুলি বর্তমান কলাম সংখ্যা অনুযায়ী নির্বাচনকে স্থানিকভাবে সরায়, Enter নির্বাচন খোলে, Esc লঞ্চার বন্ধ করে এবং টাইপ করলে গ্রিড ফিল্টার হয়।

files উৎস সক্রিয় থাকলে ফাইল অনুসন্ধান ব্যবহারকারীর HOME ফোল্ডার স্বয়ংক্রিয়ভাবে স্ক্যান করে এবং .config ও .cache-এর মতো সিস্টেম ফোল্ডার বাদ দেয়। সব প্রদর্শন মোডে সক্রিয় উৎসগুলোতে খুঁজতে সব নির্বাচন করুন অথবা শুধু ফাইল খুঁজতে ফাইল নির্বাচন করুন। ডিস্কের সূচি প্রয়োজন অনুযায়ী হালনাগাদ হয় এবং HOME বা নির্ধারিত ফোল্ডার অন্তর্ভুক্ত করে।

নিয়ন্ত্রণ কেন্দ্রে নির্বাচিত অনুসন্ধান উৎস তিনটি মোডেই মান্য হয়: অ্যাপ্লিকেশন, উইন্ডো, সেটিংস, অ্যাকশন, প্রকল্প, SSH, ফাইল এবং সহায়তা। কোনো উৎস নিষ্ক্রিয় করলে সেটি সব মোড থেকে সরে যায়।

`/launcher/display_mode`: `classic`, `windowed_grid` (ডিফল্ট) বা `fullscreen_grid`।

অ্যাপের লেখা Control Center → Appearance → Desktop Style → Fonts-এর Applications Font অনুসরণ করে। GTK অ্যাপ gtk-font-name ব্যবহার করে; সংখ্যা ও শিরোনামের আকার অপরিবর্তিত থাকে। লঞ্চার তৈরি apps_family পড়ে ও পরিবর্তন দেখে।

**ARGVUS ক্লিপবোর্ড** · `argvus clipboard` · `Super + H` · `↑` `↓` (নেভিগেট করুন) · `/` (খুঁজুন) · `Enter` (কপি করুন) · `Delete` (ইতিহাস মুছুন) · `Esc` (বন্ধ করুন)

লগইনের সময় Launcher আড়ালে চালু হয় এবং পটভূমিতে অ্যাপের তালিকা লোড করে।

**Floating Windows** · `Ctrl+D` / 📌 · ডকে পিন করুন.

### ARGVUS Launcher (TUI)

```sh
argvus launcher --tui
argvus launcher --gui
```

লঞ্চার TUI GTK লঞ্চারের মতো চলে: পুরো মনিটর ঢেকে থাকা layer-shell ওভারলে স্তরে একটি Kitty প্যানেল, টাস্কবারসহ। এটি উইন্ডো নয়, তাই কোনো উইন্ডো রুল, বর্ডার, ছায়া, গোল কোণ বা উইন্ডো অ্যানিমেশন প্রযোজ্য নয়। প্যানেলের চারপাশের পটভূমি সম্পূর্ণ স্বচ্ছ; ব্লার চালু থাকলে Hyprland টাস্কবারসহ পেছনের সবকিছু কোনো রঙের আভা ছাড়াই ঝাপসা করে, আর বন্ধ থাকলে ডেস্কটপ ঝাপসা না হয়ে দেখা যায়। TUI নিজের বর্ডারওয়ালা ১১৫ × ২৫ সেলের প্যানেল আঁকে, যা অনুভূমিকভাবে মাঝখানে থাকে এবং উপরে খালি উল্লম্ব জায়গার এক-তৃতীয়াংশ রাখে। প্যানেল GTK লঞ্চার প্যানেলের মতো অস্বচ্ছ, তাই লঞ্চারের স্বচ্ছতা সেটিং এতে প্রযোজ্য নয়। লঞ্চার খোলা থাকলে কীবোর্ড দখলে থাকে। পটভূমিতে ক্লিক করলে বা Esc চাপলে লঞ্চার বন্ধ হয়।

### ARGVUS Snippets (TUI)

```sh
argvus snippets --tui
argvus snippets --gui
```

লঞ্চার ডেস্কটপের অ্যানিমেশন কমানোর সেটিং অনুসরণ করে। শুধু লঞ্চারের জন্যও অ্যানিমেশন কমানো যায়।

`argvus accessibility contrast on|off`

উচ্চ কনট্রাস্টের সেটিং বদলালে খোলা অ্যাপগুলি হালনাগাদ হয়। এটি বন্ধ করলে নির্ধারিত চেহারা ফিরে আসে।

Fullscreen Grid পর্দাজুড়ে ARGVUS Appearance-এ নির্বাচিত ওয়ালপেপার দেখায়। ওয়ালপেপারে কনফিগার করা লঞ্চার টিন্ট ও স্বচ্ছতা প্রয়োগ হয়; গ্লোবাল ব্লার চালু থাকলে সেটিও প্রয়োগ হয়। গ্রিডটি নেটিভ layer-shell সারফেসেই থাকে.
