package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class LoginPage extends BasePage<LoginPage> {
    private static final Logger logger = LoggerFactory.getLogger(LoginPage.class);

    @FindBy(xpath = "//input[@name = 'username']")
    private WebElement usernameField;

    @FindBy(xpath = "//input[@name='swauserid']")
    private WebElement usernameFieldIsp;

    @FindBy(xpath = "//input[@name = 'password']")
    private WebElement passwordField;

    @FindBy(xpath = "//body[contains(@class,'loginPage')]//button")
    private WebElement loginButton;

    @FindBy(xpath = "//input[@value='Login']")
    private WebElement loginButtonISP;

    @FindBy(xpath = "//div[@class='warning']")
    private WebElement warning;

    @FindBy(xpath = ("//button[@title='Search']"))
    private WebElement searchButton;

    @FindBy(xpath = ("//a[contains(text(),'NetReveal')]"))
    private WebElement netRevealHyperLinkISP;

    @FindBy(xpath = ("//b[contains(text(),'swa Simulation Login Form')]"))
    private WebElement swaSimulationLoginTextISP;

    protected Waits waits = new Waits();
    protected Utils utils = new Utils();

    public static LoginPage initLoginPage() {
        return new LoginPage();
    }

    private void fillUsernameAndPassword(String username, String password) {
        waits.waitForElementToBeClickableAndClick(usernameField);
        usernameField.clear();
        usernameField.sendKeys(username);

        waits.waitForElementToBeClickableAndClick(passwordField);
        passwordField.clear();
        passwordField.sendKeys(password);
    }

    private void fillIspUsername(String username) {
        waits.waitForElementToBeClickableAndClick(usernameFieldIsp);
        usernameFieldIsp.clear();
        usernameFieldIsp.sendKeys(username);
    }

    public static LoginPage open(String website) {
        final long startTime = System.currentTimeMillis();
        logger.info("[PERF] LoginPage.open() - navigating to: {}", website);

        final LoginPage loginPage = new LoginPage();

        final long beforeGet = System.currentTimeMillis();
        final LoginPage result = loginPage.get(website);
        final long afterGet = System.currentTimeMillis();

        final long totalTime = afterGet - startTime;
        logger.info("[PERF] LoginPage.open() - DONE in {} ms - get(website) took {} ms",
                    totalTime, (afterGet - beforeGet));

        return result;
    }

    public String getLoginButtonText() {
        return loginButton.getText();
    }

    public void loginToNetReveal(String username, String password, int tries) {
        boolean success = false;
        while (!success && tries > 0) {
            fillUsernameAndPassword(username, password);
            loginButton.click();
            success = wasLoginSuccessful();
            tries -= 1;
        }
        if (!success) {
            throw new IllegalStateException("Login Failed");
        }
    }

    private boolean wasLoginSuccessful() {
        By errorAlert = By.xpath("//div[@role = 'alert']");
        By successImg = By.xpath("//img[@title = 'SymphonyAI: NetReveal']");
        try {
            driver.manage().timeouts().implicitlyWait(0, java.util.concurrent.TimeUnit.MILLISECONDS);
            try {
                new org.openqa.selenium.support.ui.WebDriverWait(driver, 10).until(d ->
                        !d.findElements(successImg).isEmpty() || !d.findElements(errorAlert).isEmpty());
            } catch (org.openqa.selenium.TimeoutException e) {
                return false;
            }
            return driver.findElements(errorAlert).isEmpty() && !driver.findElements(successImg).isEmpty();
        } finally {
            driver.manage().timeouts().implicitlyWait(5, java.util.concurrent.TimeUnit.SECONDS);
        }
    }

    public void loginToNetRevealISP(String username, int tries) {
        boolean success = false;
        while (!success && tries > 0) {
            waits.waitForElementVisibility(swaSimulationLoginTextISP);
            fillIspUsername(username);
            loginButtonISP.click();
            waits.waitForElementToBeClickableAndClick(netRevealHyperLinkISP);
            success = wasLoginSuccessful();
            tries -= 1;
        }
        if (!success) {
            throw new IllegalStateException("Login Failed");
        }
    }
}