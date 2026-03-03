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

    public LoginPage() {
        super();
        logger.debug(">>> PERFORMANCE: LoginPage constructor called");
    }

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
        long startTime = System.currentTimeMillis();
        logger.info(">>> PERFORMANCE: LoginPage.open() started for URL: {}", website);

        long beforeNewLoginPage = System.currentTimeMillis();
        LoginPage loginPage = new LoginPage();
        long afterNewLoginPage = System.currentTimeMillis();
        logger.info(">>> PERFORMANCE: new LoginPage() took {} ms", (afterNewLoginPage - beforeNewLoginPage));

        long beforeGet = System.currentTimeMillis();
        LoginPage result = loginPage.get(website);
        long afterGet = System.currentTimeMillis();
        logger.info(">>> PERFORMANCE: loginPage.get(website) took {} ms", (afterGet - beforeGet));

        long endTime = System.currentTimeMillis();
        long totalTime = endTime - startTime;
        logger.info(">>> PERFORMANCE: LoginPage.open() completed in {} ms ({} seconds)", totalTime, totalTime / 1000.0);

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
        if (!utils.isElementPresent(By.xpath("//div[@role = 'alert']")) && utils.isElementPresent(By.xpath("//img[@title = 'SymphonyAI: NetReveal']"))) {
            return true;
        }
        return false;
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