#!/bin/bash

set -euo pipefail

# Check whether an album directory was provided
if [[ $# -ne 1 ]]; then
    echo "Usage: $0 <album-directory>"
    exit 1
fi

# Navigate to the selected album
cd -- "$1"

# Find all FLAC files
shopt -s nullglob
files=(./*.flac)

if [[ ${#files[@]} -eq 0 ]]; then
    echo "Error: No FLAC files found."
    exit 1
fi

# Collect unique artist credits
metadata=$(metaflac --no-filename --show-tag=ARTIST "${files[@]}")

if [[ -z "$metadata" ]]; then
    echo "Error: No artist metadata found."
    exit 1
fi

mapfile -t artists < <(
    printf '%s\n' "$metadata" |
    sort -u |
    sed 's/^ARTIST=/ALBUMARTIST=/'
)

# Prepare album artist tags
tags=()

for artist in "${artists[@]}"; do
    tags+=("--set-tag=$artist")
done

# Display a summary
echo "Album directory: $(pwd)"
echo "FLAC files: ${#files[@]}"
echo "Unique artist credits: ${#artists[@]}"
printf '%s\n' "${artists[@]}"

# Request confirmation
read -r -p "Replace album artist tags? (y/n): " answer

if [[ "$answer" != "y" ]]; then
    echo "Operation cancelled."
    exit 0
fi

# Update album artist metadata
if metaflac --remove-tag=ALBUMARTIST "${tags[@]}" "${files[@]}"; then
    echo "Album artist metadata updated successfully."
else
    echo "Error: Update failed. Some files may have changed."
    exit 1
fi
