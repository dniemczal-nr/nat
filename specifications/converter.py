import os
import re
import fitz  # PyMuPDF
import pymupdf4llm
import pathlib

def remove_extension(filename):
    """
    Removes the file extension from a given filename.

    Args:
    filename (str): The name of the file including the extension.

    Returns:
    str: The filename without the extension. If no extension is found, returns the original filename.
    """
    dot_index = filename.rfind('.')
    if dot_index == -1:
        return filename  # No extension found
    return filename[:dot_index]

def process_pdfs(source_directory, target_directory):
    """
    Processes PDF and DOCX files from the source directory, converts them to markdown format,
    and saves them in the target directory while preserving the directory structure.

    Args:
        source_directory (str): The directory containing the source PDF and DOCX files.
        target_directory (str): The directory where the processed markdown files will be saved.
    """
    for root, _, files in os.walk(source_directory):
        for file in files:
            if file.lower().endswith('.pdf'):
                srcdoc_path = os.path.join(root, file)
                print(f"Processing {srcdoc_path}...")

                # Construct the relative path to reproduce the directory structure
                relative_path = os.path.relpath(root, source_directory)
                relative_target_dir = os.path.join(target_directory, relative_path)

                # Create the target directory structure
                os.makedirs(relative_target_dir, exist_ok=True)

                # Create a subfolder for the current PDF file (without extension)
                file_basename = os.path.splitext(file)[0]
                doc_target_directory = os.path.join(relative_target_dir)
                os.makedirs(doc_target_directory, exist_ok=True)

                # Sets the target filename and path
                file_safe_title = re.sub(r'[\\/*?:"<>|]', "_", remove_extension(file_basename))
                md_filename = f"{file_safe_title}.md"
                md_path = os.path.join(doc_target_directory, md_filename)

                # loads the source document and extracts text within the margins
                srcdoc = fitz.open(srcdoc_path)
                hdr_info = pymupdf4llm.IdentifyHeaders(srcdoc)  # perform a one-time scan of font sizes
                mdtext = ""
                for page in srcdoc:
                    rect = page.rect  # the page rectangle
                    if rect.width > rect.height:  # do some computations for margins
                        margins = (0, 60, 0, 80)  # landscape values
                    else:
                        margins = (0, 90, 0, 100)  # portrait values
                    mdtext += pymupdf4llm.to_markdown(srcdoc, pages=[page.number], margins=margins, hdr_info=hdr_info)


                # Saves it to markdown format
                pathlib.Path(md_path).write_bytes(mdtext.encode())

                print(f"Processed {srcdoc_path} and saved to {md_path}")

if __name__ == "__main__":

    source_directory  = 'pdf'
    target_directory = 'md'
    process_pdfs(source_directory, target_directory)