# apt-repo

[![CI](https://github.com/MalteKiefer/apt-repo/actions/workflows/ci.yml/badge.svg)](https://github.com/MalteKiefer/apt-repo/actions/workflows/ci.yml)
[![Release](https://github.com/MalteKiefer/apt-repo/actions/workflows/release.yml/badge.svg)](https://github.com/MalteKiefer/apt-repo/actions/workflows/release.yml)
[![Update check](https://github.com/MalteKiefer/apt-repo/actions/workflows/update-check.yml/badge.svg)](https://github.com/MalteKiefer/apt-repo/actions/workflows/update-check.yml)
[![OpenSSF Scorecard](https://api.securityscorecards.dev/projects/github.com/MalteKiefer/apt-repo/badge)](https://securityscorecards.dev/viewer/?uri=github.com/MalteKiefer/apt-repo)

Signed APT repository at `https://repo.kiefer-networks.de/apt`, suite `stable`,
for Debian (amd64, arm64). Ubuntu is not supported.

One suite serves all releases. CI installs the packages (amd64) on Debian
oldstable, stable, testing and unstable; the last two only warn.

## Set up a machine

```sh
curl -fsSLO https://repo.kiefer-networks.de/kiefer-repo.deb
sudo apt install ./kiefer-repo.deb
sudo apt update
```

### Verify the signing key

The first download is trusted through HTTPS only. Compare the fingerprint of the
installed key:

```sh
gpg --show-keys --with-fingerprint /usr/share/keyrings/kiefer-archive-keyring.gpg
```

It must be:

```
FD44 7A5E B5B1 CA66 2A0C  8CA5 5510 D406 EA92 07F8
```

Kiefer Networks APT Repository `<apt@kiefer-networks.de>`, ed25519, expires
2029-12-30. The public key is also at
<https://repo.kiefer-networks.de/kiefer.gpg>.

Automatic updates need `unattended-upgrades` to be enabled:

```sh
sudo dpkg-reconfigure -plow unattended-upgrades
```

## Packages

<!-- packages:start -->
<details>
<summary>Show all 209 packages</summary>

| Package | Version | Description |
|---|---|---|
| [`affine`](https://affine.pro) | 0.27.5 | Workspace for documents and whiteboards |
| [`agent-canvas`](https://github.com/OpenHands/OpenHands) | 1.60.1 | "OpenHands AI-Driven Development" |
| [`agent-orchestrator`](https://github.com/OrchestratorInc/agent-orchestrator) | 0.16.3 | "Plan, run and supervise fleets of agents from task to merged PR. Desktop" |
| [`algermusicplayer`](https://github.com/algerkong/AlgerMusicPlayer) | 5.1.0 | "AlgerMusicPlayer" |
| [`antigravity-tools`](https://github.com/lbjlaq/Antigravity-Manager) | 5.0.8 | "Professional Antigravity Account Manager Switcher. One-click seamless account" |
| [`anubis`](https://github.com/TecharoHQ/anubis) | 1.29.1 | "Weighs the soul of incoming HTTP requests to stop AI crawlers" |
| [`appflowy`](https://appflowy.com) | 0.16.0 | Workspace for notes and projects |
| [`auto-claude-ui`](https://github.com/AndyMik90/Aperant) | 2.7.6 | "Autonomous multi-session AI coding" |
| [`aw-tauri`](https://activitywatch.net) | 0.14.6 | ActivityWatch time tracker |
| [`balena-etcher`](https://etcher.balena.io) | 2.1.12 | Write OS images to SD cards and USB drives |
| [`bat`](https://github.com/sharkdp/bat) | 0.27.0 | cat with syntax highlighting |
| [`beszel-agent`](https://beszel.dev) | 0.22.0 | Monitoring agent |
| [`bitwarden`](https://bitwarden.com) | 2026.11.2 | Password manager (open source build) |
| [`blinko`](https://github.com/blinkospace/blinko) | 1.8.9 | "An open-source, self-hosted personal AI note tool prioritizing privacy, built" |
| [`bottom`](https://github.com/ClementTsang/bottom) | 0.16.1 | "Yet another cross-platform graphical process/system monitor" |
| [`calibre-web`](https://github.com/janeczku/calibre-web) | 0.6.28 | "books Web app for browsing, reading and downloading eBooks stored in a Calibre" |
| [`cc-switch`](https://github.com/farion1231/cc-switch) | 4.0.67 | "A cross-platform desktop All-in-One assistant for Claude Code, Codex" |
| [`cherrystudio`](https://github.com/CherryHQ/cherry-studio) | 2.2.12 | "Open-source AI workspace for multi-model chat and workflow automation. Build AI" |
| [`chezmoi`](https://github.com/twpayne/chezmoi) | 2.75.1 | "Manage your dotfiles across multiple diverse machines, securely" |
| [`chisel`](https://github.com/jpillora/chisel) | 1.13.1 | "A fast TCP/UDP tunnel over HTTP" |
| [`cindy`](https://github.com/makecindy/cindy) | 0.1.218 | "Consider it done. The open-source AI agent that works out of the box AI Agent" |
| [`cinny`](https://cinny.in) | 5.0.3 | Matrix chat client |
| [`clash-verge`](https://github.com/clash-verge-rev/clash-verge-rev) | 2.6.0 | "A modern GUI client based on Tauri, designed to run in Windows, macOS and Linux" |
| [`clashmi`](https://github.com/KaringX/clashmi) | 1.0.35+3002 | "Clash Mihomo client" |
| [`claude-cage`](https://github.com/Lee-xeo/Claude-Cage) | 0.2.9 | "Cage Claude" |
| [`claude-code-desktop`](https://github.com/NanmiCoder/cc-haha) | 0.9.6 | "Claude Code / AI Agent Agent Git Worktree DiffComputer Use H5 Local-first" |
| [`code-server`](https://github.com/coder/code-server) | 4.151.0 | VS Code in the browser |
| [`codex-plus-plus`](https://github.com/BigPizzaV3/CodexPlusPlus) | 2.9.33 | "An enhanced tool for CodexApp, striving to make Codex better to use and more" |
| [`coffer`](https://github.com/MalteKiefer/coffer) | 1.0.0 | "Scheduled, encrypted backups with restic" |
| [`croc`](https://github.com/schollz/croc) | 11.7.5 | "Easily and securely send things from one computer to another crocodile package" |
| [`crossdesk`](https://github.com/kunkundi/crossdesk) | 1.7.14-1-20261228 | "Lightweight remote desktop" |
| [`d2`](https://github.com/d2lang/d2) | 0.12.2 | "D2 is a modern diagram scripting language that turns text to diagrams" |
| [`dbgate`](https://dbgate.org) | 7.4.0 | Database manager |
| [`dbx`](https://github.com/t8y2/dbx) | 0.6.86 | "lightweight cross-platform database client for 100+ databases, including MySQL" |
| [`deskflow`](https://github.com/deskflow/deskflow) | 1.27.0.0 | "Share one keyboard and mouse between computers" |
| [`deskreen-ce`](https://github.com/pavlobu/deskreen) | 3.2.16 | "Deskreen turns any device with a web browser into a secondary screen for your" |
| [`dev-sidecar`](https://github.com/docmirror/dev-sidecar) | 2.3.5 | "githubgithubgit clonegit releasestackoverflow" |
| [`dive`](https://github.com/wagoodman/dive) | 0.13.1 | Explore the layers of a container image |
| [`dragonfly`](https://github.com/dragonflydb/dragonfly) | 2.2.3 | "A modern replacement for Redis and Memcached" |
| [`draw.io`](https://www.drawio.com) | 33.0.9 | Diagram editor (diagrams.net desktop) |
| [`du-dust`](https://github.com/bootandy/dust) | 1.2.8 | "A more intuitive version of du in rust" |
| [`duf`](https://github.com/muesli/duf) | 0.9.1 | "Disk Usage/Free Utility - a better 'df' alternative" |
| [`dyad`](https://github.com/dyad-sh/dyad) | 1.27.0 | "Local, open-source AI app builder for power users v0 / Lovable / Replit / Bolt" |
| [`easytier-gui`](https://github.com/EasyTier/EasyTier) | 2.7.2 | "A simple, decentralized mesh VPN with WireGuard support" |
| [`ecapture`](https://github.com/gojue/ecapture) | 2.12.2 | "Capture SSL/TLS plaintext with eBPF-no MITM proxy or custom CA installation" |
| [`ente`](https://ente.io) | 2.0.1 | Ente Photos desktop app |
| [`escrcpy`](https://github.com/viarotel-org/escrcpy) | 3.3.1 | "Display and control your Android device graphically with scrcpy" |
| [`espanso`](https://espanso.org) | 2.4.1 | Text expander (X11 build) |
| [`fail2ban`](https://github.com/fail2ban/fail2ban) | 1.1.1 | "Daemon to ban hosts that cause multiple authentication errors" |
| [`fastfetch`](https://github.com/fastfetch-cli/fastfetch) | 2.74.0 | "A maintained, feature-rich and performance oriented, neofetch like system" |
| [`fd`](https://github.com/sharkdp/fd) | 10.5.2 | Find files |
| [`feishin`](https://github.com/jeffvli/feishin) | 1.17.0 | Music player for self hosted servers |
| [`filen`](https://filen.io) | 3.0.55 | Filen encrypted cloud storage desktop client |
| [`fincept-terminal-community`](https://github.com/Fincept-Corporation/FinceptTerminal) | 4.5.4 | "FinceptTerminal is a modern finance application offering advanced market" |
| [`flclash`](https://github.com/concord-net/FlClash) | 0.9.7 | "A multi-platform proxy client based on ClashMeta,simple and easy to use" |
| [`folia-major`](https://github.com/chthollyphile/folia-major) | 0.8.6 | "/navidrome/ A multi-platform music player for local files, Navidrome, and" |
| [`foundationdb-clients`](https://github.com/apple/foundationdb) | 7.4.8 | "FoundationDB - the open source, distributed, transactional key-value store" |
| [`freellmapi-desktop`](https://github.com/tashfeenahmed/freellmapi) | 0.16.94 | "10.1 billion tokens per month. 87 free LLM providers. 1,313 free model" |
| [`fzf`](https://github.com/junegunn/fzf) | 0.77.0 | Command line fuzzy finder |
| [`genoffice`](https://github.com/genspark-ai/genoffice) | 0.15.1296 | "Free, open-source AI Office suite Docs, Sheets, Slides, PDF, Markdown and HTML" |
| [`git-cliff`](https://github.com/orhun/git-cliff) | 2.14.2 | "A highly customizable Changelog Generator that follows Conventional Commit" |
| [`git-delta`](https://github.com/dandavison/delta) | 0.26.3 | "An interface for git, diff, blame, grep/ripgrep, and local code review" |
| [`golangci-lint`](https://github.com/golangci/golangci-lint) | 2.16.0 | "Fast linters runner for Go" |
| [`goose`](https://github.com/aaif-goose/goose) | 1.64.0 | "an open source, extensible AI agent that goes beyond code suggestions" |
| [`gopeed`](https://gopeed.com) | 2.1.0 | Download manager |
| [`goreleaser`](https://github.com/goreleaser/goreleaser) | 2.20.7 | "Release engineering, simplified" |
| [`grpcurl`](https://github.com/fullstorydev/grpcurl) | 1.9.4 | curl for gRPC servers |
| [`grype`](https://github.com/anchore/grype) | 0.124.0 | "A vulnerability scanner for container images and filesystems" |
| [`handy`](https://github.com/cjpais/Handy) | 0.10.3 | "A free, open source, and extensible speech-to-text application that works" |
| [`headlamp`](https://headlamp.dev) | 0.47.0 | Kubernetes web UI as desktop app |
| [`headscale`](https://headscale.net) | 0.29.9 | Self hosted Tailscale control server |
| [`helix`](https://github.com/helix-editor/helix) | 25.7.1 | "Post-modern modal text editor" |
| [`hermes-desktop`](https://github.com/fathah/hermes-desktop) | 0.8.0 | "Desktop Companion for Hermes Agent" |
| [`hermes-studio`](https://github.com/EKKOLearnAI/ekko-studio) | 0.8.52 | "Ekko Studio is a local-first AI workspace for multi-agent chat, coding, and" |
| [`heroic`](https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher) | 2.22.4 | "A games launcher for GOG, Amazon and Epic Games for Linux, Windows and macOS" |
| [`hex`](https://github.com/anomalyco/hex) | 3.9.1 | "Local voice dictation for mac, windows and linux" |
| [`hiddify`](https://github.com/hiddify/hiddify-app) | 6.5.0 | "Multi-platform auto-proxy client, supporting Sing-box, X-ray, TUIC, Hysteria" |
| [`hugo`](https://gohugo.io) | 0.174.0 | Static site generator (extended) |
| [`hurl`](https://github.com/Orange-OpenSource/hurl) | 8.1.0 | "Hurl, run and test HTTP requests with plain text" |
| [`hyperfine`](https://github.com/sharkdp/hyperfine) | 2.0.0 | "A command-line benchmarking tool" |
| [`jan`](https://jan.ai) | 0.8.8 | Run language models locally |
| [`jdownloader`](https://jdownloader.org) | 1.0.0 | Launcher for JDownloader 2, downloads the program from its vendor on first start |
| [`joplin`](https://joplinapp.org) | 3.7.28 | Note taking |
| [`k9s`](https://k9scli.io) | 0.60.0 | Terminal UI for Kubernetes |
| [`karing`](https://github.com/KaringX/karing) | 1.2.29+3212 | "Proxy utility with routing rules for clash and sing-box" |
| [`kazumi`](https://github.com/Predidit/Kazumi) | 2.5.2 | "Kazumi" |
| [`kiefer-repo`](https://github.com/MalteKiefer/apt-repo) | 1.3.0 | APT source and signing key for repo.kiefer-networks.de |
| [`kiri`](https://github.com/libracoder/kiri) | 0.4.0 | "A drop-in Rust container runtime and free Docker alternative, with full Docker" |
| [`komi-store`](https://github.com/komi-store/komi-store) | 1.9.4 | "A free, open-source app store for developers' releases on GitHub, Codeberg" |
| [`koodo-reader`](https://github.com/koodo-reader/koodo-reader) | 2.5.2 | "A modern ebook manager and reader with sync and backup capacities for Windows" |
| [`koreader`](https://github.com/koreader/koreader) | 2026.07.1 | "An ebook reader application supporting PDF, DjVu, EPUB, FB2 and many more" |
| [`kubescape`](https://github.com/kubescape/kubescape) | 4.0.23 | "Kubescape is an open-source Kubernetes security platform for your IDE, CI/CD" |
| [`lan-mouse`](https://github.com/feschber/lan-mouse) | 0.12.0 | Share mouse and keyboard over the network |
| [`lantern`](https://github.com/getlantern/lantern) | 11.0.1 | "Open-source VPN for speed, privacy, and censorship circumvention. Free to" |
| [`lapce`](https://lapce.dev) | 0.4.6 | Code editor |
| [`learnharness`](https://github.com/amosblomqvist/learnharness) | 0.9.3 | "Agent harness for learning difficult things" |
| [`legcord`](https://legcord.app) | 1.3.1 | Discord client |
| [`listen1`](https://github.com/listen1/listen1_desktop) | 2.33.0 | "one for all free music in china (Windows, Mac, Linux desktop)" |
| [`litestream`](https://github.com/benbjohnson/litestream) | 0.5.22 | "Streaming replication for SQLite" |
| [`llm-wiki`](https://github.com/nashsu/llm_wiki) | 0.6.13 | "LLM Wiki is a cross-platform desktop application that turns your documents into" |
| [`localsend`](https://localsend.org) | 1.19.1 | Share files to nearby devices |
| [`lsd`](https://github.com/lsd-rs/lsd) | 1.2.0 | "The next gen ls command" |
| [`lx-music-desktop`](https://github.com/lyswhut/lx-music-desktop) | 2.12.8 | "Electron" |
| [`mailspring`](https://getmailspring.com) | 2.0.3 | Mail client |
| [`marktext`](https://github.com/marktext/marktext) | 0.24.0 | "A simple and elegant markdown editor, available for Linux, macOS and Windows" |
| [`mediamtx`](https://github.com/bluenviron/mediamtx) | 1.23.0 | "Ready-to-use Media-over-QUIC / SRT / WebRTC / RTSP / RTMP / LL-HLS / MPEG-TS /" |
| [`meetily`](https://github.com/Zackriya-Solutions/meetily) | 0.5.1 | "Privacy-first AI meeting note taker for Windows, macOS and Linux. Free, open" |
| [`meilisearch`](https://github.com/meilisearch/meilisearch) | 1.60.2 | "A lightning-fast search engine API bringing AI-powered hybrid search to your" |
| [`mihomo-party`](https://github.com/mihomo-party-org/clash-party) | 2.0.6 | "electron Another Mihomo GUI" |
| [`mihomo`](https://github.com/MetaCubeX/mihomo) | 1.19.36 | "A simple Python Pydantic model for Honkai Star Rail parsed data from the Mihomo" |
| [`minikube`](https://minikube.sigs.k8s.io) | 1.39.0 | Local Kubernetes |
| [`misterdownloadmanager`](https://github.com/anefzaoui/misterdownloadmanager) | 0.6.1 | "misterdownloadmanager The ultimate open-source, clean-room download manager" |
| [`mockoon`](https://mockoon.com) | 9.12.0 | API mocking |
| [`motrix`](https://github.com/agalwood/Motrix) | 2.7.3 | "A full-featured download manager" |
| [`multica`](https://github.com/multica-ai/multica) | 0.19.2 | "The team workspace for coding agents. Connect Antigravity, Claude Code, Codex" |
| [`nats-server`](https://github.com/nats-io/nats-server) | 2.15.4 | "High-Performance server for NATS.io, the cloud and edge native messaging system" |
| [`navidrome`](https://github.com/navidrome/navidrome) | 0.66.0 | "Your Personal Streaming Service" |
| [`nebula-graph`](https://github.com/vesoft-inc/nebula) | 3.8.0 | "A distributed, fast open-source graph database featuring horizontal scalability" |
| [`nectarlink`](https://github.com/thtbee/nectarlink) | 0.1.8 | "Your Android phone and your PC, working as one. Windows, Mac and Linux" |
| [`neo-htop`](https://github.com/Abdenasser/neohtop) | 1.3.0 | Graphical system monitor |
| [`netron`](https://github.com/lutzroeder/netron) | 9.4.3 | "Visualizer for neural network, deep learning and machine learning models" |
| [`note-gen`](https://github.com/codexu/note-gen) | 0.43.0 | "Capture first. Organize later. A local-first Markdown app that turns scattered" |
| [`omniget`](https://github.com/tonhowtf/omniget) | 1.0.6 | "Free, open-source video downloader, download manager and yt-dlp GUI for" |
| [`onefetch`](https://github.com/o2sh/onefetch) | 3.6.0 | "Command-line Git information tool" |
| [`onyx`](https://github.com/onyx-dot-app/onyx) | 6.0.4 | "Open Source AI Platform - AI Chat with advanced features that works with every" |
| [`opcode`](https://github.com/winfunc/opcode) | 0.2.0 | "A powerful GUI app and Toolkit for Claude Code - Create custom agents, manage" |
| [`open-codex`](https://github.com/lidge-jun/opencodex) | 2.100.42 | "Universal provider proxy for OpenAI Codex Claude Code - use any LLM (Claude" |
| [`open-generative-ai`](https://github.com/Anil-matcha/Open-Generative-AI) | 2.1.0 | "Uncensored AI Image Video Generator - Free AI image video generation studio" |
| [`open-human`](https://github.com/tinyhumansai/openhuman) | 0.64.15 | "The fastest, cheapest, most efficient open-source agent harness. Run more than" |
| [`open-idea`](https://github.com/l0ng-ai/openidea) | 0.1.64 | "Open-source IDE with a workspace for running coding agents in parallel. Code" |
| [`open-pencil`](https://github.com/open-pencil/open-pencil) | 0.19.0 | "AI-native design editor. Open-source Figma alternative" |
| [`open-webui`](https://openwebui.com) | 0.1.4 | Open WebUI desktop app |
| [`open3d-viewer`](https://github.com/isl-org/Open3D) | 0.20.0 | "Open3D A Modern Library for 3D Data Processing" |
| [`openchamber`](https://github.com/openchamber/openchamber) | 2.12.1 | "Open-source workspace for AI coding agents. Work with one agent or coordinate" |
| [`opencode`](https://github.com/anomalyco/opencode) | 2.7.0 | "The open source coding agent" |
| [`opendeck`](https://github.com/nekename/OpenDeck) | 2.14.4 | Software for stream controller devices |
| [`openmausbot`](https://github.com/milind-soni/OpenMausBot) | 0.1.228 | "Open-source Grok Bot alternative with a virtual machine that bots can use" |
| [`opensnitch`](https://github.com/evilsocket/opensnitch) | 1.8.0 | "OpenSnitch is a GNU/Linux interactive application firewall inspired by Little" |
| [`pake-plus`](https://github.com/Sjj1024/PakePlus) | 2.2.8 | "Turn any webpage/HTML/Vue/React and so on into desktop and mobile app under 5M" |
| [`pandoc`](https://pandoc.org) | 3.15 | Document converter |
| [`paseo`](https://github.com/getpaseo/paseo) | 0.23.3 | "Orchestrate multiple coding agents from desktop and mobile" |
| [`phonebox`](https://github.com/ersinkoc/phonebox) | 0.13.11 | "Turn an old Android phone into a desk panel and touch control deck for Windows" |
| [`picgo`](https://github.com/Molunerfinn/PicGo) | 3.1.0 | "rocket The Ultimate Image Uploader for Efficient Creators. Supports Obsidian" |
| [`picoclaw`](https://github.com/sipeed/picoclaw) | 0.3.1 | "Tiny, Fast, and Deployable anywhere - automate the mundane, unleash your" |
| [`proton-pass`](https://proton.me/pass) | 1.46.0 | Proton Pass password manager |
| [`protonmail-bridge`](https://proton.me/mail/bridge) | 3.27.2 | Proton Mail Bridge for desktop mail clients |
| [`proxypin`](https://github.com/wanghongenpin/proxypin) | 1.4.2 | "Open source free capture HTTP(S) traffic software ProxyPin, supporting full" |
| [`pulsar`](https://pulsar-edit.dev) | 1.133.1 | Code editor |
| [`qdrant`](https://github.com/qdrant/qdrant) | 1.21.0 | "Qdrant - High-performance, massive-scale Vector Database and Vector Search" |
| [`quarto`](https://quarto.org) | 1.11.10 | Scientific publishing system |
| [`radare2`](https://github.com/radareorg/radare2) | 6.2.6 | "UNIX-like reverse engineering framework and command-line toolset" |
| [`rapid-raw`](https://github.com/CyberTimon/RapidRAW) | 1.7.5 | "A beautiful, non-destructive, and GPU-accelerated RAW image editor built with" |
| [`rayburst`](https://github.com/AnInsomniacy/rayburst) | 4.1.4 | "Redefining the open-source download manager" |
| [`rclone`](https://github.com/rclone/rclone) | 1.76.1 | "rsync for cloud storage - Google Drive, S3, Dropbox, Backblaze B2, One Drive" |
| [`readest`](https://readest.com) | 0.12.36 | E-book reader |
| [`res-downloader`](https://github.com/putyy/res-downloader) | 4.0.0 | "res-downloader" |
| [`ripgrep`](https://github.com/BurntSushi/ripgrep) | 16.0.0 | Search file contents |
| [`rocketchat`](https://rocket.chat) | 4.20.0 | Rocket.Chat desktop client |
| [`rowboat-linux`](https://github.com/rowboatlabs/rowboat) | 1.1.4 | "Your agent team, in one group chat" |
| [`rqlite`](https://github.com/rqlite/rqlite) | 10.11.2 | "The lightweight, fault-tolerant database built on SQLite. Designed to keep your" |
| [`rscode`](https://github.com/rokartur/rscode) | 1.151.0.6 | "Visual Studio Code, rebuilt in Rust" |
| [`rtk`](https://github.com/rtk-ai/rtk) | 1.4.0 | "CLI proxy that reduces LLM token consumption by 60-90 on common dev commands" |
| [`rust-anything`](https://github.com/erkamyaman/rust-anything) | 6.5.0 | "Rewrite your app in Rust, piece by piece, checked against the original at every" |
| [`rustdesk`](https://rustdesk.com) | 1.5.5 | Remote desktop client and server, installs a background service |
| [`rustscan`](https://github.com/bee-san/RustScan) | 4.0.1 | "The Modern Port Scanner" |
| [`rustyfiles`](https://github.com/gelenmedya/rustyfiles) | 1.3.5 | "A fast file manager for Windows and macOS that never freezes tabs, dual panes" |
| [`sculta`](https://github.com/wrong-nebula/sculta) | 0.6.0 | "A 1.2 MB pure-Rust 3D modeling engine for AI agents, an independent alternative" |
| [`sealos`](https://github.com/labring/sealos) | 5.2.0 | "Deploy real projects from GitHub or your AI coding agent, then keep them" |
| [`semaphore`](https://github.com/semaphoreui/semaphore) | 2.20.26 | "Modern UI and powerful API for Ansible, Terraform/OpenTofu/Terragrunt" |
| [`simplenote`](https://simplenote.com) | 2.27.3 | Note taking |
| [`simplex`](https://simplex.chat) | 7.1.10 | SimpleX Chat desktop client |
| [`siyuan`](https://b3log.org/siyuan) | 3.9.1 | Note taking |
| [`sniffnet`](https://sniffnet.net) | 1.6.0 | Network traffic monitor |
| [`sops`](https://github.com/getsops/sops) | 3.13.3 | "Simple and flexible tool for managing secrets" |
| [`sparrowwallet`](https://sparrowwallet.com) | 2.5.7 | Bitcoin wallet |
| [`spotube`](https://github.com/team-spotube/spotube) | 6.3.0 | "Open source music streaming app Available for both desktop mobile" |
| [`sst`](https://github.com/anomalyco/sst) | 4.17.2 | "Build full-stack apps on your own infrastructure" |
| [`stirling-pdf`](https://github.com/Stirling-Tools/Stirling-PDF) | 3.6.3 | "1 PDF Application on GitHub that lets you edit PDFs on any device anywhere" |
| [`superproductivity`](https://github.com/super-productivity/super-productivity) | 21.0.0 | "A to-do list, time tracker and daily planner for focused personal work" |
| [`switch-hosts`](https://switchhosts.app) | 5.0.4 | Switch between hosts files |
| [`t3code`](https://github.com/pingdotgg/t3code) | 0.1.18 | "The best way to control Claude Code, Codex and more from any computer or phone" |
| [`tabularis`](https://github.com/TabularisDB/tabularis) | 0.39.0 | Database client |
| [`tailcat`](https://github.com/tailscale/tailcat) | 0.8.0 | "like netcat, but over Tailscale's data plane, without Tailscale's control plane" |
| [`tengine`](https://github.com/alibaba/tengine) | 3.2.1 | "A high-performance web server and reverse proxy, 100 compatible with nginx" |
| [`tg-ws-proxy`](https://github.com/Flowseal/tg-ws-proxy) | 1.12.0 | "Local MTProto proxy server for partial bypassing of Telegram loading" |
| [`thoughts`](https://github.com/wanglin2/mind-map) | 0.21.1 | "SimpleMindMapA powerful mind map" |
| [`tidal-hifi`](https://github.com/Mastermindzh/tidal-hifi) | 9.1.0 | Tidal web player as desktop app |
| [`tinyrdm`](https://github.com/tiny-craft/tiny-rdm) | 1.2.7 | "Tiny RDM (Tiny Redis Desktop Manager) - A modern, colorful, super lightweight" |
| [`tolaria`](https://github.com/refactoringhq/tolaria) | 2026.12.24 | "Desktop app to manage markdown knowledge bases" |
| [`toonflow`](https://github.com/HBAI-Ltd/Toonflow-app) | 2.2.0 | "Toonflow AI AI Agent MCP Open-source AI short drama and motion comic creation" |
| [`toxiproxy`](https://github.com/Shopify/toxiproxy) | 2.13.0 | "alarmclock fire A TCP proxy to simulate network and system conditions for chaos" |
| [`trilium`](https://triliumnotes.org) | 0.109.1 | Hierarchical note taking |
| [`unigetui`](https://github.com/Devolutions/UniGetUI) | 2027.1.0 | "UniGetUI The Graphical Interface for your package managers. Could be terribly" |
| [`unsloth`](https://github.com/unslothai/unsloth) | 0.1.945-beta | "Run and train LLMs and diffusion models locally. Supports GGUF, MLX, Qwen4" |
| [`upscayl`](https://upscayl.org) | 2.15.0 | Image upscaler |
| [`v2rayn`](https://github.com/2dust/v2rayN) | 7.25.6 | "A GUI client for Windows, Linux and macOS, support Xray and sing-box and others" |
| [`veracrypt`](https://github.com/veracrypt/VeraCrypt) | 1.26.31 | "Disk encryption with strong security based on TrueCrypt" |
| [`vidbee`](https://github.com/nexmoe/VidBee) | 2.6.1 | "Download video and audio from 1000+ sites, transcribe locally with speaker" |
| [`voicestudio-electron`](https://github.com/debpalash/VoiceStudio) | 0.6.3 | "VoiceStudio is the open-source, fully-local ElevenLabs alternative - voice" |
| [`watchexec-cli`](https://watchexec.github.io) | 2.10.0 | Run commands when files change |
| [`waveterm`](https://github.com/wavetermdev/waveterm) | 0.14.5 | "An open-source, AI-integrated, cross-platform terminal for seamless workflows" |
| [`winboat`](https://github.com/winboat-org/winboat) | 0.9.2 | "Run Windows apps on Linux with seamless integration" |
| [`windscribe`](https://windscribe.com) | 2.26.9 | Windscribe VPN client, installs a root service |
| [`wox`](https://github.com/Wox-launcher/Wox) | 2.5.4 | "A cross-platform launcher that simply works" |
| [`yaak`](https://github.com/mountain-loop/yaak) | 2026.9.1 | "The most intuitive desktop API client. Organize and execute REST, GraphQL" |
| [`youtube-music`](https://github.com/pear-devs/pear-desktop) | 3.12.1 | "Pear is extension for music player" |
| [`zen-browser`](https://zen-browser.app) | 1.28b | Firefox based web browser, repackaged from the upstream release |
| [`zero-claw`](https://github.com/zeroclaw-labs/zeroclaw) | 0.9.1 | "Fast, small, and fully autonomous AI personal assistant infrastructure, any OS" |
| [`zoxide`](https://github.com/ajeetdsouza/zoxide) | 0.11.0 | Smarter cd command |

</details>
<!-- packages:end -->

Not installable on every release: `aw-tauri`, `switch-hosts` and `tidal-hifi`
need Debian 13 or later.

### Software Debian also ships

`bat`, `deskflow`, `fzf`, `hugo`, `pandoc`, `ripgrep` and `zoxide` are newer here, but
`apt` keeps Debian's version unless you ask, as with backports:

```sh
apt policy fzf
sudo apt install fzf=<version from this repository>
```

Upstream's packages hold less than Debian's: `fzf` has no key bindings or
`fzf-tmux`, `bat` installs `bat` instead of `batcat`, `hugo` installs to
`/usr/local/bin` without completions.

## How updates work

1. `update-check.yml` runs every 6 hours and opens a pull request per new
   upstream version.
2. The same run waits for CI and CodeQL, merges and starts `release.yml`. A
   failure opens an issue.

   The pull request is opened with the secret `PR_TOKEN`, a fine-grained
   personal access token for this repository with "Pull requests: write" only.
   With `GITHUB_TOKEN` GitHub would hold the checks until somebody approves
   them. Renew the token before it expires.
3. The server picks up the release within the hour.
4. Machines install it through `unattended-upgrades`.

## Add a package

1. Create `packages/<name>/nfpm.yaml` ([nfpm reference](https://nfpm.goreleaser.com/docs/configuration/)).
2. If content has to be downloaded, add an executable `build.sh` next to it and
   check a pinned SHA256. If upstream already ships a good `.deb`, leave out
   `contents` in `nfpm.yaml` and call `scripts/upstream-deb.sh <url>`, which
   takes it over. `name` must be the package name inside the `.deb`. Missing
   dependencies go into the file `extra-depends`.
3. For automatic updates add an executable `latest` that prints the newest
   upstream version, then one `sha256sum` line per download. `build.sh` reads
   the version from `nfpm.yaml` and the checksums from the file `sha256`.
   For several architectures list them in `arches`; `test.sh` runs after the
   install in CI.
4. Raise `version` for every change. The server ignores equal or older versions.
5. Run `scripts/readme.sh` and open a pull request. Merging it publishes.

Only what changed is built: CI builds the packages a pull request touches (all if
the build scripts change), `release.yml` those without a release for their
version. Each package version gets its own release `<name>-<version>`.

## Server

Debian with `reprepro`, `gh` (from cli.github.com, needs `gh attestation`), `jq`
and Caddy. Repository user `aptrepo`, web root `/srv/apt/public`, reprepro base
`/var/lib/aptrepo/reprepro`. CI has no access to the server.

```sh
sudo install -m 755 server/publish /usr/local/bin/aptrepo-publish
sudo install -m 644 server/aptrepo-publish.service server/aptrepo-publish.timer /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now aptrepo-publish.timer
```

If `/srv/apt` is its own volume, create `/srv/apt/tmp` (owner `aptrepo`) and
install `server/aptrepo-publish.service.volume.conf` as a drop-in.

Caddy site: `server/Caddyfile.repo`. Install `server/traffic-limit` as
`/usr/local/bin/repo-traffic-limit` with its service and timer: an address that
pulls more than 20 GB in 24 hours gets HTTP 429 until it drops below.

Publish now: `sudo systemctl start aptrepo-publish`. Log: `journalctl -u aptrepo-publish`.

The signing key expires at the end of 2029. Extend or replace it before that and
release a new `kiefer-repo` version.
