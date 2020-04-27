package com.netreveal.pages.alertDetailsPages;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Utils;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

import static com.netreveal.support.ScenarioDataContainer.Property.alertId;
import static com.netreveal.support.ScenarioDataContainer.Property.alertStatus;

public abstract class AlertDetailsPage<T extends AlertDetailsPage<T>> extends CommonNetRevealPage<T> {

    /**
     *
     */
    public static AlertDetailsPage initAlertDetailsPage() {
        CommonNetRevealPage commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        AlertDetailsPage alertDetailsPage;
        switch (commonNetRevealPage.getFooter().getText()) {
            case "WLM__RTAlertDetails_Swift_EimInt_v46":
                alertDetailsPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
                break;
            case "WLM__BatchAlertDetails_Swift_EimInt_v46":
                alertDetailsPage = AlertDetailsWlmSwiftBatchPage.initAlertDetailsWlmSwiftBatchPage();
                break;
            case "NORD_WLM__Base_AlertDetails_Swift_EimInt_v46":
                alertDetailsPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
                break;
            case "AML__iAlertDetails_SM_v45":
                alertDetailsPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
                break;
            case "AML__iAlertDetails_Manual_v32":
                alertDetailsPage = AlertDetailsAmlManualPage.initAlertDetailsManualPage();
                break;
            case "WLM__BatchAlertDetails_Subject_EimInt_v47":
                alertDetailsPage = AlertDetailsSaPepBatchPage.initAlertDetailsSaPepBatchPage();
                break;
            default:
                System.out.println("Can't find alert details page implementation ");
                throw new IllegalStateException();
        }
        return alertDetailsPage;
    }

    @FindBy(xpath = "//div[contains(@class, \"dataTables_processing\")]")
    private WebElement tableProcessing;

    @FindBy(xpath = "//label[contains(text(),\"Stay on this alert\")]")
    private WebElement stayOnThisAlert;

    @FindBy(xpath = "//label[contains(text(),\"Get next alert\")]")
    private WebElement getNextAlert;

    @FindBy(xpath = "//textarea[contains(@id,\"ReasonAndComment\")]")
    private WebElement addCommentField;

    @FindBy(id = "Save_spanicon")
    private WebElement addCommentSaveButton;

    @FindBy(xpath = "//span[contains(@id,'LinkToCase')]//img")
    private WebElement linkAlertToCaseIcon;

    @FindBy(xpath = "//a[@title=\"Save\" and not(contains(@class, \"disabledButton\"))]")
    private WebElement saveButtonEnabled;

    @FindBy(xpath = "//a[@title=\"Save\" and contains(@class, \"disabledButton\")]")
    private WebElement saveButtonDisabled;

    @FindBy(xpath = "//div[contains(@id, \"outerSection\") and contains(@id, \"KeyAction\")]")
    private WebElement keyActionSection;

    public abstract void addNote(String note);

    public abstract boolean isButtonOnToolbarVisible(String buttonName);

    public abstract boolean isKeyActionButtonDisplayed(String buttonText);

    public abstract boolean isTabPresent(String tabName);

    public abstract boolean isElementPresent(String element);

    public abstract boolean findProvidedNotesText(String text);

    public abstract List<WebElement> getRelatedAlerts();

    public abstract String getAlertsId();

    public abstract String getAlertsStatus();

    public abstract String getAssignedToValue();

    public abstract void clickKeyActionButton(String buttonText);

    public abstract void openTab(String tabName);

    public abstract void maximizeSection(String section);

    public void saveAlertsId() {
        scenarioDataContainer.putValue(alertId, getAlertsId());
    }

    public void saveAlertsStatus() {
        scenarioDataContainer.putValue(alertStatus, getAlertsStatus());
    }

    public void waitForProcessingToFinish() {
        try {
            waits.waitForElementVisibility(tableProcessing, 5);
            waits.waitForElementInvisibility(tableProcessing);
        } catch (Exception ignored) {
        }
    }

    public void workflowAddComment() {
        waits.waitForElementVisibility(addCommentField);
        addCommentField.sendKeys("test01");
        Utils utils = new Utils();
        if (utils.isElementPresent(stayOnThisAlert)) {
            stayOnThisAlert.click();
        }
        addCommentSaveButton.click();
    }

    public Boolean isSaveButtonEnabled() {
        if (utils.isElementPresent(saveButtonEnabled)) {
            return true;
        } else if (utils.isElementPresent(saveButtonDisabled)) {
            return false;
        }
        return null;
    }

    public List<String> getListOfVisibleKeyActions() {
        utils.maximiseSection(keyActionSection);
        return keyActionSection.findElements(By.xpath(".//span[contains(@id,\"_spanicon\")]")).stream()
                .map(element -> element.getText()).collect(Collectors.toList());
    }
}