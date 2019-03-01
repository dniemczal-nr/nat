package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Waits;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

public class MainMenuPage extends BasePage<MainMenuPage> {

    @FindBy(id = "menu-item.group_work.path:menu-item.all_alerts.path")
    private WebElement groupWorkAllAlerts;

    @FindBy(id = "menu-item.group_work.path")
    private WebElement groupWork;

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

    @FindBy(id = "menu-item.my_work.path")
    private WebElement myWork;

    @FindBy(id = "menu-item.my_work.path:menu-item.my_alerts.path")
    private WebElement myWorkMyAlerts;

    @FindBy(id = "menu-item.my_work.path:menu-item.my_alerts.path:menu-item.create_alert.path")
    private WebElement myWorkMyAlertsCreateAlert;

    protected Waits waits = new Waits();

    public LoginPage clickOnLogout() {
        logout.click();
        return new LoginPage().get();
    }

    public UserCreatePage goToUserCreateSection() {
        Actions menuActions = new Actions(driver);
        menuActions
                .moveToElement(administration).pause(2000)
                .moveToElement(administrationAuthentication).pause(2000)
                .moveToElement(administrationAuthenticationUserList).pause(1000)
                .moveToElement(administrationAuthenticationUserCreate).click().perform();
        return new UserCreatePage().get();
    }

    public UserPage goToUserSection() {
        Actions menuActions = new Actions(driver);
        menuActions
                .moveToElement(administration).pause(2000)
                .moveToElement(administrationAuthentication).pause(2000)
                .moveToElement(administrationAuthenticationUserList).click().perform();
        return new UserPage().get();
    }

    public SendTestMessagePage goToSendTestMessageSection() {
        Actions menuActions = new Actions(driver);
        menuActions
                .moveToElement(serviceManager).pause(2000)
                .moveToElement(serviceConfig).pause(2000)
                .moveToElement(sendTestMessage).click().perform();
        return new SendTestMessagePage().get();
    }

    public RealTimeTransactionAlertsPage goToRealTimeTransactionAlerts() {
        return new RealTimeTransactionAlertsPage().get();
    }

    public AllAlertsPage goToAllAlerts() {
        Actions menuActions = new Actions(driver);
        menuActions
                .moveToElement(groupWork).pause(2000)
                .moveToElement(groupWorkAllAlerts).click().perform();
        return new AllAlertsPage().get();
    }

    public CreateAlertPage goToCreateAlert() {
        Actions menuActions = new Actions(driver);
        menuActions
                .moveToElement(myWork).pause(2000)
                .moveToElement(myWorkMyAlerts).pause(2000)
                .moveToElement(myWorkMyAlertsCreateAlert).click().perform();
        return new CreateAlertPage().get();
    }
}