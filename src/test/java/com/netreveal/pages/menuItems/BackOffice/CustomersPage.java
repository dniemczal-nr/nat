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

    @FindBy(xpath = "//td[@class=\" CUSTOMER_NAME\"][1]")
    private WebElement firstMatchingCustomerName;

    @FindBy(xpath = "//td[@class=\" ALERT_IDENTIFIER\"][1]")
    private WebElement firstMatchingAlertIdentifier;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(id = "EIM_SearchCustomer__EIM_SearchCustomerSourceRefId")
    private WebElement customerIdField;

    @FindBy(id = "EIM_SubjectDetAlertsHeadAlertstab")
    private WebElement alertsTab;

    @FindBy(xpath = "//td[@class=\" REASON_TIME_PERIOD\"][1]")
    private WebElement firstMatchingTimePeriod;

    @FindBy(xpath = "//td[@class=\" REASON_NAME\"][1]")
    private WebElement firstMatchingScenarioName;

    @FindBy(xpath = "//td[@class=\" ACCOUNT_SOURCE_REF_ID\"][1]")
    private WebElement firstMatchingAccountId;

    @FindBy(id = "AML__SMAlertDetectionDetails_v45_interactiveListTable_AML_"
            + "SMAlertDetDetailsReasonTimePeriod_filterCell_0")
    private WebElement timePeriodFilter;

    @FindBy(id = "AML__SMAlertDetectionDetails_v45_interactiveListTable_AML_SMAlertDetDetailsScenarioName_filterCell_0")
    private WebElement scenarioNameFilter;

    @FindBy(id = "AML__SMAlertDetectionDetails_v45_interactiveListTable_EIM_AlertAccountsrcID_filterCell_0")
    private WebElement accountIdFilter;

    @FindBy(id = "AML__SMAlertDetectionDetails_v45_interactiveListTable_processing")
    private WebElement alertDetailsTableProcessing;

    @FindBy(id = "EIM_CustomerAlerts_AllAlerts_interactiveListTable_EIM_AlertShortDescription_filterCell_0")
    private WebElement descriptionFilter;

    @FindBy(id = "EIM_CustomerAlerts_AllAlerts_interactiveListTable_processing")
    private WebElement allAlertsTableProcessing;

    @FindBy(xpath = "//td[@class=\" TRANSACTIONS\"][1]")
    private WebElement firstMatchingContributingTransactions;

    @FindBy(xpath = "//td[@class=\" TRANSACTION_ID\"][1] < DO SPRAWDZENIA-")
    private WebElement firstMatchingIdFromContributingTransactions;

    @FindBy(xpath = "//td[@class=\" LINKED_AS\"][1] < TO TEZ")
    private WebElement firstMatchingLinkedAsFromContributingTransactions;

    @FindBy(xpath = "//td[@class=\" UNLINK\"][1] < I TO")
    private WebElement firstMatchingUnlinkFromContributingTransactions;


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

    public void alertScoreTabInsertFilterCriteria(String timePeriod, String scenarioName, String accountId) {
        waits.waitForElementVisibility(timePeriodFilter);
        timePeriodFilter.clear();
        timePeriodFilter.sendKeys(timePeriod);
        waits.waitForElementInvisibility(alertDetailsTableProcessing);
        scenarioNameFilter.clear();
        scenarioNameFilter.sendKeys(scenarioName);
        waits.waitForElementInvisibility(alertDetailsTableProcessing);
        accountIdFilter.clear();
        accountIdFilter.sendKeys(accountId);
        waits.waitForElementInvisibility(alertDetailsTableProcessing);
    }

    public void alertTabInsertFilterCriteria(String description) {
        waits.waitForElementVisibility(descriptionFilter);
        descriptionFilter.sendKeys(description);
        waits.waitForElementInvisibility(allAlertsTableProcessing);
    }

    public void clickOnTheFirstAlert() {
        waits.waitForElementToBeClickable(firstMatchingAlertIdentifier);
        firstMatchingAlertIdentifier.click();
    }

    public void clickOnTheFirstContributingTransactionsView() {
        waits.waitForElementToBeClickable(firstMatchingContributingTransactions);
        firstMatchingContributingTransactions.click();
    }

    public String getFirstMatchingTimePeriod() {
        return firstMatchingTimePeriod.getText();
    }

    public String getFirstMatchingScenarioName() {
        return firstMatchingScenarioName.getText();
    }

    public String getFirstMatchingAccountId() {
        return firstMatchingAccountId.getText();
    }

    public String getFirstMatchingIdFromContributingTransactions() {
        return firstMatchingIdFromContributingTransactions.getText();
    }

    public String getFirstMatchingLinkedAsFromContributingTransactions() {
        return firstMatchingLinkedAsFromContributingTransactions.getText();
    }

    public String getFirstMatchingUnlinkFromContributingTransactions() {
        return firstMatchingUnlinkFromContributingTransactions.getText();
    }

}