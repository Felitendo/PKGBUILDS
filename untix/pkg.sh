# untix - "Timetable" (https://codeberg.org/ostfriese4/untix), a GTK4 +
# LibAdwaita WebUntis client written in Python.
#
# Upstream publishes no binary release assets, so this is a source package:
# the PKGBUILD builds the meson project from the release tarball.
#
# Codeberg blocks whole IP ranges with HTTP 429 at times, and CI runners can be
# among them. While that lasts, latest_version() returns 75: the version stays
# as it is and the run only warns.

UPSTREAM_REPO="ostfriese4/untix"

# Installed in CI (pacman) before the makepkg test build.
BUILD_DEPS=(meson ninja glib2 glib2-devel gtk4 libadwaita python
            python-gobject gettext)

latest_version() {
  local out status
  out="$(curl -sS -w '\n%{http_code}' \
    "https://codeberg.org/api/v1/repos/$UPSTREAM_REPO/releases/latest")" || return 1
  status="${out##*$'\n'}"
  if [[ "$status" == 429 ]]; then
    echo "codeberg.org blocks this runner right now (HTTP 429)" >&2
    return 75
  fi
  if [[ "$status" != 200 ]]; then
    echo "codeberg.org answered HTTP $status" >&2
    return 1
  fi
  jq -r '.tag_name' <<< "${out%$'\n'*}" | sed 's/^v//'
}

# refresh_checksums <version> <pkgbuild-path>
refresh_checksums() {
  local ver="$1" pkgbuild="$2"
  local sha
  sha="$(curl -sfL "https://codeberg.org/$UPSTREAM_REPO/archive/v$ver.tar.gz" \
    | sha256sum | cut -d' ' -f1)"
  sed -i "s|^sha256sums=.*|sha256sums=('$sha')|" "$pkgbuild"
}
