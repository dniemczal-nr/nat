package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.fail;

import java.io.File;

import io.qameta.allure.Allure;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;


public class CreateAlertPageComponents extends Common {

    @Then("^Create Alert and verify \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public static void createAlertAndVerify(String alertDescription, String alertTypeOrSubType, String alertOrgUnit,
                                            String reportingSortCode, String e2e, String category, String alertReason, String reportedBy,
                                            String alertType, String subCategory, String dueDate, String bureau, String consent)
            throws InterruptedException {
        Constants.alertTypeOrSubType = alertTypeOrSubType;
        Element.enterText(CreateAlertPage.textAreaAlertDescription, "Type Alert Description", alertDescription);
        Element.select(CreateAlertPage.dropdownTypeOrSubType, "Select Type/Sub Type", alertTypeOrSubType);
        Element.select(CreateAlertPage.dropdownOrganizationUnit, "Select Org Unit", alertOrgUnit);
        Element.click(CreateAlertPage.buttonContinue, "Click Continue Button");
        Element.verifyText(CreateAlertPage.labelWorkflowStepCount, "Verify Workflow Step", "Workflow step 2 of 2");
        File file = new File("./Test.txt");
        Element.enterText(CreateAlertPage.inputFileUrl, "File URL", file.getAbsolutePath());
        if (!reportingSortCode.equals("")) {
            Thread.sleep(1000);
            Element.enterText(CreateAlertPage.inputReportingSortCode2, "Enter Reporting Sort code",
                    reportingSortCode);
        }
        if (e2e.equalsIgnoreCase("Y") && alertTypeOrSubType.equals("AML - Manual SAR")
                && alertOrgUnit.equals("United Kingdom")) {
            Element.select(CreateAlertPage.dropdownAlertCategory, "Category", category);
            Element.select(CreateAlertPage.dropdownAlertReason, "Alert Reason", alertReason);
            Element.enterText(CreateAlertPage.fieldReportedBy, "Reported By", reportedBy);
            Element.select(CreateAlertPage.dropdownAlertType, "Alert Type", alertType);
            Element.select(CreateAlertPage.dropdownConsent, "Consent dropdown menu", "Not Applicable");
            Element.select(CreateAlertPage.dropdownSubCategory, "Sub Category", subCategory);
            Element.enterText(AllAlertsPage.inputDueDate, "Due Date", dueDate);
            if (!reportingSortCode.equals("")) {
                Element.enterText(CreateAlertPage.inputReportingSortCode, "Enter Reporting Sort code",
                        reportingSortCode);
            }
            Element.select(CreateAlertPage.dropdownBureau, "Bureau dropdown menu", bureau); // Added
            Element.click(CreateAlertPage.checkboxToBeInvestigated, "Move To Be Investigated");
            Element.click(CreateAlertPage.checkboxSortCodeAccountNumber,
                    "Incomplete/incorrect sort code and account number");
            Element.click(CreateAlertPage.checkboxDob, "Incomplete Customer DOB");
            Element.click(CreateAlertPage.checkboxReasonForSuspicion, "Incomplete reason/rationale for suspicion");
            Element.click(CreateAlertPage.checkboxReportingSortCode, "Incomplete reporting sort code");
            Element.click(CreateAlertPage.checkboxReporterContactNumber, "Incomplete reporter contact number");
            Element.click(CreateAlertPage.checkboxTmuNorthGenerated, "TMU North Generated");
            Element.click(CreateAlertPage.checkboxPreEventTmu, "Incorrectly submitted to Pre Event/TMU");
            Element.click(CreateAlertPage.checkboxCustomerName, "Incomplete customer name");
            Element.click(CreateAlertPage.checkboxCustomerInformation, "Incomplete customer information");
            Element.click(CreateAlertPage.checkboxTransactionalEvidence,
                    "Incomplete supporting transactional evidence");
            Element.click(CreateAlertPage.checkboxReporterName, "Incomplete reporter name");
            Element.click(CreateAlertPage.checkboxTmuSouthGenerated, "TMU South Generated");
            Element.click(CreateAlertPage.checkboxUnableToReadForm,
                    "TMU North Generated:       Unable to read form");
        }
        if (alertTypeOrSubType.equals("AML - Financial Markets")) {
            Element.select(CreateAlertPage.dropdownAlertType, "Alert Type", "AML - Financial Markets");
        }
        if (!alertOrgUnit.equals("Islands/Gibraltar")) {
            Element.select(CreateAlertPage.dropdownConsent, "Consent", consent);
        }
        if (!bureau.equals("")) {
            Element.select(CreateAlertPage.dropdownBureau, "Bureau dropdown menu", bureau);
        }
        Element.click(CreateAlertPage.buttonSave, "Click Save");
        if (!reportingSortCode.equals("")) {
            String sortCode = Element.getTextByValue(CreateAlertPage.inputReportingSortCode2);
            if (sortCode.equals(reportingSortCode)) {
                Allure.step("matches with expected sort code");
            } else {
                fail("Verify Reporting Sort code\", \"Actual Sort code \"+sortCode +\" doesn't match with expected sort code \"+CRAFT_DB.getData(\"reportingSortCode");
            }
        }
        Element.waitFor(2000);
        String alertId = Element.getText(AllAlertsPage.alertId);
        if (Constants.alertId.equals("")) {
            Constants.alertId = alertId;
        } else {
            if (alertTypeOrSubType.equals("AML - Financial Markets")) {
                Constants.alertId = alertId;
            }
            Constants.alertId1 = alertId;
        }
        Element.verifyText(CreateAlertPage.labelSuccess, "Verify Alert creation",
                "CFG-20009 - Workflow action completed.");
        Allure.step("Generated Alert ID is " + Constants.alertId);
        if (e2e.equalsIgnoreCase("Y") && alertTypeOrSubType.equals("AML - Manual SAR")
                && alertOrgUnit.equals("United Kingdom")) {
            System.out.println("todo");
        }
    }

    @When("^Verify assigned to for new Alerts$")
    public void verifyAssignedToForNewAlerts() throws InterruptedException {
        if (Element.isDisplayed(AllAlertsPage.plusButtonPeopleAndDate)) {
            Element.click(AllAlertsPage.plusButtonPeopleAndDate, "plus_button_People_And_Date");
        }
        Element.verifyText(AllAlertsPage.labelAssignedTo, "Assigned To", " ");
    }

    @When("^Verify attachment$")
    public static void verifyAttachment() {
        Element.click(AllAlertsPage.imgButtonContentDropdown, "Contents");
        Element.click(AllAlertsPage.listDropdownAttachedFiles, "Attached Files");
        Element.click(AllAlertsPage.linkAttachedFiles, "Attached Files");
        Element.verifyText(AllCasesPage.linkDocumentName, "Document Name", "Test.txt");
    }

    @When("^Change reporting sort code \"([^\\\"]*)\"$")
    public void changeReportingSortCode(String reportingSortCode) {
        Element.click(CreateAlertPage.newTextReportingSortCode, "Reporting Sort code");
        Element.enterText(CreateAlertPage.newTextReportingSortCode, "Reporting Sort code", reportingSortCode);
        Element.click(AllAlertsPage.buttonSaveAlertDetails, "Save");
        String sortCode = Element.getTextByValue(CreateAlertPage.newTextReportingSortCode);
        if (sortCode.equals(reportingSortCode)) {
            Allure.step("Verify Reporting Sort code, Actual Sort code " + sortCode
                    + " matches with expected sort code " + reportingSortCode);
        } else {
            fail("Verify Reporting Sort code\", \"Actual Sort code \"+sortCode +\" doesn't match with expected sort code \"reportingSortCode\"");
        }
    }

    @When("^Assign Alert \"([^\\\"]*)\"$")
    public void assignAlert(String name) throws InterruptedException {
        if (Constants.currentUserRole.equals("SupervisorUK") || Constants.currentUserRole.equals("FrontLineManagerUK")
                || Constants.currentUserRole.equals("TeamManagerUK") || Constants.currentUserRole.equals("")) {
            String assignedTo = Element.getText(AllAlertsPage.labelAssignedTo);
            Element.click(AllAlertsPage.buttonAssign, "Assign");
            Element.select(AllAlertsPage.dropdownReason, "Reason", "Alert to be Assigned");
            Element.enterText(AllAlertsPage.textAreaComment, "Comment", "Assigning this alert to another user");
            Element.click(AllAlertsPage.buttonSave, "Save");
            String Name = name;
            if (name.equalsIgnoreCase("")) {
                Name = Constants.currentUsername;
            }
            Element.enterText(AllAlertsPage.inputUserName, "User Name", Name);
            Element.click(AllAlertsPage.buttonSearch, "Search");
            Element.click(AllAlertsPage.linkUserNameSearchResult, "User name:" + name);
            if (Element.isDisplayed(AllAlertsPage.linkAlertManagement)) {
                Element.click(AllAlertsPage.linkAlertManagement, "Alert Management");
                Element.click(AllAlertsPage.plusButtonPeopleAndDate, "plus_button_People_And_Date");
            } else {
                if (Element.isDisplayed(AllAlertsPage.plusButtonPeopleAndDate)) {
                    Element.click(AllAlertsPage.plusButtonPeopleAndDate, "plus_button_People_And_Date");
                }
            }
            String updatedUsername = Element.getText(AllAlertsPage.labelAssignedTo);
            if (updatedUsername.equals(Name)) {
                Allure.step(
                        "Validate whether alert assigned to " + Name + "Alert successfully assigned to " + Name);
            } else {
                fail("Validate whether alert assigned to " + Name + "Alert not assigned to " + Name);
            }
        } else if (Constants.currentUserRole.equals("InvestigatorL1UK")
                || Constants.currentUserRole.equals("InvestigatorL2UK")) {
            if (!Element.isDisplayed(AllAlertsPage.buttonAssign)) {
                Allure.step("Validate Assign button from Key Actions: Assign button not shown to the user");
            }
        } else {
            fail("Validate Assign button from Key Actions: Assign button shown to the user ");
        }
    }

    @When("^Assign my Alerts \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void assignMyAlerts(String name, String assignedTo) throws InterruptedException {
        if (Constants.currentUserRole.equals("SupervisorUK") || Constants.currentUserRole.equals("FrontLineManagerUK")
                || Constants.currentUserRole.equals("TeamManagerUK") || Constants.currentUserRole.equals("InvestigatorL2UK") || Constants.currentUserRole.equals("")) {
            Element.click(AllAlertsPage.buttonAssign, "Assign");
            Element.enterText(AllAlertsPage.textAreaComment, "Comment", "Test");
            Element.click(AllAlertsPage.buttonSave, "Save");
            Element.enterText(AllAlertsPage.inputUserName, "User Name", name);
            Element.click(AllAlertsPage.buttonSearch, "Search");
            String userName = assignedTo;
            Element.click(AllAlertsPage.linkUserNameSearchResult, "User name:" + userName);
        } else {
            if (!Element.isDisplayed(AllAlertsPage.buttonAssign)) {
                Allure.step("Validate Assign button\", \"Assign Button not shown to the user");
            } else {
                fail("Validate Assign button\", \"Assign Button  shown to the user\"+Constants.CurrentUserRole");
            }
        }
    }

    @When("^Validate assigned Alerts \"([^\\\"]*)\"$")
    public void validateAssignedAlerts(String name) {
        String [] alerts = Constants.alertId.split(",");
        for (int i = 0; i < alerts.length; i++) {
            Element.click(AllAlertsPage.buttonClear, "Clear");
            Element.enterText(AllAlertsPage.inputAlertIdFilterBox, "Alert ID Filter Box", alerts[i]);
            Element.click(AllAlertsPage.buttonSearch, "Search");
            Element.verifyText(AllAlertsPage.tableCellAssignedTo, "Assigned To", name);
        }
    }

    @When("^Request close Alert \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void requestCloseAlert(String assignedTo, String groups) throws InterruptedException {
        Actions action = new Actions(driver);
        WebElement collapsibleBtn = AllAlertsPage.tabAlertKeyActions;
        action.moveToElement(collapsibleBtn).build().perform();
        Element.click(AllAlertsPage.buttonRequestClose, "Request Clsoe");
        Constants.alertAction = "Request Close";
        Element.enterText(AllAlertsPage.inputUserName, "User Name", assignedTo);
        if (groups.equals("")) {
            Element.selectByIndex(CreateAlertPage.dropdownGroupId, "Group", 1);
        } else {
            Element.select(CreateAlertPage.dropdownGroupId, "Group", groups);
        }
        Element.click(CreateAlertPage.buttonSearch, "Search");
        Element.click(AllAlertsPage.tableCellUserName, "UserName");
        Element.enterText(AllAlertsPage.textAreaComment, "Comment",
                "Alert Already Investigated.So I am closing this Alert");
        Element.click(CreateAlertPage.buttonSave, "Save");
        String actualStatus = Element.getText(AllAlertsPage.valAlertKeyActions).split(":")[0];
        if (actualStatus.equals("Close Requested")) {
            Allure.step("Alert status matched with expected value Close Requested");
        } else {
            fail("Alert status not matched with expected value Close Requested");
        }
        if (Element.isDisplayed(AllAlertsPage.plusButtonPeopleAndDate)) {
            Element.click(AllAlertsPage.plusButtonPeopleAndDate, "plus_button_People_And_Date");
        }
    }

    @When("^Close Alert as non suspicious$")
    public void closeAlertAsNonSuspicious() throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK")) {
            if (!Element.isDisplayed(AllAlertsPage.buttonCloseAsNonSuspicious)) {
                Allure.step("Close As Non Suspicious Button not shown to the user");
            } else {
                fail("Close As Non Suspicious Button shown to the user");
            }
            return;
        }
        Element.click(AllAlertsPage.buttonCloseAsNonSuspicious, "Close as Non Suspicious");
        Element.enterText(AllAlertsPage.textAreaComment, "Comment",
                "Nothing To Report.So I am closing this alert as non Suspicious");
        Element.click(AllAlertsPage.radioButtonStayOnThisAlert, "Stay On this Alert");
        Element.click(CreateAlertPage.buttonSave, "Save");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Workflow Action Completed Text",
                "CFG-20009 - Workflow action completed.");
    }

    @When("^Close Alert as non suspicious1$")
    public void closeAlertAsNonSuspicious1() throws InterruptedException {
        if (Element.isDisplayed(AllAlertsPage.buttonCloseAsNonSuspicious)) {
            Allure.step("Verify Close As Non Suspicious Button");
        } else {
            fail("Close As Non Suspicious Button not shown to the user");
        }
        Element.click(AllAlertsPage.buttonCloseAsNonSuspicious, "Close as Non Suspicious");
        Element.enterText(AllAlertsPage.textAreaComment, "Comment",
                "Nothing To Report.So I am closing this alert as non Suspicious");
        Element.click(CreateAlertPage.buttonSave, "Save");
        if (!Element.isDisplayed(AllAlertsPage.tabAlertKeyActions)) {
            Element.click(AllAlertsPage.linkToolbarAlertId, "AlertId");
        }
        String actualStatus = Element.getText(AllAlertsPage.tabAlertKeyActions).split(":")[0];
        if (actualStatus.contains("Closed")) {
            Allure.step("Alert status matched with expected value Closed Non Suspicious");
        } else {
            fail("Alert status not mached with expected value Closed Non Suspicious");
        }
    }

    @When("^Close Alert as non suspicious2$")
    public void closeAlertAsNonSuspicious2() throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK")) {
            if (!Element.isDisplayed(AllAlertsPage.buttonCloseAsNonSuspicious)) {
                Allure.step("Close As Non Suspicious Button not shown to the user");
            } else {
                fail("Close As Non Suspicious Button shown to the user");
            }
            return;
        }
        Element.click(AllAlertsPage.buttonCloseAsNonSuspicious, "Close as Non Suspicious");
        Element.enterText(AllAlertsPage.textAreaComment, "Comment",
                "Automation - closing this alert as non Suspicious");
        Element.click(CreateAlertPage.buttonSave, "Save");

        Constants.alertId = Element.getText(AllAlertsPage.tableCellAlertId);
        Element.click(AllAlertsPage.tableCellAlertId, "Alert ID " + Constants.alertId);
    }

    @When("^Assigned to check$")
    public void assignedToCheck() throws InterruptedException {
        if (Element.isDisplayed(AllAlertsPage.plusButtonPeopleAndDate)) {
            Element.click(AllAlertsPage.plusButtonPeopleAndDate, "plus_button_People_And_Date");
        }
        Element.verifyText(AllAlertsPage.labelAssignedTo, "Assigned To", " ");

    }

    @When("^Verify to be investigated Alert status$")
    public void verifyToBeInvestigatedAlertStatus() {
        String actualStatus = Element.getText(AllAlertsPage.tabAlertKeyActions).split(":")[0];
        if (actualStatus.equals("To Be Investigated")) {
            Allure.step("Alert status matched with expected value To Be Investigated");
        } else {
            fail("Alert status not matched with expected value To Be Investigated");
        }
    }

    @When("^Navigate to Alert contents email$")
    public static void navigateToAlertContentsEmail() {
        Element.javaScriptClick(AllAlertsPage.imgButtonContentDropdown, "Content");
        Element.click(AllCasesPage.listDropdownEmail, "Email from Content List");
        Element.click(AllCasesPage.linkEmailTab, "Email Tab");
    }

    public void createAlertFromHomePage() throws InterruptedException {
        Element.click(CreateAlertPage.buttonCreateAlertHomePage, "Quick Create Alert");
        createAlertAndVerify("002_FLM_Alert_Link Account to New Alert", "AML - Suspicious Activity", "United Kingdom",
                "223046", "", "Cash", "", "", "", "Large cash withdrawal amount(s)", "", "No", "");
    }

    @Then("^Quick create Alert from home page$")
    public void quickCreateAlertFromHomePage() {
        Element.mouseOverForMenu(CreateAlertPage.buttonQuickCreateAlertHomePage, "Quick Create Alert Icon");
        Element.click(CreateAlertPage.buttonQuickCreateManualSarAlert, "Quick Create Alert");
        String caseType = Element.getText(CreateCasePage.labelTypeSubType);
        if (caseType.equals("AML - Manual SAR")) {
            Allure.step("The Alert has been created successfully");
        } else {
            fail("The Alert has not been created successfully");
        }
        String headerText = Element.getText(CreateAlertPage.labelHeader);
        String[] s1 = headerText.split(":");
        Constants.alertId = s1[2].replace(" ", "");
    }

    @Then("^Verify E2E Alert \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")

    public static void verifyE2eAlert(String alertDescription, String alertTypeOrSubType, String alertOrgUnit,
            String bureau, String category, String alertReason, String reportedBy, String alertType,
            String subCategory, String reportingSortCode, String dueDate) {
        Element.verifyTextareaText(CreateAlertPage.textAreaAlertDescription, "Type Alert Description",
                alertDescription);
        Element.verifyText(AllAlertsPage.labelTypeSubType, "Select Type/Sub Type", alertTypeOrSubType);
        Element.verifyTextContains(CreateAlertPage.dropdownOrganizationUnit, "Select Org Unit", alertOrgUnit);
        Element.verifyTextContains(CreateAlertPage.dropdownConsent, "Verify Consent = Not Applicable",
                "Not Applicable");
        Element.verifyTextContains(CreateAlertPage.dropdownBureau, "Verify Bureau Value", bureau);
        Element.verifyTextContains(AllAlertsPage.tabAlertKeyActions, "Verify Alert Status", "To Be Investigated");
        Element.click(AllAlertsPage.plusButtonManualSarDetails, "Manual SAR Details");
        Element.isChecked(CreateAlertPage.checkboxCustomerInformation, "Incomplete customer information");
        Element.isChecked(CreateAlertPage.checkboxCustomerName, "Incomplete customer name");
        Element.isChecked(CreateAlertPage.checkboxDob, "Incomplete Customer DOB");
        Element.isChecked(CreateAlertPage.checkboxPreEventTmu, "Incorrectly submitted to Pre Event/TMU");
        Element.isChecked(CreateAlertPage.checkboxReasonForSuspicion, "Incomplete reason/rationale for suspicion");
        Element.isChecked(CreateAlertPage.checkboxReporterContactNumber, "Incomplete reporter contact number");
        Element.isChecked(CreateAlertPage.checkboxReporterName, "Incomplete reporter name");
        Element.isChecked(CreateAlertPage.checkboxReportingSortCode, "Incomplete reporting sort code");
        Element.isChecked(CreateAlertPage.checkboxSortCodeAccountNumber,
                "Incomplete/incorrect sort code and account number");
        Element.isChecked(CreateAlertPage.checkboxTmuNorthGenerated, "TMU North Generated");
        Element.isChecked(CreateAlertPage.checkboxTmuSouthGenerated, "TMU South Generated");
        Element.isChecked(CreateAlertPage.checkboxTransactionalEvidence,
                "Incomplete supporting transactional evidence");
        Element.isChecked(CreateAlertPage.checkboxUnableToReadForm,
                "TMU North Generated:       Unable to read form");
        Element.verifyTextContains(CreateAlertPage.dropdownAlertCategory, "Category", category);
        Element.verifyText(AllAlertsPage.labelAlertReason, "Alert Reason", alertReason);
        String reportedByTemp = Element.getTextByValue(CreateAlertPage.fieldReportedBy);
        if (reportedByTemp.equals(reportedBy)) {
            Allure.step("Verify Reported By field\", \"Reported By field correctly populated");
        } else {
            fail("Reported By field incorrectly populated");
        }
        Element.verifyTextContains(CreateAlertPage.dropdownAlertType, "Alert Type", alertType);
        Element.verifyTextContains(CreateAlertPage.dropdownSubCategory, "Sub Category", subCategory);
        String dueDateTemp = Element.getTextByValue(AllAlertsPage.inputDueDate);
        if (dueDateTemp.equals(dueDate)) {
            Allure.step("Due Date field correctly populated");
        } else {
            fail("Due Date field incorrectly populated");
        }
        Element.verifyTextContains(CreateAlertPage.buttonReportingSortCode, "Verify Reporting Sort Code",
                reportingSortCode);
        Element.click(AllAlertsPage.imgButtonContentDropdown, "Contents");
        Element.click(AllAlertsPage.listDropdownAttachedFiles, "Attached Files tab");
        verifyAttachment();
    }

    @Then("^Verify close as non suspicious key action is present \"([^\\\"]*)\",\\\"([^\\\\\\\"]*)\\\"$")
    public void verifyCloseAsNonSuspiciousKeyActionIsPresent(String dropdown, String successMessage)
            throws Throwable {
        assertTrue(Element.isDisplayed(AllAlertsPage.buttonCloseAsNonSuspicious));
        Element.javaScriptClick(AllAlertsPage.buttonCloseAsNonSuspicious, "CloseAs_Non_Suspicious");
        Element.select(CreateAlertPage.dropdownAlertReason, "Reason", dropdown);
        Element.enterText(NCADisclosureManagementPage.textComment, "Comment", "TestAutomation");
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "save");
        Element.verifyTextContains(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
    }

    @Then("^Verify close as non suspicious key action is not present$")
    public void verifyCloseAsNonSuspiciousKeyActionIsNotPresent() throws Throwable {
        assertFalse(Element.isDisplayed(AllAlertsPage.buttonCloseAsNonSuspicious));
    }

    @When("^Link counterparty to current Alert \"([^\"]*)\"$")
    public void linkCounterpartiesToCurrentAlert(String counterpartyName) throws Throwable {
        Element.check(AllCasesPage.imgButtonSubjectsDropdown, "Subject");
        Element.click(AllCasesPage.linkCounterparties, "CounterParty Tab");
        Element.click(AllCasesPage.linkCaseCounterparty, "link Arrow");
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Element.enterText(AssociatedPartiesPage.typeCounterpartyName, "Counter Party Name", counterpartyName);
        Element.click(AssociatedPartiesPage.buttonSearch, "Search");
        Element.click(CounterpartiesPage.tableColumnCheckbox, "First CounterParty");
        Element.click(CounterpartiesPage.imgLinkToCurrentAlert, "link to current Alert");
    }

    @When("^Customer Decision Complete \\(At Least 1 Exit\\)$")
    public void customerDecisionCompleteAtLeasT1Exit() throws Throwable {
        if (Element.isDisplayed(AllCasesPage.buttonCustomerDecisionCompleteAtLeast1Exit)) {
            Element.click(AllCasesPage.buttonCustomerDecisionCompleteAtLeast1Exit,
                    "Customer_Decision_Complete_AtLeast1Exit");
            Constants.alertAction = "Customer Decision Complete (Atlease one Exits)";
            Element.enterText(NCADisclosureManagementPage.textComment, "Comment", "Testing Practice");
            Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
        } else {
            fail("Customer_Decision_Complete_AtLeast1Exit Keyaction is not displayed");
        }
    }

    @Then("^Link counterparty to new Alert \"([^\"]*)\"$")
    public void linkCounterpartyToNewAlert(String type) throws Throwable {
        Element.click(CounterpartiesPage.tableColumnCheckbox, "First CounterParty");
        Constants.counterparties = Element.getText(CounterpartiesPage.tableCellName);
        Element.click(CounterpartiesPage.imgCreateAlertOnAssociatedCp, "create new Alert");
        CreateAlertPageComponents.createAlertAndVerify("002_FLM_Alert_Link Account to New Alert", type,
                "United Kingdom", "111111", "", "Cash", "", "", "", "Large cash withdrawal amount(s)", "", "No", "");
    }

    @When("^Unlink$")
    public void unlink() throws Throwable {
        Element.click(AllCasesPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllCasesPage.tabCurrentAlert, "CurrentAlert");
        Element.click(AllAlertsPage.tableCellAlertId, "AlertID");
        Element.click(AllAlertsPage.buttonUnlink, "UnLink");
        Element.enterText(AllAlertsPage.textAreaComment, "Comment", "Test");
        Element.click(AllAlertsPage.buttonSave, "save");
    }

    @When("^Select group andM matching user \"([^\\\"]*)\", \"([^\\\"]*)\"$")
    public void selectGroupAndMatchingUser(String group, String matchingUser) {
        Element.select(AllAlertsPage.dropdownInGroup, "Select Role", group);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        String matchingUserElement = AllAlertsPage.actionButton.replaceAll("X", matchingUser);
        By matchingUserSelect = By.xpath(matchingUserElement);
        Element.click(matchingUserSelect, "MatchginUser");
    }

    @When("^Verify fields are greyed out for the Alert$")
    public void verifyGreyedOutAlertFields() {
        if (Element.isEnabled(AllCasesPage.changeAlertType)) {
            fail("Alert fields are enabled");
        } else {
            Allure.step("Alert fields are not enabled");
        }
    }

    @When("^Verify fields are greyed out for the case$")
    public void verifyGreyedOutCaseFields() {
        if (Element.isEnabled(AllCasesPage.changeCaseType)) {
            fail("Case fields are enabled");
        } else {
            Allure.step("Case fields are not enabled");
        }
    }
}