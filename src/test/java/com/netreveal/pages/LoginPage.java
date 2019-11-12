package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class LoginPage extends BasePage<LoginPage> {

    @FindBy(css = "#username")
    private WebElement usernameField;

    @FindBy(xpath = "//input[@name=\"swauserid\"]")
    private WebElement usernameFieldISP;

    @FindBy(css = "#password")
    private WebElement passwordField;

    @FindBy(id = "loginButton")
    private WebElement loginButton;

    @FindBy(xpath = "//input[@value=\"Login\"]")
    private WebElement loginButtonISP;

    @FindBy(xpath = "/html/body/h1")
    private WebElement loginFormTitle;

    @FindBy(xpath = "//div[@class='warning']")
    private WebElement warning;

    @FindBy(xpath = ("//button[@title='Search']"))
    private WebElement searchButton;

    @FindBy(xpath = ("//a[contains(text(),'NetReveal')]"))
    private WebElement netRevealHyperLinkISP;

    @FindBy(xpath = ("//b[contains(text(),'swa Simulation Login Form')]"))
    private WebElement swaSimulationLoginTextISP;

    protected Waits waits = new Waits();
    private Utils utils = new Utils();

    private void fillUsernameAndPassword(String username, String password) {
        usernameField.sendKeys(username);
        passwordField.sendKeys(password);
    }

    public static LoginPage initLoginPage() {
        return new LoginPage();
    }

    public LoginPage open(String website) {
        return new LoginPage().get(website);
    }

    public String getLoginFormTitle() {
        return loginFormTitle.getText();
    }

    public void loginToNetReveal(String username, String password) {
        if (!(utils.isElementPresent(searchButton))) {
            fillUsernameAndPassword(username, password);
            loginButton.click();
            if (utils.isElementPresent(warning) && warning.isDisplayed()) {
                System.out.println("Login Failed.");
                driver.quit();
            }
        }
    }

    public void loginToNetRevealISP(String userType) {
        waits.waitForElementVisibility(swaSimulationLoginTextISP);
        if (utils.isElementPresent(usernameFieldISP)) {
            usernameFieldISP.sendKeys(userType);
        }
        loginButtonISP.click();
        waits.waitForElementToBeClickableAndClick(netRevealHyperLinkISP);
    }
}
