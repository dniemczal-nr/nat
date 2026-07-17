package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.testng.asserts.SoftAssert;

import java.util.List;
import java.util.Map;

public class EFileAuditLogPage extends CommonNetRevealPage<EFileAuditLogPage> {
    public static EFileAuditLogPage initEFileAuditLogPage() {
        return new EFileAuditLogPage().get();
    }

    public void assertAuditLogRow(String row, List<Map<String, String>> data) {
        String rowXpath = "//table[contains(@id, 'AuditLog')]/tbody/tr[contains(@id, 'AuditLogrow')][" + row + "]";
        WebDriverWait wait = new WebDriverWait(driver, 10);
        wait.until(ExpectedConditions.presenceOfElementLocated(By.xpath(rowXpath)));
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
                throw new IllegalArgumentException("Unknown field for E-File audit log: " + fieldName);
        }
    }
}