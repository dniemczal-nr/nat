# Plan implementacji raportu testów MX

## 1. Struktura scenariusza w pliku feature

```gherkin
@ISPT3_branch_FR_IMI_CIB_07_wlmTfRegression_03_group1
@ISPT3_branch_FR_IMI_CIB_07_wlmTfRegression_03_group2
@ISPT3_branch_FR_IMI_CIB_07_wlmTfRegression_03_group3
Scenario: Generate test results report
  Given all test results are available in output files
  When I read all test results from "testFiles/mxMessagesCheck/*.out"
  And I read test configurations from "msgGenerationTemplate.csv"
  Then I generate a CSV report with columns:
    | Test ID    |
    | Message Type |
    | Field Name |
    | Check Name |
    | Status     |
    | Alert ID   |
    | Timestamp  |
```

## 2. Nowe kroki do zaimplementowania

1. Krok do odczytu wszystkich plików wynikowych:
```java
@Given("all test results are available in output files")
public void verifyTestResultsAvailable() {
    // Sprawdzenie czy wszystkie pliki .out istnieją
}

@When("I read all test results from {string}")
public void readAllTestResults(String pattern) {
    // Odczyt wszystkich plików .out
}

@When("I read test configurations from {string}")
public void readTestConfigurations(String file) {
    // Odczyt konfiguracji z msgGenerationTemplate.csv
}

@Then("I generate a CSV report with columns:")
public void generateCsvReport(List<String> columns) {
    // Generowanie raportu CSV
}
```

## 3. Struktura klas

1. Model danych:
```java
public class TestResult {
    private String testId;
    private String messageType;
    private String fieldName;
    private String checkName;
    private String status;
    private String alertId;
    private LocalDateTime timestamp;
}
```

2. Generator raportu:
```java
public class ReportGenerator {
    public void generateReport(List<TestResult> results, String outputFile);
}
```

## 4. Format pliku wynikowego

```csv
Test ID;Message Type;Field Name;Check Name;Status;Alert ID;Timestamp
0001;pacs.009;3rd_reimbursement_agent_acc_name;MX 3rd reimbursement agent acc name check;PASS;12345;2025-05-19 10:50:00
```

## 5. Kolejne kroki

1. Przełączyć się do trybu Code
2. Zaimplementować nowe kroki w StepDefs
3. Utworzyć klasy modelu danych
4. Zaimplementować generator raportu
5. Dodać scenariusz do pliku feature