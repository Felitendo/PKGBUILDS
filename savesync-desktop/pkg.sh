# savesync-desktop - the SaveSync app for PCs and handhelds
# (https://github.com/savesync-app/savesync-desktop), built from the release
# tarball. A Rust app drawn with Rune, like face-unlock.
#
# Kept off the AUR until upstream has its first release: until then there is
# no tarball to build. The PKGBUILD starts at 0.0.0, so the run that finds the
# first release sets the version and the checksum and test-builds it before
# anything is pushed.

UPSTREAM_REPO="savesync-app/savesync-desktop"

# Installed in CI before the makepkg test build, which skips the dependency check:
# the build links against libxkbcommon.
BUILD_DEPS=(rust libxkbcommon)

latest_tag() {
  gh api "repos/$UPSTREAM_REPO/releases?per_page=30" \
    --jq '[.[] | select((.draft or .prerelease) | not)] | first | .tag_name // empty'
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
  local ver="$1" pkgbuild="$2"
  local sha
  sha="$(curl -sfL \
    "https://github.com/$UPSTREAM_REPO/archive/refs/tags/v$ver.tar.gz" \
    | sha256sum | cut -d' ' -f1)"
  sed -i "s|^sha256sums=.*|sha256sums=('$sha')|" "$pkgbuild"
}
