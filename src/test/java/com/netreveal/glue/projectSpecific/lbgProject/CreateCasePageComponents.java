package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.fail;

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import io.qameta.allure.Allure;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.util.Arrays;
import java.util.List;


public class CreateCasePageComponents extends Common {

    public static String caseId;

    @Then("^Verify mandatory fields and create case \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public static void verifyMandatoryFieldsAndCreateCase(String caseName, String caseDescription,
                                                          String organizationUnit, String typeSubType, String successMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("QualityCheckingUK")) {
            if (!Element.isDisplayed(TransactionsPage.imgButtonLinkToNewCase)) {
                Allure.step("New Case icon is not shown");
            } else {
                fail("New Case icon is shown");
            }
        } else {
            Element.enterText(CreateCasePage.inputCaseName, " Enter Case Name", caseName);
            Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", caseDescription);
            Element.select(CreateCasePage.dropdownTypeSubType, "Select Domain Id", typeSubType);
            Element.select(CreateCasePage.dropdownOrganizationUnit, "Select Organization Unit", organizationUnit);
            Element.click(CreateCasePage.buttonContinue, "Click Continue");
            Element.click(CreateCasePage.buttonSave, "Click Save");
            String headerText = Element.getText(CreateCasePage.headerText);
            String[] s2 = headerText.split(":");
            Constants.caseId = s2[2].replace(" ", "");
            Allure.step("Case Created Successfully");
        }
    }

    @When("^Update case details$")
    public void updateCaseDetails() {
        String caseName = "Name Updated " + System.currentTimeMillis();
        String caseDescription = "Case Description updated using automation script" + System.currentTimeMillis();
        String alternativeId = "TES" + System.currentTimeMillis();
        String dueDate = Get.getFutureDateOnly();
        String category = "Cheque";
        String subCategory = "Large volume of cheque transactions";
        String orgUnit = "United Kingdom";
        String type = "AML - Financial Markets";
        Element.enterText(CreateCasePage.inputCaseName1, "Case Name", caseName);
        Element.enterText(CreateCasePage.textAreaCaseDescription1, "Case Description", caseDescription);
        Element.enterText(CreateCasePage.inputAlternativeIdentifier, "Alternate ID", alternativeId);
        Element.enterText(CreateCasePage.inputDueDate, "Due Date", dueDate);
        Element.select(CreateCasePage.dropdownCategory, "Category", category);
        Element.select(CreateCasePage.dropdownSubCategory, "Sub Category", subCategory);
        Element.select(CreateCasePage.dropdownOrganizationUnit, "Org unit", orgUnit);
        Element.select(CreateCasePage.updatedCaseType, "Type", type);
        Element.click(CreateCasePage.buttonUpdateCaseDetails, "Update Case Details");
        String updatedCaseName = Element.getTextByValue(CreateCasePage.inputCaseName1);
        String updatedCaseDescription = Element.getText(CreateCasePage.textAreaCaseDescription1);
        String updatedAlternativeId = Element.getTextByValue(CreateCasePage.inputAlternativeIdentifier);
        String updatedDueDate = Element.getTextByValue(CreateCasePage.inputDueDate);
        String updatedCategory = Element.getSelectedDropdownValue(CreateCasePage.dropdownCategory);
        String updatedSubCategory = Element.getSelectedDropdownValue(CreateCasePage.dropdownSubCategory);
        String updatedOrgUnit = Element.getSelectedDropdownValue(CreateCasePage.dropdownOrganizationUnit);
        String updatedCaseType = Element.getSelectedDropdownValue(CreateCasePage.updatedCaseType);
        if (caseName.equals(updatedCaseName) && caseDescription.equals(updatedCaseDescription)
                && alternativeId.equals(updatedAlternativeId) && dueDate.equals(updatedDueDate)
                && category.equals(updatedCategory) && subCategory.equals(updatedSubCategory)
                && orgUnit.equals(updatedOrgUnit)) {
            Allure.step("Case Details updated successfully");
        } else {
            fail("Case Details not updated");
        }
    }

    @When("^Verify case creation$")
    public void verifyCaseCreation() {
        Element.verifyText(CreateCasePage.labelSuccessMessage, "Verify Caee creation",
                "CFG-20009 - Workflow action completed.");
        String headerText = Element.getText(CreateCasePage.headerText);
        String[] s1 = headerText.split(":");
        Constants.caseId = s1[2].replace(" ", "");
    }

    @When("^Navigate to content -> disclosures$")
    public void navigateToContentDisclosures() {
        Element.click(AllCasesPage.tableColumnCaseId, "Case ID");
        Element.javaScriptClick(AllCasesPage.imgButtonContentDropdown, "Contents");
        if (Element.isDisplayed(AllCasesPage.linkEditDisclosure)) {
            Element.click(AllCasesPage.linkEditDisclosure, "Edit");
        } else {
            Element.click(AllCasesPage.listDropdownDisclosure, "Disclosure form Content list");
        }
    }

    @When("^Click on edit in disclosures$")
    public void clickOnEditInDisclosures() {
        Element.click(AllCasesPage.linkEditDisclosure, "Edit");
    }

    @When("^Navigate to content -> attached files$")
    public static void navigateToContentAttachedFiles() {
        Element.scrolldown();
        Element.click(AllCasesPage.tableColumnCaseId, "Case ID");
        Element.click(AllCasesPage.imgButtonContentDropdown, "Content");
        Element.click(AllCasesPage.linkAttachedFilesTab, "Attached Files Tab");
    }

    @When("^Navigate to entities -> accounts$")
    public void navigateToEntitiesAccounts() {
        Element.mouseOver(AllCasesPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllCasesPage.listDropdownAccounts, "Accounts form Entities list");
    }

    @When("^Navigate to entities -> transactions$")
    public void navigateToEntitiesTransactions() {
        Element.mouseOver(AllCasesPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllCasesPage.listDropdownTransactions, "Transactions form Entities list");
    }

    @When("^Navigate to content -> disclosures and validate table columns$")
    public void navigateToContentDisclosuresAndValidateTableColumns() {
        Element.click(AllCasesPage.tableColumnCaseId, "Case ID");
        Element.mouseOver(AllCasesPage.imgButtonContentDropdown, "Contents");
        Element.click(AllCasesPage.listDropdownDisclosure, "Disclosure form Content list");
        Element.verifyText(AllCasesPage.tableHeaderDisclosureId, "Disclosure ID", "Disclosure ID");
        Element.verifyText(AllCasesPage.tableHeaderDisclosureDateCreated, "Date Created", "Date Created");
        Element.verifyText(AllCasesPage.tableHeaderDisclosureCreatedBy, "Created By", "Created By");
        Element.verifyText(AllCasesPage.tableHeaderDisclosureDateLastUpdated, "Date Last Updated",
                "Date Last Updated");
        Element.verifyText(AllCasesPage.tableHeaderDisclosureLastUpdatedBy, "Last Updated By", "Last Updated By");
        Element.verifyText(AllCasesPage.tableHeaderDisclosureStatus, "Disclosure Status", "Disclosure Status");
        Element.verifyText(AllCasesPage.tableHeaderDisclosureEFileId, "E-File ID", "E-File ID");
        Element.verifyText(AllCasesPage.tableHeaderDisclosureUrn, "URN", "URN");
        Element.verifyText(AllCasesPage.tableHeaderDisclosureAssignedTo, "Assigned To", "Assigned To");
        Element.verifyText(AllCasesPage.tableHeaderDisclosureFilingType, "Filing Type", "Filing Type");
        Element.verifyText(AllCasesPage.tableHeaderDisclosureSarType, "SAR Type", "SAR Type");
        Element.verifyText(AllCasesPage.tableHeaderDisclosureAction, "Action", "Action");
        Element.verifyText(AllCasesPage.tableHeaderDisclosureView, "View", "View");
    }

    @When("^Create case from home page$")
    public void createCaseFromHomePage() throws InterruptedException {
        Element.click(CreateCasePage.buttonCreateCaseHomePage, "Quick Create Case");
        verifyMandatoryFieldsAndCreateCase("Automation Case Name", "Automation Case Description", "United Kingdom",
                "AML - Suspicious Activity", "CFG-20009 - Workflow action completed.");
    }

    @Then("^Quick create case from home page$")
    public void quickCreateCaseFromHomePage() {
        Element.mouseOverForMenu(CreateCasePage.buttonQuickCreateCaseHomePage, "Quick Create Case Icon");
        Element.javaScriptClick(CreateCasePage.buttonQuickCreateManualSarCase, "Quick Create Case");
        String caseType = Element.getText(CreateCasePage.labelTypeSubType);
        if (caseType.equals("AML - Manual SAR")) {
            Allure.step("The Case has been created successfully");
        } else {
            fail("The Case has not been created successfully");
        }
    }

    @Then("^Navigate to content -> email$")
    public static void navigateToContentEmail() {
        Element.javaScriptClick(AllCasesPage.imgButtonContentDropdown, "Content");
        Element.click(AllCasesPage.listDropdownEmail, "Email from Content List");
        Element.click(AllCasesPage.linkEmailTab, "Email Tab");
    }

    @Then("^Create case test data \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public static void createCaseTestData(String caseName, String caseDescription, String organizationUnit,
                                          String typeSubType, String alternativeIdentifier, String category, String subCategory, String bureau,
                                          String successMessage) {
        Element.enterText(CreateCasePage.inputCaseName, "Enter Case Name", caseName);
        Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", caseDescription);
        Element.select(CreateCasePage.dropdownTypeSubType, "Select Domain Id", typeSubType);
        Element.select(CreateCasePage.dropdownOrganizationUnit, "Select Organization Unit", organizationUnit);
        Element.enterText(CreateCasePage.inputAlternativeIdentifier, "Alternative Identifier", alternativeIdentifier);
        Element.click(CreateCasePage.buttonContinue, "Click Continue");
        Element.verifyText(CreateCasePage.labelWorkflowStepCount, "Verify Work Flow Step", "Workflow step 2 of 2");
        Element.select(CreateCasePage.dropdownCategory, "Select Category", category);
        Element.select(CreateCasePage.dropdownSubCategory, "Select Sub Category", subCategory);
        Element.select(CreateCasePage.dropdownBureau, "Bureau", bureau);
        Element.click(CreateCasePage.buttonSave, "Click Save");
        String headerText = Element.getText(CreateCasePage.headerText);
        String[] s2 = headerText.split(":");
        Constants.caseId = s2[2].replace(" ", "");
        Element.verifyText(CreateCasePage.labelSuccessMessage, "Verify Success Message", successMessage);
        Allure.step("Case Created Successfully");
    }

    @When("^Create case \"([^\"]*)\" and \"([^\"]*)\"$")
    public void createCaseAnd(String typeSubType, String consent) throws Throwable {
        Element.enterText(CreateCasePage.inputCaseName, " Enter Case Name", "Test");
        Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", "Automation case");
        Element.select(CreateCasePage.dropdownTypeSubType, "Select Domain Id", typeSubType);
        Element.click(CreateCasePage.buttonContinue, "Click Continue");
        Element.select(CreateCasePage.dropdownConsent, "Consent Type", consent);
        Element.click(CreateCasePage.buttonSave, "Click Save");
        String headerText = Element.getText(CreateCasePage.headerText);
        String[] s2 = headerText.split(":");
        Constants.caseId = s2[2].replace(" ", "");
    }

    @When("^Link counterparty to case \"([^\"]*)\"$")
    public void linkCounterpartyToCase(String counterpartyName) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllCasesPage.linkCounterparties, "Other counter Parties");
        Element.click(AllCasesPage.linkCaseCounterparty, "Link case counterparty");
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Element.enterText(AssociatedPartiesPage.typeCounterpartyName, "Counter Party Name", counterpartyName);
        Element.click(AssociatedPartiesPage.buttonSearch, "Search");
        String text = Element.getText(AssociatedPartiesPage.selectTableCounter1);
        Element.click(AssociatedPartiesPage.selectTableCounter1, "Associated_PartyName");
        if (Constants.mainSubject.equals("")) {
            if (text.contains("Select")) {
                Constants.mainSubject = text.split(":")[1];
            } else {
                Constants.mainSubject = text;
            }
        }
        Thread.sleep(10000);
    }

    @When("^Create case for selected customer \"([^\"]*)\",\"([^\"]*)\"$")
    public void createCaseForSelectedCustomer(String typeSubType, String consent) throws Throwable {
        Element.javaScriptClick(CreateCasePage.imgCreateCaseOnCustomer, "Case");
        Element.enterText(CreateCasePage.inputCaseName, " Enter Case Name", "Test");
        Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", "Automation case");
        Element.select(CreateCasePage.dropdownTypeSubType, "Select Domain Id", typeSubType);
        Element.click(CreateCasePage.buttonContinue, "Click Continue");
        Element.select(CreateCasePage.dropdownConsent, "Consent Type", consent);
        Element.click(CreateCasePage.buttonSave, "Click Save");
    }

    @Then("^Key action update consent \"([^\"]*)\"$")
    public void keyActionUpdateConsent(String successMessage) throws Throwable {
        Element.javaScriptClick(driver.findElement(
                By.xpath("//span[text()='Update Consent']")), "Consent");
        Element.enterText(driver.findElement(
                By.xpath("//textarea[@name='COMMENT']")), "Comment", "Test");
        Element.click(AllDisclosuresPage.buttonSave, "Save");
        Element.verifyText(AllDisclosuresPage.labelErrorMsg, "SuccessMessage", successMessage);
    }

    @When("^Link counterparty to new case \"([^\"]*)\",\\\"([^\\\"]*)\\\"$")
    public void linkCounterpartyToNewCase(String typeSubType, String consent) throws Throwable {
        Element.click(CounterpartiesPage.tableColumnCheckbox, "First Counterparty");
        Constants.counterparties = Element.getText(CounterpartiesPage.tableCellName);
        Element.click(CounterpartiesPage.imgCreateCaseOnAssociatedCp, "create new Case");
        Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", "Link CP to New Case");
        Element.select(CreateCasePage.dropdownTypeSubType, "Select Domain Id", typeSubType);
        Element.click(CreateCasePage.buttonContinue, "Click Continue");
        Element.select(CreateCasePage.dropdownConsent, "Consent Type", consent);
        Element.click(CreateCasePage.buttonSave, "Click Save");
    }

    @Then("^Verify customer management category dropdown values$")
    public void verifyCustomerManagementCategoryDropdownValues() throws Throwable {
        List<WebElement> options = driver.findElements(By.xpath("//select[@name='CUSTOMER_MANAGEMENT_CATEGORY']//option"));
        List<String> expectedValues = Arrays.asList(" ","Ad-hoch referral","Adverse Media","Business Banking referral",
                "Business through Personal","CPO referral","Commercial Referral","GFIU referral",
                "Multiple Instance of Concern (MIOC)","Sanctions","Single instance of concern.");
        for (WebElement option : options) {
            String optionText = option.getText();
            boolean isOptionExpected = false;
            for (String expectedValue : expectedValues) {
                if (optionText.equals(expectedValue)) {
                    isOptionExpected = true;
                    break;
                }
            }
            if (!isOptionExpected) {
                throw new Exception("Unexpected dropdown value encountered: " + optionText);
            }
        }
    }

    @When("^Create case from Alert search results \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createCaseFromAlertSearchResults(String caseName, String caseDescription,
                                                 String organizationUnit, String typeSubType, String successMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.scrolldown();
        Element.click(CreateCasePage.selectAlertCheckBox, "selectAlertCheckBox");
        Element.click(CreateCasePage.createCaseFromSelCus, "createCaseFromSelCus");
        Element.waitFor(1000);
        Element.click(CreateCasePage.buttonSave, "buttonSave");
        Element.waitFor(1000);
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,organizationUnit,typeSubType,successMessage);
    }

    @When("^Create case from AML Alerts tab \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createCaseFromAMLAlertsTab(String caseName, String caseDescription,
                                           String organizationUnit, String typeSubType, String successMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.scrolldown();
        Element.click(CreateCasePage.openAmlAlertsTab, "OpenAMLAlertTab");
        Element.click(CreateCasePage.selectAlertCheckBox, "selectAlertCheckBox");
        Element.click(CreateCasePage.createCaseFromSelCus, "createCaseFromSelCus");
        Element.waitFor(1000);
        Element.click(CreateCasePage.buttonSave, "buttonSave");
        Element.waitFor(1000);
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,organizationUnit,typeSubType,successMessage);
    }

    @Then("^Verify error message when trying to create case \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifyErrorMessageWhenTryingToCreateCase(String caseName, String caseDescription, String typeSubType, String organizationUnit) {
        Element.waitFor(1000);
        Element.scrolldown();
        Element.click(CreateCasePage.selectAlertCheckBox, "selectAlertCheckBox");
        Element.click(CreateCasePage.createCaseFromSelCus, "createCaseFromSelCus");
        Element.waitFor(1000);
        Element.click(CreateCasePage.buttonSave, "buttonSave");
        Element.waitFor(1000);
        Element.enterText(CreateCasePage.inputCaseName, " Enter Case Name", caseName);
        Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", caseDescription);
        Element.select(CreateCasePage.dropdownTypeSubType, "Select Domain Id", typeSubType);
        Element.select(CreateCasePage.dropdownOrganizationUnit, "Select Organization Unit", organizationUnit);
        Element.click(CreateCasePage.buttonContinue, "Click Continue");
        Element.waitFor(1000);
        Element.click(CreateCasePage.buttonSave, "buttonSave");
        if (Element.isDisplayed(CreateCasePage.warningMessage)) {
            Allure.step("warning displayed as expected");
        } else {
            fail("warning not displayed");
        }
    }

    @Then("^Verify mandatory fields and create consent case \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public static void verifyMandatoryFieldsAndCreateConsentCase(String caseName, String caseDescription,
                                                                 String organizationUnit, String typeSubType, String successMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("QualityCheckingUK")) {
            if (!Element.isDisplayed(TransactionsPage.imgButtonLinkToNewCase)) {
                Allure.step("New Case icon is not shown");
            } else {
                fail("New Case icon is shown");
            }
        } else {
            Element.enterText(CreateCasePage.inputCaseName, " Enter Case Name", caseName);
            Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", caseDescription);
            Element.select(CreateCasePage.dropdownTypeSubType, "Select Domain Id", typeSubType);
            Element.select(CreateCasePage.dropdownOrganizationUnit, "Select Organization Unit", organizationUnit);
            Element.click(CreateCasePage.buttonContinue, "Click Continue");
            Element.select(CreateCasePage.dropdownConsent, "Consent Type", "Consent");
            Element.click(CreateCasePage.buttonSave, "Click Save");
            String headerText = Element.getText(CreateCasePage.headerText);
            String[] s2 = headerText.split(":");
            Constants.caseId = s2[2].replace(" ", "");
            Allure.step("Case Created Successfully");
        }
    }

    @When("^Verify warning message while creating FM case \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifyWarningMessageWhileCreatingFmCase(String caseName, String caseDescription,
            String organizationUnit, String typeSubType) throws InterruptedException {
        Element.waitFor(1000);
        Element.scrolldown();
        Element.click(CreateCasePage.selectAlertCheckBox, "selectAlertCheckBox");
        Element.click(CreateCasePage.createCaseFromSelCus, "createCaseFromSelCus");
        Element.waitFor(1000);
        Element.click(CreateCasePage.buttonSave, "buttonSave");
        Element.waitFor(1000);
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.createCaseWithoutVerification(caseName,caseDescription,organizationUnit,typeSubType);
        Element.isDisplayed(CreateCasePage.warningMessage);
    }

    @Then("^Create case without verification \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public static void createCaseWithoutVerification(String caseName, String caseDescription,
                                               String organizationUnit, String typeSubType) throws InterruptedException {
        Element.enterText(CreateCasePage.inputCaseName, " Enter Case Name", caseName);
        Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", caseDescription);
        Element.select(CreateCasePage.dropdownTypeSubType, "Select Domain Id", typeSubType);
        Element.select(CreateCasePage.dropdownOrganizationUnit, "Select Organization Unit", organizationUnit);
        Element.click(CreateCasePage.buttonContinue, "Click Continue");
        Element.click(CreateCasePage.buttonSave, "Click Save");
    }
}