import sys
import os
import re

def sanitize_filename(filename):
    """
    Sanitize a filename to prevent illegal characters and path traversal.
    """
    return re.sub(r'[^a-zA-Z0-9_\-]', '_', filename)

def split_markdown_file(filename, header_level):
    """
    Splits a markdown file into multiple files based on the specified header level.

    Args:
    - filename: The path to the markdown file to split.
    - header_level: The header level to split by (e.g., 1 for h1, 2 for h2, etc.).
    """

    # Read the content of the markdown file
    with open(filename, 'r', encoding='utf-8') as file:
        content = file.readlines()

    # Define the header prefix based on the level
    header_prefix = '#' * header_level

    # Initialize variables
    subfile_content = []
    current_header = None

    # Create output directory
    output_dir = "output"
    os.makedirs(output_dir, exist_ok=True)

    # Iterate over each line in the file
    for line in content:
        # Check if the line is a header of the desired level
        if line.startswith(header_prefix + ' '):
            # If this is a new header and there's existing content, save the current subfile
            if current_header is not None and subfile_content:
                # Sanitize subfile name
                sanitized_name = sanitize_filename(current_header.strip('#').strip().replace(' ', '_'))
                subfile_name = os.path.join(output_dir, f"{sanitized_name}.md")
                # Write the subfile
                with open(subfile_name, 'w', encoding='utf-8') as subfile:
                    subfile.writelines(subfile_content)
                # Clear the subfile content
                subfile_content = []

            # Update the current header
            current_header = line.strip()

        # Add the line to the current subfile content
        subfile_content.append(line)

    # Save the last subfile if there's remaining content
    if current_header is not None and subfile_content:
        sanitized_name = sanitize_filename(current_header.strip('#').strip().replace(' ', '_'))
        subfile_name = os.path.join(output_dir, f"{sanitized_name}.md")
        with open(subfile_name, 'w', encoding='utf-8') as subfile:
            subfile.writelines(subfile_content)

def main():
    if len(sys.argv) != 3:
        print("Usage: python split_markdown.py <filename> <header_level>")
        sys.exit(1)

    filename = sys.argv[1]
    try:
        header_level = int(sys.argv[2])
    except ValueError:
        print("Header level must be an integer (e.g., 1 for h1, 2 for h2, etc.).")
        sys.exit(1)

    if header_level < 1:
        print("Header level must be at least 1.")
        sys.exit(1)

    split_markdown_file(filename, header_level)

if __name__ == '__main__':
    main()