package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.NetRevealUser;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public abstract class AbstractNetRevealUserCreatePage extends BasePage<AbstractNetRevealUserCreatePage> {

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

    public void fillUserFields(NetRevealUser netRevealUser) {
        netRevealUser.fillTextField(loginField, netRevealUser.getLogin());
        netRevealUser.fillTextField(passwordField, netRevealUser.getPassword());
        netRevealUser.fillTextField(confirmPasswordField, netRevealUser.getConfirmPassword());
        netRevealUser.fillTextField(firstNameField, netRevealUser.getFirstName());
        netRevealUser.fillTextField(lastNameField, netRevealUser.getLastName());
    }

    protected void clickSaveButton() {
        saveButton.click();
    }

    public abstract AbstractNetRevealUserDetailPage saveCreatedUser();
}
