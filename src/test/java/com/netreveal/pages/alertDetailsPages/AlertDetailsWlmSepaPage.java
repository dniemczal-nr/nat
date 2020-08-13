package com.netreveal.pages.alertDetailsPages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;

import java.util.List;

public class AlertDetailsWlmSepaPage extends AlertDetailsPage<AlertDetailsWlmSepaPage> {

    @FindBy(xpath = "//div[contains(@id,'outerSectionW') and contains(@id,'WatchRecord')]")
    private WebElement watchRecordInformationEntrySection;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id, 'KeyActions_Sepa')]"
            + "[not(contains(@id, 'Sepa_1'))]")
    private WebElement primaryKeyActionsSection;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id, 'KeyActions_Sepa_1')]")
    private WebElement bottomKeyActionsSection;

    @FindBy(xpath = "//a[contains(@id, 'CreateTaskButton')]")
    private WebElement createNewTaskButton;

    @FindBy(xpath = "//div[contains(@id, 'outerSectionNORDWLM_AlertDetailsAllMatches_EimInt_v46')]"
            + "/ul/li/a[@title = 'Maximise']")
    private WebElement allMatchesSectionMaximiseButton;

    @FindBy(xpath = "//div[contains(@id, 'outerSectionNORDWLM_AlertDetailsAllMatches_EimInt_v46')]"
            + "/ul/li/a[@title = 'Minimise']")
    private WebElement allMatchesSectionMinimiseButton;

    public static AlertDetailsWlmSepaPage initAlertDetailsWlmSepaPage() {
        return new AlertDetailsWlmSepaPage().get();
    }

    public List<WebElement> getListOfWatchRecordInformationEntrySectionGeneralDataFields() {
        return watchRecordInformationEntrySection.findElements(By.xpath(".//span[contains(@class,'pairLeft')]"));
    }

    public List<WebElement> getListOfWatchRecordInformationEntrySectionSpecificDataFields() {
        return watchRecordInformationEntrySection.findElements(By.xpath(".//span[contains(@class, 'pairRight')]//th"));
    }

    public List<WebElement> getListOfPrimaryKeyActions() {
        return primaryKeyActionsSection.findElements(By.xpath(".//span"));
    }

    public List<WebElement> getListOfBottomKeyActions() {
        return bottomKeyActionsSection.findElements(By.xpath(".//span"));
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
    public void openTab(String tabName) {
    }

    @Override
    public void maximizeSection(String section) {
        switch (section) {
            case "All Matches":
                if (!utils.isElementPresent(allMatchesSectionMinimiseButton)) {
                    waits.waitForElementToBeClickableAndClick(allMatchesSectionMaximiseButton);
                }
                break;
            default:
                break;
        }
    }

    @Override
    public void openAlertsCase() {
    }

    public void clickNewTaskButton() {
        maximizeSection("All Matches");
        wait.until(ExpectedConditions.visibilityOf(createNewTaskButton));

        try {
            Thread.sleep(500);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }

        waits.waitForElementToBeClickableAndClick(createNewTaskButton);
    }
}
