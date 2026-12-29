# PKGBUILDS

Automated AUR packages, kept up to date by GitHub Actions.

Every 6 hours the [update workflow](.github/workflows/update.yml) checks each
package's upstream for a new release. When one is found it:

1. updates the `PKGBUILD` (pkgver/pkgrel/sha256sums),
2. test-builds it with `makepkg` and regenerates `.SRCINFO`,
3. commits the changes back to this repository, and
4. pushes the package files to the AUR.

If a package fails to update in two runs in a row, the
[notify workflow](.github/workflows/notify.yml) opens an issue for it. The issue
closes once that package updates again.

## Ground rule

**This repository never hosts a binary.** Every `PKGBUILD` sources what
*upstream* published — a release tarball, `.deb`, wheel or AppImage — and
either repackages it (`-bin`) or builds it (no suffix), exactly like any
hand-written AUR package would. CI only bumps `pkgver` and the checksums.

This is not a style preference. The
[AUR submission guidelines](https://wiki.archlinux.org/title/AUR_submission_guidelines#Rules_of_submission)
say:

> Packages that use **prebuilt** deliverables, when the sources are available,
> must use the `-bin` suffix. […] The AUR should not contain the binary
> tarball created by makepkg

A `-bin` package repackages what upstream ships. Building the software
yourself, publishing the result as a release asset and having the AUR
`PKGBUILD` download *that* makes this repository an unofficial binary
repository — users can no longer verify that the package matches what
upstream released. Packages set up that way were removed from the AUR in
July 2026; do not reintroduce the pattern.

If upstream ships no Linux binary, there are exactly two options: build from
source in the `PKGBUILD` (and drop the `-bin` suffix), or don't package it.

## Packages

Sorted by AUR votes. The [votes workflow](.github/workflows/votes.yml)
refreshes them once a day. A new row can go anywhere with an empty Votes cell,
the workflow moves it to its place.

| Package | Votes | Upstream | Upstream deliverable | AUR |
|---|--:|---|---|---|
| `fluxer-bin` | 24 | [fluxer.app](https://fluxer.app) — Fluxer desktop client (Electron) | tarball | [fluxer-bin](https://aur.archlinux.org/packages/fluxer-bin) |
| `fluxer-canary-bin` | 9 | [fluxer.app](https://fluxer.app): canary builds of the Fluxer desktop client, next to the stable `fluxer-bin` | tarball | [fluxer-canary-bin](https://aur.archlinux.org/packages/fluxer-canary-bin) |
| `euro-office-bin` | 8 | [Euro-Office/DesktopEditors](https://github.com/Euro-Office/DesktopEditors): office suite for documents, spreadsheets, presentations and PDFs, the European fork of the ONLYOFFICE Desktop Editors. Upstream builds only in Docker, so there is no source package | `.deb` | [euro-office-bin](https://aur.archlinux.org/packages/euro-office-bin) |
| `auto-mcs-bin` | 4 | [macarooni-man/auto-mcs](https://github.com/macarooni-man/auto-mcs): Minecraft server manager that installs, updates and backs up your servers (Python, Kivy) | zip (single binary) | [auto-mcs-bin](https://aur.archlinux.org/packages/auto-mcs-bin) |
| `concat-bin` | 4 | [jub0t/Concat](https://github.com/jub0t/Concat) — prebuilt release of `concat` | `.deb` | [concat-bin](https://aur.archlinux.org/packages/concat-bin) |
| `recomplauncher-bin` | 4 | [elripalda/RecompLauncher](https://github.com/elripalda/RecompLauncher): launcher that finds, installs, updates and starts recompiled and decompiled PC games (Rust, Tauri). Co-maintained here, the AUR maintainer is gameslayer | `.deb` | [recomplauncher-bin](https://aur.archlinux.org/packages/recomplauncher-bin) |
| `faugus-launcher-bin` | 3 | [Faugus/faugus-launcher](https://github.com/Faugus/faugus-launcher) — launcher for Windows games via UMU-Launcher | `.deb` (`all`) | [faugus-launcher-bin](https://aur.archlinux.org/packages/faugus-launcher-bin) |
| `filee-bin` | 3 | [KnifeLemon/Filee](https://github.com/KnifeLemon/Filee): offline file converter for images, PDF, Office, HWP, video, audio, e-books and archives (C#/.NET, Avalonia) | tarball | [filee-bin](https://aur.archlinux.org/packages/filee-bin) |
| `lichii-bin` | 3 | [zortos293/Lichii](https://github.com/zortos293/Lichii): experimental Nintendo Switch and Switch 2 emulator, a fork of Eglantine and Eden (C++/Qt6). The CLI is installed as `lichii-cli`, because the eden packages own `eden-cli` | AppImage (PGO build if the release has one) | [lichii-bin](https://aur.archlinux.org/packages/lichii-bin) |
| `chromium-widevine-helper` | 2 | [GloriousEggroll/chromium-widevine-helper](https://github.com/GloriousEggroll/chromium-widevine-helper) — extension + native helper installing Google's Widevine CDM into Chromium-based browser profiles | *no build step* | [chromium-widevine-helper](https://aur.archlinux.org/packages/chromium-widevine-helper) |
| `lunar-client-bin` | 2 | [lunarclient.com](https://lunarclient.com) — Minecraft PvP modpack launcher | AppImage | [lunar-client-bin](https://aur.archlinux.org/packages/lunar-client-bin) |
| `zapzap-bin` | 2 | [rafatosta/zapzap](https://github.com/rafatosta/zapzap) — WhatsApp desktop client (PyQt6 + WebEngine) | wheel | [zapzap-bin](https://aur.archlinux.org/packages/zapzap-bin) |
| `anker-launcher-bin` | 1 | [ankergames.net/launcher](https://ankergames.net/launcher): desktop client for AnkerGames | AppImage | [anker-launcher-bin](https://aur.archlinux.org/packages/anker-launcher-bin) |
| `bt-volume-step` | 1 | [LoonixTools/bt-volume-step](https://github.com/LoonixTools/bt-volume-step) — corrects the coarse internal volume grid of Bluetooth audio devices on PipeWire | *built from source* | [bt-volume-step](https://aur.archlinux.org/packages/bt-volume-step) |
| `cachy-auto-update` | 1 | [LoonixTools/cachy-auto-update](https://github.com/LoonixTools/cachy-auto-update) — unattended background updates for CachyOS (pacman, AUR, Flatpak, AppImages) | *built from source* | [cachy-auto-update](https://aur.archlinux.org/packages/cachy-auto-update) |
| `chiaki-ng-bin` | 1 | [chiaki-ng/chiaki-ng](https://github.com/chiaki-ng/chiaki-ng) — PlayStation Remote Play client (Qt6) | AppImage | [chiaki-ng-bin](https://aur.archlinux.org/packages/chiaki-ng-bin) |
| `concat-git` | 1 | [jub0t/Concat](https://github.com/jub0t/Concat) — `main` branch of `concat` | *built from source* | [concat-git](https://aur.archlinux.org/packages/concat-git) |
| `face-unlock` | 1 | [LoonixTools/face-unlock](https://github.com/LoonixTools/face-unlock): Face ID for Linux, for the lock screen, sudo and admin prompts on Plasma, GNOME, Hyprland and Niri, with a photo check (Rust, Rune). Called `plasma-face-unlock` before 2.0.0 | *built from source* | [face-unlock](https://aur.archlinux.org/packages/face-unlock) |
| `kdeglance-bin` | 1 | [AlexGraveler/KDEGlance](https://github.com/AlexGraveler/KDEGlance): prebuilt release of `kdeglance`, built by upstream on CachyOS for x86-64-v3 CPUs. Not every release has one, so it can lag behind `kdeglance` | `.pkg.tar.zst` | [kdeglance-bin](https://aur.archlinux.org/packages/kdeglance-bin) |
| `middleclick-autoscroll` | 1 | [LoonixTools/middleclick-autoscroll](https://github.com/LoonixTools/middleclick-autoscroll) — enables middle-click autoscroll in every application that supports it | *built from source* | [middleclick-autoscroll](https://aur.archlinux.org/packages/middleclick-autoscroll) |
| `modrinth-app-bin` | 1 | [modrinth/code](https://github.com/modrinth/code) — Minecraft mod manager/launcher | `.deb` | [modrinth-app-bin](https://aur.archlinux.org/packages/modrinth-app-bin) |
| `modrinth-enhanced` | 1 | [Felitendo/Modrinth-Enhanced](https://github.com/Felitendo/Modrinth-Enhanced) — Modrinth App without ads or telemetry, with offline and Ely.by accounts (a patch series on top of each Modrinth App release) | *built from source* | [modrinth-enhanced](https://aur.archlinux.org/packages/modrinth-enhanced) |
| `modrinth-enhanced-bin` | 1 | [Felitendo/Modrinth-Enhanced](https://github.com/Felitendo/Modrinth-Enhanced) — prebuilt release of `modrinth-enhanced` | `.deb` | [modrinth-enhanced-bin](https://aur.archlinux.org/packages/modrinth-enhanced-bin) |
| `nextcloud-native-bin` | 1 | [Obiente/native](https://github.com/Obiente/native) — prebuilt release of `nextcloud-native` | `.deb` | [nextcloud-native-bin](https://aur.archlinux.org/packages/nextcloud-native-bin) |
| `sharpemu-bin` | 1 | [sharpemu/sharpemu](https://github.com/sharpemu/sharpemu) — experimental PlayStation 5 emulator | tarball | [sharpemu-bin](https://aur.archlinux.org/packages/sharpemu-bin) |
| `snapx-bin` | 1 | [SnapXL/SnapX](https://github.com/SnapXL/SnapX) — ShareX-fork screenshot/sharing tool | self-contained tarball | [snapx-bin](https://aur.archlinux.org/packages/snapx-bin) |
| `waypointer-bin` | 1 | [Felitendo/waypointer](https://github.com/Felitendo/waypointer): prebuilt release of `waypointer` | tarball (built on Arch) | [waypointer-bin](https://aur.archlinux.org/packages/waypointer-bin) |
| `bottles-opener` | 0 | [LoonixTools/bottles-opener](https://github.com/LoonixTools/bottles-opener) — double-click a file and it opens in its Windows program inside Bottles, with the file types and icons from the bottle's registry | *built from source* | [bottles-opener](https://aur.archlinux.org/packages/bottles-opener) |
| `cachy-auto-update-bin` | 0 | [LoonixTools/cachy-auto-update](https://github.com/LoonixTools/cachy-auto-update): prebuilt release of `cachy-auto-update` | tarball (built on Arch) | [cachy-auto-update-bin](https://aur.archlinux.org/packages/cachy-auto-update-bin) |
| `capri-desktop` | 0 | [lachydotmcg/capri-desktop](https://github.com/lachydotmcg/capri-desktop): unofficial Capri desktop companion that sits on your windows, chats and does things for you (C#/.NET, Avalonia, source-available for non-commercial use) | *built from source* | [capri-desktop](https://aur.archlinux.org/packages/capri-desktop) |
| `capri-desktop-bin` | 0 | [lachydotmcg/capri-desktop](https://github.com/lachydotmcg/capri-desktop): prebuilt release of `capri-desktop` | tarball | [capri-desktop-bin](https://aur.archlinux.org/packages/capri-desktop-bin) |
| `capture-studio-bin` | 0 | [tenzen.studio](https://tenzen.studio): Capture Studio by Tenzen Studio, screen recorder and editor for product demos (proprietary Electron app). Called `tenzen-studio-bin` before | Flatpak bundle | [capture-studio-bin](https://aur.archlinux.org/packages/capture-studio-bin) |
| `concat` | 0 | [jub0t/Concat](https://github.com/jub0t/Concat) — free and open-source CapCut replacement (a Slint window over a Rust video engine) | *built from source* | [concat](https://aur.archlinux.org/packages/concat) |
| `face-unlock-bin` | 0 | [LoonixTools/face-unlock](https://github.com/LoonixTools/face-unlock): prebuilt release of `face-unlock` | tarball (built on Arch) | [face-unlock-bin](https://aur.archlinux.org/packages/face-unlock-bin) |
| `filee-git` | 0 | [KnifeLemon/Filee](https://github.com/KnifeLemon/Filee): `main` branch of Filee, built against Arch's .NET runtime | *built from source* | [filee-git](https://aur.archlinux.org/packages/filee-git) |
| `gtaiv-eflc-fusionfix-bin` | 0 | [ThirteenAG/GTAIV.EFLC.FusionFix](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix): mod that fixes and improves GTA IV: The Complete Edition, for Proton and Wine. It only builds with MSVC, so there is no source package | zip (Windows DLLs and game data) | [gtaiv-eflc-fusionfix-bin](https://aur.archlinux.org/packages/gtaiv-eflc-fusionfix-bin) |
| `hookshot-bin` | 0 | [ItsNotRexed/Hookshot](https://github.com/ItsNotRexed/Hookshot): builder for a native PC port of Ocarina of Time (Switch 2), compiled on your PC from your own copy of the game | AppImage | [hookshot-bin](https://aur.archlinux.org/packages/hookshot-bin) |
| `kdeglance` | 0 | [AlexGraveler/KDEGlance](https://github.com/AlexGraveler/KDEGlance): Quick Look-style file preview for KDE Plasma and Dolphin, press Space on a file (C++/Qt6, KF6) | *built from source* | [kdeglance](https://aur.archlinux.org/packages/kdeglance) |
| `kitty-tune-bin` | 0 | [alan7383/KittyTuneDesktop](https://github.com/alan7383/KittyTuneDesktop) — SoundCloud and YouTube music player (Kotlin/Compose Multiplatform) | `.deb` | [kitty-tune-bin](https://aur.archlinux.org/packages/kitty-tune-bin) |
| `liner-bin` | 0 | [tryliner/desktop](https://github.com/tryliner/desktop): music player that pulls your music and playlists from other platforms into one app, with synced lyrics (Electron, source-available for personal use only) | `.deb` | [liner-bin](https://aur.archlinux.org/packages/liner-bin) |
| `moondeckbuddy` | 0 | [MoonDeckTeam/moondeck-buddy](https://github.com/MoonDeckTeam/moondeck-buddy) — host companion of the MoonDeck Steam Deck plugin (C++/Qt6) | *built from source* | [moondeckbuddy](https://aur.archlinux.org/packages/moondeckbuddy) |
| `moonlight-vrr` | 0 | [Nonary/moonlight-qt](https://github.com/Nonary/moonlight-qt): fork of the Moonlight game streaming client with smooth VRR pacing and the PyroWave codec (C++/Qt6) | *built from source* | [moonlight-vrr](https://aur.archlinux.org/packages/moonlight-vrr) |
| `moonlight-vrr-bin` | 0 | [Nonary/moonlight-qt](https://github.com/Nonary/moonlight-qt): prebuilt release of `moonlight-vrr`, built by upstream without Wayland support (runs through XWayland) | AppImage | [moonlight-vrr-bin](https://aur.archlinux.org/packages/moonlight-vrr-bin) |
| `nextcloud-native` | 0 | [Obiente/native](https://github.com/Obiente/native) — adaptive native Nextcloud client for files, media and installed server apps (Compose Multiplatform, unofficial) | *built from source* | [nextcloud-native](https://aur.archlinux.org/packages/nextcloud-native) |
| `nextcloud-native-git` | 0 | [Obiente/native](https://github.com/Obiente/native) — `main` branch of `nextcloud-native` | *built from source* | [nextcloud-native-git](https://aur.archlinux.org/packages/nextcloud-native-git) |
| `pittore-studio` | 0 | [ryzendew/pittore-studio](https://github.com/ryzendew/pittore-studio): layer-based photo editor with vector tools, type and ICC colour management, GPU-accelerated through CUDA and HIP (C++20/Qt6, alpha) | *built from source* | [pittore-studio](https://aur.archlinux.org/packages/pittore-studio) |
| `pittore-studio-git` | 0 | [ryzendew/pittore-studio](https://github.com/ryzendew/pittore-studio): `main` branch of `pittore-studio` | *built from source* | [pittore-studio-git](https://aur.archlinux.org/packages/pittore-studio-git) |
| `plezy-bin` | 0 | [edde746/plezy](https://github.com/edde746/plezy) — Plex, Jellyfin and Emby client (Flutter); the source package [lives in `extra`](https://archlinux.org/packages/extra/x86_64/plezy/) | `.deb` | [plezy-bin](https://aur.archlinux.org/packages/plezy-bin) |
| `remoteman-host-bin` | 0 | [ruxnlabs/remoteman](https://github.com/ruxnlabs/remoteman): shares the desktop of this computer with your remoteman devices, on GNOME, KDE Plasma and Hyprland (Rust, source-available for personal use only). The part that shares the login screen is left out | AppImage | [remoteman-host-bin](https://aur.archlinux.org/packages/remoteman-host-bin) |
| `remoteman-viewer-bin` | 0 | [ruxnlabs/remoteman](https://github.com/ruxnlabs/remoteman): the remote desktop viewer that goes with `remoteman-host-bin` | AppImage | [remoteman-viewer-bin](https://aur.archlinux.org/packages/remoteman-viewer-bin) |
| `retoswap-bin` | 0 | [retoaccess1/haveno-reto](https://github.com/retoaccess1/haveno-reto): RetoSwap, the unofficial Reto network fork of the Haveno P2P exchange for Monero (Java/JavaFX). The source package on the AUR is `retoswap` | `.deb` | [retoswap-bin](https://aur.archlinux.org/packages/retoswap-bin) |
| `rubylight-bin` | 0 | [RamazanKara/Rubylight](https://github.com/RamazanKara/Rubylight): game streaming host for Nightjar, Moonlight and browsers, an alternative to Sunshine (Rust). Installs the same package as upstream's install script, updates come from the AUR and not from the console | `.pkg.tar.zst` | [rubylight-bin](https://aur.archlinux.org/packages/rubylight-bin) |
| `savesync-desktop` | 0 | [savesync-app/savesync-desktop](https://github.com/savesync-app/savesync-desktop): the SaveSync app for PCs and handhelds, cloud saves with a history on your own server, and the Decky plugin for Game Mode (Rust, Rune) | *built from source* | *not published yet* |
| `savesync-desktop-bin` | 0 | [savesync-app/savesync-desktop](https://github.com/savesync-app/savesync-desktop): prebuilt release of `savesync-desktop` | tarball | *not published yet* |
| `schist` | 0 | [Infrawrench/schist](https://github.com/Infrawrench/schist): layered image editor with PSD and Affinity support (Rust/gpui, alpha) | *built from source* | [schist](https://aur.archlinux.org/packages/schist) |
| `schist-bin` | 0 | [Infrawrench/schist](https://github.com/Infrawrench/schist): prebuilt release of `schist` | `.pkg.tar.zst` | [schist-bin](https://aur.archlinux.org/packages/schist-bin) |
| `skykeep` | 0 | [YashwanthKamireddi/Skykeep](https://github.com/YashwanthKamireddi/Skykeep): native iCloud apps for Notes, Reminders, Calendar, Contacts, Drive and Photos, offline and in sync with your iPhone (Rust, Tauri) | *built from source* | [skykeep](https://aur.archlinux.org/packages/skykeep) |
| `skykeep-bin` | 0 | [YashwanthKamireddi/Skykeep](https://github.com/YashwanthKamireddi/Skykeep): prebuilt release of `skykeep` | `.deb` | [skykeep-bin](https://aur.archlinux.org/packages/skykeep-bin) |
| `untix` | 0 | [ostfriese4/untix](https://codeberg.org/ostfriese4/untix): "Timetable", a GTK4 + LibAdwaita client for WebUntis. Called `untis` and `timetable` on the AUR before | *built from source* | [untix](https://aur.archlinux.org/packages/untix) |
| `untix-git` | 0 | [ostfriese4/untix](https://codeberg.org/ostfriese4/untix): `main` branch of `untix` | *built from source* | [untix-git](https://aur.archlinux.org/packages/untix-git) |
| `vacuumtube-bin` | 0 | [shy1132/VacuumTube](https://github.com/shy1132/VacuumTube) — YouTube Leanback (TV UI) with built-in adblocker | `.deb` | [vacuumtube-bin](https://aur.archlinux.org/packages/vacuumtube-bin) |
| `vilauncher` | 0 | [dazacode/vilauncher](https://github.com/dazacode/vilauncher): VILauncher, a launcher that installs, updates and starts community game projects built on VIctory, with your own game files (Rust, Tauri) | *built from source* | [vilauncher](https://aur.archlinux.org/packages/vilauncher) |
| `vilauncher-bin` | 0 | [dazacode/vilauncher](https://github.com/dazacode/vilauncher): prebuilt release of `vilauncher` | `.deb` | *not published yet* |
| `voicenux` | 0 | [voicenux/voicenux](https://github.com/voicenux/voicenux): real-time voice changer and soundboard for PipeWire (Rust, GTK4 + libadwaita) | *built from source* | [voicenux](https://aur.archlinux.org/packages/voicenux) |
| `voicenux-bin` | 0 | [voicenux/voicenux](https://github.com/voicenux/voicenux): prebuilt release of `voicenux` | Arch tarball | [voicenux-bin](https://aur.archlinux.org/packages/voicenux-bin) |
| `voicenux-git` | 0 | [voicenux/voicenux](https://github.com/voicenux/voicenux): `main` branch of `voicenux` | *built from source* | [voicenux-git](https://aur.archlinux.org/packages/voicenux-git) |
| `waydroid-helper-bin` | 0 | [waydroid-helper/waydroid-helper](https://github.com/waydroid-helper/waydroid-helper) — GTK4 GUI for Waydroid configuration and extensions | AppImage | [waydroid-helper-bin](https://aur.archlinux.org/packages/waydroid-helper-bin) |
| `waypointer` | 0 | [Felitendo/waypointer](https://github.com/Felitendo/waypointer): a tiny hand on a stick that points at things on your screen, the Linux version of TinyHand (Rust, Wayland) | *built from source* | [waypointer](https://aur.archlinux.org/packages/waypointer) |
| `wiiudownloader-bin` | 0 | [Xpl0itU/WiiUDownloader](https://github.com/Xpl0itU/WiiUDownloader) — Wii U title downloader (Go + GTK4) | AppImage | [wiiudownloader-bin](https://aur.archlinux.org/packages/wiiudownloader-bin) |
| `moondeckbuddy-bin` |  | [MoonDeckTeam/moondeck-buddy](https://github.com/MoonDeckTeam/moondeck-buddy) — prebuilt release of `moondeckbuddy` | AppImage | *not published yet* |

## Setup (one-time)

1. Create an [AUR account](https://aur.archlinux.org/register) and add an SSH
   public key to it (AUR account settings).
2. Add the matching **private** key as a repository secret named
   `AUR_SSH_PRIVATE_KEY`
   (Settings → Secrets and variables → Actions → New repository secret).
3. Optionally set the repository variable `AUR_GIT_NAME` and the repository
   **secret** `AUR_GIT_EMAIL` to control the commit identity used on the AUR
   (defaults: `Felitendo` / the maintainer's GitHub noreply address).

The first push to `ssh://aur@aur.archlinux.org/<pkgname>.git` creates the AUR
package automatically.

## Adding a package

Check first that upstream actually publishes a Linux binary, that the package
is not already in the **official repositories** (the AUR rejects the push
outright: "package already provided by [extra]"), and that the AUR does not
already carry an equivalent package — a `-bin` next to a maintained
source package is fine, a second copy of the same thing is not.

If the AUR once had the name and deleted it, a push fails with "was deleted".
Run *Actions → Restore AUR packages* with the name first: it restores the
package base and requests its adoption. Pushes work once a Package Maintainer
grants that, so keep `AUR_PUBLISH` off until then (`vilauncher-bin`).

Then create a directory named after the AUR package containing:

- **`PKGBUILD`** — sources upstream's release URLs directly. `pkgver`,
  `pkgrel` and `sha256sums` are maintained by CI, so keep `sha256sums` on a
  single line.
- **`pkg.sh`** — bash sourced by [scripts/update-package.sh](scripts/update-package.sh),
  defining:
  - `latest_version` — prints the latest upstream version, no `v` prefix. A
    channel that has stopped pointing at a release can return `75`
    (`EX_TEMPFAIL`) instead: the run then warns, keeps the version the
    `PKGBUILD` has and carries on, so packaging changes still reach the AUR
    (`fluxer-bin`).
  - `refresh_checksums <version> <pkgbuild-path>` — updates the `sha256sums*`
    lines for that version. If the asset name carries build metadata that does
    not follow from `pkgver` (see `snapx-bin`, `faugus-launcher-bin`), resolve
    it via the GitHub API here and sync an `_asset` variable in the `PKGBUILD`
    too.
  - `BUILD_DEPS` — optional array of Arch packages to install before the CI
    test build; only needed by packages that build from source or need a
    tool to unpack upstream's deliverable (`capture-studio-bin`: `ostree`).
  - `AUR_PUBLISH` — optional; set to `false` to keep a package out of the AUR
    while it is still being prepared. Everything else still runs, so the
    `PKGBUILD` is kept current and test-built; only the publishing waits.
    Flip it to `true` to go live (`moondeckbuddy-bin`). `face-unlock-bin` sets it
    itself: it goes live with the first release that has its tarball.

  Other local source files in the directory (`.desktop` files, patches, …) are
  pushed to the AUR alongside `PKGBUILD` and `.SRCINFO`.

The workflow discovers package directories automatically. A push to `main`
runs it for the packages that push changed, so a new package is published
right away. Trigger a run manually via *Actions → Update AUR packages → Run
workflow* for anything else. To update only some packages, enter their directory names,
separated by commas (e.g. `concat, plezy-bin`); leave the field empty to update
all of them.
