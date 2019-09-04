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

    @FindBy(xpath = "//div[@id=\"F_AML_HomePageNewEscalatedAlertsL2\"]")
    private WebElement newEscalatedAlertsL2Div;

    @FindBy(xpath = "//table[@id=\"F_AML_HomePageNewEscalatedAlertsL2_listTable\"]/tbody")
    private WebElement newEscalatedAlertsL2TabBody;

    @FindBy(id = "F_AML_HomePageNewAlertsL1tab")
    private WebElement newAlertsL1Tab;

    @FindBy(xpath = "//div[@id=\"F_AML_HomePageNewAlertsL1\"]")
    private WebElement newAlertsL1TabDiv;

    @FindBy(xpath = "//table[@id=\"F_AML_HomePageNewAlertsL1_listTable\"]/tbody")
    private WebElement newAlertsL1TabBody;

    @FindBy(id = "F_AML_HomePageActiveCasestab")
    private WebElement myActiveCasesTab;

    @FindBy(xpath = "//table[@id=\"F_AML_HomePageActiveCases_interactiveListTable\"]/tbody")
    private WebElement myActiveCasesTabBody;

    @FindBy(id = "F_AML_HomePageActiveCases_interactiveListTable_F_AML_HomePageCaseName_filterCell_0")
    private WebElement caseNameInputSearch;

    @FindBy(id = "F_AML_HomePageNewEscalatedAlertsL2row0")
    private WebElement newEscalatedAlertRow0AsIndicator;

    @FindBy(id = "F_AML_HomePageNewEscalatedAlertsL2F_AML_GetNextAlertL2_Btn9_spanicon")
    private WebElement newEscalatedAlertsL2GetNextAlertButton;

    @FindBy(id = "F_EIM_WorkloadL1tab")
    private WebElement workloadL1Tab;

    @FindBy(xpath = "//table[@id=\"F_EIM_WorkloadL1_interactiveListTable\"]/tbody")
    private WebElement workloadL1TabBody;

    @FindBy(id = "F_EIM_WorkloadL1_interactiveListTable_EIM_InvestigatAlertsMyAlerts_AlertId_2_2_3_filterCell_0")
    private WebElement workloadL1AlertIdInputSearch;

    public void selectAlertFromNewEscalatedAlertsL2(String alertId) throws Exception {
        if (isAlertOnTheList(alertId, newEscalatedAlertsL2Div)) {
            WebElement alert = driver.findElement(By.xpath("//a[contains(text(),'" + alertId + "')]"));
            waits.waitForElementToBeClickableAndClick(alert);
        } else {
            throw new Exception("Could now find alert on New Escalated Alerts L2 List!");
        }
    }

    private boolean isAlertOnTheList(String alertId, WebElement contextDiv) throws Exception {
        WebElement load = driver.findElement(By.xpath("//*[@id=\"load\"]"));
        WebElement alert = null;
        WebElement nextButton = null;
        boolean alertIsVisible = false;
        while (!alertIsVisible) {
            alert = null;
            nextButton = null;

            try {
                //                waits.waitForElementVisibility(
                //                        By.xpath("//div[@class=\"sectionContent\"]/div[@class='nodata']"), 1);
                if (contextDiv.findElement(By.xpath(".//div[@class='nodata']")).isDisplayed()) {
                    throw new Exception("The list contains no alerts!");
                }
            } catch (Exception e) {
                //ignore
            }

            try {
                waits.waitForElementInvisibility(load);
                WebElement tableBody = contextDiv.findElement(By.xpath(".//tbody"));
                waits.waitForElementVisibility(tableBody, 2);
            } catch (Exception e) {
                System.out.println("continue");
                continue;
            }
            try {
                //System.out.println("--------- alert id :" + alertId);
                alert = contextDiv.findElement(By.xpath(".//a[contains(text(),'" + alertId + "')]"));
            } catch (Exception e) {
                //System.out.println("cant find alert");
            }
            try {
                alertIsVisible = alert.isDisplayed();
                if (alertIsVisible) {
                    break;
                }
            } catch (Exception e) {
                //System.out.println("alert visible " + alertIsVisible);
            }
            try {
                nextButton = contextDiv.findElement(By.xpath(".//a[contains(@title,'Go To Next Page')]"));
            } catch (Exception e) {
                //System.out.println("cant find next button !!!");
                break;
            }
            try {
                waits.waitForElementToBeClickableAndClick(nextButton);
            } catch (Exception e) {
                continue;
            }
        }
        return alertIsVisible;
    }

    public String selectTheFirstAlertFromNewAlertsL1Tab() throws Exception {
        List<WebElement> alerts = newAlertsL1TabBody.findElements(
                By.xpath("tr/td[@class='cell_F_AML_HomePageAlertIdentifier']/a"));
        if (alerts.isEmpty()) {
            throw new Exception("ERROR: New Alerts L1 table contains no alerts or the program couldn't find any!");
        }
        String alertId = alerts.get(0).getText();
        alerts.get(0).click();
        return alertId;
    }

    public boolean isAlertDisplayedCorrectly(String alertId, String tab) throws Exception {
        switch (tab.toLowerCase()) {
            case "my active alerts":
                waits.waitForElementToBeClickableAndClick(myActiveAlertsTab);
                return isDisplayedOnMyActiveAlertsTab(alertId);
            case "new escalated alerts l2":
                waits.waitForElementToBeClickableAndClick(newEscalatedAlertsL2Tab);
                return isAlertOnTheList(alertId, newEscalatedAlertsL2Div);
            case "new alerts l1":
                waits.waitForElementToBeClickableAndClick(newAlertsL1Tab);
                return isAlertOnTheList(alertId, newAlertsL1TabDiv);
            default:
                throw new InvalidArgumentException("Exception in: "
                        + "I assert that the alert is correctly displayed on Home Page Sections"
                        + "\nTab name " + tab + " not recognized!");
        }
    }

    private boolean isDisplayedOnMyActiveAlertsTab(String alertId) {
        waits.waitForElementVisibility(myActiveAlertsAlertIdInputSearch);
        myActiveAlertsAlertIdInputSearch.sendKeys(alertId);
        waits.waitForElementVisibility(myActiveAlertsTabBody);
        try {
            return myActiveAlertsTabBody.findElement(
                    By.xpath("tr/td/a[contains(text(),'" + alertId + "')]")).isDisplayed();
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
            case "Workload L1":
                waits.waitForElementToBeClickableAndClick(workloadL1Tab);
                break;
            default:
                throw new InvalidArgumentException("ERROR: Tab name " + tabName + " not recognized!");
        }
    }

    public String selectTheFirstAlertOnWorkloadL1Tab() throws Exception {
        waits.waitForElementVisibility(workloadL1TabBody);
        List<WebElement> alerts = workloadL1TabBody.findElements(
                By.xpath(".//td[contains(@class, 'ALERT_IDENTIFIER')]/a"));
        if (alerts.isEmpty()) {
            throw new Exception("Exception: "
                    + "Workload L1 table contains no alerts or the program couldn't find any!");
        }
        String alertId = alerts.get(0).getText();
        alerts.get(0).click();
        return alertId;
    }

    public String selectAlertFromWorkloadL1(String alertId) throws Exception {
        waits.waitForElementVisibility(workloadL1AlertIdInputSearch);
        workloadL1AlertIdInputSearch.sendKeys(alertId);
        return selectTheFirstAlertOnWorkloadL1Tab();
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

    public String getIdOfTheFirstAlertFromNewEscalatedAlertsL2() throws Exception {
        waits.waitForElementVisibility(newEscalatedAlertsL2TabBody);
        List<WebElement> alerts = newEscalatedAlertsL2TabBody.findElements(
                By.xpath("//td[contains(@class,'cell_F_AML_HomePageAlertIdentifier')]/a"));
        if (alerts.isEmpty()) {
            throw new Exception("New Escalated Alerts L2 list is empty!");
        }
        return alerts.get(0).getText();
    }

    public void clickGetNextAlertButton() {
        waits.waitForElementToBeClickableAndClick(newEscalatedAlertsL2GetNextAlertButton);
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
