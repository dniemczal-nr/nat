package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import com.netreveal.support.genai.GenAiApiOperations;
import io.cucumber.datatable.DataTable;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.openqa.selenium.*;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

import java.util.*;
import java.util.NoSuchElementException;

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

    @FindBy(css = "form[name='loginForm'] button[type='submit']")
    private WebElement submitButton;

    private static final String sMainMenuButtonCssString = "div#menu-trigger";
    @FindBy(css = sMainMenuButtonCssString)
    private WebElement mainMenuButton;

    @FindBy(xpath = "//span[@class='headerMenuTitle']")
    private WebElement mainMenuHeader;

    @FindBy(xpath = "//li[@id = 'menu_0.li0']")
    private WebElement userMenuButton;

    @FindBy(xpath = "//section[@id = 'mainMenuContainer' and @class='active']")
    private WebElement menuBarActive;

    protected Waits waits = new Waits();
    private Utils utils = new Utils();
    private static final Logger logger = LogManager.getLogger();

    public static MainMenuPage initMainMenuPage() {
        int refreshAttempts = 0;
        int maxRefresh = 3;
        while (true) {
            MainMenuPage page = new MainMenuPage();
            try {
                return page.get();
            } catch (org.openqa.selenium.ScriptTimeoutException e) {
                logger.warn("ScriptTimeoutException in MainMenuPage.get(). Refreshing page (attempt {} of {}).", refreshAttempts + 1, maxRefresh);
                if (refreshAttempts < maxRefresh) {
                    page.driver.navigate().refresh();
                    refreshAttempts++;
                } else {
                    logger.error("ScriptTimeoutException after page refresh. Rethrowing.");
                    throw e;
                }
            }
        }
    }

    public void goToMainMenuSection() {
        Actions actions = new Actions(driver);
        int maxTries = 10;
        int tries = 0;

        while (tries < maxTries) {
            try {
                if (utils.isElementPresent(menuBarActive)) {
                    break;
                }
            } catch (Exception e) {
                logger.error("Menu Items section is not visible");
            }
            actions.sendKeys(Keys.chord(Keys.F9)).build().perform();
            tries++;
            try {
                Thread.sleep(250); //
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            }
        }
    }

    public LoginPage clickOnLogout() {
        waits.waitForElementToBeClickableAndClick(userMenuButton);
        waits.waitForElementVisibility(logoutButton);
        waits.waitForElementToBeClickableAndClick(logoutButton);
        return new LoginPage().get();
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

    public boolean isMenuItemPresent(String menuOption) {
        List<String> extractedMenuItemLevels = new ArrayList<>(Arrays.asList(menuOption.split("->")));
        Deque<String> stackOfMenuLevels = new ArrayDeque<>(extractedMenuItemLevels);
        String popValue = stackOfMenuLevels.pop();
        String lowestStackLevelXpath = "//nav//a[text()='" + popValue + "']//parent::li"
                + " | //nav//span[text()='" + popValue + "']//parent::li";
        By lowestStackLevel = By.xpath(lowestStackLevelXpath);
        boolean isLowestStackLevelPresent = utils.isElementPresent(lowestStackLevel)
                ? driver.findElement(lowestStackLevel).isDisplayed() : false;

        while (!stackOfMenuLevels.isEmpty() && isLowestStackLevelPresent) {
            WebElement parent = driver.findElement(lowestStackLevel);
            waits.waitForElementToBeClickableAndClick(parent);
            popValue = stackOfMenuLevels.pop();
            lowestStackLevelXpath = "(" + lowestStackLevelXpath + ")//a[text()='" + popValue
                    + "']//parent::li | " + "(" + lowestStackLevelXpath + ")//span[text()='"
                    + popValue + "']//parent::li";
            lowestStackLevel = By.xpath(lowestStackLevelXpath);
            isLowestStackLevelPresent = utils.isElementPresent(lowestStackLevel)
                    ? driver.findElement(lowestStackLevel).isDisplayed() : false;

            if (stackOfMenuLevels.isEmpty()) {
                return isLowestStackLevelPresent;
            } else if (isLowestStackLevelPresent) {
                WebElement child = driver.findElement(lowestStackLevel);
                waits.waitForElementToBeClickableAndClick(child);
            }
        }
        return isLowestStackLevelPresent;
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
        WebElement nextElement = currentElement.findElement(By.xpath("//li[contains(.,'" + nextElementText + "')]"));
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

    public void addNoteMalformed() {
        String xpath = "//span[conatins(@id, 'addnotegeneric')]";
        try {
            WebElement addNote = driver.findElement(By.xpath(xpath));
            addNote.click();
        } catch (NoSuchElementException e) {
            GenAiApiOperations ops = GenAiApiOperations.getGenAiApiOperations();
            String pageSource = driver.getPageSource();
            pageSource = pageSource.replaceAll("\\s", " ").replaceAll("\\n", "").replaceAll("\\t", "");
            String mainMessage = "test";
            String response = ops.sendMessage(mainMessage);
            System.out.println(response);
            xpath = response.replaceAll("`", "").replaceAll("\\n", "").replace("xpath", "").trim();
            WebElement addNote = driver.findElement(By.xpath(xpath));
            addNote.click();
        }
    }
}