package com.netreveal.pages.alertDetailsPages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.stream.Collectors;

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

    @FindBy(id = "outerSectionEIM_AlertKeyAction")
    private WebElement keyActionSection;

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

    @FindBy(xpath = "//textarea[@name=\"ALERT_TEXT\")]")
    private WebElement description;

    @FindBy(xpath = "//input[@name=\"DUE_DATE\")]")
    private WebElement dueDate;

    @FindBy(xpath = "//select[@name=\"ORGUNIT_ID\")]")
    private WebElement organizationUnit;

    @FindBy(xpath = "//span[contains(@id,\"Save\")]")
    private WebElement saveButton;

    @FindBy(xpath = "//span[contains(@class, 'CaseName')]//b")
    private WebElement caseName;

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

    @Override
    public void addNote(String note) {
    }

    @Override
    public boolean isButtonOnToolbarVisible(String buttonName) {
        return false;
    }

    @Override
    public boolean isKeyActionButtonDisplayed(String buttonText) {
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

    public String getCaseNameText() {
        waits.waitForElementVisibility(caseName);
        return caseName.getText();
    }

    @Override
    public void clickKeyActionButton(String buttonText) {
        waits.waitForElementVisibility(keyActionSection);
        keyActionSection.findElement(By.linkText(buttonText)).click();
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
    public void openTab(String tabName) {
    }

    @Override
    public void maximizeSection(String section) {
    }

    @Override
    public List<String> getListOfVisibleKeyActions() {
        utils.maximiseSection(keyActionSection);
        return keyActionSection.findElements(By.xpath(".//span[contains(@id,\"_spanicon\")]")).stream()
                .map(element -> element.getText()).collect(Collectors.toList());
    }

    @Override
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
                Select orgUnit = new Select(organizationUnit);
                orgUnit.selectByVisibleText(newFieldValue);
                break;
            default:
                System.out.println("Choose field to edit");
        }
        saveButton.click();
        waitForProcessingToFinish();
    }

    @Override
    public String getAlertsDescription() {
        openManualAlertDetailsSection();
        waits.waitForElementVisibility(description);
        return description.getText();
    }

    @Override
    public String getAlertsOrgUnit() {
        openManualAlertDetailsSection();
        waits.waitForElementVisibility(organizationUnit);
        return organizationUnit.getText();
    }

    @Override
    public String getAlertsDueDate() {
        openManualAlertDetailsSection();
        waits.waitForElementVisibility(dueDate);
        return dueDate.getText();
    }
}