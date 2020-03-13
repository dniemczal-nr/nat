package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import cucumber.api.DataTable;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;

import java.util.*;

public class MainMenuPage extends BasePage<MainMenuPage> {

    @FindBy(id = "menu-item.group_work.path:menu-item.all_alerts.path")
    private WebElement groupWorkAllAlerts;

    @FindBy(id = "menu-item.group_work.path")
    private WebElement groupWorkMenu;

    private static final String sLogoutString = "cbp.logout";
    @FindBy(id = sLogoutString)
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

    @FindBy(id = "cbp_logout")
    private WebElement logoutButton;

    @FindBy(css = "form[name=\'loginForm\'] button[type=\'submit\']")
    private WebElement submitButton;

    private static final String sMainMenuButtonCssString = "div#menu-trigger";
    @FindBy(css = sMainMenuButtonCssString)
    private WebElement mainMenuButton;

    @FindBy(xpath = "//span[@class=\"headerMenuTitle\"]")
    private WebElement mainMenuHeader;

    @FindBy(xpath = "//li[@id = 'menu_0.li0']")
    private WebElement userMenuButton;

    protected Waits waits = new Waits();
    private Utils utils = new Utils();

    public static MainMenuPage initMainMenuPage() {
        return new MainMenuPage().get();
    }

    public void goToMainMenuSection() {
        wait.until(ExpectedConditions.attributeContains(mainMenuButton, "class", "cs-menutrigger"));
        waits.waitForElementToBeClickable(mainMenuButton);
        driver.findElement(By.cssSelector("body")).sendKeys(Keys.chord(Keys.F9));
        wait.until(ExpectedConditions.attributeContains(
                mainMenuButton, "class", "cs-menutrigger active"));
    }

    @Deprecated
    public LoginPage clickOnLogoutOld() {
        waits.waitForElementToBeClickable(logout);
        new Actions(driver)
                .moveToElement(driver.findElement(By.id(sLogoutString)))
                .click()
                .build().perform();
        return new LoginPage().get();
    }

    public CommonNetRevealPage goToPage(String pageName) {
        utils.callScreen(pageName);
        return (CommonNetRevealPage) new CommonNetRevealPage().get();
    }

    public boolean isMenuItemPresent(String menuItem) {
        List<String> menuPath = Arrays.asList(menuItem.split("->"));
        Deque<String> stack = new ArrayDeque<>(menuPath);
        String parentText = stack.pop();
        By parentPath = By.xpath("//nav//li[contains(.,\"" + parentText + "\")]");
        if (!utils.isElementPresent(parentPath)) {
            return false;
        }
        WebElement parent = driver.findElement(parentPath);
        return findChild(parent, stack);
    }

    private boolean findChild(WebElement currentElement, Deque<String> stack) {
        if (stack.size() == 0) {
            if (!utils.isElementPresent(currentElement)) {
                return false;
            }
            ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", currentElement);
            waits.waitForElementToBeClickable(currentElement);
            return true;
        }
        String nextElementText = stack.pop();
        WebElement nextElement = currentElement.findElement(By.xpath("//li[contains(.,\"" + nextElementText + "\")]"));
        if (!utils.isElementPresent(nextElement)) {
            return false;
        }
        utils.hoverActionForElement(currentElement, nextElement);
        return findChild(nextElement, stack);
    }

    public boolean areMenuItemsPresent(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> aList : list) {
            String menuItem = aList.get("menuItem");
            String status = aList.get("status");
            System.out.println("checking that: " + menuItem + " is: " + status);
            if (status.toLowerCase().equals("visible")) {
                if (!isMenuItemPresent(menuItem)) {
                    return false;
                }
            } else {
                if (isMenuItemPresent(menuItem)) {
                    return false;
                }
            }
        }
        return true;
    }

    public LoginPage clickOnLogout() {
        waits.waitForElementToBeClickableAndClick(userMenuButton);
        waits.waitForElementVisibility(logoutButton);
        waits.waitForElementToBeClickableAndClick(logoutButton);
        return new LoginPage().get();
    }
}