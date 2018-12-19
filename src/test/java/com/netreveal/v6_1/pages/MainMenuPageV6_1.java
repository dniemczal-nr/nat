package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.*;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

public class MainMenuPageV6_1 extends AbstractMainMenuPage {

    @FindBy(id = "home.page:cbp.logout")
    private WebElement logout;

    @FindBy(id = "eim.cm.com.screen.casemanagement")
    private WebElement wlmInvestigation;

    @FindBy(id = "eim.cm.com.screen.casemanagement:eim.cm.wlm.screen.wlm")
    private WebElement alerts;

    @FindBy(id = "eim.cm.com.screen.casemanagement:eim.se.cat.screen.search.main")
    private WebElement search;

    @FindBy(css = "#eim\\2e cm\\2e com\\2e screen\\2e casemanagement\\3a eim\\2e se\\2e cat\\2e screen\\2e search\\"
            + "2e main\\3a eim\\2e se\\2e wlm\\2e screen\\2e search\\2e wlmrealtimealerts")
    private WebElement realTimeTransactionAlerts;

    @Override
    public AbstractLoginPage clickOnLogout() {
        logout.click();
        return new LoginPageV6_1().get();
    }

    private void waitForElementVisibility(WebElement locator) {
        new WebDriverWait(driver, 20)
                .until(ExpectedConditions.visibilityOf(locator));
    }

    @Override
    public AbstractUserCreatePage goToUserCreateSection() {
        return new UserCreatePageV6_1().get();
    }

    @Override
    public AbstractRealTimeTransactionAlertsPage goToRealTimeTransactionAlerts() {
        waitForElementVisibility(wlmInvestigation);
        wlmInvestigation.sendKeys(Keys.TAB);
        Actions actions = new Actions(driver);
        actions
                .moveToElement(alerts).pause(2000)
                .moveToElement(search).pause(2000).perform();
        realTimeTransactionAlerts.click();
        return new RealTimeTransactionAlertsPageV6_1().get();
    }

    @Override
    public AbstractUserPage goToUserSection() {
        return new UserPageV6_1().get();
    }

    @Override
    public AbstractSendTestMessagePage goToSendTestMessageSection() {
        return new SendTestMessagePageV6_1().get();
    }
}