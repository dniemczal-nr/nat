package com.netreveal.pages.menuItems.administration;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;

public class UserListPage extends CommonNetRevealPage<UserListPage> {
    public static UserListPage initUserListPage() {
        return new UserListPage().get();
    }

    @FindBy(xpath = "//input[@title = 'Login']")
    private WebElement login;

    @FindBy(xpath = "//input[contains (@id, 'Login')]")
    private WebElement userFilterInput;

    @FindBy(xpath = "(//td[contains(@class, 'DISABLED')])[1]/img")
    private WebElement disabledTickImg;

    @FindBy(xpath = "(//td[contains(@class, 'DELETED')])[1]/img")
    private WebElement deletedTickImg;

    @FindBy(xpath = "//td[contains(@class, 'LOGIN')]/a[1]")
    private WebElement firstUserListed;

    @FindBy(xpath = "//span[contains(@id, 'Enable')]")
    private WebElement enableButton;

    @FindBy(xpath = "//span[contains(@id, 'UnDelete')]")
    private WebElement unDeleteButton;

    @FindBy(xpath = "//input[contains(@id, 'NeverDisabled')][2]")
    private WebElement neverDisableCheckbox;

    @FindBy(xpath = "//td[contains(@class, 'DISABLED')][1]")
    private WebElement userDisabledFlagHolder;

    @FindBy(xpath = "//td[contains(@class, 'DELETED')][1]")
    private WebElement userDeletedFlagHolder;

    public void searchAndEnterUserDetails(String username) {
        waits.waitForElementVisibility(By.xpath("//table[contains(@id, 'SearchResults')]/tbody/tr[1]"));
        waits.waitForElementToBeClickable(login);
        utils.fillTextField(login, username);

        processingWait();

        By loginHyperlink = By.xpath(
                "//td[contains(concat(' ',normalize-space(@class),' '),'LOGIN')]/a[text() = '"
                        + username.toLowerCase() + "']");
        waits.waitForElementToBeClickableAndClick(loginHyperlink);
    }

    private void processingWait() {
        By xpath = By.xpath("//div[contains(@id, 'interactiveListTable_processing')]");
        wait.until(ExpectedConditions.attributeContains(xpath, "style", "display: none"));
    }

    /**
     * check and solve the user disability
     */
    public boolean checkUserDisability(String user) {
        switch (user) {
            case "qa_l1_css_investigator":
            case "qa_wlm_user_administration":
                userFilterInput.clear();
                userFilterInput.sendKeys(user);
                waitProcessingToFinish();

                boolean disabledExist = doesElementExist(disabledTickImg);
                boolean deletedExist = doesElementExist(deletedTickImg);

                deblockUser();
                break;
            default:
                System.out.println("User does not exist");
        }
        return true;
    }

    private boolean deblockUser() {
        boolean disabledExist = doesElementExist(disabledTickImg);
        boolean deletedExist = doesElementExist(deletedTickImg);

        if (disabledExist && deletedExist) {
            performForDisabledAndDeleted();
            return true;
        } else if (!disabledExist && !deletedExist) {
            return true;
        } else if (disabledExist) {
            performForDisabledAndNotDeleted();
            return true;
        } else if (deletedExist) {
            performForNotDisabledAndDeleted();
            return true;
        }
        return true;
    }


    private void performForDisabledAndDeleted() {
        waits.waitForElementToBeClickableAndClick(firstUserListed);
        waits.waitForElementToBeClickableAndClick(enableButton);
        waits.waitForElementToBeClickableAndClick(unDeleteButton);
        waits.waitForElementToBeClickableAndClick(neverDisableCheckbox);
        clickSaveButton();
    }

    private void performForDisabledAndNotDeleted() {
        waits.waitForElementToBeClickableAndClick(firstUserListed);
        waits.waitForElementToBeClickableAndClick(enableButton);
        waits.waitForElementToBeClickableAndClick(neverDisableCheckbox);
        clickSaveButton();
    }

    private void performForNotDisabledAndDeleted() {
        waits.waitForElementToBeClickableAndClick(firstUserListed);
        waits.waitForElementToBeClickableAndClick(unDeleteButton);
        clickSaveButton();
    }

    public boolean doesElementExist(WebElement element) {
        try {
            return element.isDisplayed();
        } catch (NoSuchElementException e) {
            return false;
        }
    }
}