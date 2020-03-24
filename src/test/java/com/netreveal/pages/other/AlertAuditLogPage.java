package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.AlertAuditLog;
import com.netreveal.support.mapOfValues.AuditLog.MapOfAuditLogResult;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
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

    @FindBy(xpath = "//select[contains(@name,\'ACTION\')]")
    private WebElement actionDropdown;

    @FindBy(xpath = "//a[contains(@id,\'Search\')]")
    private WebElement searchButton;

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

    public List<String> returnAuditLogResultList(List<Map<String, String>> mapList) {
        List<String> auditLogResultList = new ArrayList<>();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            if (field != null) {
                auditLogResultList.add(returnValueFromResultAuditLog(field));
            }
        }
        return auditLogResultList;
    }

    public List<String> returnUserExpectedValuesList(List<Map<String, String>> mapList) {
        List<String> tempList = new ArrayList<>();
        for (Map<String, String> aList : mapList) {
            String value = aList.get("value");
            if (value != null) {
                tempList.add(value);
            }
        }
        return tempList;
    }

    public String returnValueFromResultAuditLog(String columnName) {
        String cssSelector = "td[class$=\'Audit"
                + MapOfAuditLogResult.getMapOfAuditLogResultCellsClasses().get(columnName) + "\']";
        waits.waitForElementVisibility(driver.findElement(By.cssSelector(cssSelector)));
        return driver.findElement(By.cssSelector(cssSelector)).getText();
    }

}


