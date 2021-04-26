package com.netreveal.pages.alertDetailsPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AmlAlertTasksPage extends CommonNetRevealPage<AmlAlertTasksPage> {

    @FindBy(xpath = "//a[contains(@id,'Done')]//img")
    private WebElement markAsDoneButton;

    @FindBy(xpath = "//a[contains(@id,'ToDo')]//img")
    private WebElement markAsToDoButton;

    @FindBy(xpath = "//a[contains(@id,'Delete')]//img")
    private WebElement deleteButton;

    @FindBy(xpath = "//a[contains(@id,'NewTask')]//img")
    private WebElement newTaskButton;

    public static AmlAlertTasksPage initAmlAlertTasksPage() {
        return new AmlAlertTasksPage().get();
    }

    public boolean isActionButtonPresent(String actionName) {
        switch (actionName) {
            case "New Task":
                return utils.isElementPresent(newTaskButton);
            case "Mark as Done":
                return utils.isElementPresent(markAsDoneButton);
            case "Mark as To Do":
                return utils.isElementPresent(markAsToDoButton);
            case "Delete":
                return utils.isElementPresent(deleteButton);
            default:
                System.out.println("Invalid action name");
                throw new IllegalArgumentException();
        }
    }
}
