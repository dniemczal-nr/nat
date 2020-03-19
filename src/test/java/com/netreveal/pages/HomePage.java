package com.netreveal.pages;

import com.netreveal.glue.ScenarioDataContainer;
import org.openqa.selenium.*;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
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

    @FindBy(xpath = "//table[@id=\"F_EIM_QAAlerts_interactiveListTable\"]/tbody")
    private WebElement qaAlertsTabBody;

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

    @FindBy(xpath = "//table[@id=\"F_AML_HomePageNewEscalatedAutomatedAlertsL2_listTable\"]/tbody")
    private WebElement newEscalatedAutomatedAlertsL2TabBody;

    @FindBy(xpath = "//table[@id=\"F_AML_HomePageWorkloadCases_interactiveListTable\"]/tbody")
    private WebElement workloadL2L3TabBody;

    @FindBy(xpath = "//table[@id=\"F_AML_HomePageChallengeCases_interactiveListTable\"]/tbody")
    private WebElement challengeCasesTabBody;

    @FindBy(id = "F_AML_HomePageChallengeCasestab")
    private WebElement challengeCasesTab;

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

    @FindBy(id = "F_EIM_MyAlertsSearchResults_interactiveListTable_processing")
    private WebElement myAlertsProcessing;

    @FindBy(id = "F_AML_HomePageWorkloadCases_interactiveListTable_processing")
    private WebElement workloadCasesProcessing;

    @FindBy(id = "F_AML_HomePageSARCases_interactiveListTable_processing")
    private WebElement sarCasesProcessing;

    @FindBy(id = "F_AML_HomePageChallengeCases_interactiveListTable_processing")
    private WebElement challengeProcessing;

    @FindBy(id = "F_AML_HomePage4EyeCases_interactiveListTable_processing")
    private WebElement fourEyesCasesProcessing;

    @FindBy(id = "load")
    private WebElement processing;

    @FindBy(id = "F_AML_HomePage4EyeCasestab")
    private WebElement fourEyesCasesTab;

    @FindBy(id = "F_AML_HomePageSARCasestab")
    private WebElement sarReviewCasetab;

    @FindBy(id = "F_AML_HomePageWorkloadCasestab")
    private WebElement workloadL2L3Tab;

    @FindBy(id = "F_EIM_ClosedAlertstab")
    private WebElement closedAlertsTab;

    @FindBy(id = "F_EIM_QAFlaggingtab")
    private WebElement qaFlaggingTab;

    @FindBy(id = "F_EIM_QAAlertstab")
    private WebElement qaAlertsTab;

    @FindBy(xpath = "//table[@id=\"F_AML_HomePageActiveCases_interactiveListTable\"]/tbody")
    private WebElement myActiveCasesTabBody;

    @FindBy(xpath = "//table[@id=\"F_EIM_ClosedAlerts_interactiveListTable\"]/tbody")
    private WebElement closedAlertsTabBody;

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

    @FindBy(id = "F_AML_HomePageChallengeCases_interactiveListTable_F_AML_HomePageCaseName_filterCell_0")
    private WebElement caseNameChallengeCasesInputSearch;

    @FindBy(xpath = "//td[contains(@id,'F_AML_HomePageCaseStatusResourceKey_filterCell')]/span/input")
    private WebElement caseStatusInput;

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

    @FindBy(xpath = "//img[@alt=\"Link alert(s) to a new case\"]")
    private WebElement linkAlertsToANewCaseButton;

    @FindBy(xpath = "//img[@alt=\"Send Email\"]")
    private WebElement sendEmailButton;

    @FindBy(xpath = "//th/div[@class='DataTables_sort_wrapper' and contains(text(),'Branch')]")
    private WebElement branchTableField;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_12')]/span[contains(text(),'Branch')]")
    private WebElement branchShowOrHideColumnsField;

    @FindBy(xpath = "//th/a[contains(text(),'Branch')]")
    private WebElement branchTableQueueVersionField;

    @FindBy(xpath = "//th/div[@class='DataTables_sort_wrapper' and contains(text(),'Market')]")
    private WebElement marketTableField;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_20')]/span[contains(text(),'Market')]")
    private WebElement marketShowOrHideColumnsField;

    @FindBy(xpath = "//th/a[contains(text(),'Market')]")
    private WebElement marketTableQueueVersionField;

    @FindBy(xpath = "//th/div[@class='DataTables_sort_wrapper' and contains(text(),'Business Line')]")
    private WebElement businessLineTableField;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_13')]/span[contains(text(),'Business Line')]")
    private WebElement businessLineShowOrHideColumnsField;

    @FindBy(xpath = "//a[contains(@id,'_interactiveListTable_8')]")
    private WebElement showOrHideColumnsButton;

    @FindBy(xpath = "//th/a[contains(text(),'Business Line')]")
    private WebElement businessLineTableQueueVersionField;

    @FindBy(xpath = "//th/div[@class='DataTables_sort_wrapper' and contains(text(),'Business Group')]")
    private WebElement businessGroupTableField;

    @FindBy(xpath = "//th/a[contains(text(),'Business Group')]")
    private WebElement businessGroupTableQueueVersionField;

    @FindBy(xpath = "//img[@alt=\"Assign to user\"]")
    private WebElement assignToUserButton;

    @FindBy(id = "F_AML_HomePageNewEscalatedAlertsL2row0")
    private WebElement newEscalatedAlertRow0AsIndicator;

    @FindBy(id = "F_AML_HomePageNewEscalatedAlertsL2F_AML_GetNextAlertL2_Btn9_spanicon")
    private WebElement newEscalatedAlertsL2GetNextAlertButton;

    @FindBy(id = "F_AML_HomePageNewEscalatedAutomatedAlertsL2F_AML_GetNextAlertAutoL2_Btn9_spanicon")
    private WebElement newEscalatedAutomatedAlertsL2GetNextAlertButton;

    @FindBy(id = "F_EIM_WorkloadL1tab")
    private WebElement workloadL1Tab;

    @FindBy(xpath = "//table[@id=\"F_EIM_WorkloadL1_interactiveListTable\"]/tbody")
    private WebElement workloadL1TabBody;

    @FindBy(id = "F_EIM_WorkloadL1_interactiveListTable_EIM_InvestigatAlertsMyAlerts_AlertId_2_2_3_filterCell_0")
    private WebElement workloadL1AlertIdInputSearch;

    @FindBy(xpath = "//td[contains(@id,'Status')]/span/button@class="
            + "'ui-button ui-widget ui-button-icon-only ui-corner-right ui-button-icon ui-combobox-button']")
    private WebElement workloadL2L3StatusDropdownButton;

    public void selectAlertFromNewEscalatedAlertsL2(String alertId) throws Exception {
        if (isAlertOnTheList(alertId, newEscalatedAlertsL2Div)) {
            WebElement alert = newEscalatedAlertsL2Div.findElement(
                    By.xpath(".//a[contains(text(),'" + alertId + "')]"));
            waits.waitForElementToBeClickableAndClick(alert);
        } else {
            throw new Exception("Could now find alert on New Escalated Alerts L2 List!:" + alertId);
        }
    }

    public void selectAlertFromNewAlertsL1(String alertId) throws Exception {
        if (isAlertOnTheList(alertId, newAlertsL1TabDiv)) {
            WebElement alert = newAlertsL1TabDiv.findElement(
                    By.xpath(".//a[contains(text(),'" + alertId + "')]"));
            waits.waitForElementToBeClickableAndClick(alert);
        } else {
            throw new Exception("Could now find alert on New Alerts L1 List!");
        }
    }

    public void selectAlertFromNewAlertsL1(ArrayList<String> alertId) throws Exception {
        if (isAlertOnTheList(alertId.get(0), newAlertsL1TabDiv)) {
            WebElement alert = newAlertsL1TabDiv.findElement(
                    By.xpath(".//a[contains(text(),'" + alertId.get(0) + "')]"));
            waits.waitForElementToBeClickableAndClick(alert);
        } else {
            throw new Exception("Could now find alert on New Alerts L1 List!");
        }
    }

    public void selectAlertFromNewEscalatedAutomatedAlertsL2(String alertId) throws Exception {
        if (isAlertOnTheList(alertId, newEscalatedAutomatedAlertsL2Div)) {
            WebElement alert = newEscalatedAutomatedAlertsL2Div.findElement(
                    By.xpath(".//a[contains(text(),'" + alertId + "')]"));
            waits.waitForElementToBeClickableAndClick(alert);
        } else {
            throw new Exception("Could not find alert on New Escalated Automated Alerts L2 List!:" + alertId);
        }
    }

    public void linkSelectedAlertToNewCaseOnNewEscalatedAlertsL2(String alertId) throws Exception {
        if (isAlertOnTheList(alertId, newEscalatedAlertsL2Div)) {
            WebElement alertCheckbox = driver.findElement(
                    By.xpath("//tbody/tr[td[@class='cell_F_AML_HomePageAlertIdentifier']]/td/input[@type='checkbox']"));
            waits.waitForElementToBeClickableAndClick(alertCheckbox);
            waits.waitForElementToBeClickableAndClick(linkAlertsToANewCaseButton);
        } else {
            throw new Exception("Could now find alert on New Escalated Alerts L2 List!" + alertId);
        }
    }

    public boolean isAlertOnTheList(String alertId, WebElement contextDiv) {
        WebElement load = driver.findElement(By.xpath("//*[@id=\"load\"]"));
        goToFirstPageOnTheList(contextDiv, load);
        if (checkIsAlertOnTheList(alertId, contextDiv, load, checkIfListIsEmpty(contextDiv))) {
            return true;
        } else {
            // process again if alert is not on the list
            goToFirstPageOnTheList(contextDiv, load);
            return checkIsAlertOnTheList(alertId, contextDiv, load, checkIfListIsEmpty(contextDiv));
        }
    }

    private void goToFirstPageOnTheList(WebElement contextDiv, WebElement load) {
        waits.waitForElementInvisibility(load);
        try {
            while (true) {
                waits.waitForElementToBeClickableAndClick(contextDiv.findElement(By.xpath(
                        ".//a[contains(@title,'Go To Previous Page')]")));
                Thread.sleep(2000);
            }
        } catch (Exception ignore) {
            // there is no previous page
        }
    }

    private boolean checkIfListIsEmpty(WebElement contextDiv) {
        try {
            waits.waitForElementVisibility(contextDiv.findElement(By.xpath(".//div[@class='nodata']")), 5);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    private boolean checkIsAlertOnTheList(String alertId, WebElement contextDiv, WebElement load, boolean listIsEmpty) {
        WebElement alert = null;
        WebElement nextButton = null;
        int watchdogLoopBreaker = 0;
        boolean alertIsVisible = false;
        while (!alertIsVisible && !listIsEmpty) {
            alert = null;
            nextButton = null;
            waits.waitForElementInvisibility(load);
            try {
                if (watchdogLoopBreaker >= 5000) {
                    break;
                }
            } catch (Exception ignore) {
                //ignore exception - we can process
            }
            try {
                Thread.sleep(2000);
                waits.waitForElementVisibility(contextDiv.findElement(
                        By.xpath(".//a[contains(text(),'" + alertId + "')]")));
                alertIsVisible = true;
                break;
            } catch (Exception ignore) {
                //ignore exception - could not find alert on this particular page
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
                By.xpath(".//td[@class='cell_F_AML_HomePageAlertIdentifier']/a"));
        if (alerts.isEmpty()) {
            throw new Exception("ERROR: New Alerts L1 table contains no alerts or the program couldn't find any!");
        }
        String alertId = alerts.get(0).getText();
        alerts.get(0).click();
        return alertId;
    }

    public String selectTheFirstNotLockedAlertFromNewAlertsL1Tab() throws Exception {
        waits.waitForElementInvisibility(processing,120);
        waits.waitForElementVisibility(newAlertsL1TabBody);
        waits.waitForElementVisibility(newAlertsL1TabBody.findElement(By.id("F_AML_HomePageNewAlertsL1row0")));
        List<WebElement> rows = newAlertsL1TabBody.findElements(
                By.xpath(".//tr[contains(@id,'F_AML_HomePageNewAlertsL1row')]"));
        if (rows.isEmpty()) {
            throw new Exception("ERROR: New Alerts L1 table contains no alerts or the program couldn't find any!");
        }
        WebElement alert = null;
        for (WebElement row : rows) {
            try {
                row.findElement(By.xpath(".//img[@alt='Row locked']"));
            } catch (NoSuchElementException e) {
                alert = row.findElement(By.xpath(".//td[contains(@class,'HomePageAlertIdentifier')]/a"));
                break;
            }
        }
        String alertId = alert.getText();
        waits.waitForElementToBeClickableAndClick(alert);
        return alertId;
    }

    public boolean isAlertDisplayedCorrectly(String alertId, String tab) throws Exception {
        switch (tab.toLowerCase()) {
            case "my active alerts":
                waits.waitForElementToBeClickableAndClick(myActiveAlertsTab);
                waits.waitForElementVisibility(myActiveAlertsTabBody);
                return isDisplayedOnMyActiveAlertsTab(alertId);
            case "new escalated alerts l2":
                waits.waitForElementToBeClickableAndClick(newEscalatedAlertsL2Tab);
                waits.waitForElementVisibility(newEscalatedAlertsL2Div);
                return isAlertOnTheList(alertId, newEscalatedAlertsL2Div);
            case "new escalated automated alerts l2":
                waits.waitForElementToBeClickableAndClick(newEscalatedAutomatedAlertsL2Tab);
                waits.waitForElementVisibility(newEscalatedAutomatedAlertsL2Div);
                return isAlertOnTheList(alertId, newEscalatedAutomatedAlertsL2Div);
            case "new alerts l1":
                waits.waitForElementToBeClickableAndClick(newAlertsL1Tab);
                waits.waitForElementVisibility(newAlertsL1TabDiv);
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
                waits.waitForElementVisibility(fourEyesCasesTabBody);
                return isCaseDisplayedOnFourEyesCaseTab(caseName);
            case "sar review cases":
                waits.waitForElementToBeClickableAndClick(sarReviewCasetab);
                waits.waitForElementVisibility(sarReviewCasesTabBody);
                return isCaseDisplayedOnSarReviewCaseTab(caseName);
            case "challenge cases":
                waits.waitForElementToBeClickableAndClick(challengeCasesTab);
                waits.waitForElementVisibility(challengeCasesTabBody);
                return isCaseDisplayedOnChallengeCaseTab(caseName);
            default:
                throw new InvalidArgumentException("Exception in: "
                        + "I assert that the case is correctly displayed on Home Page Sections"
                        + "\nTab name " + tab + " not recognized!");
        }
    }

    private boolean isDisplayedOnMyActiveAlertsTab(String alertId) {
        waits.waitForElementVisibility(myActiveAlertsAlertIdInputSearch);
        myActiveAlertsAlertIdInputSearch.clear();
        for (int i = 0; i < alertId.length(); i++) {
            myActiveAlertsAlertIdInputSearch.sendKeys(Character.toString(alertId.toCharArray()[i]));
            waits.waitForElementInvisibility(myAlertsProcessing);
        }
        myActiveAlertsAlertIdInputSearch.sendKeys(Keys.ENTER);
        waits.waitForElementInvisibility(myAlertsProcessing);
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
            case "4 eye cases":
                waits.waitForElementToBeClickableAndClick(fourEyesCasesTab);
                break;
            case "workload l2/l3":
                waits.waitForElementToBeClickableAndClick(workloadL2L3Tab);
                break;
            case "qa flagging":
                waits.waitForElementToBeClickableAndClick(qaFlaggingTab);
                break;
            case "qa alerts":
                waits.waitForElementToBeClickableAndClick(qaAlertsTab);
                break;
            case "closed alerts":
                waits.waitForElementToBeClickableAndClick(closedAlertsTab);
                break;
            case "challenge cases":
                waits.waitForElementToBeClickableAndClick(challengeCasesTab);
                break;
            default:
                throw new InvalidArgumentException("ERROR: Tab name " + tabName + " not recognized!");
        }
    }

    public String selectTheFirstAlertOnWorkloadL1Tab() throws Exception {
        waits.waitForElementInvisibility(processing);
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

    public String selectTheFirstNonLockedAlertFromWorkloadL1Tab() throws Exception {
        waits.waitForElementInvisibility(processing);
        waits.waitForElementVisibility(workloadL1TabBody);
        List<WebElement> rows = workloadL1TabBody.findElements(
                By.xpath(".//tr[contains(@role,'row')]"));
        if (rows.isEmpty()) {
            throw new Exception("ERROR: Workload L1 table contains no alerts or the program couldn't find any!");
        }
        WebElement alert = null;
        for (WebElement row : rows) {
            try {
                row.findElement(By.xpath(".//img[@alt='Row locked']"));
            } catch (NoSuchElementException e) {
                alert = row.findElement(By.xpath(".//td[contains(@class,'ALERT_IDENTIFIER')]/a"));
                break;
            }
        }
        String alertId = alert.getText();
        waits.waitForElementToBeClickableAndClick(alert);
        return alertId;
    }

    public String selectAlertFromWorkloadL1(String alertId) throws Exception {
        waits.waitForElementVisibility(workloadL1AlertIdInputSearch);
        workloadL1AlertIdInputSearch.sendKeys(alertId);
        return selectTheFirstAlertOnWorkloadL1Tab();
    }

    public String selectTheAlertOnMyActiveAlertsTab(String alertId) throws Exception {
        waits.waitForElementInvisibility(myAlertsProcessing,120);
        waits.waitForElementVisibility(myActiveAlertsTabBody);
        waits.waitForElementVisibility(By.xpath(".//td[contains(@class,'ALERT_IDENTIFIER')]"));
        List<WebElement> alerts = myActiveAlertsTabBody.findElements(By.xpath(".//a[contains(text(),'"
                + alertId + "')]"));
        if (alerts.isEmpty()) {
            throw new Exception("Exception: "
                    + "My Active Alerts table contains no alerts or the program couldn't find any!");
        }
        alerts.get(0).click();
        return alertId;
    }

    public String selectTheFirstNonLockedAlertOnMyActiveAlertsTab() throws Exception {
        waits.waitForElementInvisibility(myAlertsProcessing);
        waits.waitForElementVisibility(driver.findElement(By.xpath("//tbody/tr[@role='row']")));
        List<WebElement> rows = driver.findElements(By.xpath("//tbody/tr[@role='row']"));
        if (rows.isEmpty()) {
            throw new Exception("Exception: "
                    + "My Active Alerts table contains no alerts or the program couldn't find any!");
        }
        WebElement alert = null;
        for (WebElement row : rows) {
            try {
                alert = row.findElement(By.xpath(".//img[@alt='Row locked']"));
            } catch (NoSuchElementException e) {
                alert = row.findElement(By.xpath(".//td[contains(@class,'ALERT_IDENTIFIER')]/a"));
                break;
            }
        }
        String alertId = alert.getAttribute("textContent");
        int i = 0;
        while (utils.isElementPresent(alert) & i < 5) {
            waits.waitForElementToBeClickableAndClick(alert);
            Thread.sleep(500);
            i ++;
        }
        return alertId;
    }

    public String selectTheFirstAlertOnQaFlaggingTab() throws Exception {
        waits.waitForElementVisibility(qaFlaggingTabBody);
        List<WebElement> alerts = qaFlaggingTabBody.findElements(By.xpath(".//tr/td/a"));
        if (alerts.isEmpty()) {
            throw new Exception("Exception: "
                    + "Qa Flagging table contains no alerts or the program couldn't find any!");
        }
        String alertId = alerts.get(0).getText();
        alerts.get(0).click();
        return alertId;
    }

    public String selectAlertFromMyActiveAlerts(String alertId) throws Exception {
        waits.waitForElementInvisibility(myAlertsProcessing);
        waits.waitForElementVisibility(myActiveAlertsAlertIdInputSearch);
        myActiveAlertsAlertIdInputSearch.clear();
        for (int i = 0; i < alertId.length(); i++) {
            myActiveAlertsAlertIdInputSearch.sendKeys(Character.toString(alertId.toCharArray()[i]));
            waits.waitForElementInvisibility(myAlertsProcessing);
        }
        myActiveAlertsAlertIdInputSearch.sendKeys(Keys.ENTER);
        waits.waitForElementInvisibility(myAlertsProcessing);
        return selectTheAlertOnMyActiveAlertsTab(alertId);
    }

    public String selectTheFirstAlertFromNewEscalatedAlertsL2Tab() throws Exception {
        waits.waitForElementVisibility(newEscalatedAlertsL2TabBody);
        List<WebElement> alerts = newEscalatedAlertsL2TabBody.findElements(By.xpath(".//tr/td/a"));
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
        waits.waitForElementVisibility(myActiveCasesTabBody);
        caseNameMyActiveCasesInputSearch.clear();
        caseNameMyActiveCasesInputSearch.sendKeys(caseName);
        waits.waitForElementInvisibility(myActiveCasesProcessing);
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
        caseNameSarReviewCasesInputSearch.sendKeys(caseName + Keys.ENTER);
        waits.waitForElementInvisibility(sarCasesProcessing);
        waits.waitForElementVisibility(sarReviewCasesTabBody);
        try {
            return sarReviewCasesTabBody.findElement(
                    By.xpath(".//a[contains(text(),'" + caseName + "')]")).isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }

    public boolean isCaseDisplayedOnChallengeCaseTab(String caseName) {
        waits.waitForElementVisibility(caseNameChallengeCasesInputSearch);
        caseNameChallengeCasesInputSearch.clear();
        caseNameChallengeCasesInputSearch.sendKeys(caseName + Keys.ENTER);
        waits.waitForElementInvisibility(challengeProcessing);
        waits.waitForElementVisibility(challengeCasesTabBody);
        try {
            return challengeCasesTabBody.findElement(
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

    public String getIdOfTheFirstAlertFromNewEscalatedAutomatedAlertsL2() throws Exception {
        waits.waitForElementInvisibility(processing);
        waits.waitForElementVisibility(newEscalatedAutomatedAlertsL2TabBody);
        List<WebElement> alerts = newEscalatedAutomatedAlertsL2TabBody.findElements(
                By.xpath("//td[contains(@class,'cell_F_AML_HomePageAlertIdentifier')]/a"));
        if (alerts.isEmpty()) {
            throw new Exception("New Escalated Alerts L2 list is empty!");
        }
        return alerts.get(0).getText();
    }

    public void clickGetNextAlertButton() {
        waits.waitForElementToBeClickableAndClick(newEscalatedAlertsL2GetNextAlertButton);
    }

    public void clickGetNextAlertAutomatedButton() {
        waits.waitForElementToBeClickableAndClick(newEscalatedAutomatedAlertsL2GetNextAlertButton);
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
        waits.waitForElementInvisibility(myActiveCasesProcessing);
        caseNameMyActiveCasesInputSearch.sendKeys(caseName);
        waits.waitForElementInvisibility(myActiveCasesProcessing);
        waits.waitForElementVisibility(myActiveCasesTabBody);
        waits.waitForElementToBeClickableAndClick(myActiveCasesTabBody.findElement(
                By.xpath(".//a[contains(text(),'" + caseName + "')]")));
    }

    public void iSearchForAndSelectTheCaseOnSarReviewCasesTab(String caseName) {
        waits.waitForElementVisibility(caseNameSarReviewCasesInputSearch);
        caseNameSarReviewCasesInputSearch.clear();
        waits.waitForElementInvisibility(sarCasesProcessing);
        caseNameSarReviewCasesInputSearch.sendKeys(caseName);
        waits.waitForElementInvisibility(sarCasesProcessing);
        waits.waitForElementVisibility(sarReviewCasesTabBody);
        waits.waitForElementToBeClickableAndClick(sarReviewCasesTabBody.findElement(
                By.xpath(".//a[contains(text(),'" + caseName + "')]")));
    }

    public void iSearchForAndSelectTheCaseOnChallengeCasesTab(String caseName) {
        waits.waitForElementVisibility(caseNameChallengeCasesInputSearch);
        caseNameChallengeCasesInputSearch.clear();
        waits.waitForElementInvisibility(challengeProcessing);
        caseNameChallengeCasesInputSearch.sendKeys(caseName);
        waits.waitForElementInvisibility(challengeProcessing);
        waits.waitForElementVisibility(challengeCasesTabBody);
        waits.waitForElementToBeClickableAndClick(challengeCasesTabBody.findElement(
                By.xpath(".//a[contains(text(),'" + caseName + "')]")));
    }

    public void iSearchForAndSelectTheCaseOnfourEyeCasesTab(String caseName) {
        waits.waitForElementVisibility(caseNameFourEyesCasesInputSearch);
        caseNameFourEyesCasesInputSearch.clear();
        waits.waitForElementInvisibility(fourEyesCasesProcessing);
        caseNameFourEyesCasesInputSearch.sendKeys(caseName);
        waits.waitForElementInvisibility(fourEyesCasesProcessing);
        waits.waitForElementVisibility(fourEyesCasesTabBody);
        waits.waitForElementToBeClickableAndClick(fourEyesCasesTabBody.findElement(
                By.xpath(".//a[contains(text(),'" + caseName + "')]")));
    }

    public boolean isButtonDisplayed(String button) {
        switch (button.toLowerCase()) {
            case "link to minor group":
                return utils.isElementPresent(linkToMinorGroupButton);
            case "add to minor group":
                return utils.isElementPresent(addToMinorGroupButton);
            case "send email":
                return utils.isElementPresent(sendEmailButton);
            default:
                return false;
        }
    }

    public boolean isButtonDisplayed(String sectionName, String button) {
        waitForTableBodyVisibility(sectionName);
        switch (button.toLowerCase()) {
            case "link to minor group":
                return utils.isElementPresent(linkToMinorGroupButton);
            case "add to minor group":
                return utils.isElementPresent(addToMinorGroupButton);
            case "send email":
                return utils.isElementPresent(sendEmailButton);
            default:
                return false;
        }
    }

    public boolean isFieldDisplayed(String sectionName, String field) {
        waitForTableBodyVisibility(sectionName);
        switch (field.toLowerCase()) {
            case "business line":
                if (!utils.isElementPresent(businessLineTableField)) {
                    return utils.isElementPresent(businessLineTableQueueVersionField);
                } else {
                    return utils.isElementPresent(businessLineTableField);
                }
            case "branch":
                if (!utils.isElementPresent(branchTableField)) {
                    return utils.isElementPresent(branchTableQueueVersionField);
                } else {
                    return utils.isElementPresent(branchTableField);
                }
            case "market":
                if (!utils.isElementPresent(marketTableField)) {
                    return utils.isElementPresent(marketTableQueueVersionField);
                } else {
                    return utils.isElementPresent(marketTableField);
                }
            case "business group":
                if (!utils.isElementPresent(businessGroupTableField)) {
                    return utils.isElementPresent(businessGroupTableQueueVersionField);
                } else {
                    return utils.isElementPresent(businessGroupTableField);
                }
            default:
                return false;
        }
    }

    public boolean isFieldHidden(String sectionName, String field) {
        waitForTableBodyVisibility(sectionName);
        switch (field.toLowerCase()) {
            case "business line":
                if (!utils.isElementPresent(businessLineShowOrHideColumnsField)) {
                    waits.waitForElementToBeClickableAndClick(showOrHideColumnsButton);
                }
                return utils.isElementPresent(businessLineShowOrHideColumnsField);
            case "branch":
                if (!utils.isElementPresent(branchShowOrHideColumnsField)) {
                    waits.waitForElementToBeClickableAndClick(showOrHideColumnsButton);
                }
                return utils.isElementPresent(branchShowOrHideColumnsField);
            case "market":
                if (!utils.isElementPresent(marketShowOrHideColumnsField)) {
                    waits.waitForElementToBeClickableAndClick(showOrHideColumnsButton);
                }
                return utils.isElementPresent(marketShowOrHideColumnsField);
            default:
                return false;
        }
    }

    /**
     * method that wait util table body is visible
     *
     * @param sectionName Description Webelement on homepage
     */
    public void waitForTableBodyVisibility(String sectionName) {
        switch (sectionName.toLowerCase()) {
            case "my active alerts":
                waits.waitForElementVisibility(myActiveAlertsTabBody);
                break;
            case "new escalated alerts l2":
                waits.waitForElementVisibility(newEscalatedAlertsL2TabBody);
                break;
            case "new alerts l1":
                waits.waitForElementVisibility(newAlertsL1TabBody);
                break;
            case "qa flagging":
                waits.waitForElementVisibility(qaFlaggingTabBody);
                break;
            case "qa alerts":
                waits.waitForElementVisibility(qaAlertsTabBody);
                break;
            case "workload l1":
                waits.waitForElementVisibility(workloadL1TabBody);
                break;
            case "workload l2/l3":
                waits.waitForElementVisibility(workloadL2L3TabBody);
                break;
            case "my active cases":
                waits.waitForElementVisibility(myActiveCasesTabBody);
                break;
            case "4 eye cases":
                waits.waitForElementVisibility(fourEyesCasesTabBody);
                break;
            case "sar review cases":
                waits.waitForElementVisibility(sarReviewCasesTabBody);
                break;
            case "challenge cases":
                waits.waitForElementVisibility(challengeCasesTabBody);
                break;
            default:
                break;
        }
    }

    public void searchCasesOnStatus(String caseStatus) {
        waits.waitForElementVisibility(workloadL2L3TabBody);
        waits.waitForElementToBeClickableAndClick(workloadL2L3StatusDropdownButton);
        waits.waitForElementToBeClickableAndClick(By.xpath("//span/ul/li/a[contains(text(),'" + caseStatus + "')]"));
        waits.waitForElementInvisibility(workloadCasesProcessing);
    }

    public void markFirstFiveCasesOnWorkloadLLSection() {
        waits.waitForElementVisibility(workloadL2L3TabBody);
        int numberOfCases = 5;
        int order = 1;
        for (int i = 0; i < numberOfCases; i++) {
            waits.waitForElementToBeClickableAndClick(workloadL2L3TabBody.findElement(
                    By.xpath("(//td/input[@type='checkbox'])[" + order + "]")));
            order++;
        }
        saveFirstFiveCaseNamesFromWorkloadLLSectionToListOnScenarioDataContainer();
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

    public void saveFirstFiveCaseNamesFromWorkloadLLSectionToListOnScenarioDataContainer() {
        waits.waitForElementVisibility(workloadL2L3TabBody);
        List<WebElement> caseNameWebElementsList = workloadL2L3TabBody.findElements(By.xpath("//td/a"));
        ArrayList<String> caseNameList = new ArrayList<>();
        for (int i = 0; i < 5; i++) {
            caseNameList.add(caseNameWebElementsList.get(i).getText());
        }
        ScenarioDataContainer scenarioDataContainer = new ScenarioDataContainer();
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.alertIdList, caseNameList);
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
