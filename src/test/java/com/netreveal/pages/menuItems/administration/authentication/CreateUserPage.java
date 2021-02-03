package com.netreveal.pages.menuItems.administration.authentication;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.User;
import org.checkerframework.checker.formatter.qual.ReturnsFormat;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateUserPage extends CommonNetRevealPage<CreateUserPage> {

    public static CreateUserPage initCreateUserPage() {
        return new CreateUserPage().get();
    }

    @FindBy(css = "#base_UserCreateSection__base_Users_Login")
    private WebElement loginField;

    @FindBy(css = "#base_UserCreateSection__base_Users_Password")
    private WebElement passwordField;

    @FindBy(css = "#base_UserCreateSection__base_Users_ConfirmPassword")
    private WebElement confirmPasswordField;

    @FindBy(css = "#base_UserCreateSection__base_Users_FirstName")
    private WebElement firstNameField;

    @FindBy(css = "#base_UserCreateSection__base_Users_LastName")
    private WebElement lastNameField;

    @FindBy(id = "save_spanicon")
    private WebElement saveButton;

    @FindBy(id = "base_UserCreateSection__base_Users_NeverDisabled")
    private WebElement neverDisabledValueStorageField;

    @FindBy(xpath = "//select[contains(@name, 'HOME_PAGE_ID')]")
    private WebElement homePageDropdown;

    @FindBy(id = "base_UserCreateSection__LANGUAGE_CODE")
    private WebElement languageDropdown;

    @FindBy(id = "//input[contains(@id, 'PwdExpiryPeriod')]")
    private WebElement passwordExpiry;

    public void saveCreatedUser() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void fillUserFields(User user) {
        waits.waitForElementVisibility(loginField);
        user.fillTextField(loginField, user.getUsername());
        user.fillTextField(passwordField, user.getPassword());
        user.fillTextField(confirmPasswordField, user.getConfirmPassword());
        user.fillTextField(firstNameField, user.getFirstName());
        user.fillTextField(lastNameField, user.getLastName());
    }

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

    public void setPasswordExpiry(String s) {
        passwordExpiry.clear();
        passwordExpiry.sendKeys(s);
    }
}
