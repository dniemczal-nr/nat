package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.AlertAuditLog;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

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

    @FindBy(xpath = "//td[@class = 'cell_EIM_AuditAction']")
    private List<WebElement> actionAuditLogValues;

    @FindBy(xpath = "//td[@class = 'cell_EIM_AuditComment']")
    private List<WebElement> commentAuditLogValues;

    @FindBy(xpath = "//td[@class = 'cell_EIM_AuditPerformedBy']")
    private List<WebElement> performedByAuditLogValues;

    @FindBy(xpath = "//td[@class = 'cell_EIM_AuditFromStatus']")
    private List<WebElement> fromStatusAuditLogValues;

    @FindBy(xpath = "//td[@class = 'cell_EIM_AuditToStatus']")
    private List<WebElement> toStatusAuditLogValues;

    @FindBy(xpath = "//td[@class = 'cell_EIM_AuditReason']")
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
}