package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.User;
import com.netreveal.common.support.Waits;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class UserCreatePage extends BasePage<UserCreatePage> {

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

    private Waits waits = new Waits();

    public UserDetailPage saveCreatedUser() {
        clickSaveButton();
        return new UserDetailPage().get();
    }

    public void fillUserFields(User user) {
        waits.waitForElementVisibility(loginField);
        user.fillTextField(loginField, user.getLogin());
        user.fillTextField(passwordField, user.getPassword());
        user.fillTextField(confirmPasswordField, user.getConfirmPassword());
        user.fillTextField(firstNameField, user.getFirstName());
        user.fillTextField(lastNameField, user.getLastName());
    }

    private void clickSaveButton() {
        saveButton.click();
    }

}
