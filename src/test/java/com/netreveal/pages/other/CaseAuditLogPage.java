package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CaseAuditLog;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class CaseAuditLogPage extends CommonNetRevealPage<CaseAuditLogPage> {
    public static CaseAuditLogPage initCaseAuditLogPage() {
        return new CaseAuditLogPage().get();
    }

    @FindBy(xpath = "//input[@name = 'PERFORMED_BY']")
    private WebElement performedBy;

    @FindBy(xpath = "//input[@name = 'ACTION_DATE_FROM']")
    private WebElement performedFrom;

    @FindBy(id = "//input[@name = 'ACTION_DATE_TO']")
    private WebElement performedTo;

    @FindBy(xpath = "//select[@name = 'ACTION']")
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

    @FindBy(xpath = "//span[contains(text(), 'Case Details')]")
    private WebElement caseDetails;

    public void fillCaseAuditLogFields(CaseAuditLog caseAuditLog, List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Performed By":
                        waits.waitForElementVisibility(performedBy);
                        performedBy.clear();
                        performedBy.sendKeys(caseAuditLog.getPerformedBy());
                        break;
                    case "Performed Between From":
                        waits.waitForElementVisibility(performedFrom);
                        performedFrom.clear();
                        performedFrom.sendKeys(caseAuditLog.getPerformedFrom());
                        break;
                    case "Performed Between To":
                        waits.waitForElementVisibility(performedTo);
                        performedTo.clear();
                        performedTo.sendKeys(caseAuditLog.getPerformedTo());
                        break;
                    case "Action":
                        waits.waitForElementVisibility(actionDropdown);
                        utils.selectElementByVisibleText(actionDropdown, caseAuditLog.getAction());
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

    public boolean hasAuditLogEntrySpecifiedData(CaseAuditLog caseAuditLog, List<Map<String, String>> mapList) {
        boolean flag = true;
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Action":
                        flag &= utils.containsName(actionAuditLogValues, caseAuditLog.getAction());
                        break;
                    case "Comment":
                        flag &= utils.containsName(commentAuditLogValues, caseAuditLog.getComment());
                        break;
                    case "Performed By":
                        flag &= utils.containsName(performedByAuditLogValues, caseAuditLog.getPerformedBy());
                        break;
                    case "From Status":
                        flag &= utils.containsName(fromStatusAuditLogValues, caseAuditLog.getFromStatus());
                        break;
                    case "To Status":
                        flag &= utils.containsName(toStatusAuditLogValues, caseAuditLog.getToStatus());
                        break;
                    case "Reason":
                        flag &= utils.containsName(reasonAuditLogValues, caseAuditLog.getReason());
                        break;
                    default:
                        flag = false;
                        break;
                }
            }
        }
        return flag;
    }

    public void clickCaseDetailsButton() {
        waits.waitForElementToBeClickableAndClick(caseDetails);
    }
}