package com.netreveal.support;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class Workflows {
    @FindBy (xpath = "//div[@class = 'success' "
            + "and contains(normalize-space(text()), 'CFG-20009 - Workflow action completed.')]")
    private WebElement workflowActionSuccess;

    public boolean isWorkflowActionSuccessPresent() {
        return workflowActionSuccess.isDisplayed();
    }
}
