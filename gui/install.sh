#!/bin/bash
# Usage: ./install.sh [unzipped dcdib release folder]
# The folder is only needed the first time, or to change dcdib version.
set -e
src=$(dirname "$(readlink -f "$0")")
opt=$HOME/.local/opt/dcdib
bin=$HOME/.local/bin
apps=$HOME/.local/share/applications

if [[ -n $1 ]]; then
    [[ -f $1/dcdib && -d $1/bin ]] || { echo "No dcdib release in $1" >&2; exit 1; }
    mkdir -p "$opt"
    rm -rf "$opt/bin"
    cp -r "$1"/{bin,licenses,readme.md} "$opt/"
elif [[ ! -d $opt/bin ]]; then
    echo "Usage: $0 <unzipped dcdib release folder>" >&2
    exit 1
fi

# Made here so it belongs to you; dcdib would create it as root.
mkdir -p "$opt/config" "$bin" "$apps"
[[ -f $opt/config/burner.txt ]] || echo /dev/sr0 > "$opt/config/burner.txt"
[[ -f $opt/config/burn-speed.txt ]] || echo 1 > "$opt/config/burn-speed.txt"

# dcdib comes from this repo, the programs it runs from the release.
install -m 755 "$src"/../dcdib "$src"/{dcdib-run,burn-helper,dcdib-gui} "$opt/"
# These files get run as root, and the release ships them world-writable.
chmod -R go-w "$opt"
chmod 700 "$opt"

ln -sfn "$opt/dcdib-run" "$bin/dcdib"
ln -sfn "$opt/dcdib-gui" "$bin/dcdib-gui"
sed "s|@BIN@|$bin|" "$src/dcdib-gui.desktop" > "$apps/dcdib-gui.desktop"
install -Dm 644 "$src/dcdib-gui.svg" -t "$HOME/.local/share/icons/hicolor/scalable/apps"
update-desktop-database "$apps" 2>/dev/null || true
echo "Installed to $opt"
