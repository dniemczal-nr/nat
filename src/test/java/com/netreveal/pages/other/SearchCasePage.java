package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class SearchCasePage extends CommonNetRevealPage<SearchCasePage> {
    public static SearchCasePage initSearchCasePage() {
        return new SearchCasePage().get();
    }

    @FindBy(xpath = "//h1[normalize-space(text()='Search Cases')]")
    private WebElement searchCasesTitle;

    @FindBy(xpath = "//select[contains(@name, 'ORGUNIT')]")
    private WebElement organizationUnit;

    @FindBy(xpath = "//select[contains(@name, 'DOMAIN')]")
    private WebElement typeSubType;

    @FindBy(id = "Search")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class, 'SELECT_CASE')]/a)[1]")
    private WebElement firstCaseLink;

    public void validateUserPresentOnSearchCases() {
        waits.waitForElementVisibility(searchCasesTitle);
    }

    public void selectOrganizationUnit(String orgUnit) {
        waits.waitForElementVisibility(organizationUnit);
        utils.chooseValueFromSelectDropdown(organizationUnit, orgUnit);
    }

    public void selectTypeSubType(String typeSubTypeValue) {
        waits.waitForElementVisibility(typeSubType);
        utils.chooseValueFromSelectDropdown(typeSubType, typeSubTypeValue);
    }

    public void clickSearchButton() {
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForProcessingToFinish(processingTable);
    }

    public void selectTheFirstAvailableCase() {
        waits.waitForElementVisibility(firstCaseLink);
        waits.waitForElementToBeClickableAndClick(firstCaseLink);
    }
}