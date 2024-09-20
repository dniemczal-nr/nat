package com.netreveal.glue;

import com.util.Config;
import io.cucumber.java.en.When;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;

public class LargeFileStringReplacer {
    @When("^I edit file \"([^\"]*)\" from \"([^\"]*)\" with given orgunit")
    public void editOccurrences(String toReplace, String replacement, String filePath, String outputFolder) {
        replacement = Config.getOrgunit();
        String modifiedFilePath = outputFolder + "/" + new java.io.File(filePath).getName(); // Target file in the destination folder
        try (BufferedReader reader = new BufferedReader(new FileReader(filePath));
             BufferedWriter writer = new BufferedWriter(new FileWriter(modifiedFilePath))) {
            String currentLine;
            while ((currentLine = reader.readLine()) != null) {
                // Replace occurrences in the current line
                String modifiedLine = currentLine.replaceAll("ORGUNIT", replacement);
                writer.write(modifiedLine + System.lineSeparator()); // Append newline character(s)
            }
        } catch (IOException e) {
            System.err.println("An error occurred: " + e.getMessage());
            return;
        }
        System.out.println("Replacements done and file saved successfully in: " + modifiedFilePath);
    }

    public void main(String[] args) {
        // Example usage
        String toReplace = "ORGUNIT";
        String replacement = Config.getOrgunit().toString();
        String filePath.;
        String outputFolder = "testFiles/isp/aml/DS01/filesToUpdate";
        editOccurrences(toReplace, replacement, filePath, outputFolder);
    }
}
