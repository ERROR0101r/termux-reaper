#!/bin/bash

cd /storage/emulated/0/apis/0packeges/termux-reaper

ls debs/*.deb 2>/dev/null | xargs -n1 basename | sed 's/\.deb$//' > packages-list.txt

cat > packages.json << 'JSON'
{
  "last_updated": "TIMESTAMP",
  "packages": []
}
JSON

PACKAGES=$(ls debs/*.deb 2>/dev/null | xargs -n1 basename | sed 's/\.deb$//' | jq -R . | jq -s .)
sed -i "s/\"packages\": \[\]/\"packages\": $PACKAGES/" packages.json
sed -i "s/TIMESTAMP/$(date -Iseconds)/" packages.json

echo "✅ packages.json updated"
