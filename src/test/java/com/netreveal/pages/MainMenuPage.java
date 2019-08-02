package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import cucumber.api.DataTable;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;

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

    public CommonNetRevealPage goToPage(String pageName) {
        utils.callScreen(pageName);
        return (CommonNetRevealPage) new CommonNetRevealPage().get();
    }

    /**
     */
    public boolean isMenuItemPresent(String menuItem) {
        List<String> menuPath = new ArrayList<String>(Arrays.asList(menuItem.split("->")));
        if (menuPath.size() == 1
                && utils.isElementPresent(By.xpath("//li[a[contains(text(),\"" + menuItem + "\")]]"))) {
            WebElement menuElement = driver.findElement(By.xpath("//li[a[contains(text(),\"" + menuItem + "\")]]"));
            ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", menuElement);
            waits.waitForElementToBeClickable(menuElement);
            return true;
        } else if (menuPath.size() > 1) {
            for (int i = 0; i <= menuPath.size() - 1; i++) {
                if (i == 0 && utils.isElementPresent(By.linkText(menuPath.get(i)))) {
                    waits.waitForElementToBeClickable(By.linkText(menuPath.get(i)));
                    WebElement menuElement = driver.findElement(By.linkText(menuPath.get(i)));
                    if (utils.isElementPresent(
                            By.xpath("//li[a[contains(text(),\"" + menuPath.get(i + 1) + "\")]]/a"))) {
                        utils.clickActionForElement(menuElement, menuPath.get(i + 1));
                    } else {
                        return false;
                    }
                } else if (!utils.isElementPresent(By.linkText(menuPath.get(i)))) {
                    return false;
                } else if (utils.isElementPresent(By.xpath("//li[a[contains(text(),\"" + menuPath.get(i - 1) + "\")]]"
                        + "//li[a[contains(text(),\"" + menuPath.get(i) + "\")]]/a"))) {
                    By submenuItem = (By.xpath("//li[a[contains(text(),\"" + menuPath.get(i - 1) + "\")]]"
                            + "//li[a[contains(text(),\"" + menuPath.get(i) + "\")]]/a"));
                    waits.waitForElementToBeClickable(submenuItem);
                    WebElement menuElement = driver.findElement(submenuItem);
                    if (i == menuPath.size() - 1) {
                        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", menuElement);
                        waits.waitForElementToBeClickable(menuElement);
                        return true;
                    } else {
                        utils.clickActionForElement(menuElement, menuPath.get(i + 1));
                    }
                }
            }
        }
        return false;
    }

    /**
     */
    public boolean areMenuItemsPresent(DataTable dataTable) {
        boolean isCorrect = false;
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> aList : list) {
            String menuItem = aList.get("menuItem");
            String status = aList.get("status");
            System.out.println("checking that: " + menuItem + " is: " + status);
            if (status.toLowerCase().equals("visible")) {
                if (isMenuItemPresent(menuItem)) {
                    isCorrect = true;
                } else {
                    return false;
                }
            } else {
                if (!isMenuItemPresent(menuItem)) {
                    isCorrect = true;
                } else {
                    return false;
                }
            }
        }
        return isCorrect;
    }
}