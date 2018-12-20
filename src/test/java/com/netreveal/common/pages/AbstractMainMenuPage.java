package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.Waits;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public abstract class AbstractMainMenuPage extends BasePage<AbstractMainMenuPage> {

    @FindBy(id = "menu-item.group_work.path:menu-item.all_alerts.path")
    private WebElement groupWorkAllAlerts;

    @FindBy(id = "menu-item.group_work.path")
    private WebElement groupWorkMenu;

    @FindBy(id = "cbp.logout")
    private WebElement logout;

    public abstract AbstractLoginPage clickOnLogout();

    public abstract AbstractUserCreatePage goToUserCreateSection();

    public abstract AbstractRealTimeTransactionAlertsPage goToRealTimeTransactionAlerts();

    public abstract AbstractUserPage goToUserSection();

    public abstract AbstractSendTestMessagePage goToSendTestMessageSection();

    protected Waits waits = new Waits();

}
