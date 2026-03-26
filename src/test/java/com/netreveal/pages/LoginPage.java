package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

public class LoginPage extends BasePage<LoginPage> {

    @FindBy(xpath = "//input[@name = 'username']")
    private WebElement usernameField;

    @FindBy(xpath = "//input[@name='swauserid']")
    private WebElement usernameFieldIsp;

    @FindBy(xpath = "//input[@name = 'password']")
    private WebElement passwordField;

    @FindBy(xpath = "//body[contains(@class,'loginPage')]//button")
    private WebElement loginButton;

    @FindBy(xpath = "//input[contains(@name,'login')]")
    private WebElement ssoSignInButton;

    @FindBy(xpath = "//label[contains(@for,'id0')]")
    private WebElement ssoIdentityProviderRadioInput;

    @FindBy(xpath = "//*[text()='Send anyway']")
    private WebElement ssoSendAnywayButton;

    @FindBy(xpath = "//button[contains(@id,'sso-login')]")
    private WebElement ssoStartSingleSignOnButton;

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
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

    public static LoginPage initLoginPage() {
        return new LoginPage();
    }

    private void fillUsernameAndPassword(String username, String password) {
        waits.waitForElementVisibility(usernameField);
        usernameField.clear();
        usernameField.sendKeys(username);

        waits.waitForElementToBeClickable(passwordField);
        passwordField.clear();
        passwordField.sendKeys(password);
    }

    private void fillSsoUsernameAndPassword(String username, String password) {
        logger.info("before wait");
        utils.takeScreenshotAndAttachToTheCurrentStep("before");
        waits.waitForElementVisibility(usernameField);
        logger.info("after wait");
        utils.takeScreenshotAndAttachToTheCurrentStep("after");
        usernameField.clear();
        usernameField.sendKeys(username);

        waits.waitForElementToBeClickable(passwordField);
        passwordField.clear();
        passwordField.sendKeys(password);
        logger.info("after all");
        utils.takeScreenshotAndAttachToTheCurrentStep("all");
    }

    private void fillIspUsername(String username) {
        waits.waitForElementToBeClickableAndClick(usernameFieldIsp);
        usernameFieldIsp.clear();
        usernameFieldIsp.sendKeys(username);
    }

    public static LoginPage open(String website) {
        return new LoginPage().get(website);
    }

    public void refreshPage() {
        driver.navigate().refresh();
    }

    public void storePageTitle() {
        scenarioDataContainer.putValue("PageTitle", driver.getTitle());
    }

    public String getLoginButtonText() {
        return loginButton.getText();
    }

    public String getSsoStartSingleSignOnButtonText() {
        return ssoStartSingleSignOnButton.getText();
    }

    public void loginToNetReveal(String username, String password) {
        fillUsernameAndPassword(username, password);
        loginButton.click();
    }

    public void loginWithSsoToNetReveal(String username, String password) {
        iClickOnIdentityProviderRadioButton();
        iClickOnStartSingleSignOnButton();
        logger.info("after singlesign");
        utils.takeScreenshotAndAttachToTheCurrentStep("after singlesign");
        utils.waitFor("4");
        if (utils.isElementPresent(ssoSignInButton)) {
            fillSsoUsernameAndPassword(username, password);
            ssoSignInButton.click();
        }
        utils.waitFor("4");
        Actions actions = new Actions(driver);
        actions.sendKeys("thisisunsafe").perform();
    }

    public void iClickOnIdentityProviderRadioButton() {
        waits.waitForElementVisibility(ssoIdentityProviderRadioInput);
        ssoIdentityProviderRadioInput.click();
    }

    public void iClickOnStartSingleSignOnButton() {
        waits.waitForElementVisibility(ssoStartSingleSignOnButton);
        ssoStartSingleSignOnButton.click();
    }

    private boolean wasLoginSuccessful() {
        return utils.isElementPresent(By.xpath("//div[contains(@title,'Menu')]"));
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