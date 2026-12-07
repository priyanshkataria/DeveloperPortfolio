
#!/bin/bash

# Author: Priyansh Kataria

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

source_folder="$1"

if [ ! -d "$source_folder" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$backup_dir"

timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
backup_file="$backup_dir/backup_$timestamp.tar.gz"

if tar -czf "$backup_file" -C "$(dirname "$source_folder")" "$(basename "$source_folder")"; then

    size=$(du -h "$backup_file" | awk '{print $1}')

    echo "Backup created successfully!"
    echo "Backup File: $backup_file"
    echo "Backup Size: $size"

    echo "$timestamp - SUCCESS - $backup_file - $size" >> "$backup_dir/backup.log"

else
    rm -f "$backup_file"
    echo "$timestamp - FAILED - $source_folder" >> "$backup_dir/backup.log"
    echo "Error: Backup failed."
    exit 1
fi
