package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class UserDetailsPage extends CommonNetRevealPage<UserDetailsPage> {
    public static UserDetailsPage initUserDetailPage() {
        return new UserDetailsPage().get();
    }

    @FindBy(xpath = "//div[contains(text(), 'Action')]")
    private WebElement statusOfAction;

    public String isActionSuccessPresent() {
        utils.isElementPresent(statusOfAction);
        return statusOfAction.getAttribute("class");
    }

    public void goToTab(String tabName) {
        By xpath = By.xpath("//a[text() = '" + tabName + "']");
        waits.waitForElementToBeClickableAndClick(xpath);
    }
}