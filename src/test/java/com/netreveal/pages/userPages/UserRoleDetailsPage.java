package com.netreveal.pages.userPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class UserRoleDetailsPage extends CommonNetRevealPage<UserRoleDetailsPage> {

    @FindBy(xpath = "//span[text()='Roles']")
    private WebElement backToRolesButton;

    public static UserRoleDetailsPage initUserRoleDetailsPage() {
        return new UserRoleDetailsPage().get();
    }

    public void backToRolesPage() {
        waits.waitForElementVisibility(backToRolesButton);
        backToRolesButton.click();
    }
}
