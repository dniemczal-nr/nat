package com.netreveal.pages.menuItems.administration.authentication;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class CreateUserPage extends CommonNetRevealPage<CreateUserPage> {
    public static CreateUserPage initCreateUserPage() {
        return new CreateUserPage().get();
    }

    @FindBy(xpath = "//input[contains(@name,'LOGIN')]")
    private WebElement loginInputField;
    @FindBy(xpath = "//input[contains(@name,'PASSWORD')]")
    private WebElement passwordInputField;
    @FindBy(xpath = "//input[contains(@name,'CONFIRM_PASSWORD')]")
    private WebElement confirmPasswordInputField;
    @FindBy(xpath = "//input[contains(@name,'FIRST_NAME')]")
    private WebElement firstNameInputField;
    @FindBy(xpath = "//input[contains(@name,'LAST_NAME')]")
    private WebElement lastNameInputField;
    @FindBy(xpath = "//input[contains(@name,'PWD_EXPIRY_PERIOD')]")
    private WebElement passwordExpiryDaysInputField;
    @FindBy(xpath = "//span[contains(@id,'save_spanicon')]")
    private WebElement saveButton;

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void fillAllUserDetails(List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            waits.waitForSeconds(1);
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Login":
                        loginInputField.clear();
                        loginInputField.sendKeys(value);
                        break;
                    case "Password":
                        passwordInputField.clear();
                        passwordInputField.sendKeys(value);
                        confirmPasswordInputField.clear();
                        confirmPasswordInputField.sendKeys(value);
                        break;
                    case "First Name":
                        firstNameInputField.clear();
                        firstNameInputField.sendKeys(value);
                        break;
                    case "Last Name":
                        lastNameInputField.clear();
                        lastNameInputField.sendKeys(value);
                        break;
                    case "Password Expiry":
                        passwordExpiryDaysInputField.clear();
                        passwordExpiryDaysInputField.sendKeys(value);
                        break;
                    default:
                        break;
                }
            }
        }
    }


}