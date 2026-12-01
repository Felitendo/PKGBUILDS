# savesync-desktop-bin - the Linux build of savesync-desktop
# (https://github.com/savesync-app/savesync-desktop), made by upstream's
# release workflow: the same program as the savesync-desktop package, without
# the Rust build.
#
# Kept off the AUR until a release has the tarball. The PKGBUILD starts at
# 0.0.0, so the run that finds the first one sets the version and the checksum
# and test-builds it before anything is pushed. The checksum is the digest
# GitHub keeps for every release asset.

UPSTREAM_REPO="savesync-app/savesync-desktop"
ASSET="SaveSync-linux-x64.tar.gz"

# newest published release with the Linux tarball, as its tag
latest_tag() {
  gh api "repos/$UPSTREAM_REPO/releases?per_page=30" \
    --jq "[.[] | select((.draft or .prerelease) | not)
               | select(any(.assets[]; .name == \"$ASSET\"))]
          | first | .tag_name // empty"
}

AUR_PUBLISH=false
if [[ -n "$(latest_tag)" ]]; then
  AUR_PUBLISH=true
fi

latest_version() {
  local tag
  tag="$(latest_tag)"
  [[ -n "$tag" ]] || return 75
  echo "${tag#v}"
}

# refresh_checksums <version> <pkgbuild-path>
refresh_checksums() {
  local ver="$1" pkgbuild="$2" sha

  sha="$(gh api "repos/$UPSTREAM_REPO/releases/tags/v$ver" \
    --jq ".assets[] | select(.name == \"$ASSET\") | .digest // empty" \
    | sed -n 's/^sha256://p')"
  if [[ ! "$sha" =~ ^[0-9a-f]{64}$ ]]; then
    sha="$(curl -sfL "https://github.com/$UPSTREAM_REPO/releases/download/v$ver/$ASSET" \
      | sha256sum | cut -d' ' -f1)"
  fi

  sed -i "s|^sha256sums=.*|sha256sums=('$sha')|" "$pkgbuild"
}
