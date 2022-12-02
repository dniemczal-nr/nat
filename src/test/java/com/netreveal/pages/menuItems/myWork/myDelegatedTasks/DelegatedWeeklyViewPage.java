package com.netreveal.pages.menuItems.myWork.myDelegatedTasks;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class DelegatedWeeklyViewPage extends CommonNetRevealPage<DelegatedWeeklyViewPage> {
    public static DelegatedWeeklyViewPage initMyDelegatedTasksWeeklyViewPage() {
        return new DelegatedWeeklyViewPage().get();
    }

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

    @FindBy(xpath = "//img[@alt='My Tasks']")
    private WebElement myTasks;

    @FindBy(xpath = "//span[contains(@id,'dailyTaskViewWeekly')]")
    private WebElement weeklyViewButton;

    public void createNewTask() {
        String today = java.time.LocalDateTime.now().getDayOfWeek().toString().toLowerCase();
        String output = today.substring(0, 1).toUpperCase() + today.substring(1);
        System.out.println(output);
        String newTaskButton = "//span[contains(@id,'TaskCreateNew')][contains(@id,'" + output + "')]";
        waits.waitForElementToBeClickableAndClick(driver.findElement(By.xpath(newTaskButton)));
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

    public boolean isNewTaskPresent() throws InterruptedException {
        String today = java.time.LocalDateTime.now().getDayOfWeek().toString().toLowerCase();
        String output = today.substring(0, 1).toUpperCase() + today.substring(1);
        System.out.println(output);
        String todayNextButton = "//form[contains(@onsubmit,'" + output + "')]//span[contains(@class,'chevron-right')]";
        String path = "//td[contains(@class,'Task')]//span[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        boolean isNextPagePresent = utils.isElementPresent(By.xpath(todayNextButton));
        int counter = 0;
        if (!isNextPagePresent) {
            return utils.isElementPresent(By.xpath(path));
        } else {
            while (isNextPagePresent && counter < 20) {
                boolean found = utils.isElementPresent(By.xpath(path));
                if (found) {
                    return utils.isElementPresent(By.xpath(path));
                } else if (utils.isElementPresent(By.xpath(todayNextButton))) {
                    waits.waitForElementToBeClickableAndClick(By.xpath(todayNextButton));
                    waits.waitForProcessingToFinish(processingTable);
                    counter++;
                }
                isNextPagePresent = utils.isElementPresent(By.xpath(todayNextButton));
            }
        }
        return utils.isElementPresent(By.xpath(path));
    }

    public void accessSpecifiedTask() {
        String path = "//td[contains(@class,'Task')]//span[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public boolean isCorrectDelegationPresent(String delegation) {
        String path = "//span[contains(@class,'DelegatedTo')]//span[contains(text(),'" + delegation + "')]";
        return utils.isElementPresent(By.xpath(path));
    }
}