#!/usr/bin/env bash
set -euo pipefail
base=$PWD
case "$1" in master|next) ;; *) exit 2;; esac
mkdir -p result
clone() {
  git clone --depth 1 "${@:3}" "https://github.com/$1.git" "$2"
  echo "$1 $(git -C "$2" rev-parse HEAD)" >> "$base/result/sources.txt"
}
clone fxfall/ZWRT firmware -b "$1"
cd firmware
clone huladabang/luci-theme-maofan ../maofan
clone fw876/helloworld ../helloworld
mkdir -p package/custom
cp -r ../maofan/packages/{luci-theme-maofan,luci-app-maofan,maofan-data,maofan-stun} package/custom/
echo "src-link helloworld $base/helloworld" >> feeds.conf.default
./scripts/feeds update -a
sed -i 's/+luci-theme-bootstrap/+luci-theme-maofan/g' feeds/luci/collections/luci-light/Makefile
./scripts/feeds install -a
mkdir -p files/etc/uci-defaults
install -m755 ../defaults files/etc/uci-defaults/zzzz-sg350h
cp ../sg350h.config .config
make defconfig
if grep -qx CONFIG_RUBY_ENABLE_YJIT=y .config; then
  echo "::error::Ruby YJIT unexpectedly requires rust/host"
  exit 1
fi
cp .config ../result/build.config
cp feeds.conf.default ../result/
python3 ../test_themes.py
if grep -E '^CONFIG_PACKAGE_luci-theme-.*=y$' .config | grep -vx 'CONFIG_PACKAGE_luci-theme-maofan=y'; then
  echo "::error::Unexpected theme in final configuration"
  exit 1
fi
missing=0
while read -r line; do
  if ! grep -Fxq "$line" .config; then
    echo "::error::Missing $line"
    missing=1
  fi
done < <(grep '=y$' ../sg350h.config)
exit "$missing"
