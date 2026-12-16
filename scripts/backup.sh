
#!/bin/bash

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

SOURCE="/var/www/html"
DEST="$PROJECT_DIR/backups"

DATE=$(date "+%Y-%m-%d_%H-%M-%S")

mkdir -p "$DEST"

if [ ! -d "$SOURCE" ]; then
    echo "ERROR: Website directory does not exist!"
    exit 1
fi

if tar -czf "$DEST/website-$DATE.tar.gz" \
    -C /var/www html; then

    echo "Backup completed successfully!"
    echo "Backup: website-$DATE.tar.gz"

else
    echo "ERROR: Backup failed!"
    exit 1
fi
