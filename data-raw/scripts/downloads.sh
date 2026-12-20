#!/bin/bash

# Downloads necessary data to ingest into the genewalkR DB

set -euo pipefail

if [ "$#" -ne 2 ] || [ "$1" != "-t" ]; then
    echo "Usage: $0 -t <target_folder>"
    exit 1
fi

TARGET_FOLDER="$2"
OT_URL="https://ftp.ebi.ac.uk/pub/databases/opentargets/platform/26.12/output"

mkdir -p "$TARGET_FOLDER/targets"
mkdir -p "$TARGET_FOLDER/reactome"
mkdir -p "$TARGET_FOLDER/interactions"
mkdir -p "$TARGET_FOLDER/interaction_pairs"
mkdir -p "$TARGET_FOLDER/obo_files"

# the EBI server refuses connections now and then
WGET=(wget --no-verbose --tries=20 --waitretry=30 --retry-connrefused)

download_parquet_files() {
    local url="$1"
    local dest="$2"
    local files

    echo "Downloading from $url"
    files=$(curl -sSf --retry 20 --retry-delay 15 --retry-all-errors "$url" |
        grep -oE 'href="[^"]+.parquet"' | cut -d'"' -f2)

    # part names differ between releases, so leftovers would mix two releases
    rm -f "$dest"/*.parquet

    for file in $files; do
        echo "Downloading $file..."
        "${WGET[@]}" "${url}${file}" -O "$dest/$file"
    done
}

download_parquet_files "$OT_URL/target/" "$TARGET_FOLDER/targets"

download_parquet_files "$OT_URL/reactome/" "$TARGET_FOLDER/reactome"

download_parquet_files "$OT_URL/interaction_evidence/" "$TARGET_FOLDER/interactions"

# since 26.09 the participants live here, joined on interactionId
download_parquet_files "$OT_URL/interaction/" "$TARGET_FOLDER/interaction_pairs"

echo "Downloading GO obo file..."
"${WGET[@]}" "https://purl.obolibrary.org/obo/go.obo" -O "$TARGET_FOLDER/obo_files/go.obo"

echo "Done."
