package com.netreveal.pages.menuItems.Administration.Authentication;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.User;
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

    @FindBy(id = "checkbox_base_UserCreateSection__base_Users_NeverDisabled")
    private WebElement neverDisabledCheckbox;

    @FindBy(id = "base_UserCreateSection__base_Users_NeverDisabled")
    private WebElement neverDisabledValueStorageField;

    @FindBy(id = "base_UserCreateSection__HOME_PAGE_ID")
    private WebElement homePageDropdown;

    @FindBy(id = "base_UserCreateSection__LANGUAGE_CODE")
    private WebElement languageDropdown;

    private SimpleSupport simpleSupport;

    public void saveCreatedUser() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void fillUserFields(User user) {
        waits.waitForElementVisibility(loginField);
        user.fillTextField(loginField, simpleSupport.getUser().getUsername());
        user.fillTextField(passwordField, simpleSupport.getUser().getPassword());
        user.fillTextField(confirmPasswordField, simpleSupport.getUser().getConfirmPassword());
        user.fillTextField(firstNameField, simpleSupport.getUser().getFirstName());
        user.fillTextField(lastNameField, simpleSupport.getUser().getLastName());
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
        if (neverDisabledValueStorageField.getAttribute("value").equals("N")) {
            waits.waitForElementToBeClickableAndClick(neverDisabledCheckbox);
        }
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
