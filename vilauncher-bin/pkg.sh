# vilauncher-bin - VILauncher (https://github.com/dazacode/vilauncher), a
# launcher for community game projects built on VIctory (Rust, Tauri).
# Upstream publishes a .deb per release, which the PKGBUILD repackages. The
# in-app updater only runs on Windows, so nothing needs patching.
#
# GitHub lists each asset's sha256, so the .deb needs no download here.

UPSTREAM_REPO="dazacode/vilauncher"

# The AUR once had an unrelated vilauncher-bin (a Minecraft launcher) and
# deleted it. The restore workflow brought it back as an orphan and requested
# its adoption. Until a Package Maintainer grants that, a push fails, so this
# goes live by itself once the AUR lists us as the maintainer. Until then the
# PKGBUILD is still kept current and test-built here.
AUR_PUBLISH=false
if [[ "$(curl -fsS 'https://aur.archlinux.org/rpc/v5/info?arg[]=vilauncher-bin' \
         | jq -r '.results[0].Maintainer // empty' 2>/dev/null)" == Felitendo ]]; then
  AUR_PUBLISH=true
fi

latest_version() {
  gh api "repos/$UPSTREAM_REPO/releases/latest" --jq '.tag_name' | sed 's/^v//'
}

# refresh_checksums <version> <pkgbuild-path>
refresh_checksums() {
  local ver="$1" pkgbuild="$2"
  local sha

  sha="$(gh api "repos/$UPSTREAM_REPO/releases/tags/v$ver" \
    --jq ".assets[] | select(.name == \"VILauncher_${ver}_amd64.deb\") | .digest // empty" \
    | sed 's/^sha256://')"
  if [[ ! "$sha" =~ ^[0-9a-f]{64}$ ]]; then
    echo "v$ver has no VILauncher_${ver}_amd64.deb with a sha256 digest" >&2
    return 1
  fi
  sed -i "s|^sha256sums=.*|sha256sums=('$sha')|" "$pkgbuild"
}
