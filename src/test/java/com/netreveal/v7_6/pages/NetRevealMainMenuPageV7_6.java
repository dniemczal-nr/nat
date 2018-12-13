package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.*;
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

    @FindBy(id = "home.services")
    private WebElement serviceManager;

    @FindBy(id = "home.services:services.configuration")
    private WebElement serviceConfig;

    @FindBy(id = "home.services:send_test_message")
    private WebElement sendTestMessage;

    public AbstractNetRevealLoginPage clickOnLogout() {
        logout.click();
        return new NetRevealLoginPageV7_6().get();
    }

    @Override
    public AbstractNetRevealUserCreatePage goToUserCreateSection() {
        Actions menuActions = new Actions(driver);
        menuActions
                .moveToElement(administration).pause(2000)
                .moveToElement(administrationAuthentication).pause(2000)
                .moveToElement(administrationAuthenticationUserList).pause(1000)
                .moveToElement(administrationAuthenticationUserCreate).click().perform();
        return new NetRevealUserCreatePageV7_6().get();
    }

    @Override
    public AbstractNetRevealUserPage goToUserSection() {
        Actions menuActions = new Actions(driver);
        menuActions
                .moveToElement(administration).pause(2000)
                .moveToElement(administrationAuthentication).pause(2000)
                .moveToElement(administrationAuthenticationUserList).click().perform();
        return new NetRevealUserPageV7_6().get();
    }

    @Override
    public AbstractNetRevealSendTestMessagePage goToSendTestMessageSection() {
        Actions menuActions = new Actions(driver);
        menuActions
                .moveToElement(serviceManager).pause(2000)
                .moveToElement(serviceConfig).pause(2000)
                .moveToElement(sendTestMessage).click().perform();
        return new NetRevealSendTestMessagePageV7_6().get();
    }

    @Override
    public AbstractNetRevealRealTimeTransactionAlertsPage goToRealTimeTransactionAlerts() {
        return new NetRevealRealTimeTransactionAlertsPageV7_6().get();
    }
}
