package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import com.util.Config;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.List;

public class LoginPage extends BasePage<LoginPage> {

    @FindBy(css = "#username")
    private WebElement usernameField;

    @FindBy(css = "#password")
    private WebElement passwordField;

    @FindBy(id = "loginButton")
    private WebElement loginButton;

    @FindBy(xpath = "/html/body/h1")
    private WebElement loginFormTitle;

    @FindBy(xpath = "//div[@class='warning']")
    private WebElement warning;

    private Utils utils = new Utils();
    protected Waits waits = new Waits();

    public static LoginPage initLoginPage() {
        return new LoginPage().get();
    }

    private void fillUsernameAndPassword(String username, String password) {
        waits.waitForElementToBeClickableAndClick(usernameField);
        usernameField.clear();
        usernameField.sendKeys(username);
        waits.waitForElementToBeClickableAndClick(passwordField);
        passwordField.clear();
        passwordField.sendKeys(password);
    }

    public boolean isUserLoggedOut() {
        waits.waitForElementVisibility(By.xpath("//h1"));
        return utils.isElementPresent(By.xpath("//h1[contains(text(),\"Login to NetReveal\")]"));
    }

    public LoginPage open(String website) {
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

    private boolean wasLoginSuccessfulThreaded() {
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
     * @deprecated Replaced by {@link #loginToNetReveal(String username, String password, int tries)}
     */
    @Deprecated
    public void loginToNetReveal(String username, String password) {
        if (!(utils.isElementPresent(By.xpath("//button[@title='Search']")))) {
            fillUsernameAndPassword(username, password);
            loginButton.click();
            if (utils.isElementPresent(By.xpath("//div[@class='warning']")) && warning.isDisplayed()) {
                System.out.println("Login Failed.");
                driver.quit();
            }
        }
    }

    public void loginToNetReveal(String username, String password, int tries) {
        boolean success = false;
        System.out.print("Login Start");
        while (!success && tries > 0) {
            fillUsernameAndPassword(username, password);
            loginButton.click();
            success = wasLoginSuccessful();
            tries -= 1;
            System.out.print(tries + "Login Failed");
        }
        if (!success) {
            throw new IllegalStateException("Login Failed");
        }
    }

    public void loginToNetReveal(String username, int tries) {
        boolean success = false;
        while (!success && tries > 0) {
            fillUsernameAndPassword(username, Config.getCommonQaUserPassword());
            loginButton.click();
            success = wasLoginSuccessful();
            tries -= 1;
        }
        if (!success) {
            throw new IllegalStateException("Login Failed");
        }
    }

    public void loginToNetReveal(String username) {
        int tries = 3;
        boolean success = false;
        while (!success && tries > 0) {
            fillUsernameAndPassword(username, Config.getCommonQaUserPassword());
            loginButton.click();
            success = wasLoginSuccessful();
            tries -= 1;
        }
        if (!success) {
            throw new IllegalStateException("Login Failed");
        }
    }
}
