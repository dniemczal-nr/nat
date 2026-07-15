package com.netreveal.support.pages;

import java.util.List;
import java.util.stream.Collectors;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.By;

public class LookupList {
    private WebDriver driver;

    public LookupList(WebDriver driver) {
        this.driver = driver;
    }

    public static class LookupTypeEntry {
        private final String typeName;
        private final int count;

        public LookupTypeEntry(String typeName, int count) {
            this.typeName = typeName;
            this.count = count;
        }

        public String getTypeName() {
            return typeName;
        }

        public int getCount() {
            return count;
        }
    }

    public static LookupTypeEntry getRowByLookupTypeName(List<LookupTypeEntry> entries, String typeName) {
        return entries.stream()
                .filter(e -> e.getTypeName().equals(typeName))
                .findFirst()
                .orElse(null);
    }

    public static int getCountForLookupType(List<LookupTypeEntry> entries, String typeName) {
        LookupTypeEntry entry = getRowByLookupTypeName(entries, typeName);
        return (entry != null) ? entry.getCount() : -1;
    }

    public static List<String> getAllLookupTypeNames(List<LookupTypeEntry> entries) {
        return entries.stream()
                .map(LookupTypeEntry::getTypeName)
                .collect(Collectors.toList());
    }

    public static LookupTypeEntry openLookupType(List<LookupTypeEntry> entries, String typeName) {
        return entries.stream()
                .filter(e -> e.getTypeName().equals(typeName))
                .findFirst()
                .orElseThrow(() -> new IllegalArgumentException("Type not found: " + typeName));
    }

    public void clickButtonOnLookupEditScreen(String buttonLabel) {
        // XPATHs moved here locally so this method does not depend on LookupListPage
        final String ADD_LOOKUP_TYPE_AND_CODE_XPATH = "//span[contains(@id,'EIM_buttonSection_8EIM_Lookup_Lookup_And_Code_Add_button1_spanicon') and contains(text(), 'Add Lookup Type and Code')]/ancestor::a[@role='button']";
        final String BUTTON_BY_LABEL_XPATH = "//span[contains(text(), '%s')]/ancestor::a[@role='button']";
        String xpath;
        if (buttonLabel.equalsIgnoreCase("Add Lookup Type and Code")) {
            xpath = ADD_LOOKUP_TYPE_AND_CODE_XPATH;
        } else {
            xpath = String.format(BUTTON_BY_LABEL_XPATH, buttonLabel);
        }
        WebElement button = driver.findElement(By.xpath(xpath));
        button.click();
    }

    /**
     * Helper to normalize code/description for comparison
     */
    public static String normalize(String s) {
        if (s == null) {
            return "";
        }
        return s.trim()
                .replaceAll("\\s+", " ")      // single spaces
                .replaceAll("\\s*-\\s*", "-") // remove spaces around '-'
                .replaceAll("\\s*\\+\\s*", "+") // remove spaces around '+'
                .replaceAll(",", "")
                .replaceAll("months", "months")
                .replaceAll("years", "years")
                .replaceAll("\\s", "")       // remove all spaces
                .toLowerCase();
    }

    /**
     * Helper class for code-description pairs on Lookup page
     */
    public static class PairsOnLookupPage {
        public final String code;
        public final String description;

        public PairsOnLookupPage(String code, String description) {
            this.code = code;
            this.description = description;
        }

        @Override
        public boolean equals(Object o) {
            if (this == o) {
                return true;
            }
            if (o == null || getClass() != o.getClass()) {
                return false;
            }
            PairsOnLookupPage pair = (PairsOnLookupPage) o;
            return normalize(code).equals(normalize(pair.code))
                    && normalize(description).equals(normalize(pair.description));
        }

        @Override
        public int hashCode() {
            return java.util.Objects.hash(normalize(code), normalize(description));
        }

        @Override
        public String toString() {
            return "[" + code + "] | [" + description + "]";
        }
    }

    /**
     * Returns all code-description pairs from the given rows.
     */
    public static java.util.List<PairsOnLookupPage> getAllCodeDescriptionPairs(java.util.List<org.openqa.selenium.WebElement> rows) {
        java.util.List<PairsOnLookupPage> pairs = new java.util.ArrayList<>();
        for (org.openqa.selenium.WebElement row : rows) {
            String code = "";
            String desc = "";
            try {
                org.openqa.selenium.WebElement codeElem = row.findElement(org.openqa.selenium.By.xpath(
                        ".//td[contains(@class,'cell_EIM_Lookup_Code')]//span[contains(@class,'ab-text-field')]"
                ));
                code = codeElem.getText().trim();
            } catch (Exception ignored) {

            }
            try {
                org.openqa.selenium.WebElement descElem = row.findElement(org.openqa.selenium.By.xpath(
                        ".//td[contains(@class,'cell_EIM_Lookup_Desc')]//span[contains(@class,'ab-text-field')]"
                ));
                desc = descElem.getText().trim();
            } catch (Exception ignored) {

            }
            if (!code.isEmpty() && !desc.isEmpty()) {
                pairs.add(new PairsOnLookupPage(code, desc));
            }
        }
        return pairs;
    }

    /**
     * Collects all lookup types from the given rows into the accumulator.
     */
    public static void collectLookupTypesFromRows(java.util.List<String> accumulator, java.util.List<org.openqa.selenium.WebElement> rows) {
        for (org.openqa.selenium.WebElement row : rows) {
            try {
                org.openqa.selenium.WebElement typeCell = row.findElement(org.openqa.selenium.By.cssSelector("td.cell_EIM_Lookup_Type span.ab-value.ab-read-only.ab-text-field"));
                String actualType = typeCell.getText().trim();
                accumulator.add(actualType);
            } catch (Exception ignored) {

            }
        }
    }

    /**
     * Checks if the lookup type is present in the given rows.
     */
    public static boolean isLookupTypePresentInRows(String typeName, java.util.List<org.openqa.selenium.WebElement> rows) {
        String expected = typeName == null ? "" : typeName.trim();
        for (org.openqa.selenium.WebElement row : rows) {
            try {
                org.openqa.selenium.WebElement typeCell = row.findElement(org.openqa.selenium.By.cssSelector("td.cell_EIM_Lookup_Type span.ab-value.ab-read-only.ab-text-field"));
                String actualType = typeCell.getText().trim();
                if (actualType.equalsIgnoreCase(expected)) {
                    return true;
                }
            } catch (Exception ignored) {

            }
        }
        return false;
    }
}
