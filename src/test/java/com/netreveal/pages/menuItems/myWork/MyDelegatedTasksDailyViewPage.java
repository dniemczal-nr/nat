package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class MyDelegatedTasksDailyViewPage extends CommonNetRevealPage<MyDelegatedTasksDailyViewPage> {

    @FindBy(xpath = "//a[not(contains(@class,'disabled'))][contains(@id,'New')]//img")
    private WebElement createNewTaskButton;

    @FindBy(xpath = "//a[not(contains(@class,'disabled'))][contains(@id,'Done')]//img")
    private WebElement markAsDoneButton;

    @FindBy(xpath = "//a[not(contains(@class,'disabled'))][contains(@id,'ToDo')]//img")
    private WebElement markAsToDoButton;

    @FindBy(xpath = "//a[not(contains(@class,'disabled'))][contains(@id,'Delete')]//img")
    private WebElement deleteButton;

    public static MyDelegatedTasksDailyViewPage initMyDelegatedTasksDailyViewPage() {
        return new MyDelegatedTasksDailyViewPage().get();
    }

    public void clickOnActionButton(String actionName) {
        switch (actionName) {
            case "Create New Task":
                waits.waitForElementToBeClickableAndClick(createNewTaskButton);
                break;
            case "Mark as Done":
                waits.waitForElementToBeClickableAndClick(markAsDoneButton);
                break;
            case "Mark as To Do":
                waits.waitForElementToBeClickableAndClick(markAsToDoButton);
                break;
            case "Delete":
                waits.waitForElementToBeClickableAndClick(deleteButton);
                break;
            default:
                System.out.println("Invalid action name");
                throw new IllegalArgumentException();
        }
    }

    public boolean isActionButtonPresent(String actionName) {
        boolean isPresent;
        switch (actionName) {
            case "Create New Task":
                isPresent = utils.isElementPresent(createNewTaskButton);
                break;
            case "Mark as Done":
                isPresent = utils.isElementPresent(markAsDoneButton);
                break;
            case "Mark as To Do":
                isPresent = utils.isElementPresent(markAsToDoButton);
                break;
            case "Delete":
                isPresent = utils.isElementPresent(deleteButton);
                break;
            default:
                System.out.println("Invalid action name");
                throw new IllegalArgumentException();
        }
        return isPresent;
    }
}