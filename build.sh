#!/bin/bash
cd "$(dirname "$0")" &&
flutter build linux &&
cp -r -v build/linux/x64/release/bundle/* fein/usr/lib/fein/ &&
dpkg-deb --build fein
