package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.testng.asserts.SoftAssert;

import java.util.List;
import java.util.Map;

public class DisclosureAuditLogPage extends CommonNetRevealPage<DisclosureAuditLogPage> {
    public static DisclosureAuditLogPage initDisclosureAuditLogPage() {
        return new DisclosureAuditLogPage().get();
    }

    @FindBy(xpath = "//input[contains(@id, 'PerformedBetween__FROM')]")
    private WebElement performedBetweenFromInput;

    @FindBy(xpath = "//button[@data-handler='today']")
    private WebElement todayButton;

    @FindBy(id = "Search")
    private WebElement searchButton;

    public void searchAuditLogByPerformedToday() {
        waits.waitForElementToBeClickableAndClick(performedBetweenFromInput);
        waits.waitForElementToBeClickableAndClick(todayButton);
        clickSearchButton();
        utils.waitForTableProcessingToFinish();
    }

    public void clickSearchButton() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void assertAuditLogRow(String row, List<Map<String, String>> data) {
        String rowXpath = "//table[contains(@id, 'AuditLog')]/tbody/tr[contains(@id, 'Results')][" + row + "]";
        WebElement rowLoc = driver.findElement(By.xpath(rowXpath));
        SoftAssert softAssert = new SoftAssert();
        for (Map<String, String> entry : data) {
            String fieldName = entry.get("fieldName");
            String expectedValue = entry.get("expectedValue");
            if (expectedValue == null || expectedValue.equalsIgnoreCase("null")) {
                expectedValue = "";
            }
            String actualValue = getCellValue(rowLoc, fieldName);
            softAssert.assertTrue(actualValue.equalsIgnoreCase(expectedValue), "Mismatched " + fieldName + ". Expected: " + expectedValue + ", but was: " + actualValue);
        }
        softAssert.assertAll();
    }

    private String getCellValue(WebElement row, String fieldName) {
        switch (fieldName) {
            case "From Status":
                return row.findElement(By.xpath(".//td[contains(@class, 'FromStatus')]")).getText().trim();
            case "To Status":
                return row.findElement(By.xpath(".//td[contains(@class, 'ToStatus')]")).getText().trim();
            case "Action":
                return row.findElement(By.xpath(".//td[contains(@class, 'Action')]")).getText().trim();
            case "Comment":
                return row.findElement(By.xpath(".//td[contains(@class, 'Comment')]")).getText().trim();
            case "Performed By":
                return row.findElement(By.xpath(".//td[contains(@class, 'PerformedBy')]")).getText().trim();
            case "Reason":
                return row.findElement(By.xpath(".//td[contains(@class, 'WorkflowReason')]")).getText().trim();
            default:
                throw new IllegalArgumentException("Unknown field for disclosure audit log: " + fieldName);
        }
    }

}
