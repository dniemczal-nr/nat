package com.netreveal.pages.alertDetailsPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

import static com.netreveal.support.ScenarioDataContainer.Property.*;

public abstract class AlertDetailsPage<T extends AlertDetailsPage<T>> extends CommonNetRevealPage<T> {

    @FindBy(xpath = "//div[contains(@class, 'dataTables_processing')]")
    private WebElement tableProcessing;

    @FindBy(xpath = "//span[contains(@id,'LinkToCase')]//img")
    private WebElement linkAlertToCaseIcon;

    @FindBy(xpath = "(//div[contains(@id,'outerSection')][contains(@id,'Key')])[1]")
    WebElement topKeyActionsSection;

    @FindBy(xpath = "(//div[contains(@id,'outerSection')][contains(@id,'Key')])[2]")
    WebElement bottomKeyActionsSection;

    @FindBy(xpath = "//a[@title='Save' and not(contains(@class, 'disabledButton'))]")
    private WebElement saveButtonEnabled;

    @FindBy(xpath = "//a[@title='Save' and contains(@class, 'disabledButton')]")
    private WebElement saveButtonDisabled;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id, 'KeyAction')]")
    private WebElement keyActionSection;

    /**
     *
     */
    public static AlertDetailsPage initAlertDetailsPage() {
        CommonNetRevealPage commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        AlertDetailsPage alertDetailsPage;
        switch (commonNetRevealPage.getFooter().getText()) {
            case "WLM__RTAlertDetails_Swift_EimInt_v46":
            case "NORD_WLM__Base_AlertDetails_Swift_EimInt_v46":
                alertDetailsPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
                break;
            case "WLM__BatchAlertDetails_Swift_EimInt_v46":
                alertDetailsPage = AlertDetailsWlmSwiftBatchPage.initAlertDetailsWlmSwiftBatchPage();
                break;
            case "AMLNORD__iAlertDetails_SM_v45":
            case "AML__iAlertDetails_SM_v45":
                alertDetailsPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
                break;
            case "AML__iAlertDetails_Manual_v32":
                alertDetailsPage = AlertDetailsAmlManualPage.initAlertDetailsManualPage();
                break;
            case "WLM__BatchAlertDetails_Subject_EimInt_v47":
                alertDetailsPage = AlertDetailsSaPepBatchPage.initAlertDetailsSaPepBatchPage();
                break;
            case "NORDWLM__RTAlertDetails":
                alertDetailsPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
                break;
            default:
                System.out.println("Can't find alert details page implementation. Actual screen footer: "
                        + commonNetRevealPage.getFooter().getText());
                throw new IllegalStateException();
        }
        return alertDetailsPage;
    }

    public abstract void addNote(String note);

    public abstract boolean isButtonOnToolbarVisible(String buttonName);

    public abstract boolean isTabPresent(String tabName);

    public abstract boolean isElementPresent(String element);

    public abstract boolean findProvidedNotesText(String text);

    public abstract List<WebElement> getRelatedAlerts();

    public abstract String getAlertsId();

    public abstract String getAlertsStatus();

    public abstract String getAssignedToValue();

    public abstract int getNumberOfMatches();

    public abstract void maximizeSection(String section);

    public abstract void openAlertsCase();

    public abstract void pickWatchlistEntry(int rowNumber);

    public abstract void setOutcome(String outcome, String comment);

    public void saveAlertsId() {
        scenarioDataContainer.putValue(alertId, getAlertsId());
    }

    public void saveAlertsStatus() {
        scenarioDataContainer.putValue(alertStatus, getAlertsStatus());
    }

    public void saveCompleteSwiftMessage() {
        scenarioDataContainer.putValue(completeSwiftMessage, getCompleteSwiftMessage());
    }

    public abstract String getCompleteSwiftMessage();

    WebElement getKeyActionsSection() {
        waits.waitForElementVisibility(topKeyActionsSection);
        if (utils.isElementPresent(bottomKeyActionsSection)) {
            return bottomKeyActionsSection;
        } else {
            return topKeyActionsSection;
        }
    }

    public boolean isKeyActionButtonDisplayed(String buttonText) {
        waits.waitForElementVisibility(topKeyActionsSection);
        try {
            return utils.isElementPresent(getKeyActionsSection().findElement(By.linkText(buttonText)));
        } catch (Exception e) {
            return false;
        }
    }

    public void clickKeyActionButton(String buttonText) {
        waits.waitForElementVisibility(topKeyActionsSection);
        WebElement keyActionsSection = getKeyActionsSection();
        if (utils.isElementPresent(By.xpath("//div[@class='collapsibleButtons full']"))) {
            utils.moveToElement(keyActionsSection.findElement(By.xpath(
                    ".//div[@class='collapsibleButtons full']")));
        }
        WebElement button = keyActionsSection.findElement(By.xpath(".//span[text()='" + buttonText + "']"));
        utils.moveToElement(button);
        waits.waitForElementToBeClickableAndClick(button);
    }

    public List<String> getListOfVisibleKeyActions() {
        waits.waitForElementVisibility(getKeyActionsSection());
        utils.maximiseSection(getKeyActionsSection());
        return getKeyActionsSection().findElements(By.xpath(".//span[contains(@id,'_spanicon')]")).stream()
                .map(element -> element.getText()).collect(Collectors.toList());
    }

    public Boolean isSaveButtonEnabled() {
        return utils.isElementPresent(saveButtonEnabled);
    }

    public boolean isSectionPresent(String sectionName) {
        waits.waitForElementVisibility(getKeyActionsSection());
        return utils.isElementPresent(By.xpath("//div[contains(@id, 'outerSection')]//a[contains(text(), '"
                + sectionName + "')]"));
    }

    public boolean isSectionMaximized(String sectionName) {
        waits.waitForElementVisibility(getKeyActionsSection());
        return utils.isElementPresent(By.xpath("//div[contains(@id, 'outerSection')]//a[contains(text(), '"
                + sectionName + "')]/ancestor::div//a[@title='Minimise']"));
    }

    public void openTab(String tabName) {
        WebElement tab = driver.findElement(By.linkText(tabName));
        waits.waitForElementToBeClickableAndClick(tab);
        tab = driver.findElement(By.linkText(tabName));
        utils.maximiseParentSection(tab);
        utils.waitForTableProcessingToFinish();
    }
}