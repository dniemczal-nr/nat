package com.netreveal.pages.Other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.CaseAuditLog;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

public class CaseAuditLogPage extends CommonNetRevealPage<CaseAuditLogPage> {

    @FindBy(xpath = "//select[@name='ACTION']")
    private WebElement searchAuditLogAction;

    @FindBy(xpath = "//td[contains(@class, 'CommentText')][1]")
    private WebElement firstAuditLogComment;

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

    @FindBy(xpath = "//td[contains(@class, 'Action')]")
    private List<WebElement> actionAuditLogValues;

    @FindBy(xpath = "//td[contains(@class, 'CommentText')]")
    private List<WebElement> commentAuditLogValues;

    @FindBy(xpath = "//td[contains(@class, 'PerformedBy')]")
    private List<WebElement> performedByAuditLogValues;

    @FindBy(xpath = "//td[contains(@class, 'FromStatus')]")
    private List<WebElement> fromStatusAuditLogValues;

    @FindBy(xpath = "//td[contains(@class, 'ToStatus')]")
    private List<WebElement> toStatusAuditLogValues;

    @FindBy(xpath = "//td[contains(@class, 'Reason')]")
    private List<WebElement> reasonAuditLogValues;

    @FindBy(xpath = "//span[contains(text(), 'Case Details')]")
    private WebElement caseDetails;

    @FindBy(xpath = "//table[contains(@id,'AuditLog') and contains(@id,'listTable')]/tbody")
    private WebElement auditLogsTable;

    public static CaseAuditLogPage initCaseAuditLogPage() {
        return new CaseAuditLogPage().get();
    }

    /**
     * *
     */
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

    public List<String> getListOfAuditLogComments() {
        waits.waitForElementVisibility(firstAuditLogComment);
        return auditLogsTable.findElements(By.xpath(".//td[contains(@class, 'CommentText')]")).stream()
                .map(element -> element.getText()).collect(Collectors.toList());
    }
}