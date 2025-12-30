#!/usr/bin/env bash
set -e

APP_NAME=ghost-mirror-pro
VERSION=$(cat VERSION)

echo "▶ Building $APP_NAME v$VERSION"

rm -rf build dist
mkdir -p build

echo "▶ Building standalone binary"
pyinstaller --clean --onefile --name $APP_NAME   --collect-submodules gui   --collect-submodules core   main.py

echo "▶ Building .deb"
mkdir -p build/deb/DEBIAN build/deb/usr/bin
cp dist/$APP_NAME build/deb/usr/bin/
sed "s/{{VERSION}}/$VERSION/g" packaging/deb/control > build/deb/DEBIAN/control
dpkg-deb --build build/deb build/ghost-mirror-pro.deb

echo "▶ Build complete"
