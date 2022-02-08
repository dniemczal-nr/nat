package com.netreveal.pages.menuItems.myWork.myDelegatedTasks;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class DelegatedDailyViewPage extends CommonNetRevealPage<DelegatedDailyViewPage> {

    @FindBy(xpath = "//span[contains(@id,'CaseTaskNewTask')]")
    private WebElement newTaskButton;

    @FindBy(xpath = "//textarea[contains(@id,'TaskDescription')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//input[contains(@name,'USER_NAME')]")
    private WebElement userNameField;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class,'UserNameResults')]/a)[1]")
    private WebElement firstDelegationResult;

    @FindBy(xpath = "//img[@alt='My Tasks']")
    private WebElement myTasks;

    @FindBy(xpath = "//a[@title='Go To Next Page ']")
    private WebElement nextPageButton;

    @FindBy(xpath = "//div[@id='load']")
    private WebElement loading;

    public static DelegatedDailyViewPage initMyDelegatedTasksDelegatedDailyViewPage() {
        return new DelegatedDailyViewPage().get();
    }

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
        String sampleText = scenarioDataContainer.getValue("sampleText");
        String path = "//td[contains(@class,'Task')]//span[contains(text(),'" + sampleText + "')]";
        boolean isNextPagePresent = utils.isElementPresent(nextPageButton);
        if (!isNextPagePresent) {
            return utils.isElementPresent(By.xpath(path));
        } else {
            while (isNextPagePresent) {
                System.out.println(path);
                System.out.println(utils.isElementPresent(By.xpath(path)));
                if (utils.isElementPresent(By.xpath(path))) {
                    return utils.isElementPresent(By.xpath(path));
                }
                if (utils.isElementPresent(nextPageButton) && nextPageButton.isDisplayed()) {
                    nextPageButton.click();
                    waits.waitForElementInvisibility(loading);
                }
                isNextPagePresent = utils.isElementPresent(nextPageButton);
            }
        }
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isCorrectDelegationPresent(String delegation) {
        String path = "//input[contains(@name,'DELEGATETO')][@value='" + delegation + "']";
        return utils.isElementPresent(By.xpath(path));
    }

    public void accessSpecifiedTask() {
        String path = "//td[contains(@class,'Task')]//span[contains(text(),'" + scenarioDataContainer
                .getValue("sampleText") + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }
}