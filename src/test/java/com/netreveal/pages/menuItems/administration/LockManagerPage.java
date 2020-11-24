package com.netreveal.pages.menuItems.administration;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.LockManager;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class LockManagerPage extends CommonNetRevealPage<LockManagerPage> {
    @FindBy(xpath = "//td/input[contains(@type, 'checkbox')]")
    private List<WebElement> checkboxes;

    @FindBy(xpath = "//textarea[contains(@id, 'Comment')]")
    private WebElement commentField;

    @FindBy(xpath = "//table[contains(@id, 'lock_manager')]")
    private WebElement lockedEntityTable;

    @FindBy(xpath = "//select[contains(@id, 'Action')]")
    private WebElement workflowActionDropdown;

    @FindBy(xpath = "//span[text()='Perform']")
    private WebElement performButton;

    @FindBy(xpath = "//input[@name='allbox']")
    private WebElement checkAllEntries;

    public static LockManagerPage initLockManagerPage() {
        return new LockManagerPage().get();
    }

    public void checkFirstRow() {
        waits.waitForElementVisibility(lockedEntityTable);
        checkboxes.get(0).click();
    }

    public void selectAllLocks() {
        if (utils.isElementPresent(lockedEntityTable)) {
            waits.waitForElementToBeClickableAndClick(checkAllEntries);
        }
    }

    public void fillWorkflowForm(LockManager lockManager) {
        waits.waitForElementVisibility(lockedEntityTable);
        utils.fillTextField(commentField, lockManager.getWorkflowComment());
        utils.selectElementByVisibleText(workflowActionDropdown, lockManager.getWorkflowAction());
        performButton.click();
    }

    public void unlockEntities() {
        if (utils.isElementPresent(lockedEntityTable)) {
            waits.waitForElementVisibility(commentField);
            utils.fillTextField(commentField, "AutoTestComment");
            utils.selectElementByVisibleText(workflowActionDropdown, "Unlock Entities");
            performButton.click();
        }
    }
}
