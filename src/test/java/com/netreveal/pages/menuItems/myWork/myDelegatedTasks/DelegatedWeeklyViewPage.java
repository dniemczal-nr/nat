package com.netreveal.pages.menuItems.myWork.myDelegatedTasks;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class DelegatedWeeklyViewPage extends CommonNetRevealPage<DelegatedWeeklyViewPage> {
    public static DelegatedWeeklyViewPage initMyDelegatedTasksWeeklyViewPage() {
        return new DelegatedWeeklyViewPage().get();
    }

    @FindBy(xpath = "(//span[contains(@id,'TaskCreateNew')])[1]")
    private WebElement newTaskButton;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//textarea[contains(@id,'TaskDescription')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//input[contains(@name,'USER_NAME')]")
    private WebElement userNameField;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class,'UserNameResults')]/a)[1]")
    private WebElement firstDelegationResult;

    public void createNewTask() {
        waits.waitForElementToBeClickableAndClick(newTaskButton);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void delegateNewTask(String delegation) {
        waits.waitForElementVisibility(userNameField);
        userNameField.clear();
        userNameField.sendKeys("%" + delegation + "%");
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(firstDelegationResult);
    }

    public boolean isNewTaskPresent() {
        String path = "//td[contains(@class,'Task')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void accessSpecifiedTask() {
        String path = "//td[contains(@class,'Task')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public boolean isCorrectDelegationPresent(String delegation) {
        String path = "//span[contains(@class,'DelegatedTo')][contains(text(),'" + delegation + "')]";
        return utils.isElementPresent(By.xpath(path));
    }
}