package com.netreveal.pages.menuItems.administration.authentication;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;

public class UserListPage extends CommonNetRevealPage<UserListPage> {
    public static UserListPage initUserListPage() {
        return new UserListPage().get();
    }

    @FindBy(xpath = "//input[@title = 'Login']")
    private WebElement login;

    public void searchAndEnterUserDetails(String username) {
        waits.waitForElementVisibility(By.xpath("//table[contains(@id, 'SearchResults')]/tbody/tr[1]"));
        waits.waitForElementToBeClickable(login);
        login.clear();
        login.sendKeys(username);

        processingWait();

        By loginHyperlink = By.xpath(
                "//td[contains(concat(' ',normalize-space(@class),' '),'LOGIN')]/a[text() = '"
                        + username.toLowerCase() + "']");
        waits.waitForElementToBeClickableAndClick(loginHyperlink);
    }

    private void processingWait() {
        By xpath = By.xpath("//div[contains(@id, 'interactiveListTable_processing')]");
        wait.until(ExpectedConditions.attributeContains(xpath, "style", "display: none"));
    }
}
