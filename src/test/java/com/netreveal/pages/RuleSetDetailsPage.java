package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class RuleSetDetailsPage extends CommonNetRevealPage<RuleSetDetailsPage> {

    @FindBy(xpath = "//select[@name = 'DOMAIN_ID']")
    private WebElement domainDropdownEditable;

    @FindBy(xpath = "//input[@name = 'RULE_NAME']")
    private WebElement ruleNameFirstCellEditable;

    @FindBy(xpath = "(//tr[contains(@id, 'RuleListrow')]//input[@type = 'checkbox'])[1]")
    private WebElement normalizationRulesTableFirstRowCheckbox;

    public static RuleSetDetailsPage initRuleSetDetailsPage() {
        return new RuleSetDetailsPage().get();
    }

    public void selectOptionFromDomainDropdown(String option) {
        waits.waitForElementVisibility(domainDropdownEditable);
        utils.selectElementByVisibleText(domainDropdownEditable, option);
    }

    public boolean isRuleNameFieldClickable() {
        waits.waitForElementToBeClickableAndClick(ruleNameFirstCellEditable);
        return true;
    }

    public boolean isCheckboxPresentInNormalizationRulesTable() {
        return utils.isElementPresent(normalizationRulesTableFirstRowCheckbox);
    }
}
