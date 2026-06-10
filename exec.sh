#!/bin/bash

NOTES_DIR="stickynotes"

# ----------------------------
# show mode
# ----------------------------
if [ "$1" = "-s" ]; then

    # path指定あり
    if [ -n "$2" ]; then
        TARGET="$2/$NOTES_DIR"

    # path指定なし
    else
        TARGET="./$NOTES_DIR"
    fi

    if [ -d "$TARGET" ]; then
        echo "=== Notes in $TARGET ==="
        ls "$TARGET"/ 2>/dev/null
    else
        echo "stickynotes directory not found"
    fi

    exit 0
fi

# ----------------------------
# search mode
# ----------------------------
if [ "$1" = "-l" ]; then

    if [ -z "$2" ]; then
        echo "Usage: $0 -l keyword"
        exit 1
    fi

    KEYWORD="$2"

    if [ ! -d "$NOTES_DIR" ]; then
        echo "stickynotes directory not found"
        exit 1
    fi

    echo "=== Matching files ==="

    find "$NOTES_DIR" -type f -name "*.txt" | while read -r file
    do
        if grep -qi "$KEYWORD" "$file"; then
            echo "$file"
        fi
    done

    exit 0
fi

# ----------------------------
# delete mode
# ----------------------------
if [ "$1" = "-d" ]; then
    if [ -z "$2" ]; then
        echo "Usage: $0 -d filename"
        exit 1
    fi 

    DELFILE="$NOTES_DIR/$2.txt"
    
    if [ -f "$DELFILE" ]; then
        rm "$DELFILE"
        echo "Deleted: $DELFILE"
    else
        echo "File not found: $DELFILE"
    fi

    exit 0

fi

# ----------------------------
# normal memo mode
# ----------------------------
if [ -z "$1" ]; then
    echo "Usage:"
    echo "  $0 filename"
    echo "  $0 -s [path]"
    echo "  $0 -l keyword"
    echo "  $0 -d filename"
    exit 1
fi

mkdir -p "$NOTES_DIR"

FILE="$NOTES_DIR/$1.txt"

{
    echo
    echo "# $(date '+%Y-%m-%d %H:%M')"
    echo
} >> "$FILE"

vim + "$FILE"
