package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractNetRevealLoginPage;
import com.netreveal.common.pages.AbstractNetRevealMainMenuPage;
import com.netreveal.common.pages.AbstractNetRevealRealTimeTransactionAlerts;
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

    @FindBy(id = "home.administration:home.administration.authentication:base_usercreate.caption")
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
        administrationAuthenticationUserCreate.click();
        return new NetRevealUserCreatePageV7_6().get();
    }

    @Override
    public AbstractNetRevealRealTimeTransactionAlerts goToRealTimeTransactionAlerts() {
        return new NetRevealRealTimeTransactionAlertsV7_6().get();
    }
}
