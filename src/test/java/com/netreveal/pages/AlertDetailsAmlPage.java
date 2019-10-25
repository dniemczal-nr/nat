package com.netreveal.pages;

import org.apache.commons.lang.NotImplementedException;
import org.openqa.selenium.By;
import org.openqa.selenium.InvalidArgumentException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class AlertDetailsAmlPage extends AlertDetailsPage<AlertDetailsAmlPage> {
    public static AlertDetailsAmlPage initAlertDetailsAmlPage() {
        return new AlertDetailsAmlPage().get();
    }

    @FindBy(xpath = "//div[contains(@id,\"AML__SMAlertDetectionDetails\")]"
            + "[contains(@id,\"interactiveListTable_processing\")]")
    private WebElement alertDetailsTableProcessing;

    @FindBy(xpath = "//div[contains(@id,\"AML_Alert_ContributingTransactions\")]"
            + "[contains(@id,\"interactiveListTable_processing\")]")
    private WebElement contributingTransactionsTableProcessing;

    @FindBy(xpath = "//input[contains(@id,\"AML__SMAlertDetectionDetails\")]"
            + "[contains(@id,\"interactiveListTable_AML_SMAlertDetDetailsReasonTimePeriod_filterCell\")]")
    private WebElement timePeriodFilter;

    @FindBy(xpath = "//input[contains(@id,\"AML__SMAlertDetectionDetails\")]"
            + "[contains(@id,\"interactiveListTable_AML_SMAlertDetDetailsScenarioName_filterCell\")]")
    private WebElement scenarioNameFilter;

    @FindBy(xpath = "//input[contains(@id,\"AML__SMAlertDetectionDetails\")]"
            + "[contains(@id,\"interactiveListTable_EIM_AlertAccountsrcID_filterCell\")]")
    private WebElement accountIdFilter;

    @FindBy(xpath = "//td[contains(@class,\"REASON_TIME_PERIOD\")][1]")
    private WebElement firstMatchingTimePeriod;

    @FindBy(xpath = "//td[contains(@class,\"REASON_NAME\")][1]")
    private WebElement firstMatchingScenarioName;

    @FindBy(xpath = "//td[contains(@class,\"ACCOUNT_SOURCE_REF_ID\")][1]")
    private WebElement firstMatchingAccountId;

    @FindBy(xpath = "//td[contains(@class,\"TRANSACTIONS\")][1]//a")
    private WebElement firstMatchingContributingTransactionsView;

    @FindBy(xpath = "//td[contains(@class,\"SOURCE_TXN_NUM\")][1]")
    private WebElement firstMatchingIdFromContributingTransactions;

    @FindBy(xpath = "//td[contains(@class,\"LINK_TYPE\")][1]")
    private WebElement firstMatchingLinkedAsFromContributingTransactions;

    @FindBy(xpath = "//td[contains(@class,\"UNLINK_IMG_SRC_IMG\")][1]")
    private WebElement firstMatchingUnlinkFromContributingTransactions;

    @FindBy(xpath = "//span[contains(@id,\"AML_Alert_ContributingTransactionsEIM__LinkTransactionsToCurrentAlert\")]")
    private WebElement linkTransactionsToCurrentAlert;

    @FindBy(id = "imgAML_Alert_ContributingTransactions__EIM_AlertEntity_Unlink__AML_Alert_"
            + "ContributingTransactionsrow0")
    private WebElement unlinkTransactionFromAlertIcon;

    @FindBy(xpath = "//td[contains(@class,\"check\")][1]")
    private WebElement firstMatchingContributingTransactionsCheckbox;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1683\")]")
    private WebElement toolbarMyCases;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1684\")]")
    private WebElement toolbarCreateNewCaseButton;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1685\")]")
    private WebElement toolbarMyTasksButton;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1686\")]")
    private WebElement toolbarCreateNewAlertButton;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1688\")]")
    private WebElement toolbarMyAlertsButton;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1690\")]")
    private WebElement toolbarMyNotificationsButton;

    @FindBy(id = "EIM_AlertKeyActiontab")
    private WebElement keyActionStatus;

    @FindBy(id = "outerSectionEIM_AlertKeyAction")
    private WebElement keyActionSection;

    @FindBy(xpath = "//a[contains(@id,\"AML__Notes\")][contains(@id,\"tab\")]")
    private WebElement notesTab;

    @FindBy(xpath = "//a[contains(@id,\"AML__SMAlertManagement\")][contains(@id,\"tab\")]")
    private WebElement alertManagement;

    @FindBy(xpath = "//span[contains(@id,\"AML__Notes\")][contains(@id,\"AddNote\")]")
    private WebElement addNoteIcon;

    @FindBy(xpath = "//textarea[contains(@id,\"AML__AddNote_PopUp\")][contains(@id,\"AML__Note_Edit\")]")
    private WebElement addNotePopupText;

    @FindBy(xpath = "//span[contains(@id,\"AML__AddNote_PopUp\")][contains(@id,\"AML__AddNote_Save\")]")
    private WebElement saveNoteButton;

    @FindBy(xpath = "//span[contains(@class,\"pairRight fieldspan_AML__AlertIdentifier\")]")
    private WebElement alertsId;

    @FindBy(xpath = "//span[contains(@class,\"pairRight fieldspan_AML__Status\")]")
    private WebElement alertsStatus;

    @FindBy(xpath = "//span[contains(@class,\"pairRight fieldspan_AML__AssignedTo\")]")
    private WebElement assignedTo;

    @FindBy(xpath = "//a[contains(@id,\"AML__PeopleAndDates\")]")
    private WebElement peopleAndDatesDivider;

    @FindBy(xpath = "//table[contains(@id,\"AML__Notes\")][contains(@id,\"listTable\")]")
    private WebElement notesTable;

    @FindBy(xpath = "//span[contains(@id,\"EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Work10\")]")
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
        waits.waitForElementToBeClickableAndClick(firstMatchingContributingTransactionsView);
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
        waits.waitForElementToBeClickableAndClick(firstMatchingContributingTransactionsCheckbox);
    }

    public void clickLinkTransactionsToCurrentAlert() {
        waits.waitForElementVisibility(firstMatchingIdFromContributingTransactions);
        if (linkTransactionsToCurrentAlert.isDisplayed()) {
            linkTransactionsToCurrentAlert.click();
        }
    }

    public void clickUnlinkTransactionFromAlertIcon() {
        waits.waitForElementToBeClickableAndClick(unlinkTransactionFromAlertIcon);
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
    public void maximizeSection(String section) {
        switch (section) {
            case "Key Action Section":
                utils.maximiseSection(keyActionSection);
                break;
            default:
                throw new InvalidArgumentException("Can't find section to maximize");
        }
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
                waits.waitForElementToBeClickableAndClick(notesTab);
                break;
            case "Alert Management":
                waits.waitForElementToBeClickableAndClick(alertManagement);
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
    public boolean isElementPresent(String element) {
        boolean isPresent = false;
        switch (element) {
            case "Tasks":
                isPresent = utils.isElementPresent(tasksButton);
                break;
            case "Add Note Icon":
                isPresent = utils.isElementPresent(addNoteIcon);
                break;
            default:
                System.out.println("Available buttons: Tasks");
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