package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Utils;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.testng.asserts.SoftAssert;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class CaseAuditLogPage extends CommonNetRevealPage<CaseAuditLogPage> {
    public static CaseAuditLogPage initCaseAuditLogPage() {
        return new CaseAuditLogPage().get();
    }

    @FindBy(xpath = "//input[contains(@name,'ACTION_DATE_FROM')]")
    private WebElement dateFromField;

    @FindBy(xpath = "//div[contains(@id,'datepicker')]//button[contains(text(),'Today')]")
    private WebElement todayButton;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//table[contains(@id,'CaseAuditLog_Results')]")
    private WebElement caseAuditLogResults;

    @FindBy(xpath = "//th[contains(@class,'ACTION_DATE')]")
    private WebElement dateSortFilterButton;

    public void searchTodayDateFromDateFromField() {
        waits.waitForElementToBeClickableAndClick(dateFromField);
        waits.waitForElementToBeClickableAndClick(todayButton);
        waits.waitForElementInvisibility(todayButton);
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public boolean isCorrectActionPresent(String action) {
        String path = "//td[contains(@class,'ACTION_RESOURCE_KEY')][contains(text(),'" + action + "')]";
        waits.waitForElementVisibility(caseAuditLogResults);
        return utils.isElementPresent(By.xpath(path));
    }

    public List<Map<String,String>> getAuditLogEntries() {
        By auditLogRowsXpath = By.xpath("//table[contains(@id,'AuditLog')]//tbody//tr");
        List<WebElement> auditLogRows = driver.findElements(auditLogRowsXpath);
        List<Map<String, String>> listOfMaps = new ArrayList<>();

        for (int i = 1; i <= auditLogRows.size(); i++) {
            Map<String, String> map = new HashMap<>();

            map.put("Action", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'ACTION_RESOURCE_KEY')])[" + i + "]")).getText());

            map.put("Comment", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'COMMENT_TEXT')])[" + i + "]")).getText());

            map.put("Performed By", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'PERFORMED_BY')])[" + i + "]")).getText());

            map.put("From Status", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'FROM_STATUS')])[" + i + "]")).getText());

            map.put("To Status", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'TO_STATUS')])[" + i + "]")).getText());

            map.put("Reason", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'REASON')])[" + i + "]")).getText());

            listOfMaps.add(map);
        }
        return listOfMaps;
    }

    public void sortAuditLogByDateDescending() {
        Utils utils = new Utils();
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(dateSortFilterButton);
        String sortState = dateSortFilterButton.getAttribute("aria-sort");
        if ("ascending".equals(sortState)) {
            dateSortFilterButton.click();
            sortState = dateSortFilterButton.getAttribute("aria-sort");
        }
        if (!"descending".equals(sortState)) {
            dateSortFilterButton.click();
            sortState = dateSortFilterButton.getAttribute("aria-sort");
            if (!"descending".equals(sortState)) {
                throw new AssertionError("Failed to sort audit log by date descending. Current state: " + sortState);
            }
        }
    }

    public void assertAuditLogRow(String row, List<Map<String, String>> data) {
        String rowXpath = "//table[contains(@id, 'AuditLog')]/tbody/tr[" + row + "]";
        WebElement rowLoc = driver.findElement(By.xpath(rowXpath));
        SoftAssert softAssert = new SoftAssert();
        for (Map<String, String> entry : data) {
            String fieldName = entry.get("fieldName");
            String expectedValue = entry.get("expectedValue");
            if (expectedValue == null || expectedValue.equalsIgnoreCase("null")) {
                expectedValue = "";
            }
            String actualValue = getCellValue(rowLoc, fieldName);
            softAssert.assertEquals(actualValue, expectedValue, "Mismatched " + fieldName + ". Expected: " + expectedValue + ", but was: " + actualValue);
        }
        softAssert.assertAll();
    }

    private String getCellValue(WebElement row, String fieldName) {
        switch (fieldName) {
            case "From Status":
                return row.findElement(By.xpath(".//td[contains(@class, 'FROM_STATUS')]")).getText().trim();
            case "To Status":
                return row.findElement(By.xpath(".//td[contains(@class, 'TO_STATUS')]")).getText().trim();
            case "Action":
                return row.findElement(By.xpath(".//td[contains(@class, 'ACTION_RESOURCE')]")).getText().trim();
            case "Comment":
                return row.findElement(By.xpath(".//td[contains(@class, 'COMMENT')]")).getText().trim();
            case "Performed By":
                return row.findElement(By.xpath(".//td[contains(@class, 'PERFORMED_BY')]")).getText().trim();
            case "Reason":
                return row.findElement(By.xpath(".//td[contains(@class, 'REASON')]")).getText().trim();
            default:
                throw new IllegalArgumentException("Unknown field: " + fieldName);
        }
    }
}