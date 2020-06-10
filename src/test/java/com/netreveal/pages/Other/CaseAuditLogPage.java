package com.netreveal.pages.Other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

public class CaseAuditLogPage extends CommonNetRevealPage<CaseAuditLogPage> {
    @FindBy(xpath = "//select[@name='ACTION']")
    private WebElement searchAuditLogAction;

    @FindBy(xpath = "//td[contains(@class, 'CommentText')][1]")
    private WebElement firstAuditLogComment;

    @FindBy(xpath = "//table[contains(@id,'AuditLog') and contains(@id,'listTable')]/tbody")
    private WebElement auditLogsTable;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    public static CaseAuditLogPage initCaseAuditLogPage() {
        return new CaseAuditLogPage().get();
    }

    public void searchForAuditLogEntryByAuditLogAction(String auditLogAction) {
        waits.waitForElementVisibility(searchAuditLogAction);
        utils.selectElementByVisibleText(searchAuditLogAction, auditLogAction);
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementVisibility(firstAuditLogComment);
    }

    public List<String> getListOfAuditLogComments() {
        waits.waitForElementVisibility(firstAuditLogComment);
        return auditLogsTable.findElements(By.xpath(".//td[contains(@class, 'CommentText')]")).stream()
                .map(element -> element.getText()).collect(Collectors.toList());
    }
}