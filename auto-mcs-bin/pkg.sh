# auto-mcs-bin - auto-mcs (https://github.com/macarooni-man/auto-mcs), a
# Minecraft server manager (Python, Kivy).
#
# Upstream publishes a zip with a single PyInstaller binary for x64 and arm64
# with every release, which the PKGBUILD installs unchanged. The sha256 of both
# comes from the release's asset digests, so a new version needs no download of
# 80 MB per architecture. The icons come from the tag.
#
# There is no source package: upstream pins old Python modules and Python 3.12.
#
# The app offers its own update when a newer release is out. It cannot write to
# /usr/bin, so that update fails and the installed version starts again. Only
# "auto_update" in ~/.auto-mcs turns the question off, so nothing to do here.
#
# The AUR package is from shaybox and MiguVT. It was orphaned and adopted in
# December 2026.

UPSTREAM_REPO="macarooni-man/auto-mcs"

latest_version() {
  gh api "repos/$UPSTREAM_REPO/releases/latest" --jq '.tag_name' | sed 's/^v//'
}

# asset_sha <version> <asset name>
asset_sha() {
  gh api "repos/$UPSTREAM_REPO/releases/tags/v$1" \
    --jq ".assets[] | select(.name == \"$2\") | .digest // empty" \
    | sed 's/^sha256://'
}

# refresh_checksums <version> <pkgbuild-path>
refresh_checksums() {
  local ver="$1" pkgbuild="$2"
  local sha_x64 sha_arm64 sha s sums=()

  sha_x64="$(asset_sha "$ver" "auto-mcs-linux-$ver.zip")"
  sha_arm64="$(asset_sha "$ver" "auto-mcs-linux-arm64-$ver.zip")"
  if [[ ! "$sha_x64" =~ ^[0-9a-f]{64}$ || ! "$sha_arm64" =~ ^[0-9a-f]{64}$ ]]; then
    echo "v$ver lacks a Linux zip with a sha256 digest for one architecture" >&2
    return 1
  fi

  # in the order of source=()
  sums+=("'$(sha256sum "$(dirname "$pkgbuild")/auto-mcs.desktop" | cut -d' ' -f1)'")
  for s in 32 48 64 256; do
    sha="$(curl -sfL "https://raw.githubusercontent.com/$UPSTREAM_REPO/v$ver/other/icon/${s}x${s}.png" \
      | sha256sum | cut -d' ' -f1)"
    sums+=("'$sha'")
  done

  sed -i \
    -e "s|^sha256sums=.*|sha256sums=(${sums[*]})|" \
    -e "s|^sha256sums_x86_64=.*|sha256sums_x86_64=('$sha_x64')|" \
    -e "s|^sha256sums_aarch64=.*|sha256sums_aarch64=('$sha_arm64')|" \
    "$pkgbuild"
}
