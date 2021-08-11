package com.netreveal.pages.menuItems.administration;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.userPages.UserDetailsPage;
import com.netreveal.support.Waits;
import com.netreveal.support.pages.User;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateUserPage extends CommonNetRevealPage<CreateUserPage> {

    @FindBy(id = "base_UserCreateSection__base_Users_Login")
    private WebElement loginField;

    @FindBy(id = "base_UserCreateSection__base_Users_Password")
    private WebElement passwordField;

    @FindBy(id = "base_UserCreateSection__base_Users_ConfirmPassword")
    private WebElement confirmPasswordField;

    @FindBy(id = "base_UserCreateSection__base_Users_FirstName")
    private WebElement firstNameField;

    @FindBy(id = "base_UserCreateSection__base_Users_LastName")
    private WebElement lastNameField;

    @FindBy(id = "save")
    private WebElement saveButton;

    @FindBy(id = "base_UserCreateSection__HOME_PAGE_ID")
    private WebElement homePageDropdown;

    @FindBy(id = "base_UserCreateSection__LANGUAGE_CODE")
    private WebElement languageDropdown;

    @FindBy(xpath = "//select[contains(@id, 'TIME_ZONE')]")
    private WebElement timeZoneDropdown;

    @FindBy(xpath = "//input[@name = 'PWD_EXPIRY_PERIOD']")
    private WebElement passwordExpiryField;

    private Waits waits = new Waits();

    public static CreateUserPage initCreateUserPage() {
        return new CreateUserPage().get();
    }

    public UserDetailsPage saveCreatedUser() {
        clickSaveButton();
        return (UserDetailsPage) new UserDetailsPage().get();
    }

    /**
     * Fills most common fields with data provided in data table on Create User screen.
     * Thread.sleep methods added to avoid an error on the screen - while entering the password, the cursor was
     * switching to login field and part of password was getting entered to the login field instead.
     */
    public void fillUserFields(User user) {
        waits.waitForElementVisibility(saveButton);
        user.fillTextField(loginField, user.getLogin());

        try {
            Thread.sleep(500);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }

        user.fillTextField(passwordField, user.getPassword());

        try {
            Thread.sleep(500);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }

        user.fillTextField(confirmPasswordField, user.getConfirmPassword());
        user.fillTextField(firstNameField, user.getFirstName());
        user.fillTextField(lastNameField, user.getLastName());
        if (user.getHomePage() != null) {
            utils.selectElementByVisibleText(homePageDropdown, user.getHomePage());
        }
        if (user.getTimeZone() != null) {
            utils.selectElementByVisibleText(timeZoneDropdown, user.getTimeZone());
        }
    }

    public void clickSaveButton() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void checkNeverDisabledCheckbox() {
        JavascriptExecutor js = (JavascriptExecutor) driver;
        js.executeScript("document.getElementById('base_UserCreateSection__base_Users_NeverDisabled')"
                + ".setAttribute('value', 'Y')");
    }

    public void chooseHomePage(String homePageNo) {
        waits.waitForElementToBeClickable(homePageDropdown);
        utils.selectElementByVisibleText(homePageDropdown, homePageNo);
    }

    public void setEnglishLanguage() {
        waits.waitForElementToBeClickable(languageDropdown);
        utils.selectElementByVisibleText(languageDropdown, "English");
    }

    public void setPasswordExpiryPeriodToZero() {
        waits.waitForElementToBeClickable(passwordExpiryField);
        utils.fillTextField(passwordExpiryField, "0");
    }
}
