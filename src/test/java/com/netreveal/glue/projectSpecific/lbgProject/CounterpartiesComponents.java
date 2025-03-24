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
    public void searchByCounterpartyID(String ID) {
        Element.click(CustomersPage.buttonClear, "Clear");
        if (ID.equals("")) {
            Element.enterText(CounterPartiesPage.inputCounterpartyId, "Counterparty ID", Constants.originatorId);

        } else {
            Element.enterText(CounterPartiesPage.inputCounterpartyId, "Counterparty ID", ID);
        }
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
        // Element.hitEnterButton(CustomersPage.input_Customer_ID);
        // VerifySearchResultsInTable(CounterPartiesPage.tablecell_ID, ID, "Counterparty
        // ID");

    }

    @When("^SelectOneCounterPartyFromSearchResult$")
    public void sSelectOneCounterPartyFromSearchResult() {
        if (!Element.isDisplayed(CustomersPage.table_CounterPartyName)) {
            Element.click(CustomersPage.backArrow, "Go Back");
        }
        List<WebElement> counterpartyCustomerList = Element.getListOfAllElements(CustomersPage.table_CounterPartyName);

        Constants.CounterParties = counterpartyCustomerList.get(0).getText();
        System.out.println(Constants.CounterParties);
        /*
         * if(CRAFT_DB.getData("CustomerID").contains(customer_id)) {
         */
        // checkbox_list.get(i).click();
        Element.javaScriptClickWebElement(counterpartyCustomerList.get(0), "Counter Party");

        /* } */
    }

    @Then("^VerifySearchResultsInTable \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifySearchResultsInTable(By tableColumn, String expectedData, String label) {
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollBy(0,350)", "");
        List<WebElement> searchTableRows = driver.findElements(tableColumn);

        boolean typeFound = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            String type = searchTableRows.get(i).getText();

            if (type.equalsIgnoreCase(expectedData)) {
                typeFound = true;
            } else {
                typeFound = false;
                break;
            }

        }

        if (typeFound == true) {

            Allure.step(
                    "CounterParty Marked against\" +label+\":\"+expectedData+ \" successfully displayed to the user");
        } else {

            fail("CounterParty Marked against not displayed to the user");
            // CRAFT_Report.LogInfo("Verify Search Result", "Customers Marked against"
            // +label+":"+expectedData+ " not displayed to the user", Status.FAIL);
        }
    }

    @Then("^MakeCounterpartyAsMain$")
    public void nakeCustomerAsMainCustomer() throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK") || Constants.currentUserRole.equals("CBL2")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            String main = Element.getText(AllAlertsPage.tableCellMakeMainCustomer);
            // String main_falg
            // Element.getColor(AllAlertsPage.table_cell_MainCustomer_Flag);
            if (main.equals("Make Main") && !main.equals("Yes")) {
                Element.click(AllAlertsPage.tableCellMakeMainCustomer, "Make Main");

            } else {
                Allure.step("Customer Already Main customer for this alert");
                // CRAFT_Report.LogInfo("Make Customer as Main customer", "Customer Already Main
                // customer for this alert", Status.PASS);
            }
        } else {
            if (!Element.isDisplayed(AllAlertsPage.tableCellMakeMainCustomer)) {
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
    public void searchByCounterpartyName(String name) {
        Element.click(CustomersPage.buttonClear, "Clear");
        if (name.equals("")) {
            Element.enterText(CounterPartiesPage.input_Counterparty_Name, "Counterparty Name", Constants.Name);
        } else {

            Element.enterText(CounterPartiesPage.input_Counterparty_Name, "Counterparty Name", name);
        }
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
        // Element.hitEnterButton(CustomersPage.input_Customer_ID);
        // VerifySearchResultsInTable(CounterPartiesPage.tablecell_ID, ID, "CounterpartyID");

    }

    @When("^Assoiated Respondent name has been populated with value$")
    public void associatedRespondentNameHasBeenPopulatedWithValue() throws Throwable {
        if (Element.isDisplayed(AssociatedPartiesPage.selectTableCounter1)) {
            Element.click(AssociatedPartiesPage.selectTableCounter1, "Associated_PartyName");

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
        if (Element.isDisplayed(By.xpath("//th[text()='Associated Respondent Name']")) && !AssociatedRespondentName.equals(" ")
        ) {
            assertTrue(true);
        } else {
            assertTrue("AssociatedRespondentName is not diplayed or value null", false);
        }

    }

    @Then("^verify associate Respondent popup is displayed$")
    public void verifyAssociateRespondentPopupIsDisplayed() throws Throwable {
        Element.click(By.xpath("//img[@alt='Associated Respondent Name']"), "Edit");
        String EditAssociatedRespondentName = Element
                .getText(By.xpath("//td[@class='cell_EIM_AssociatedRespondentName_Popup']//span"));

        if (EditAssociatedRespondentName.equals(Constants.Name)) {
            assertTrue(true);
        } else {
            assertTrue("Associated Respondent name values are not math", false);
        }
    }

    @Then("^In subject Tab verify one click create alert one click create case button is displayed$")
    public void inSubjectTabVerifyOneClickCreateAlertOneClickCreateCaseButtonIsDisplayed()
            throws Throwable {

        Element.click(CounterPartiesPage.tab_subject, "subject");
        boolean alert = Element.isDisplayed(CounterPartiesPage.img_createAlertOnAssociatedCP);
        boolean caseButton = Element.isDisplayed(CounterPartiesPage.img_createCaseOnAssociatedCP);
        assertTrue(caseButton && alert);

    }

    @Then("^Verify error msg for alert/case creation without selecting cp\"([^\"]*)\"$")
    public void verifyErrorMsgForAlertCaseCreationWithoutSelectingCp(String error) throws Throwable {
        Element.click(CounterPartiesPage.img_createAlertOnAssociatedCP, "create alert");
        assertEquals(error, Element.getText(CounterPartiesPage.label_msg));

        Element.click(CounterPartiesPage.img_createCaseOnAssociatedCP, "create case");
        assertEquals(error, Element.getText(CounterPartiesPage.label_msg));
    }

    @Then("^Link Counter Party \"([^\"]*)\"$")
    public void linkCounterParty(String id) throws Throwable {
        Element.click(CounterPartiesPage.img_linkExistingCP, "link exixting cp");
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CounterPartiesPage.inputCounterpartyId, "Counterparty ID", id);
        Element.click(CustomersPage.buttonSearch, "Search");

        List<WebElement> counterpartyCustomerList = Element.getListOfAllElements(CustomersPage.table_CounterPartyName);

        Constants.CounterParties = counterpartyCustomerList.get(0).getText();
        System.out.println(Constants.CounterParties);

        Element.javaScriptClickWebElement(counterpartyCustomerList.get(0), "Counter Party");

    }

    @Then("^verify selected cp is linked as main subject$")
    public void verifySelectedCpIsLinkedAsMainSubject() throws Throwable {
        Element.check(AllCasesPage.imgButtonSubjectsDropdown, "Subject");
        Element.click(AllCasesPage.link_CounterParties, "CounterParty Tab");
        boolean flag = false;
        List<WebElement> list = Element.getListOfAllElements(CounterPartiesPage.tablecell_Name);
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
    public void verifySelectedCpIsLinkedAsEvidence() throws Throwable {
        Element.check(AllCasesPage.imgButtonSubjectsDropdown, "Subject");
        Element.click(AllCasesPage.link_CounterParties, "CounterParty Tab");
        boolean flag = false;
        List<WebElement> list = Element.getListOfAllElements(CounterPartiesPage.tablecell_Name);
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
    public void linkAnyExistingCounterPartyFromSubjectTab(String ID, String CountryName) {
        Element.isDisplayed(CounterPartiesPage.subjectTabCP);
        Element.click(CounterPartiesPage.subjectTabCP, "SubjectTab");
        Element.click(CounterPartiesPage.linkCP, "LinkCP");
        Element.waitFor(2000);
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CounterPartiesPage.inputCounterpartyId, "Counterparty ID", ID);
        if (Element.isDisplayed(CounterPartiesPage.supplementaryAttributeExpand)) {
            Element.click(CounterPartiesPage.supplementaryAttributeExpand, "Supplementary Attributes expand");
        }
        Element.select(CounterPartiesPage.dropdown_Country, "CountryName", CountryName);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.waitFor(2000);
    }

    @Then("^Verify whether selected CP is linked successfully without any error message$")
    public void verifyWhetherselectedCPIsLinkedSuccessfully() {
        String getCPName = Element.getText(CounterPartiesPage.getCPName);
        Element.click(CounterPartiesPage.select_CPName, "select CP");
        Element.waitFor(2000);
        By assosiateCPName = By.xpath(CounterPartiesPage.verifyAssosiatedCP.replaceAll("X", getCPName));
        if (Element.isDisplayed(assosiateCPName)) {
            Allure.step("assosiated counter party is linked successfully");
            Element.click(CounterPartiesPage.unlinkCP, "UnlinkCP");
            if (Element.isDisplayed(CustomersPage.counterPartyErrorText)) {
                assertTrue(false);
            }
        } else {
            fail("assosiated counter party is not linked successfully");
        }
    }

    @Then("^CreateNewAlertFromCP \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewAlertFromAP(String AlertDescription, String AlertTypeOrSubType, String AlertOrgUnit,
                                     String ReportingSortCode, String E2E, String Category, String AlertReason, String ReportedBy,
                                     String AlertType, String SubCategory, String DueDate, String Bureau, String consent)
            throws InterruptedException {
        Element.javaScriptClick(CustomersPage.alertTabCp, "Alert Tab");
        Element.javaScriptClick(CustomersPage.createAlertOnCP, "New Alert");
        CreateAlertPageComponents.createAlertAndVerify(AlertDescription, AlertTypeOrSubType, AlertOrgUnit,
                ReportingSortCode, E2E, Category, AlertReason, ReportedBy, AlertType, SubCategory, DueDate, Bureau,
                consent);
    }

    @Then("^CreateNewAlertFromCPThrougMainAction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewAlertFromCPThroughMainAction(String AlertDescription, String AlertTypeOrSubType, String AlertOrgUnit,
                                                      String ReportingSortCode, String E2E, String Category, String AlertReason, String ReportedBy,
                                                      String AlertType, String SubCategory, String DueDate, String Bureau, String consent)
            throws InterruptedException {
        Element.waitFor(1000);
        Element.click(CustomersPage.customerMainAction, "Main Action");
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewAlertFromMain, "Create NewAlert FromMain");
        CreateAlertPageComponents.createAlertAndVerify(AlertDescription, AlertTypeOrSubType, AlertOrgUnit,
                ReportingSortCode, E2E, Category, AlertReason, ReportedBy, AlertType, SubCategory, DueDate, Bureau,
                consent);
    }

    @When("^Navigate to unlocked counter party details page from search results$")
    public void navigateToUnlockedCustomerDetailsPageFromCustomerSearchResults() throws Throwable {
        Element.waitFor(1000);
        boolean unlocked = false;
        int i = 1;
        selectCounterParty(i);
        Element.waitFor(1000);
        unlocked = Element.isDisplayed(CustomersPage.lockedCustomerMsg);
        while (unlocked == true) {
            Element.click(AllAlertsPage.buttonBackLink, "Back");
            Element.waitFor(2000);
            selectCounterParty(i);
            unlocked = Element.isDisplayed(CustomersPage.lockedCustomerMsg);
            i++;
        }
    }

    public void selectCounterParty(Integer i) {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        String moveToCounterParty = CounterPartiesPage.moveToCPName.replaceAll("X", Integer.toString(i));
        WebElement tableresults = driver.findElement(By.xpath(moveToCounterParty));
        je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
        String selectCounterparty = CounterPartiesPage.selectCPNameFromTable.replaceAll("X", Integer.toString(i));
        By selectCounterpartyName = By.xpath(selectCounterparty);
        Element.click(selectCounterpartyName, "Select CP");
    }

    @When("^SelectCounterPartyCheckBoxFromResutls$")
    public void selectCounterPartyCheckBoxFromResutls() {
        Element.waitFor(2000);
        Element.waitForProcessingPopup();
        Element.scrolldown();
        Element.javaScriptClick(CounterPartiesPage.selectCPcheckbox, "Select checkbox");
    }

    @Then("^CreateNewAlertFromSelectedCP \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewAlertFromSelectedCP(String AlertDescription, String AlertTypeOrSubType, String AlertOrgUnit,
                                             String ReportingSortCode, String E2E, String Category, String AlertReason, String ReportedBy,
                                             String AlertType, String SubCategory, String DueDate, String Bureau, String consent)
            throws InterruptedException {
        Element.waitFor(1000);
        Element.javaScriptClick(CounterPartiesPage.createAlertOnSelectedCP, "New Alert");
        CreateAlertPageComponents.createAlertAndVerify(AlertDescription, AlertTypeOrSubType, AlertOrgUnit,
                ReportingSortCode, E2E, Category, AlertReason, ReportedBy, AlertType, SubCategory, DueDate, Bureau,
                consent);
    }

    @When("^CreateNewCaseFromCP \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewCaseFromCP(String CaseName, String CaseDescription,
                                    String OrganizationUnit, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.caseTab, "createNewCase");
        Element.javaScriptClick(CustomersPage.createCaseCP, "createNewCase");
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(CaseName, CaseDescription, OrganizationUnit, TypeSubType, SuccessMessage);
    }

    @When("^CreateNewCaseFromCPThrougMainAction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewCaseFromCPThroughMainAction(String CaseName, String CaseDescription,
                                                     String OrganizationUnit, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.customerMainAction, "Main Action");
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewCaseFromMain, "Create New Case FromMain");
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(CaseName, CaseDescription, OrganizationUnit, TypeSubType, SuccessMessage);
    }

    @When("^CreateNewCaseFromSelectedCP \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewCaseFromSelectedCP(String CaseName, String CaseDescription,
                                            String OrganizationUnit, String TypeSubType, String SuccessMessage) throws InterruptedException {
        Element.scrolldown();
        Element.waitFor(1000);
        Element.javaScriptClick(CounterPartiesPage.createCaseOnSelectedCP, "New Case");
        Element.waitFor(1000);
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(CaseName, CaseDescription, OrganizationUnit, TypeSubType, SuccessMessage);
    }

    @When("^Navigate to CB transaction tab and click on twelve months transaction tab$")
    public void navigateToCBTransactionAndTwelveMonthsTransactionTab() {
        //Element.click(CustomersPage.cbTransactionTab, "cbTab");
        Element.waitFor(2000);
        Element.click(CustomersPage.twelveMonthsTrxTab, "TweleveMonthTab");
        Element.waitFor(2000);
    }
}
