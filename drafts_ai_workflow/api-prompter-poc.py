import argparse
import glob
import importlib
import json
import os
import re
import time
from pathlib import Path
from typing import Any

import requests

try:
    YAML_LIB = importlib.import_module("yaml")
except ModuleNotFoundError:
    YAML_LIB = None


def read_text(path: Path, encoding: str = "utf-8") -> str:
    return path.read_text(encoding=encoding)


def ensure_dir(path: Path) -> None:
    path.mkdir(parents=True, exist_ok=True)


def resolve_path(base_dir: Path, configured_path: str) -> Path:
    candidate = Path(configured_path)
    if candidate.is_absolute():
        return candidate
    return (base_dir / candidate).resolve()


def load_yaml_file(path: Path) -> dict[str, Any]:
    if YAML_LIB is None:
        raise RuntimeError("Missing dependency 'PyYAML'. Install requirements.txt first.")
    loaded = YAML_LIB.safe_load(path.read_text(encoding="utf-8"))
    return loaded or {}


def merge_api_config(config: dict[str, Any], base_dir: Path) -> dict[str, Any]:
    raw_api_cfg = config.get("api") or {}
    if not isinstance(raw_api_cfg, dict):
        raise ValueError("Workflow 'api' section must be a mapping when present.")
    api_cfg = dict(raw_api_cfg)
    config_file = config.get("api_config_file") or api_cfg.get("config_file")
    if not config_file:
        config["api"] = api_cfg
        return api_cfg

    api_file_path = resolve_path(base_dir, config_file)
    file_cfg = load_yaml_file(api_file_path)
    if "api" in file_cfg:
        file_api = file_cfg["api"]
        if isinstance(file_api, dict):
            file_cfg = file_api
        else:
            file_cfg = {}

    if not isinstance(file_cfg, dict):
        raise ValueError(f"API config file must contain a mapping: {api_file_path}")
    
    # Values in the workflow file win over file defaults when both are present.
    merged = {**file_cfg, **api_cfg}
    config["api"] = merged
    return merged


def iter_files(base_dir: Path, patterns: list[str]) -> list[Path]:
    paths: list[Path] = []
    for pattern in patterns:
        if any(token in pattern for token in ["*", "?", "["]):
            expanded = glob.glob(str(base_dir / pattern))
            paths.extend(Path(item).resolve() for item in expanded)
        else:
            paths.append(resolve_path(base_dir, pattern))
    return sorted(dict.fromkeys(paths))


def stream_chat_completion(
    endpoint_url: str,
    api_key: str,
    model: str,
    question: str,
    timeout_seconds: int,
) -> str:
    headers = {
        "Content-Type": "application/json",
    }
    if api_key:
        headers["api-key"] = api_key

    payload = {
        "model": model,
        "messages": [{"role": "user", "content": question}],
        "stream": True,
    }

    response = requests.post(
        endpoint_url,
        headers=headers,
        json=payload,
        stream=True,
        timeout=timeout_seconds,
    )
    response.raise_for_status()

    full_response = ""
    for line in response.iter_lines():
        if not line:
            continue
        raw = line.decode("utf-8").strip()
        if not raw.startswith("data: "):
            continue
        chunk = raw[len("data: ") :]
        if chunk == "[DONE]":
            break
        try:
            chunk_data = json.loads(chunk)
        except json.JSONDecodeError:
            continue
        for choice in chunk_data.get("choices", []):
            delta = choice.get("delta", {})
            if "content" in delta:
                full_response += delta["content"]
    return full_response


def build_question(
    parts: list[dict[str, Any]],
    base_dir: Path,
    context: dict[str, str],
    encoding: str,
) -> str:
    rendered: list[str] = []
    for part in parts:
        if "text" in part:
            rendered.append(part["text"])
        elif "file" in part:
            rendered.append(read_text(resolve_path(base_dir, part["file"]), encoding=encoding))
        elif "context" in part:
            rendered.append(context.get(part["context"], ""))
        else:
            raise ValueError(f"Unknown prompt part: {part}")
    return "".join(rendered)


def save_output(output: str, save_cfg: dict[str, Any], base_dir: Path, context: dict[str, str]) -> Path:
    output_dir = resolve_path(base_dir, save_cfg.get("output_dir", "./output"))
    ensure_dir(output_dir)

    mode = save_cfg.get("mode", "template")
    if mode == "per_input":
        filename = f"{context['input_file_name']}{save_cfg.get('suffix', '_output.txt')}"
    elif mode == "template":
        template = save_cfg["template"]
        filename = template.format(**context)
    else:
        raise ValueError(f"Unsupported save mode: {mode}")

    target = output_dir / filename
    target.write_text(output, encoding=save_cfg.get("encoding", "utf-8"))
    return target


def save_debug(
    question: str,
    context: dict[str, str],
    base_dir: Path,
    output_dir: Path,
) -> Path:
    """Save debug information about the request payload and context."""
    ensure_dir(output_dir)
    
    # Build debug filename based on input
    input_file_name = context.get("input_file_name", context.get("source_output_file", "unknown"))
    if "/" in input_file_name:
        input_file_name = Path(input_file_name).name
    debug_filename = f"{Path(input_file_name).stem}.debug"
    
    debug_file = output_dir / debug_filename
    
    # Build debug content
    debug_content = "=== DEBUG INFO ===\n"
    debug_content += f"Timestamp: {time.strftime('%Y-%m-%d %H:%M:%S')}\n"
    debug_content += "\n=== CONTEXT ===\n"
    for key, value in sorted(context.items()):
        # Truncate long values for readability
        if len(str(value)) > 500:
            debug_content += f"{key}: {str(value)[:500]}...\n"
        else:
            debug_content += f"{key}: {value}\n"
    debug_content += "\n=== QUESTION/PAYLOAD ===\n"
    debug_content += question
    debug_content += "\n"
    
    debug_file.write_text(debug_content, encoding="utf-8")
    return debug_file


def execute_with_retry(
    endpoint_url: str,
    api_key: str,
    model: str,
    question: str,
    max_retries: int,
    retry_delay: int,
    timeout_seconds: int,
) -> str:
    last_error: Exception | None = None
    for attempt in range(1, max_retries + 1):
        try:
            return stream_chat_completion(endpoint_url, api_key, model, question, timeout_seconds)
        except Exception as exc:  # noqa: BLE001
            last_error = exc
            if attempt < max_retries:
                print(f"Request failed (attempt {attempt}/{max_retries}): {exc}")
                print(f"Retrying in {retry_delay} seconds...")
                time.sleep(retry_delay)
    raise RuntimeError(f"Request failed after {max_retries} attempts: {last_error}")


def process_step(
    step: dict[str, Any],
    config: dict[str, Any],
    base_dir: Path,
    step_outputs: dict[str, list[Path]],
    debug: bool = False,
) -> list[Path]:
    defaults = config.get("defaults", {})
    api_cfg = config["api"]

    endpoint_url = api_cfg.get("endpoint_url")
    if not endpoint_url:
        base_url = api_cfg.get("base_url", "").rstrip("/")
        endpoint_path = api_cfg.get("endpoint_path", "/chat/completions")
        endpoint_url = f"{base_url}{endpoint_path}"
    if not endpoint_url:
        raise ValueError("API endpoint is empty. Set api.endpoint_url or api.base_url in config.")

    api_key = api_cfg.get("api_key", "")
    if not api_key:
        api_key = os.getenv(api_cfg.get("api_key_env", ""), "")
    model = step.get("model", api_cfg.get("model", "gpt-4"))
    timeout_seconds = int(step.get("timeout_seconds", defaults.get("timeout_seconds", 120)))
    max_retries = int(step.get("max_retries", defaults.get("max_retries", 3)))
    retry_delay = int(step.get("retry_delay_seconds", defaults.get("retry_delay_seconds", 10)))
    encoding = step.get("encoding", defaults.get("encoding", "utf-8"))

    iterate = step["iterate"]
    generated_outputs: list[Path] = []
    
    # Determine debug output directory
    debug_output_dir = None
    if debug:
        output_dir = resolve_path(base_dir, step["save"].get("output_dir", "./output"))
        debug_output_dir = output_dir.parent / f"{output_dir.name}_debug"

    if iterate["type"] == "files":
        files = iter_files(base_dir, iterate.get("files", []))
        for source_file in files:
            source_text = read_text(source_file, encoding=encoding)
            context = {
                "input_file": str(source_file),
                "input_file_name": source_file.name,
                "input_stem": source_file.stem,
                "input_content": source_text,
            }
            question = build_question(step["prompt_parts"], base_dir, context, encoding)
            
            if debug:
                debug_file = save_debug(question, context, base_dir, debug_output_dir)
                print(f"[{step['id']}] wrote debug to {debug_file}")
            
            output = execute_with_retry(
                endpoint_url,
                api_key,
                model,
                question,
                max_retries,
                retry_delay,
                timeout_seconds,
            )
            saved = save_output(output, step["save"], base_dir, context)
            generated_outputs.append(saved)
            print(f"[{step['id']}] wrote {saved}")

    elif iterate["type"] == "lines":
        from_step = iterate["from_step"]
        source_outputs = step_outputs.get(from_step, [])
        regex = iterate.get("extract_regex")
        compiled = re.compile(regex) if regex else None

        for source_file in source_outputs:
            for raw_line in read_text(source_file, encoding=encoding).splitlines():
                line = raw_line.strip()
                if not line:
                    continue

                match = compiled.search(line) if compiled else None
                if compiled and not match:
                    continue

                context = {
                    "source_output_file": str(source_file),
                    "line": line,
                    "match": match.group(0) if match else "",
                }
                if match:
                    for idx, value in enumerate(match.groups(), start=1):
                        context[f"match_{idx}"] = value

                question = build_question(step["prompt_parts"], base_dir, context, encoding)
                
                if debug:
                    debug_file = save_debug(question, context, base_dir, debug_output_dir)
                    print(f"[{step['id']}] wrote debug to {debug_file}")
                
                output = execute_with_retry(
                    endpoint_url,
                    api_key,
                    model,
                    question,
                    max_retries,
                    retry_delay,
                    timeout_seconds,
                )
                saved = save_output(output, step["save"], base_dir, context)
                generated_outputs.append(saved)
                print(f"[{step['id']}] wrote {saved}")
    else:
        raise ValueError(f"Unsupported iterate type: {iterate['type']}")

    return generated_outputs


def run_workflow(config_path: Path, debug: bool = False) -> None:
    if YAML_LIB is None:
        raise RuntimeError("Missing dependency 'PyYAML'. Install requirements.txt first.")
    config = load_yaml_file(config_path)
    base_dir = config_path.parent
    merge_api_config(config, base_dir)

    if "api" not in config:
        raise ValueError("Missing 'api' section in workflow config.")

    step_outputs: dict[str, list[Path]] = {}
    for step in config.get("steps", []):
        outputs = process_step(step, config, base_dir, step_outputs, debug=debug)
        step_outputs[step["id"]] = outputs


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Run YAML-driven AI prompt workflow")
    parser.add_argument(
        "--config",
        default="workflow.example.yaml",
        help="Path to workflow YAML file (default: workflow.example.yaml)",
    )
    parser.add_argument(
        "--debug",
        action="store_true",
        help="Enable debug mode: dump request payload and context to .debug files",
    )
    return parser.parse_args()


if __name__ == "__main__":
    args = parse_args()
    run_workflow(resolve_path(Path.cwd(), args.config), debug=args.debug)
