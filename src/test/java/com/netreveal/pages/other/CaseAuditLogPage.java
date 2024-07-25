package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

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
}