package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.*;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

public class MainMenuPageV7_6 extends AbstractMainMenuPage {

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

    public AbstractLoginPage clickOnLogout() {
        logout.click();
        return new LoginPageV7_6().get();
    }

    @Override
    public AbstractUserCreatePage goToUserCreateSection() {
        Actions menuActions = new Actions(driver);
        menuActions
                .moveToElement(administration).pause(2000)
                .moveToElement(administrationAuthentication).pause(2000)
                .moveToElement(administrationAuthenticationUserList).pause(1000)
                .moveToElement(administrationAuthenticationUserCreate).click().perform();
        return new UserCreatePageV7_6().get();
    }

    @Override
    public AbstractUserPage goToUserSection() {
        Actions menuActions = new Actions(driver);
        menuActions
                .moveToElement(administration).pause(2000)
                .moveToElement(administrationAuthentication).pause(2000)
                .moveToElement(administrationAuthenticationUserList).click().perform();
        return new UserPageV7_6().get();
    }

    @Override
    public AbstractSendTestMessagePage goToSendTestMessageSection() {
        Actions menuActions = new Actions(driver);
        menuActions
                .moveToElement(serviceManager).pause(2000)
                .moveToElement(serviceConfig).pause(2000)
                .moveToElement(sendTestMessage).click().perform();
        return new SendTestMessagePageV7_6().get();
    }

    @Override
    public AbstractRealTimeTransactionAlertsPage goToRealTimeTransactionAlerts() {
        return new RealTimeTransactionAlertsPageV7_6().get();
    }
}
