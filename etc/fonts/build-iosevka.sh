#!/bin/sh
# [[id:20261126T204837.037688][build-iosevka.sh:1]]
# etc/fonts/build-iosevka.sh: build Iosevka Term Slab Narrow from Iosevka's
# sources with private-build-plans.toml, beside this script, and pack the
# six TTFs as font-iosevka-term-slab-narrow-VERSION.tar.xz in the current
# directory, byte for byte the same from the same TTFs; then print its
# hash.  Needs the network (Iosevka's sources, npm's packages); works in
# ~/.cache/iosevka-build.
set -eu
version=34.9.2
fonts=$(cd "$(dirname "$0")" && pwd)
out=$(pwd)
work=${XDG_CACHE_HOME:-$HOME/.cache}/iosevka-build
mkdir -p "$work"
cd "$work"
if [ ! -d "Iosevka-$version" ]; then
    curl -fsSL "https://github.com/be5invis/Iosevka/archive/refs/tags/v$version.tar.gz" |
        tar xz
fi
cd "Iosevka-$version"
cp "$fonts/private-build-plans.toml" .
rm -rf dist/IosevkaTermSlabNarrow
guix shell node@24 ttfautohint -- sh -c \
    'npm ci --no-audit --no-fund && npm run build -- ttf::IosevkaTermSlabNarrow --jCmd=6'
name=iosevka-term-slab-narrow-$version
rm -rf "${work:?}/$name"
mkdir "$work/$name"
cp dist/IosevkaTermSlabNarrow/TTF/*.ttf "$work/$name/"
tar -C "$work" --sort=name --mtime=@1 --owner=0 --group=0 --numeric-owner \
    --mode=a+rX,u+w,go-w --format=gnu -cf - "$name" |
    xz -9 -T1 > "$out/font-$name.tar.xz"
guix hash "$out/font-$name.tar.xz"
# build-iosevka.sh:1 ends here
