package com.netreveal.support;

import java.io.*;
import java.nio.file.*;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.stream.Collectors;

public class TestResultsReportGenerator {
    private static final String[] HEADERS = {
        "Test ID", "Message Type", "Field Name", "Check Name", "Status", "Alert ID", "Timestamp"
    };
    private static final String CSV_SEPARATOR = ",";

    private final String outputFile;
    private final List<Map<String, String>> results;
    private final Map<String, String> testConfigs;

    public TestResultsReportGenerator(String outputFile) {
        this.outputFile = outputFile;
        this.results = new ArrayList<>();
        this.testConfigs = new HashMap<>();
    }

    public void loadTestConfigurations(String configFile) throws IOException {
        try (BufferedReader reader = Files.newBufferedReader(Paths.get(configFile))) {
            String headerLine = reader.readLine(); // Pomijamy nagłówek
            String line;
            while ((line = reader.readLine()) != null) {
                String[] values = line.split(CSV_SEPARATOR);
                if (values.length >= 2) {
                    testConfigs.put(values[0].trim(), values[1].trim());
                }
            }
        }
    }

    public void collectTestResults(String outputFilesPattern) throws IOException {
        PathMatcher pathMatcher = FileSystems.getDefault().getPathMatcher("glob:" + outputFilesPattern);
        Files.walk(Paths.get("."))
            .filter(path -> pathMatcher.matches(path.getFileName()))
            .forEach(this::processOutputFile);
    }

    private void processOutputFile(Path file) {
        try {
            List<String> lines = Files.readAllLines(file);
            Map<String, String> result = new HashMap<>();
            
            String testId = extractTestId(file.getFileName().toString());
            result.put("Test ID", testId);
            result.put("Message Type", testConfigs.getOrDefault(testId, "Unknown"));
            
            for (String line : lines) {
                if (line.contains("ALERT:")) {
                    result.put("Alert ID", extractAlertId(line));
                    result.put("Status", "Alert Generated");
                } else if (line.contains("CHECK:")) {
                    result.put("Check Name", extractCheckName(line));
                    result.put("Field Name", extractFieldName(line));
                }
            }
            
            result.put("Timestamp", LocalDateTime.now()
                .format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));
            
            results.add(result);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private String extractTestId(String filename) {
        return filename.replaceAll("\\.out$", "");
    }

    private String extractAlertId(String line) {
        // Przykładowa implementacja - dostosuj według rzeczywistego formatu
        return line.replaceAll(".*ALERT:\\s*(\\d+).*", "$1");
    }

    private String extractCheckName(String line) {
        // Przykładowa implementacja - dostosuj według rzeczywistego formatu
        return line.replaceAll(".*CHECK:\\s*([^\\s]+).*", "$1");
    }

    private String extractFieldName(String line) {
        // Przykładowa implementacja - dostosuj według rzeczywistego formatu
        return line.replaceAll(".*FIELD:\\s*([^\\s]+).*", "$1");
    }

    public void generateReport() throws IOException {
        try (BufferedWriter writer = Files.newBufferedWriter(Paths.get(outputFile))) {
            // Zapisz nagłówki
            writer.write(String.join(CSV_SEPARATOR, HEADERS));
            writer.newLine();

            // Zapisz dane
            for (Map<String, String> result : results) {
                String line = Arrays.stream(HEADERS)
                    .map(header -> escapeCSV(result.getOrDefault(header, "")))
                    .collect(Collectors.joining(CSV_SEPARATOR));
                writer.write(line);
                writer.newLine();
            }
        }
    }

    private String escapeCSV(String value) {
        if (value == null) return "";
        if (value.contains(CSV_SEPARATOR) || value.contains("\"") || value.contains("\n")) {
            return "\"" + value.replace("\"", "\"\"") + "\"";
        }
        return value;
    }
}