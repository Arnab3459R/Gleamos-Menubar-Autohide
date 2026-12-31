#!/usr/bin/env bash
# GleamOS/Cutefish: উইন্ডো ম্যাক্সিমাইজ হলে উপরের মেনু বার অটো-হাইড।
# চালানো:  bash gleam-menubar-autohide.sh
# বাতিল:   bash gleam-menubar-autohide.sh undo
# প্যাচ: github.com/mabelslast/cutefish-tweaks (তৃতীয় পক্ষের কোড)
set -euo pipefail

BIN=/usr/bin/cutefish-compositor
NEW=/usr/local/bin/cutefish-compositor
WORK="$HOME/menubar-autohide"
TWEAKS_COMMIT=221f345057401af648260b8e5ec367369fe19ad3

if [ "${1:-}" = undo ]; then
    [ -L "$BIN" ] && sudo rm "$BIN"
    if [ -n "$(dpkg-divert --list "$BIN")" ]; then
        sudo dpkg-divert --local --rename --remove "$BIN"
    fi
    sudo rm -f "$NEW"
    echo "আগের অবস্থায় ফেরানো হল। এবার reboot করুন।"
    exit 0
fi

# ইনস্টল করা ভার্সন থেকে সোর্স commit বের করা
VER=$(dpkg-query -W -f='${Version}' cutefish-compositor)
COMMIT=$(echo "$VER" | grep -oE 'git[0-9]+\.[0-9a-f]{7,}' | cut -d. -f2) || {
    echo "ভার্সন '$VER' থেকে commit পাওয়া গেল না। কিছু বদলানো হয়নি।"; exit 1; }
echo "ইনস্টল করা ভার্সন: $VER"

sudo apt update
sudo apt install -y git cmake pkg-config build-essential gettext \
    libegl-dev libgbm-dev libgles-dev libdrm-dev libinput-dev libseat-dev libudev-dev \
    libharfbuzz-dev libfreetype-dev libfontconfig-dev libicu-dev \
    libwayland-dev wayland-protocols libxkbcommon-dev libpam0g-dev \
    libpipewire-0.3-dev libspa-0.2-dev libsystemd-dev \
    libxcb1-dev libxcb-composite0-dev libxcb-xfixes0-dev libxcb-shape0-dev \
    libxcb-sync-dev libxcb-render0-dev

mkdir -p "$WORK" && cd "$WORK"
[ -d tweaks ] || git clone https://github.com/mabelslast/cutefish-tweaks tweaks
git -C tweaks checkout -q "$TWEAKS_COMMIT"
[ -d src ] || git clone https://github.com/cutefishos/cutefish-compositor src
git -C src checkout -q -- .
git -C src fetch -q origin
git -C src checkout -q "$COMMIT"
git -C src apply "$WORK/tweaks/patches/compositor/menubar-autohide.patch"

cmake -S src -B src/build -DCMAKE_INSTALL_PREFIX=/usr \
    -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF
make -C src/build -j2 cutefish-compositor

sudo install -m 755 src/build/cutefish-compositor "$NEW"
if [ -z "$(dpkg-divert --list "$BIN")" ]; then
    sudo dpkg-divert --local --rename --add "$BIN"
fi
sudo ln -sf "$NEW" "$BIN"

bash tweaks/patches/compositor/menubar-autohide.sh on
echo "হয়ে গেছে! এবার log out করে আবার log in করুন।"
