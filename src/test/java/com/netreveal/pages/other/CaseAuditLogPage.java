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

    public void searchTodayDateFromDateFromField() {
        waits.waitForElementToBeClickableAndClick(dateFromField);
        waits.waitForElementToBeClickableAndClick(todayButton);
        waits.waitForElementInvisibility(todayButton);
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public List<Map<String,String>> getAuditLogEntries() {
        By auditLogRowsXpath = By.xpath("//tbody/tr[contains(@id, 'row')]");
        List<WebElement> auditLogRows = driver.findElements(auditLogRowsXpath);
        List<Map<String, String>> listOfMaps = new ArrayList<>();

        for (int i = 1; i <= auditLogRows.size(); i++) {
            Map<String, String> map = new HashMap<>();

            map.put("Action", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'AuditLog_Action')])[" + i + "]")).getText());

            map.put("Comment", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'CommentText')])[" + i + "]")).getText());

            map.put("Performed By", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'PerformedBy')])[" + i + "]")).getText());

            map.put("From Status", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'FromStatus')])[" + i + "]")).getText());

            map.put("To Status", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'ToStatus')])[" + i + "]")).getText());

            map.put("Reason", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'Reason')])[" + i + "]")).getText());

            listOfMaps.add(map);
        }
        return listOfMaps;
    }


    public List<Map<String,String>> getAlertAuditLogEntries() {
        By auditLogRowsXpath = By.xpath("//table[contains(@id,'WLM_AuditLogs_New_EimInt_v')]"
                + "/tbody/tr[contains(@id,'WLM_AuditLogs')]");
        List<WebElement> auditLogRows = driver.findElements(auditLogRowsXpath);
        List<Map<String, String>> listOfMaps = new ArrayList<>();

        for (int i = 1; i <= auditLogRows.size(); i++) {
            Map<String, String> map = new HashMap<>();

            map.put("Action", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'cell_WLM_actionDescription_New')])[" + i + "]")).getText());

            map.put("Comment", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'cell_WLM_comment_New')])[" + i + "]")).getText());

            map.put("Performed By", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'cell_WLM_performedBy_New')])[" + i + "]")).getText());

            map.put("Reason", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'cell_WLM_reason_New')])[" + i + "]")).getText());

            map.put("Status", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'cell_WLM_StatusName_New')])[" + i + "]")).getText());

            listOfMaps.add(map);
        }
        return listOfMaps;
    }
}
