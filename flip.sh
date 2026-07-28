#!/bin/bash

TARGET=$1

##if [[ "$TARGET" != "N1" && "$TARGET" != "N2" ]]; then
  ##echo "Usage: ./flip.sh N1 | N2"
  ##exit 1
##fi

ln -sfn $TARGET N

echo "✅ Switched to $TARGET"

# reload nginx (no downtime)
docker exec web nginx -s reload:
