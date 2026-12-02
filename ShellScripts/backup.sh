
#!/bin/bash
# Author: Your Name

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist"
    exit 1
fi

DEST="$HOME/DeveloperPortfolio_Backups"

mkdir -p "$DEST"

TIME=$(date +%F_%H-%M-%S)
FILE="$DEST/backup_$TIME.tar.gz"

if tar -czf "$FILE" -C "$(dirname "$1")" "$(basename "$1")"; then
    SIZE=$(du -h "$FILE" | cut -f1)

    echo "Backup successful!"
    echo "Filename: $FILE"
    echo "Size: $SIZE"

    echo "$TIME Backup successful: $FILE" >> "$DEST/backup.log"
else
    echo "Backup failed!"
    exit 1
fi

#!/bin/bash
# Author: Prerna Kaushik
# Roll Number: 2601730384
# Date: 27 November 2026
# Purpose: Folder Backup Automation

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

if [ ! -d "$SOURCE" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"

tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"

if [ $? -eq 0 ]; then
    SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')
    echo "Backup created successfully!"
    echo "Filename: $BACKUP_FILE"
    echo "Size: $SIZE"
    echo "$TIMESTAMP - Backup successful: $BACKUP_FILE ($SIZE)" >> "$BACKUP_DIR/backup.log"
else
    echo "Backup failed."
    echo "$TIMESTAMP - Backup failed: $SOURCE" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
