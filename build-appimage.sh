#!/bin/bash
set -e

APP_NAME="Argen_Code"
VERSION="0.2.3"
APP_DIR="AppDir"

echo "==> Construyendo AppImage para Argen Code..."

rm -rf "$APP_DIR" "${APP_NAME}-${VERSION}-x86_64.AppImage" squasfs-root

mkdir -p "$APP_DIR/usr/bin"
mkdir -p "$APP_DIR/usr/share/applications"
mkdir -p "$APP_DIR/usr/share/icons/hicolor/scalable/apps"

if [ -f "argent-code.py" ]; then
    cp "argent-code.py" "$APP_DIR/usr/bin/argen-code"
elif [ -f "argen-code.py" ]; then
    cp "argen-code.py" "$APP_DIR/usr/bin/argen-code"
elif [ -f "argen-code" ]; then
    cp "argen-code" "$APP_DIR/usr/bin/argen-code"
fi
chmod +x "$APP_DIR/usr/bin/argen-code"

if [ -f "argen-code.svg" ]; then
    cp "argen-code.svg" "$APP_DIR/usr/share/icons/hicolor/scalable/apps/argen-code.svg"
    cp "argen-code.svg" "$APP_DIR/argen-code.svg"
    cp "argen-code.svg" "$APP_DIR/.DirIcon"
fi

cat << EOF > "$APP_DIR/argen-code.desktop"
[Desktop Entry]
Name=Argen Code
Comment=Editor de código para Open Argentos
Exec=argen-code
Icon=argen-code
Terminal=false
Type=Application
Categories=Development;TextEditor;IDE;
StartupWMClass=org.openargentos.argencode
EOF

cat << 'EOF' > "$APP_DIR/AppRun"
#!/bin/bash
HERE="$(dirname "$(readlink -f "${0}")")"
export PATH="${HERE}/usr/bin:${PATH}"
export XDG_DATA_DIRS="${HERE}/usr/share:${XDG_DATA_DIRS:-/usr/share}"
exec "${HERE}/usr/bin/argen-code" "$@"
EOF
chmod +x "$APP_DIR/AppRun"

APPIMAGETOOL="./appimagetool-x86_64.AppImage"
if [ ! -f "$APPIMAGETOOL" ]; then
    echo "--> Descargando appimagetool..."
    wget -q "https://github.com/AppImage/AppImageKit/releases/download/13/appimagetool-x86_64.AppImage" -O "$APPIMAGETOOL"
    chmod +x "$APPIMAGETOOL"
fi

# Extraer appimagetool para evitar problemas con FUSE/mount
if [ ! -d "squashfs-root" ]; then
    "$APPIMAGETOOL" --appimage-extract > /dev/null 2>&1
fi

echo "--> Generando archivo .AppImage..."
ARCH=x86_64 ./squashfs-root/AppRun "$APP_DIR" "${APP_NAME}-${VERSION}-x86_64.AppImage"

rm -rf squashfs-root

echo "==> ¡AppImage generada con éxito!"
ls -lh "${APP_NAME}-${VERSION}-x86_64.AppImage"