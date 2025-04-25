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

    @When("^Search by counterparty ID \"([^\\\"]*)\"$")
    public void searchByCounterpartyId(String counterpartyId) {
        Element.click(CustomersPage.buttonClear, "Clear");
        if (counterpartyId.equals("")) {
            Element.enterText(CounterpartiesPage.inputCounterpartyId, "Counterparty ID", Constants.originatorId);
        } else {
            Element.enterText(CounterpartiesPage.inputCounterpartyId, "Counterparty ID", counterpartyId);
        }
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
    }

    @When("^Select one counterparty from search result$")
    public void selectOneCounterpartyFromSearchResult() {
        if (!Element.isDisplayed(CustomersPage.tableCounterpartyName)) {
            Element.click(CustomersPage.backArrow, "Go Back");
        }
        List<WebElement> counterpartyCustomerList = Element.getListOfAllElements(CustomersPage.tableCounterpartyName);
        Constants.counterparties = counterpartyCustomerList.get(0).getText();
        Element.javaScriptClickWebElement(counterpartyCustomerList.get(0), "Counter Party");
    }

    @Then("^Verify search results in table \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void verifyCpSearchResultsInTable(By tableColumn, String expectedData, String label) {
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
        }
    }

    @Then("^Make counterparty as main$")
    public void makeCustomerAsMainCustomer() throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK") || Constants.currentUserRole.equals("CBL2")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            String main = Element.getText(AllAlertsPage.tableCellMakeMainCustomer);
            if (main.equals("Make Main") && !main.equals("Yes")) {
                Element.click(AllAlertsPage.tableCellMakeMainCustomer, "Make Main");
            } else {
                Allure.step("Customer Already Main customer for this alert");
            }
        } else {
            if (!Element.isDisplayed(AllAlertsPage.tableCellMakeMainCustomer)) {
                Allure.step("Make Main hyperlinkn is not shown or disabled");
            } else {
                fail("Make Main hyperlink is shown or enabled");
            }
        }
    }

    @When("^Search by counterparty name \"([^\\\"]*)\"$")
    public void searchByCounterpartyName(String name) {
        Element.click(CustomersPage.buttonClear, "Clear");
        if (name.equals("")) {
            Element.enterText(CounterpartiesPage.inputCounterpartyName, "Counterparty Name", Constants.name);
        } else {

            Element.enterText(CounterpartiesPage.inputCounterpartyName, "Counterparty Name", name);
        }
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
    }

    @When("^Associated respondent name has been populated with value$")
    public void associatedRespondentNameHasBeenPopulatedWithValue() throws Throwable {
        if (Element.isDisplayed(AssociatedPartiesPage.selectTableCounter1)) {
            Element.click(AssociatedPartiesPage.selectTableCounter1, "Associated_PartyName");
        }
        try {
            Element.click(By.xpath("//a[text()='Subjects']"), "Subject");
        } catch (Exception e) {
            e.printStackTrace();
        }
        String AssociatedRespondentName = Element.getText(
                By.xpath("//td[contains(@class,'respondent_name')]|" + "//td[contains(@class,'RespondentName')]"));
        Constants.name = AssociatedRespondentName;
        if (Element.isDisplayed(By.xpath("//th[text()='Associated Respondent Name']"))
        ) {
            assertTrue(true);
        } else {
            assertTrue("AssociatedRespondentName is not diplayed or value null", false);
        }
    }

    @Then("^Verify associated respondent popup is displayed$")
    public void verifyAssociatedRespondentPopupisDisplayed() throws Throwable {
        Element.click(By.xpath("//img[@alt='Associated Respondent Name']"), "Edit");
        String editAssociatedRespondentName = Element
                .getText(By.xpath("//td[@class='cell_EIM_AssociatedRespondentName_Popup']//span"));
    }

    @Then("^In subject tab verify one click create Alert one click create case button is displayed$")
    public void inSubjectTabVerifyOneClickCreateAlertOneClickCreateCaseButtonisDisplayed()
            throws Throwable {
        Element.click(CounterpartiesPage.tabSubject, "subject");
        boolean alert = Element.isDisplayed(CounterpartiesPage.imgCreateAlertOnAssociatedCp);
        boolean caseButton = Element.isDisplayed(CounterpartiesPage.imgCreateCaseOnAssociatedCp);
        assertTrue(caseButton && alert);
    }

    @Then("^Verify error message for Alert / case creation without selecting counterparty \"([^\"]*)\"$")
    public void verifyErrorMessageForAlertCaseCreationWithoutSelectingCp(String error) throws Throwable {
        Element.click(CounterpartiesPage.imgCreateAlertOnAssociatedCp, "create alert");
        assertEquals(error, Element.getText(CounterpartiesPage.labelMessage));
        Element.click(CounterpartiesPage.imgCreateCaseOnAssociatedCp, "create case");
        assertEquals(error, Element.getText(CounterpartiesPage.labelMessage));
    }

    @Then("^Link counterparty \"([^\"]*)\"$")
    public void linkCounterparty(String id) throws Throwable {
        Element.click(CounterpartiesPage.imgLinkExistingCp, "link exixting cp");
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CounterpartiesPage.inputCounterpartyId, "Counterparty ID", id);
        Element.click(CustomersPage.buttonSearch, "Search");
        List<WebElement> counterpartyCustomerList = Element.getListOfAllElements(CustomersPage.tableCounterpartyName);
        Constants.counterparties = counterpartyCustomerList.get(0).getText();
        Element.javaScriptClickWebElement(counterpartyCustomerList.get(0), "Counter Party");
    }

    @Then("^Verify selected counterparty is linked as main subject$")
    public void verifySelectedCounterpartyIsLinkedAsMainSubject() throws Throwable {
        Element.check(AllCasesPage.imgButtonSubjectsDropdown, "Subject");
        Element.click(AllCasesPage.linkCounterparties, "CounterParty Tab");
        boolean flag = false;
        List<WebElement> list = Element.getListOfAllElements(CounterpartiesPage.tableCellName);
        for (int i = 0; i < list.size(); i++) {
            String party = Element.getText(CounterpartiesPage.tableCellName);
            if (party.equals(Constants.counterparties)) {
                flag = true;
                assertEquals("Yes", Element.getText(CounterpartiesPage.tableIsMain));
                break;
            }
        }
        assertTrue(flag);
        Element.click(CounterpartiesPage.buttonBack, "back");
        Element.click(CounterpartiesPage.buttonBack, "back");
    }

    @Then("^Verify selected counterparty is linked as evidence$")
    public void verifySelectedCounterpartyIsLinkedAsEvidence() throws Throwable {
        Element.check(AllCasesPage.imgButtonSubjectsDropdown, "Subject");
        Element.click(AllCasesPage.linkCounterparties, "CounterParty Tab");
        boolean flag = false;
        List<WebElement> list = Element.getListOfAllElements(CounterpartiesPage.tableCellName);
        for (int i = 0; i < list.size(); i++) {
            String party = Element.getText(CounterpartiesPage.tableCellName);
            if (party.equals(Constants.counterparties)) {
                flag = true;
                assertEquals("Evidence", Element.getText(CounterpartiesPage.tableLinkedAs));
                break;
            }
        }
        assertTrue(flag);
        Element.click(CounterpartiesPage.buttonBack, "back");
        Element.click(CounterpartiesPage.buttonBack, "back");
    }

    @When("^Main action button \"([^\"]*)\"$")
    public void mainActionButton(String mainAction) throws Throwable {
        Element.click(CustomersPage.buttonMainActionButton, "MainActionButton");
        Element.click(By.xpath("//*[text()='" + mainAction + "']"), "MainAction");
    }

    @When("^Link any existing counterparty from subject tab \"([^\"]*)\", \"([^\"]*)\"$")
    public void linkAnyExistingCounterpartyFromSubjectTab(String id, String countryName) {
        Element.isDisplayed(CounterpartiesPage.subjectTabCp);
        Element.click(CounterpartiesPage.subjectTabCp, "SubjectTab");
        Element.click(CounterpartiesPage.linkCp, "LinkCP");
        Element.waitFor(2000);
        Element.click(CustomersPage.buttonClear, "Clear");
        Element.enterText(CounterpartiesPage.inputCounterpartyId, "Counterparty ID", id);
        if (Element.isDisplayed(CounterpartiesPage.supplementaryAttributeExpand)) {
            Element.click(CounterpartiesPage.supplementaryAttributeExpand, "Supplementary Attributes expand");
        }
        Element.select(CounterpartiesPage.dropdownCountry, "CountryName", countryName);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.waitFor(2000);
    }

    @Then("^Verify selected counterparty is linked successfully without any error message$")
    public void verifySelectedCounterpartyIsLinkedSuccessfully() {
        String getCPName = Element.getText(CounterpartiesPage.getCpName);
        Element.click(CounterpartiesPage.selectCpName, "select CP");
        Element.waitFor(2000);
        By assosiateCPName = By.xpath(CounterpartiesPage.verifyAssociatedCp.replaceAll("X", getCPName));
        if (Element.isDisplayed(assosiateCPName)) {
            Allure.step("associated counterparty is linked successfully");
            Element.click(CounterpartiesPage.unlinkCp, "UnlinkCP");
            if (Element.isDisplayed(CustomersPage.counterpartyErrorText)) {
                assertTrue(false);
            }
        } else {
            fail("associated counterparty is not linked successfully");
        }
    }

    @Then("^Create new Alert from counterparty \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewAlertFromCp(String alertDescription, String alertTypeOrSubType, String alertOrgUnit,
            String reportingSortCode, String e2e, String category, String alertReason, String reportedBy,
            String alertType, String subCategory, String dueDate, String bureau, String consent)
            throws InterruptedException {
        Element.javaScriptClick(CustomersPage.alertTabCp, "Alert Tab");
        Element.javaScriptClick(CustomersPage.createAlertOnCp, "New Alert");
        CreateAlertPageComponents.createAlertAndVerify(alertDescription, alertTypeOrSubType, alertOrgUnit,
                reportingSortCode, e2e, category, alertReason, reportedBy, alertType, subCategory, dueDate, bureau,
                consent);
    }

    @Then("^Create new Alert from counterparty through main action \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewAlertFromCounterpartyThroughMainAction(String alertDescription, String alertTypeOrSubType, String alertOrgUnit,
            String reportingSortCode, String e2e, String category, String alertReason, String reportedBy,
            String alertType, String subCategory, String dueDate, String bureau, String consent)
            throws InterruptedException {
        Element.waitFor(1000);
        Element.click(CustomersPage.customerMainAction, "Main Action");
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewAlertFromMainAction, "Create NewAlert FromMain");
        CreateAlertPageComponents.createAlertAndVerify(alertDescription, alertTypeOrSubType, alertOrgUnit,
                reportingSortCode, e2e, category, alertReason, reportedBy, alertType, subCategory, dueDate, bureau,
                consent);
    }

    @When("^Navigate to unlocked counterparty details page from search results$")
    public void navigateToUnlockedCustomerDetailsPageFromCustomerSearchResults() throws Throwable {
        Element.waitFor(1000);
        boolean unlocked = false;
        int i = 1;
        selectCounterparty(i);
        Element.waitFor(1000);
        unlocked = Element.isDisplayed(CustomersPage.lockedCustomerMessage);
        while (unlocked == true) {
            Element.click(AllAlertsPage.buttonBackLink, "Back");
            Element.waitFor(2000);
            selectCounterparty(i);
            unlocked = Element.isDisplayed(CustomersPage.lockedCustomerMessage);
            i++;
        }
    }

    public void selectCounterparty(Integer i) {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        String moveToCounterParty = CounterpartiesPage.moveToCpName.replaceAll("X", Integer.toString(i));
        WebElement tableResults = driver.findElement(By.xpath(moveToCounterParty));
        je.executeScript("arguments[0].scrollIntoView(true);", tableResults);
        String selectCounterparty = CounterpartiesPage.selectCpNameFromTable.replaceAll("X", Integer.toString(i));
        By selectCounterpartyName = By.xpath(selectCounterparty);
        Element.click(selectCounterpartyName,"Select CP");
    }

    @When("^Select counterparty Checkbox from results$")
    public void selectCounterpartyCheckboxFromResults() {
        Element.waitFor(2000);
        Element.waitForProcessingPopup();
        Element.scrolldown();
        Element.javaScriptClick(CounterpartiesPage.selectCpCheckbox, "Select checkbox");
    }

    @Then("^Create new Alert from selected counterparty \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewAlertFromSelectedCp(String alertDescription, String alertTypeOrSubType, String alertOrgUnit,
            String reportingSortCode, String e2e, String category, String alertReason, String reportedBy,
            String alertType, String subCategory, String dueDate, String bureau, String consent)
            throws InterruptedException {
        Element.waitFor(1000);
        Element.javaScriptClick(CounterpartiesPage.createAlertOnSelectedCp, "New Alert");
        CreateAlertPageComponents.createAlertAndVerify(alertDescription, alertTypeOrSubType, alertOrgUnit,
                reportingSortCode, e2e, category, alertReason, reportedBy, alertType, subCategory, dueDate, bureau,
                consent);
    }

    @When("^Create new case from counterparty \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewCaseFromCp(String caseName, String caseDescription,
            String organizationUnit, String typeSubType, String successMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.scrolldown();
        Element.javaScriptClick(CustomersPage.caseTab, "createNewCase");
        Element.javaScriptClick(CustomersPage.createCaseCp, "createNewCase");
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,organizationUnit,typeSubType,successMessage);
    }

    @When("^Create new case from counterparty through main action \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewCaseFromCpThroughMainAction(String caseName, String caseDescription,
            String organizationUnit, String typeSubType, String successMessage) throws InterruptedException {
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.customerMainAction, "Main Action");
        Element.waitFor(1000);
        Element.javaScriptClick(CustomersPage.createNewCaseFromMain, "Create New Case FromMain");
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,organizationUnit,typeSubType,successMessage);
    }

    @When("^Create new case from selected counterparty \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void createNewCaseFromSelectedCp(String caseName, String caseDescription,
            String organizationUnit, String typeSubType, String successMessage) throws InterruptedException {
        Element.scrolldown();
        Element.waitFor(1000);
        Element.javaScriptClick(CounterpartiesPage.createCaseOnSelectedCp, "New Case");
        Element.waitFor(1000);
        CreateCasePageComponents createCasePageComponents = new CreateCasePageComponents();
        createCasePageComponents.verifyMandatoryFieldsAndCreateCase(caseName,caseDescription,organizationUnit,typeSubType,successMessage);
    }

    @When("^Navigate to CB transactions tab and click on twelve months transactions tab$")
    public void navigateToCbTransactionsTabAndClickTwelveMonthsTransactionsTab() {
        Element.click(CustomersPage.tabCbTransactions, "cbTab");
        Element.waitFor(2000);
        Element.click(CustomersPage.twelveMonthsTxnTab, "TwelveMonthTab");
        Element.waitFor(2000);
    }
}