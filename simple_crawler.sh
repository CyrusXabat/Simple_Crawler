#!/bin/bash

# Check for URL argument
if [ -z "$1" ]; then
    echo "Usage: $0 <URL>"
    exit 1
fi

# Starting URL
START_URL="$1"
VISITED_URLS="visited_urls.txt"
TMP_HTML="page.html"

# Initialize
> "$VISITED_URLS"
echo "Crawling: $START_URL"

# Download the initial page
curl -s "$START_URL" -o "$TMP_HTML"

# Extract href links
LINKS=$(grep -oP '(?<=href=")[^"]*' "$TMP_HTML" | grep -E '^http')

# Loop through the found links
for LINK in $LINKS; do
    if ! grep -Fxq "$LINK" "$VISITED_URLS"; then
        echo "Visiting: $LINK"
        echo "$LINK" >> "$VISITED_URLS"
        curl -s -I "$LINK" | head -n 1
    fi
done

# Cleanup
rm -f "$TMP_HTML"
