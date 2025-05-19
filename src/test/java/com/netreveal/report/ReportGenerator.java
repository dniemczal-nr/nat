package com.netreveal.report;

import com.netreveal.model.TestResult;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.List;

public class ReportGenerator {
    private static final String HEADER = "Test ID;Message Type;Field Name;Check Name;Status;Alert ID;Timestamp";
    
    public void generateReport(List<TestResult> results, String outputFile) throws IOException {
        try (BufferedWriter writer = new BufferedWriter(
                new OutputStreamWriter(new FileOutputStream(outputFile), StandardCharsets.UTF_8))) {
            
            // Write header
            writer.write(HEADER);
            writer.newLine();
            
            // Write results
            for (TestResult result : results) {
                writer.write(result.toString());
                writer.newLine();
            }
        }
    }
    
    public void appendToReport(TestResult result, String outputFile) throws IOException {
        boolean fileExists = new File(outputFile).exists();
        
        try (BufferedWriter writer = new BufferedWriter(
                new OutputStreamWriter(new FileOutputStream(outputFile, true), StandardCharsets.UTF_8))) {
            
            // Write header if file doesn't exist
            if (!fileExists) {
                writer.write(HEADER);
                writer.newLine();
            }
            
            // Append result
            writer.write(result.toString());
            writer.newLine();
        }
    }
}