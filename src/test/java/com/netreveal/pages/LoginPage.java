package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import org.openqa.selenium.By;
import org.openqa.selenium.TimeoutException;
import org.openqa.selenium.UnhandledAlertException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

public class LoginPage extends BasePage<LoginPage> {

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
        LoginPage page = new LoginPage();
        try {
            return page.get(website);
        } catch (org.openqa.selenium.UnhandledAlertException first) {
            // Best-effort dismiss if alert still exists
            try {
                org.openqa.selenium.WebDriver driver = page.driver;
                if (driver != null) {
                    try {
                        new org.openqa.selenium.support.ui.WebDriverWait(driver, 1)
                                .until(org.openqa.selenium.support.ui.ExpectedConditions.alertIsPresent());
                        driver.switchTo().alert().dismiss();
                    } catch (org.openqa.selenium.TimeoutException | org.openqa.selenium.NoAlertPresentException ignored) {
                        // alert already gone
                    }
                }
                return page.get(website); // single retry
            } catch (Throwable second) {
                throw new RuntimeException("Open failed after alert-safe retry", second);
            }
        }
    }

    public void refreshPage() {
        driver.navigate().refresh();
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
            System.out.println("was login successful? " + success);
            tries -= 1;
            System.out.println("remaining login attempts: " + tries);
        }
        if (!success) {
            throw new IllegalStateException("Login Failed");
        }
    }

    private boolean wasLoginSuccessful() {
        // return !utils.isElementPresent(By.xpath("//div[@role = 'alertdialog']"));
        try {
            WebDriverWait wait = new WebDriverWait(driver, 3);
            wait.until(ExpectedConditions.visibilityOfElementLocated(By.xpath("//div[@role='alertdialog']")));
            return false; // alert found → login NOT successful
        } catch (TimeoutException e) {
            return true; // alert did NOT appear → login successful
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