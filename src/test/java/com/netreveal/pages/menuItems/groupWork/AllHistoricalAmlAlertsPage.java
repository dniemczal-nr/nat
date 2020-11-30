package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.AllHistoricalAmlAlerts;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AllHistoricalAmlAlertsPage extends CommonNetRevealPage<AllHistoricalAmlAlertsPage> {

    @FindBy(xpath = "//span[contains(@id,'Search_spanicon')]")
    private WebElement searchButton;

    @FindBy(xpath = "//input[contains(@id,'SearchAlertId')]")
    private WebElement alertIdTextBox;

    @FindBy(xpath = "//input[contains(@id,'CaseIdentifier')]")
    private WebElement caseIdTextBox;

    @FindBy(xpath = "//a[contains(@id,'LinkedTo')]")
    private WebElement linkedToSectionButton;

    @FindBy(xpath = "//a[contains(@id,'SupplementaryAttributes')]")
    private WebElement supplementaryAttributesSectionButton;

    @FindBy(xpath = "//table[contains(@id,'interactiveListTable')]")
    private WebElement alertsTable;

    @FindBy(xpath = "(//td[contains(@class,'ALERT')]/a[text()])[1]")
    private WebElement firstAlertIdValue;

    @FindBy(xpath = "(//td[contains(@class,'CUSTOMER')]/a[text()])[1]")
    private WebElement firstCustomerNameValue;

    @FindBy(xpath = "(//td[contains(@class,'CASE')]/a[text()])[1]")
    private WebElement firstCaseNameValue;

    public static AllHistoricalAmlAlertsPage initAllHistoricalAmlAlertsPage() {
        return new AllHistoricalAmlAlertsPage().get();
    }

    private void openLinkedToSection() {
        waits.waitForElementVisibility(linkedToSectionButton);
        if (utils.isElementPresent(By.xpath("//a[contains(@id,'LinkedTo')]/img[contains(@src,'plus')]"))) {
            linkedToSectionButton.click();
        }
    }

    private void openSupplementaryAttributesSection() {
        waits.waitForElementVisibility(supplementaryAttributesSectionButton);
        if (utils.isElementPresent(By.xpath("//a[contains(@id,'Supplementary')]/img[contains(@src,'plus')]"))) {
            supplementaryAttributesSectionButton.click();
        }
    }

    public void fillInSearchFields(AllHistoricalAmlAlerts allHistoricalAmlAlerts) {
        openLinkedToSection();
        openSupplementaryAttributesSection();
        utils.fillTextField(alertIdTextBox, allHistoricalAmlAlerts.getAlertId());
        utils.fillTextField(caseIdTextBox, allHistoricalAmlAlerts.getCaseId());
    }

    public void clickOnSearch() {
        searchButton.click();
    }

    public void clickOnFirstValueInAlertsTable(String value) {
        utils.waitForTableProcessingToFinish();
        switch (value) {
            case "Alert ID":
                waits.waitForElementToBeClickableAndClick(firstAlertIdValue);
                break;
            case "Customer Name":
                waits.waitForElementToBeClickableAndClick(firstCustomerNameValue);
                break;
            case "Case Name":
                waits.waitForElementToBeClickableAndClick(firstCaseNameValue);
                break;
            default:
                break;
        }
    }
}