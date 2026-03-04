#!/bin/bash

# Usage: ./replace_word.sh old_word new_word filename

OLD_WORD="$1"
NEW_WORD="$2"
FILE="$3"

if [ -z "$OLD_WORD" ] || [ -z "$NEW_WORD" ] || [ -z "$FILE" ]; then
    echo "Usage: $0 old_word new_word filename"
    exit 1
fi

echo "Replacing '$OLD_WORD' with '$NEW_WORD' in $FILE"

sed -i.bak "s/${OLD_WORD}/${NEW_WORD}/g" "$FILE"
