# vilauncher - VILauncher (https://github.com/dazacode/vilauncher), a launcher
# for community game projects built on VIctory (Rust, Tauri).
#
# Source package: builds the release tag the way upstream's build-linux job
# does, without the bundling. The in-app updater only runs on Windows, so
# nothing needs patching.
#
# Upstream publishes a release only after all of its builds are done, so
# /releases/latest never points at a half-finished one.

UPSTREAM_REPO="dazacode/vilauncher"

# Installed in CI (pacman) before the makepkg test build. makepkg runs with
# -d there, so the libraries the binary links against are listed too.
BUILD_DEPS=(rust nodejs pnpm webkit2gtk-4.1 gtk3 libsoup3)

latest_version() {
  gh api "repos/$UPSTREAM_REPO/releases/latest" --jq '.tag_name' | sed 's/^v//'
}

# refresh_checksums <version> <pkgbuild-path>
refresh_checksums() {
  local ver="$1" pkgbuild="$2"
  local sha

  sha="$(set -o pipefail; curl -fsSL "https://github.com/$UPSTREAM_REPO/archive/refs/tags/v$ver.tar.gz" \
    | sha256sum | cut -d' ' -f1)" || return 1
  sed -i "s|^sha256sums=.*|sha256sums=('$sha')|" "$pkgbuild"
}
