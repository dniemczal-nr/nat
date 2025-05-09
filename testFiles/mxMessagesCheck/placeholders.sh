#!/bin/bash

# Define the directory containing the XML files
directory_path="."

# Iterate over each XML file in the directory
find "$directory_path" -type f -name "*.xml" | while IFS= read -r file; do
    # Use sed with a regex to replace _number with _abafgsuya
    sed -i '' -E 's/_([0-9]+)<\//_abafgsuya<\//g' "$file"
done

echo "Replacement complete."