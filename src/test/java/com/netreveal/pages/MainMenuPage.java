package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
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

    @FindBy(id = "home.scenariomanager:scenariomanager.scenariomanager.aml.suspicious.activity")
    private WebElement scenarioManagerAmlSuspiciousActivity;

    @FindBy(id = "home.scenariomanager:scenariomanager.shared.list.management")
    private WebElement scenarioManagerSharedListManagement;

    @FindBy(id = "home.scenariomanager:menu-item.refresh_-_aml_suspicious_activity.path")
    private WebElement scenarioManagerRefreshAmlSuspiciousActivity;

    @FindBy(id = "home.scenariomanager:scenariomanager.scenariomanager")
    private WebElement scenarioManagerScenarioManager;

    @FindBy(id = "home.services")
    private WebElement serviceManager;

    @FindBy(id = "home.services:services.configuration")
    private WebElement serviceConfig;

    @FindBy(id = "home.services:send_test_message")
    private WebElement sendTestMessage;

    @FindBy(id = "closeApplicationMenu")
    private WebElement closeMenu;

    @FindBy(css = "#dd-trigger")
    private WebElement mainMenuButton;

    @FindBy(xpath = "//span[@class=\"headerMenuTitle\"]")
    private WebElement mainMenuHeader;

    protected Waits waits = new Waits();
    private Utils utils = new Utils();

    public static MainMenuPage initMainMenuPage() {
        return new MainMenuPage().get();
    }

    public void goToMainMenuSection() {
        waits.waitForElementToBeClickable(mainMenuButton);
        new Actions(driver)
                .moveToElement(mainMenuButton)
                .click()
                .build().perform();
        waits.waitForElementVisibility(mainMenuHeader);
    }

    public LoginPage clickOnLogout() {
        waits.waitForElementToBeClickable(logout);
        new Actions(driver)
                .moveToElement(logout)
                .click()
                .build().perform();
        return new LoginPage().get();
    }

    public void closeMenu() {
        waits.waitForElementToBeClickable(closeMenu);
        new Actions(driver)
                .moveToElement(closeMenu)
                .click()
                .build().perform();
        waits.waitForElementInvisibility(closeMenu);
    }

    public CommonNetRevealPage goToPage(String pageName) {
        utils.callScreen(pageName);
        return (CommonNetRevealPage) new CommonNetRevealPage().get();
    }

    public boolean isMenuItemPresent(String menuItem) {
        try {
            switch (menuItem) {
                case "Scenario Manager - AML Suspicious Activity":
                    scenarioManagerAmlSuspiciousActivity.isEnabled();
                    return true;
                case "Shared List Management":
                    scenarioManagerSharedListManagement.isEnabled();
                    return true;
                case "Scenario Manager":
                    scenarioManagerScenarioManager.isEnabled();
                    return true;
                case "Refresh - AML Suspicious Activity":
                    scenarioManagerRefreshAmlSuspiciousActivity.isEnabled();
                    return true;
                default:
                    return false;
            }
        } catch (Exception e) {
            return false;
        }
    }
}