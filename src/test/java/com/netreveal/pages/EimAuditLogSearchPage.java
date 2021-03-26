package com.netreveal.pages;

import com.netreveal.support.pages.EimAuditLogSearch;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

public class EimAuditLogSearchPage extends CommonNetRevealPage<EimAuditLogSearchPage> {

    @FindBy(xpath = "//select[contains(@id, 'ACTION')]")
    private WebElement action;

    @FindBy(xpath = "//table[contains(@id, 'AuditLog')]//tbody")
    private WebElement auditLogTable;

    @FindBy(xpath = "//input[contains(@id, 'FROM')]")
    private WebElement performedBetweenFrom;

    @FindBy(xpath = "//input[contains(@id, 'TO')]")
    private WebElement performedBetweenTo;

    @FindBy(xpath = "//input[contains(@id, 'formedBy')]")
    private WebElement performedBy;

    @FindBy(xpath = "//span[text()= 'Search']")
    private WebElement searchButton;

    public static EimAuditLogSearchPage initPage() {
        return new EimAuditLogSearchPage().get();
    }

    public void fillSearchForm(EimAuditLogSearch eimAuditLogSearch) {
        waits.waitForElementToBeClickable(performedBy);
        utils.fillTextField(performedBy, eimAuditLogSearch.getPerformedBy());
        utils.fillTextField(performedBetweenFrom, eimAuditLogSearch.getPerformedBetweenFrom());
        utils.fillTextField(performedBetweenTo, eimAuditLogSearch.getPerformedBetweenTo());
        utils.selectElementByVisibleText(action, eimAuditLogSearch.getAction());
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public List<String> getAuditLogTableColumns() {
        return utils.getColumnNamesFromTable(auditLogTable);
    }

    public boolean isPerformedByInputFieldVisible() {
        return utils.isElementPresent(performedBy);
    }

    public boolean isPerformedBetweenFromInputFieldVisible() {
        return utils.isElementPresent(performedBetweenFrom);
    }

    public boolean isPerformedBetweenToInputFieldVisible() {
        return utils.isElementPresent(performedBetweenTo);
    }

    public boolean isActionDropdownVisible() {
        return utils.isElementPresent(action);
    }

    public List<String> getActionDropdownOptions() {
        return new Select(action).getOptions().stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<String> getComments() {
        return auditLogTable.findElements(By.xpath(".//td[contains(@class, 'Comment')]"))
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }

    public List<String> getActions() {
        return auditLogTable.findElements(By.xpath(".//td[contains(@class, 'ActionName')]"))
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }

    public List<Map<String, String>> getCommonRowsInAuditLogTable(List<Map<String, String>> expected) {
        waits.waitForElementVisibility(auditLogTable);
        List<Map<String, String>> matchesTable = utils.getMapsFromTable(auditLogTable,
                auditLogTable.findElement(By.xpath(".//tr[contains(@id, 'Header')]")));
        return utils.getCommonRowsFromTwoMapLists(matchesTable, expected);
    }
}