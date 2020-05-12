package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class StandardListPage extends CommonNetRevealPage<StandardListPage> {
    public static StandardListPage initStandardListPage() {
        return new StandardListPage().get();
    }

    @FindBy(xpath = "(//td[contains(@class,'LIST_DEFINITION_NAME')]/a)[1]")
    private WebElement firstList;

    public void clickFistListFromListsSection() {
        waits.waitForElementToBeClickableAndClick(firstList);
    }
}