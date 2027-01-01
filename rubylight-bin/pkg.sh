# rubylight-bin - Rubylight (https://github.com/RamazanKara/Rubylight), a game
# streaming host for Nightjar, Moonlight and browsers (Rust).
#
# Upstream's install.sh (packaging/linux/install.sh) installs the release's
# pacman package on Arch. This PKGBUILD repackages the same file, and the rest
# of the script is covered like this:
#   - post-install script (modules, udev, setcap): taken from the tag, run by
#     the .install file
#   - pre-install script (group for controllers) and post-remove script: copied
#     into the .install file, as pacman runs them without the package's files
#   - autostart, first start, opening the console and restart of a running
#     host: the .install file, for the user who called pacman
#
# refresh_checksums() reads the package's .PKGINFO and .INSTALL: it syncs the
# glibc minimum and fails when the other depends or the scripts no longer
# match ours.
#
# Upstream publishes a release only after its Linux packages are attached, so
# /releases/latest never points at one without them.

UPSTREAM_REPO="RamazanKara/Rubylight"

latest_version() {
  gh api "repos/$UPSTREAM_REPO/releases/latest" --jq '.tag_name' | sed 's/^v//'
}

# pkgbuild_array <name>: the words of one array in a PKGBUILD on stdin, sorted
# and without version constraints
pkgbuild_array() {
  awk -v n="$1" '$0 ~ "^" n "=\\(" { f = 1 } f { sub(/#.*/, ""); print } f && /\)/ { exit }' \
    | sed "s/^$1=(//; s/).*//" | tr -s " '\"" '\n' | sed '/^$/d; s/[<>=].*//' | sort
}

# refresh_checksums <version> <pkgbuild-path>
refresh_checksums() {
  local ver="$1" pkgbuild="$2"
  local name="rubylight-$ver-linux-x86_64.pkg.tar.zst"
  local install="${pkgbuild%/*}/rubylight-bin.install"
  local tmp sha sha_post glibc fn rc=0

  sha="$(gh api "repos/$UPSTREAM_REPO/releases/tags/v$ver" \
    --jq ".assets[] | select(.name == \"$name\") | .digest // empty" | sed 's/^sha256://')"
  if [[ ! "$sha" =~ ^[0-9a-f]{64}$ ]]; then
    echo "v$ver has no $name with a sha256" >&2
    return 1
  fi

  tmp="$(mktemp -d)"
  if ! curl -sfL "https://github.com/$UPSTREAM_REPO/releases/download/v$ver/$name" \
         | bsdtar -xf - -C "$tmp" .PKGINFO .INSTALL ||
     ! curl -sfL "https://raw.githubusercontent.com/$UPSTREAM_REPO/v$ver/packaging/linux/postinstall.sh" \
         -o "$tmp/postinstall"; then
    echo "could not read $name or its post-install script" >&2
    rm -rf "$tmp"
    return 1
  fi
  sha_post="$(sha256sum "$tmp/postinstall" | cut -d' ' -f1)"

  # Arch split gcc-libs, and the binaries need these two parts of it
  glibc="$(sed -n 's/^depend = glibc>=//p' "$tmp/.PKGINFO")"
  if [[ -z "$glibc" || "$(sed -n 's/^depend = //p' "$tmp/.PKGINFO" \
          | sed 's/[<>=].*//; s/^gcc-libs$/libgcc\nlibstdc++/' \
          | sort)" != "$(pkgbuild_array depends < "$pkgbuild")" ]]; then
    echo "the depends of $name changed, update the PKGBUILD:" >&2
    sed -n 's/^depend = //p' "$tmp/.PKGINFO" >&2
    rc=1
  fi

  # post_install and post_upgrade hold postinstall.sh, pre_install and
  # pre_upgrade our copy of preinstall.sh, post_remove our copy of
  # postremove.sh, and nothing else exists
  if [[ "$(grep -Po '^function \K\w+' "$tmp/.INSTALL" | sort | xargs)" != \
        "post_install post_remove post_upgrade pre_install pre_upgrade" ]]; then
    rc=2
  fi
  sed -n '/^_upstream_preinstall() ($/,/^)$/{//!p}' "$install" > "$tmp/preinstall"
  sed -n '/^_upstream_postremove() ($/,/^)$/{//!p}' "$install" > "$tmp/postremove"
  for fn in post_install:postinstall post_upgrade:postinstall pre_install:preinstall \
            pre_upgrade:preinstall post_remove:postremove; do
    diff -qB <(sed -n "/^function ${fn%:*}() {\$/,/^}\$/{//!p}" "$tmp/.INSTALL") \
      "$tmp/${fn#*:}" >/dev/null || rc=2
  done
  if [[ "$rc" -eq 2 ]]; then
    echo "the install scripts of $name changed, update rubylight-bin.install" >&2
  fi
  rm -rf "$tmp"
  [[ "$rc" -eq 0 ]] || return 1

  sed -i \
    -e "s|'glibc>=[^']*'|'glibc>=$glibc'|" \
    -e "s|^sha256sums=.*|sha256sums=('$sha' '$sha_post')|" \
    "$pkgbuild"
}
