package com.netreveal.glue;

import com.netreveal.model.TestResult;
import com.netreveal.report.ReportGenerator;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.When;
import io.cucumber.java.en.Then;
import io.cucumber.datatable.DataTable;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

public class ReportGenerationStepDefs {
    private final ReportGenerator reportGenerator = new ReportGenerator();
    private List<TestResult> testResults = new ArrayList<>();
    private static final String REPORT_FILE = "test_results.csv";

    @Given("all test results are available in output files")
    public void verifyTestResultsAvailable() {
        File outputDir = new File("testFiles/mxMessagesCheck");
        File[] outFiles = outputDir.listFiles((dir, name) -> name.endsWith(".out"));
        if (outFiles == null || outFiles.length == 0) {
            throw new RuntimeException("No .out files found in testFiles/mxMessagesCheck directory");
        }
    }

    @When("I read all test results from {string}")
    public void readAllTestResults(String pattern) throws IOException {
        Path baseDir = Paths.get("testFiles/mxMessagesCheck");
        List<Path> outFiles = Files.walk(baseDir)
                .filter(path -> path.toString().endsWith(".out"))
                .collect(Collectors.toList());

        for (Path file : outFiles) {
            TestResult result = parseOutFile(file);
            if (result != null) {
                testResults.add(result);
            }
        }
    }

    @When("I read test configurations from {string}")
    public void readTestConfigurations(String configFile) throws IOException {
        // Read msgGenerationTemplate.csv and update test results with additional information
        List<String> lines = Files.readAllLines(Paths.get(configFile));
        Map<String, String[]> configs = parseConfigFile(lines);
        
        for (TestResult result : testResults) {
            String[] config = configs.get(result.getTestId());
            if (config != null) {
                result.setMessageType(config[0]);
                result.setFieldName(config[1]);
                result.setCheckName(config[2]);
            }
        }
    }

    @Then("I generate a CSV report with columns:")
    public void generateCsvReport(DataTable columns) throws IOException {
        reportGenerator.generateReport(testResults, REPORT_FILE);
    }

    private TestResult parseOutFile(Path file) throws IOException {
        List<String> lines = Files.readAllLines(file);
        String testId = extractTestId(file.getFileName().toString());
        String status = extractStatus(lines);
        String alertId = extractAlertId(lines);
        
        return new TestResult(
            testId,
            "", // messageType - będzie uzupełnione z konfiguracji
            "", // fieldName - będzie uzupełnione z konfiguracji
            "", // checkName - będzie uzupełnione z konfiguracji
            status,
            alertId,
            LocalDateTime.now()
        );
    }

    private String extractTestId(String filename) {
        return filename.replace(".xml.out", "");
    }

    private String extractStatus(List<String> lines) {
        // Implementacja parsowania statusu z pliku .out
        return lines.stream()
            .filter(line -> line.contains("Status:"))
            .findFirst()
            .map(line -> line.split(":")[1].trim())
            .orElse("UNKNOWN");
    }

    private String extractAlertId(List<String> lines) {
        // Implementacja parsowania Alert ID z pliku .out
        return lines.stream()
            .filter(line -> line.contains("Alert ID:"))
            .findFirst()
            .map(line -> line.split(":")[1].trim())
            .orElse("");
    }

    private Map<String, String[]> parseConfigFile(List<String> lines) {
        // Pominięcie nagłówka
        lines.remove(0);
        
        return lines.stream()
            .map(line -> line.split(";"))
            .collect(Collectors.toMap(
                parts -> parts[0], // Test ID
                parts -> new String[]{
                    parts[4],  // Message Type
                    parts[1],  // Field Name
                    parts[8]   // Check Name
                }
            ));
    }
}