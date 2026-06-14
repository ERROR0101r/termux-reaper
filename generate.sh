#!/bin/bash

DEBS_DIR="debs"
BINARY_DIR="dists/stable/main/binary-all"

mkdir -p $BINARY_DIR

rm -f $BINARY_DIR/Packages $BINARY_DIR/Packages.gz

for deb in $DEBS_DIR/*.deb; do
    if [ -f "$deb" ]; then
        echo "Processing: $(basename "$deb")"
        dpkg-deb -I "$deb" >> $BINARY_DIR/Packages
        echo "Filename: debs/$(basename "$deb")" >> $BINARY_DIR/Packages
        echo "Size: $(stat -c%s "$deb")" >> $BINARY_DIR/Packages
        echo "MD5sum: $(md5sum "$deb" | cut -d' ' -f1)" >> $BINARY_DIR/Packages
        echo "SHA256: $(sha256sum "$deb" | cut -d' ' -f1)" >> $BINARY_DIR/Packages
        echo "" >> $BINARY_DIR/Packages
    fi
done

gzip -c $BINARY_DIR/Packages > $BINARY_DIR/Packages.gz

cat > dists/stable/Release << 'RELEASE'
Origin: Termux Reaper
Label: Termux Reaper
Suite: stable
Codename: stable
Architectures: all
Components: main
Description: Termux Reaper Package Repository
RELEASE

echo ""
echo "✅ Repository generated!"
echo "📦 Total packages: $(ls -1 $DEBS_DIR/*.deb 2>/dev/null | wc -l)"
