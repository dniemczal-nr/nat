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
    public static void VerifyMandatoryFieldsAndCreateCase(String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType, String SuccessMessage) throws InterruptedException {
        if (Constants.CurrentUserRole.equals("QualityCheckingUK")) {
            if (!Element.IsDisplayed(TransactionsPage.imgbutton_Link_to_new_case)) {
                Allure.step("New Case icon is not shown");
                // CRAFT_Report.LogInfo("Verify the New Case icon", "New Case icon is not shown
                // for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("New Case icon is shown");
                // CRAFT_Report.LogInfo("Verify the New Case icon", "New Case icon is shown for
                // "+Constants.CurrentUserRole, Status.FAIL);
            }
        } else {

            Element.enterText(CreateCasePage.input_case_name, " Enter Case Name", CASE_NAME);
            Element.enterText(CreateCasePage.text_area_case_description1, "Enter Case Description", CASE_DESCRIPTION);
            Element.select(CreateCasePage.dropdown_type_subType, "Select Domain Id", TypeSubType);
            Element.select(CreateCasePage.dropdown_orgnization_unit, "Select Organization Unit", ORGANIZATION_UNIT);
            Element.click(CreateCasePage.button_Continue, "Click Continue");

            // Element.select(CreateCasePage.ddn_consent, "Consent Type", consent);
            Element.click(CreateCasePage.button_Save, "Click Save");
            String header_text = Element.getText(CreateCasePage.header_text);
            String[] s2 = header_text.split(":");
            Constants.case_ID = s2[2].replace(" ", "");
            System.out.println(Constants.case_ID);
//			Element.verifyText(CreateCasePage.label_sucess_message, "Verify Success Message", SuccessMessage);
            Allure.step("Case Created Successfully");
        }

    }

    @When("^UpdateCaseDetails$")
    public void UpdateCaseDetails() {
        String case_name = "Name Updated " + System.currentTimeMillis();
        String case_description = "Case Discription updated using automation script" + System.currentTimeMillis();
        String alertnamte_id = "TES" + System.currentTimeMillis();
        String due_date = Get.GetFutureDateOnly();
//		String risk="High";
        String category = "Cheque";
        String sub_category = "Large volume of cheque transactions";
        String org_unit = "United Kingdom";
        String type="AML - Financial Markets";
        Element.enterText(CreateCasePage.input_case_name1, "Case Name", case_name);
        Element.enterText(CreateCasePage.text_area_case_description1, "Case Discription", case_description);
        Element.enterText(CreateCasePage.input_Alternative_Identifier, "Alternate ID", alertnamte_id);
        Element.enterText(CreateCasePage.input_Due_Date, "Due Date", due_date);
//		Element.select(CreateCasePage.dropdown_CASE_RISK, "Case Risk", risk);
        Element.select(CreateCasePage.dropdown_Category, "Category", category);
        Element.select(CreateCasePage.dropdown_Sub_Category, "Sub Category", sub_category);
        Element.select(CreateCasePage.dropdown_orgnization_unit, "Org unit", org_unit);
        Element.select(CreateCasePage.updatedCaseType, "Type", type);
        Element.click(CreateCasePage.button_Update_Case_Details, "Update Case Details");

        String updated_case_name = Element.getTextByValue(CreateCasePage.input_case_name1);
        String updated_case_description = Element.getText(CreateCasePage.text_area_case_description1);
        String updated_alertname_id = Element.getTextByValue(CreateCasePage.input_Alternative_Identifier);
        String updated_due_date = Element.getTextByValue(CreateCasePage.input_Due_Date);

        // String
        // updated_Risk=Element.getSelectedDropdownValue(CreateCasePage.dropdown_CASE_RISK);
        String updated_Category = Element.getSelectedDropdownValue(CreateCasePage.dropdown_Category);
        String updated_Sub_Category = Element.getSelectedDropdownValue(CreateCasePage.dropdown_Sub_Category);
        String updated_Org_Unit = Element.getSelectedDropdownValue(CreateCasePage.dropdown_orgnization_unit);
        String updated_case_type = Element.getSelectedDropdownValue(CreateCasePage.updatedCaseType);
        if (case_name.equals(updated_case_name) && case_description.equals(updated_case_description)
                && alertnamte_id.equals(updated_alertname_id) && due_date.equals(updated_due_date)
                && category.equals(updated_Category) && sub_category.equals(updated_Sub_Category)
                && org_unit.equals(updated_Org_Unit)) {

            Allure.step("Case Details updated successfully");
            // CRAFT_Report.LogInfo("Verify case updation", "Case Details updated
            // successfully", Status.PASS);
        } else {
            System.out.println(case_name + ":" + updated_case_name);
            System.out.println(case_description + ":" + updated_case_description);
            System.out.println(alertnamte_id + ":" + updated_alertname_id);
            System.out.println(due_date + ":" + updated_due_date);
            // System.out.println(risk+":"+updated_Risk);
            System.out.println(category + ":" + updated_Category);
            System.out.println(sub_category + ":" + updated_Sub_Category);

            fail("Case Details not updated");
            // CRAFT_Report.LogInfo("Verify case updation", "Case Details not updated ",
            // Status.FAIL);
        }

    }

    @When("^VerifyCaseCreation$")
    public void VerifyCaseCreation() {
        Element.verifyText(CreateCasePage.label_sucess_message, "Verify Caee creation",
                "CFG-20009 - Workflow action completed.");
        String header_text = Element.getText(CreateCasePage.header_text);
        String[] s1 = header_text.split(":");
        Constants.case_ID = s1[2].replace(" ", "");
    }

    @When("^NavigateToContentsDisclosures$")
    public void NavigateToContentsDisclosures() {
        Element.click(AllCasesPage.table_colum_Case_ID, "Case ID");
        /*
         * Actions action=new Actions(driver); WebElement
         * collapsible_btn=driver.findElement(AllCasesPage.imgbutton_Content_Dropdown);
         * action.moveToElement(collapsible_btn).build().perform();
         */
        // Element.click(AllCasesPage.imgbutton_Content_Dropdown, "Contents");
        // //commented by BAE
        Element.javaScriptClick(AllCasesPage.imgbutton_Content_Dropdown, "Contents"); // added by BAE
        // Element.click(AllCasesPage.listdropdown_Disclosure, "Disclosure form Content
        // list");
        if(Element.IsDisplayed(AllCasesPage.link_EditDisclosure)) {
            Element.click(AllCasesPage.link_EditDisclosure, "Edit");
        }else {
            Element.click(AllCasesPage.listdropdown_Disclosure, "Disclosure form Content list");
        }

    }

    @When("^ClickonEditinDisclosures$")
    public void ClickonEditinDisclosures() {
        Element.click(AllCasesPage.link_EditDisclosure, "Edit");
    }

    @When("^NavigateToContentsAttachedFiles$")
    public static void NavigateToContentsAttachedFiles() {
        Element.scrolldown();
        Element.click(AllCasesPage.table_colum_Case_ID, "Case ID");
        Element.click(AllCasesPage.imgbutton_Content_Dropdown, "Content");
        // Element.click(AllCasesPage.listdropdown_Attached_Files, "Attached Files form
        // Content list");
        Element.click(AllCasesPage.link_Attached_Files_Tab, "Attached Files Tab");
    }

    @When("^NavigateToEntityAccounts$")
    public void NavigateToEntityAccounts() {
        /*
         * Actions action=new Actions(driver); WebElement
         * collapsible_btn=driver.findElement(AllCasesPage.imgbutton_Entities_Dropdown);
         * action.moveToElement(collapsible_btn).build().perform();
         */
        Element.MouseOver(AllCasesPage.imgbutton_Entities_Dropdown, "Entities");
        Element.click(AllCasesPage.listdropdown_Accounts, "Accounts form Entities list");
    }

    @When("^NavigateToEntityTransactions$")
    public void NavigateToEntityTransactions() {
        /*
         * Actions action=new Actions(driver); WebElement
         * collapsible_btn=driver.findElement(AllCasesPage.imgbutton_Entities_Dropdown);
         * action.moveToElement(collapsible_btn).build().perform();
         */
        Element.MouseOver(AllCasesPage.imgbutton_Entities_Dropdown, "Entities");
        Element.click(AllCasesPage.listdropdown_Transactions, "Transactions form Entities list");
    }

    @When("^NavigateToContentsDisclosuresAndValidateTableColumns$")
    public void NavigateToContentsDisclosuresAndValidateTableColumns() {
        Element.click(AllCasesPage.table_colum_Case_ID, "Case ID");
        /*
         * Actions action=new Actions(driver); WebElement
         * collapsible_btn=driver.findElement(AllCasesPage.imgbutton_Content_Dropdown);
         * action.moveToElement(collapsible_btn).build().perform();
         */
        Element.MouseOver(AllCasesPage.imgbutton_Content_Dropdown, "Contents");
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
    public void CreateCaseFromHomePage() throws InterruptedException {
        Element.click(CreateCasePage.btn_CreateCaseHomePage, "Quick Create Case");
        VerifyMandatoryFieldsAndCreateCase("Automation Case Name", "Automation Case Description", "United Kingdom",
                "AML - Suspicious Activity", "CFG-20009 - Workflow action completed.");
    }

    @Then("^QuickCreateCaseFromHomePage$")
    public void QuickCreateCaseFromHomePage() {
        Element.MouseOverForMenu(CreateCasePage.btn_QuickCreateCaseHomePage, "Quick Create Case Icon");
        Element.javaScriptClick(CreateCasePage.btn_QuickCreateManualSARCase, "Quick Create Case"); // modified by BAE
        String caseType = Element.getText(CreateCasePage.label_type_subType);
        if (caseType.equals("AML - Manual SAR")) {

            Allure.step("The Case has been created successfully");
            // CRAFT_Report.LogInfo("Quick Create Manual SAR Case From Home Page", "The Case
            // has bee created successfully", Status.PASS);
        }

        else {

            fail("The Case has not been created successfully");
            // CRAFT_Report.LogInfo("Quick Create Manual SAR Case From Home Page", "The Case
            // has not been created successfully", Status.FAIL);
        }
    }

    @Then("^NavigateToContentsEmail$")
    public static void NavigateToContentsEmail() {
//		Element.click(AllCasesPage.table_colum_Case_ID, "Case ID");
        // Element.click(AllCasesPage.imgbutton_Content_Dropdown, "Content");
        // //commented by BAE
        Element.javaScriptClick(AllCasesPage.imgbutton_Content_Dropdown, "Content"); // added by BAE
        Element.click(AllCasesPage.listdropdown_Email, "Email from Content List");
        Element.click(AllCasesPage.link_Email_Tab, "Email Tab");
    }

//New Function added by BAE for creating multiple cases with alternate identifier & additional details
    @Then("^CreateCaseTestData \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public static void CreateCaseTestData(String CASE_NAME, String CASE_DESCRIPTION, String ORGANIZATION_UNIT,
            String TypeSubType, String AlternativeIdentifier, String Category, String SubCategory, String Bureau,
            String SuccessMessage) {
        Element.enterText(CreateCasePage.input_case_name, "Enter Case Name", CASE_NAME);
        Element.enterText(CreateCasePage.text_area_case_description1, "Enter Case Description", CASE_DESCRIPTION);
        Element.select(CreateCasePage.dropdown_type_subType, "Select Domain Id", TypeSubType);
        Element.select(CreateCasePage.dropdown_orgnization_unit, "Select Organization Unit", ORGANIZATION_UNIT);
        Element.enterText(CreateCasePage.input_Alternative_Identifier, "Alternative Identifier", AlternativeIdentifier);
        Element.click(CreateCasePage.button_Continue, "Click Continue");
        Element.verifyText(CreateCasePage.label_WorkFlow_Step_Count, "Verify Work Flow Step", "Workflow step 2 of 2");
        Element.select(CreateCasePage.dropdown_Category, "Select Category", Category);
        Element.select(CreateCasePage.dropdown_Sub_Category, "Select Sub Category", SubCategory);
        Element.select(CreateCasePage.dropdown_Bureau, "Bureau", Bureau);
        Element.click(CreateCasePage.button_Save, "Click Save");

        String header_text = Element.getText(CreateCasePage.header_text);
        String[] s2 = header_text.split(":");
        Constants.case_ID = s2[2].replace(" ", "");
        Element.verifyText(CreateCasePage.label_sucess_message, "Verify Success Message", SuccessMessage);
        Allure.step("Case Created Successfully");

    }

//---------------------------->NCA Changes    Updated by BAE
    @When("^Create case \"([^\"]*)\" and \"([^\"]*)\"$")
    public void create_case_and(String TypeSubType, String Consent) throws Throwable {
        Element.enterText(CreateCasePage.input_case_name, " Enter Case Name", "Test");
        Element.enterText(CreateCasePage.text_area_case_description1, "Enter Case Description", "Automation case");
        Element.select(CreateCasePage.dropdown_type_subType, "Select Domain Id", TypeSubType);
        // Element.select(CreateCasePage.dropdown_orgnization_unit, "Select Organization
        // Unit", ORGANIZATION_UNIT);
        Element.click(CreateCasePage.button_Continue, "Click Continue");

        Element.select(CreateCasePage.ddn_consent, "Consent Type", Consent);
        Element.click(CreateCasePage.button_Save, "Click Save");
        String header_text = Element.getText(CreateCasePage.header_text);
        String[] s2 = header_text.split(":");
        Constants.case_ID = s2[2].replace(" ", "");

    }

    @When("^LinkCounterPartyToCase \"([^\"]*)\"$")
    public void linkcounterpartytocase(String CounterPartyName) throws Throwable {
        Element.javaScriptClick(AllCasesPage.imgbutton_Subjects_Dropdown, "Subjects");
        Element.click(AllCasesPage.link_CounterParties, "Other counter Parties");
        Element.click(AllCasesPage.linkcase_counterparty, "Linkcase counterParty");
        Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        Element.enterText(AssociatedPartiesPage.Type_counterpartyName, "Counter Party Name", CounterPartyName);
        Element.click(AssociatedPartiesPage.button_Search, "Search");
        String text = Element.getText(AssociatedPartiesPage.select_Table_counter_1);
        Element.click(AssociatedPartiesPage.select_Table_counter_1, "Associated_PartyName");
        if (Constants.MainSubject.equals("")) {
            System.out.println(text);
            if (text.contains("Select")) {
                Constants.MainSubject = text.split(":")[1];
                System.out.println(Constants.MainSubject);

            } else {
                Constants.MainSubject = text;
            }
        }
        Thread.sleep(10000);
    }

    @When("^Create case from selected Customer\"([^\"]*)\",\"([^\"]*)\"$")
    public void create_case_from_selected_Customer(String TypeSubType, String Consent) throws Throwable {
        Element.javaScriptClick(CreateCasePage.img_CreateCaseOnCustomer, "Case");
        Element.enterText(CreateCasePage.input_case_name, " Enter Case Name", "Test");
        Element.enterText(CreateCasePage.text_area_case_description1, "Enter Case Description", "Automation case");
        Element.select(CreateCasePage.dropdown_type_subType, "Select Domain Id", TypeSubType);
//	Element.select(CreateCasePage.dropdown_orgnization_unit, "Select Organization Unit", ORGANIZATION_UNIT);
        Element.click(CreateCasePage.button_Continue, "Click Continue");

        Element.select(CreateCasePage.ddn_consent, "Consent Type", Consent);
        Element.click(CreateCasePage.button_Save, "Click Save");

    }

    @Then("^KeyActionUpdateConsent \"([^\"]*)\"$")
    public void keyactionupdateconsent(String arg1) throws Throwable {
        Element.javaScriptClick(By.xpath("//span[text()='Update Consent']"), "Consent");
        Element.enterText(By.xpath("//textarea[@name='COMMENT']"), "Comment", "Test");
        Element.click(AllDisclosuresPage.button_Save, "Save");
        Element.verifyText(AllDisclosuresPage.Label_errorMsg, "SuccessMessage", arg1);
    }

    @When("^link CP to New Case \"([^\"]*)\",\\\"([^\\\"]*)\\\"$")
    public void link_CP_to_New_Case(String TypeSubType, String consent) throws Throwable {
        Element.click(CounterPartiesPage.table_column_checkBox, "First CounterParty");
        Constants.CounterParties = Element.getText(CounterPartiesPage.tablecell_Name);
        Element.click(CounterPartiesPage.img_createCaseOnAssociatedCP, "create new Case");
        Element.enterText(CreateCasePage.text_area_case_description1, "Enter Case Description", "Link CP to New Case");
        Element.select(CreateCasePage.dropdown_type_subType, "Select Domain Id", TypeSubType);
        Element.click(CreateCasePage.button_Continue, "Click Continue");
        Element.select(CreateCasePage.ddn_consent, "Consent Type", consent);

        Element.click(CreateCasePage.button_Save, "Click Save");

    }

    @Then("^verify CustomerManagementCategory dropdown values$")
    public void verify_CustomerManagementCategory_dropdown_values() throws Throwable {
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
                   System.out.println("Dropdown value not as expected: " + optionText);
                   // You can choose to throw an exception or use other means of handling the error
               }
           }
    }

    @When("^CreateCaseFromAlertSearchResults \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateCaseFromAlertSearchResults(String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.scrolldown();
        Element.click(CreateCasePage.selectAlertCheckBox, "selectAlertCheckBox");
        Element.click(CreateCasePage.createCaseFromSelCus, "createCaseFromSelCus");
        Element.waitFor(1000);
        Element.click(CreateCasePage.button_Save, "button_Save");
        Element.waitFor(1000);
        CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
        createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);
    }

    @When("^CreateCaseFromAMLAlertsTab \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateCaseFromAMLAlertsTab(String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.scrolldown();
        Element.click(CreateCasePage.openAMLAlertTab, "OpenAMLAlertTab");
        Element.click(CreateCasePage.selectAlertCheckBox, "selectAlertCheckBox");
        Element.click(CreateCasePage.createCaseFromSelCus, "createCaseFromSelCus");
        Element.waitFor(1000);
        Element.click(CreateCasePage.button_Save, "button_Save");
        Element.waitFor(1000);
        CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
        createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);
    }

    @Then("^VerifyTheErrorMessageWhenTryingToCreateCase \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void VerifyTheErrorMessageWhenTryingToCreateCase(String CASE_NAME, String CASE_DESCRIPTION, String TypeSubType, String ORGANIZATION_UNIT) {
        Element.waitFor(1000);
        Element.scrolldown();
        Element.click(CreateCasePage.selectAlertCheckBox, "selectAlertCheckBox");
        Element.click(CreateCasePage.createCaseFromSelCus, "createCaseFromSelCus");
        Element.waitFor(1000);
        Element.click(CreateCasePage.button_Save, "button_Save");
        Element.waitFor(1000);
        Element.enterText(CreateCasePage.input_case_name, " Enter Case Name", CASE_NAME);
        Element.enterText(CreateCasePage.text_area_case_description1, "Enter Case Description", CASE_DESCRIPTION);
        Element.select(CreateCasePage.dropdown_type_subType, "Select Domain Id", TypeSubType);
        Element.select(CreateCasePage.dropdown_orgnization_unit, "Select Organization Unit", ORGANIZATION_UNIT);
        Element.click(CreateCasePage.button_Continue, "Click Continue");
        Element.waitFor(1000);
        Element.click(CreateCasePage.button_Save, "button_Save");
        if (Element.IsDisplayed(CreateCasePage.warningMessage)) {
            System.out.println("warning displayed as expected");
            Allure.step("warning displayed as expected");
        }else {
            System.out.println("warning not displayed");
            fail("warning not displayed");
        }
    }

    @Then("^VerifyMandatoryFieldsAndCreateConsentCase \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public static void VerifyMandatoryFieldsAndCreateConsentCase(String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType, String SuccessMessage) throws InterruptedException {
        if (Constants.CurrentUserRole.equals("QualityCheckingUK")) {
            if (!Element.IsDisplayed(TransactionsPage.imgbutton_Link_to_new_case)) {
                Allure.step("New Case icon is not shown");
            } else {
                fail("New Case icon is shown");
            }
        } else {
            Element.enterText(CreateCasePage.input_case_name, " Enter Case Name", CASE_NAME);
            Element.enterText(CreateCasePage.text_area_case_description1, "Enter Case Description", CASE_DESCRIPTION);
            Element.select(CreateCasePage.dropdown_type_subType, "Select Domain Id", TypeSubType);
            Element.select(CreateCasePage.dropdown_orgnization_unit, "Select Organization Unit", ORGANIZATION_UNIT);
            Element.click(CreateCasePage.button_Continue, "Click Continue");
             Element.select(CreateCasePage.ddn_consent, "Consent Type", "Consent");
            Element.click(CreateCasePage.button_Save, "Click Save");
            String header_text = Element.getText(CreateCasePage.header_text);
            String[] s2 = header_text.split(":");
            Constants.case_ID = s2[2].replace(" ", "");
            System.out.println("CaseID: "+ Constants.case_ID);
//			Element.verifyText(CreateCasePage.label_sucess_message, "Verify Success Message", SuccessMessage);
            Allure.step("Case Created Successfully");
        }

    }

    @When("^VerifyWarningMessageWhileCreatingFMCase \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void VerifyWarningMessageWhileCreatingFMCase(String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType) throws InterruptedException {
        Element.waitFor(1000);
        Element.scrolldown();
        Element.click(CreateCasePage.selectAlertCheckBox, "selectAlertCheckBox");
        Element.click(CreateCasePage.createCaseFromSelCus, "createCaseFromSelCus");
        Element.waitFor(1000);
        Element.click(CreateCasePage.button_Save, "button_Save");
        Element.waitFor(1000);
        CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
        createCasePageComponents.createCaseWithoutVerify(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType);
        Element.IsDisplayed(CreateCasePage.warningMessage);
    }

    @Then("^createCaseWithoutVerify \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public static void createCaseWithoutVerify(String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType) throws InterruptedException {
            Element.enterText(CreateCasePage.input_case_name, " Enter Case Name", CASE_NAME);
            Element.enterText(CreateCasePage.text_area_case_description1, "Enter Case Description", CASE_DESCRIPTION);
            Element.select(CreateCasePage.dropdown_type_subType, "Select Domain Id", TypeSubType);
            Element.select(CreateCasePage.dropdown_orgnization_unit, "Select Organization Unit", ORGANIZATION_UNIT);
            Element.click(CreateCasePage.button_Continue, "Click Continue");
            Element.click(CreateCasePage.button_Save, "Click Save");
    }
}
