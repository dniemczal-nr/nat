package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.InvalidArgumentException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class HomePage extends CommonNetRevealPage<HomePage> {
    public static HomePage initHomePage() {
        return new HomePage().get();
    }

    // F_AML_HomePage --------------------------------------------------------------------------------------------------
    @FindBy(id = "F_EIM_MyAlertsSearchResultstab")
    private WebElement myActiveAlertsTab;

    @FindBy(xpath = "//table[@id=\"F_EIM_MyAlertsSearchResults_interactiveListTable\"]/tbody")
    private WebElement myActiveAlertsTabBody;

    @FindBy(id = "F_AML_HomePageNewEscalatedAlertsL2tab")
    private WebElement newEscalatedAlertsL2Tab;

    @FindBy(xpath = "//table[@id=\"F_AML_HomePageNewEscalatedAlertsL2_listTable\"]/tbody")
    private WebElement newEscalatedAlertsL2TabBody;

    @FindBy(id = "F_AML_HomePageNewAlertsL1tab")
    private WebElement newAlertsL1Tab;

    @FindBy(xpath = "//table[@id=\"F_AML_HomePageNewAlertsL1_listTable\"]/tbody")
    private WebElement newAlertsL1TabBody;


    public void enterTheFirstAlertOnMyActiveAlertsTab() throws Exception {
        waits.waitForElementVisibility(myActiveAlertsTabBody);
        List<WebElement> alerts = myActiveAlertsTabBody.findElements(By.xpath("tr/td/a"));
        if (alerts.isEmpty()) {
            throw new Exception("ERROR: My Active Alerts table contains no alerts or the program couldn't find any!");
        }
        alerts.get(0).click();
    }

    public boolean isAlertDisplayedCorrectly(String alertId, String tab) throws Exception {
        switch (tab) {
            case "My Active Alerts":
                waits.waitForElementToBeClickableAndClick(myActiveAlertsTab);
                return isDisplayedOnMyActiveAlertsTab(alertId, myActiveAlertsTabBody);
            case "New Escalated Alerts L2":
                waits.waitForElementToBeClickableAndClick(newEscalatedAlertsL2Tab);
                return isDisplayedOnNewEscalatedAlertsL2Tab(alertId, newEscalatedAlertsL2TabBody);
            default:
                throw new InvalidArgumentException("Exception in: "
                        + "I assert that the alert is correctly displayed on Home Page Sections"
                        + "\nTab name " + tab + " not recognized!");
        }
    }

    private boolean isDisplayedOnMyActiveAlertsTab(String alertId, WebElement tabBody) {
        List<WebElement> alerts = tabBody.findElements(By.xpath("tr/td[@class=\" ALERT_IDENTIFIER\"]/a"));
        for (WebElement alert : alerts) {
            if (alert.getText().matches(alertId)) {
                return true;
            }
        }
        return false;
    }

    private boolean isDisplayedOnNewEscalatedAlertsL2Tab(String alertId, WebElement tabBody) throws Exception {
        waits.waitForElementVisibility(tabBody);

        WebElement order1 = driver.findElement(By.xpath("//*[@id=\"sort2863_HeaderRow\"]/th[6]/a"));
        waits.waitForElementToBeClickableAndClick(order1);

        WebElement order2 = driver.findElement(By.xpath("//*[@id=\"sort2863_HeaderRow\"]/th[3]/a"));
        waits.waitForElementToBeClickableAndClick(order2);
        waits.waitForElementToBeClickableAndClick(order2);

        WebElement sortButton = driver.findElement(By.xpath("//*[@id=\"sort2863_SortButton\"]"));
        waits.waitForElementToBeClickableAndClick(sortButton);

        try {

            System.out.println("\n\n\n" + alertId + "\n\n\n");

            driver.navigate().refresh();


            WebElement alert = driver.findElement(
                    By.xpath("//*[@id=\"F_AML_HomePageNewEscalatedAlertsL2_listTable\"]/tbody/"
                           + "tr/td/a[contains(text(),'" + alertId + "')]"));

            System.out.println("\n\n\n\n\n\n IS IT VISIBLE? " + alertId + " \n\n\n\n\n\n");
            waits.waitForElementVisibility(alert);
            return alert.isDisplayed();
        } catch (Exception e) {
            System.out.println("\n\n\n\n\n\n " + e.getMessage() + " \n\n\n\n\n\n");
            return false;
        }
    }

    // old code below --------------------------------------------------------------------------------------------------
    // can casue errors! validate and refactor before use!
    @Deprecated
    public boolean isCreateNewAlertOptionPresent(String option) {
        WebElement button20CreateNewAlert = driver.findElement(
                By.id("EIM_buttonSection_14AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20"));
        WebElement button10CreateNewAlert = driver.findElement(
                By.id("EIM_buttonSection_14AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button10"));
        try {
            switch (option) {
                case "AML":
                    button10CreateNewAlert.isEnabled();
                    return true;
                case "AML - Activité suspecte":
                    button20CreateNewAlert.isEnabled();
                    return true;
                default:
                    return false;
            }
        } catch (Exception e) {
            return false;
        }
    }
}
