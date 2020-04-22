package com.netreveal.pages.alertDetailsPages;

import org.apache.commons.lang.NotImplementedException;
import org.openqa.selenium.By;
import org.openqa.selenium.InvalidArgumentException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

public class AlertDetailsAmlPage extends AlertDetailsPage<AlertDetailsAmlPage> {
    public static AlertDetailsAmlPage initAlertDetailsAmlPage() {
        return new AlertDetailsAmlPage().get();
    }

    @FindBy(xpath = "//input[contains(@title,\"Time Period\")]")
    private WebElement timePeriodFilter;

    @FindBy(xpath = "//input[contains(@title,\"Scenario Name\")]")
    private WebElement scenarioNameFilter;

    @FindBy(xpath = "//input[contains(@title,\"Account ID\")]")
    private WebElement accountIdFilter;

    @FindBy(xpath = "//tr[1]/td[contains(@class,\"REASON_TIME_PERIOD\")]")
    private WebElement firstMatchingTimePeriod;

    @FindBy(xpath = "//tr[1]/td[contains(@class,\"REASON_NAME\")]")
    private WebElement firstMatchingScenarioName;

    @FindBy(xpath = "//tr[1]/td[contains(@class,\"ACCOUNT_SOURCE_REF_ID\")]")
    private WebElement firstMatchingAccountId;

    @FindBy(xpath = "//tr[1]/td[contains(@class,\"TRANSACTIONS\")]//a")
    private WebElement firstMatchingContributingTransactionsView;

    @FindBy(xpath = "//tr[1]/td[contains(@class,\"SOURCE_TXN_NUM\")]")
    private WebElement firstMatchingIdFromContributingTransactions;

    @FindBy(xpath = "//tr[1]/td[contains(@class,\"LINK_TYPE\")]")
    private WebElement firstMatchingLinkedAsFromContributingTransactions;

    @FindBy(xpath = "//tr[1]/td[contains(@class,\"UNLINK_IMG_SRC_IMG\")]")
    private WebElement firstMatchingUnlinkFromContributingTransactions;

    @FindBy(xpath = "//span[contains(@id,\"LinkTransactionsToCurrentAlert\")]")
    private WebElement linkTransactionsToCurrentAlert;

    @FindBy(xpath = "//img[contains(@id,\"Unlink\")]")
    private WebElement unlinkTransactionFromAlertIcon;

    @FindBy(xpath = "//tr[1]/td[contains(@class,\"check\")]")
    private WebElement firstMatchingContributingTransactionsCheckbox;

    @FindBy(id = "EIM_buttonSection_14_AlertsEIM_Toolbar_Item_1684_button20")
    private WebElement toolbarCreateNewCaseButton;

    @FindBy(id = "EIM_buttonSection_14_AlertsEIM_Toolbar_Item_1683_button50_spanicon")
    private WebElement toolbarMyCases;

    @FindBy(id = "outerSectionEIM_AlertKeyAction")
    private WebElement keyActionSection;

    @FindBy(xpath = "//a[contains(@id,\"AML__SMAlertManagement\")][contains(@id,\"tab\")]")
    private WebElement alertManagementTab;

    @FindBy(xpath = "//span[contains(@class, \"fieldspan\")][contains(@class, \"Identifier\")]")
    private WebElement alertsId;

    @FindBy(xpath = "//span[contains(@class, \"fieldspan\")][contains(@class, \"Status\")]")
    private WebElement alertsStatus;

    @FindBy(xpath = "//span[contains(@class, \"fieldspan\")][contains(@class, \"AssignedTo\")]")
    private WebElement assignedTo;

    @FindBy(xpath = "//span[contains(@class,\"fieldspan\")][contains(@class,\"CaseName\")]")
    private WebElement caseName;

    @FindBy(xpath = "//a[contains(@id,\"PeopleAndDates\")]")
    private WebElement peopleAndDatesDivider;

    @FindBy(id = "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Work10")
    private WebElement tasksButton;

    @FindBy(xpath = "//a[contains(@id, \"Notes\")][contains(@id, \"tab\")]")
    private WebElement notesTab;

    @FindBy(xpath = "//span[contains(@id,\"Notes\")][contains(@id,\"AddNote\")]")
    private WebElement addNoteIcon;

    @FindBy(xpath = "//textarea[contains(@id,\"Note\")][contains(@id,\"AddNote\")]")
    private WebElement addNotePopupText;

    @FindBy(xpath = "//span[contains(@id,\"Note\")][text()=\"Save\"]")
    private WebElement saveNoteButton;

    @FindBy(xpath = "//table[contains(@id,\"Notes\")]//tbody")
    private WebElement notesTable;

    @FindBy(xpath = "//input[@name=\"DUE_DATE\")]")
    private WebElement dueDate;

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
        waitForProcessingToFinish();
        scenarioNameFilter.clear();
        scenarioNameFilter.sendKeys(scenarioName);
        waitForProcessingToFinish();
        accountIdFilter.clear();
        accountIdFilter.sendKeys(accountId);
        waitForProcessingToFinish();
    }

    public void clickOnTheFirstContributingTransactionsView() {
        waits.waitForElementToBeClickableAndClick(firstMatchingContributingTransactionsView);
    }

    public String getFirstMatchingIdFromContributingTransactions() {
        waits.waitForElementInvisibility(getProcessing());
        waits.waitForElementVisibility(firstMatchingIdFromContributingTransactions);
        return firstMatchingIdFromContributingTransactions.getText();
    }

    public String getFirstMatchingLinkedAsFromContributingTransactions() {
        waits.waitForElementInvisibility(getProcessing());
        waits.waitForElementVisibility(firstMatchingLinkedAsFromContributingTransactions);
        return firstMatchingLinkedAsFromContributingTransactions.getText();
    }

    public String getFirstMatchingUnlinkFromContributingTransactions() {
        waits.waitForElementInvisibility(getProcessing());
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
    public void openAlertsCase() {
        openTab("Alert Management");
        waits.waitForElementVisibility(alertsId);
        if (utils.isElementPresent(caseName)) {
            caseName.click();
        }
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

    public String getDueDate() {
        openTab("Alert Management");
        waits.waitForElementVisibility(dueDate);
        return dueDate.getText();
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
                waits.waitForElementToBeClickableAndClick(alertManagementTab);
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

    @Override
    public List<String> getListOfVisibleKeyActions() {
        utils.maximiseSection(keyActionSection);
        return keyActionSection.findElements(By.xpath(".//span[contains(@id,\"_spanicon\")]")).stream()
                .map(element -> element.getText()).collect(Collectors.toList());
    }

    @Override
    public void editAlert(String field, String newValue) {
    }


    @Override
    public String getAlertsDueDate() {
        return "";
    }

    @Override
    public String getAlertsOrgUnit() {
        return "";
    }

    @Override
    public String getAlertsDescription() {
        return "";
    }
}