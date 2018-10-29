package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractNetRevealLoginPage;
import com.netreveal.common.pages.AbstractNetRevealMainMenuPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class NetRevealMainMenuPageV7_6 extends AbstractNetRevealMainMenuPage {

    @FindBy(id = "cbp.logout")
    private WebElement logout;

    public AbstractNetRevealLoginPage clickOnLogout() {
        logout.click();
        return new NetRevealLoginPageV7_6().get();
    }

}
