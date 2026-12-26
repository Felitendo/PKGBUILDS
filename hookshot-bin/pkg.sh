# hookshot-bin - Hookshot (https://github.com/ItsNotRexed/Hookshot), a
# static recompilation of Ocarina of Time (Switch 2). Its builder compiles the
# game on the user's PC from their own copy; nothing of the game is packaged.
#
# Upstream publishes an AppImage per release, which the PKGBUILD unpacks and
# installs into /opt - so there is no build step here, only pkgver and the
# checksum are refreshed on a new version.
#
# Upstream's own Forgejo (git.notrexed.dev) went offline in November 2026. The
# developer has the same releases on GitHub: the v3.0.2 AppImage there has the
# checksum of the one from the Forgejo. There are also releases that are not
# versions (rc, linux-parts, ...), so latest_version only takes v-tags that
# carry the AppImage.

UPSTREAM_REPO="ItsNotRexed/Hookshot"

latest_version() {
  gh api "repos/$UPSTREAM_REPO/releases?per_page=50" --jq '[.[]
    | select((.draft or .prerelease) | not)
    | select(.tag_name | test("^v[0-9]"))
    | select(any(.assets[]; .name | endswith("-x86_64.AppImage")))][0].tag_name' \
    | sed 's/^v//'
}

# refresh_checksums <version> <pkgbuild-path>
refresh_checksums() {
  local ver="$1" pkgbuild="$2"
  local sha

  sha="$(gh api "repos/$UPSTREAM_REPO/releases/tags/v$ver" \
    --jq ".assets[] | select(.name == \"Hookshot-v$ver-x86_64.AppImage\") | .digest // empty" \
    | sed 's/^sha256://')"
  if [[ ! "$sha" =~ ^[0-9a-f]{64}$ ]]; then
    echo "v$ver has no Hookshot-v$ver-x86_64.AppImage with a sha256 digest" >&2
    return 1
  fi

  sed -i "s|^sha256sums=.*|sha256sums=('$sha')|" "$pkgbuild"
}
