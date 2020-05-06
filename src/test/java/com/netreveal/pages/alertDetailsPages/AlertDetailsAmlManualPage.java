package com.netreveal.pages.alertDetailsPages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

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

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
    }

    public void chooseElementFromOrgUnit(String value) {
        selectElementByVisibleText(orgUnit, value);
    }

    public void chooseElementFromAlertCategory(String value) {
        selectElementByVisibleText(alertCategory, value);
    }

    public void chooseElementFromAlertSubCategory(String value) {
        selectElementByVisibleText(alertSubCategory, value);
    }

    private Integer getNumberOfDropdownElements(WebElement webElement) {
        Select dropdown = new Select(webElement);
        List<WebElement> elementsList = dropdown.getOptions();
        return elementsList.size();
    }

    public Integer getNumberOfElementsFromOrgUnitDropdown() {
        return getNumberOfDropdownElements(orgUnit);
    }

    public Integer getNumberOfElementsFromAlertSubCategoryDropdown() {
        return getNumberOfDropdownElements(alertSubCategory) - 1;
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
    public void openTab(String tabName) {
    }

    @Override
    public void maximizeSection(String section) {
    }
}
