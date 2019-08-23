package com.netreveal.pages;

import org.apache.commons.lang.NotImplementedException;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class AlertDetailsAmlPage extends AlertDetailsPage<AlertDetailsAmlPage> {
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

    @FindBy(id = "EIM_buttonSection_14_AlertsEIM_Toolbar_Item_1684_button20")
    private WebElement toolbarCreateNewCaseButton;

    @FindBy(id = "EIM_buttonSection_14_AlertsEIM_Toolbar_Item_1683_button50_spanicon")
    private WebElement toolbarMyCases;

    @FindBy(id = "EIM_AlertKeyActiontab")
    private WebElement keyActionStatus;

    @FindBy(id = "EIM_AlertKeyAction")
    private WebElement keyActionSection;

    @FindBy(id = "AML__Notes_v32tab")
    private WebElement notesTab;

    @FindBy(id = "AML__SMAlertManagement_v32tab")
    private WebElement alertManagement;

    @FindBy(id = "AML__Notes_v32AML__AddNote_v3210_spanicon")
    private WebElement addNoteIcon;

    @FindBy(id = "AML__AddNote_PopUp_v32__AML__Note_Edit_v32")
    private WebElement addNotePopupText;

    @FindBy(id = "AML__AddNote_PopUp_v32AML__AddNote_Save_v3220_spanicon")
    private WebElement saveNoteButton;

    @FindBy(xpath = "//*[@id=\"AML__SMAlertManagement_v32\"]//form/table/tbody/tr[1]/td[1]/span[2]")
    private WebElement alertsId;

    @FindBy(xpath = "//*[@id=\"AML__SMAlertManagement_v32\"]//form/table/tbody/tr[2]/td[1]/span[2]")
    private WebElement alertsStatus;

    @FindBy(xpath = "//*[@id=\"AML__SMAlertManagement_v32__AML__PeopleAndDates_RO_v32\"]"
            + "/table/tbody/tr[2]/td[2]/span[2]")
    private WebElement assignedTo;

    @FindBy(id = "AML__uAssignAlert_spanicon")
    private WebElement assignButton;

    @FindBy(id = "AML__PeopleAndDates_RO_v32")
    private WebElement peopleAndDatesDivider;

    @FindBy(id = "AML__Notes_v32_listTable")
    private WebElement notesTable;

    @FindBy(id = "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Work10")
    private WebElement tasksButton;

    public static final String sKeyActionsSectionXpath = "outerSectionEIM_AlertKeyAction";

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

    private void openPeopleAndDatesSection() {
        if (utils.isElementPresent(By.xpath("//*[@id=\"AML__PeopleAndDates_RO_v32\"]"
                + "//img[(contains(@src, 'minus'))]"))) {
            peopleAndDatesDivider.click();
        }
    }

    @Override
    public boolean isButtonOnToolbarVisible(String buttonName) {
        boolean isVisible;
        switch (buttonName) {
            case "Create New Case button":
                isVisible = utils.isElementPresent(toolbarCreateNewCaseButton);
                break;
            case "My Cases button":
                isVisible = utils.isElementPresent(toolbarMyCases);
                break;
            default:
                System.out.println("Toolbar button not found");
                throw new IllegalArgumentException();
        }
        return isVisible;
    }

    @Override
    public String getKeyActionStatus() {
        waits.waitForElementVisibility(keyActionStatus);
        return keyActionStatus.getText();
    }

    @Override
    public void addNote(String note) {
        addNoteIcon.click();
        waits.waitForElementVisibility(addNotePopupText);
        addNotePopupText.sendKeys(note);
        saveNoteButton.click();
    }

    @Override
    public String getAlertsId() {
        waits.waitForElementVisibility(alertsId);
        return alertsId.getText();
    }

    @Override
    public String getAlertsStatus() {
        waits.waitForElementVisibility(alertsStatus);
        return alertsStatus.getText();
    }

    @Override
    public String getAssignedToValue() {
        openPeopleAndDatesSection();
        waits.waitForElementVisibility(assignedTo);
        return assignedTo.getText();
    }

    @Override
    public void clickAssignButton() {
        waits.waitForElementVisibility(assignButton);
        assignButton.click();
    }

    @Override
    public String getAssignButtonText() {
        waits.waitForElementVisibility(assignButton);
        return assignButton.getText();
    }

    @Override
    public boolean isKeyActionButtonDisplayed(String buttonText) {
        waits.waitForElementVisibility(keyActionSection);
        try {
            return utils.isElementPresent(By.xpath("(" + sKeyActionsSectionXpath + "//span[text()='" + buttonText
                    + "']"));
        } catch (Exception e) {
            return false;
        }
    }

    @Override
    public void openTab(String tabName) {
        switch (tabName) {
            case "Notes":
                waits.waitForElementVisibility(notesTab);
                notesTab.click();
                break;
            case "Alert Management":
                waits.waitForElementVisibility(alertManagement);
                alertManagement.click();
                break;
            default:
                throw new IllegalArgumentException();
        }
        waitForProcessingToFinish();
    }

    @Override
    public void clickKeyActionButton(String buttonText) {
        waits.waitForElementVisibility(keyActionSection);
        keyActionSection.findElement(By.xpath("//span[text()='" + buttonText + "']")).click();
    }

    @Override
    public boolean isAddNoteIconVisible() {
        return utils.isElementPresent(addNoteIcon);
    }

    @Override
    public boolean findProvidedNotesText(String text) {
        String sNotesTableXpath = "//*[@id=\"AML__Notes_v32_listTable\"]";
        waits.waitForElementVisibility(By.xpath(sNotesTableXpath));
        int rowNum = 2;
        boolean found = false;
        while (!found) {
            if (notesTable.findElement(By.xpath(sNotesTableXpath + "/tr[" + rowNum + "]/td[3]"))
                    .getText().contains(text)) {
                found = true;
            }
            rowNum++;
        }
        return found;
    }

    @Override
    public boolean isElementPresent(String actionButtonName) {
        boolean isPresent = false;
        switch (actionButtonName) {
            case "Outcome":
                isPresent = utils.isElementPresent(tasksButton);
                break;
            default:
                System.out.println("Available buttons: Outcome");
        }
        return isPresent;
    }

    @Override
    public boolean isTabPresent(String tabName) {
        boolean isVisible;
        switch (tabName) {
            case "Notes Tab":
                isVisible = utils.isElementPresent(notesTab);
                break;
            default:
                System.out.println("Tab name not found");
                throw new IllegalArgumentException();
        }
        return isVisible;
    }

    @Override
    public List<WebElement> getRelatedAlerts() {
        throw new NotImplementedException("Related alerts for AML are not used for now");
    }
}