package com.netreveal.pages.menuItems.administration.operations;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.ElementClickInterceptedException;
import org.openqa.selenium.TimeoutException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class LockManagerPage extends CommonNetRevealPage<LockManagerPage> {

    @FindBy(xpath = "//input[contains(@id, 'LockedEntityId')]")
    private WebElement lockedEntityIdFilterField;

    @FindBy(xpath = "//div[contains(text(),'Showing 1 to 1 records')]")
    private WebElement recordFoundInfoText;

    @FindBy(xpath = "//table[contains(@id, 'lock_manager')]//td[contains(@class, 'check')]//label")
    private WebElement firstEntityCheckbox;

    @FindBy(xpath = "//span[contains(@id, 'delete')]")
    private WebElement deleteLockButton;

    public static LockManagerPage initLockManagerPage() {
        return new LockManagerPage().get();
    }

    public void searchForLockedMinorGroupAndDeleteIt() {
        waits.waitForElementVisibility(lockedEntityIdFilterField);
        utils.filterResultsByColumnAndValue("Locked Entity Id",
                scenarioDataContainer.getValue("lockedEntityIdMinorGroup"));
        try {
            waits.waitForElementVisibility(recordFoundInfoText);
            waits.waitForElementToBeClickableAndClick(firstEntityCheckbox);
            waits.waitForElementToBeClickableAndClick(deleteLockButton);
        } catch (TimeoutException | ElementClickInterceptedException e) {
            System.out.println("No entity found");
        }
    }

    public void searchForLockedCaseAndDeleteIt() {
        waits.waitForElementVisibility(lockedEntityIdFilterField);
        utils.filterResultsByColumnAndValue("Locked Entity Id",
                scenarioDataContainer.getValue("lockedEntityIdCase"));
        try {
            waits.waitForElementVisibility(recordFoundInfoText);
            waits.waitForElementToBeClickableAndClick(firstEntityCheckbox);
            waits.waitForElementToBeClickableAndClick(deleteLockButton);
        } catch (TimeoutException | ElementClickInterceptedException e) {
            System.out.println("No entity found");
        }
    }

    public void searchForLockedDisclosureAndDeleteIt() {
        waits.waitForElementVisibility(lockedEntityIdFilterField);
        utils.filterResultsByColumnAndValue("Locked Entity Id",
                scenarioDataContainer.getValue("disclosureId"));
        try {
            waits.waitForElementVisibility(recordFoundInfoText);
            waits.waitForElementToBeClickableAndClick(firstEntityCheckbox);
            waits.waitForElementToBeClickableAndClick(deleteLockButton);
        } catch (TimeoutException | ElementClickInterceptedException e) {
            System.out.println("No entity found");
        }
    }

    public void searchForCustomerIdAndDeleteIt(String customerId) {
        waits.waitForElementVisibility(lockedEntityIdFilterField);
        utils.filterResultsByColumnAndValue("Locked Entity Id", customerId);
        try {
            waits.waitForElementVisibility(recordFoundInfoText, 5);
            waits.waitForElementToBeClickableAndClick(firstEntityCheckbox);
            waits.waitForElementToBeClickableAndClick(deleteLockButton);
        } catch (TimeoutException | ElementClickInterceptedException e) {
            System.out.println("No entity found");
        }
    }
}
