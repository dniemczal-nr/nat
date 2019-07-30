package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AlertDetailsAmlPage  extends CommonNetRevealPage<AlertDetailsAmlPage> {
    public static AlertDetailsAmlPage initAlertDetailsAmlPage() {
        return new AlertDetailsAmlPage().get();
    }

    @FindBy(id = "AML__SMAlertDetectionDetails_v45_interactiveListTable_AML_"
            + "SMAlertDetDetailsReasonTimePeriod_filterCell_0")
    private WebElement timePeriodFilter;

    @FindBy(id = "AML__SMAlertDetectionDetails_v45_interactiveListTable_processing")
    private WebElement alertDetailsTableProcessing;

    @FindBy(id = "AML__SMAlertDetectionDetails_v45_interactiveListTable_AML_SMAlertDetDetailsScenarioName_filterCell_0")
    private WebElement scenarioNameFilter;

    @FindBy(id = "AML__SMAlertDetectionDetails_v45_interactiveListTable_EIM_AlertAccountsrcID_filterCell_0")
    private WebElement accountIdFilter;

    @FindBy(xpath = "//td[contains(@class,\"REASON_TIME_PERIOD\")][1]")
    private WebElement firstMatchingTimePeriod;

    @FindBy(xpath = "//td[contains(@class,\"REASON_NAME\")][1]")
    private WebElement firstMatchingScenarioName;

    @FindBy(xpath = "//td[contains(@class,\"ACCOUNT_SOURCE_REF_ID\")][1]")
    private WebElement firstMatchingAccountId;

    @FindBy(xpath = "//td[contains(@class,\"TRANSACTIONS\")][1]//a")
    private WebElement firstMatchingContributingTransactionsView;

    @FindBy(id = "AML_Alert_ContributingTransactions_interactiveListTable_processing")
    private WebElement contributingTransactionsTableProcessing;

    @FindBy(xpath = "//td[contains(@class,\"SOURCE_TXN_NUM\")][1]")
    private WebElement firstMatchingIdFromContributingTransactions;

    @FindBy(xpath = "//td[contains(@class,\"LINK_TYPE\")][1]")
    private WebElement firstMatchingLinkedAsFromContributingTransactions;

    @FindBy(xpath = "//td[contains(@class,\"UNLINK_IMG_SRC_IMG\")][1]")
    private WebElement firstMatchingUnlinkFromContributingTransactions;

    @FindBy(id = "AML_Alert_ContributingTransactionsEIM__LinkTransactionsToCurrentAlert6_spanicon")
    private WebElement linkTransactionsToCurrentAlert;

    @FindBy(id = "imgAML_Alert_ContributingTransactions__EIM_AlertEntity_Unlink__AML_Alert_"
            + "ContributingTransactionsrow0")
    private WebElement unlinkTransactionFromAlertIcon;

    @FindBy(xpath = "//td[contains(@class,\"check\")][1]")
    private WebElement firstMatchingContributingTransactionsCheckbox;

    public String getFirstMatchingTimePeriod() {
        return firstMatchingTimePeriod.getText();
    }

    public String getFirstMatchingScenarioName() {
        return firstMatchingScenarioName.getText();
    }

    public String getFirstMatchingAccountId() {
        return firstMatchingAccountId.getText();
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

    public void clickOnTheFirstContributingTransactionsView() {
        waits.waitForElementToBeClickable(firstMatchingContributingTransactionsView);
        firstMatchingContributingTransactionsView.click();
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

    public void clickFirstMatchingContributingTransactionsCheckbox() {
        waits.waitForElementToBeClickable(firstMatchingContributingTransactionsCheckbox);
        firstMatchingContributingTransactionsCheckbox.click();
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
}