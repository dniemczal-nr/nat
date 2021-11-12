package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.TimeoutException;
import org.openqa.selenium.WebElement;

import static com.google.common.truth.Truth.assertThat;

/**
 * <h1>Handle all generic steps in BEAST</h1>
 * The BusinessWorkflowAMLStepDefs implements all Business Gherkin steps to build AT scenarios. Steps mimic the user-app
 * interaction.
 *
 * <h2>List of steps </h2>
 * <table border="1">
 * <caption>
 * Implemented business workflow steps
 * </caption>
 * <thead>
 * <tr>
 * <th>Area</th>
 * <th>Test Steps</th>
 * </tr>
 * </thead>
 * <tbody style="text-align: left">
 * <tr>
 * <th>
 * Generic
 * </th>
 * <th>
 * <ol>
 * <li
 * >{@link #iGoToAlertDetailsAML(String messageID)
 * I go to alert details related to customer "([^"]*)" and store alert ID in ALERT_IDENTIFIER$
 * <li>{
 *
 * @author BAE Systems (Anna Rybacka-Kieruj)
 * @version 1.0 for APPS 4.8
 * @link #iLinkToNewCase(String reasonCode, String comment)                                                        I
 * link to new Case with reasonCode: "([^"]*)", comment: "([^"]*)"$
 * <li>{
 * @link #iCreateNewCaseFromAlertByOneClick(String type)                                                           I
 * create new Case from Alert by one click with type: "([^"]*)"$
 * <li>{
 * @link #iCreateNewCaseFromAlertByToolbarButton(String caseName, String caseNarrative, String type, String
 * organizationUnit)    I create new Case from Alert by toolbar button with caseName: "([^"]*)" , caseNarrative:
 * "([^"]*)", type: "([^"]*)", organizationUnit: "([^"]*)"$
 * <li>{
 * @link #iCreateNewAMLCase(String caseName, String narrativeCase, String type, String organizationUnit)           I
 * create new AML Case with caseName: "([^"]*)", narrativeCase: "([^"]*)", type: "([^"]*)", organizationUnit:
 * "([^"]*)"$
 * <li>{
 * @link #iCreateNewAlert(String alertDescription, String type, String organizationUnit, String score)             I
 * create new Alert with alertDescription: "([^"]*)", type: "([^"]*)", organizationUnit: "([^"]*)", score: "([^"]*)"$
 * <li>{
 * @link #iLinkToNewCustomerIdAsMainOnCase(String customerId)                                                      I
 * link Case to New Customer as Main Subject with customerId: \"([^\"]*)\"$
 * <li>{
 * @link #iLinkToNewCustomerNameAsMainOnCase(String customerName)                                                  I
 * link Case to New Customer as Main Subject with customerName: "([^"]*)"$
 * <li>{
 * @link #iLinkToNewCustomerNameOnCase(String customerName)                                                        I
 * link Case to New Customer with customerName: "([^"]*)"$
 * <li>{
 * @link #iLinkToNewCustomerAsMainOnAlert(String customerId)                                                       I
 * link Case to New Customer with customerName: "([^"]*)"$
 * <li>{
 * @link #iLinkToNewCustomerNameAsMainOnAlert(String customerName)                                                 I
 * link Alert to New Customer as Main Subject with customerName: "([^"]*)"$
 * <li>{
 * @link #iLinkCaseToAlert()                                                                                       I
 * link Case to Alert$
 * <li>{
 * @link #iGoToCustomerWithName(String customerName)                                                               I go
 * to Customer with name: "([^"]*)"$
 * <li>{
 * @link #iGoToCustomerWithId(String customerId)                                                                   I go
 * to Customer with id: "([^"]*)"$
 * <li>{
 * @link #iCreateAltinnReport(String caseReasons)                                                                  I
 * create Altinn Report with caseReasons: "([^"]*)"$
 * <li>{
 * @link #iTypeAValueToFilterField(String value, String filterFieldId)                                             I
 * type a value: "([^"]*)" to filter field with id: "([^"]*)"$
 * <li>{
 * @link #iAddNewItemAddressToAssociatedInformationForCustomer(String addressType, String address)                 I add
 * new Item for Address with address type: "([^"]*)", address: "([^"]*)"$
 * <li>{
 * @link #iSelectCurrentDateTo()                                                                                   I
 * select current date to$
 * <li>{
 * @link #iSelectCurrentDateFrom()                                                                                 I
 * select current date from$
 * <li>{
 * @link #iSelectCurrentDateAndTimeRange()                                                                         I
 * select current date and time range$
 * <li>{
 * @link #iSelectCurrentDueDate()                                                                                  I
 * select current due date$
 * <li>{
 * @link #iGoTAltinnForm()                                                                                         I go
 * to Altinn Form$
 * <li>{
 * @link #iWaitRefreshAndCheckStatus(String statusName)                                                            I
 * wait, refresh and check status with name: "([^"]*)"$
 * <li>{
 * @link #iGoToAltinnEntityLinkSection()                                                                           I go
 * to Altinn Entity Link section$
 * <li>{
 * @link #iGoToAddAltinEntityLink()                                                                                I go
 * to Add Altinn Entity Link$
 * <li>{
 * @link #iSelectSubjectsTabMenuOptionToCallPage(String sectionMenu)                                               I
 * select Subjects tab in Assemble and View Case Information menu and go to: "([^"]*)"$
 * <li>{
 * @link #iSelectEntitiesTabMenuOptionToCallPage(String sectionMenu)                                               I
 * select Entities tab in Assemble and View Case Information menu and go to: "([^"]*)"$
 * <li>{
 * @link #iSelectContentTabMenuOptionToCallPage(String sectionMenu)                                                I
 * select Content tab in Assemble and View Case Information menu and go to: "([^"]*)"$
 * <li>{
 * @link #iSelectAltinInformationTabMenuOptionToCallPage(String sectionMenu)                                       I
 * select Altinn Information tab in Assemble and View Case Information menu and go to: "([^"]*)"$
 * <li>{
 * @link #iSelectTabMenuOptionToCallPage(String sectionMenu)                                                       I
 * select tab: "([^"]*)" in Assemble and View Case Information menu$
 * <li>{
 * @link #iClickIconButtonWithHintAndChooseTextLink(String hint, String link)                                      I
 * click arrow icon button with hint: "([^"]*)" and choose text link: "([^"]*)"$
 * <li>{
 * @link #iClickKeyActionButtonWithLabel(String label)                                                             I
 * click Key Action button with label: "([^"]*)"$
 * <li>{
 * @link #iSelectViewWithScreenName(String screenName)                                                             I
 * select View with name: "([^"]*)"$
 * <li>{
 * @link #checkIfFieldIsDisabled(String fieldName) Field with name: "([^"]*)" is disabled$
 * <li>{
 * @link #iCheckAltinnEntityLinkAuditLog()                                                                         I see
 * Add, Edit and Delete audit logs for Entity Linking$
 * </ol>
 * </th>
 * </tr>
 * <tr>
 * <th>
 * Predefined actions
 * </th>
 * <th>
 * <ol>
 * </ol>
 * </th>
 * </tr>
 * </tbody>
 * </table>
 *
 * <p>
 * The replacement container works in the same way as on screens or workflows. It allows to store and pass values
 * between steps by variables. To refer to the variable, put its name into square brackets.
 * In all parameters where the value is used e.g alert identifier: <strong>CDD2018122400001</strong>, we can use the
 * variable name <strong>[ALERT_IDENTIFIER]</strong>. It's name is stored in the replacement container.
 * The variable must be created/stored first in any previous step
 * </p>
 * @since 09 Aug 2019
 */
public class BusinessWorkflowAMLStepDefs extends BasePage<BusinessWorkflowAMLStepDefs> {


    private final GenericStepDefs genericStep;

    public BusinessWorkflowAMLStepDefs(Utils utils) {
        this.genericStep = new GenericStepDefs(utils);
    }


    /**
     * It searches for AML alert related to the customer Name with gien ID. If found it, the alert ID is stored in the
     * ALERT_IDENTIFIER variable in the replacement container and open alert details. If no alert will be found then the
     * step and scenario will fail
     *
     * @param mainCustomerName e.g. fieldName="CUSTOMER_NAME"
     * @throws Throwable exception
     */
    @And("^I go to alert details related to customer \"([^\"]*)\" and store alert ID in ALERT_IDENTIFIER$")
    public void iGoToAlertDetailsAML(String mainCustomerName) throws Throwable {
        try {
            String xpath = ".//h1[@id='main-content']";
            genericStep.utils.waitForElementVisibility(By.xpath(xpath));
            String pageTitle = driver.findElement(By.xpath(xpath)).getText();
            if (!pageTitle.contains("EIM: Search Alerts")) {
                genericStep.utils.goToMainMenuSection();
                genericStep.utils.callScreen("Group Work->All Alerts");
            }
        } catch (TimeoutException e) {
            genericStep.utils.goToMainMenuSection();
            genericStep.utils.callScreen("Group Work->All Alerts");
        }
        driver.findElement(By.xpath(".//h1[contains(text(),'EIM: Search Alerts')]"));
        genericStep.iHoveOverElementWithTitle("Select View");
        genericStep.iClickElementWithLabel("Generic");
        genericStep.iClickSectionWithLabel("Linked To");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(mainCustomerName, "CUSTOMNER_NAME");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iWaitHereForSeconds("2");
        genericStep.iStoreValueInFieldInRowInSectionName("ALERT_IDENTIFIER", "1", "Matching Alerts");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "ALERT_IDENTIFIER", "Matching Alerts");
    }

    /**
     * I create case and Submit to Altinn
     *
     * @param type e.g. type ="AML"
     * @throws Throwable exception
     */
    @And("^I create case with type: \"([^\"]*)\" and Submit to Altinn$")
    public void iCreateCaseAndSubmitToAltinn(String type) throws Throwable {
        iCreateNewAMLCase("test", type, "Norway Eiendom ");
        iLinkToNewCustomerIdAsMainOnCase("760105000");
        iCreateAltinnReport("Annet");
        genericStep.iHoveOverSectionWithTitle("collapsibleButtonsOuter");
        genericStep.iClickButtonWithLabel("Submit to Altinn");
        genericStep.iClickButtonWithLabel("Submit");
        genericStep.iSeeCaseStatus("Pending Approval Altinn");
        iWaitRefreshAndCheckStatus("Altinn Accepted");
        genericStep.iWaitForProcessingEnd();

    }

    /**
     * I create case and run key action Create Altinn Report
     *
     * @param type e.g. type ="AML"
     * @throws Throwable exception
     */
    @And("^I create case with type: \"([^\"]*)\" and run Create ALtinn Report$")
    public void iCreateCaseAndCreateAltinnReport(String type) throws Throwable {
        iCreateNewAMLCase("test", type, "Norway Eiendom ");
        iLinkToNewCustomerIdAsMainOnCase("760105000");
        iCreateAltinnReport("Annet");
        genericStep.iWaitForProcessingEnd();

    }

    /**
     * I Submit to Altinn
     *
     * @throws Throwable exception
     */
    @And("^I Submit to Altinn$")
    public void iSubmitToAltinn() throws Throwable {
        genericStep.iHoveOverSectionWithTitle("collapsibleButtonsOuter");
        genericStep.iClickButtonWithLabel("Submit to Altinn");
        genericStep.iClickButtonWithLabel("Submit");
        genericStep.iSeeCaseStatus("Pending Approval Altinn");
        iWaitRefreshAndCheckStatus("Altinn Accepted");
        genericStep.iWaitForProcessingEnd();

    }

    /**
     * I link to New Case
     *
     * @param orgUnit e.g. org_unit="Test Case
     * @throws Throwable exception
     */
    @And("^I link to new Case with organization unit: \"([^\"]*)\"$")
    public void iLinkToNewCase(String orgUnit) throws Throwable {
        iClickKeyActionButtonWithLabel("Link To New Case");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField("test", "CASE_NARRATIVE");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName(orgUnit, "ORGANIZATION_UNIT");
        genericStep.iEnterValueToTextField("BA86763", "DNB_REPORTING_EMPLOYEE");
        genericStep.iClickButtonWithLabel("Save");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName("Low", "CASE_RISK");
        genericStep.iClickButtonWithLabel("Update Case Details");
    }

    /**
     * I create new Case from Alert by "one click"
     *
     * @param type e.g. type="AML"
     * @throws Throwable exception
     */
    @And("^I create new Case from Alert by one click with type: \"([^\"]*)\"$")
    public void iCreateNewCaseFromAlertByOneClick(String type) throws Throwable {
        genericStep.iHoveOverElementWithTitle("Create New Case");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickOnLinkWithText(type);
        genericStep.iWaitHereForSeconds("1");

    }

    /**
     * I create new Case from Alert by toolbar button
     *
     * @param caseNarrative e.g. caseNarrative="Test narrative"
     * @param type e.g. type="AML"
     * @param organizationUnit e.g. organizationUnit="DNB Bank Norway"
     * @throws Throwable exception
     */
    @And("^I create new Case from Alert by toolbar button with caseNarrative: \"([^\"]*)\", type: \"([^\"]*)\", "
            + "organizationUnit: \"([^\"]*)\"$")
    public void iCreateNewCaseFromAlertByToolbarButton(String caseNarrative, String type, String organizationUnit)
            throws Throwable {
        genericStep.iClickIconButtonWithHint("Create New Case");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(caseNarrative, "CASE_NARRATIVE");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName(type, "DOMAIN_ID");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName(organizationUnit, "ORGANIZATION_UNIT");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField("BA86763", "DNB_REPORTING_EMPLOYEE");
        genericStep.iClickButtonWithLabel("Save");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName("Low", "CASE_RISK");
        genericStep.iClickButtonWithLabel("Update Case Details");

    }

    /**
     * I create new Case from Home Page by toolbar button
     *
     * @param caseNarrative e.g. caseNarrative="Test narrative"
     * @param type e.g. type="AML"
     * @param organizationUnit e.g. organizationUnit="DNB Bank Norway"
     * @throws Throwable exception
     */
    @And("^I create new Case from Home Page by toolbar button with caseNarrative: \"([^\"]*)\", type: \"([^\"]*)\", "
            + "organizationUnit: \"([^\"]*)\"$")
    public void iCreateNewCaseFromHomePageByToolbarButton(String caseNarrative, String type, String organizationUnit)
            throws Throwable {
        genericStep.iClickIconButtonWithHint("Create New Case");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(caseNarrative, "CASE_NARRATIVE");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName(type, "DOMAIN_ID");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName(organizationUnit, "ORGANIZATION_UNIT");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField("BA86763", "DNB_REPORTING_EMPLOYEE");
        genericStep.iClickButtonWithLabel("Save");
        genericStep.iWaitHereForSeconds("1");
        //        genericStep.iSelectValueFromDropdownListWithName("Low", "CASE_RISK");
        //        genericStep.iClickButtonWithLabel("Update Case Details");

    }

    /**
     * I create new Case from Alert by toolbar button
     *
     * @param caseNarrative e.g. caseNarrative="Test narrative"
     * @param type e.g. type="AML"
     * @param organizationUnit e.g. organizationUnit="DNB Bank Norway"
     * @throws Throwable exception
     */
    @And("^I create new Case from Customer by toolbar button with caseNarrative: \"([^\"]*)\", type: \"([^\"]*)\", "
            + "organizationUnit: \"([^\"]*)\"$")
    public void iCreateNewCaseFromCustomerByToolbarButton(String caseNarrative, String type, String organizationUnit)
            throws Throwable {
        genericStep.iClickIconButtonWithHint("Create a new AML case on Customer");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(caseNarrative, "CASE_NARRATIVE");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName(type, "DOMAIN_ID");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName(organizationUnit, "ORGANIZATION_UNIT");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField("BA86763", "DNB_REPORTING_EMPLOYEE");
        genericStep.iClickButtonWithLabel("Save");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName("Low", "CASE_RISK");
        genericStep.iClickButtonWithLabel("Update Case Details");

    }

    /**
     * I Create new AML Case
     *
     * @param narrativeCase e.g. narrativeCase="Case for Automated test"
     * @param type e.g. type="AML"
     * @param organizationUnit e.g. organizationUnit="DNB Bank Norway"
     * @throws Throwable exception
     */
    @And("^I create new AML Case with narrativeCase: \"([^\"]*)\", type: \"([^\"]*)\", organizationUnit: \"([^\"]*)\"$")
    public void iCreateNewAMLCase(String narrativeCase, String type, String organizationUnit) throws Throwable {
        genericStep.iSelectMenuOptionToCallPage("My Work->My Cases->Create AML Case");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(narrativeCase, "CASE_NARRATIVE");
        genericStep.iSelectValueFromDropdownListWithName(type, "DOMAIN_ID");
        genericStep.iSelectValueFromDropdownListWithName(organizationUnit, "ORGANIZATION_UNIT");
        genericStep.iEnterValueToTextField("BA86763", "DNB_REPORTING_EMPLOYEE");
        genericStep.iEnterValueToTextField("Internal", "DNB_REPORTING_EXTERNAL_INST");
        genericStep.iClickButtonWithLabel("Save");
        //        genericStep.iWaitHereForSeconds("1");
        //        genericStep.iSelectValueFromDropdownListWithName("Low", "CASE_RISK");
        //        genericStep.iClickButtonWithLabel("Update Case Details");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I Create new Case [8.0]
     *
     * @param narrativeCase e.g. narrativeCase="Case for Automated test"
     * @param type e.g. type="AML"
     * @param organizationUnit e.g. organizationUnit="DNB Bank Norway"
     * @throws Throwable exception
     */
    @And("^I create new Case with Case name: \"([^\"]*)\", description: \"([^\"]*)\", type: \"([^\"]*)\", "
            + "organizationUnit: \"([^\"]*)\"$")
    public void iCreateNewCase(String caseName, String narrativeCase, String type, String organizationUnit)
            throws Throwable {
        genericStep.iSelectMenuOptionToCallPage("My Work->My Cases->Create Case");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(caseName, "CASE_NAME");
        genericStep.iEnterValueToTextField(narrativeCase, "CASE_DESCRIPTION");
        genericStep.iSelectValueFromDropdownListWithName(type, "DOMAIN_ID");
        genericStep.iSelectValueFromDropdownListWithName(organizationUnit, "ORGANIZATION_UNIT");
        genericStep.iClickButtonWithLabel("Continue");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName("Low", "CASE_RISK");
        genericStep.iClickButtonWithLabel("Save");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I create new Alert
     *
     * @param alertDescription e.g. caseName="Test Alert"
     * @param type e.g. type="AML - Suspicious Activity"
     * @param organizationUnit e.g. organizationUnit="DNB Bank Norway"
     * @param score e.g. score="99"
     * @throws Throwable exception
     */
    @And("^I create new Alert with alertDescription: \"([^\"]*)\", type: \"([^\"]*)\", organizationUnit: \"([^\"]*)"
            + "\", score: \"([^\"]*)\"$")
    public void iCreateNewAlert(String alertDescription, String type, String organizationUnit, String score)
            throws Throwable {
        genericStep.iSelectMenuOptionToCallPage("My Work->My Alerts->Create Alert");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(alertDescription, "ALERT_TEXT");
        genericStep.iSelectValueFromDropdownListWithName(type, "DOMAIN_ID");
        genericStep.iSelectValueFromDropdownListWithName(organizationUnit, "ORGUNIT_ID");
        genericStep.iClickButtonWithLabel("Continue");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(score, "ALERT_SCORE");
        iSelectCurrentDueDate();
        genericStep.iClickButtonWithLabel("Save");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iStoreValueInField("ALERT_IDENTIFIER");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * Reassign of an alert
     *
     * @param username e.g. username="Test 1"
     * @throws Throwable exception
     */
    @And("^I reassign alert with username: \"([^\"]*)\"$")
    public void iReassignAlert(String username) throws Throwable {
        iClickKeyActionButtonWithLabel("Reassign");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Save");
        genericStep.iEnterValueToTextField(username, "USER_NAME");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "cell_EIM_AlertUserNameResults", "Matching Users");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSeeValueInFieldWithLabel(username, "ASSIGNED_TO");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * Reassign of a case
     *
     * @param username e.g. username="Test 1"
     * @throws Throwable exception
     */
    @And("^I reassign case with username: \"([^\"]*)\"$")
    public void iReassignCase(String username) throws Throwable {
        iClickKeyActionButtonWithLabel("Assign");
        genericStep.iEnterValueToTextField(username, "USER_NAME");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "cell_EIM_UserNameResults", "Matching Users");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Save");
        genericStep.iSeeValueInFieldWithLabel(username, "ASSIGNED_TO");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I Link Case to New Customer as Main Subject on Case
     *
     * @param customerId e.g. customerId="C12345678"
     * @throws Throwable exception
     */
    @And("^I link Case to New Customer as Main Subject with customerId: \"([^\"]*)\"$")
    public void iLinkToNewCustomerIdAsMainOnCase(String customerId) throws Throwable {
        genericStep.iHoveOverElementWithTitle("Case Details");
        genericStep.iClickElementById("EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseFraudSubjects2_dd_icon");
        genericStep.iClickOnLinkWithText("Customers");
        //        temporary
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickIconButtonWithHint("Link Customer To Case");
        genericStep.iEnterValueToTextField(customerId, "csr.CUSTOMER_SOURCE_REF_ID");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "SELECT_CUSTOMER", "Matching Customers");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "CHANGE_IMPLICATED", "Customers");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I link Case to Personal Associated Parties
     *
     * @param personalNumber e.g. personalNumber="David"
     * @param firstName e.g. firstName="David"
     * @param lastName e.g. lastName="David"
     * @throws Throwable exception
     */
    @And("^I link Case to Personal Associated Parties with personal number: \"([^\"]*)\", first name: \"([^\"]*)\" "
            + "and last name: \"([^\"]*)\"$")
    public void iLinkToPersonalAssociatedPartiesOnCase(String personalNumber, String firstName, String lastName)
            throws Throwable {
        genericStep.iHoveOverElementWithTitle("Case Details");
        genericStep.iWaitHereForSeconds("1");
        //        iSelectSubjectsTabMenuOptionToCallPage("Customers");
        //        temporary
        genericStep.iHoveOverElementWithTitle("Case Details");
        genericStep.iClickElementById("EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseFraudSubjects2_dd_icon");
        genericStep.iClickOnLinkWithText("Other Associated Parties");
        //        temporary
        genericStep.iWaitHereForSeconds("1");
        genericStep.iHoveOverElementWithTitle("Create Associated Party");
        genericStep.iClickOnLinkWithText("Personal");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(personalNumber, "PERSON_NUMBER");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(firstName, "FIRSTNAME");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(lastName, "LASTNAME");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Submit");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I link Case to Corporate Associated Parties
     *
     * @param companyNumber e.g. companyNumber="FAFIK"
     * @param companyName e.g. companyName="FAFIK"
     * @throws Throwable exception
     */
    @And("^I link Case to Corporate Associated Parties with company number: \"([^\"]*)\", company name: \"([^\"]*)\"$")
    public void iLinkToCorporateAssociatedPartiesOnCase(String companyNumber, String companyName) throws Throwable {
        genericStep.iHoveOverElementWithTitle("Case Details");
        genericStep.iWaitHereForSeconds("1");
        //        iSelectSubjectsTabMenuOptionToCallPage("Customers");
        //        temporary
        genericStep.iHoveOverElementWithTitle("Case Details");
        genericStep.iClickElementById("EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseFraudSubjects2_dd_icon");
        genericStep.iClickOnLinkWithText("Other Associated Parties");
        //        temporary
        genericStep.iWaitHereForSeconds("1");
        genericStep.iHoveOverElementWithTitle("Create Associated Party");
        genericStep.iClickOnLinkWithText("Corporate");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(companyNumber, "ORGANIZATION_NUMBER");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(companyName, "COMPANYNAME");
        genericStep.iClickButtonWithLabel("Submit");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I Link to New Customer as Main Subject on Case
     *
     * @param customerName e.g. customerId="C12345678"
     * @throws Throwable exception
     */
    @And("^I link Case to New Customer as Main Subject with customerName: \"([^\"]*)\"$")
    public void iLinkToNewCustomerNameAsMainOnCase(String customerName) throws Throwable {
        genericStep.iHoveOverElementWithTitle("Case Details");
        genericStep.iWaitHereForSeconds("1");
        //        iSelectSubjectsTabMenuOptionToCallPage("Customers");
        //        temporary
        genericStep.iHoveOverElementWithTitle("Case Details");
        genericStep.iClickElementById("EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseFraudSubjects2_dd_icon");
        genericStep.iClickOnLinkWithText("Customers");
        //        temporary
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickIconButtonWithHint("Link Customer To Case");
        genericStep.iEnterValueToTextField(customerName, "csr.CUSTOMER_NAME");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iWaitHereForSeconds("5");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "SELECT_CUSTOMER", "Matching Customers");
        genericStep.iWaitHereForSeconds("5");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "CHANGE_IMPLICATED", "Customers");

        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I Link to New Customer on Case
     *
     * @param customerName e.g. customerId="C12345678"
     * @throws Throwable exception
     */
    @And("^I link Case to New Customer with customerName: \"([^\"]*)\"$")
    public void iLinkToNewCustomerNameOnCase(String customerName) throws Throwable {
        genericStep.iHoveOverElementWithTitle("Case Details");
        genericStep.iWaitHereForSeconds("1");
        //        iSelectSubjectsTabMenuOptionToCallPage("Customers");
        //        temporary
        genericStep.iHoveOverElementWithTitle("Case Details");
        genericStep.iClickElementById("EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseFraudSubjects2_dd_icon");
        genericStep.iClickOnLinkWithText("Customers");
        //        temporary
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickIconButtonWithHint("Link Customer To Case");
        genericStep.iEnterValueToTextField(customerName, "csr.CUSTOMER_NAME");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "SELECT_CUSTOMER", "Matching Customers");

        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I Link to New Customer on Case
     *
     * @param customerId e.g. customerId="C12345678"
     * @throws Throwable exception
     */
    @And("^I link Case to New Customer with customer id: \"([^\"]*)\"$")
    public void iLinkToNewCustomerIdOnCase(String customerId) throws Throwable {
        genericStep.iHoveOverElementWithTitle("Case Details");
        genericStep.iWaitHereForSeconds("1");
        //        iSelectSubjectsTabMenuOptionToCallPage("Customers");
        //        temporary
        genericStep.iHoveOverElementWithTitle("Case Details");
        genericStep.iClickElementById("EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseFraudSubjects2_dd_icon");
        genericStep.iClickOnLinkWithText("Customers");
        //        temporary
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickIconButtonWithHint("Link Customer To Case");
        genericStep.iEnterValueToTextField(customerId, "csr.CUSTOMER_SOURCE_REF_ID");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "SELECT_CUSTOMER", "Matching Customers");

        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I Link ALert to New Customer as Main Subject
     *
     * @param customerId e.g. customerId="C12345678"
     * @throws Throwable exception
     */
    @And("^I link Alert to New Customer as Main Subject with customerId: \"([^\"]*)\"$")
    public void iLinkToNewCustomerAsMainOnAlert(String customerId) throws Throwable {
        genericStep.iHoveOverElementWithTitle("Alert Details");
        genericStep.iWaitHereForSeconds("1");
        //        temporary
        genericStep.iClickElementWithLabelInSectionName("Subjects", "Assemble and View Alert Information");
        genericStep.iClickOnLinkWithText("Customers");
        //        temporary
        genericStep.iWaitForProcessingEnd();
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickIconButtonWithHint("Link Customer To Alert");
        genericStep.iEnterValueToTextField(customerId, "csr.CUSTOMER_SOURCE_REF_ID");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "SELECT_CUSTOMER", "Matching Customers");
        genericStep.iWaitHereForSeconds("3");
        genericStep.iClickOnLinkWithText("Make Main");

    }

    /**
     * I Link ALert to New Customer as Main Subject
     *
     * @param customerName e.g. customerId="C12345678"
     * @throws Throwable exception
     */
    @And("^I link Alert to New Customer as Main Subject with customerName: \"([^\"]*)\"$")
    public void iLinkToNewCustomerNameAsMainOnAlert(String customerName) throws Throwable {
        genericStep.iHoveOverElementWithTitle("Alert Details");
        genericStep.iWaitHereForSeconds("1");
        //        iSelectSubjectsTabMenuOptionToCallPage("Customers");

        //        temporary
        genericStep.iClickElementById(
                "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Subjects20_dd_icon");
        genericStep.iClickOnLinkWithText("Customers");
        //        temporary

        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickIconButtonWithHint("Link Customer To Alert");
        genericStep.iEnterValueToTextField(customerName, "csr.CUSTOMER_NAME");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "SELECT_CUSTOMER", "Matching Customers");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickOnLinkWithText("Make Main");

    }

    /**
     * I Link Case to Alert
     *
     * @throws Throwable exception
     */
    @And("^I link Case to Alert$")
    public void iLinkCaseToAlert() throws Throwable {
        iClickKeyActionButtonWithLabel("Link To New Case");
        genericStep.iWaitHereForSeconds("2");
        genericStep.iEnterValueToTextField("Test", "CASE_NARRATIVE");
        genericStep.iSelectValueFromDropdownListWithName("AML", "DOMAIN_ID");
        genericStep.iSelectValueFromDropdownListWithName("Norway Eiendom", "ORGANIZATION_UNIT");
        genericStep.iEnterValueToTextField("BA86763", "DNB_REPORTING_EMPLOYEE");
        genericStep.iClickButtonWithLabel("Save");
        genericStep.iWaitHereForSeconds("3");
        genericStep.iSelectValueFromDropdownListWithName("Low", "CASE_RISK");
        genericStep.iClickButtonWithLabel("Update Case Details");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I Link to Existing Case to Alert
     *
     * @throws Throwable exception
     */
    @And("^I link to Existing Case with name: \"([^\"]*)\" to Alert$")
    public void iLinkToExistingCaseToAlert(String caseName) throws Throwable {
        iClickKeyActionButtonWithLabel("Link To Existing Case");
        genericStep.iWaitHereForSeconds("2");
        genericStep.iEnterValueToTextField(caseName, "CASE_IDENTIFIER");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iWaitHereForSeconds("3");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "SELECT_CASE", "Matching Cases");
        genericStep.iEnterValueToTextField("Link to Existing Case", "COMMENT");
        genericStep.iClickButtonWithLabel("Save");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I go to Customer with name (CustomerName)
     *
     * @throws Throwable exception
     */
    @And("^I go to Customer with name: \"([^\"]*)\"$")
    public void iGoToCustomerWithName(String customerName) throws Throwable {
        genericStep.iSelectMenuOptionToCallPage("Back Office->Subjects->Customers");
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iEnterValueToTextField(customerName, "CUSTOMER_NAME");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "CUSTOMER_NAME", "Matching Customers");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I go to Customer with id and name (CustomerName)
     *
     * @throws Throwable exception
     */
    @And("^I go to Customer with id: \"([^\"]*)\" and name: \"([^\"]*)\"$")
    public void iGoToCustomerWithIdAndName(String customerId, String customerName) throws Throwable {
        genericStep.iSelectMenuOptionToCallPage("Back Office->Subjects->Customers");
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iEnterValueToTextField(customerId, "CUSTOMER_SOURCE_REF_ID");
        genericStep.iEnterValueToTextField(customerName, "CUSTOMER_NAME");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "CUSTOMER_NAME", "Matching Customers");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I go to Customer with id (CustomerId)
     *
     * @throws Throwable exception
     */
    @And("^I go to Customer with id: \"([^\"]*)\"$")
    public void iGoToCustomerWithId(String customerId) throws Throwable {
        genericStep.iSelectMenuOptionToCallPage("Back Office->Subjects->Customers");
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iEnterValueToTextField(customerId, "CUSTOMER_SOURCE_REF_ID");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "CUSTOMER_NAME", "Matching Customers");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I go to Case with id (CASE_IDENTIFIER)
     *
     * @throws Throwable exception
     */
    @And("^I go to Case with id: \"([^\"]*)\"$")
    public void iGoToCaseWithId(String caseId) throws Throwable {
        genericStep.iSelectMenuOptionToCallPage("Group Work->All Cases");
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iEnterValueToTextField(caseId, "CASE_IDENTIFIER");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "CASE_NAME", "Matching Cases");
        genericStep.iWaitForProcessingEnd();
    }


    /**
     * I go to Alert with id (ALERT_IDENTIFIER)
     *
     * @throws Throwable exception
     */
    @And("^I go to Alert with id: \"([^\"]*)\"$")
    public void iGoToAlertWithId(String alertId) throws Throwable {
        genericStep.iSelectMenuOptionToCallPage("Group Work->All Alerts");
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iEnterValueToTextField(alertId, "ALERT_IDENTIFIER");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "ALERT_IDENTIFIER", "Matching Alerts");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I go to any active Alert assigned to user with domain (type/sub-type) and active status
     *
     * @throws Throwable exception
     */
    @And("^I go to any active alert assigned to: \"([^\"]*)\" with type: \"([^\"]*)\" and status: \"([^\"]*)\"$")
    public void iGoToAnyActiveAlertWithDomainAndActiveStatus(String assignedTo, String type, String status)
            throws Throwable {
        genericStep.iSelectMenuOptionToCallPage("Group Work->All Alerts");
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iOpenSectionWithTextIfItIsNotOpened("Supplementary Attributes");
        iSelectCurrentDateTo();
        genericStep.iEnterValueToTextField(assignedTo, "allAlerts.ASSIGNED_TO");
        genericStep.iSelectValueFromDropdownListWithName(type, "DOMAIN_ID");
        genericStep.iSelectValueFromDropdownListWithName("Active", "ACTIVE_FLAG");
        genericStep.iSelectValueFromDropdownListWithName(status, "STATUS_RESOURCE_KEY");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "ALERT_IDENTIFIER", "Matching Alerts");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * It clicks AML Batch Alert Key Action Button in Alerts.
     *
     * @param label e.g. label="Assign"
     * @throws Throwable exception
     */

    @And("^I click AML Key Action button with label: \"([^\"]*)\"$")
    public void iClickKeyActionAMLButtonWithLabel(String label) throws Throwable {
        genericStep.iHoveOverElementWithTitle("ssign");
        genericStep.iClickButtonWithLabel(label);
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I go to any inactive Alert assigned to user with domain (type/sub-type) and active status
     *
     * @throws Throwable exception
     */
    @And("^I go to any inactive alert assigned to: \"([^\"]*)\" with type: \"([^\"]*)\" and status: \"([^\"]*)\"$")
    public void iGoToAnyInactiveAlertWithDomainAndActiveStatus(String assignedTo, String type, String status)
            throws Throwable {
        genericStep.iSelectMenuOptionToCallPage("Group Work->All Alerts");
        genericStep.iClickButtonWithLabel("Clear");
        iSelectCurrentDateTo();
        genericStep.iEnterValueToTextField(assignedTo, "allAlerts.ASSIGNED_TO");
        genericStep.iClickSectionWithLabel("Supplementary Attributes");
        genericStep.iSelectValueFromDropdownListWithName(type, "DOMAIN_ID");
        genericStep.iSelectValueFromDropdownListWithName("Inactive", "ACTIVE_FLAG");
        genericStep.iSelectValueFromDropdownListWithName(status, "STATUS_RESOURCE_KEY");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "ALERT_IDENTIFIER", "Matching Alerts");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I go to any active Alert with domain (type/sub-type) and active status
     *
     * @throws Throwable exception
     */
    @And("^I go to any inactive alert with type: \"([^\"]*)\" and status: \"([^\"]*)\"$")
    public void iGoToActiveAlertWithDomainAndStatus(String type, String status) throws Throwable {
        genericStep.iSelectMenuOptionToCallPage("Group Work->All Alerts");
        genericStep.iClickButtonWithLabel("Clear");
        iSelectCurrentDateTo();
        genericStep.iClickSectionWithLabel("Supplementary Attributes");
        genericStep.iSelectValueFromDropdownListWithName(type, "DOMAIN_ID");
        genericStep.iSelectValueFromDropdownListWithName("Active", "ACTIVE_FLAG");
        genericStep.iSelectValueFromDropdownListWithName(status, "STATUS_RESOURCE_KEY");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "ALERT_IDENTIFIER", "Matching Alerts");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I go to any active Alert with domain (type/sub-type) and active status
     *
     * @throws Throwable exception
     */
    @And("^I go to any active alert with type: \"([^\"]*)\" and status: \"([^\"]*)\"$")
    public void iGoToAnyActiveAlertWithDomainAndStatus(String type, String status) throws Throwable {
        genericStep.iSelectMenuOptionToCallPage("Group Work->All Alerts");
        genericStep.iClickButtonWithLabel("Clear");
        iSelectCurrentDateTo();
        genericStep.iClickSectionWithLabel("Supplementary Attributes");
        genericStep.iSelectValueFromDropdownListWithName(type, "DOMAIN_ID");
        genericStep.iSelectValueFromDropdownListWithName("Active", "ACTIVE_FLAG");
        genericStep.iSelectValueFromDropdownListWithName(status, "STATUS_RESOURCE_KEY");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "ALERT_IDENTIFIER", "Matching Alerts");
        genericStep.iWaitForProcessingEnd();
    }


    /**
     * I create Altinn Report
     *
     * @param caseReasons e.g. caseReasons ="Annet"
     * @throws Throwable exception
     */
    @And("^I create Altinn Report with caseReasons: \"([^\"]*)\"$")
    public void iCreateAltinnReport(String caseReasons) throws Throwable {
        genericStep.iHoveOverKeyActions();
        genericStep.iClickButtonWithLabel("Create Altinn Report");
        genericStep.iSelectValueFromDropdownListWithName("Ja", "MT2_TERR_FIN");
        genericStep.iSelectValueFromDropdownListWithName(caseReasons, "MT2_REASON_ID");
        genericStep.iClickButtonWithLabel("Save");
    }

    /**
     * I type a value in field with id in table and I select right value.
     *
     * @param value e.g. value="User1"
     * @param filterFieldId e.g. filterFieldId="Users_Login"
     * @throws Throwable exception
     */
    @And("^I type a value: \"([^\"]*)\" to filter field with id: \"([^\"]*)\"$")
    public void iTypeAValueToFilterField(String value, String filterFieldId) throws Throwable {
        genericStep.iEnterValueToFilterField(value, filterFieldId);
        genericStep.iPressENTER(filterFieldId);
        genericStep.iWaitForProcessingEnd();

    }

    /**
     * I add new item for Address to Associated Information for Customer
     *
     * @param addressType e.g. addressType="Test Case"
     * @param address e.g. address="Baker Street"
     * @throws Throwable exception
     */
    @And("^I add new Item for Address with address type: \"([^\"]*)\", address: \"([^\"]*)\"$")
    public void iAddNewItemAddressToAssociatedInformationForCustomer(String addressType, String address)
            throws Throwable {
        genericStep.iClickElementWithLabel("Associated Information");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iHoveOverElementWithTitle("Add New Associated Information Item");
        genericStep.iClickElementWithLabel("Address");
        genericStep.iSelectValueFromDropdownListWithName(addressType, "ADDRESS_TYPE_CODE");
        genericStep.iEnterValueToTextField(address, "ADDRESSLINE1");
        genericStep.iEnterValueToTextField("29/11/2019", "VALID_TO");
        genericStep.iEnterValueToTextField("29/11/2018", "VALID_FROM");
        genericStep.iClickElementById("EIM_NewAssociatedInformationAddress_2EIM_CreateAssociatedInfoStep2_21_spanicon");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I select current date to
     *
     * @throws Throwable exception
     */
    @And("^I select current date to$")
    public void iSelectCurrentDateTo() throws Throwable {
        genericStep.iClickCalendarIconButtonWithHint("Created Between To Calendar Control");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Today");
        genericStep.iWaitHereForSeconds("1");
    }

    /**
     * I select current date from
     *
     * @throws Throwable exception
     */
    @And("^I select current date from$")
    public void iSelectCurrentDateFrom() throws Throwable {
        genericStep.iClickCalendarIconButtonWithHint("Created Between From Calendar Control");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Today");
        genericStep.iWaitHereForSeconds("1");
    }

    /**
     * I select current date and time range
     *
     * @throws Throwable exception
     */
    @And("^I select current date and time range$")
    public void iSelectCurrentDateAndTimeRange() throws Throwable {
        genericStep.iClickCalendarIconButtonWithHint("Date/Time Range To Calendar Control");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Now");
        genericStep.iWaitHereForSeconds("1");
    }

    /**
     * I select current due date
     *
     * @throws Throwable exception
     */
    @And("^I select current due date$")
    public void iSelectCurrentDueDate() throws Throwable {
        genericStep.iClickCalendarIconButtonWithHint("Due Date Calendar Control");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Today");
        genericStep.iWaitHereForSeconds("1");
    }


    /**
     * I go to Altinn Form
     *
     * @throws Throwable exception
     */
    @And("^I go to Altinn Form$")
    public void iGoTAltinnForm() throws Throwable {
        genericStep.iHoveOverElementWithTitle("Case Details");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickElementById("EIM_ViewAssembleCaseInformationCaseDetailsDNB_Altinn_Information6_dd_icon");
        genericStep.iClickOnLinkWithText("Altinn Form");
        genericStep.iWaitHereForSeconds("1");
    }

    /**
     * I wait 60 sec, refresh and after that I will check the status x10 times
     *
     * @param statusName e.g. value="User1"
     * @throws Throwable exception
     */
    @And("^I wait, refresh and check status with name: \"([^\"]*)\"$")
    public void iWaitRefreshAndCheckStatus(String statusName) throws Throwable {
        String currentStatus = "";
        String xpath = ".//h3/a[@id='EIM_CaseKeyActiontab']";
        for (int i = 0; i <= 10; i++) {
            genericStep.iWaitHereForSeconds("60");
            genericStep.iClickIconButtonWithHint("[Alt+R] Refresh");

            WebElement element = genericStep.utils.waitForElementVisibility(By.xpath(xpath));
            currentStatus = element.getText().substring(0, element.getText().indexOf(":"));
            if (currentStatus.equals(statusName)) {
                break;
            }
        }
        assertThat(currentStatus).matches(statusName);
    }

    /**
     * I wait 60 sec, refresh after rescore x10 times
     *
     * @throws Throwable exception
     */
    @And("^I wait and refresh after rescore$")
    public void iWaitRefreshAfterRescore() throws Throwable {

        for (int i = 0; i <= 5; i++) {
            genericStep.iWaitHereForSeconds("60");
            genericStep.iClickIconButtonWithHint("[Alt+R] Refresh");

        }
    }

    @And("^I go to Altinn Entity Link section$")
    public void iGoToAltinnEntityLinkSection() throws Throwable {
        genericStep.iHoveOverElementWithTitle("Case Details");
        genericStep.iClickOnLinkWithText("Altinn Information");
        genericStep.iClickOnLinkWithText("Entity Links");
    }

    @And("^I go to Add Altinn Entity Link$")
    public void iGoToAddAltinEntityLink() throws Throwable {
        iGoToAltinnEntityLinkSection();
        genericStep.iClickOnLinkWithText("Add Entity Link");
    }


    /**
     * It select Subjects tab in Assemble and View Alert Information menu option and calls the given screen (link) [8
     * .0].
     *
     * @param sectionMenu e.g. sectionMenu="Customers
     * @throws Throwable exception
     */

    @And("^I select Subjects tab in Assemble and View Alert Information menu and go to: \"([^\"]*)\"$")
    public void iSelectSubjectsTabMenuOptionToCallPageInAlert(String sectionMenu) throws Throwable {
        genericStep.iHoveOverElementWithTitle("Alert Details");
        genericStep.iClickElementWithLabel("Subjects");
        genericStep.iClickElementWithLabel(sectionMenu);
        genericStep.iWaitForProcessingEnd();
    }


    /**
     * It select Subjects tab in Assemble and View Case Information menu option and calls the given screen (link)
     * [8.0].
     *
     * @param sectionMenu e.g. sectionMenu="Customers
     * @throws Throwable exception
     */

    @And("^I select Subjects tab in Assemble and View Case Information menu and go to: \"([^\"]*)\"$")
    public void iSelectSubjectsTabMenuOptionToCallPage(String sectionMenu) throws Throwable {
        genericStep.iHoveOverElementWithTitle("Case Details");
        genericStep.iClickElementWithLabel("Subjects");
        genericStep.iClickElementWithLabel(sectionMenu);
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * It select Entities tab in Assemble and View Alert Information menu option and calls the given screen (link).
     *
     * @param sectionMenu e.g. sectionMenu="Customers
     * @throws Throwable exception
     */

    @And("^I select Entities tab in Assemble and View Alert Information menu and go to: \"([^\"]*)\"$")
    public void iSelectAlertEntitiesTabMenuOptionToCallPageInAlert(String sectionMenu) throws Throwable {
        genericStep.iHoveOverElementWithTitle("Alert Details");
        genericStep.iClickElementWithLabel("Entities");
        genericStep.iClickElementWithLabel(sectionMenu);
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * It select Entities tab in Assemble and View Case Information menu option and calls the given screen (link).
     *
     * @param sectionMenu e.g. sectionMenu="Customers
     * @throws Throwable exception
     */

    @And("^I select Entities tab in Assemble and View Case Information menu and go to: \"([^\"]*)\"$")
    public void iSelectEntitiesTabMenuOptionToCallPage(String sectionMenu) throws Throwable {
        genericStep.iHoveOverElementWithTitle("Case Details");
        genericStep.iClickElementWithLabel("Entities");
        genericStep.iClickElementWithLabel(sectionMenu);
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * It select Content tab in Assemble and View Alert Information menu option and calls the given screen (link).
     *
     * @param sectionMenu e.g. sectionMenu="Customers
     * @throws Throwable exception
     */

    @And("^I select Content tab in Assemble and View Alert Information menu and go to: \"([^\"]*)\"$")
    public void iSelectContentTabMenuOptionToCallPageInAlert(String sectionMenu) throws Throwable {
        genericStep.iHoveOverElementWithTitle("Alert Details");
        genericStep.iClickElementWithLabel("Content");
        genericStep.iClickElementWithLabel(sectionMenu);
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * It select Content tab in Assemble and View Case Information menu option and calls the given screen (link).
     *
     * @param sectionMenu e.g. sectionMenu="Customers
     * @throws Throwable exception
     */

    @And("^I select Content tab in Assemble and View Case Information menu and go to: \"([^\"]*)\"$")
    public void iSelectContentTabMenuOptionToCallPage(String sectionMenu) throws Throwable {
        genericStep.iHoveOverElementWithTitle("Case Details");
        genericStep.iClickElementWithLabel("Content");
        genericStep.iClickElementWithLabel(sectionMenu);
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * It select Altinn Information tab in Assemble and View Case Information menu option and calls the given screen
     * (link).
     *
     * @param sectionMenu e.g. sectionMenu="Customers
     * @throws Throwable exception
     */

    @And("^I select Altinn Information tab in Assemble and View Case Information menu and go to: \"([^\"]*)\"$")
    public void iSelectAltinInformationTabMenuOptionToCallPage(String sectionMenu) throws Throwable {
        genericStep.iHoveOverElementWithTitle("Case Details");
        genericStep.iClickElementWithLabel("Altinn Information");
        genericStep.iClickElementWithLabel(sectionMenu);
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * It select Altinn Information tab in Assemble and View Alert Information menu option and calls the given screen
     * (link).
     *
     * @param sectionMenu e.g. sectionMenu="Customers
     * @throws Throwable exception
     */

    @And("^I select Altinn Information tab in Assemble and View Alert Information menu and go to: \"([^\"]*)\"$")
    public void iSelectAltinInformationTabMenuOptionToCallPageInAlert(String sectionMenu) throws Throwable {
        genericStep.iHoveOverElementWithTitle("Alert Details");
        genericStep.iClickElementWithLabel("Altinn Information");
        genericStep.iClickElementWithLabel(sectionMenu);
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * It select tab in Assemble and View Case Information menu (link).
     *
     * @param tab e.g. tab="Customers
     * @throws Throwable exception
     */

    @And("^I select tab: \"([^\"]*)\" in Assemble and View Case Information menu$")
    public void iSelectTabMenuOptionToCallPage(String tab) throws Throwable {
        genericStep.iHoveOverElementWithTitle("Case Details");
        genericStep.iClickElementWithLabel(tab);
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * It select tab in Assemble and View Alert Information menu (link).
     *
     * @param tab e.g. tab="Customers
     * @throws Throwable exception
     */

    @And("^I select tab: \"([^\"]*)\" in Assemble and View Alert Information menu$")
    public void iSelectTabMenuOptionToCallPageInAlert(String tab) throws Throwable {
        genericStep.iHoveOverElementWithTitle("Alert Details");
        genericStep.iClickElementWithLabel(tab);
        genericStep.iWaitForProcessingEnd();
    }


    /**
     * It select text link after click on arrow icon button
     *
     * @param hint e.g. hint="MainActionButton"
     * @param link e.g. link="AML"
     * @throws Throwable exception
     */

    @And("^I click arrow icon button with hint: \"([^\"]*)\" and choose text link: \"([^\"]*)\"$")
    public void iClickIconButtonWithHintAndChooseTextLink(String hint, String link) throws Throwable {
        genericStep.iClickArrowIconButtonWithHint(hint);
        genericStep.iClickOnLinkWithText(link);
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * It clicks Key Action Button in Alerts.
     *
     * @param label e.g. label="Assign"
     * @throws Throwable exception
     */

    @And("^I click Key Action button with label: \"([^\"]*)\"$")
    public void iClickKeyActionButtonWithLabel(String label) throws Throwable {
        genericStep.iHoveOverSectionWithTitle("collapsibleButtonsOuter");
        genericStep.iClickButtonWithLabel(label);
        genericStep.iWaitForProcessingEnd();
    }



    /**
     * It clicks WLM Batch Alert Key Action Button in Alerts.
     *
     * @param label e.g. label="Assign"
     * @throws Throwable exception
     */

    @And("^I click WLM Key Action button with label: \"([^\"]*)\"$")
    public void iClickKeyActionWLMButtonWithLabel(String label) throws Throwable {
        genericStep.iClickButtonWithLabel(label);
        genericStep.iWaitForProcessingEnd();
    }


    /**
     * It select view on screen.
     *
     * @param screenName e.g. screenName="Generic"
     * @throws Throwable exception
     */

    @And("^I select View with name: \"([^\"]*)\"$")
    public void iSelectViewWithScreenName(String screenName) throws Throwable {
        genericStep.iHoveOverElementWithTitle("Select View");
        genericStep.iClickButtonWithLabel(screenName);
        genericStep.iWaitForProcessingEnd();
    }


    /**
     * I see field as disabled
     *
     * @param fieldName e.g. fieldName="CASE_NARRATIVE"
     * @throws Throwable exception
     */
    @Then("^Field with name: \"([^\"]*)\" is disabled$")
    public void checkIfFieldIsDisabled(String fieldName) throws Throwable {
        genericStep.iSeeHtmlAttributeInField("disabled", fieldName);
    }

    /**
     * I see field as disabled
     *
     * @param label e.g. label="CASE_NARRATIVE"
     * @throws Throwable exception
     */
    @Then("^Button with label: \"([^\"]*)\" is disabled$")
    public void checkIfButtonIsDisabled(String label) throws Throwable {
        genericStep.iSeeHtmlAttributeInButton(label);
    }

    /**
     * I see field as disabled
     *
     * @param title e.g. label="Unlink Customer from Case"
     * @throws Throwable exception
     */
    @Then("^Icon Button with title: \"([^\"]*)\" is disabled$")
    public void checkIfIconButtonIsDisabled(String title) throws Throwable {
        genericStep.iSeeHtmlAttributeInIconButton(title);
    }


    @Then("^I see Add, Edit and Delete audit logs for Entity Linking$")
    public void iCheckAltinnEntityLinkAuditLog() throws Throwable {
        genericStep.iHoveOverElementWithTitle("Case Details");
        genericStep.iClickOnLinkWithText("Audit");
        genericStep.iSelectValueFromDropdownListWithName("Add Entity Link", "DNB_ACTION");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iSeeValueInFieldInRowInSectionName("Add Entity Link", "cell_EIM_AuditLog_Action", "1",
                "Audit Log");

        genericStep.iSelectValueFromDropdownListWithName("Edit Entity Link", "DNB_ACTION");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iSeeValueInFieldInRowInSectionName("Edit Entity Link", "cell_EIM_AuditLog_Action", "1",
                "Audit Log");

        genericStep.iSelectValueFromDropdownListWithName("Delete Entity Link", "DNB_ACTION");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iSeeValueInFieldInRowInSectionName("Delete Entity Link", "cell_EIM_AuditLog_Action", "1",
                "Audit Log");
    }

    /**
     * It clicks value e.g. Peronal in toolbar button with hint: "Create new Associated Party"
     * <p>HTML snippet to inspect: {@code
     * <a title="Select View" class="menuClickPoint" id="EIM_buttonSection_14_context_">
     * <img src="/netreveal/imgs/empty.gif" "="" border="0" alt="Select View">
     * </a>}</p>
     *
     * @param title e.g. title="Select View" or title="[CASE_ID]"
     * @param value e.g. value="Personal" or title="[CASE_ID]"
     * @throws Throwable exception
     */
    @And("^I click value: \"([^\"]*)\" from toolbar button with name: \"([^\"]*)\"$")
    public void iHoveOverToolbarButton(String title, String value) throws Throwable {
        genericStep.iHoveOverToolbarButton(title);
        genericStep.iClickOnLinkWithText(value);
    }

}