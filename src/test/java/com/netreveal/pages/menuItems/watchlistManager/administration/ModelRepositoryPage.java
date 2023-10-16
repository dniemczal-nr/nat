package com.netreveal.pages.menuItems.watchlistManager.administration;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.ScenarioDataContainer;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class ModelRepositoryPage extends CommonNetRevealPage<ModelRepositoryPage> {

    public static ModelRepositoryPage initModelRepositoryPage() {
        return new ModelRepositoryPage().get();
    }

    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

    @FindBy(xpath = "//a[@type='button']//span[contains(text(),'Create Snap')]")
    private WebElement createSnapshotButton;

    @FindBy(xpath = "//a[@type='button']//span[contains(text(),'Create Processing')]")
    private WebElement createProcessingGroupButton;

    @FindBy(xpath = "//span[contains(@class,'Name')]//input[contains(@id,'ProcessingGroup')]")
    private WebElement processingGroupNameInput;

    @FindBy(xpath = "//span[contains(@class,'Desc')]//textarea[contains(@id,'Desc')]")
    private WebElement processingGroupDescriptionTextarea;

    @FindBy(xpath = "//input[@type='text' and contains(@id,'ModelName')]")
    private WebElement modelNameTextFieldInCreateSnapshotPopup;

    @FindBy(xpath = "//textarea[contains(@id,'ModelDesc')]")
    private WebElement modelDescriptionTextFieldInCreateSnapshotPopup;

    @FindBy(xpath = "//div[contains(@id,'Create')]//a[@type='button']//span[contains(text(),'Save')]")
    private WebElement saveButtonInCreationPopup;

    @FindBy(xpath = "//a[contains(@id,'PublishModel') and contains(@id,'row0')]")
    private WebElement publishButtonInFirstRowOfProcessingGroups;

    @FindBy(xpath = "//select[@name='MODEL_ID']")
    private WebElement modelIdSelectInPublishModelPopup;

    @FindBy(xpath = "//p[contains(text(),'Workflow action completed.')]")
    private WebElement workflowActionCompletedMessage;

    @FindBy(xpath = "//span[contains(@id,'Publish') and contains(text(),'Publish')]")
    private WebElement publishModelButtonInPublishModelPopup;

    public void clickCreateSnapshotButton() {
        waits.waitForProcessingToFinish(processingTable);
        createSnapshotButton.click();
    }

    public void clickCreateProcessingGroupButton() {
        waits.waitForProcessingToFinish(processingTable);
        createProcessingGroupButton.click();
    }

    public void fillModelNameTextFieldInCreateSnapshotPopup(String text) {
        waits.waitForElementToBeClickable(modelNameTextFieldInCreateSnapshotPopup);
        modelNameTextFieldInCreateSnapshotPopup.clear();
        modelNameTextFieldInCreateSnapshotPopup.sendKeys(text);
    }

    public void fillProcessingGroupNameField(String text) {
        waits.waitForElementToBeClickable(processingGroupNameInput);
        processingGroupNameInput.clear();
        processingGroupNameInput.sendKeys(text);
    }

    public void fillProcessingGroupDescriptionTextField(String text) {
        waits.waitForElementToBeClickable(processingGroupDescriptionTextarea);
        processingGroupDescriptionTextarea.clear();
        processingGroupDescriptionTextarea.sendKeys(text);
    }

    public void fillDescriptionTextFieldInCreateSnapshotPopup(String text) {
        modelDescriptionTextFieldInCreateSnapshotPopup.clear();
        modelDescriptionTextFieldInCreateSnapshotPopup.sendKeys(text);
    }

    public void clickSaveButtonInCreationPopup() {
        saveButtonInCreationPopup.click();
    }

    public void clickPublishButtonInFirstRowOfProcessingGroups() {
        publishButtonInFirstRowOfProcessingGroups.click();
    }

    public void clickPublishButtonOfProcessingGroups(String processingGroupName) {
        String publishButtonXpath = "//a[contains(@id,'PublishModel')][preceding::td[contains(@class,'GROUP_NAME')"
                + "and text()='" + processingGroupName + "']]";
        waits.waitForElementToBeClickableAndClick(By.xpath(publishButtonXpath));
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

    public boolean publishModelToFirstProcessingGroup(String modelName) {
        waits.waitForProcessingToFinish(processingTable);
        clickPublishButtonInFirstRowOfProcessingGroups();
        chooseModelIdInPublishModelPopup(modelName);
        clickPublishModelButtonInPublishModelPopup();
        return isActionCompletedMessageVisible();
    }

    public boolean publishModelToProcessingGroup(String modelName, String processingGroup) {
        waits.waitForProcessingToFinish(processingTable);
        clickPublishButtonOfProcessingGroups(processingGroup);
        waits.waitForProcessingToFinish(processingTable);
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

    public String logThatPublicationIsNotDone(int attempt, String modelName) {
        String message = "Publication of model\"" + modelName + "\" has NOT been made in the attempt. " + attempt
                + " attempts left.";
        logger.warn(message);
        return message;
    }

}