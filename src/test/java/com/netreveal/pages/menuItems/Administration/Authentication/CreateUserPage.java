package com.netreveal.pages.menuItems.Administration.Authentication;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.User;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateUserPage extends CommonNetRevealPage<CreateUserPage> {

    public static CreateUserPage initCreateUserPage() {
        return new CreateUserPage().get();
    }

    @FindBy(xpath = "//input[@id = 'base_UserCreateSection__base_Users_Login']")
    private WebElement loginField;

    @FindBy(xpath = "//input[@id = 'base_UserCreateSection__base_Users_Password']")
    private WebElement passwordField;

    @FindBy(xpath = "//input[@id = 'base_UserCreateSection__base_Users_ConfirmPassword']")
    private WebElement confirmPasswordField;

    @FindBy(xpath = "//input[@id = 'base_UserCreateSection__base_Users_FirstName']")
    private WebElement firstNameField;

    @FindBy(xpath = "//input[@id = 'base_UserCreateSection__base_Users_LastName']")
    private WebElement lastNameField;

    @FindBy(xpath = "save_spanicon")
    private WebElement saveButton;

    public void saveCreatedUser() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void fillUserFields(User user) {
        waits.waitForElementVisibility(loginField);
        user.fillTextField(loginField, user.getLogin());
        user.fillTextField(passwordField, user.getPassword());
        user.fillTextField(confirmPasswordField, user.getConfirmPassword());
        user.fillTextField(firstNameField, user.getFirstName());
        user.fillTextField(lastNameField, user.getLastName());
    }

    public void fillUserFields(
            String login, String password, String confirmPassword, String firstName, String lastName) {
        waits.waitForElementVisibility(saveButton);

        loginField.sendKeys(login);
        passwordField.sendKeys(password);
        confirmPasswordField.sendKeys(confirmPassword);
        firstNameField.sendKeys(firstName);
        lastNameField.sendKeys(lastName);

    }

    public void clickSaveButton() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }
}
