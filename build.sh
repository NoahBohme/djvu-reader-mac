#!/bin/bash
# Builds "build/DjVu Reader.app" — a self-contained app (djvulibre is bundled inside).
set -euo pipefail
cd "$(dirname "$0")"
DJ="$(brew --prefix djvulibre)"
[ -f "$DJ/include/libdjvu/ddjvuapi.h" ] || { echo "Run: brew install djvulibre"; exit 1; }

APP="build/DjVu Reader.app"
BIN="$APP/Contents/MacOS/DjVuReader"
FW="$APP/Contents/Frameworks"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$FW" "$APP/Contents/Resources"

swiftc -O -swift-version 5 -target arm64-apple-macos26.0 -module-name DjVuReader \
  -I Sources/CDjVu -Xcc -I"$DJ/include" -L"$DJ/lib" \
  Sources/App/*.swift -o "$BIN"

cp Info.plist "$APP/Contents/Info.plist"

if [ ! -f build/AppIcon.icns ]; then
  rm -rf build/AppIcon.iconset
  swift make_icon.swift build/AppIcon.iconset
  iconutil -c icns build/AppIcon.iconset -o build/AppIcon.icns
fi
cp build/AppIcon.icns "$APP/Contents/Resources/AppIcon.icns"

# Copy Homebrew dylibs into the bundle and point everything at @rpath.
queue=("$BIN")
while ((${#queue[@]})); do
  f="${queue[0]}"; queue=("${queue[@]:1}")
  for dep in $(otool -L "$f" | tail -n +2 | awk '{print $1}' | grep -E '^/(opt/homebrew|usr/local)/' || true); do
    base="$(basename "$dep")"
    if [ ! -f "$FW/$base" ]; then
      cp "$dep" "$FW/$base"; chmod u+w "$FW/$base"
      install_name_tool -id "@rpath/$base" "$FW/$base" 2>/dev/null
      queue+=("$FW/$base")
    fi
    install_name_tool -change "$dep" "@rpath/$base" "$f" 2>/dev/null
  done
done
install_name_tool -add_rpath "@executable_path/../Frameworks" "$BIN" 2>/dev/null

for lib in "$FW"/*.dylib; do codesign --force -s - "$lib"; done
codesign --force -s - "$APP"
echo "Built: $(pwd)/$APP"
