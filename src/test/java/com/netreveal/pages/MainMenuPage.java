package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;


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

    @FindBy(id = "closeApplicationMenu")
    private WebElement closeMenuButton;

    @FindBy(css = "#dd-trigger")
    private WebElement mainMenuButton;

    @FindBy(xpath = "//span[@class=\"headerMenuTitle\"]")
    private WebElement mainMenuHeader;

    @FindBy(id = "")
    private WebElement menuItems;

    public static MainMenuPage initMainMenuPage() {
        return new MainMenuPage().get();
    }

    public void goToMainMenuSection() {
        waits.waitForElementToBeClickable(mainMenuButton);
        mainMenuButton.click();
        waits.waitForElementVisibility(mainMenuHeader);
    }

    protected Waits waits = new Waits();

    private Utils utils = new Utils();

    public LoginPage clickOnLogout() {
        logout.click();
        return new LoginPage().get();
    }

    public void closeMenu() {
        waits.waitForElementToBeClickable(closeMenuButton);
        closeMenuButton.click();
        waits.waitForElementVisibility(mainMenuButton);
    }

    public CommonNetRevealPage goToPage(String pageName) {
        utils.callScreen(pageName);
        return (CommonNetRevealPage) new CommonNetRevealPage().get();
    }

    public boolean isMenuItemPresent(String menuItem) {
        try {
            List<String> menuPath = new ArrayList<>(Arrays.asList(menuItem.split("->")));
            if (menuPath.size() == 1) {
                WebElement menuElement = driver.findElement(By.linkText(menuPath.get(0)));
                waits.waitForElementToBeClickable(menuElement, 5);
                menuElement.click();
            } else {
                utils.callScreen(menuItem, 5);
            }
        } catch (Exception ignore) {
            return false;
        }
        return true;
    }
}