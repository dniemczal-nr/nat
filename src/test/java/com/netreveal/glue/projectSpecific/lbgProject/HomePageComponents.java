package com.netreveal.glue.projectSpecific.lbgProject;

import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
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

    @When("^Navigate to group work -> all cases$")
    public void navigateToGroupWorkAllCases() {
        Element.javaScriptClick(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.javaScriptClick(HomePage.mainMenuGroupWork, "Group Work");
        Element.javaScriptClick(HomePage.mainMenuAllCases, "All Cases");
    }

    @When("^Navigate to group work -> HRCM cases$")
    public void navigateToGroupWorkHrcmCases() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.mainMenuHrcmCases, "HRCM Cases");
    }

    @When("^Navigate to group work -> all Alerts -> search all Alerts$")
    public void navigateToGroupWorkAllAlertsSearchAllAlerts() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.mainMenuAllAlerts, "All Alerts");
        Element.click(HomePage.mainMenuSearchAllAlerts, "Search All Alerts");
    }

    @When("^Delete Alert$")
    public void deleteAlert() throws InterruptedException, ParseException {
        for (int i = 0; i < 500; i++) {
            navigateToGroupWorkAllAlertsSearchAllAlerts();
            new AllAlertsPageComponents().openAlert();
            new CreateAlertPageComponents().closeAlertAsNonSuspicious2();
        }
    }

    @When("^Navigate to group work -> all disclosures$")
    public void navigateToGroupWorkAllDisclosures() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.mainMenuAllDisclosures, "All Disclosures");
    }

    @When("^Navigate to group work -> all minor groups$")
    public static void navigateToGroupWorkAllMinorGroups() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.mouseOverForMenu(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.mainMenuAllMinorGroups, "All Minor Groups");
    }

    @When("^Navigate to group work -> disclosures: pending approval$")
    public void navigateToGroupWorkDisclosuresPendingApproval() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.mainMenuDisclosuresPendingApproval, "Disclosures: Pending Approval");
    }

    @When("^Navigate to my work -> my Alerts -> create Alert$")
    public void navigateToMyWorkMyAlertsCreateAlert() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.click(HomePage.mainMenuMyWork, "My Work");
        Element.click(HomePage.mainMenuMyAlerts, "My Alerts");
        Element.click(HomePage.mainMenuCreateAlerts, "Create Alerts");
    }

    @When("^Navigate to my work -> my delegated tasks -> daily view$")
    public void navigateToMyWorkMyDelegatedTasksDailyView() {
        Element.javaScriptClick(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.javaScriptClick(HomePage.mainMenuMyWork, "My Work");
        Element.javaScriptClick(HomePage.mainMenuMyDelegatedTasks, "My Delegated Tasks");
        Element.javaScriptClick(HomePage.mainMenuMyDelegatedTasksDailyView, "Daily View");
    }

    @When("^Navigate to my work -> my Alerts -> my active Alerts$")
    public void navigateToMyWorkMyAlertsMyActiveAlerts() {
        Element.javaScriptClick(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.javaScriptClick(HomePage.mainMenuMyWork, "My Work");
        Element.javaScriptClick(HomePage.mainMenuMyAlerts, "My Alerts");
        Element.javaScriptClick(HomePage.mainMenuMyActiveAlerts, "My Active Alerts");
    }

    @When("^Navigate to my work -> my cases -> my active cases$")
    public void navigateToMyWorkMyCasesMyActiveCases() {
        Element.javaScriptClick(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.javaScriptClick(HomePage.mainMenuMyWork, "My Work");
        Element.javaScriptClick(HomePage.mainMenuMyCases, "My Alerts");
        Element.javaScriptClick(HomePage.mainMenuMyActiveCases, "My Active ");
    }

    @When("^Navigate to my work -> my cases -> create case$")
    public void navigateToMyWorkMyCasesCreateCase() {
        try {
            Element.click(HomePage.mainMenuIcon, "Menu");
            Element.waitFor(1000);
            Element.click(HomePage.mainMenuMyWork, "My Work");
            Element.click(HomePage.mainMenuMyCases, "My Cases");
            Element.click(HomePage.mainMenuCreateCase, "Create Case");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @When("^Navigate to my work -> my minor groups -> create minor group$")
    public static void navigateToMyWorkMyMinorGroupsCreateMinorGroup() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.mouseOverForMenu(HomePage.mainMenuMyWork, "My Work");
        Element.mouseOverForMenu(HomePage.mainMenuMyMinorGroups, "My Minor Groups");
        Element.waitFor(1000);
        Element.click(HomePage.mainMenuCreateMinorGroup, "Create Minor Group");
    }

    @When("^Navigate to back office -> subjects -> associated parties$")
    public void navigateToBackOfficeSubjectsAssociatedParties() throws InterruptedException {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(2000);
        Element.click(HomePage.mainMenuBackOffice, "Back_Office");
        Element.click(HomePage.mainMenuSubjects, "Subjects");
        Element.click(HomePage.mainMenuAssociatedParties, "Associated Parties");
    }

    @When("^Navigate to back office -> subjects -> customers$")
    public void navigateToBackOfficeSubjectsCustomers() throws InterruptedException {
        Element.click(HomePage.mainMenuIcon, "Main Menu");
        Element.waitFor(1000);
        Element.click(HomePage.mainMenuBackOffice, "Back_Office");
        Element.click(HomePage.mainMenuSubjects, "Subjects");
        Element.click(HomePage.mainMenuCustomers, "Customers");
    }

    @When("^Navigate to back office -> accounts$")
    public void navigateToBackOfficeAccounts() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.click(HomePage.mainMenuBackOffice, "Back_Office");
        Element.click(HomePage.mainMenuAccounts, "Accounts");
    }

    @When("^Navigate to back office -> transactions$")
    public void navigateToBackOfficeTransactions() throws InterruptedException {
        Element.click(HomePage.mainMenuIcon, " Menu");
        Thread.sleep(1000);
        Element.click(HomePage.mainMenuBackOffice, " Back_Office");
        Element.click(HomePage.mainMenuTransactions, "Transactions");
    }

    @When("^Navigate to administration -> authentication -> create user$")
    public void navigateToAdministrationAuthenticationCreateUser() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.click(HomePage.mainMenuAdministration, "Menu");
        Element.click(HomePage.mainMenuAuthentication, "Authentication");
        Element.click(HomePage.mainMenuCreateUser, "CreateUser");
    }

    @When("^Navigate to command and control -> report builder$")
    public void navigateToCommandAndControlReportBuilder() {
        Element.javaScriptClick(HomePage.mainMenuIcon, "Menu");
        visibilityOfElement(HomePage.mainMenuCommandAndControl);
        Element.javaScriptClick(HomePage.mainMenuCommandAndControl, "Command And Control");
        Element.javaScriptClick(HomePage.mainMenuReportBuilder, "Report Builder");
    }

    @When("^Navigate to group work -> disclosures: resend NCA file$")
    public static void navigateToGroupWorkDisclosuresResendNcaFile() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.mainMenuResendFailedDisclosures, "Resend Failed Disclosure");
    }

    @Then("^Logout$")
    public static void logout() throws InterruptedException {
        if (Element.isDisplayed(HomePage.homeButton)) {
            Element.click(HomePage.homeButton, "Home Button");
        }
        WebElement we = HomePage.userIcon;
        WebElement we1 = HomePage.mainMenuLogout;
        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        Thread.sleep(5000);
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
        Thread.sleep(5000);
        ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
        Thread.sleep(5000);
    }

    @When("^Click my task$")
    public void clickMyTask() {
        Element.click(TaskPage.imgButtonMyTask, "My Task");
        MethodName = "MyTask";
    }

    @When("^Navigate to group work -> all Alerts -> consent Alerts dashboard$")
    public void navigateToGroupWorkAllAlertsConsentAlertsDashboard() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.mainMenuAllAlerts, "All Alerts");
        Element.click(HomePage.mainMenuGroupWorkAllAlertsConsentAlertsDashboard, "Consent Alert Dashboard");
    }

    @When("^Navigate to group work -> all Alerts -> FM Alerts dashboard$")
    public void navigateToGroupWorkAllAlertsFmAlertsDashboard() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.mainMenuAllAlerts, "All Alerts");
        Element.click(HomePage.mainMenuGroupWorkAllAlertsFmAlertsDashboard, "FM Alert Dashboard");
    }

    @When("^Navigate to group work -> all Alerts -> CB Alerts dashboard$")
    public void navigateToGroupWorkAllAlertsCbAlertsDashboard() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.mainMenuAllAlerts, "All Alerts");
        Element.click(HomePage.mainMenuGroupWorkAllAlertsCbAlertsDashboard, "CB Alert Dashboard");
    }

    @When("^Navigate to group work -> historic Alerts -> search historic Alert by customer$")
    public void navigateToGroupWorkHistoricAlertsSearchHistoricAlertByCustomer() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.mainMenuHistoricAlerts, "Historic Alerts");
        Element.click(HomePage.mainMenuHistoricAlertsSearchHistoricAlertByCustomer,
                "Search Historic Alerts by Customer");
    }

    @When("^Navigate to group work -> historic Alerts -> search historic disclosures$")
    public void navigateToGroupWorkHistoricAlertsSearchHistoricDisclosures() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.mainMenuHistoricAlerts, "Historic Alerts");
        Element.click(HomePage.mainMenuHistoricAlertsSearchHistoricDisclosures, "Search Historic Disclosures");
    }

    @When("^Navigate to back office -> subjects -> counterparties$")
    public void navigateToBackOfficeSubjectsCounterparties() throws InterruptedException {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(2000);
        Element.click(HomePage.mainMenuBackOffice, "Back_Office");
        Element.click(HomePage.mainMenuSubjects, "Subjects");
        Element.click(HomePage.mainMenuCounterparties, "Counterparties");
    }

    @When("^Navigate to group work -> historic Alerts -> search historic Alert by account$")
    public void navigateToGroupWorkHistoricAlertsSearchHistoricAlertByAccount() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.mainMenuHistoricAlerts, "Historic Alerts");
        Element.click(HomePage.mainMenuHistoricAlertsSearchHistoricAlertByAccount,
                "Search Historic Alerts by Account");
    }

    @When("^Navigate to group work -> historic Alerts -> search historic Alerts$")
    public void navigateToGroupWorkHistoricAlertsSearchHistoricAlerts() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.mainMenuHistoricAlerts, "Historic Alerts");
        Element.click(HomePage.mainMenuHistoricAlertsSearchHistoricAlerts, "Search Historic Alerts");
    }

    @When("^Navigate to group work -> NCA disclosure management$")
    public void navigateToGroupWorkNCADisclosureManagement() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.javaScriptClick(HomePage.ncaDisclosureManagement, "NCADisclosureManagement");
    }

    @Then("^Verify disclosures: resend NCA file is not present in group work menu$")
    public void verifyDisclosuresResendNCAFileIsNotPresentInGroupWorkDisclosures() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.javaScriptClick(HomePage.mainMenuGroupWork, "Group Work");
        List<WebElement> list = driver.findElements(By.xpath("//a[text()='Disclosures: Resend NCA File']"));
        if (list.size() != 0) {
            assertTrue(false);
        }
    }

    @When("^Navigate to administration -> disclosure filing auto or manual$")
    public void navigateToAdministrationDisclosureFilingAutoOrManual() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.javaScriptClick(HomePage.mainMenuAdministration, "Administration");
        Element.javaScriptClick(HomePage.mainMenuDisclosureFilingAutoOrManual, "DisclosureFilingAutoOrManual");
    }

    @When("^Navigate to administration -> system -> system parameters$")
    public void navigateToAdministrationSystemSystemParameters() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.javaScriptClick(HomePage.mainMenuAdministration, "Administration");
        Element.javaScriptClick(HomePage.mainMenuSystem, "System");
        Element.javaScriptClick(HomePage.mainMenuSystemParameters, "System Parameter");
    }

    @When("^Navigate to optimization -> AML CB optimization -> CB simulation$")
    public void navigateToOptimizationAmlCbOptimizationCbSimulation() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.javaScriptClick(HomePage.mainMenuOptimization, "optimization");
        Element.javaScriptClick(HomePage.mainMenuAmlCbOptimization, "AML CB Optimization");
        Element.javaScriptClick(HomePage.mainMenuCbSimulation, "CB Simulation");
    }

    @When("^Navigate to group work -> transaction volume and values$")
    public void navigateToGroupWorkTransactionVolumeAndValues() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        if (Constants.currentUserRole.equalsIgnoreCase("Admin")) {
            assertTrue(Element.isDisplayed((HomePage.mainMenuTransactionVolumeAndValues)));
            Element.click(HomePage.mainMenuTransactionVolumeAndValues, "TransactionVolumeAndValues");
        } else {
            assertFalse(Element.isDisplayed(HomePage.mainMenuTransactionVolumeAndValues));
        }
    }

    @When("^Navigate to workflow configurator -> workflows$")
    public void navigateToWorkflowConfiguratorWorkflows() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.click(HomePage.mainMenuWorkflowConfigurator, "WorkflowConfigurator");
        Element.click(HomePage.mainMenuWorkflows, "WorkFlows");
        Element.isDisplayed(WorkflowConfigurator.labelFilter);
    }

    @When("^Navigate to administration -> queuing and routing -> manage subscribers$")
    public void navigateToAdministrationQueuingAndRoutingManageSubscribers() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.click(HomePage.mainMenuAdministration, "Admin");
        Element.click(HomePage.mainMenuQueuingAndRouting, "Queuing_And_Routing");
        Element.click(HomePage.mainMenuManageSubscribers, "Manage_Subscribers");
    }

    @When("^Navigate to administration -> queuing and routing -> manage queues$")
    public void navigateToAdministrationQueuingAndRoutingManageQueues() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.javaScriptClick(HomePage.mainMenuAdministration, "Administration");
        Element.javaScriptClick(HomePage.mainMenuQueuingAndRouting, "Queuing and Routing");
        Element.javaScriptClick(HomePage.mainMenuManageQueues, "Manage Queues");
    }

    @When("^Get next Alert$")
    public void getNextAlert() throws Throwable {
        Element.click(HomePage.buttonGetNextAlert, "Get_Next_Alert");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Sucess Message", "CFG-20009 - Workflow action completed.");
    }

    @When("^Navigate to group work -> all Alerts -> consent cases dashboard$")
    public void navigateToGroupWorkAllAlertsConsentCasesDashboard() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.mainMenuAllAlerts, "All Alerts");
        Element.click(HomePage.mainMenuGroupWorkAllAlertsConsentCasesDashboard, "Consent Cases Dashboard");
    }

    @When("^Navigate to group work -> all Alerts -> auto TM Alerts dashboard$")
    public void navigateToGroupWorkAllAlertsAutoTmAlertsDashboard() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.mainMenuAllAlerts, "All Alerts");
        Element.click(HomePage.mainMenuGroupWorkAutoTmAlertsDashboard, "Auto TM alerts Dashboard");
    }

    @When("^Navigate to group work -> all Alerts -> manual SAR Alerts dashboard$")
    public void navigateToGroupWorkAllAlertsManualSarAlertsDashboard() {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.waitFor(1000);
        Element.click(HomePage.mainMenuGroupWork, "Group Work");
        Element.click(HomePage.mainMenuAllAlerts, "All Alerts");
        Element.click(HomePage.mainMenuGroupWorkManualSarAlertsDashboard, "Manual SAR Dashboard");
    }

    @When("^Navigate to detection dashboard$")
    public void navigateToDetectionDashboard() {
        Element.click(HomePage.homeButton, "Home");
        Element.waitFor(1000);
        Element.click(HomePage.detectionDashboard, "Detection Dashboard");
    }

    @When("^Navigate to Alert details from case details$")
    public void navigateToAlertDetailsFromCaseDetails() {
        Element.click(HomePage.alertDetailsFromCaseDetails, "Alert Details");
        Element.waitFor(1000);
    }

    @When("^Navigate to administration -> queuing and routing -> reload configuration$")
    public void navigateToAdministrationQueuingAndRoutingReloadConfiguration() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");
        Element.javaScriptClick(HomePage.mainMenuAdministration, "Administration");
        Element.javaScriptClick(HomePage.mainMenuQueuingAndRouting, "Queuing and Routing");
        Element.javaScriptClick(HomePage.mainMenuQueuingAndRoutingReloadConfig, "ReloadConfiguration");
        Element.waitFor(2000);
    }
}