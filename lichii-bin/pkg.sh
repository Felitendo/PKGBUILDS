# lichii-bin - Lichii (https://github.com/zortos293/Lichii), an experimental
# Nintendo Switch and Switch 2 emulator, forked from Eglantine and Eden (C++ + Qt6).
#
# Upstream publishes an AppImage per release, which the PKGBUILD unpacks and
# installs into /opt, so there is no build step here. GitHub lists each
# asset's sha256, so a new version needs no download. The tar.gz next to the
# AppImage is no option: it links Ubuntu's FFmpeg 6, and Arch is on 9.
#
# Every release is a prerelease tagged build-N, N being upstream's CI run
# number, so /releases/latest finds nothing and pkgver is N. The oldest
# releases used other tags (nx2-build-34) and are skipped.
#
# The PGO AppImage is preferred, per arch. Some releases lack it (build-88
# for both arches, build-410 for aarch64), so then that arch takes the
# standard AppImage, which the same CI step packages. refresh_checksums()
# syncs _flavor_<arch> in the PKGBUILD to match.

UPSTREAM_REPO="zortos293/Lichii"

latest_version() {
  gh api "repos/$UPSTREAM_REPO/releases?per_page=100" \
    --jq '[.[] | select(.draft | not) | .tag_name | select(test("^build-[0-9]+$"))
           | ltrimstr("build-") | tonumber] | max'
}

# refresh_checksums <version> <pkgbuild-path>
refresh_checksums() {
  local ver="$1" pkgbuild="$2"
  local release arch flavor sha edits=()

  release="$(gh api "repos/$UPSTREAM_REPO/releases/tags/build-$ver")"
  for arch in x86_64 aarch64; do
    for flavor in -pgo ""; do
      sha="$(jq -r --arg n "lichii-linux-$arch$flavor.AppImage" \
        '.assets[] | select(.name == $n) | .digest' <<< "$release" | sed 's/^sha256://')"
      [[ "$sha" =~ ^[0-9a-f]{64}$ ]] && break
    done
    if [[ ! "$sha" =~ ^[0-9a-f]{64}$ ]]; then
      echo "build-$ver has no $arch AppImage with a sha256" >&2
      return 1
    fi
    edits+=(-e "s|^_flavor_$arch=.*|_flavor_$arch=\"$flavor\"|"
            -e "s|^sha256sums_$arch=.*|sha256sums_$arch=('$sha')|")
  done

  sed -i "${edits[@]}" "$pkgbuild"
}
