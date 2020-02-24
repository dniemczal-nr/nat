package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import com.util.ExceptionHelper;
import cucumber.api.DataTable;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

import java.util.*;
import java.util.concurrent.TimeUnit;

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
        addTimeOutIsFirefoxBrowser();
        confirmLicenceWarningIfPresent();
        waits.waitForElementToBeClickable(mainMenuButton);
        new Actions(driver)
                .moveToElement(mainMenuButton)
                .click()
                .build().perform();
        waits.waitForElementVisibility(mainMenuHeader);
    }

    private void addTimeOutIsFirefoxBrowser() {
        if (System.getProperty("browser").equals("firefox")) {
            driver.manage().timeouts().implicitlyWait(10, TimeUnit.SECONDS);
            driver.manage().timeouts().pageLoadTimeout(10, TimeUnit.SECONDS);
        }
    }

    private void confirmLicenceWarningIfPresent() {
        String xpath = "//*[contains(.,\'Your licence will expire on\')]";
        if (utils.isElementPresent(By.xpath(xpath))) {
            WebElement element = driver.findElement(By.xpath(xpath));
            element.getText();
            waits.waitForElementToBeClickableAndClick(driver.findElement(By.linkText("Ok")));
        }
    }

    public LoginPage clickOnLogout() {
        waits.waitForElementToBeClickable(logout);
        new Actions(driver)
                .moveToElement(logout)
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
        By parentPath = By.xpath("//li[a[text()=\"" + parentText + "\"]]");
        if (!utils.isElementPresent(parentPath)) {
            return false;
        }
        WebElement parent = driver.findElement(parentPath);
        Actions actions = new Actions(driver);
        actions.moveToElement(parent).build().perform();
        waits.waitForTime(2000);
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
        By nextElementPath = By.xpath(".//li[a[text()=\"" + nextElementText + "\"]]");
        if (!utils.isElementPresent(nextElementPath)) {
            return false;
        }
        WebElement nextElement = currentElement.findElement(nextElementPath);
        Actions actions = new Actions(driver);
        actions.moveToElement(nextElement).build().perform();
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
                    ExceptionHelper.navigationItemNotFoundExc(menuItem);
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
}