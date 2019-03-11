package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.pages.menuItems.Administration.CreateUserPage;
import com.netreveal.pages.menuItems.Administration.UserPage;
import com.netreveal.pages.menuItems.GroupWork.AllAlertsPage;
import com.netreveal.pages.menuItems.ServicesManager.SendTestMessagePage;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

public class MainMenuPage extends BasePage<MainMenuPage> {

    @FindBy(id = "menu-item.group_work.path:menu-item.all_alerts.path")
    private WebElement groupWorkAllAlerts;

    @FindBy(id = "menu-item.group_work.path")
    private WebElement groupWorkMenu;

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

    protected Waits waits = new Waits();

    private Utils utils = new Utils();

    public LoginPage clickOnLogout() {
        logout.click();
        return new LoginPage().get();
    }

    public CreateUserPage goToUserCreateSection() {
        Actions menuActions = new Actions(driver);
        menuActions
                .moveToElement(administration).pause(2000)
                .moveToElement(administrationAuthentication).pause(2000)
                .moveToElement(administrationAuthenticationUserList).pause(1000)
                .moveToElement(administrationAuthenticationUserCreate).click().perform();
        return (CreateUserPage) new CreateUserPage().get();
    }

    public UserPage goToUserSection() {
        Actions menuActions = new Actions(driver);
        menuActions
                .moveToElement(administration).pause(2000)
                .moveToElement(administrationAuthentication).pause(2000)
                .moveToElement(administrationAuthenticationUserList).click().perform();
        return (UserPage) new UserPage().get();
    }

    public SendTestMessagePage goToSendTestMessageSection() {
        Actions menuActions = new Actions(driver);
        menuActions
                .moveToElement(serviceManager).pause(2000)
                .moveToElement(serviceConfig).pause(2000)
                .moveToElement(sendTestMessage).click().perform();
        return (SendTestMessagePage) new SendTestMessagePage().get();
    }

    public AllAlertsPage goToAllAlerts() {
        Actions menuActions = new Actions(driver);
        menuActions
                .moveToElement(groupWorkMenu).pause(2000)
                .moveToElement(groupWorkAllAlerts).click().perform();
        return (AllAlertsPage) new AllAlertsPage().get();
    }

    public CommonNetRevealPage goToPage(String pageName) {
        utils.callScreen(pageName);
        return new CommonNetRevealPage().get();
    }
}