#!/bin/sh
# Installs Milady Desktop Pet on Mac or Linux, for your user only (no sudo).
#   install:  curl -fsSL https://raw.githubusercontent.com/luwei9111/milady-desktop-pet/main/install.sh | sh
#   remove:   curl -fsSL https://raw.githubusercontent.com/luwei9111/milady-desktop-pet/main/install.sh | sh -s -- --uninstall
set -eu

BASE="${MILADY_BASE:-https://github.com/luwei9111/milady-desktop-pet/releases/latest/download}"

die() { echo "Error: $*" >&2; exit 1; }

sha256() {
  if command -v sha256sum >/dev/null 2>&1; then sha256sum "$1"; else shasum -a 256 "$1"; fi | cut -d ' ' -f 1
}

stop_pet() {  # only this user's copy
  if command -v pkill >/dev/null 2>&1; then pkill -u "$(id -u)" -x MiladyPet 2>/dev/null || true; sleep 1; fi
}

main() {
  case "$(uname -s)" in
    Darwin)
      os=mac
      file=MiladyPet-mac.zip  # one app for Apple chip and Intel
      if [ -w /Applications ]; then dir=/Applications; else dir="$HOME/Applications"; fi
      ;;
    Linux)
      os=linux
      case "$(uname -m)" in x86_64|amd64) ;; *) die "the Linux version needs a 64-bit Intel or AMD computer." ;; esac
      file=MiladyPet-linux-x64.tar.gz
      dir="$HOME/.local/share/milady-desktop-pet"
      menu="$HOME/.local/share/applications/milady-desktop-pet.desktop"
      ;;
    *) die "this installer is for Mac and Linux. On Windows, download MiladyPet.exe instead." ;;
  esac

  if [ "${1:-}" = --uninstall ]; then
    stop_pet
    if [ "$os" = mac ]; then rm -rf "$dir/MiladyPet.app"
    else rm -f "$dir/MiladyPet" "$dir/MiladyPet.png" "$menu"; rmdir "$dir" 2>/dev/null || true; fi
    echo "Milady has been removed. Bye!"
    return
  fi

  command -v curl >/dev/null 2>&1 || die "curl is needed."
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT

  echo "Downloading $file"
  curl -fL --progress-bar -o "$tmp/$file" "$BASE/$file" || die "the download failed."
  curl -fsSL -o "$tmp/SHA256SUMS" "$BASE/SHA256SUMS" || die "couldn't download the checksums."
  want="$(awk -v f="$file" '$2 == f || $2 == "*" f { print $1 }' "$tmp/SHA256SUMS")"
  [ -n "$want" ] && [ "$want" = "$(sha256 "$tmp/$file")" ] || die "the download is damaged, so nothing was installed. Please try again."

  mkdir -p "$dir" "$tmp/new"
  if [ "$os" = mac ]; then
    ditto -x -k "$tmp/$file" "$tmp/new"
    [ -d "$tmp/new/MiladyPet.app" ] || die "the download didn't contain the app."
    stop_pet
    rm -rf "$dir/MiladyPet.app"
    ditto "$tmp/new/MiladyPet.app" "$dir/MiladyPet.app"
    [ -n "${MILADY_NO_LAUNCH:-}" ] || open "$dir/MiladyPet.app"
    echo "Installed in $dir. Open MiladyPet from there next time."
  else
    tar -xzf "$tmp/$file" -C "$tmp/new"
    [ -f "$tmp/new/MiladyPet" ] || die "the download didn't contain the app."
    stop_pet
    mv -f "$tmp/new/MiladyPet" "$tmp/new/MiladyPet.png" "$dir/"
    chmod 755 "$dir/MiladyPet"
    mkdir -p "$(dirname "$menu")"
    cat > "$menu" <<EOF
[Desktop Entry]
Type=Application
Name=Milady Desktop Pet
Comment=A little Milady who lives on your desktop
Exec="$dir/MiladyPet"
Icon=$dir/MiladyPet.png
Terminal=false
Categories=Amusement;
EOF
    if [ -z "${MILADY_NO_LAUNCH:-}" ] && [ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]; then
      nohup "$dir/MiladyPet" >/dev/null 2>&1 </dev/null &
    fi
    echo "Installed. Find Milady Desktop Pet in your app menu next time."
  fi
}

main "$@"
