package com.netreveal.glue.projectSpecific.lbgProject;

//import com.netreveal.pageobjects.*;

import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
//import com.netreveal.resuable.Constants;
//import com.netreveal.resuable.Element;

//import SeleniumHelper.SeleniumHelper;
//import commonFunctions.Common;
//import cucumber.api.java.en.Then;
//import cucumber.api.java.en.When;

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;

import java.text.ParseException;
import java.util.List;

public class HomePageComponents extends Common {

    public static String MethodName = "";

    @When("^NavigateToGroupWorkAndAllCases$")
    public void navigateToGroupWorkAndAllCases() {
        Element.javaScriptClick(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        // Element.click(HomePage.main_menu_Group_Work, "Group Work");
        Element.javaScriptClick(HomePage.mainMenuGroupWork, "Group Work");
        Element.javaScriptClick(HomePage.mainMenuAllCases, "All Cases");

    }

    @When("^NavigateToGroupWorkAndHRCMcases$")
    public void navigateToGroupWorkAndHRCMcases() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        // Element.click(HomePage.main_menu_Group_Work, "Group Work");
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.main_menu_HRCMcases, "HRCM Cases");

    }

    @When("^NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts$")
    public void navigateToGroupWorkAndAllAlertsAndSearchAllAlerts() {

        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.main_menu_All_Alerts, "All Alerts");
        Element.click(HomePage.main_menu_Search_All_Alerts, "Search All Alerts");
    }

    @When("^deleteAlert$")
    public void deleteAlert() throws InterruptedException, ParseException {
        for (int i = 0; i < 500; i++) {

            navigateToGroupWorkAndAllAlertsAndSearchAllAlerts();
            new AllAlertsPageComponents().OpenAlert();
            new CreateAlertPageComponents().closeAlertAsNoNSuspicious2();
        }
    }

    @When("^NavigateToGroupWorkAndAllDisclosures$")
    public void navigateToGroupWorkAndAllDisclosures() {

        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.main_menu_All_Disclosures, "All Disclosures");
    }

    @When("^NavigateToGroupWorkAndAllMinorGroups$")
    public static void navigateToGroupWorkAndAllMinorGroups() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        // Element.click(HomePage.main_menu_Group_Work, "Group Work");
        Element.mouseOverForMenu(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.main_menu_All_MinorGroups, "All Minor Groups");
    }

    @When("^NavigateToGroupWorkAndDisclosurePendingForApproval$")
    public void navigateToGroupWorkAndDisclosurePendingForApproval() {

        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        // Element.click(HomePage.main_menu_Group_Work, "Group Work");
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.main_menu_disclosure_Pending_For_Approval, "Disclosures: Pending Approval");
    }

    @When("^NavigateToMyWorkAndMyAlertsAndCreateAlert$")
    public void navigateToMyWorkAndMyAlertsAndCreateAlert() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.click(HomePage.main_menu_My_Work, "My Work");
        Element.click(HomePage.mainMenuMyAlerts, "My Alerts");
        Element.click(HomePage.main_menu_Create_Alerts, "Create Alerts");
    }

    @When("^NavigateToMyWorkAndMyDelegatedTaskAndDailyView$")
    public void navigateToMyWorkAndMyDelegatedTaskAndDailyView() {
        Element.javaScriptClick(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.javaScriptClick(HomePage.main_menu_My_Work, "My Work");
        Element.javaScriptClick(HomePage.main_menu_My_Delegated_Task, "My Delegated Tasks");
        Element.javaScriptClick(HomePage.main_menu_My_Delegated_Task_Daily_view, "Daily View");
    }

    @When("^NavigateToMyWorkAndMyAlertsAndMyActiveAlert$")
    public void navigateToMyWorkAndMyAlertsAndMyActiveAlert() {
        Element.javaScriptClick(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.javaScriptClick(HomePage.main_menu_My_Work, "My Work");
        Element.javaScriptClick(HomePage.mainMenuMyAlerts, "My Alerts");
        Element.javaScriptClick(HomePage.main_menu_My_Active_Alerts, "My Active Alerts");
    }

    @When("^NavigateToMyWorkAndMyCasesAndMyActiveCases$")
    public void navigateToMyWorkAndMyCasesAndMyActiveCases() {
        Element.javaScriptClick(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.javaScriptClick(HomePage.main_menu_My_Work, "My Work");
        Element.javaScriptClick(HomePage.main_menu_My_Cases, "My Alerts");
        Element.javaScriptClick(HomePage.main_menu_My_Active_Cases, "My Active ");
    }

    @When("^NavigateToMyWorkAndMyCasesAndCreateCase$")
    public void navigateToMyWorkAndMyCasesAndCreateCase() {
        try {
            Element.click(HomePage.mainMenuIcon, "Menu");
            Element.waitFor(1000);
            Element.click(HomePage.main_menu_My_Work, "My Work");
            Element.click(HomePage.main_menu_My_Cases, "My Cases");
            Element.click(HomePage.main_menu_Create_Case, "Create Case");
        } catch (Exception e) {
            // TODO: handle exception
        }

    }

    @When("^NavigateToMyWorkAndMyMinorGroupsAndCreateMinorGroup$")
    public static void navigateToMyWorkAndMyMinorGroupsAndCreateMinorGroup() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.mouseOverForMenu(HomePage.main_menu_My_Work, "My Work");
        Element.mouseOverForMenu(HomePage.main_menu_My_Minor_Groups, "My Minor Groups");
        Element.waitFor(1000);
        Element.click(HomePage.main_menu_Create_Minor_Group, "Create Minor Group");

    }

    @When("^NavigateToBackOfficeAndSubjectsAndAssociatedParties$")
    public void navigateToBackOfficeAndSubjectsAndAssociatedParties() throws InterruptedException {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(2000);
        Element.click(HomePage.main_menu_Back_Office, "Back_Office");

        Element.click(HomePage.main_menu_Subjects, "Subjects");
        Element.click(HomePage.main_menu_associated_parties, "Associated Parties");
        // Element.IsDisplayed(AssociatedPartiesPage.tabs_AssociatedParty);
    }

    @When("^NavigateToBackOfficeAndSubjectsAndCustomers$")
    public void navigateToBackOfficeAndSubjectsAndCustomers() throws InterruptedException {
        Element.click(HomePage.mainMenuIcon, "Main Menu");
        Element.waitFor(1000);
        Element.click(HomePage.main_menu_Back_Office, "Back_Office");
        Element.click(HomePage.main_menu_Subjects, "My Subjects");
        /**/
        Element.click(HomePage.main_menu_Customer, "Customer");
        // Element.IsDisplayed(CustomersPage.tab_Search_Cutomer);
    }

    @When("^NavigateToBackOfficeAndAccounts$")
    public void navigateToBackOfficeAndAccounts() {

        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.click(HomePage.main_menu_Back_Office, "Back_Office");
        Element.click(HomePage.main_menu_Accounts, "Accounts");
        /*
         * Thread.sleep(2000); Actions actions = new Actions(driver);
         * actions.moveToElement(driver.findElement(HomePage.main_menu_Back_Office)).
         * moveToElement(driver.findElement(HomePage.main_menu_Accounts)).click().build(
         * ).perform();
         */
    }

    @When("^NavigateToBackOfficeAndTransactions$")
    public void navigateToBackOfficeAndTransactions() throws InterruptedException {
        Element.click(HomePage.mainMenuIcon, " Menu");
        Thread.sleep(1000);
        Element.click(HomePage.main_menu_Back_Office, " Back_Office");
        Element.click(HomePage.main_menu_Transactions, "Transactions");
        /*
         * Thread.sleep(2000); Actions actions = new Actions(driver);
         * actions.moveToElement(driver.findElement(HomePage.main_menu_Back_Office)).
         * moveToElement(driver.findElement(HomePage.main_menu_Accounts)).click().build(
         * ).perform();
         */
    }

    @When("^NavigateToAdministrationkAndAuthendicationAndCreateUser$")
    public void navigateToAdministrationkAndAuthendicationAndCreateUser() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.click(HomePage.main_menu_Administration, "Menu");
        Element.click(HomePage.main_Menu_Authentication, "Authentication");
        Element.click(HomePage.main_menu_CreateUser, "CreateUser");
    }

    @When("^NavigateToCommandAndControlAndReportBuilder$")
    public void navigateToCommandAndControlAndReportBuilder() {
        Element.javaScriptClick(HomePage.mainMenuIcon, "Menu");
        visibilityOfElement(HomePage.main_menu_CommandAndControl);

        Element.javaScriptClick(HomePage.main_menu_CommandAndControl, "Command And Control");
        Element.javaScriptClick(HomePage.main_menu_Report_Builder, "Report Builder");

    }

    @When("^NavigateToGroupWorkAndDisclosures_Resend_NCA_File$")
    public static void navigateToGroupWorkAndDisclosuresResendNCAFile() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        // Element.MouseOverForMenu(HomePage.main_menu_Group_Work, "Group Work");
        // Element.waitFor(1000);
        // Element.click(HomePage.main_menu_resend_failed_disclosures, "Resend Failed
        // Disclosure");
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.main_menu_resend_failed_disclosures, "Resend Failed Disclosure");
    }

    @Then("^Logout$")
    public static void logout() throws InterruptedException {
        if (Element.isDisplayed(HomePage.Home_Button)) {
            Element.click(HomePage.Home_Button, "Home Button");
        }

        WebElement we = HomePage.User_Icon;
        WebElement we1 = HomePage.main_menu_logout;

        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        Thread.sleep(5000);
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
        Thread.sleep(5000);
        ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
        Thread.sleep(5000);
        //driver.close();
        //driver.quit();
        //driver = null;
    }

    @When("^ClickMyTask$")
    public void clickMyTask() {
        Element.click(TaskPage.imgbutton_My_Task, "My Task");
        MethodName = "MyTask";
    }

    @When("^NavigateToGroupWorkAndAllAlertsAndConsentAlertsDashboard$")
    public void navigateToGroupWorkAndAllAlertsAndConsentAlertsDashboard() {

        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        // Element.click(HomePage.main_menu_Group_Work, "Group Work");
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.main_menu_All_Alerts, "All Alerts");
        Element.click(HomePage.main_menu_GroupWork_AllAlerts_ConsentAlertDash, "Consent Alert Dashboard");

    }

    @When("^NavigateToGroupWorkAndAllAlertsAndFMAlert$")
    public void navigatetogroupworkandallalertsandfmalert() throws Throwable {

        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        // Element.click(HomePage.main_menu_Group_Work, "Group Work");
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.main_menu_All_Alerts, "All Alerts");
        Element.click(HomePage.main_menu_GroupWork_AllAlerts_FMAlertDashboard, "FM Alert Dashboard");

    }

    @When("^NavigateToGroupWorkAndAllAlertsAndCBAlert$")
    public void navigatetogroupworkandallalertsandcbalert() throws Throwable {

        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        // Element.click(HomePage.main_menu_Group_Work, "Group Work");
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.main_menu_All_Alerts, "All Alerts");
        Element.click(HomePage.main_menu_GroupWork_AllAlerts_CBAlertDashboard, "CB Alert Dashboard");

    }

    @When("^NavigateToGroupWorkAndHistoricAlertsAndSearchHistoricAlertByCustomer$")
    public void navigateToGroupWorkAndHistoricAlertsAndSearchHistoricAlertByCustomer() {

        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        // Element.click(HomePage.main_menu_Group_Work, "Group Work");
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.main_menu_Historic_Alerts, "Historic Alerts");
        Element.click(HomePage.main_menu_Historic_Alerts_Search_Historic_Alert_ByCustomer,
                "Search Historic Alerts by Customer");

    }

    @When("^Navigate To GroupWork HistoricAlerts SearchHistoricDisclosures$")
    public void navigateToGroupWorkHistoricAlertsSearchHistoricDisclosures() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        // Element.click(HomePage.main_menu_Group_Work, "Group Work");
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.main_menu_Historic_Alerts, "Historic Alerts");
        Element.click(HomePage.main_menu_HistoricAlerts_SearchHistoricDisclosures, "Search Historic Disclosures");

    }

    @When("^NavigateToBackOfficeAndSubjectsAndCounterParties$")
    public void navigateToBackOfficeAndSubjectsAndCounterParties() throws InterruptedException {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(2000);
        Element.click(HomePage.main_menu_Back_Office, "Back_Office");

        Element.click(HomePage.main_menu_Subjects, "Subjects");
        Element.click(HomePage.main_menu_Counterparties, "Counter Parties");
        // Element.IsDisplayed(AssociatedPartiesPage.tabs_AssociatedParty);
    }

    @When("^NavigateToGroupWorkAndHistoricAlertsAndSearchHistoricAlertsbyAccount$")
    public void navigateToGroupWorkAndHistoricAlertsAndSearchHistoricAlertsbyAccount() {

        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        // Element.click(HomePage.main_menu_Group_Work, "Group Work");
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.main_menu_Historic_Alerts, "Historic Alerts");
        Element.click(HomePage.main_menu_Historic_Alerts_Search_Historic_Alert_ByAccount,
                "Search Historic Alerts by Account");

    }

    @When("^NavigateToGroupWorkAndHistoricAlertsAndSearchHistoricAlerts$")
    public void navigateToGroupWorkAndHistoricAlertsAndSearchHistoricAlerts() {

        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        // Element.click(HomePage.main_menu_Group_Work, "Group Work");
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.main_menu_Historic_Alerts, "Historic Alerts");
        Element.click(HomePage.main_menu_Historic_Alerts_Search_Historic_Alerts, "Search Historic Alerts");

    }

    @When("^Navigate To GroupWork and NCADisclosureManagement$")
    public void navigateToGroupWorkAndNCADisclosureManagement() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.javaScriptClick(HomePage.NCADisclosureManagement, "NCADisclosureMAnagement");

    }

    @Then("^Verify DisclosuresResendNCAFile is not present in GroupWork->Disclosures$")
    public void verifyDisclosuresresendncafileIsNotPresentInGroupworkDisclosures() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.javaScriptClick(HomePage.mainMenuGroupWork, "Group Work");
        List<WebElement> list = driver.findElements(By.xpath("//a[text()='Disclosures: Resend NCA File']"));
        if (list.size() != 0) {
            assertTrue(false);
        }

    }

    @When("^Navigate To Administration DisclosureFilingAutoorManual$")
    public void navigateToAdministrationDisclosureFilingAutoorManual() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.javaScriptClick(HomePage.main_menu_Administration, "Administration");
        Element.javaScriptClick(HomePage.main_menu_DisclosureFilingAutoOrManual, "DisclosureFilingAutoOrManual");

    }

    @When("^Navigate to Administration Syatem SystemParameters$")
    public void navigateToAdministrationSyatemSystemParameters() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.javaScriptClick(HomePage.main_menu_Administration, "Administration");
        Element.javaScriptClick(HomePage.main_menu_System, "System");
        Element.javaScriptClick(HomePage.main_menu_SystemParameter, "System Parameter");

    }

    @When("^Navigate to Optimization AmlCbOptimization CbSimulation$")
    public void navigateToOptimizationAmlCbOptimizationCbSimulation() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.javaScriptClick(HomePage.main_menu_optimization, "optimization");
        Element.javaScriptClick(HomePage.main_menu_AmlCbOptimization, "AML CB Optimization");
        Element.javaScriptClick(HomePage.main_menu_cbSimulation, "CB Simulation");

    }

    @When("^NavigateToGroupWorkToTransactionVolumeandValues$")
    public void navigatetogroupworktotransactionvolumeandvalues() throws Throwable {

        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        if (Constants.currentUserRole.equalsIgnoreCase("Admin")) {
            assertTrue(Element.isDisplayed((HomePage.main_menu_Transaction_Volume_And_Values)));
            Element.click(HomePage.main_menu_Transaction_Volume_And_Values, "TransactionVolumeAndValues");
        } else {
            assertFalse(Element.isDisplayed(HomePage.main_menu_Transaction_Volume_And_Values));
        }
    }

    @When("^Navigate To WorkflowConfigurator Workflows$")
    public void navigatetoworkflowconfiguratorworkflows() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.click(HomePage.main_menu_WorkFlowConfigurator, "WorkflowCongfigurator");
        Element.click(HomePage.main_menu_WorkFlows, "WorkFlows");
        Element.isDisplayed(WorkFlowConfigurator.label_Filter);

    }

    @When("^NavigateToAdministationAndQueuingandRoutingAndManageSubscribers$")
    public void navigatetoadministationandqueingandroutingandmanagesubscribers() throws Throwable {

        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.click(HomePage.main_menu_Administration, "Admin");
        Element.click(HomePage.main_menu_Queuing_And_Routing, "Queuing_And_Routing");
        Element.click(HomePage.main_menu_Manage_Subscribers, "Manage_Subscribers");

    }

    @When("^NavigateToAdministationAndQueingAndManageQueues$")
    public void navigatetoadministationandqueingandmanagequeues() throws Throwable {

        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.javaScriptClick(HomePage.main_menu_Administration, "Administration");
        Element.javaScriptClick(HomePage.main_menu_Queuing_And_Routing, "Queuing and Routing");
        Element.javaScriptClick(HomePage.main_menu_Manage_Queues, "Manage Queues");

    }

    @When("^GetNextAlert$")
    public void getnextalert() throws Throwable {
        Element.click(HomePage.button_Get_Next_Alert, "Get_Next_Alert");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Sucess Message", "CFG-20009 - Workflow action completed.");

    }

    @When("^NavigateToGroupWorkAndAllAlertsAndConsentCasesDashboard$")
    public void navigateToGroupWorkAndAllAlertsAndConsentCasesDashboard() {

        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        // Element.click(HomePage.main_menu_Group_Work, "Group Work");
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.main_menu_All_Alerts, "All Alerts");
        Element.click(HomePage.main_menu_GroupWork_AllAlerts_ConsentCaseDash, "Consent Cases Dashboard");

    }

    @When("^NavigateToGroupWorkAndAllAlertsAndAutoTMAllAlertsDashboard$")
    public void navigateToGroupWorkAndAllAlertsAndAutoTMAllAlertsDashboard() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.main_menu_All_Alerts, "All Alerts");
        Element.click(HomePage.main_menu_GroupWork_AutoTMAllAlerts_ConsentCaseDash, "Auto TM alerts Dashboard");
    }

    @When("^NavigateToGroupWorkAndAllAlertsAndManualSARAlertsDashboard$")
    public void navigateToGroupWorkAndAllAlertsAndManualSARAlertsDashboard() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.main_menu_All_Alerts, "All Alerts");
        Element.click(HomePage.main_menu_GroupWork_ManulaSARAlerts_Dashboard, "Manual SAR Dashboard");
    }

    @When("^NavigateToDetectionDashboard$")
    public void navigateToDetectionDashboard() {
        Element.click(HomePage.Home_Button, "Home");
        Element.waitFor(1000);
        Element.click(HomePage.detectionDashboard, "Detection Dashboard");
    }

    @When("^NavigateToAlertDetailsFromCaseDetails$")
    public void navigateToAlertDetailsFromCaseDetails() {
        Element.click(HomePage.alertDetails_From_CaseDetails, "Detection Dashboard");
        Element.waitFor(1000);
    }

    @When("^NavigateToAdministationAndReloadConfiguration$")
    public void navigatetoadministationandReloadConfiguration() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.javaScriptClick(HomePage.main_menu_Administration, "Administration");
        Element.javaScriptClick(HomePage.main_menu_Queuing_And_Routing, "Queuing and Routing");
        Element.javaScriptClick(HomePage.main_menu_Queuing_And_Routing_ReloadConfig, "ReloadConfiguration");
        Element.waitFor(2000);
    }
}
