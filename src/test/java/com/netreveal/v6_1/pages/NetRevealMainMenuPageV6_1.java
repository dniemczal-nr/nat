package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractNetRevealLoginPage;
import com.netreveal.common.pages.AbstractNetRevealMainMenuPage;
import com.netreveal.common.pages.AbstractNetRevealUserCreatePage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class NetRevealMainMenuPageV6_1 extends AbstractNetRevealMainMenuPage {

    @FindBy(id = "home.page:cbp.logout")
    private WebElement logout;

    public AbstractNetRevealLoginPage clickOnLogout() {
        logout.click();
        return new NetRevealLoginPageV6_1().get();
    }

    public AbstractNetRevealUserCreatePage goToUserCreateSection() {
        return new NetRevealUserCreatePageV6_1().get();
    }
}