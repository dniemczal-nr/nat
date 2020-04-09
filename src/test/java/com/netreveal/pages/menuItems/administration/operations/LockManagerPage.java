package com.netreveal.pages.menuItems.administration.operations;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class LockManagerPage extends CommonNetRevealPage<LockManagerPage> {
    public static LockManagerPage initLockManagerPage() {
        return new LockManagerPage().get();
    }

    @FindBy(xpath = "//select[contains(@name,\'workflowActionId\')]")
    private WebElement actionDropdown;

    @FindBy(xpath = "//input[contains(@id,\'lock_manager\')][contains(@name,\'allbox\')]")
    private WebElement checboxForAll;


    public void unlockAllLockedSessions() {
        checkAllSessions();
        waits.waitForElementVisibility(actionDropdown);
        utils.selectElementByVisibleText(actionDropdown, "Unlock Entities");
    }

    private void checkAllSessions() {
        waits.waitForElementVisibility(checboxForAll);
        if (!(checboxForAll.isSelected())) {
            checboxForAll.sendKeys(Keys.SPACE);
        }
    }
}
