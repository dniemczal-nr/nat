package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class TaskDetailsPage extends CommonNetRevealPage<TaskDetailsPage> {

    @FindBy(xpath = "//select[@name = 'STATUS_ID']/option[@selected]")
    private WebElement taskStatus;

    public static TaskDetailsPage initTaskDetailsPage() {
        return new TaskDetailsPage().get();
    }

    public String getTaskStatus() {
        return taskStatus.getText();
    }
}
