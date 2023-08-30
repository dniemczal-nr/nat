package com.netreveal.pages.menuItems.myWork.myDelegatedTasks;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class DelegatedOverduePage extends CommonNetRevealPage<DelegatedOverduePage> {
    public static DelegatedOverduePage initMyDelegatedTasksOverduePage() {
        return new DelegatedOverduePage().get();
    }

    @FindBy(xpath = "//span[contains(@id,'CaseTaskNewTask')]")
    private WebElement newTaskButton;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//span[contains(@class,' cs-icon cs-icon-chevron-right')]")
    private WebElement goToNextPage;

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

    @FindBy(xpath = "//span[contains(@id,'ViewOverdue')]")
    private WebElement overdueViewButton;

    @FindBy(xpath = "//span[contains(@class,'chevron-right')]")
    private WebElement nextPageButton;

    public void createNewTask() {
        waits.waitForElementToBeClickableAndClick(newTaskButton);
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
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
        String sampleText = scenarioDataContainer.getValue("sampleText");
        String path = "//td[contains(@class,'Task')]//span[contains(text(),'" + sampleText + "')]";
        boolean isNextPagePresent = utils.isElementPresent(nextPageButton);
        if (!isNextPagePresent) {
            return utils.isElementPresent(By.xpath(path));
        } else {
            while (isNextPagePresent) {
                if (utils.isElementPresent(By.xpath(path))) {
                    return utils.isElementPresent(By.xpath(path));
                }
                if (utils.isElementPresent(nextPageButton) && nextPageButton.isDisplayed()) {
                    nextPageButton.click();
                    Thread.sleep(2000);
                }
                isNextPagePresent = utils.isElementPresent(nextPageButton);
            }
        }
        return utils.isElementPresent(By.xpath(path));
    }

    public void accessSpecifiedTask()  throws InterruptedException {
        String caseName = scenarioDataContainer.getValue("caseName");
        boolean found = false;
        String nextPageNumberButton = "//nav[contains(@class,'btn-group cs-pagination-btn-group ')]"
                    + "/span/following-sibling::a";
        boolean nextPagePresent = utils.isElementPresent(By.xpath(nextPageNumberButton));
        while (nextPagePresent && !found) {
            String path = "//td[contains(@class,'Task')]//span[contains(text(),'"
                            + scenarioDataContainer.getValue("sampleText") + "')]";

            waits.waitForElementToBeClickableAndClick(By.xpath(path));
            found = utils.isElementPresent(By.xpath(path));
            goToNextPage.click();
            utils.wait(3000);
            nextPagePresent = utils.isElementPresent(By.xpath(nextPageNumberButton));
        }
        String path = "//td[contains(@class,'Task')]//span[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }


    public boolean isCorrectDelegationPresent(String delegation) {
        String path = "//span[contains(@class,'DelegatedTo')]//span[contains(text(),'" + delegation + "')]";
        return utils.isElementPresent(By.xpath(path));
    }
}