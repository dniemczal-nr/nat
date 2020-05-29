package com.netreveal.pages;

import com.netreveal.support.EimAuditLogSearch;
import com.netreveal.support.Utils;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.stream.Collectors;

public class EimAuditLogSearchPage extends CommonNetRevealPage<EimAuditLogSearchPage> {

    @FindBy(xpath = "//span[text()= 'Search']")
    private WebElement searchButton;

    @FindBy(xpath = "//input[contains(@id, 'PerformedBy')]")
    private WebElement performedBy;

    @FindBy(xpath = "//select[contains(@id, 'ACTION')]")
    private WebElement action;

    @FindBy(xpath = "//input[contains(@id, 'FROM')]")
    private WebElement performedBetweenFrom;

    @FindBy(xpath = "//input[contains(@id, 'TO')]")
    private WebElement performedBetweenTo;

    @FindBy(xpath = "//table[contains(@id, 'AuditLog')]//tbody")
    private WebElement auditLogTable;

    public static EimAuditLogSearchPage initPage() {
        return new EimAuditLogSearchPage().get();
    }

    public void fillSearchForm(EimAuditLogSearch eimAuditLogSearch) {
        utils.fillTextField(performedBy, eimAuditLogSearch.getPerformedBy());
        utils.fillTextField(performedBetweenFrom, eimAuditLogSearch.getPerformedBetweenFrom());
        utils.fillTextField(performedBetweenTo, eimAuditLogSearch.getPerformedBetweenTo());
        utils.selectElementByVisibleText(action, eimAuditLogSearch.getAction());
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public List<String> getAuditLogTableColumns() {
        return Utils.getColumnNamesFromTable(auditLogTable);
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
        List<String> l = auditLogTable.findElements(By.xpath(".//td[contains(@class, 'Comment')]"))
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
        System.out.println(l);
        return l;
    }
}
