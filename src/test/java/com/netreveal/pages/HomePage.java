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

    @FindBy(id = "F_AML_HomePageActiveCases_interactiveListTable_processing")
    private WebElement myActiveCasesProcessing;

    @FindBy(id = "F_AML_HomePage4EyeCasestab")
    private WebElement fourEyesCasesTab;

    @FindBy(id = "F_AML_HomePageSARCasestab")
    private WebElement sarReviewCasetab;

    @FindBy(xpath = "//table[@id=\"F_AML_HomePageActiveCases_interactiveListTable\"]/tbody")
    private WebElement myActiveCasesTabBody;

    @FindBy(xpath = "//table[@id=\"F_AML_HomePage4EyeCases_interactiveListTable\"]/tbody")
    private WebElement fourEyesCasesTabBody;

    @FindBy(xpath = "//table[@id=\"F_AML_HomePageSARCases_interactiveListTable\"]/tbody")
    private WebElement sarReviewCasesTabBody;

    @FindBy(id = "F_AML_HomePageSARCases_interactiveListTable_info")
    private WebElement sarReviewCasesTabBodyInfo;

    @FindBy(id = "F_AML_HomePageActiveCases_interactiveListTable_F_AML_HomePageCaseName_filterCell_0")
    private WebElement caseNameMyActiveCasesInputSearch;

    @FindBy(id = "F_AML_HomePage4EyeCases_interactiveListTable_F_AML_HomePageCaseName_filterCell_0")
    private WebElement caseNameFourEyesCasesInputSearch;

    @FindBy(id = "F_AML_HomePageSARCases_interactiveListTable_F_AML_HomePageCaseName_filterCell_0")
    private WebElement caseNameSarReviewCasesInputSearch;

    //@FindBy(id = "load")
    //private WebElement loadBlock;

    @FindBy(id = "F_AML_HomePageNewEscalatedAlertsL2row0")
    private WebElement newEscalatedAlertRow0AsIndicator;


    public void selectAlertFromNewEscalatedAlertsL2(String alertId) throws Exception {
        if (isAlertOnTheList(alertId, newEscalatedAlertsL2Div)) {
            WebElement alert = driver.findElement(By.xpath("//a[contains(text(),'" + alertId + "')]"));
            waits.waitForElementToBeClickableAndClick(alert);
        } else {
            throw new Exception("Could now find alert on New Escalated Alerts L2 List!");
        }
    }

    private boolean isAlertOnTheList(String alertId, WebElement contextDiv) {
        WebElement load = driver.findElement(By.xpath("//*[@id=\"load\"]"));
        WebElement alert = null;
        WebElement nextButton = null;
        boolean alertIsVisible = false;
        while (!alertIsVisible) {
            alert = null;
            nextButton = null;
            try {
                waits.waitForElementVisibility(
                        By.xpath("//div[@class=\"sectionContent\"]/div[@class='nodata']"), 4);
                throw new Exception("The list contains no alerts!");
            } catch (Exception e) {
                //ignore
            }

            try {
                waits.waitForElementInvisibility(load);
                WebElement tableBody = contextDiv.findElement(By.xpath(".//tbody"));
                waits.waitForElementVisibility(tableBody, 2);

                //WebElement buttons = contextDiv.findElement(
                //        By.xpath(".//div[contains(@id,\"sectionContent-section\")]/form[2]/table/tbody/tr/td"));
                //waits.waitForElementVisibility(buttons, 2);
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

    public boolean isAlertDisplayedCorrectly(String alertId, String tab) throws InvalidArgumentException {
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

    public boolean isCaseDisplayedCorrectly(String caseName, String tab) throws InvalidArgumentException {
        switch (tab.toLowerCase()) {
            case "my active cases":
                waits.waitForElementToBeClickableAndClick(myActiveCasesTab);
                waits.waitForElementVisibility(myActiveCasesTabBody);
                return isCaseDisplayedOnMyActiveCasesTab(caseName);
            case "4 eye cases":
                waits.waitForElementToBeClickableAndClick(fourEyesCasesTab);
                return isCaseDisplayedOnFourEyesCaseTab(caseName);
            case "sar review cases":
                waits.waitForElementToBeClickableAndClick(sarReviewCasetab);
                return isCaseDisplayedOnSarReviewCaseTab(caseName);
            default:
                throw new InvalidArgumentException("Exception in: "
                        + "I assert that the case is correctly displayed on Home Page Sections"
                        + "\nTab name " + tab + " not recognized!");
        }
    }

    private boolean isDisplayedOnMyActiveAlertsTab(String alertId) {
        waits.waitForElementVisibility(myActiveAlertsAlertIdInputSearch);
        myActiveAlertsAlertIdInputSearch.sendKeys(alertId);
        waits.waitForElementVisibility(myActiveAlertsTabBody);
        try {
            return myActiveAlertsTabBody.findElement(
                    By.xpath(".//a[contains(text(),'" + alertId + "')]")).isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }

    /**
     * method that click on section tab on homepage
     * @param  tabName Description Webelement on homepage
     */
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
            case "SAR Review Cases":
                waits.waitForElementToBeClickableAndClick(sarReviewCasetab);
                break;
            case "4Eye Cases":
                waits.waitForElementToBeClickableAndClick(fourEyesCasesTab);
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
        waits.waitForElementVisibility(caseNameMyActiveCasesInputSearch);
        caseNameMyActiveCasesInputSearch.clear();
        caseNameMyActiveCasesInputSearch.sendKeys(caseName);
        waits.waitForElementVisibility(myActiveCasesTabBody);
        try {
            return myActiveCasesTabBody.findElement(
                    By.xpath(".//a[contains(text(),'" + caseName + "')]")).isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }

    public boolean isCaseDisplayedOnFourEyesCaseTab(String caseName) {
        waits.waitForElementVisibility(caseNameFourEyesCasesInputSearch);
        caseNameFourEyesCasesInputSearch.clear();
        caseNameFourEyesCasesInputSearch.sendKeys(caseName);
        waits.waitForElementVisibility(fourEyesCasesTabBody);
        try {
            return fourEyesCasesTabBody.findElement(
                    By.xpath(".//a[contains(text(),'" + caseName + "')]")).isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }

    public boolean isCaseDisplayedOnSarReviewCaseTab(String caseName) {
        waits.waitForElementVisibility(caseNameSarReviewCasesInputSearch);
        caseNameSarReviewCasesInputSearch.clear();
        caseNameSarReviewCasesInputSearch.sendKeys(caseName);
        waits.waitForElementVisibility(sarReviewCasesTabBody);
        try {
            return sarReviewCasesTabBody.findElement(
                    By.xpath(".//a[contains(text(),'" + caseName + "')]")).isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }

    public String selectTheNewestAlertFromNewEscalatedAlertsL2Tab() {
        waits.waitForElementVisibility(newEscalatedAlertsL2TabBody);
        WebElement order1 = newEscalatedAlertsL2TabBody.findElement(
                By.xpath("tr/th[@class='cell_F_AML_HomePageAlertAgeInDays']/a"));
        waits.waitForElementToBeClickableAndClick(order1);
        WebElement order2 = newEscalatedAlertsL2TabBody.findElement(
                By.xpath("tr/th[@class='cell_F_AML_HomePageAlertIdentifier']/a"));
        waits.waitForElementToBeClickableAndClick(order2);
        waits.waitForElementToBeClickableAndClick(order2);
        waits.waitForElementVisibility(newEscalatedAlertsL2TabBody);
        WebElement sortButton = driver.findElement(By.id("sort2862_SortButton"));
        waits.waitForElementToBeClickableAndClick(sortButton);
        driver.navigate().refresh();
        WebElement firstAlert = newEscalatedAlertsL2TabBody.findElement(
                By.xpath("tr[@id=\"F_AML_HomePageNewEscalatedAlertsL2row0\"]"
                        + "/td[@class='cell_F_AML_HomePageAlertIdentifier']/a"));
        String alertId = firstAlert.getText();
        waits.waitForElementToBeClickableAndClick(firstAlert);
        return alertId;
    }

    public void iSearchForAndSelectTheCaseOnMyActiveCasesTab(String caseName) {
        waits.waitForElementVisibility(caseNameMyActiveCasesInputSearch);
        caseNameMyActiveCasesInputSearch.clear();
        caseNameMyActiveCasesInputSearch.sendKeys(caseName);
        waits.waitForElementInvisibility(myActiveCasesProcessing);
        waits.waitForElementVisibility(myActiveCasesTabBody);
        waits.waitForElementToBeClickableAndClick(myActiveCasesTabBody.findElement(
                By.xpath(".//a[contains(text(),'" + caseName + "')]")));
    }

    public void iSearchForAndSelectTheCaseOnSarReviewCasesTab(String caseName) {
        waits.waitForElementVisibility(caseNameSarReviewCasesInputSearch);
        caseNameSarReviewCasesInputSearch.clear();
        caseNameSarReviewCasesInputSearch.sendKeys(caseName);
        waits.waitForElementVisibility(sarReviewCasesTabBody);
        waits.waitForElementToBeClickableAndClick(sarReviewCasesTabBody.findElement(
                By.xpath(".//a[contains(text(),'" + caseName + "')]")));
    }

    public void iSearchForAndSelectTheCaseOnfourEyeCasesTab(String caseName) {
        waits.waitForElementVisibility(caseNameFourEyesCasesInputSearch);
        caseNameFourEyesCasesInputSearch.clear();
        caseNameFourEyesCasesInputSearch.sendKeys(caseName);
        waits.waitForElementVisibility(fourEyesCasesTabBody);
        waits.waitForElementToBeClickableAndClick(fourEyesCasesTabBody.findElement(
                By.xpath(".//a[contains(text(),'" + caseName + "')]")));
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
