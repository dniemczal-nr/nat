package com.netreveal.pages.menuItems.watchlistManager.administration;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.ScenarioDataContainer;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

//FORBEASTCORE
public class ModelRepositoryPage extends CommonNetRevealPage<ModelRepositoryPage> {

    public static ModelRepositoryPage initModelRepositoryPage() {
        return new ModelRepositoryPage().get();
    }

    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

    @FindBy(xpath = "//a[@type='button']//span[contains(text(),'reate Snap')]")
    private WebElement createSnapshotButton;

    @FindBy(xpath = "//input[@type='text' and contains(@id,'odelName')]")
    private WebElement modelNameTextFieldInCreateSnapshotPopup;

    @FindBy(xpath = "//textarea[contains(@id,'odelDesc')]")
    private WebElement modelDescriptionTextFieldInCreateSnapshotPopup;

    @FindBy(xpath = "//div[contains(@id,'reate')]//a[@type='button']//span[contains(text(),'ave')]")
    private WebElement saveButtonInCreateSnapshotPopup;

    @FindBy(xpath = "//a[contains(@id,'ublishModel')and  contains(@id,'row0')]")
    private WebElement publishButtonInFirstRowOfProcessingGroups;

    @FindBy(xpath = "//select[@name='MODEL_ID']")
    private WebElement modelIdSelectInPublishModelPopup;

    @FindBy(xpath = "//p[contains(text(),'Workflow action completed.')]")
    private WebElement workflowActionCompletedMessage;

    @FindBy(xpath = "//span[contains(@id,'ublish') and contains(text(),'ublish')]")
    private WebElement publishModelButtonInPublishModelPopup;

    public void clickCreateSnapshotButton() {
        waits.waitForProcessingToFinish(processingTable);
        createSnapshotButton.click();
    }

    public void fillModelNameTextFieldInCreateSnapshotPopup(String text) {
        waits.waitForElementToBeClickable(modelNameTextFieldInCreateSnapshotPopup);
        modelNameTextFieldInCreateSnapshotPopup.clear();
        modelNameTextFieldInCreateSnapshotPopup.sendKeys(text);
    }

    public void fillDescriptionTextFieldInCreateSnapshotPopup(String text) {
        modelDescriptionTextFieldInCreateSnapshotPopup.clear();
        modelDescriptionTextFieldInCreateSnapshotPopup.sendKeys(text);
    }

    public void clickSaveButtonInCreateSnapshotPopup() {
        saveButtonInCreateSnapshotPopup.click();
    }

    public void clickPublishButtonInFirstRowOfProcessingGroups() {
        publishButtonInFirstRowOfProcessingGroups.click();
    }

    public void clickPublishModelButtonInPublishModelPopup() {
        publishModelButtonInPublishModelPopup.click();
    }

    public void chooseModelIdInPublishModelPopup(String textContainedInModelName) {
        waits.waitForProcessingToFinish(processingTable);
        String optionToChoose = driver.findElement(By.xpath("//option[contains(text(),'"
                + textContainedInModelName + "')]")).getText();
        utils.chooseValueFromSelectDropdown(modelIdSelectInPublishModelPopup, optionToChoose);
    }

    public boolean isActionCompletedMessageVisible() {
        waits.waitForProcessingToFinish(processingTable);
        return utils.isElementPresent(workflowActionCompletedMessage);
    }

    public boolean publishModelToProcessingGroup(String modelName) {
        waits.waitForProcessingToFinish(processingTable);
        clickPublishButtonInFirstRowOfProcessingGroups();
        chooseModelIdInPublishModelPopup(modelName);
        clickPublishModelButtonInPublishModelPopup();
        return isActionCompletedMessageVisible();
    }

    public void waitFor(String seconds) {
        try {
            waits.waitForSeconds(seconds);
        } catch (InterruptedException e) {
            throw new RuntimeException(e);
        }
    }

    public String logThatPublicationIsNotDone(int attempt) {
        String message = "Publication has NOT been made in the attempt. " + attempt + " attempts left.";
        logger.warn(message);
        return message;
    }

}