# Test Data Generator Assistant (YAML Workflow)

## Overview

This folder contains a YAML-driven workflow runner for AI prompt orchestration.
Instead of hardcoding prompt order and output rules in Python, you define them in
`workflow.example.yaml` (or your own YAML file).

The runner supports:
- selecting which files to process
- composing prompts from file snippets + dynamic context
- extracting values from previous step outputs (for chaining)
- retrying API calls
- saving outputs with template-based naming

## Files

- `api-prompter-poc.py`: workflow runner entrypoint
- `workflow.example.yaml`: example config equivalent to the old PoC flow
- `api-config.example.yaml`: committable API settings template
- `api-config.local.yaml`: local API settings file (gitignored)
- `resources/common_resources/*`: shared prompt attachments
- `resources/checks/*`: check files used as inputs

## Install

```bash
python3 -m pip install -r requirements.txt
```

## Configure

1. Copy `workflow.example.yaml` to your own config file (for example `workflow.yaml`).
2. Copy `api-config.example.yaml` to `api-config.local.yaml` and fill your values.
3. In your workflow YAML, point `api_config_file` to `api-config.local.yaml`.
4. Optionally set per-workflow overrides in `api`.

You can provide credentials in either way:
- `api_key_env` (recommended) and export env var value
- `api_key` directly in `api-config.local.yaml`

Example:

```bash
export WORKBENCH_API_KEY="<your-key>"
```

## Run

```bash
python3 api-prompter-poc.py --config workflow.example.yaml
```

## YAML model (quick reference)

- `api_config_file`: optional path to external YAML with endpoint/model/key settings
- `api`: optional inline overrides (values here override external file values)
- `defaults`: retries, delays, timeout, encoding
- `steps`: ordered workflow stages
  - `iterate.type: files`: loop through listed files/globs
  - `iterate.type: lines`: loop through lines from previous step outputs
  - `iterate.extract_regex`: optional regex capture for line processing
  - `prompt_parts`: mix of:
	- `file: path`
	- `text: "..."`
	- `context: key` (for dynamic values)
  - `save`:
	- `mode: per_input` with `suffix`, or
	- `mode: template` with `template` (example: `{match_1}_output.txt`)

## Context keys available in templates/prompts

For `iterate.type: files`:
- `input_file`
- `input_file_name`
- `input_stem`
- `input_content`

For `iterate.type: lines`:
- `source_output_file`
- `line`
- `match`
- `match_1`, `match_2`, ... (capture groups from `extract_regex`)
