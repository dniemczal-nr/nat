#!/usr/bin/env python3
import re
from pathlib import Path

HEADER = "#\tStatus Before the Action\tAction\tStatus After the Action\tAction Description\tMass Action\tKey Action\tReasons"
NUMBER_RE = re.compile(r"^(\d+)\.")


def split_workflow_file(source_path: Path) -> int:
    lines = source_path.read_text(encoding="utf-8").splitlines(keepends=True)
    out_dir = source_path.parent

    blocks = []
    current_block = []

    for line in lines:
        if line.startswith("#\t"):
            if current_block:
                blocks.append(current_block)
            current_block = [line]
            continue

        if current_block:
            current_block.append(line)

    if current_block:
        blocks.append(current_block)

    created = 0
    for block in blocks:
        if not block:
            continue

        # Find the first numbered line after the header (e.g., "34.")
        number = None
        for line in block[1:]:
            match = NUMBER_RE.match(line.lstrip())
            if match:
                number = match.group(1)
                break

        if number is None:
            continue

        target_path = out_dir / f"{number}.txt"
        target_path.write_text("".join(block), encoding="utf-8")
        created += 1

    return created


def main() -> None:
    source = Path(__file__).with_name("all.txt")
    if not source.exists():
        raise FileNotFoundError(f"Source file not found: {source}")

    created = split_workflow_file(source)
    print(f"Created/updated {created} files from {source.name}")


if __name__ == "__main__":
    main()

