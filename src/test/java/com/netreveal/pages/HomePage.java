package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.InvalidArgumentException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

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

    @FindBy(xpath = "//table[@id=\"F_EIM_QAFlagging_interactiveListTable\"]/tbody")
    private WebElement qaFlaggingTabBody;

    @FindBy(id = "F_AML_HomePageNewEscalatedAlertsL2tab")
    private WebElement newEscalatedAlertsL2Tab;

    @FindBy(id = "F_AML_HomePageNewEscalatedAutomatedAlertsL2tab")
    private WebElement newEscalatedAutomatedAlertsL2Tab;

    @FindBy(xpath = "//div[@id=\"F_AML_HomePageNewEscalatedAlertsL2\"]")
    private WebElement newEscalatedAlertsL2Div;

    @FindBy(xpath = "//div[@id=\"F_AML_HomePageNewEscalatedAutomatedAlertsL2\"]")
    private WebElement newEscalatedAutomatedAlertsL2Div;

    @FindBy(xpath = "//table[@id=\"F_AML_HomePageNewEscalatedAlertsL2_listTable\"]/tbody")
    private WebElement newEscalatedAlertsL2TabBody;

    @FindBy(xpath = "//table[@id=\"F_AML_HomePageWorkloadCases_interactiveListTable\"]/tbody")
    private WebElement workloadL2L3TabBody;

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

    @FindBy(id = "F_AML_HomePageWorkloadCasestab")
    private WebElement workloadL2L3Tab;

    @FindBy(id = "F_EIM_QAFlaggingtab")
    private WebElement qaFlaggingTab;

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

    @FindBy(xpath = "//td[contains(@id, 'CaseStatusResourceKey_filterCell' )]/select")
    private WebElement searchCaseStatusDropdown;

    @FindBy(id = "sort2862_SortButton")
    private WebElement sortButtonNewEscalatedTab;

    @FindBy(xpath = "//tr/th[@class='cell_F_AML_HomePageAlertAgeInDays']/a")
    private WebElement sortAlertAgeInDaysNewEscalatedAlerts;

    @FindBy(xpath = "//tr/th[@class='cell_F_AML_HomePageAlertIdentifier']/a")
    private WebElement sortAlertIdentifierNewEscalatedAlerts;

    @FindBy(xpath = "//tr[@id=\"F_AML_HomePageNewEscalatedAlertsL2row0\"]"
            + "/td[@class='cell_F_AML_HomePageAlertIdentifier']/a")
    private WebElement firstAlertNewEscalatedAlertsTab;

    @FindBy(xpath = "//img[@alt=\"Link to Minor Group\"]")
    private WebElement linkToMinorGroupButton;

    @FindBy(xpath = "//img[@alt=\"Add to Minor Group\"]")
    private WebElement addToMinorGroupButton;

    @FindBy(xpath = "//img[@alt=\"Assign to user\"]")
    private WebElement assignToUserButton;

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
            WebElement alert = newEscalatedAlertsL2Div.findElement(
                    By.xpath(".//a[contains(text(),'" + alertId + "')]"));
            waits.waitForElementToBeClickableAndClick(alert);
        } else {
            throw new Exception("Could now find alert on New Escalated Alerts L2 List!");
        }
    }

    public void selectAlertFromNewEscalatedAutomatedAlertsL2(String alertId) throws Exception {
        if (isAlertOnTheList(alertId, newEscalatedAutomatedAlertsL2Div)) {
            WebElement alert = newEscalatedAutomatedAlertsL2Div.findElement(
                    By.xpath(".//a[contains(text(),'" + alertId + "')]"));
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
        int watchdogLoopBreaker = 0;
        while (!alertIsVisible) {
            alert = null;
            nextButton = null;
            try {
                if (watchdogLoopBreaker >= 5000) {
                    break;
                }
                if (driver.findElement(By.xpath("//div[@class='nodata']")).isDisplayed()) {
                    // throw new Exception("The list contains no alerts!");
                    break;
                }
            } catch (Exception ignore) {
                //ignore exception - the list has alerts and search can proceed
            }
            try {
                waits.waitForElementInvisibility(load);
                WebElement tableBody = contextDiv.findElement(By.xpath(".//tbody"));
                waits.waitForElementVisibility(tableBody, 2);
            } catch (Exception e) {
                //indicate if elements are already loaded, if not start over
                continue;
            }
            try {
                alert = contextDiv.findElement(By.xpath(".//a[contains(text(),'" + alertId + "')]"));
            } catch (Exception ignore) {
                //ignore exception - could not find alert on this particular page
            }
            try {
                alertIsVisible = alert.isDisplayed();
                if (alertIsVisible) {
                    break;
                }
            } catch (Exception ignore) {
                // ignore exception - alert wasn't found. Search can proceed
            }
            try {
                nextButton = contextDiv.findElement(By.xpath(".//a[contains(@title,'Go To Next Page')]"));
            } catch (Exception e) {
                // Could not find NEXT button => This is the last page => Alert is not on the list
                break;
            }
            try {
                waits.waitForElementToBeClickableAndClick(nextButton);
            } catch (Exception e) {
                continue;
            }
            watchdogLoopBreaker++;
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
     *
     * @param tabName Description Webelement on homepage
     */
    public void switchToSectionTab(String tabName) throws InvalidArgumentException {
        switch (tabName.toLowerCase()) {
            case "my active alerts":
                waits.waitForElementToBeClickableAndClick(myActiveAlertsTab);
                break;
            case "new alerts l1":
                waits.waitForElementToBeClickableAndClick(newAlertsL1Tab);
                break;
            case "new escalated alerts l2":
                waits.waitForElementToBeClickableAndClick(newEscalatedAlertsL2Tab);
                break;
            case "new escalated automated alerts l2":
                waits.waitForElementToBeClickableAndClick(newEscalatedAutomatedAlertsL2Tab);
                break;
            case "my active cases":
                waits.waitForElementToBeClickableAndClick(myActiveCasesTab);
                break;
            case "workload l1":
                waits.waitForElementToBeClickableAndClick(workloadL1Tab);
                break;
            case "sar review cases":
                waits.waitForElementToBeClickableAndClick(sarReviewCasetab);
                break;
            case "4eye cases":
                waits.waitForElementToBeClickableAndClick(fourEyesCasesTab);
                break;
            case "workload l2/l3":
                waits.waitForElementToBeClickableAndClick(workloadL2L3Tab);
                break;
            case "qa flagging":
                waits.waitForElementToBeClickableAndClick(qaFlaggingTab);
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

    public String selectTheFirstAlertOnQaFlaggingTab() throws Exception {
        waits.waitForElementVisibility(qaFlaggingTabBody);
        List<WebElement> alerts = qaFlaggingTabBody.findElements(By.xpath("tr/td/a"));
        if (alerts.isEmpty()) {
            throw new Exception("Exception: "
                    + "Qa Flagging table contains no alerts or the program couldn't find any!");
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

    public void selectCaseOnMyActiveCasesTab(String caseName) {
        if (isCaseDisplayedOnMyActiveCasesTab(caseName)) {
            myActiveCasesTabBody.findElement(
                    By.xpath(".//a[contains(text(),'" + caseName + "')]")).click();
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

    public String selectTheNewestAlertFromNewEscalatedAlertsL2Tab() {
        waits.waitForElementVisibility(newEscalatedAlertsL2TabBody);
        waits.waitForElementToBeClickableAndClick(sortAlertAgeInDaysNewEscalatedAlerts);
        waits.waitForElementToBeClickableAndClick(sortAlertIdentifierNewEscalatedAlerts);
        waits.waitForElementToBeClickableAndClick(sortAlertIdentifierNewEscalatedAlerts);
        waits.waitForElementVisibility(newEscalatedAlertsL2TabBody);
        waits.waitForElementToBeClickableAndClick(sortButtonNewEscalatedTab);
        driver.navigate().refresh();
        String alertId = firstAlertNewEscalatedAlertsTab.getText();
        waits.waitForElementToBeClickableAndClick(firstAlertNewEscalatedAlertsTab);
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

    public boolean isButtonDisplayed(String button) {
        WebElement buttonName;
        switch (button.toLowerCase()) {
            case "link to minor group":
                buttonName = linkToMinorGroupButton;
                return utils.isElementPresent(buttonName);
            case "add to minor group":
                buttonName = addToMinorGroupButton;
                return utils.isElementPresent(buttonName);
            default:
                return false;
        }
    }

    public void searchCasesOnStatus(String caseStatus) {
        waits.waitForElementVisibility(searchCaseStatusDropdown);
        new Select(searchCaseStatusDropdown).selectByVisibleText(caseStatus);
    }

    public void markFirstFiveCasesOnWorkloadLLSection() {
        int numberOfCases = 5;
        int checkboxOrder = 2;
        for (int i = 0; i < numberOfCases; i++) {
            waits.waitForElementVisibility(workloadL2L3TabBody);
            waits.waitForElementToBeClickableAndClick(workloadL2L3TabBody.findElement(
                    By.xpath("(//input[@type='checkbox'])[" + checkboxOrder + "]")));
            checkboxOrder++;
        }
    }

    public boolean checkFirstFiveCasesOnWorkloadLLSectionOwner(String userName) {
        int numberOfCases = 5;
        int order = 1;
        boolean result = true;
        waits.waitForElementVisibility(workloadL2L3TabBody);
        while (result && numberOfCases > 0) {
            result = workloadL2L3TabBody.findElement(
                    By.xpath("(//td[@class=\" ASSIGNED_TO\"])[" + order + "]")).getText().matches(userName);
            order++;
            numberOfCases--;
        }
        return result;
    }

    public void clickAssignToUserButton() {
        waits.waitForElementToBeClickableAndClick(assignToUserButton);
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
