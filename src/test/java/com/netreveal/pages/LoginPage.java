package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.List;

public class LoginPage extends BasePage<LoginPage> {

    @FindBy(xpath = "//input[contains(@name,\'username\')]")
    private WebElement usernameField;

    @FindBy(xpath = "//input[@name='swauserid']")
    private WebElement usernameFieldIsp;

    @FindBy(xpath = "//input[contains(@name,\'password\')]")
    private WebElement passwordField;

    @FindBy(xpath = "//button[@type = 'submit']")
    private WebElement loginButton;

    @FindBy(xpath = "//input[@value='Login']")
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

    @FindBy(xpath = "//span[contains(text(), 'Ok')]")
    private WebElement licenceOk;

    @FindBy(xpath = "//span[@class='noticetext']")
    private WebElement licenceNoticeText;

    protected Waits waits = new Waits();
    private Utils utils = new Utils();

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
        return new LoginPage().get(website);
    }

    public String getLoginFormTitle() {
        return loginFormTitle.getText();
    }

    private List<Thread> getLoginWaitThreads() {
        List<Thread> threads = new ArrayList<>();
        threads.add(new Thread(() -> waits.waitForElementVisibility(By.xpath("//div[@class='warning']"), 100), "fail"));
        threads.add(new Thread(() -> waits.waitForElementVisibility(By.xpath("//button[@title='Search']")), "success"));
        threads.forEach(t -> {
            t.setUncaughtExceptionHandler((thread, ignored) -> {
            });
            t.start();
        });
        return threads;
    }

    private boolean wasLoginSuccessfulUsingThreads() {
        List<Thread> threads = getLoginWaitThreads();
        while (true) {
            for (Thread t : threads) {
                if (!t.isAlive()) {
                    threads.remove(t);
                    threads.get(0).interrupt();
                    return t.getName().equals("success");
                }
            }
        }
    }

    private boolean wasLoginSuccessful() {
        return !utils.isElementPresent(By.xpath("//div[@role = 'alert']"));
    }

    /**
     * @param username - username
     * @param password - password
     * @deprecated Replaced by {@link #loginToNetReveal(String username, String password, int tries)}
     */
    @Deprecated
    public void loginToNetReveal(String username, String password) {
        fillUsernameAndPassword(username, password);
        loginButton.click();
        if (utils.isElementPresent(warning) && warning.isDisplayed()) {
            System.out.println("Login Failed.");
        }
        if (utils.isElementPresent(licenceNoticeText)) {
            licenceOk.click();
        }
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

    public boolean isLoginButtonPresent() {
        return utils.isElementPresent(loginButton);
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