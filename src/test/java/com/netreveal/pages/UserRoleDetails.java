package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class UserRoleDetails extends CommonNetRevealPage<UserRoleDetails> {
    @FindBy(xpath = "//span[text()='Roles']")
    private WebElement backToRolesButton;

    public static UserRoleDetails initUserRoleDetails() {
        return new UserRoleDetails().get();
    }

    public void backToRolesPage() {
        waits.waitForElementVisibility(backToRolesButton);
        backToRolesButton.click();
    }
}
