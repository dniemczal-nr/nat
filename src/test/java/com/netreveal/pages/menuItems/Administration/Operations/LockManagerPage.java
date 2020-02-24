package com.netreveal.pages.menuItems.Administration.Operations;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class LockManagerPage extends CommonNetRevealPage<LockManagerPage> {
    public static LockManagerPage initLockManager() {
        return new LockManagerPage().get();
    }

    @FindBy(xpath = "//*[contains(@type,\'checkbox\')]")
    private WebElement checkbox;

    @FindBy(xpath = "//*[contains(@name,\'workflowActionId\')]")
    private WebElement dropdown;

    @FindBy(xpath = "//a[*[contains(.,\'Perform\')]]")
    private WebElement performButton;

    public void unlockSessions() {
        waits.waitForElementToBeClickableAndClick(checkbox);
        selectElementByVisibleText(dropdown,"Unlock Entities");
        waits.waitForElementToBeClickableAndClick(performButton);
    }

}
