package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractNetRevealLoginPage;
import com.netreveal.common.pages.AbstractNetRevealMainMenuPage;
import com.netreveal.common.pages.AbstractNetRevealUserCreatePage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

public class NetRevealMainMenuPageV7_6 extends AbstractNetRevealMainMenuPage {

    @FindBy(id = "cbp.logout")
    private WebElement logout;

    @FindBy(id = "home.administration")
    private WebElement administration;

    @FindBy(id = "home.administration:home.administration.authentication")
    private WebElement administrationAuthentication;

    @FindBy(css = "#home\\2e administration\\3a home\\2e administration\\"
            + "2e authentication\\3a base_usercreate\\2e caption")
    private WebElement administrationAuthenticationUserCreate;

    public AbstractNetRevealLoginPage clickOnLogout() {
        logout.click();
        return new NetRevealLoginPageV7_6().get();
    }

    public Actions moveToElementAction(WebElement element) {
        Actions action = new Actions(driver);
        return action.moveToElement(element);
    }

    @Override
    public AbstractNetRevealUserCreatePage goToUserCreateSection() {
        moveToElementAction(administration).pause(3000).perform();
        moveToElementAction(administrationAuthentication).pause(3000).perform();
        moveToElementAction(administrationAuthenticationUserCreate).click().perform();
        return new NetRevealUserCreatePageV7_6().get();
    }
}
