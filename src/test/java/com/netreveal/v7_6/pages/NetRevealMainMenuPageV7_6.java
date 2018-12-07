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

    @FindBy(id = "home.administration:home.administration.authentication:base_userlist.caption")
    private WebElement administrationAuthenticationUserList;

    public AbstractNetRevealLoginPage clickOnLogout() {
        logout.click();
        return new NetRevealLoginPageV7_6().get();
    }

    @Override
    public AbstractNetRevealUserCreatePage goToUserCreateSection() {
        Actions menuActions = new Actions(driver);
        menuActions
                .moveToElement(administration).pause(1000)
                .moveToElement(administrationAuthentication).pause(1000)
                .moveToElement(administrationAuthenticationUserList).pause(500)
                .moveToElement(administrationAuthenticationUserCreate).click().perform();
        return new NetRevealUserCreatePageV7_6().get();
    }

    @Override
    public AbstractNetRevealRealTimeTransactionAlerts goToRealTimeTransactionAlerts() {
        return new NetRevealRealTimeTransactionAlertsV7_6().get();
    }
}
