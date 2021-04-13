package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;

public class MyDelegatedTasksWeeklyViewPage extends CommonNetRevealPage<MyDelegatedTasksWeeklyViewPage> {

    public static MyDelegatedTasksWeeklyViewPage initMyDelegatedTasksWeeklyViewPage() {
        return new MyDelegatedTasksWeeklyViewPage().get();
    }

    /**
     * Available sections: Monday, Tuesday, Wednesday, Thursday, Friday
     */
    public void clickOnActionButtonInSection(String actionName, String sectionName) {
        switch (actionName) {
            case "Create New Task":
                waits.waitForElementToBeClickableAndClick(By.xpath("//a[not(contains(@class,'disabled'))]"
                        + "[contains(@id,'New')][contains(@id,'" + sectionName + "')]//img"));
                break;
            case "Mark as Done":
                waits.waitForElementToBeClickableAndClick(By.xpath("//a[not(contains(@class,'disabled'))]"
                        + "[contains(@id,'Done')][contains(@id,'" + sectionName + "')]//img"));
                break;
            case "Mark as To Do":
                waits.waitForElementToBeClickableAndClick(By.xpath("//a[not(contains(@class,'disabled'))]"
                        + "[contains(@id,'ToDo')][contains(@id,'" + sectionName + "')]//img"));
                break;
            case "Delete":
                waits.waitForElementToBeClickableAndClick(By.xpath("//a[not(contains(@class,'disabled'))]"
                        + "[contains(@id,'delete')][contains(@id,'" + sectionName + "')]//img"));
                break;
            default:
                System.out.println("Invalid action name");
                throw new IllegalArgumentException();
        }
    }

    public boolean isActionButtonPresentInSection(String actionName, String sectionName) {
        boolean isPresent;
        switch (actionName) {
            case "Create New Task":
                isPresent = utils.isElementPresent(By.xpath("//a[not(contains(@class,'disabled'))]"
                        + "[contains(@id,'New')][contains(@id,'" + sectionName + "')]//img"));
                break;
            case "Mark as Done":
                isPresent = utils.isElementPresent(By.xpath("//a[not(contains(@class,'disabled'))]"
                        + "[contains(@id,'Done')][contains(@id,'" + sectionName + "')]//img"));
                break;
            case "Mark as To Do":
                isPresent = utils.isElementPresent(By.xpath("//a[not(contains(@class,'disabled'))]"
                        + "[contains(@id,'ToDo')][contains(@id,'" + sectionName + "')]//img"));
                break;
            case "Delete":
                isPresent = utils.isElementPresent(By.xpath("//a[not(contains(@class,'disabled'))]"
                        + "[contains(@id,'delete')][contains(@id,'" + sectionName + "')]//img"));
                break;
            default:
                System.out.println("Invalid action name");
                throw new IllegalArgumentException();
        }
        return isPresent;
    }
}