# Log Checks Tests Modification Plan

## Goal
Modify sanity tests to ignore specific expected errors in logs while maintaining checks for critical errors.

## Error Patterns to Ignore

```bash
# Timeouts
"correlated response timeout"

# WLM Import Errors
"CSVListImport"
"ListLogicFacadeImpl"
"WLMImportListHelper"
"ListLogicFacadeWrapper"
"ImportCustomListJob"
```

## Proposed Command Changes

### Current Command Structure
```gherkin
grep ERROR $PATH/logs/file.log
```

### New Command Structure
```gherkin
grep ERROR $PATH/logs/file.log | grep -v -E "correlated response timeout|CSVListImport|ListLogicFacadeImpl|WLMImportListHelper|ListLogicFacadeWrapper|ImportCustomListJob"
```

### Examples of Modifications for Different Log Types:

1. For RT/RT2 logs:
```gherkin
| RT | grep ERROR $RT_HOME/logs/application.log | grep -v -E "correlated response timeout" |
```

2. For WLM logs:
```gherkin
| BATCH | grep ERROR $BATCH_HOME/logs/wlm/applicationWLM.log | grep -v -E "CSVListImport|ListLogicFacadeImpl|WLMImportListHelper|ListLogicFacadeWrapper|ImportCustomListJob" |
```

## Implementation Steps

1. Create a new file with test commands in `testFiles/ispt3/sanity/application_checks/` directory
2. Modify `logChecks.feature` file to use new commands
3. Switch to Code mode for implementation
4. Verify changes by running tests

## Notes
- We maintain checking for DataIntegrityViolationException and ReportGeneration errors
- Ignore patterns are selected to exclude only known, expected errors
- Using grep -E allows for regular expressions and combining multiple patterns

## Code Mode Switch Proposal

After this plan is approved, we should switch to Code mode to implement changes in test files. Code mode will have the ability to edit .feature files and create new command files.