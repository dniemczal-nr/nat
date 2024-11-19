package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

public class MainMenuPage extends BasePage<MainMenuPage> {

    @FindBy(id = "cbp_logout")
    private WebElement logout;

    @FindBy(xpath = "//button[contains(@id,'closeApplicationMenu')]")
    private WebElement closeMenuButton;

    @FindBy(xpath = "//div[contains(@id,'menu-trigger')]")
    private WebElement mainMenuButton;

    @FindBy(xpath = "//nav[@id=\"mainMenu\"]")
    private WebElement mainMenuHeader;

    public static MainMenuPage initMainMenuPage() {
        return new MainMenuPage().get();
    }

    public void goToMainMenuSection() {
        waits.waitForElementToBeClickableAndClick(mainMenuButton, 30);
        waits.waitForElementVisibility(mainMenuHeader);
    }

    public WebElement getMainMenuHeader() {
        return mainMenuHeader;
    }

    protected Waits waits = new Waits();

    private Utils utils = new Utils();

    public LoginPage clickOnLogout() {
        waits.waitForElementToBeClickableAndClick(By.xpath("//div[@id='userMenu']"));
        logout.click();
        return new LoginPage().get();
    }

    public void closeMenu() {
        waits.waitForElementToBeClickableAndClick(closeMenuButton);
        waits.waitForElementVisibility(mainMenuButton);
    }

    public CommonNetRevealPage goToPage(String pageName) {
        utils.callScreen(pageName);
        return (CommonNetRevealPage) new CommonNetRevealPage().get();
    }

    public boolean isMenuItemPresent(String menuItem) {
        try {
            List<String> menuPath = new ArrayList<>(Arrays.asList(menuItem.split("->")));
            if (menuPath.size() == 1) {
                driver.findElement(By.linkText(menuPath.get(0)));
            } else {
                utils.callScreen(menuItem, 5);
            }
        } catch (Exception e) {
            return false;
        }
        return true;
    }

    public WebElement getCloseMenuButton() {
        return closeMenuButton;
    }
}