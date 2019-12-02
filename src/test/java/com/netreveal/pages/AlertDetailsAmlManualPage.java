package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class AlertDetailsAmlManualPage extends AlertDetailsPage<AlertDetailsAmlManualPage> {

    @FindBy(xpath = "//div[contains(@class, \"success\")]")
    private WebElement successLabel;

    @FindBy(xpath = "//span[contains(@class, \"pairRight fieldspan_AML__AlertIdentifier_RO\")]")
    private WebElement alertId;

    @FindBy(id = "AML__PeopleAndDates_RO_v32")
    private WebElement peopleAndDatesDivider;

    @FindBy(id = "EIM_buttonSection_14_AlertsEIM_Toolbar_Item_1684_button20")
    private WebElement toolbarCreateNewCaseButton;

    @FindBy(id = "EIM_buttonSection_14_AlertsEIM_Toolbar_Item_1683_button50_spanicon")
    private WebElement toolbarMyCases;

    private String succesLabelCorrect = "CFG-20009 - Workflow action completed. ";

    public static AlertDetailsAmlManualPage initAlertDetailsManualPage() {
        return new AlertDetailsAmlManualPage().get();
    }

    public boolean verifyAlertCreatedSuccessfully() {
        return alertId.getText().startsWith("A") && successLabel.getText().matches(succesLabelCorrect);
    }

    private void openPeopleAndDatesSection() {
        if (utils.isElementPresent(By.xpath("//a[contains(@id,\"AML__PeopleAndDates_RO_v32\")]"
                + "//img[(contains(@src, \"plus\"))]"))) {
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
        return null;
    }

    @Override
    public String getAlertsStatus() {
        return null;
    }

    @Override
    public String getAssignedToValue() {
        return null;
    }

    @Override
    public void clickKeyActionButton(String buttonText) {
    }

    @Override
    public void openTab(String tabName) {
    }

    @Override
    public void maximizeSection(String section) {
    }
}
