package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class ChangePasswordPage extends CommonNetRevealPage<ChangePasswordPage> {

    @FindBy(xpath = "//input[@name='oldPassword']")
    private WebElement oldPassword;

    @FindBy(xpath = "//input[@name='newPassword']")
    private WebElement newPassword;

    @FindBy(xpath = "//input[@name='confirmNewPassword']")
    private WebElement confirmPassword;

    @FindBy(xpath = "//span[contains(text(),'Save')]")
    private WebElement saveButton;

    public static ChangePasswordPage initChangePasswordPage() {
        return new ChangePasswordPage().get();
    }

    public void changePassword(String oldPassword, String newPassword) {
        waits.waitForElementVisibility(this.oldPassword);
        this.oldPassword.sendKeys(oldPassword);
        this.newPassword.sendKeys(newPassword);
        confirmPassword.sendKeys(newPassword);
        saveButton.click();
    }
}