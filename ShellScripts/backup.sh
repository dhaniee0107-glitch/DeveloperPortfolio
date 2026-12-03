#!/usr/bin/env bash
# Author: Dhani Singh
set -eu

if [[ $# -ne 1 ]]; then
    printf 'Usage: ./backup.sh <folder>\n' >&2
    exit 2
fi
if [[ ! -d "$1" ]]; then
    printf 'Error: folder does not exist: %s\n' "$1" >&2
    exit 2
fi

source_dir=$(realpath -- "$1")
backup_dir=$(realpath -m -- "$HOME/DeveloperPortfolio_Backups")
if [[ "$source_dir" == / || "$backup_dir/" == "$source_dir/"* ]]; then
    printf 'Error: source contains the backup destination.\n' >&2
    exit 2
fi

mkdir -p -- "$backup_dir"
timestamp=$(date +%Y-%m-%d_%H-%M-%S)
archive_name="backup_$timestamp.tar.gz"
temporary=$(mktemp -- "$backup_dir/.backup.XXXXXXXX")
trap 'rm -f -- "$temporary"' EXIT

if ! tar --exclude=.git -czf "$temporary" -C "$(dirname -- "$source_dir")" -- "$(basename -- "$source_dir")" ||
   ! ln -T -- "$temporary" "$backup_dir/$archive_name"; then
    printf '%s FAILURE %s\n' "$timestamp" "$archive_name" >> "$backup_dir/backup.log"
    exit 1
fi

size=$(stat -c %s -- "$backup_dir/$archive_name")
printf '%s SUCCESS %s (%s bytes)\n' "$timestamp" "$archive_name" "$size" >> "$backup_dir/backup.log"
printf 'Success: %s (%s bytes)\n' "$archive_name" "$size"
