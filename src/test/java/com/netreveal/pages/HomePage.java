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

    @FindBy(id = "F_EIM_MyAlertsSearchResults_interactiveListTable_EIM_InvestigatAlertsMyAlerts_AlertId_2_filterCell_0")
    private WebElement myActiveAlertsAlertIdInputSearch;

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

    @FindBy(id = "F_AML_HomePageActiveCasestab")
    private WebElement myActiveCasesTab;

    @FindBy(xpath = "//table[@id=\"F_AML_HomePageActiveCases_interactiveListTable\"]/tbody")
    private WebElement myActiveCasesTabBody;

    @FindBy(id = "F_AML_HomePageActiveCases_interactiveListTable_F_AML_HomePageCaseName_filterCell_0")
    private WebElement caseNameInputSearch;

    public String selectTheNewestAlertFromNewAlertsL1Tab() throws Exception {
        waits.waitForElementVisibility(newAlertsL1TabBody);
        WebElement order1 = newAlertsL1TabBody.findElement(
                By.xpath("tr/th[@class='cell_F_AML_HomePageAlertAgeInDays']/a"));
        waits.waitForElementToBeClickableAndClick(order1);
        WebElement order2 = newAlertsL1TabBody.findElement(
                By.xpath("tr/th[@class='cell_F_AML_HomePageAlertIdentifier']/a"));
        waits.waitForElementToBeClickableAndClick(order2);
        waits.waitForElementToBeClickableAndClick(order2);
        WebElement sortButton = driver.findElement(By.id("sort2874_SortButton"));
        waits.waitForElementToBeClickableAndClick(sortButton);
        driver.navigate().refresh();
        List<WebElement> alerts = newAlertsL1TabBody.findElements(
                By.xpath("tr/td[@class='cell_F_AML_HomePageAlertIdentifier']/a"));
        if (alerts.isEmpty()) {
            throw new Exception("ERROR: New Alerts L1 table contains no alerts or the program couldn't find any!");
        }
        String alertId = alerts.get(0).getText();
        alerts.get(0).click();
        return alertId;
    }

    public boolean isAlertDisplayedCorrectly(String alertId, String tab) throws InvalidArgumentException {
        switch (tab) {
            case "My Active Alerts":
                waits.waitForElementToBeClickableAndClick(myActiveAlertsTab);
                return isDisplayedOnMyActiveAlertsTab(alertId);
            case "New Escalated Alerts L2":
                waits.waitForElementToBeClickableAndClick(newEscalatedAlertsL2Tab);
                return isDisplayedOnNewEscalatedAlertsL2Tab(alertId);
            case "New Alerts L1":
                waits.waitForElementToBeClickableAndClick(newAlertsL1Tab);
                return isDisplayedOnNewAlertL1Tab(alertId);
            default:
                throw new InvalidArgumentException("Exception in: "
                        + "I assert that the alert is correctly displayed on Home Page Sections"
                        + "\nTab name " + tab + " not recognized!");
        }
    }

    private boolean isDisplayedOnMyActiveAlertsTab(String alertId) {
        waits.waitForElementVisibility(myActiveAlertsAlertIdInputSearch);
        myActiveAlertsAlertIdInputSearch.sendKeys(alertId);
        driver.navigate().refresh();
        waits.waitForElementVisibility(myActiveAlertsTabBody);
        try {
            return myActiveAlertsTabBody.findElement(
                    By.xpath("tr/td/a[contains(text(),'" + alertId + "')]")).isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }

    private boolean isDisplayedOnNewEscalatedAlertsL2Tab(String alertId) {
        waits.waitForElementVisibility(newEscalatedAlertsL2TabBody);
        WebElement order1 = newEscalatedAlertsL2TabBody.findElement(
                By.xpath("tr/th[@class='cell_F_AML_HomePageAlertAgeInDays']/a"));
        waits.waitForElementToBeClickableAndClick(order1);
        WebElement order2 = newEscalatedAlertsL2TabBody.findElement(
                By.xpath("tr/th[@class='cell_F_AML_HomePageAlertIdentifier']/a"));
        waits.waitForElementToBeClickableAndClick(order2);
        waits.waitForElementToBeClickableAndClick(order2);
        WebElement sortButton = driver.findElement(By.id("sort2863_SortButton_spanicon"));
        waits.waitForElementToBeClickableAndClick(sortButton);
        driver.navigate().refresh();
        try {
            WebElement alert = newEscalatedAlertsL2TabBody.findElement(
                    By.xpath("tr/td/a[contains(text(),'" + alertId + "')]"));
            return alert.isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }

    private boolean isDisplayedOnNewAlertL1Tab(String alertId) {
        waits.waitForElementVisibility(newAlertsL1TabBody);
        WebElement order1 = newAlertsL1TabBody.findElement(
                By.xpath("tr/th[@class='cell_F_AML_HomePageAlertAgeInDays']/a"));
        waits.waitForElementToBeClickableAndClick(order1);
        WebElement order2 = newAlertsL1TabBody.findElement(
                By.xpath("tr/th[@class='cell_F_AML_HomePageAlertIdentifier']/a"));
        waits.waitForElementToBeClickableAndClick(order2);
        waits.waitForElementToBeClickableAndClick(order2);
        WebElement sortButton = driver.findElement(By.id("sort2874_SortButton"));
        waits.waitForElementToBeClickableAndClick(sortButton);
        driver.navigate().refresh();
        try {
            WebElement alert = newAlertsL1TabBody.findElement(By.xpath("tr/td/a[contains(text(),'" + alertId + "')]"));
            return alert.isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }

    public void switchToSectionTab(String tabName) throws InvalidArgumentException {
        switch (tabName) {
            case "My Active Alerts":
                waits.waitForElementToBeClickableAndClick(myActiveAlertsTab);
                break;
            case "New Alerts L1":
                waits.waitForElementToBeClickableAndClick(newAlertsL1Tab);
                break;
            case "New Escalated Alerts L2":
                waits.waitForElementToBeClickableAndClick(newEscalatedAlertsL2Tab);
                break;
            case "My Active Cases":
                waits.waitForElementToBeClickableAndClick(myActiveCasesTab);
                break;
            default:
                throw new InvalidArgumentException("ERROR: Tab name " + tabName + " not recognized!");
        }
    }

    public String selectTheFirstAlertOnMyActiveAlertsTab() throws Exception {
        waits.waitForElementVisibility(myActiveAlertsTabBody);
        List<WebElement> alerts = myActiveAlertsTabBody.findElements(By.xpath("tr/td/a"));
        if (alerts.isEmpty()) {
            throw new Exception("Exception: "
                    + "My Active Alerts table contains no alerts or the program couldn't find any!");
        }
        String alertId = alerts.get(0).getText();
        alerts.get(0).click();
        return alertId;
    }

    public String selectAlertFromMyActiveAlerts(String alertId) throws Exception {
        waits.waitForElementVisibility(myActiveAlertsAlertIdInputSearch);
        myActiveAlertsAlertIdInputSearch.sendKeys(alertId);
        return selectTheFirstAlertOnMyActiveAlertsTab();
    }

    public String selectTheFirstAlertFromNewEscalatedAlertsL2Tab() throws Exception {
        waits.waitForElementVisibility(newEscalatedAlertsL2TabBody);
        List<WebElement> alerts = newEscalatedAlertsL2TabBody.findElements(By.xpath("tr/td/a"));
        if (alerts.isEmpty()) {
            throw new Exception("ERROR: New Escalated Alerts L2 table contains no alerts "
                    + "or the program couldn't find any!");
        }
        String alertId = alerts.get(0).getText();
        alerts.get(0).click();
        return alertId;
    }

    public boolean isCaseDisplayedOnMyActiveCasesTab(String caseName) {
        waits.waitForElementVisibility(caseNameInputSearch);
        caseNameInputSearch.sendKeys(caseName);
        waits.waitForElementVisibility(myActiveCasesTabBody);
        try {
            return myActiveCasesTabBody.findElement(
                    By.xpath("tr/td/a[contains(text(),'" + caseName + "')]")).isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }


    // old code below --------------------------------------------------------------------------------------------------
    // can cause errors! validate and refactor before use!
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
