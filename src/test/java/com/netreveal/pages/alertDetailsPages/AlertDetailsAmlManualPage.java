package com.netreveal.pages.alertDetailsPages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class AlertDetailsAmlManualPage extends AlertDetailsPage<AlertDetailsAmlManualPage> {

    @FindBy(xpath = "//span[contains(@class, \"fieldspan\")][contains(@class, \"Identifier\")]")
    private WebElement alertsId;

    @FindBy(xpath = "//div[contains(@id,\"outerSectionAML\")][contains(@id,\"ManualAlertDetails\")]")
    private WebElement manualAlertDetailsSection;

    @FindBy(xpath = "//span[contains(@class,\"pairRight fieldspan_AML__Status\")]")
    private WebElement alertsStatus;

    @FindBy(xpath = "//span[contains(@class,\"pairRight fieldspan_AML__AssignedTo\")]")
    private WebElement assignedTo;

    @FindBy(xpath = "//a[contains(@id,\"PeopleAndDates\")]")
    private WebElement peopleAndDatesDivider;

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

    @FindBy(id = "EIM_buttonSection_14_AlertsEIM_Toolbar_Item_1684_button20")
    private WebElement toolbarCreateNewCaseButton;

    @FindBy(id = "EIM_buttonSection_14_AlertsEIM_Toolbar_Item_1683_button50_spanicon")
    private WebElement toolbarMyCases;

    @FindBy(xpath = "//textarea[@name=\"ALERT_TEXT\"]")
    private WebElement description;

    @FindBy(xpath = "//input[@name=\"DUE_DATE\")]")
    private WebElement dueDate;

    @FindBy(xpath = "//select[@name=\"ORGUNIT_ID\")]")
    private WebElement organizationUnit;

    @FindBy(xpath = "//span[text()='Save']")
    private WebElement saveButton;

    @FindBy(xpath = "//span[contains(@class, 'CaseName')]//b")
    private WebElement caseName;

    @FindBy(xpath = "//select[contains(@id, \"REASON_CODE_PARENT\")]")
    private WebElement alertCategory;

    @FindBy(xpath = "//select[contains(@id, \"REASON_CODE\") and not(contains(@id, \"PARENT\"))]")
    private WebElement alertSubCategory;

    @FindBy(xpath = "//select[contains(@id, \"ORGUNIT_ID\")]")
    private WebElement orgUnit;

    private String succesLabelCorrect = "CFG-20009 - Workflow action completed. ";

    public static AlertDetailsAmlManualPage initAlertDetailsManualPage() {
        return new AlertDetailsAmlManualPage().get();
    }

    public boolean verifyAlertCreatedSuccessfully() {
        return alertsId.getText().startsWith("A") && getSuccess().getText().matches(succesLabelCorrect);
    }

    private void openManualAlertDetailsSection() {
        if (utils.isElementPresent(By.xpath("//div[contains(@id,\"SectionAML__ManualAlertDetails\")]//"
                + "a[@title=\"Maximise\"]"))) {
            manualAlertDetailsSection.click();
        }
    }

    private void openPeopleAndDatesSection() {
        if (utils.isElementPresent(By.xpath("//a[contains(@id,\"AML__PeopleAndDates_RO\")]"
                + "//img[contains(@src, \"plus\")]"))) {
            peopleAndDatesDivider.click();
        }
    }

    public void chooseElementFromOrgUnit(String value) {
        utils.selectElementByVisibleText(orgUnit, value);
    }

    public void chooseElementFromAlertCategory(String value) {
        utils.selectElementByVisibleText(alertCategory, value);
    }

    public void chooseElementFromAlertSubCategory(String value) {
        utils.selectElementByVisibleText(alertSubCategory, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(orgUnit);
    }

    public int getNumberOfElementsFromAlertSubCategoryDropdown() {
        return utils.getNumberOfDropdownElements(alertSubCategory);
    }

    @Override
    public void addNote(String note) {
    }

    @Override
    public boolean isButtonOnToolbarVisible(String buttonName) {
        return false;
    }

    @Override
    public boolean isTabPresent(String tabName) {
        return false;
    }

    @Override
    public boolean isElementPresent(String element) {
        return false;
    }

    @Override
    public boolean findProvidedNotesText(String text) {
        return false;
    }

    @Override
    public List<WebElement> getRelatedAlerts() {
        return null;
    }

    @Override
    public String getAlertsId() {
        openManualAlertDetailsSection();
        waits.waitForElementVisibility(alertsId);
        return alertsId.getText();
    }

    @Override
    public String getAlertsStatus() {
        openManualAlertDetailsSection();
        openPeopleAndDatesSection();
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
    public String getOutcome(int rowNumber) {
        return null;
    }

    public String getCaseNameText() {
        waits.waitForElementVisibility(caseName);
        return caseName.getText();
    }

    @Override
    public void openAlertsCase() {
        openTab("Alert Details");
        waits.waitForElementVisibility(alertsId);
        if (utils.isElementPresent(caseName)) {
            caseName.click();
        }
    }

    @Override
    public void pickWatchlistEntry(int rowNumber) {
    }

    @Override
    public void setOutcome(String outcome, String comment) {
    }

    @Override
    public String getCompleteSwiftMessage() {
        return null;
    }

    @Override
    public int getNumberOfMatches() {
        return 0;
    }

    @Override
    public void maximizeSection(String section) {
    }

    public void editAlert(String field, String newFieldValue) {
        openManualAlertDetailsSection();
        waits.waitForElementVisibility(alertsId);
        switch (field) {
            case "Description":
                description.clear();
                description.sendKeys(newFieldValue);
                break;
            case "Due Date":
                dueDate.clear();
                dueDate.sendKeys(newFieldValue);
                break;
            case "Organization Unit":
                utils.selectElementByVisibleText(organizationUnit, newFieldValue);
                break;
            default:
                System.out.println("Choose field to edit");
        }
        saveButton.click();
        utils.waitForTableProcessingToFinish();
    }

    public String getAlertsDescription() {
        openManualAlertDetailsSection();
        waits.waitForElementVisibility(description);
        return description.getText();
    }

    public String getAlertsOrgUnit() {
        openManualAlertDetailsSection();
        waits.waitForElementVisibility(organizationUnit);
        return organizationUnit.getText();
    }

    public String getAlertsDueDate() {
        openManualAlertDetailsSection();
        waits.waitForElementVisibility(dueDate);
        return dueDate.getText();
    }
}