package com.netreveal.pages.menuItems.administration;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.userPages.UserDetailsPage;
import com.netreveal.support.pages.User;
import com.netreveal.support.Waits;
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

    private Waits waits = new Waits();

    public static CreateUserPage initCreateUserPage() {
        return new CreateUserPage().get();
    }

    public UserDetailsPage saveCreatedUser() {
        clickSaveButton();
        return (UserDetailsPage) new UserDetailsPage().get();
    }

    public void fillUserFields(User user) {
        waits.waitForElementVisibility(loginField);
        user.fillTextField(loginField, user.getLogin());
        user.fillTextField(passwordField, user.getPassword());
        user.fillTextField(confirmPasswordField, user.getConfirmPassword());
        user.fillTextField(firstNameField, user.getFirstName());
        user.fillTextField(lastNameField, user.getLastName());
    }

    /**
    * Overloaded method to be used by UsersCreation.feature
    */
    public void fillUserFields(
            String login, String password, String confirmPassword, String firstName, String lastName) {
        waits.waitForElementVisibility(saveButton);
        loginField.sendKeys(login);

        try {
            Thread.sleep(500);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
        waits.waitForElementToBeClickableAndClick(passwordField);
        passwordField.sendKeys(password);

        try {
            Thread.sleep(500);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
        waits.waitForElementToBeClickableAndClick(confirmPasswordField);
        confirmPasswordField.sendKeys(confirmPassword);

        firstNameField.sendKeys(firstName);
        lastNameField.sendKeys(lastName);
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
}
