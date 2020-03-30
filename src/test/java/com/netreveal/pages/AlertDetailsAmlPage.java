package com.netreveal.pages;

import com.netreveal.support.Utils;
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

    @FindBy(xpath = "//a[contains(@id,\"AML__Notes\")][contains(@id,\"tab\")]")
    private WebElement notesTab;

    @FindBy(xpath = "//a[contains(@id,\"AML__SMAlertManagement\")][contains(@id,\"tab\")]")
    private WebElement alertManagement;

    @FindBy(xpath = "//span[contains(@id,\"AML__Notes\")][contains(@id,\"AML__AddNote\")]")
    private WebElement addNoteIcon;

    @FindBy(xpath = "//textarea[contains(@id,\"AML__AddNote_PopUp\")][contains(@id,\"AML__Note_Edit\")]")
    private WebElement addNotePopupText;

    @FindBy(xpath = "//span[contains(@id,\"AML__AddNote_PopUp\")][contains(@id,\"AddNote_Save\")]")
    private WebElement saveNoteButton;

    @FindBy(xpath = "//span[contains(@class,\"pairRight fieldspan_AML__AlertIdentifier\")]")
    private WebElement alertsId;

    @FindBy(xpath = "//span[contains(@class,\"pairRight fieldspan_AML__Status\")]")
    private WebElement alertsStatus;

    @FindBy(xpath = "//span[contains(@class,\"pairRight fieldspan_AML__AssignedTo\")]")
    private WebElement assignedTo;

    @FindBy(xpath = "//a[contains(@id,\"AML__PeopleAndDates_RO\")]")
    private WebElement peopleAndDatesDivider;

    @FindBy(xpath = "//table[contains(@id,\"AML__Notes\")][contains(@id,\"listTable\")]")
    private WebElement notesTable;

    @FindBy(id = "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Work10")
    private WebElement tasksButton;

    @FindBy(xpath = "//textarea[contains(@id,\"EIM_ReasonAndCommentEdit\")]")
    private WebElement addCommentField;

    @FindBy(id = "Save_spanicon")
    private WebElement addCommentSaveButton;

    @FindBy(xpath = "//label[contains(text(),\"Stay on this alert\")]")
    private WebElement stayOnThisAlert;

    @FindBy(xpath = "//label[contains(text(),\"Get next alert\")]")
    private WebElement getNextAlert;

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
        waits.waitForElementVisibility(firstMatchingIdFromContributingTransactions);
        return firstMatchingIdFromContributingTransactions.getText();
    }

    public String getFirstMatchingLinkedAsFromContributingTransactions() {
        waits.waitForElementInvisibility(contributingTransactionsTableProcessing);
        waits.waitForElementVisibility(firstMatchingLinkedAsFromContributingTransactions);
        return firstMatchingLinkedAsFromContributingTransactions.getText();
    }

    public String getFirstMatchingUnlinkFromContributingTransactions() {
        waits.waitForElementInvisibility(contributingTransactionsTableProcessing);
        waits.waitForElementVisibility(firstMatchingUnlinkFromContributingTransactions);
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
        if (utils.isElementPresent(By.xpath("//a[contains(@id,\"AML__PeopleAndDates_RO\")]"
                + "//img[contains(@src, \"plus\")]"))) {
            peopleAndDatesDivider.click();
        }
    }

    @Override
    public void workflowAddComment() {
        waits.waitForElementVisibility(addCommentField);
        addCommentField.sendKeys("test01");
        Utils utils = new Utils();
        if (utils.isElementPresent(stayOnThisAlert)) {
            stayOnThisAlert.click();
        }
        addCommentSaveButton.click();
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
        openTab("Alert Management");
        waits.waitForElementVisibility(alertsId);
        return alertsId.getText();
    }

    @Override
    public String getAlertsStatus() {
        openTab("Alert Management");
        waits.waitForElementVisibility(alertsStatus);
        return alertsStatus.getText();
    }

    @Override
    public String getAssignedToValue() {
        openTab("Alert Management");
        waits.waitForElementVisibility(alertsId);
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
        String sNotesTableXpath = "//table[contains(@id,\"AML__Notes\")][contains(@id,\"listTable\")]";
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