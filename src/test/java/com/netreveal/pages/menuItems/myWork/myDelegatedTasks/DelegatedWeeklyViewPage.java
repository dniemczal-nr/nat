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

    @FindBy(xpath = "//img[@alt='My Tasks']")
    private WebElement myTasks;

    @FindBy(xpath = "//span[contains(@id,'dailyTaskViewWeekly')]")
    private WebElement weeklyViewButton;

    @FindBy(xpath = "(//table/tbody/tr/td[contains(@class,'Task')]/a)[1]")
    private WebElement firstTask;

    @FindBy(xpath = "(//table/tbody/tr/th[4])[1]")
    private WebElement descriptionColumn;

    public void createNewTask() {
        Thread currentThread = Thread.currentThread();
        waits.waitForElementToBeClickableAndClick(newTaskButton);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("taskDescription" + currentThread.getId(), uniqueText);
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
        Thread currentThread = Thread.currentThread();
        String path = "//td[contains(@class,'Task')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("taskDescription" + currentThread.getId()) + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public boolean isCorrectDelegationPresent(String delegation) {
        String path = "//span[contains(@class,'DelegatedTo')]//span[contains(text(),'" + delegation + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isRememberedTaskPresent() {
        Thread currentThread = Thread.currentThread();
        int i = 2;
        boolean found = false;
        while (!found) {
            waits.waitForElementVisibility(firstTask);
            String nextPagePath = "//a[contains(@onclick,'GotoPage')][contains(@onclick,'Monday')][contains(text(),'"
                    + i + "')]";
            String path = "//tr[contains(@id,'Monday')]/td[contains(@class,'Task')]/a[contains(text(),'"
                    + scenarioDataContainer.getValue("taskDescription" + currentThread.getId()) + "')]";
            waits.waitForElementVisibility(descriptionColumn);
            found = utils.isElementPresent(By.xpath(path));
            if (found) {
                break;
            } else if (utils.isElementPresent(By.xpath(nextPagePath))) {
                waits.waitForElementToBeClickableAndClick(By.xpath(nextPagePath));
                String currentPagePath = "//form[contains(@onsubmit,'Monday')]"
                        + "//span[contains(@class,'currentPageNumber')][contains(text(),'" + i + "')]";
                waits.waitForElementVisibility(By.xpath(currentPagePath));
            } else {
                break;
            }
            i++;
        }
        return found;
    }
}