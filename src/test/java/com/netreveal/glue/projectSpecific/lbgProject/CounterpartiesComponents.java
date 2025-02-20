package com.netreveal.glue.projectSpecific.lbgProject;


import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import io.qameta.allure.Allure;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import java.util.List;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.fail;

public class CounterpartiesComponents extends Common {
    @When("^SearchByCounterpartyID \"([^\\\"]*)\"$")
    public void SearchByCounterpartyID(String ID) {
        Element.click(CustomersPage.button_Clear, "Clear");
        if (ID.equals("")) {
            Element.enterText(CounterPartiesPage.input_Counterparty_ID, "Counterparty ID", Constants.OriginatorId);

        } else {
            Element.enterText(CounterPartiesPage.input_Counterparty_ID, "Counterparty ID", ID);
        }
        Element.click(CustomersPage.button_search, "Search");
        Element.waitForProcessingPopup();
        // Element.hitEnterButton(CustomersPage.input_Customer_ID);
        // VerifySearchResultsInTable(CounterPartiesPage.tablecell_ID, ID, "Counterparty
        // ID");

    }

    @When("^SelectOneCounterPartyFromSearchResult$")
    public void SSelectOneCounterPartyFromSearchResult() {
        if (!Element.IsDisplayed(CustomersPage.table_CounterPartyName)) {
            Element.click(CustomersPage.back_Arrow, "Go Back");
        }
        List<WebElement> counterparty_customerList = Element.GetListOfAllElements(CustomersPage.table_CounterPartyName);

        Constants.CounterParties = counterparty_customerList.get(0).getText();
        System.out.println(Constants.CounterParties);
        /*
         * if(CRAFT_DB.getData("CustomerID").contains(customer_id)) {
         */
        // checkbox_list.get(i).click();
        Element.javaScriptClickWebElement(counterparty_customerList.get(0), "Counter Party");

        /* } */
    }

    @Then("^VerifySearchResultsInTable \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void VerifySearchResultsInTable(By table_column, String expectedData, String label) {
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollBy(0,350)", "");
        List<WebElement> search_table_rows = driver.findElements(table_column);

        boolean type_found = false;
        for (int i = 0; i < search_table_rows.size(); i++) {
            String type = search_table_rows.get(i).getText();

            if (type.equalsIgnoreCase(expectedData)) {
                type_found = true;
            } else {
                type_found = false;
                break;
            }

        }

        if (type_found == true) {

            Allure.step(
                    "CounterParty Marked against\" +label+\":\"+expectedData+ \" successfully displayed to the user");
        } else {

            fail("CounterParty Marked against not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers Marked against"
            // +label+":"+expectedData+ " not displayed to the user", Status.FAIL);
        }
    }

    @Then("^MakeCounterpartyAsMain$")
    public void MakeCustomerAsMainCustomer() throws InterruptedException {
        if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
                || Constants.CurrentUserRole.equals("SupervisorUK") || Constants.CurrentUserRole.equals("CBL2")
                || Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
            String main = Element.getText(AllAlertsPage.table_cell_Make_Main_Customer);
            // String main_falg
            // Element.getColor(AllAlertsPage.table_cell_MainCustomer_Flag);
            if (main.equals("Make Main") && !main.equals("Yes")) {
                Element.click(AllAlertsPage.table_cell_Make_Main_Customer, "Make Main");

            } else {
                Allure.step("Customer Already Main customer for this alert");
                // CRAFT_Report.LogInfo("Make Customer as Main customer", "Customer Already Main
                // customer for this alert", Status.PASS);
            }
        } else {
            if (!Element.IsDisplayed(AllAlertsPage.table_cell_Make_Main_Customer)) {
                Allure.step("Make Main hyperlinkn is not shown or disabled");
                // CRAFT_Report.LogInfo("Verify the Make Main hyperlink", "Make Main hyperlinkn
                // is not shown or disabled for "+Constants.CurrentUserRole, Status.PASS);
            } else {
                fail("Make Main hyperlink is shown or enabled");
                // CRAFT_Report.LogInfo("Verify the Make Main hyperlink", "Make Main hyperlink
                // is shown or enabled for "+Constants.CurrentUserRole, Status.FAIL);
            }
        }
    }

    @When("^SearchByCounterpartyName \"([^\\\"]*)\"$")
    public void SearchByCounterpartyName(String name) {
        Element.click(CustomersPage.button_Clear, "Clear");
        if (name.equals("")) {
            Element.enterText(CounterPartiesPage.input_Counterparty_Name, "Counterparty Name", Constants.Name);
        } else {

            Element.enterText(CounterPartiesPage.input_Counterparty_Name, "Counterparty Name", name);
        }
        Element.click(CustomersPage.button_search, "Search");
        Element.waitForProcessingPopup();
        // Element.hitEnterButton(CustomersPage.input_Customer_ID);
        // VerifySearchResultsInTable(CounterPartiesPage.tablecell_ID, ID, "CounterpartyID");

    }

    @When("^Assoiated Respondent name has been populated with value$")
    public void assoiated_Respondent_name_has_been_populated_with_value() throws Throwable {
        if (Element.IsDisplayed(AssociatedPartiesPage.select_Table_counter_1)) {
            Element.click(AssociatedPartiesPage.select_Table_counter_1, "Associated_PartyName");

        }
        try {
            Element.click(By.xpath("//a[text()='Subjects']"), "Subject");
        } catch (Exception e) {
            // TODO: handle exception
        }
        String AssociatedRespondentName = Element.getText(
                By.xpath("//td[contains(@class,'respondent_name')]|" + "//td[contains(@class,'RespondentName')]"));
        System.out.println("AssociatedRespondentName" + AssociatedRespondentName);
        Constants.Name = AssociatedRespondentName;
        System.out.println("AssociatedRespondentName" + AssociatedRespondentName);
        if (Element.IsDisplayed(By.xpath("//th[text()='Associated Respondent Name']"))
//				&& !AssociatedRespondentName.equals(" ")
        ) {
            assertTrue(true);
        } else {
            assertTrue("AssociatedRespondentName is not diplayed or value null", false);
        }

    }

    @Then("^verify associate Respondent popup is displayed$")
    public void verify_associate_Respondent_popup_is_displayed() throws Throwable {
        Element.click(By.xpath("//img[@alt='Associated Respondent Name']"), "Edit");
        String EditAssociatedRespondentName = Element
                .getText(By.xpath("//td[@class='cell_EIM_AssociatedRespondentName_Popup']//span"));

//		if (EditAssociatedRespondentName.equals(Constants.Name)) {
//			assertTrue(true);
//		} else {
//			assertTrue("Associated Respondent name values are not math", false);
//		}
    }

    @Then("^In subject Tab verify one click create alert one click create case button is displayed$")
    public void in_subject_Tab_verify_one_click_create_alert_one_click_create_case_button_is_displayed()
            throws Throwable {

        Element.click(CounterPartiesPage.tab_subject, "subject");
        boolean alert = Element.IsDisplayed(CounterPartiesPage.img_createAlertOnAssociatedCP);
        boolean case_button = Element.IsDisplayed(CounterPartiesPage.img_createCaseOnAssociatedCP);
        assertTrue(case_button && alert);

    }

    @Then("^Verify error msg for alert/case creation without selecting cp\"([^\"]*)\"$")
    public void verify_error_msg_for_alert_case_creation_without_selecting_cp(String error) throws Throwable {
        Element.click(CounterPartiesPage.img_createAlertOnAssociatedCP, "create alert");
        assertEquals(error, Element.getText(CounterPartiesPage.label_msg));

        Element.click(CounterPartiesPage.img_createCaseOnAssociatedCP, "create case");
        assertEquals(error, Element.getText(CounterPartiesPage.label_msg));
    }

    @Then("^Link Counter Party \"([^\"]*)\"$")
    public void link_Counter_Party(String id) throws Throwable {
        Element.click(CounterPartiesPage.img_linkExistingCP, "link exixting cp");
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CounterPartiesPage.input_Counterparty_ID, "Counterparty ID", id);
        Element.click(CustomersPage.button_search, "Search");

        List<WebElement> counterparty_customerList = Element.GetListOfAllElements(CustomersPage.table_CounterPartyName);

        Constants.CounterParties = counterparty_customerList.get(0).getText();
        System.out.println(Constants.CounterParties);

        Element.javaScriptClickWebElement(counterparty_customerList.get(0), "Counter Party");

    }

    @Then("^verify selected cp is linked as main subject$")
    public void verify_selected_cp_is_linked_as_main_subject() throws Throwable {
        Element.check(AllCasesPage.imgbutton_Subjects_Dropdown, "Subject");
        Element.click(AllCasesPage.link_CounterParties, "CounterParty Tab");
        boolean flag = false;
        List<WebElement> list = Element.GetListOfAllElements(CounterPartiesPage.tablecell_Name);
        for (int i = 0; i < list.size(); i++) {
            String party = Element.getText(CounterPartiesPage.tablecell_Name);
            if (party.equals(Constants.CounterParties)) {
                System.out.println(" verification :" + Constants.CounterParties + " " + party);
                flag = true;
                assertEquals("Yes", Element.getText(CounterPartiesPage.table_IsMain));
                break;
            }

        }
        assertTrue(flag);

        Element.click(CounterPartiesPage.btn_back, "back");
        Element.click(CounterPartiesPage.btn_back, "back");

    }

    @Then("^verify selected cp is linked as Evidence$")
    public void verify_selected_cp_is_linked_as_Evidence() throws Throwable {
        Element.check(AllCasesPage.imgbutton_Subjects_Dropdown, "Subject");
        Element.click(AllCasesPage.link_CounterParties, "CounterParty Tab");
        boolean flag = false;
        List<WebElement> list = Element.GetListOfAllElements(CounterPartiesPage.tablecell_Name);
        for (int i = 0; i < list.size(); i++) {
            String party = Element.getText(CounterPartiesPage.tablecell_Name);
            if (party.equals(Constants.CounterParties)) {
                System.out.println(" verification :" + Constants.CounterParties + " " + party);
                flag = true;
                assertEquals("Evidence", Element.getText(CounterPartiesPage.table_LinkedAs));
                break;
            }

        }
        assertTrue(flag);

        Element.click(CounterPartiesPage.btn_back, "back");
        Element.click(CounterPartiesPage.btn_back, "back");

    }

    @When("^MainActionButton \"([^\"]*)\"$")
    public void mainactionbutton(String MainAction) throws Throwable {
        Element.click(CustomersPage.Button_MainActionButton, "MainActionButton");
        Element.click(By.xpath("//*[text()='" + MainAction + "']"), "MainAction");
        // Link to Current Alert,Link to Current Case
    }

    @When("^Link any existing counter party from subject tab \"([^\"]*)\", \"([^\"]*)\"$")
    public void link_any_existing_counter_party_from_subject_tab(String ID, String CountryName) {
        Element.IsDisplayed(CounterPartiesPage.subjectTabCP);
        Element.click(CounterPartiesPage.subjectTabCP, "SubjectTab");
        Element.click(CounterPartiesPage.linkCP, "LinkCP");
        Element.waitFor(2000);
        Element.click(CustomersPage.button_Clear, "Clear");
        Element.enterText(CounterPartiesPage.input_Counterparty_ID, "Counterparty ID", ID);
        if (Element.IsDisplayed(CounterPartiesPage.supplementaryAttributeExpand)) {
            Element.click(CounterPartiesPage.supplementaryAttributeExpand, "Supplementary Attributes expand");
        }
        Element.select(CounterPartiesPage.dropdown_Country, "CountryName", CountryName);
        Element.click(CustomersPage.button_search, "Search");
        Element.waitFor(2000);
    }

    @Then("^Verify whether selected CP is linked successfully without any error message$")
    public void verif_whether_selected_CP_is_linked_successfully() {
        String getCPName = Element.getText(CounterPartiesPage.getCPName);
        Element.click(CounterPartiesPage.select_CPName, "select CP");
        Element.waitFor(2000);
        By assosiateCPName = By.xpath(CounterPartiesPage.verifyAssosiatedCP.replaceAll("X", getCPName));
        if (Element.IsDisplayed(assosiateCPName)) {
            Allure.step("assosiated counter party is linked successfully");
            Element.click(CounterPartiesPage.unlinkCP, "UnlinkCP");
            if (Element.IsDisplayed(CustomersPage.counterPartyErrorText)) {
                assertTrue(false);
            }
        } else {
            fail("assosiated counter party is not linked successfully");
        }
    }

    @Then("^CreateNewAlertFromCP \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewAlertFromAP(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit,
            String ReportingSortCode, String E2E, String Category, String Alert_Reason, String Reported_By,
            String Alert_Type, String Sub_Category, String Due_Date, String Bureau, String consent)
            throws InterruptedException {
        Element.javaScriptClick(CustomersPage.alertTabCP, "Alert Tab");
        Element.javaScriptClick(CustomersPage.createAlertOnCP, "New Alert");
        CreateAlertPageComponents.CreateAlertAndVerify(Alert_Description, AlertTypeOrSubType, AlertOrgUnit,
                ReportingSortCode, E2E, Category, Alert_Reason, Reported_By, Alert_Type, Sub_Category, Due_Date, Bureau,
                consent);
    }

    @Then("^CreateNewAlertFromCPThrougMainAction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewAlertFromCPThrougMainAction(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit,
            String ReportingSortCode, String E2E, String Category, String Alert_Reason, String Reported_By,
            String Alert_Type, String Sub_Category, String Due_Date, String Bureau, String consent)
            throws InterruptedException {
        Element.waitFor(1000);
        Element.click(CustomersPage.customerMainAction, "Main Action");
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewAlertFromMain, "Create NewAlert FromMain");
        CreateAlertPageComponents.CreateAlertAndVerify(Alert_Description, AlertTypeOrSubType, AlertOrgUnit,
                ReportingSortCode, E2E, Category, Alert_Reason, Reported_By, Alert_Type, Sub_Category, Due_Date, Bureau,
                consent);
    }

    @When("^Navigate to unlocked counter party details page from search results$")
    public void Navigate_to_unlocked_customer_details_page_from_customer_search_results() throws Throwable {
        Element.waitFor(1000);
        boolean unlocked=false;
        int i=1;
        selectCounterParty(i);
        Element.waitFor(1000);
        unlocked=Element.IsDisplayed(CustomersPage.lockedCustomerMsg);
        while(unlocked==true) {
            Element.click(AllAlertsPage.BTN_BackLink, "Back");
            Element.waitFor(2000);
            selectCounterParty(i);
            unlocked=Element.IsDisplayed(CustomersPage.lockedCustomerMsg);
            i++;
        }
    }

    public void selectCounterParty(Integer i) {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        String moveToCounterParty=CounterPartiesPage.moveToCPName.replaceAll("X", Integer.toString(i));
        WebElement tableresults = driver.findElement(By.xpath(moveToCounterParty));
        je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
        String selectCounterparty=CounterPartiesPage.selectCPNameFromTable.replaceAll("X", Integer.toString(i));
        By selectCounterpartyName= By.xpath(selectCounterparty);
        Element.click(selectCounterpartyName,"Select CP");
    }

    @When("^SelectCounterPartyCheckBoxFromResutls$")
    public void SelectCounterPartyCheckBoxFromResutls() {
        Element.waitFor(2000);
        Element.waitForProcessingPopup();
        Element.scrolldown();
        Element.javaScriptClick(CounterPartiesPage.selectCPcheckbox, "Select checkbox");
    }

    @Then("^CreateNewAlertFromSelectedCP \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewAlertFromSelectedCP(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit,
            String ReportingSortCode, String E2E, String Category, String Alert_Reason, String Reported_By,
            String Alert_Type, String Sub_Category, String Due_Date, String Bureau, String consent)
            throws InterruptedException {
        Element.waitFor(1000);
        Element.javaScriptClick(CounterPartiesPage.createAlertOnSelectedCP, "New Alert");
        CreateAlertPageComponents.CreateAlertAndVerify(Alert_Description, AlertTypeOrSubType, AlertOrgUnit,
                ReportingSortCode, E2E, Category, Alert_Reason, Reported_By, Alert_Type, Sub_Category, Due_Date, Bureau,
                consent);
    }

    @When("^CreateNewCaseFromCP \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewCaseFromCP(String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.caseTab, "createNewCase");
        Element.javaScriptClick(CustomersPage.createCaseCP, "createNewCase");
        CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
        createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);
    }

    @When("^CreateNewCaseFromCPThrougMainAction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewCaseFromCPThrougMainAction(String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.customerMainAction, "Main Action");
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewCaseFromMain, "Create New Case FromMain");
        CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
        createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);
    }

    @When("^CreateNewCaseFromSelectedCP \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void CreateNewCaseFromSelectedCP(String CASE_NAME, String CASE_DESCRIPTION,
            String ORGANIZATION_UNIT, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.scrolldown();
        Element.waitFor(1000);
        Element.javaScriptClick(CounterPartiesPage.createCaseOnSelectedCP, "New Case");
        Element.waitFor(1000);
        CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
        createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);
    }

    @When("^Navigate to CB transaction tab and click on twelve months transaction tab$")
    public void navigate_to_CB_transaction_and_twelve_months_transaction_tab() {
        Element.click(CustomersPage.cbTransactionTab, "cbTab");
        Element.waitFor(2000);
        Element.click(CustomersPage.twelveMonthsTrxTab, "TweleveMonthTab");
        Element.waitFor(2000);
    }
}
