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

    @FindBy(xpath = "//td[@class=\"ALERT_IDENTIFIER sorting_1\"][1]")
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

    @FindBy(xpath = "//td[@class=\" TRANSACTIONS\"][1]//a")
    private WebElement firstMatchingContributingTransactionsView;

    @FindBy(xpath = "//td[@class=\"SOURCE_TXN_NUM sorting_1\"][1]")
    private WebElement firstMatchingIdFromContributingTransactions;

    @FindBy(xpath = "//td[@class=\" LINK_TYPE\"][1]")
    private WebElement firstMatchingLinkedAsFromContributingTransactions;

    @FindBy(xpath = "//td[@class=\" UNLINK_IMG_SRC_IMG\"][1]")
    private WebElement firstMatchingUnlinkFromContributingTransactions;

    @FindBy(id = "AML_Alert_ContributingTransactionsEIM__LinkTransactionsToCurrentAlert6_spanicon")
    private WebElement linkTransactionsToCurrentAlert;

    @FindBy(id = "AML_Alert_ContributingTransactions_interactiveListTable_processing")
    private WebElement contributingTransactionsTableProcessing;

    @FindBy(id = "imgAML_Alert_ContributingTransactions__EIM_AlertEntity_Unlink__AML_Alert_"
            + "ContributingTransactionsrow0")
    private WebElement unlinkTransactionFromAlertIcon;

    @FindBy(xpath = "//td[@class=\" check\"][1]")
    private WebElement firstMatchingContributingTransactionsCheckbox;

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
        descriptionFilter.clear();
        descriptionFilter.sendKeys(description);
        waits.waitForElementInvisibility(allAlertsTableProcessing);
    }

    public void clickOnTheFirstAlert() {
        waits.waitForElementToBeClickable(firstMatchingAlertIdentifier);
        firstMatchingAlertIdentifier.click();
    }

    public void clickOnTheFirstContributingTransactionsView() {
        waits.waitForElementToBeClickable(firstMatchingContributingTransactionsView);
        firstMatchingContributingTransactionsView.click();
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
        waits.waitForElementInvisibility(contributingTransactionsTableProcessing);
        return firstMatchingIdFromContributingTransactions.getText();
    }

    public String getFirstMatchingLinkedAsFromContributingTransactions() {
        waits.waitForElementInvisibility(contributingTransactionsTableProcessing);
        return firstMatchingLinkedAsFromContributingTransactions.getText();
    }

    public String getFirstMatchingUnlinkFromContributingTransactions() {
        waits.waitForElementInvisibility(contributingTransactionsTableProcessing);
        return firstMatchingUnlinkFromContributingTransactions.getText();
    }

    public void clickLinkTransactionsToCurrentAlert() {
        waits.waitForElementVisibility(firstMatchingIdFromContributingTransactions);
        if (linkTransactionsToCurrentAlert.isDisplayed()) {
            linkTransactionsToCurrentAlert.click();
        }
    }

    public void clickUnlinkTransactionFromAlertIcon() {
        waits.waitForElementToBeClickable(unlinkTransactionFromAlertIcon);
        unlinkTransactionFromAlertIcon.click();
    }

    public void clickFirstMatchingContributingTransactionsCheckbox() {
        waits.waitForElementToBeClickable(firstMatchingContributingTransactionsCheckbox);
        firstMatchingContributingTransactionsCheckbox.click();
    }
}