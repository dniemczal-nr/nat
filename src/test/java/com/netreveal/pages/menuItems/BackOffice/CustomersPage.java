package com.netreveal.pages.menuItems.BackOffice;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CustomersPage extends CommonNetRevealPage<CustomersPage> {
    public static CustomersPage initCustomersPage() {
        return new CustomersPage().get();
    }

    @FindBy(id = "EIM_SearchCustomer__EIM_SearchCustomerName_7")
    private WebElement customerNameField;

    @FindBy(xpath = "//td[contains(@class,\"CUSTOMER_NAME\")][1]/a")
    private WebElement firstMatchingCustomerName;

    @FindBy(xpath = "//td[contains(@class,\"ALERT_IDENTIFIER\")][1]/a")
    private WebElement firstMatchingAlertIdentifier;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(id = "EIM_SearchCustomer__EIM_SearchCustomerSourceRefId")
    private WebElement customerIdField;

    @FindBy(id = "EIM_SubjectDetAlertsHeadAlertstab")
    private WebElement alertsTab;

    @FindBy(id = "EIM_CustomerAlerts_AllAlerts_interactiveListTable_EIM_AlertShortDescription_filterCell_0")
    private WebElement descriptionFilter;

    @FindBy(id = "EIM_CustomerAlerts_AllAlerts_interactiveListTable_processing")
    private WebElement allAlertsTableProcessing;

    public boolean verifyCustomerExists(String customerName) {
        waits.waitForElementToBeClickable(customerNameField);
        customerNameField.clear();
        customerNameField.sendKeys(customerName.toUpperCase());
        searchButton.click();
        waits.waitForElementVisibility(firstMatchingCustomerName);
        return firstMatchingCustomerName.getText().equals(customerName.toUpperCase());
    }

    public void findCustomerById(String customerId) {
        waits.waitForElementVisibility(customerIdField);
        customerIdField.clear();
        customerIdField.sendKeys(customerId);
        searchButton.click();
        waits.waitForElementToBeClickable(firstMatchingCustomerName);
        firstMatchingCustomerName.click();
    }

    public void openAlertsTab() {
        waits.waitForElementToBeClickable(alertsTab);
        alertsTab.click();
    }

    public void alertTabInsertFilterCriteria(String description) {
        waits.waitForElementVisibility(descriptionFilter);
        descriptionFilter.clear();
        descriptionFilter.sendKeys(description);
        waits.waitForElementInvisibility(allAlertsTableProcessing);
    }

    public void clickOnTheFirstAlert() {
        waits.waitForElementToBeClickable(firstMatchingAlertIdentifier);
        firstMatchingAlertIdentifier.click();
    }
}