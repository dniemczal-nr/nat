package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class FintracStrHomePage extends CommonNetRevealPage<FintracStrHomePage> {

    public static FintracStrHomePage initFintracStrHomePage() {
        return new FintracStrHomePage().get();
    }

    @FindBy(xpath = "(//td[contains(@class, 'cell_DSTR_EditAction')]//a)[1]")
    private WebElement firstEditDisclosureActionButton;

    public void clickFirstEditDisclosureActionButton() {
        waits.waitForElementToBeClickable(firstEditDisclosureActionButton);
        firstEditDisclosureActionButton.click();
    }
}
