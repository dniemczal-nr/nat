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

    public static String CaseID;

    @Then("^VerifyMandatoryFieldsAndCreateCase \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public static void verifyMandatoryFieldsAndCreateCase(String caseName, String caseDescription,
                                                          String organizationUnit, String TypeSubType, String SuccessMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("QualityCheckingUK")) {
            if (!Element.isDisplayed(TransactionsPage.imgbutton_Link_to_new_case)) {
                Allure.step("New Case icon is not shown");
                // CRAFT_Report.LogInfo("Verify the New Case icon", "New Case icon is not shown
                // for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("New Case icon is shown");
                // CRAFT_Report.LogInfo("Verify the New Case icon", "New Case icon is shown for
                // "+Constants.CurrentUserRole, Status.FAIL);
            }
        } else {

            Element.enterText(CreateCasePage.inputCaseName, " Enter Case Name", caseName);
            Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", caseDescription);
            Element.select(CreateCasePage.dropdownTypeSubType, "Select Domain Id", TypeSubType);
            Element.select(CreateCasePage.dropdown_orgnization_unit, "Select Organization Unit", organizationUnit);
            Element.click(CreateCasePage.buttonContinue, "Click Continue");

            // Element.select(CreateCasePage.ddn_consent, "Consent Type", consent);
            Element.click(CreateCasePage.buttonSave, "Click Save");
            String headerText = Element.getText(CreateCasePage.headerText);
            String[] s2 = headerText.split(":");
            Constants.caseId = s2[2].replace(" ", "");
            System.out.println(Constants.caseId);
            //Element.verifyText(CreateCasePage.label_sucess_message, "Verify Success Message", SuccessMessage);
            Allure.step("Case Created Successfully");
        }

    }

    @When("^UpdateCaseDetails$")
    public void updateCaseDetails() {
        String caseName = "Name Updated " + System.currentTimeMillis();
        String caseDescription = "Case Discription updated using automation script" + System.currentTimeMillis();
        String alertnamteId = "TES" + System.currentTimeMillis();
        String dueDate = Get.getFutureDateOnly();
        //String risk="High";
        String category = "Cheque";
        String subCategory = "Large volume of cheque transactions";
        String orgUnit = "United Kingdom";
        String type = "AML - Financial Markets";
        Element.enterText(CreateCasePage.input_case_name1, "Case Name", caseName);
        Element.enterText(CreateCasePage.textAreaCaseDescription1, "Case Discription", caseDescription);
        Element.enterText(CreateCasePage.input_Alternative_Identifier, "Alternate ID", alertnamteId);
        Element.enterText(CreateCasePage.inputDueDate, "Due Date", dueDate);
        //Element.select(CreateCasePage.dropdown_CASE_RISK, "Case Risk", risk);
        Element.select(CreateCasePage.dropdown_Category, "Category", category);
        Element.select(CreateCasePage.dropdown_Sub_Category, "Sub Category", subCategory);
        Element.select(CreateCasePage.dropdown_orgnization_unit, "Org unit", orgUnit);
        Element.select(CreateCasePage.updatedCaseType, "Type", type);
        Element.click(CreateCasePage.buttonUpdateCaseDetails, "Update Case Details");

        String updatedCaseName = Element.getTextByValue(CreateCasePage.input_case_name1);
        String updatedCaseDescription = Element.getText(CreateCasePage.textAreaCaseDescription1);
        String updatedAlertnameId = Element.getTextByValue(CreateCasePage.input_Alternative_Identifier);
        String updatedDueDate = Element.getTextByValue(CreateCasePage.inputDueDate);

        // String
        // updated_Risk=Element.getSelectedDropdownValue(CreateCasePage.dropdown_CASE_RISK);
        String updatedCategory = Element.getSelectedDropdownValue(CreateCasePage.dropdown_Category);
        String updatedSubCategory = Element.getSelectedDropdownValue(CreateCasePage.dropdown_Sub_Category);
        String updatedOrgUnit = Element.getSelectedDropdownValue(CreateCasePage.dropdown_orgnization_unit);
        String updatedCaseType = Element.getSelectedDropdownValue(CreateCasePage.updatedCaseType);
        if (caseName.equals(updatedCaseName) && caseDescription.equals(updatedCaseDescription)
                && alertnamteId.equals(updatedAlertnameId) && dueDate.equals(updatedDueDate)
                && category.equals(updatedCategory) && subCategory.equals(updatedSubCategory)
                && orgUnit.equals(updatedOrgUnit)) {

            Allure.step("Case Details updated successfully");
            // CRAFT_Report.LogInfo("Verify case updation", "Case Details updated
            // successfully", Status.PASS);
        } else {
            System.out.println(caseName + ":" + updatedCaseName);
            System.out.println(caseDescription + ":" + updatedCaseDescription);
            System.out.println(alertnamteId + ":" + updatedAlertnameId);
            System.out.println(dueDate + ":" + updatedDueDate);
            // System.out.println(risk+":"+updated_Risk);
            System.out.println(category + ":" + updatedCategory);
            System.out.println(subCategory + ":" + updatedSubCategory);

            fail("Case Details not updated");
            // CRAFT_Report.LogInfo("Verify case updation", "Case Details not updated ",
            // Status.FAIL);
        }

    }

    @When("^VerifyCaseCreation$")
    public void verifyCaseCreation() {
        Element.verifyText(CreateCasePage.labelSuccessMessage, "Verify Caee creation",
                "CFG-20009 - Workflow action completed.");
        String headerText = Element.getText(CreateCasePage.headerText);
        String[] s1 = headerText.split(":");
        Constants.caseId = s1[2].replace(" ", "");
    }

    @When("^NavigateToContentsDisclosures$")
    public void navigateToContentsDisclosures() {
        Element.click(AllCasesPage.tableColumnCaseId, "Case ID");
        /*
         * Actions action=new Actions(driver); WebElement
         * collapsible_btn=driver.findElement(AllCasesPage.imgbutton_Content_Dropdown);
         * action.moveToElement(collapsible_btn).build().perform();
         */
        // Element.click(AllCasesPage.imgbutton_Content_Dropdown, "Contents");
        // //commented by BAE
        Element.javaScriptClick(AllCasesPage.imgButtonContentDropdown, "Contents"); // added by BAE
        // Element.click(AllCasesPage.listdropdown_Disclosure, "Disclosure form Content
        // list");
        if (Element.isDisplayed(AllCasesPage.link_EditDisclosure)) {
            Element.click(AllCasesPage.link_EditDisclosure, "Edit");
        } else {
            Element.click(AllCasesPage.listdropdown_Disclosure, "Disclosure form Content list");
        }

    }

    @When("^ClickonEditinDisclosures$")
    public void clickonEditinDisclosures() {
        Element.click(AllCasesPage.link_EditDisclosure, "Edit");
    }

    @When("^NavigateToContentsAttachedFiles$")
    public static void navigateToContentsAttachedFiles() {
        Element.scrolldown();
        Element.click(AllCasesPage.tableColumnCaseId, "Case ID");
        Element.click(AllCasesPage.imgButtonContentDropdown, "Content");
        // Element.click(AllCasesPage.listdropdown_Attached_Files, "Attached Files form
        // Content list");
        Element.click(AllCasesPage.link_Attached_Files_Tab, "Attached Files Tab");
    }

    @When("^NavigateToEntityAccounts$")
    public void navigateToEntityAccounts() {
        /*
         * Actions action=new Actions(driver); WebElement
         * collapsible_btn=driver.findElement(AllCasesPage.imgbutton_Entities_Dropdown);
         * action.moveToElement(collapsible_btn).build().perform();
         */
        Element.mouseOver(AllCasesPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllCasesPage.listDropdownAccounts, "Accounts form Entities list");
    }

    @When("^NavigateToEntityTransactions$")
    public void navigateToEntityTransactions() {
        /*
         * Actions action=new Actions(driver); WebElement
         * collapsible_btn=driver.findElement(AllCasesPage.imgbutton_Entities_Dropdown);
         * action.moveToElement(collapsible_btn).build().perform();
         */
        Element.mouseOver(AllCasesPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllCasesPage.listDropdownTransactions, "Transactions form Entities list");
    }

    @When("^NavigateToContentsDisclosuresAndValidateTableColumns$")
    public void navigateToContentsDisclosuresAndValidateTableColumns() {
        Element.click(AllCasesPage.tableColumnCaseId, "Case ID");
        /*
         * Actions action=new Actions(driver); WebElement
         * collapsible_btn=driver.findElement(AllCasesPage.imgbutton_Content_Dropdown);
         * action.moveToElement(collapsible_btn).build().perform();
         */
        Element.mouseOver(AllCasesPage.imgButtonContentDropdown, "Contents");
        Element.click(AllCasesPage.listdropdown_Disclosure, "Disclosure form Content list");
        Element.verifyText(AllCasesPage.table_header_Disclosure_ID, "Disclosure ID", "Disclosure ID");
        Element.verifyText(AllCasesPage.table_header_Disclosure_DateCreated, "Date Created", "Date Created");
        Element.verifyText(AllCasesPage.table_header_Disclosure_CreatedBy, "Created By", "Created By");
        Element.verifyText(AllCasesPage.table_header_Disclosure_DateLastUpdated, "Date Last Updated",
                "Date Last Updated");
        Element.verifyText(AllCasesPage.table_header_Disclosure_LastUpdatedBy, "Last Updated By", "Last Updated By");
        Element.verifyText(AllCasesPage.table_header_Disclosure_Status, "Disclosure Status", "Disclosure Status");
        Element.verifyText(AllCasesPage.table_header_Disclosure_EFile_ID, "E-File ID", "E-File ID");
        Element.verifyText(AllCasesPage.table_header_Disclosure_URN, "URN", "URN");
        Element.verifyText(AllCasesPage.table_header_Disclosure_AssignedTo, "Assigned To", "Assigned To");
        Element.verifyText(AllCasesPage.table_header_Disclosure_FilingType, "Filing Type", "Filing Type");
        Element.verifyText(AllCasesPage.table_header_Disclosure_SAR_Type, "SAR Type", "SAR Type");
        Element.verifyText(AllCasesPage.table_header_Disclosure_Action, "Action", "Action");
        Element.verifyText(AllCasesPage.table_header_Disclosure_View, "View", "View");
    }

    @When("^CreateCaseFromHomePage$")
    public void createCaseFromHomePage() throws InterruptedException {
        Element.click(CreateCasePage.btn_CreateCaseHomePage, "Quick Create Case");
        verifyMandatoryFieldsAndCreateCase("Automation Case Name", "Automation Case Description", "United Kingdom",
                "AML - Suspicious Activity", "CFG-20009 - Workflow action completed.");
    }

    @Then("^QuickCreateCaseFromHomePage$")
    public void quickCreateCaseFromHomePage() {
        Element.mouseOverForMenu(CreateCasePage.btn_QuickCreateCaseHomePage, "Quick Create Case Icon");
        Element.javaScriptClick(CreateCasePage.btn_QuickCreateManualSARCase, "Quick Create Case"); // modified by BAE
        String caseType = Element.getText(CreateCasePage.labelTypeSubType);
        if (caseType.equals("AML - Manual SAR")) {

            Allure.step("The Case has been created successfully");
            // CRAFT_Report.LogInfo("Quick Create Manual SAR Case From Home Page", "The Case
            // has bee created successfully", Status.PASS);
        } else {

            fail("The Case has not been created successfully");
            // CRAFT_Report.LogInfo("Quick Create Manual SAR Case From Home Page", "The Case
            // has not been created successfully", Status.FAIL);
        }
    }

    @Then("^NavigateToContentsEmail$")
    public static void navigateToContentsEmail() {
        //Element.click(AllCasesPage.table_colum_Case_ID, "Case ID");
        // Element.click(AllCasesPage.imgbutton_Content_Dropdown, "Content");
        // //commented by BAE
        Element.javaScriptClick(AllCasesPage.imgButtonContentDropdown, "Content"); // added by BAE
        Element.click(AllCasesPage.listdropdown_Email, "Email from Content List");
        Element.click(AllCasesPage.link_Email_Tab, "Email Tab");
    }

    //New Function added by BAE for creating multiple cases with alternate identifier & additional details
    @Then("^CreateCaseTestData \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public static void createCaseTestData(String caseName, String caseDescription, String organizationUnit,
                                          String TypeSubType, String AlternativeIdentifier, String Category, String SubCategory, String Bureau,
                                          String SuccessMessage) {
        Element.enterText(CreateCasePage.inputCaseName, "Enter Case Name", caseName);
        Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", caseDescription);
        Element.select(CreateCasePage.dropdownTypeSubType, "Select Domain Id", TypeSubType);
        Element.select(CreateCasePage.dropdown_orgnization_unit, "Select Organization Unit", organizationUnit);
        Element.enterText(CreateCasePage.input_Alternative_Identifier, "Alternative Identifier", AlternativeIdentifier);
        Element.click(CreateCasePage.buttonContinue, "Click Continue");
        Element.verifyText(CreateCasePage.label_WorkFlow_Step_Count, "Verify Work Flow Step", "Workflow step 2 of 2");
        Element.select(CreateCasePage.dropdown_Category, "Select Category", Category);
        Element.select(CreateCasePage.dropdown_Sub_Category, "Select Sub Category", SubCategory);
        Element.select(CreateCasePage.dropdown_Bureau, "Bureau", Bureau);
        Element.click(CreateCasePage.buttonSave, "Click Save");

        String headerText = Element.getText(CreateCasePage.headerText);
        String[] s2 = headerText.split(":");
        Constants.caseId = s2[2].replace(" ", "");
        Element.verifyText(CreateCasePage.labelSuccessMessage, "Verify Success Message", SuccessMessage);
        Allure.step("Case Created Successfully");

    }

    //---------------------------->NCA Changes    Updated by BAE
    @When("^Create case \"([^\"]*)\" and \"([^\"]*)\"$")
    public void createCaseAnd(String TypeSubType, String Consent) throws Throwable {
        Element.enterText(CreateCasePage.inputCaseName, " Enter Case Name", "Test");
        Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", "Automation case");
        Element.select(CreateCasePage.dropdownTypeSubType, "Select Domain Id", TypeSubType);
        // Element.select(CreateCasePage.dropdown_orgnization_unit, "Select Organization
        // Unit", organizationUnit);
        Element.click(CreateCasePage.buttonContinue, "Click Continue");

        Element.select(CreateCasePage.dropdownConsent, "Consent Type", Consent);
        Element.click(CreateCasePage.buttonSave, "Click Save");
        String headerText = Element.getText(CreateCasePage.headerText);
        String[] s2 = headerText.split(":");
        Constants.caseId = s2[2].replace(" ", "");

    }

    @When("^LinkCounterPartyToCase \"([^\"]*)\"$")
    public void linkcounterpartytocase(String CounterPartyName) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllCasesPage.link_CounterParties, "Other counter Parties");
        Element.click(AllCasesPage.linkcase_counterparty, "Linkcase counterParty");
        Element.click(AssociatedPartiesPage.buttonClear, "Clear");
        Element.enterText(AssociatedPartiesPage.typeCounterpartyName, "Counter Party Name", CounterPartyName);
        Element.click(AssociatedPartiesPage.buttonSearch, "Search");
        String text = Element.getText(AssociatedPartiesPage.selectTableCounter1);
        Element.click(AssociatedPartiesPage.selectTableCounter1, "Associated_PartyName");
        if (Constants.mainSubject.equals("")) {
            System.out.println(text);
            if (text.contains("Select")) {
                Constants.mainSubject = text.split(":")[1];
                System.out.println(Constants.mainSubject);

            } else {
                Constants.mainSubject = text;
            }
        }
        Thread.sleep(10000);
    }

    @When("^Create case from selected Customer\"([^\"]*)\",\"([^\"]*)\"$")
    public void createCaseFromSelectedCustomer(String TypeSubType, String Consent) throws Throwable {
        Element.javaScriptClick(CreateCasePage.img_CreateCaseOnCustomer, "Case");
        Element.enterText(CreateCasePage.inputCaseName, " Enter Case Name", "Test");
        Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", "Automation case");
        Element.select(CreateCasePage.dropdownTypeSubType, "Select Domain Id", TypeSubType);
        //Element.select(CreateCasePage.dropdown_orgnization_unit, "Select Organization Unit", organizationUnit);
        Element.click(CreateCasePage.buttonContinue, "Click Continue");

        Element.select(CreateCasePage.dropdownConsent, "Consent Type", Consent);
        Element.click(CreateCasePage.buttonSave, "Click Save");

    }

    @Then("^KeyActionUpdateConsent \"([^\"]*)\"$")
    public void keyactionupdateconsent(String arg1) throws Throwable {
        Element.javaScriptClick((WebElement) By.xpath("//span[text()='Update Consent']"), "Consent");
        Element.enterText((WebElement) By.xpath("//textarea[@name='COMMENT']"), "Comment", "Test");
        Element.click(AllDisclosuresPage.save2, "Save");
        Element.verifyText(AllDisclosuresPage.labelErrorMsg, "SuccessMessage", arg1);
    }

    @When("^link CP to New Case \"([^\"]*)\",\\\"([^\\\"]*)\\\"$")
    public void linkCPToNewCase(String TypeSubType, String consent) throws Throwable {
        Element.click(CounterPartiesPage.table_column_checkBox, "First CounterParty");
        Constants.CounterParties = Element.getText(CounterPartiesPage.tablecell_Name);
        Element.click(CounterPartiesPage.img_createCaseOnAssociatedCP, "create new Case");
        Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", "Link CP to New Case");
        Element.select(CreateCasePage.dropdownTypeSubType, "Select Domain Id", TypeSubType);
        Element.click(CreateCasePage.buttonContinue, "Click Continue");
        Element.select(CreateCasePage.dropdownConsent, "Consent Type", consent);

        Element.click(CreateCasePage.buttonSave, "Click Save");

    }

    @Then("^verify CustomerManagementCategory dropdown values$")
    public void verifyCustomerManagementCategoryDropdownValues() throws Throwable {
        List<WebElement> options = driver.findElements(By.xpath("//select[@name='CUSTOMER_MANAGEMENT_CATEGORY']//option"));
        List<String> expectedValues = Arrays.asList(" ", "Ad-hoch referral", "Adverse Media", "Business Banking referral",
                "Business through Personal", "CPO referral", "Commercial Referral", "GFIU referral",
                "Multiple Instance of Concern (MIOC)", "Sanctions", "Single instance of concern.");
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
                System.out.println("Dropdown value not as expected: " + optionText);
                // You can choose to throw an exception or use other means of handling the error
            }
        }
    }

    @When("^CreateCaseFromAlertSearchResults \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createCaseFromAlertSearchResults(String caseName, String caseDescription,
                                                 String organizationUnit, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.scrolldown();
        Element.click(CreateCasePage.selectAlertCheckBox, "selectAlertCheckBox");
        Element.click(CreateCasePage.createCaseFromSelCus, "createCaseFromSelCus");
        Element.waitFor(1000);
        Element.click(CreateCasePage.buttonSave, "button_Save");
        Element.waitFor(1000);
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName, caseDescription, organizationUnit, TypeSubType, SuccessMessage);
    }

    @When("^CreateCaseFromAMLAlertsTab \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createCaseFromAMLAlertsTab(String caseName, String caseDescription,
                                           String organizationUnit, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.scrolldown();
        Element.click(CreateCasePage.openAMLAlertTab, "OpenAMLAlertTab");
        Element.click(CreateCasePage.selectAlertCheckBox, "selectAlertCheckBox");
        Element.click(CreateCasePage.createCaseFromSelCus, "createCaseFromSelCus");
        Element.waitFor(1000);
        Element.click(CreateCasePage.buttonSave, "button_Save");
        Element.waitFor(1000);
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName, caseDescription, organizationUnit, TypeSubType, SuccessMessage);
    }

    @Then("^VerifyTheErrorMessageWhenTryingToCreateCase \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifyTheErrorMessageWhenTryingToCreateCase(String caseName, String caseDescription, String TypeSubType, String organizationUnit) {
        Element.waitFor(1000);
        Element.scrolldown();
        Element.click(CreateCasePage.selectAlertCheckBox, "selectAlertCheckBox");
        Element.click(CreateCasePage.createCaseFromSelCus, "createCaseFromSelCus");
        Element.waitFor(1000);
        Element.click(CreateCasePage.buttonSave, "button_Save");
        Element.waitFor(1000);
        Element.enterText(CreateCasePage.inputCaseName, " Enter Case Name", caseName);
        Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", caseDescription);
        Element.select(CreateCasePage.dropdownTypeSubType, "Select Domain Id", TypeSubType);
        Element.select(CreateCasePage.dropdown_orgnization_unit, "Select Organization Unit", organizationUnit);
        Element.click(CreateCasePage.buttonContinue, "Click Continue");
        Element.waitFor(1000);
        Element.click(CreateCasePage.buttonSave, "button_Save");
        if (Element.isDisplayed(CreateCasePage.warningMessage)) {
            System.out.println("warning displayed as expected");
            Allure.step("warning displayed as expected");
        } else {
            System.out.println("warning not displayed");
            fail("warning not displayed");
        }
    }

    @Then("^VerifyMandatoryFieldsAndCreateConsentCase \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public static void verifyMandatoryFieldsAndCreateConsentCase(String caseName, String caseDescription,
                                                                 String organizationUnit, String TypeSubType, String SuccessMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("QualityCheckingUK")) {
            if (!Element.isDisplayed(TransactionsPage.imgbutton_Link_to_new_case)) {
                Allure.step("New Case icon is not shown");
            } else {
                fail("New Case icon is shown");
            }
        } else {
            Element.enterText(CreateCasePage.inputCaseName, " Enter Case Name", caseName);
            Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", caseDescription);
            Element.select(CreateCasePage.dropdownTypeSubType, "Select Domain Id", TypeSubType);
            Element.select(CreateCasePage.dropdown_orgnization_unit, "Select Organization Unit", organizationUnit);
            Element.click(CreateCasePage.buttonContinue, "Click Continue");
            Element.select(CreateCasePage.dropdownConsent, "Consent Type", "Consent");
            Element.click(CreateCasePage.buttonSave, "Click Save");
            String headerText = Element.getText(CreateCasePage.headerText);
            String[] s2 = headerText.split(":");
            Constants.caseId = s2[2].replace(" ", "");
            System.out.println("CaseID: " + Constants.caseId);
            //Element.verifyText(CreateCasePage.label_sucess_message, "Verify Success Message", SuccessMessage);
            Allure.step("Case Created Successfully");
        }

    }

    @When("^VerifyWarningMessageWhileCreatingFMCase \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifyWarningMessageWhileCreatingFMCase(String caseName, String caseDescription,
                                                        String organizationUnit, String TypeSubType) throws InterruptedException {
        Element.waitFor(1000);
        Element.scrolldown();
        Element.click(CreateCasePage.selectAlertCheckBox, "selectAlertCheckBox");
        Element.click(CreateCasePage.createCaseFromSelCus, "createCaseFromSelCus");
        Element.waitFor(1000);
        Element.click(CreateCasePage.buttonSave, "button_Save");
        Element.waitFor(1000);
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.createCaseWithoutVerify(caseName, caseDescription, organizationUnit, TypeSubType);
        Element.isDisplayed(CreateCasePage.warningMessage);
    }

    @Then("^createCaseWithoutVerify \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public static void createCaseWithoutVerify(String caseName, String caseDescription,
                                               String organizationUnit, String TypeSubType) throws InterruptedException {
        Element.enterText(CreateCasePage.inputCaseName, " Enter Case Name", caseName);
        Element.enterText(CreateCasePage.textAreaCaseDescription1, "Enter Case Description", caseDescription);
        Element.select(CreateCasePage.dropdownTypeSubType, "Select Domain Id", TypeSubType);
        Element.select(CreateCasePage.dropdown_orgnization_unit, "Select Organization Unit", organizationUnit);
        Element.click(CreateCasePage.buttonContinue, "Click Continue");
        Element.click(CreateCasePage.buttonSave, "Click Save");
    }
}
