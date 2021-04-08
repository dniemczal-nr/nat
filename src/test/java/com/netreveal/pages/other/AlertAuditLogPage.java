package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.AlertAuditLog;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import static com.netreveal.support.ScenarioDataContainer.Property.alertId;

public class AlertAuditLogPage extends CommonNetRevealPage<AlertAuditLogPage> {
    public static AlertAuditLogPage initAlertAuditLogPage() {
        return new AlertAuditLogPage().get();
    }

    @FindBy(id = "EIM_AlertAuditLogs__EIM_AlertAuditPreformedBy")
    private WebElement performedBy;

    @FindBy(id = "EIM_AlertAuditLogs__EIM_AlertAuditLogs__FROM")
    private WebElement performedFrom;

    @FindBy(id = "EIM_AlertAuditLogs__EIM_AlertAuditLogs__TO")
    private WebElement performedTo;

    @FindBy(id = "EIM_AlertAuditLogs__ACTION")
    private WebElement actionDropdown;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//td[@class = ' ACTION_RESOURCE_KEY']")
    private List<WebElement> actionAuditLogValues;

    @FindBy(xpath = "//td[@class = ' COMMENT_TEXT']")
    private List<WebElement> commentAuditLogValues;

    @FindBy(xpath = "//td[@class = ' PERFORMED_BY']")
    private List<WebElement> performedByAuditLogValues;

    @FindBy(xpath = "//td[@class = ' FROM_STATUS_RESOURCE_KEY']")
    private List<WebElement> fromStatusAuditLogValues;

    @FindBy(xpath = "//td[@class = ' TO_STATUS_RESOURCE_KEY']")
    private List<WebElement> toStatusAuditLogValues;

    @FindBy(xpath = "//td[@class = ' REASON_RESOURCE_KEY']")
    private List<WebElement> reasonAuditLogValues;

    @FindBy(xpath = "//span[contains(text(), 'Alert Details')]")
    private WebElement alertDetails;

    public void fillAlertAuditLogFields(AlertAuditLog alertAuditLog, List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Performed By":
                        waits.waitForElementVisibility(performedBy);
                        performedBy.clear();
                        performedBy.sendKeys(alertAuditLog.getPerformedBy());
                        break;
                    case "Performed Between From":
                        waits.waitForElementVisibility(performedFrom);
                        performedFrom.clear();
                        performedFrom.sendKeys(alertAuditLog.getPerformedFrom());
                        break;
                    case "Performed Between To":
                        waits.waitForElementVisibility(performedTo);
                        performedTo.clear();
                        performedTo.sendKeys(alertAuditLog.getPerformedTo());
                        break;
                    case "Action":
                        waits.waitForElementVisibility(actionDropdown);
                        utils.selectElementByVisibleText(actionDropdown, alertAuditLog.getAction());
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public boolean hasAuditLogEntrySpecifiedData(AlertAuditLog alertAuditLog, List<Map<String, String>> mapList) {
        boolean flag = true;
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Action":
                        flag &= utils.containsName(actionAuditLogValues, alertAuditLog.getAction());
                        break;
                    case "Comment":
                        flag &= utils.containsName(commentAuditLogValues, alertAuditLog.getComment());
                        break;
                    case "Performed By":
                        flag &= utils.containsName(performedByAuditLogValues, alertAuditLog.getPerformedBy());
                        break;
                    case "From Status":
                        flag &= utils.containsName(fromStatusAuditLogValues, alertAuditLog.getFromStatus());
                        break;
                    case "To Status":
                        flag &= utils.containsName(toStatusAuditLogValues, alertAuditLog.getToStatus());
                        break;
                    case "Reason":
                        flag &= utils.containsName(reasonAuditLogValues, alertAuditLog.getReason());
                        break;
                    default:
                        flag = false;
                        break;
                }
            }
        }
        return flag;
    }

    public void clickAlertDetailsButton() {
        waits.waitForElementToBeClickableAndClick(alertDetails);
    }

    public List<Map<String, String>> getAuditLogEntries() {
        By auditLogRowsXpath = By.xpath("//tbody/tr[contains(@role, 'row')]");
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
                    "(//td[contains(@class, 'FROM_STATUS_RESOURCE_KEY')])[" + i + "]")).getText());

            map.put("To Status", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'TO_STATUS_RESOURCE_KEY')])[" + i + "]")).getText());

            map.put("Reason", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'REASON_RESOURCE_KEY')])[" + i + "]")).getText());

            listOfMaps.add(map);
        }
        return listOfMaps;
    }

    public String convertCommentValueToDislayAlertId(String value) throws Exception {
        return value.replaceAll("/saved_alert_id/", scenarioDataContainer.getValue(alertId));
    }

    public String convertCommentToIncludeNewLinesCharacters(String value) {
        return value.replaceAll("<br>", "\n");
    }
}