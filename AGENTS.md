# AGENTS.md

## What this repository is
- `REYL-beast` is a **test automation codebase** (no `src/main` app); product logic is exercised via UI/API/DB/remote-system tests in `src/test`.
- Core stack: Frameworkium + Cucumber + TestNG + Selenium, wired in `src/test/java/com/frameworkium/bdd/UITestRunner.java`.
- Tests are organized by business domains (CDD/ODD/IFS/Base Platform) with REYL-specific features under `src/test/resources/features/REYL`.

## Architecture and data flow (important first)
- Feature files (BDD) -> step defs in `com.netreveal.glue` -> page objects in `com.netreveal.pages*` and helpers in `com.netreveal.support*`.
- Shared scenario state is thread-scoped via `ScenarioDataContainer` (`src/test/java/com/netreveal/support/ScenarioDataContainer.java`).
- `Addons` hooks (`src/test/java/com/hook/Addons.java`) handle teardown behavior: screenshot/page-source capture, logout, and scenario-data reset when feature changes.
- DB assertions and updates are first-class: `DatabaseStepDefs` + `DatabaseDataHandler` + `NetRevealDatabase`.
- Remote environment orchestration (batch files, SSH/SFTP, endofday progression) lives in `Utils` and `RemoteServerConnection`.

## Execution model you must respect
- Main runner is `UITestRunner`; Surefire includes `**/*TestRunner.java` (`pom.xml`).
- `UITestRunner` excludes `@ignore` and `@api` by default (`tags = "not @ignore and not @api"`).
- Parallelization is enabled at Cucumber data-provider level (`@DataProvider(parallel = true)`), so avoid non-thread-safe static/shared mutable state.
- `DebuggingRunner` exists for focused IDE debugging (`src/test/java/DebuggingRunner.java`).

## Project conventions (non-obvious)
- Prefer existing reusable step language before adding new steps; `GenericStepDefs.java` is the central legacy step library.
- Menu navigation convention uses `"Parent->Child->Screen"` strings (see `Utils.callScreen(...)`, `StepDefs.iOpenMenuItem(...)`).
- Many workflows rely on DB verification immediately after UI actions (example: `CddAlertStepDefs` checks `ALERT_ENTITY_LINK` and `ALERT_HEADER`).
- Prefer page-object scoped locators using `@FindBy` + `WebElement` fields in page classes (see `CreateAlertStepOnePage`, `LoginPage`) instead of adding more generic XPath strings.
- `appVersion` can still override legacy locator keys (`locators_<version>.properties`) merged on top of base locators in `Utils`.
- Thread safety pattern: use `ScenarioDataContainer` for scenario data, not global maps/singletons with mutable state.

## Configuration and environment boundaries
- Environment values come from `src/test/resources/config/environment.properties` via `com.util.Config`.
- Default environment key is `application.environment` with default `qa3` (`src/test/java/com/util/Constants.java`).
- Additional legacy infra settings (MQ, DB hosts, container paths) are in `config/generic/mainParameters.properties`.
- Logging goes to `logs/frameworkium.log` via `src/test/resources/log4j2.xml`.

## Integration points you will touch
- Oracle DB via JDBC (`ojdbc10`) and SQL-heavy handlers (`DatabaseDataHandler`, `NetRevealDatabase`).
- MQ/Kafka/REST hooks exist in glue/support (`MqStepDefs`, `KafkaRest`, `RestApiStepDefs`, `RestHandler`).
- Remote Linux hosts are manipulated over SSH/SFTP with JSch (`RemoteServerConnection`), especially acquisition folders and `endofday.txt`.
- Test data is file-driven from `testFiles/` and generated/assisted by scripts in `python_scripts/` and `drafts_ai_workflow/`.

## Editing guidance for agents
- Keep changes local to the domain package touched by the feature (REYL CDD work should usually stay in `CddAlertStepDefs` + relevant page objects).
- Keep glue classes (`*StepDefs`) focused on Cucumber step bindings only; move behavior/helper logic (non-step methods) into support/page/helper classes.
- Reuse `Waits` helpers for synchronization; avoid introducing raw sleeps unless existing pattern requires it.
- For new UI work, add locators in the relevant page class with `@FindBy` and interact through page methods.
- Only update `config/generic/locators.properties` / `locators_<version>.properties` when extending legacy `GenericStepDefs`-style locator-key flows.
- Preserve existing hook behavior in `Addons`; many reports/debug artifacts depend on it.
- If a step needs cross-scenario data, store/retrieve it through `ScenarioDataContainer` and keep it thread-safe.

