# remoteman-viewer-bin - the viewer of remoteman (https://github.com/ruxnlabs/remoteman),
# the app that shows and controls another computer's desktop (Rust, GPUI).
#
# The licence only allows personal, non-commercial use and no redistribution.
# The PKGBUILD downloads upstream's own AppImage, so nothing is redistributed
# here.
#
# Upstream has no tags or GitHub releases. The newest version is the one the
# download page links, which is also where the app itself looks for updates.
# The macOS and Windows versions there can be newer than the Linux one.

PAGE="https://remoteman.ruxn.com/"
FILES="https://files.ruxn.com/p/remoteman"

latest_version() {
  curl -fsSL "$PAGE" \
    | grep -oP 'remoteman-viewer-\K[0-9.]+(?=-x86_64\.AppImage")' | sort -V | tail -n1
}

# refresh_checksums <version> <pkgbuild-path>
refresh_checksums() {
  local ver="$1" pkgbuild="$2"
  local file="remoteman-viewer-$ver-x86_64.AppImage" sha

  sha="$(curl -fsSL "$FILES/$file.sha256" | awk -v f="$file" '$2 == f { print $1 }')"
  if [[ ! "$sha" =~ ^[0-9a-f]{64}$ ]]; then
    echo "no sha256 for $file" >&2
    return 1
  fi

  sed -i "s|^sha256sums=.*|sha256sums=('$sha')|" "$pkgbuild"
}
