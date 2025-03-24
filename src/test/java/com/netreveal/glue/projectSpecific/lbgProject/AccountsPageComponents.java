package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.fail;

import java.util.List;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import io.qameta.allure.Allure;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.WebDriverWait;

public class AccountsPageComponents extends Common {

    @When("^Search Account by Account Number \"([^\\\"]*)\"$")
    public void searchAccountByAccountNumber(String accountNumber) throws InterruptedException {
        Element.click(AccountsPage.buttonClear, "Clear");
        Element.enterText(AccountsPage.inputAccountNumber, "Enter Account Number", accountNumber);
        Element.click(AccountsPage.buttonSearch, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        Element.scrolldown();
        Reusable.VerifySerachResultsInTable(AccountsPage.tableCellAccountId1, accountNumber, "Account ID", "Accounts");
    }

    @When("^Search Account by Account Name \"([^\\\"]*)\"$")
    public void searchAccountByAccountName(String accountName) {
        Element.click(AccountsPage.buttonClear, "Clear");
        Element.enterText(AccountsPage.inputAccountName, "Enter Account Name", accountName);
        Element.click(AccountsPage.buttonSearch, "Search");
        Element.scrolldown();
        Reusable.VerifySerachResultsInTable(AccountsPage.tableCellAccountName, accountName, "Account Name",
                "Accounts");
    }

    @When("^Search Account by Customer Name \"([^\\\"]*)\"$")
    public void searchAccountByCustomerName(String customerName) {
        Element.click(AccountsPage.buttonClear, "Clear");
        Element.enterText(AccountsPage.inputCustomerName, "Enter Customer_Name", customerName);
        Element.click(AccountsPage.buttonSearch, "Search");
        Element.scrolldown();
        Reusable.VerifySerachResultsInTable(AccountsPage.table_cell_CustomerName, customerName, "Customer Name",
                "Accounts");
    }

    @When("^Search Account by Customer ID \"([^\\\"]*)\"$")
    public void searchAccountByCustomerId(String customerId) {
        Element.click(AccountsPage.buttonClear, "Clear");
        Element.enterText(AccountsPage.inputCustomerId, "Enter Customer_Id", customerId);
        Element.click(AccountsPage.buttonSearch, "Search");
    }

    @When("^Search Account by Branch Name \"([^\\\"]*)\"$")
    public void searchAccountByBranchName(String branchName) throws InterruptedException {
        Element.click(AccountsPage.buttonClear, "Clear");
        Element.enterText(AccountsPage.inputBranchName, "Enter Branch_Name", branchName);
        Element.click(AccountsPage.buttonSearch, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        Element.scrolldown();
        List<WebElement> accountsList = Element.GetListOfAllElements(AccountsPage.tableCellAccountId);
        for (int i = 0; i < accountsList.size(); i++) {
            while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
                Element.waitFor(1000);
            }
            accountsList = Element.GetListOfAllElements(AccountsPage.tableCellAccountId);
            String accId = accountsList.get(i).getText();
            Element.javaScriptClickWebElement(accountsList.get(i), "Account Id " + accId);
            Element.click(AccountsPage.imgButtonViewFullDetails, "View Full Details");
            Element.verifyText(AccountsPage.linkBranchName, "Branch Name", branchName);
            Element.click(HomePage.buttonBack, "Back");
            Thread.sleep(4000);
            Element.click(HomePage.buttonBack, "Back");
            Element.scrolldown();
            break;
        }
    }

    @When("^Search Account by Sort Code \"([^\\\"]*)\"$")
    public void searchAccountBySortCode(String bankSortCode) throws InterruptedException {
        Element.click(AccountsPage.buttonClear, "Clear");
        Element.enterText(AccountsPage.inputSortCode, "Enter Sort_Code", bankSortCode);
        Element.click(AccountsPage.buttonSearch, "Search");
        Element.waitForProcessingPopup1();
        Element.scrolldown();
        boolean tax = false;
        List<WebElement> accountsList = Element.GetListOfAllElements(AccountsPage.tableCellAccountId);
        for (int i = 0; i < accountsList.size(); i++) {
            accountsList = Element.GetListOfAllElements(AccountsPage.tableCellAccountId);
            String accId = accountsList.get(i).getText();
            Element.javaScriptClickWebElement(accountsList.get(i), "Account Id " + accId);
            if (!Element.IsDisplayed(CustomersPage.lockedNotification)) {
                Element.click(AccountsPage.imgButtonViewFullDetails, "View Full Details");
                String relManagerName = Element.getText(AccountsPage.labelSortCode);
                if (relManagerName.contains(bankSortCode.replaceAll("%", ""))) {
                    tax = true;
                } else {
                    tax = false;
                }
            }
            if (tax == true) {
                Allure.step("Sort Code successfully displayed to the user");
                Allure.step(" Sort Code successfully displayed to the user");
            } else {
                fail("Sort Code not displayed to the user");
            }
            Element.click(HomePage.buttonBack, "Back");
            Element.click(HomePage.buttonBack, "Back");

            break;
        }
    }

    @When("^Search Account by Relationship Manager \"([^\\\"]*)\"$")
    public void searchAccountByRelationshipManger(String relationshipManager) {
        Element.click(AccountsPage.buttonClear, "Clear");
        Element.enterText(AccountsPage.inputRelationshipManager, "Enter Relationship_Manger", relationshipManager);
        Element.click(AccountsPage.buttonSearch, "Search");
        Element.scrolldown();
        WebDriverWait wait = new WebDriverWait(driver, (30));
        List<WebElement> accountsList = Element.GetListOfAllElements(AccountsPage.tableCellAccountId);
        for (int i = 0; i < accountsList.size(); i++) {
            accountsList = Element.GetListOfAllElements(AccountsPage.tableCellAccountId);
            String accId = accountsList.get(i).getText();
            Element.javaScriptClickWebElement(accountsList.get(i), "Account Id " + accId);
            Element.click(AccountsPage.imgButtonViewFullDetails, "View Full Details");
            Element.verifyText(AccountsPage.linkRelationshipManager, "Relationship_Manger", relationshipManager);
            Element.click(HomePage.buttonBack, "Back");
            break;
        }
    }

    @When("^Search Account by Account Type \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchAccountByAccountType(String bankSortCode, String accountType) throws InterruptedException {
        Element.click(AccountsPage.buttonClear, "Clear");
        Element.enterText(AccountsPage.inputSortCode, "Enter Sort_Code", bankSortCode);
        if (Element.IsDisplayed(AccountsPage.plusButtonOtherAccountAttributes)) {
            Element.click(AccountsPage.plusButtonOtherAccountAttributes, "Click Plus button");
        }
        Element.select(AccountsPage.dropdownAccountType, "Enter Account_Type", accountType);
        Element.click(AccountsPage.buttonSearch, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        Element.scrolldown();
        Reusable.verifySearchResultsInTableIgnoreCase(AccountsPage.tableCellAccountType, accountType, "Account Type",
                "Accounts");
    }

    @When("^Search Account by Organization Unit \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchAccountByOrganizationUnit(String accountNumber, String organizationUnit) throws InterruptedException {
        if (Element.IsDisplayed(AccountsPage.plusButtonOtherAccountAttributes)) {
            Element.click(AccountsPage.plusButtonOtherAccountAttributes, "Click Plus button");
        }
        Element.click(AccountsPage.buttonClear, "Clear");
        Element.enterText(AccountsPage.inputAccountNumber, "Enter Account Number", accountNumber);
        Element.select(AccountsPage.dropdownOrganizationUnit, "Enter organizationUnit", organizationUnit);
        Element.click(AccountsPage.buttonSearch, "Search");
        Element.scrolldown();
        List<WebElement> accountsList = Element.GetListOfAllElements(AccountsPage.tableCellAccountId);
        for (int i = 0; i < accountsList.size(); i++) {
            accountsList = Element.GetListOfAllElements(AccountsPage.tableCellAccountId);
            String accId = accountsList.get(i).getText();
            Element.javaScriptClickWebElement(accountsList.get(i), "Account Id " + accId);
            Element.click(AccountsPage.imgButtonViewFullDetails, "View Full Details");
            Element.verifyText(AccountsPage.labelOrgUnit, "organizationUnit", organizationUnit);
            Element.click(HomePage.buttonBack, "Back");
            Element.click(HomePage.buttonBack, "Back");
            Element.scrolldown();
        }
    }

    @When("^Search Account by Open For \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchAccountByOpenFor(String bankSortCode, String openFor) throws InterruptedException {
        Element.click(AccountsPage.buttonClear, "Clear");
        Element.enterText(AccountsPage.inputSortCode, "Enter Sort_Code", bankSortCode);
        if (Element.IsDisplayed(AccountsPage.plusButtonOtherAccountAttributes)) {
            Element.click(AccountsPage.plusButtonOtherAccountAttributes, "Click Plus button");
        }
        Element.select(AccountsPage.dropdownOpenFor, "Enter Open_For", openFor);
        Element.click(AccountsPage.buttonSearch, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(9000);
        }
        Element.scrolldown();
        List<WebElement> accountsList = Element.GetListOfAllElements(AccountsPage.tableCellAccountId);
        for (int i = 0; i < accountsList.size(); i++) {
            accountsList = Element.GetListOfAllElements(AccountsPage.tableCellAccountId);
            String accId = accountsList.get(i).getText();
            Element.javaScriptClickWebElement(accountsList.get(i), "Account Id " + accId);
            Element.verifyText(AccountsPage.labelOpenFor, "Open_For", openFor);
            Element.click(HomePage.buttonBack, "Back");
            Element.scrolldown();
            break;
        }
    }

    @When("^Search Account by Dormant Flag \"([^\\\"]*)\"$")
    public void searchAccountByDormantFlag(String accountNumber) throws InterruptedException {
        if (Element.IsDisplayed(AccountsPage.plusButtonOtherAccountAttributes)) {
            Element.click(AccountsPage.plusButtonOtherAccountAttributes, "Click Plus button");
        }
        Element.click(AccountsPage.buttonClear, "Clear");
        Element.enterText(AccountsPage.inputAccountNumber, "Enter Account Number", accountNumber);
        Element.click(AccountsPage.checkboxDormantFlag, "Dormant Flag ");
        Element.click(AccountsPage.buttonSearch, "Search");
        Element.scrolldown();
        Reusable.VerifySerachResultsInTable(AccountsPage.tableCellDormantAccount, "Y", "Account Type", "Accounts");
    }

    @When("^Select three accounts from search result$")
    public void selectThreeAccountsFromSearchResult() {
        List<WebElement> accountCheckboxList = Element.GetListOfAllElements(CustomersPage.tableColumnCheckbox1);
        List<WebElement> accountIdList = Element.GetListOfAllElements(AccountsPage.tableCellAccountId);
        Constants.accounts = "";
        for (int i = 0; i < 3; i++) {
            String accountId = accountIdList.get(i).getText();
            Constants.accounts = Constants.accounts + accountId + "|";
            Element.javaScriptClickWebElement(accountCheckboxList.get(i), "Check Box of " + accountId);
        }
    }

    @Then("^Link accounts to current case$")
    public void linkAccountsToCurrentCase() throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK")) {
            if (Element.IsDisplayed(AccountsPage.imgButtonLinkSelectedAccountsToCurrentCase)) {
                Allure.step("Link to Current Case Icon is disabled");
                Element.javaScriptClick(AccountsPage.imgButtonLinkSelectedAccountsToCurrentCase, "Link to case");
            } else {
                fail("Link to Current Case Icon is not disabled");
            }
        } else {
            if (!Element.IsDisplayed(AccountsPage.imgButtonLinkSelectedAccountsToCurrentCase)) {
                Allure.step("Link to  Current Case icon is not shown for \"+Constants.CurrentUserRole");
            } else {
                fail("Link to  Current Case icon is shown for \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Link accounts to current case Mass Action$")
    public void linkAccountsToCurrentCaseMassAction() throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK")) {
            if (Element.IsDisplayed(AccountsPage.imgButtonLinkToCase)) {
                Element.MouseOver(AccountsPage.imgButtonLinkToCase, "MainActionButton");
                Element.click(AccountsPage.dropdownLinkAccToCurrentCase,"Link to Current Case");
                Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", "CFG-20009 - Workflow action completed.");
                Allure.step("Link to Current case is completed successfully");
            } else {
                fail("Link to Current Case is not completed");
            }
        } else {
            if (!Element.IsDisplayed(AccountsPage.dropdownLinkAccToCurrentCase)) {
                Allure.step("Link to  Current Case icon is not shown for \"+Constants.CurrentUserRole");
            } else {
                fail("Link to  Current Case icon is shown for \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Link accounts to current alert$")
    public static void linkAccountsToCurrentAlert() throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            WebElement we = AccountsPage.mouseoverLinkingSingleCaseOrAlert;
            WebElement we1 = AccountsPage.disableLinkToCurrentAlert;
            String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
            Thread.sleep(5000);
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
            Thread.sleep(5000);
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
            Thread.sleep(5000);
        }
    }

    @Then("^Link accounts to current alert Other User$")
    public void linkAccountsToCurrentAlertOtherUser() throws InterruptedException {
        {
            if (!Element.IsDisplayed(AccountsPage.imgButtonLinkSelectedAccountsToCurrentAlert)) {
                Allure.step("Link to  Current Alert icon is not shown for \"+Constants.CurrentUserRole");
            } else {
                fail("Link to  Current Alert icon is shown for  \"+Constants.CurrentUserRole");
            }
        }
        Element.click(AccountsPage.imgButtonLinkSelectedAccountsToCurrentAlert,
                "Link selected account(s) to the current Alert");
    }

    @Then("^Link accounts to new case \"([^\\\"]*)\"$")
    public void linkAccountsToNewCase(String successMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            WebElement we = AccountsPage.imgButtonCreateCaseForSelectedAccounts;
            WebElement we1 = AccountsPage.optionCreateCaseAmlSuspiciousAccounts;
            String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
            ((JavascriptExecutor) driver).executeScript(mouseOverScript,we);
            ((JavascriptExecutor) driver).executeScript(mouseOverScript,we1);
            ((JavascriptExecutor)driver).executeScript("arguments[0].click();",we1);
            Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
        } else {
            if (!Element.IsDisplayed(AccountsPage.imgButtonCreateCaseForSelectedAccounts)) {
                Allure.step("Create Case icon is not shown for \"+Constants.CurrentUserRole");
            } else {
                fail("Create Case icon is shown for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Link accounts to new case to other customer summary screen$")
    public void linkAccountsToNewCaseToOtherCustomerSummaryScreen() throws InterruptedException {
        WebElement we = AccountsPage.mouseoverLinkingSingleCaseOrAlert;
        WebElement we1 = AccountsPage.disableLinkToNewCase;
        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        Thread.sleep(5000);
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
        Thread.sleep(5000);
        if (Constants.currentUserRole.equals("SupervisorUK")) {
            ((JavascriptExecutor)driver).executeScript("arguments[0].click();",we1);
            Thread.sleep(5000);
            Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", "caseDescription");
            Element.click(CreateCasePage.buttonContinue, "Click Continue");
            Element.click(CreateCasePage.buttonSave, "Click Save");
            Element.verifyText(CreateCasePage.labelSuccessMessage, "Verify Success Message", "CFG-20009 - Workflow action completed.");
        } else {
            if (Element.IsEnabled(AccountsPage.disableLinkToNewCase)) {
                Allure.step("Link icon is disabled shown for \"+Constants.CurrentUserRole");
            } else {
                fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Link accounts to new alert to other customer summary screen$")
    public void linkAccountsToNewAlertToOtherCustomerSummaryScreen() throws InterruptedException {
        WebElement we = AccountsPage.mouseoverLinkingSingleCaseOrAlert;
        WebElement we1 = AccountsPage.disableLinkToNewAlert;
        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        Thread.sleep(5000);
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
        Thread.sleep(5000);
        if (Constants.currentUserRole.equals("SupervisorUK")) {
            ((JavascriptExecutor)driver).executeScript("arguments[0].click();",we1);
            Thread.sleep(5000);
            Element.enterText(CreateAlertPage.textAreaAlertDescription, "Type Alert Description", "Alert_Description");
            Element.click(CreateAlertPage.buttonContinue, "Click Continue Button");
            Element.enterText(CreateAlertPage.inputReportingSortCode2, "Enter Reporting Sort code", "111111");
            Element.click(CreateAlertPage.buttonSave, "Click Save");
            Element.verifyText(CreateAlertPage.labelSuccess, "Verify Alert creation", "CFG-20009 - Workflow action completed.");
        } else {
            if (Element.IsEnabled(AccountsPage.disableLinkToNewAlert)) {
                Allure.step("Link icon is disabled shown for \"+Constants.CurrentUserRole");
            } else {
                fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Link accounts To new alert \"([^\\\"]*)\"$")
    public void linkAccountsToNewAlert(String successMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(AccountsPage.imgButtonCreateAlertForSelectedAccounts,
                    "Create Alert on selected Associated Parties");
            Element.click(AccountsPage.optionCreateAlertAmlManualSAR, "AML - Manual SAR");
            Element.verifyText(AllCasesPage.labelSuccessMessage, "Work Flow Action Completed Text", successMessage);
        } else {
            if (!Element.IsDisplayed(AccountsPage.imgButtonCreateAlertForSelectedAccounts)) {
                Allure.step("Create Alert icon is not shown for \"+Constants.CurrentUserRole");
            } else {
                fail("Create Alert icon is shown for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Link accounts to existing case \"([^\\\"]*)\"$")
    public void linkAccountsToExistingCase(String successMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(AccountsPage.imgButtonLinkSelectedAccountsToExistingCase,
                    "Link Associated Parties to an existing case");
            Element.enterText(AllCasesPage.inputCaseId, "Case ID", "%C%");
            Element.click(AllCasesPage.searchButton, "Search");
            Element.click(AllCasesPage.tableColumnSelectCase, "Select Case");
            Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action", successMessage);
        } else {
            if (!Element.IsDisplayed(AccountsPage.imgButtonLinkSelectedAccountsToExistingCase)) {
                Allure.step("Link to existing Case icon is not shown for \"+Constants.CurrentUserRole");
            } else {
                fail("Link to existing Case icon is shown");
            }
        }
    }

    @Then("^Create Case from account details$")
    public void createCaseFromAccountDetails() throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(AccountsPage.accountDetailsCreateCase, "Create Case on this Account");
            CreateCasePageComponents.verifyMandatoryFieldsAndCreateCase("Automation Case Name",
                    "Automation Case Discription", "United Kingdom", "AML - Suspicious Activity",
                    "CFG-20009 - Workflow action completed.");
        } else {
            if (!Element.IsDisplayed(AccountsPage.accountDetailsCreateCase)) {
                Allure.step("Create Case icon is not shown for \"+Constants.CurrentUserRole");
            } else {
                fail("Create Case icon is shown");
            }
        }
    }

    @Then("^Create Case from account details Other User$")
    public void createCaseFromAccountDetailsOtherUser() throws InterruptedException {
        {
            if (!Element.IsDisplayed(AccountsPage.accountDetailsCreateCase)) {
                Allure.step("Create Case icon is not shown for \"+Constants.CurrentUserRole");
            } else {
                fail("Create Case icon is shown");
            }
        }
    }

    @Then("^Create Alert from account details$")
    public void createAlertFromAccountDetails() throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(TransactionsPage.linkAlerts, "Alerts Tab");
            Element.click(AccountsPage.accountDetailsCreateAlert, "Create an Alert on this Account");
            CreateAlertPageComponents.createAlertAndVerify("002_FLM_Alert_Link Account to New Alert",
                    "AML - Suspicious Activity", "United Kingdom", "111111", "", "Cash", "", "", "",
                    "Large cash withdrawal amount(s)", "", "No","");
        } else {
            if (!Element.IsDisplayed(AccountsPage.accountDetailsCreateAlert)) {
                Allure.step("Create Alert icon is not shown for \"+Constants.CurrentUserRole");
            } else {
                fail("Create Alert icon is shown for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @When("^Open Account$")
    public void openAccount() {
        Constants.accounts = Element.getText(AccountsPage.tableCellAccountId1);
        Element.click(AccountsPage.tableCellAccountId1, "Account ID " + Constants.accounts);
    }

    @When("^Open Transaction$")
    public void openTransaction() {
        Constants.transactions = Element.getText(TransactionsPage.tableCellTransactionId);
        Element.javaScriptClick(TransactionsPage.tableCellTransactionId, "Transaction ID " + Constants.transactions);
    }

    @When("^Search Account by \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchAccountBy(String BranchName, String accountType) throws InterruptedException {
        Element.click(AccountsPage.buttonClear, "Clear");
        Element.enterText(AccountsPage.inputBranchName, "Enter Branch_Name", BranchName);
        if (Element.IsDisplayed(AccountsPage.plusButtonOtherAccountAttributes)) {
            Element.click(AccountsPage.plusButtonOtherAccountAttributes, "Click Plus button");
        }
        Element.select(AccountsPage.dropdownAccountType, "Enter Account_Type", accountType);
        Element.click(AccountsPage.buttonSearch, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        Element.scrolldown();
        Reusable.verifySearchResultsInTableIgnoreCase(AccountsPage.tableCellAccountType, accountType, "Account Type",
                "Accounts");
        if (Element.IsDisplayed(CustomersPage.errorText)) {
            fail("Error message displayed for the counterparty search");
        }
    }

    @Then("^Create new Alert from account \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewAlertFromAccount(String alertDescription, String alertTypeOrSubType, String alertOrgUnit,
            String reportingSortCode, String e2e, String category, String alertReason, String reportedBy,
            String alertType, String subCategory, String dueDate, String bureau, String consent)
            throws InterruptedException {
        Element.javaScriptClick(CustomersPage.alertTabCp, "Alert Tab");
        Element.javaScriptClick(CustomersPage.createAlertOnAccount, "New Alert");
        CreateAlertPageComponents.createAlertAndVerify(alertDescription, alertTypeOrSubType, alertOrgUnit,
                reportingSortCode, e2e, category, alertReason, reportedBy, alertType, subCategory, dueDate, bureau,
                consent);
    }

    @Then("^Create new Alert from account through main action \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewAlertFromAccountThroughMainAction(String alertDescription, String alertTypeOrSubType, String alertOrgUnit,
            String reportingSortCode, String e2e, String category, String alertReason, String reportedBy,
            String alertType, String subCategory, String dueDate, String bureau, String consent)
            throws InterruptedException {
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.customerMainAction, "Main Action");
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewAlertFromMainAction, "Create NewAlert FromMain");
        CreateAlertPageComponents.createAlertAndVerify(alertDescription, alertTypeOrSubType, alertOrgUnit,
                reportingSortCode, e2e, category, alertReason, reportedBy, alertType, subCategory, dueDate, bureau,
                consent);
    }

    @When("^Select Account checkbox from results$")
    public void selectAccountCheckBoxFromResults() {
        Element.waitFor(2000);
        Element.waitForProcessingPopup();
        Element.scrolldown();
        Element.javaScriptClick(AccountsPage.selectAccountCheckbox, "Select checkbox");
    }

    @Then("^Create new Alert from selected account \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewAlertFromSelectedAccount(String alertDescription, String alertTypeOrSubType, String alertOrgUnit,
            String reportingSortCode, String e2e, String category, String alertReason, String reportedBy,
            String alertType, String subCategory, String dueDate, String bureau, String consent)
            throws InterruptedException {
        Element.waitFor(1000);
        Element.javaScriptClick(AccountsPage.createAlertOnSelectedAccount, "Create NewAlert From Selected Account");
        CreateAlertPageComponents.createAlertAndVerify(alertDescription, alertTypeOrSubType, alertOrgUnit,
                reportingSortCode, e2e, category, alertReason, reportedBy, alertType, subCategory, dueDate, bureau,
                consent);
    }

    @When("^Create new Case from account \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewCaseFromAccount(String caseName, String caseDescription,
            String organizationUnit, String typeSubType, String successMessage) throws InterruptedException {
        Element.waitFor(2000);
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.createCaseOnNewAccount, "createNewCase");
        CreateCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,organizationUnit,typeSubType,successMessage);
    }

    @When("^Create new Case from account through main action \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewCaseFromAccountThroughMainAction(String caseName, String caseDescription,
            String organizationUnit, String typeSubType, String successMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.customerMainAction, "Main Action");
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewCaseFromMain, "Create New Case FromMain");
        CreateCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,organizationUnit,typeSubType,successMessage);
    }

    @When("^Create new Case from selected account \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewCaseFromSelectedAccount(String caseName, String caseDescription,
            String organizationUnit, String typeSubType, String successMessage) throws InterruptedException {
        Element.scrolldown();
        Element.waitFor(1000);
        Element.javaScriptClick(AccountsPage.createCaseOnSelectedAccount, "Create New Case From Selected Account");
        Element.waitFor(1000);
        CreateCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,organizationUnit,typeSubType,successMessage);
    }
}