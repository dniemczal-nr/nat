package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.*;

import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

/**
 * <h1>Handle all generic steps in BEAST</h1>
 * The BusinessWorkflowAmlStepDefs implements all Business Gherkin steps to build AT scenarios. Steps mimic the user-app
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
 * >{@link #iGoToAlertDetailsRelatedToCustomerAndStoreAlertIdInAlertIdentifier(String messageID)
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
 * @link #iLinkCaseToNewCustomerAsMainSubjectWithCustomerId(String customerId)                                     I
 * link Case to New Customer as Main Subject with customerId: \"([^\"]*)\"$
 * <li>{
 * @link #iLinkCaseToNewCustomerAsMainSubjectWithCustomerName(String customerName)                                 I
 * link Case to New Customer as Main Subject with customerName: "([^"]*)"$
 * <li>{
 * @link #iLinkToNewCustomerNameOnCase(String customerName)                                                        I
 * link Case to New Customer with customerName: "([^"]*)"$
 * <li>{
 * @link #iLinkToNewCustomerAsMainOnAlert(String customerId)                                                       I
 * link Case to New Customer with customerName: "([^"]*)"$
 * <li>{
 * @link #iLinkAlertToNewCustomerAsMainWithCustomerName(String customerName)                                       I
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
 * @link #iCreateAltinnReportWithCaseReasons(String caseReasons)                                                   I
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
 * @link #iClickArrowIconButtonWithHintAndChooseTextLink(String hint, String link)                                 I
 * click arrow icon button with hint: "([^"]*)" and choose text link: "([^"]*)"$
 * <li>{
 * @link #iClickKeyActionButtonWithLabel(String label)                                                             I
 * click Key Action button with label: "([^"]*)"$
 * <li>{
 * @link #iSelectViewWithName(String screenName)                                                             I
 * select View with name: "([^"]*)"$
 * <li>{
 * @link #checkIfFieldIsDisabled(String fieldName) Field with name: "([^"]*)" is disabled$
 * <li>{
 * @link #iSeeAddEditAndDeleteAuditLogsForEntityLinking()
 * I see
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
public class BusinessWorkflowAmlStepDefs extends BasePage<BusinessWorkflowAmlStepDefs> {


    private final GenericStepDefs genericStep;
    private final BusinessWorkflowStepDefs businessWorkflowStep;
    public Utils utils;


    public BusinessWorkflowAmlStepDefs(Utils utils, BusinessWorkflowStepDefs
            businessWorkflowStep) {
        this.utils = utils;
        this.genericStep = new GenericStepDefs(utils);
        this.businessWorkflowStep = businessWorkflowStep;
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
    public void iGoToAlertDetailsRelatedToCustomerAndStoreAlertIdInAlertIdentifier(String mainCustomerName)
            throws Throwable {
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

    //------------------ ALTINN METHODS -----------------------
    /**
     * I create case and Submit to Altinn
     *
     * @param type e.g. type ="AML"
     * @throws Throwable exception
     */
    @And("^I create case with type: \"([^\"]*)\" and Submit to Altinn$")
    public void iCreateCaseAndSubmitToAltinn(String type) throws Throwable {
        iCreateNewAMLCase("test", type, "Norway Eiendom");
        iLinkCaseToNewCustomerAsMainSubjectWithCustomerId("760105000");
        iCreateAltinnReportWithCaseReasons("Annet");
        iClickKeyActionAMLButtonWithLabel("Submit to Altinn");
        genericStep.iClickButtonWithLabel("Submit");
        businessWorkflowStep.iSeeCaseStatus("Pending Approval Altinn");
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
        iCreateNewAMLCase("test", type, "Norway Eiendom");
        iLinkCaseToNewCustomerAsMainSubjectWithCustomerId("760105000");
        iCreateAltinnReportWithCaseReasons("Annet");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I create case with specifics orgunit and run key action Create Altinn Report
     *
     * @param type e.g. type ="AML"
     * @throws Throwable exception
     */
    @And("^I create case with type: \"([^\"]*)\", org_unit: \"([^\"]*)\" and run Create Altinn Report$")
    public void iCreateCaseAndCreateAltinnReport(String type, String orgunit) throws Throwable {
        iCreateNewAMLCase("test", type, orgunit);
        iLinkCaseToNewCustomerAsMainSubjectWithCustomerId("760105000");
        iCreateAltinnReportWithCaseReasons("Annet");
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
        businessWorkflowStep.iSeeCaseStatus("Pending Approval Altinn");
        iWaitRefreshAndCheckStatus("Altinn Accepted");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I create Altinn Report with multiple dropdowns fulfilled
     *
     *     | FIRST VALUE  | SECOND VALUE    | DROPDOWN NAME               |
     *     | Annet        | Destinajson     | MT2_REASON_ID               |
     *     | Korrupsjon  | Narkotika        | INTERNAL_CASE_REASON_STRAFF |

     * @throws Throwable exception
     */
    @And("^I create Altinn Report with multiple dropdowns$")
    public void iCreateAltinnReportWithMultipleDropdowns(List<Map<String, String>> valueList) throws Throwable {
        genericStep.iHoveOverKeyActions();
        genericStep.iClickButtonWithLabel("Create Altinn Report");
        genericStep.iSelect2ValuesFromFollowingMultichoiceDropdown(valueList);
        genericStep.iClickButtonWithLabel("Save");
    }

    /**
     * I create Altinn Report
     *
     * @param caseReasons e.g. caseReasons ="Annet"
     * @throws Throwable exception
     */
    @And("^I create Altinn Report with caseReasons: \"([^\"]*)\"$")
    public void iCreateAltinnReportWithCaseReasons(String caseReasons) throws Throwable {
        genericStep.iHoveOverKeyActions();
        genericStep.iClickButtonWithLabel("Create Altinn Report");
        genericStep.iSelectValueFromDropdownListWithName(caseReasons, "MT2_REASON_ID");
        genericStep.iClickButtonWithLabel("Save");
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

    @Then("^I wait for status Altinn Accepted$")
    public void iWaitForStatusAltinnAccepted() throws Throwable {
        String expectedStatus = "Altinn Accepted";
        String text = "Altinn Accepted: Key Actions";
        String xpath = String.format("//h3//a[contains(text(), '%s')]", expectedStatus);

        for (int i = 0; i <= 10; i++) {
            genericStep.iWaitHereForSeconds("60");
            genericStep.iClickIconButtonWithHint("[Alt+R] Refresh");
            WebElement element = genericStep.utils.waitForElementVisibility(By.xpath(xpath));
            expectedStatus = element.getText();

            if (expectedStatus.equals(text)) {
                break;
            }
        }
        assertThat(expectedStatus).isEqualTo(text);
    }

    /**
     * I go to Altinn Form
     *
     * @throws Throwable exception
     */
    @When("^I go to Altinn Form$")
    public void iGoTAltinnForm() throws Throwable {
        genericStep.iHoveOverElementWithTitle("Case Details");
        iClickArrowIconButtonWithHintAndChooseTextLink("Altinn Information",
                "Altinn Form");
    }

    /**
     * It selects Altinn Information tab in Assemble and View Case Information menu option and calls the given screen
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
     * It selects Altinn Information tab in Assemble and View Alert Information menu option and calls the given screen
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

    @And("^I perform Return for Update key action$")
    public void iPerformReturnForUpdateKeyAction() throws Throwable {
        genericStep.iHoveOverKeyActions();
        genericStep.iClickButtonWithLabel("Return for Update");
        genericStep.iSelectValueFromDropdownList("Case incomplete", "REASON_CODE");
        genericStep.iClickButtonWithLabel("Save");

    }

    /**
     * I link to New Case
     *
     * @param orgUnit e.g. org_unit="Test Case
     * @throws Throwable exception
     */
    @When("^I link to new Case with organization unit: \"([^\"]*)\"$")
    public void iLinkToNewCaseWithOrganizationUnit(String orgUnit) throws Throwable {
        iClickKeyActionButtonWithLabel("Link To New Case");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField("test", "CASE_NARRATIVE");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName(orgUnit, "ORGANIZATION_UNIT");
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
        genericStep.iHoveOverToolbarButtonAndClickSelectedValue("Create New Case", type);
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
        genericStep.iSelectValueFromMultiChoiceDropdownListWithName("Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763",
                "DNB_REPORTING_EMPLOYEE");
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
        genericStep.iSelectValueFromMultiChoiceDropdownListWithName("Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763",
                "DNB_REPORTING_EMPLOYEE");;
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
        genericStep.iClickButtonWithLabel("Save");
    }

    /**
     * I create new Case from Alert by toolbar button. Overriding method iCreateNewCaseFromCustomerByToolbarButton
     * (String caseNarrative, String type, String organizationUnit) + additional parameter -> customerId.
     *
     * @param customerId - id of base customer
     * @param type e.g. type="AML"
     * @param organizationUnit e.g. organizationUnit="DNB Bank Norway"
     * @throws Throwable exception
     */
    @And("^I create new Case from Customer: \"([^\"]*)\" by toolbar button with caseNarrative, type: \"([^\"]*)\", "
            + "organizationUnit: \"([^\"]*)\"$")
    public void iCreateNewCaseFromCustomerWithIdByToolbarButton(String customerId, String type,
                                                          String organizationUnit) throws Throwable {
        iGoToCustomerWithId(customerId);
        genericStep.iClickIconButtonWithHint("Create a new AML case on Customer");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField("AT Comment", "CASE_NARRATIVE");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName(type, "DOMAIN_ID");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSelectValueFromDropdownListWithName(organizationUnit, "ORGANIZATION_UNIT");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Save");
    }

    /**
     * I Create new AML Case
     *
     * @param narrativeCase e.g. narrativeCase="Case for Automated test"
     * @param type e.g. type="AML"
     * @param organizationUnit e.g. organizationUnit="DNB Bank Norway"
     * @throws Throwable exception
     */
    @And("^I create new Case with narrativeCase: \"([^\"]*)\", type: \"([^\"]*)\", organizationUnit: \"([^\"]*)\"$")
    public void iCreateNewAMLCase(String narrativeCase, String type, String organizationUnit) throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("My Work->My Cases->Create AML Case");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(narrativeCase, "CASE_NARRATIVE");
        genericStep.iSelectValueFromDropdownListWithName(type, "DOMAIN_ID");
        genericStep.iSelectValueFromDropdownListWithName(organizationUnit, "ORGANIZATION_UNIT");
        genericStep.iEnterValueToTextField("Internal", "DNB_REPORTING_EXTERNAL_INST");
        genericStep.iClickButtonWithLabel("Save");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I Create new AML Case
     *
     * @param narrativeCase e.g. narrativeCase="Case for Automated test"
     * @param type e.g. type="AML"
     * @param organizationUnit e.g. organizationUnit="DNB Bank Norway"
     * @throws Throwable exception
     */
    @And("^I create new Case with narrativeCase: \"([^\"]*)\", type: \"([^\"]*)\", organizationUnit: \"([^\"]*)\", reportedBy: \"([^\"]*)\"$")
    public void iCreateNewAMLCaseWithEmployee(String narrativeCase, String type, String organizationUnit, String reportedBy) throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("My Work->My Cases->Create AML Case");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(narrativeCase, "CASE_NARRATIVE");
        genericStep.iSelectValueFromDropdownListWithName(type, "DOMAIN_ID");
        genericStep.iSelectValueFromDropdownListWithName(organizationUnit, "ORGANIZATION_UNIT");
        genericStep.iSelectValueFromTokenizedListWithName(reportedBy, "DNB_AML_CreateCase_ReportingEmployeeAB_tokenised_dropdown_AML__DNB_CreateCase");
        genericStep.iEnterValueToTextField("Internal", "DNB_REPORTING_EXTERNAL_INST");
        genericStep.iClickButtonWithLabel("Save");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I Create new Case with alternate identifier. Narrative text equals to alternate identifier.
     *
     * @param alternateIdentifier e.g. narrativeCase="Case for Automated test"
     * @param type e.g. type="AML"
     * @param organizationUnit e.g. organizationUnit="DNB Bank Norway"
     * @throws Throwable exception
     */
    @When("^I create new Case with alternate identifier: \"([^\"]*)\", type: \"([^\"]*)\", "
            + "organizationUnit: \"([^\"]*)\"$")
    public void iCreateNewCaseWithAlternateIdentifierTypeOrganizationUnit(String alternateIdentifier, String type,
                                                                          String organizationUnit) throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("My Work->My Cases->Create AML Case");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(alternateIdentifier, "CASE_NARRATIVE");
        genericStep.iEnterValueToTextField(alternateIdentifier, "ALTERNATE_CASE_ID");
        genericStep.iSelectValueFromDropdownListWithName(type, "DOMAIN_ID");
        genericStep.iSelectValueFromDropdownListWithName(organizationUnit, "ORGANIZATION_UNIT");
        genericStep.iEnterValueToTextField("Internal", "DNB_REPORTING_EXTERNAL_INST");
        genericStep.iClickButtonWithLabel("Save");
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
        genericStep.iSelectMenuOptionToCallScreen("My Work->My Cases->Create Case");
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
        genericStep.iSelectMenuOptionToCallScreen("My Work->My Alerts->Create Alert");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(alertDescription, "ALERT_TEXT");
        genericStep.iSelectValueFromDropdownListWithName(type, "DOMAIN_ID");
        genericStep.iSelectValueFromDropdownListWithName(organizationUnit, "ORGUNIT_ID");
        genericStep.iClickButtonWithLabel("Continue");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(score, "ALERT_SCORE");
        genericStep.iClickButtonWithLabel("Save");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iStoreValueInField("ALERT_IDENTIFIER");
        genericStep.iWaitForProcessingEnd();
    }


    /**
     * I create new ODD Alert
     *
     * @param alertDescription e.g. caseName="Test Alert"
     * @param organizationUnit e.g. organizationUnit="DNB Bank Norway"
     * @param score e.g. score="99"
     * @throws Throwable exception
     */
    @And("^I create new ODD Alert with alertDescription: \"([^\"]*)\", organizationUnit: \"([^\"]*)"
            + "\", score: \"([^\"]*)\"$")
    public void iCreateNewODDAlert(String alertDescription, String organizationUnit, String score) throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("My Work->My Alerts->Create Alert");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(alertDescription, "ALERT_TEXT");
        genericStep.iSelectValueFromDropdownListWithName("CDD - ODD", "DOMAIN_ID");
        genericStep.iSelectValueFromDropdownListWithName(organizationUnit, "ORGUNIT_ID");
        genericStep.iClickButtonWithLabel("Continue");
        genericStep.iWaitHereForSeconds("1");
        iSelectCurrentDueDate();
        genericStep.iEnterValueToTextField(score, "ALERT_SCORE");
        genericStep.iClickButtonWithLabel("Save");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iStoreValueInField("ALERT_IDENTIFIER");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I create new ODD Employee Alert
     *
     * @param alertDescription e.g. caseName="Test Alert"
     * @param organizationUnit e.g. organizationUnit="DNB Bank Norway"
     * @param score e.g. score="99"
     * @throws Throwable exception
     */
    @And("^I create new ODD Employee Alert with alertDescription: \"([^\"]*)\", organizationUnit: \"([^\"]*)\", "
            + "score: \"([^\"]*)\"$")
    public void iCreateNewODDEmployeeAlert(String alertDescription, String organizationUnit, String score)
            throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("My Work->My Alerts->Create Alert");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iEnterValueToTextField(alertDescription, "ALERT_TEXT");
        genericStep.iSelectValueFromDropdownListWithName("ODD - Employee", "DOMAIN_ID");
        genericStep.iSelectValueFromDropdownListWithName(organizationUnit, "ORGUNIT_ID");
        genericStep.iClickButtonWithLabel("Continue");
        genericStep.iWaitHereForSeconds("1");
        iSelectCurrentDueDate();
        genericStep.iEnterValueToTextField(score, "ALERT_SCORE");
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
        iClickKeyActionAMLButtonWithLabel("Reassign");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Save");
        genericStep.iEnterValueToTextField(username, "USER_NAME");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "cell_EIM_AlertUserNameResults", "Matching Users");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iSeeValueInField(username, "ASSIGNED_TO");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * Reassign of a case
     *
     * @param username e.g. username="Test 1"
     * @throws Throwable exception
     */
    @When("^I reassign case with username: \"([^\"]*)\"$")
    public void iReassignCaseWithUsername(String username) throws Throwable {
        iClickKeyActionButtonWithLabel("Assign");
        genericStep.iEnterValueToTextField(username, "USER_NAME");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "cell_EIM_UserNameResults", "Matching Users");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Save");
        genericStep.iSeeValueInField(username, "pairRight fieldspan_AML__AssignedTo");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I Link Case to New Customer as Main Subject on Case
     *
     * @param customerId e.g. customerId="C12345678"
     * @throws Throwable exception
     */
    @And("^I link Case to New Customer as Main Subject with customerId: \"([^\"]*)\"$")
    public void iLinkCaseToNewCustomerAsMainSubjectWithCustomerId(String customerId) throws Throwable {
        iClickArrowIconButtonWithHintAndChooseTextLink("People and businesses related to the case",
                "Customers");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickIconButtonWithHint("Link Customer To Case");
        genericStep.iEnterValueToTextField(customerId, "csr.CUSTOMER_SOURCE_REF_ID");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "SELECT_CUSTOMER", "Matching Customers");
        genericStep.iWaitHereForSeconds("1");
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
    @When("^I link Case to New Customer as Main Subject with customerName: \"([^\"]*)\"$")
    public void iLinkCaseToNewCustomerAsMainSubjectWithCustomerName(String customerName) throws Throwable {
        iClickArrowIconButtonWithHintAndChooseTextLink("People and businesses related to the case",
                "Customers");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickIconButtonWithHint("Link Customer To Case");
        genericStep.iEnterValueToTextField(customerName, "csr.CUSTOMER_NAME");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iWaitHereForSeconds("5");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "SELECT_CUSTOMER", "Matching Customers");
        genericStep.iWaitHereForSeconds("5");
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
    @When("^I link Alert to New Customer as Main Subject with customerId: \"([^\"]*)\"$")
    public void iLinkToNewCustomerAsMainOnAlert(String customerId) throws Throwable {
        iClickArrowIconButtonWithHintAndChooseTextLink("People and businesses related to the alert",
                "Customers");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickIconButtonWithHint("Link Customer To Alert");
        genericStep.iEnterValueToTextField(customerId, "csr.CUSTOMER_SOURCE_REF_ID");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "SELECT_CUSTOMER",
                "Matching Customers");
        genericStep.iWaitHereForSeconds("3");
        genericStep.iConvertXpathToCssSelectorAndClickOnElementUsingCssSelector("//a[contains(text(), 'Make Main')]");
    }

    /**
     * I Link ALert to New Customer as Main Subject
     *
     * @param customerName e.g. customerId="C12345678"
     * @throws Throwable exception
     */
    @And("^I link Alert to New Customer as Main Subject with customerName: \"([^\"]*)\"$")
    public void iLinkAlertToNewCustomerAsMainWithCustomerName(String customerName) throws Throwable {
        iClickArrowIconButtonWithHintAndChooseTextLink("People and businesses related to the alert",
                "Customers");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickIconButtonWithHint("Link Customer To Alert");
        genericStep.iEnterValueToTextField(customerName, "csr.CUSTOMER_NAME");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "SELECT_CUSTOMER", "Matching Customers");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iConvertXpathToCssSelectorAndClickOnElementUsingCssSelector("//a[contains(text(), 'Make Main')]");
    }

    /**
     * I Link ALert to New Customer without setting Main Subject
     *
     * @param customerName e.g. customerId="C12345678"
     * @throws Throwable exception
     */
    @When("^I link Alert to New Customer with customerName: \"([^\"]*)\"$")
    public void iLinkAlertToNewCustomerWithCustomerName(String customerName) throws Throwable {
        iClickArrowIconButtonWithHintAndChooseTextLink("People and businesses related to the alert",
                "Customers");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickIconButtonWithHint("Link Customer To Alert");
        genericStep.iEnterValueToTextField(customerName, "csr.CUSTOMER_NAME");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "SELECT_CUSTOMER", "Matching Customers");
        genericStep.iWaitHereForSeconds("1");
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
        genericStep.iSelectValueFromMultiChoiceDropdownListWithName("Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763",
                "DNB_REPORTING_EMPLOYEE");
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
        genericStep.iSelectMenuOptionToCallScreen("Back Office->Subjects->Customers");
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iEnterValueToTextField(customerName, "CUSTOMER_NAME");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnFirstUnlockedLinkInFieldInSectionName("CUSTOMER_NAME", "Matching Customers");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I go to Customer with id and name (CustomerName)
     *
     * @throws Throwable exception
     */
    @And("^I go to Customer with id: \"([^\"]*)\" and name: \"([^\"]*)\"$")
    public void iGoToCustomerWithIdAndName(String customerId, String customerName) throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Back Office->Subjects->Customers");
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
        genericStep.iSelectMenuOptionToCallScreen("Back Office->Subjects->Customers");
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iEnterValueToTextField(customerId, "CUSTOMER_SOURCE_REF_ID");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "CUSTOMER_NAME", "Matching Customers");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I go to Customer with Organization Unit (orgUnit)
     *
     * @throws Throwable exception
     */
    @When("^I go to Customer with org unit: \"([^\"]*)\"$")
    public void iGoToCustomerWithOrgUnit(String orgUnit) throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Back Office->Subjects->Customers");
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iEnterValueToTextField("* ", "CUSTOMER_SOURCE_REF_ID");
        genericStep.iOpenSectionWithTextIfItIsNotOpened("Supplementary Attributes");
        genericStep.iSelectValueFromDropdownList(orgUnit, "ORGUNIT_ID");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "CUSTOMER_NAME", "Matching Customers");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I go to Customer with id and Organization Unit (orgUnit)
     *
     * @throws Throwable exception
     */
    @When("^I go to Customer with id: \"([^\"]*)\" and org unit: \"([^\"]*)\"$")
    public void iGoToCustomerWithIdAndOrgUnit(String id, String orgUnit) throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Back Office->Subjects->Customers");
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iEnterValueToTextField(id, "CUSTOMER_SOURCE_REF_ID");
        genericStep.iOpenSectionWithTextIfItIsNotOpened("Supplementary Attributes");
        genericStep.iSelectValueFromDropdownList(orgUnit, "ORGUNIT_ID");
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
        genericStep.iSelectMenuOptionToCallScreen("Group Work->All Cases");
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iEnterValueToTextField(caseId, "CASE_IDENTIFIER");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "CASE_NAME", "Matching Cases");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I go to Case with alternate identifier (alternate identifier)
     *
     * @throws Throwable exception
     */
    @When("^I go to Case with alternate identifier: \"([^\"]*)\"$")
    public void iGoToCaseWithAlternateIdentifier(String alternateId) throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Group Work->All Cases");
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iEnterValueToTextField(alternateId, "ALTERNATE_CASE_ID");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "CASE_NAME", "Matching Cases");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I go to Case with name (CASE_NAME)
     *
     * @throws Throwable exception
     */
    @And("^I go to Case with name: \"([^\"]*)\"$")
    public void iGoToCaseWithName(String caseName) throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Group Work->All Cases");
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iEnterValueToTextField(caseName, "NAME");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "CASE_NAME", "Matching Cases");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I go to Case with name (CASE_NAME)
     *
     * @throws Throwable exception
     */
    @And("^I go to Case with name: \"([^\"]*)\" and status: \"([^\"]*)\"$")
    public void iGoToCaseWithNameAndStatus(String caseName, String caseStatus) throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Group Work->All Cases");
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iEnterValueToTextField(caseName, "NAME");
        genericStep.iOpenSectionWithTextIfItIsNotOpened("Supplementary Attributes");
        genericStep.iSelectValueFromDropdownListWithName(caseStatus, "STATUS_ID");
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
        genericStep.iSelectMenuOptionToCallScreen("Group Work->All Alerts");
        iSelectViewWithName("Generic");
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iEnterValueToTextField(alertId, "ALERT_IDENTIFIER");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "ALERT_IDENTIFIER", "Matching Alerts");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I go to Alert with description
     *
     * @throws Throwable exception
     */
    @When("^I go to Alert with description: \"([^\"]*)\"$")
    public void iGoToAlertWithDescription(String description) throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Group Work->All Alerts");
        iSelectViewWithName("Generic");
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iEnterValueToTextField("* ", "ALERT_IDENTIFIER");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iEnterValueToFilterField(description, "Description");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "ALERT_IDENTIFIER", "Matching Alerts");
        genericStep.iWaitForProcessingEnd();
    }

    @When("^I go to Alert with id: \"([^\"]*)\" with view: \"([Generic|Watch List Manager]*)\"$")
    public void iGoToAlertWithIdWithView(String alertId, String view) throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Group Work->All Alerts");
        iSelectViewWithName(view);
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iEnterValueToTextField(alertId, "ALERT_IDENTIFIER");
        genericStep.iClickButtonWithLabel("Search");
        String sectionName;
        if (view.equals("Generic")) {
            sectionName = "Matching Alerts";
        } else {
            sectionName = "Matching WLM Alerts";
        }
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "ALERT_IDENTIFIER", sectionName);
        genericStep.iWaitForProcessingEnd();
    }

    @When("^I assign to me Alert with id: \"([^\"]*)\" relating customerId: \"([^\"]*)\" with view: \"([Generic|Watch "
            + "List Manager]*)\" and go to it$")
    public void iAssignToMeAlertWithIdRelatingCustomerIdWithViewAndGoToIt(String alertId, String customerId,
                                                                          String view) throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Group Work->All Alerts");
        iSelectViewWithName(view);
        String sectionName;
        String fieldName;
        if (view.equals("Generic")) {
            sectionName = "Matching Alerts";
            fieldName = "CUSTOMER_SOURCE_REF_ID";
        } else {
            sectionName = "Matching WLM Alerts";
            fieldName = "SUBJECT_SOURCE_REF_ID";
        }
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iEnterValueToTextField(alertId, "ALERT_IDENTIFIER");
        genericStep.iOpenSectionWithTextIfItIsNotOpened("Linked To");
        genericStep.iEnterValueToTextField(customerId, fieldName);
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnSelectRowCheckBoxInRowInSectionName("1", sectionName);
        genericStep.iClickIconButtonWithHint("Assign To Me");
        genericStep.iWaitForProcessingEnd();
    }

    @When("^I assign to me the current Alert if it is not already assigned to me$")
    public void iAssignToMeTheCurrentAlertIfItIsNotAlreadyAssignedToMe() throws Throwable {
        try {
            genericStep.iSeeKeyActionButtonWithLabel("Assign To Me");
            iClickKeyActionAMLButtonWithLabel("Assign To Me");
        } catch (TimeoutException | NoSuchElementException | ElementNotInteractableException e) {
            try {
                iClickKeyActionWLMButtonWithLabel("Assign To Me");
            } catch (TimeoutException | NoSuchElementException | ElementNotInteractableException ex) {
                System.out.println("Alert is already assigned to the current user");
            }
        }
    }

    @And("^I go to Alert with id: \"([^\"]*)\" relating customerId: \"([^\"]*)\" with view: \"([Generic|Watch List "
            + "Manager]*)\"$")
    public void iGoToAlertWithIdRelatingCustomerIdWithView(String alertId, String customerId, String view)
            throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Group Work->All Alerts");
        iSelectViewWithName(view);
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iEnterValueToTextField(alertId, "ALERT_IDENTIFIER");
        genericStep.iOpenSectionWithTextIfItIsNotOpened("Linked To");
        genericStep.iEnterValueToTextField(customerId, "Alerts.CUSTOMER_SOURCE_REF_ID");
        genericStep.iClickButtonWithLabel("Search");
        String sectionName;
        if (view.equals("Generic")) {
            sectionName = "Matching Alerts";
        } else {
            sectionName = "Matching WLM Alerts";
        }
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "ALERT_IDENTIFIER", sectionName);
        genericStep.iWaitForProcessingEnd();
    }

    @And("^I go to Alert with id: \"([^\"]*)\" relating customerId: \"([^\"]*)\" with view: \"([Generic|Watch List "
            + "Manager]*)\" and assigned to: \"([^\"]*)\"$")
    public void iGoToAlertWithIdRelatingCustomerIdWithViewAndAssignedTo(String alertId, String customerId,
                                                                        String view, String assignedTo)
            throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Group Work->All Alerts");
        iSelectViewWithName(view);
        String sectionName;
        String assignedToFieldName;
        String customerFieldName;
        if (view.equals("Generic")) {
            sectionName = "Matching Alerts";
            assignedToFieldName = "AllAlerts.ASSIGNED_TO";
            customerFieldName = "CUSTOMER_SOURCE_REF_ID";
        } else {
            sectionName = "Matching WLM Alerts";
            assignedToFieldName = "allWlmAlerts.ASSIGNED_TO";
            customerFieldName = "SUBJECT_SOURCE_REF_ID";
        }
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iEnterValueToTextField(alertId, "ALERT_IDENTIFIER");
        genericStep.iEnterValueToTextField(assignedTo, assignedToFieldName);
        genericStep.iOpenSectionWithTextIfItIsNotOpened("Linked To");
        genericStep.iEnterValueToTextField(customerId, customerFieldName);
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnLinkInRowInFieldInSectionName("1", "ALERT_IDENTIFIER", sectionName);
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I go to any Alert with specified type and with main customer name
     *
     * @throws Throwable exception
     */
    @And("^I go to any Alert with type: \"([^\"]*)\" and with main customer name: \"([^\"]*)\"$")
    public void iGoToAnyAlertWithTypeAndCustomerName(String type, String customerName) throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Group Work->All Alerts");
        iSelectViewWithName("Generic");
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iEnterValueToTextField("* ", "ALERT_IDENTIFIER");
        genericStep.iOpenSectionWithTextIfItIsNotOpened("Linked To");
        genericStep.iEnterValueToTextField(customerName,"CUSTOMER_NAME");
        genericStep.iOpenSectionWithTextIfItIsNotOpened("Supplementary Attributes");
        genericStep.iSelectValueFromDropdownListWithName(type, "DOMAIN_ID");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iClickOnFirstUnlockedLinkInFieldInSectionName("ALERT_IDENTIFIER", "Matching Alerts");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I go to any active Alert with specified status, type and with main customer name
     *
     * @throws Throwable exception
     */
    @And("^I go to any active Alert with status: \"([^\"]*)\", type: \"([^\"]*)\" and with main customer name: \""
            + "([^\"]*)\"$")
    public void iGoToAnyActiveAlertWithStatusInTypeAndCustomerName(String status, String type, String customerName)
            throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Group Work->All Alerts");
        iSelectViewWithName("Generic");
        genericStep.iClickButtonWithLabel("Clear");
        iSelectCurrentDateTo();
        genericStep.iOpenSectionWithTextIfItIsNotOpened("Supplementary Attributes");
        genericStep.iSelectValueFromDropdownListWithName(type, "DOMAIN_ID");
        genericStep.iSelectValueFromDropdownListWithName("Active", "ACTIVE_FLAG");
        genericStep.iSelectValueFromDropdownListWithName(status, "STATUS_RESOURCE_KEY");
        genericStep.iOpenSectionWithTextIfItIsNotOpened("Linked To");
        genericStep.iEnterValueToTextField(customerName,"CUSTOMER_NAME");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iWaitForProcessingEnd();
        genericStep.iClickOnFirstUnlockedLinkInFieldInSectionName("ALERT_IDENTIFIER", "Matching Alerts");
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * I go to any active Alert assigned to user with domain (type/sub-type) and active status
     *
     * @throws Throwable exception
     */
    @When("^I go to any active alert assigned to: \"([^\"]*)\" with type: \"([^\"]*)\" and status: \"([^\"]*)\"$")
    public void iGoToAnyActiveAlertWithDomainAndActiveStatus(String assignedTo, String type, String status)
            throws Throwable {
        genericStep.iSelectMenuOptionToCallScreen("Group Work->All Alerts");
        iSelectViewWithName("Generic");
        genericStep.iClickButtonWithLabel("Clear");
        genericStep.iOpenSectionWithTextIfItIsNotOpened("Supplementary Attributes");
        iSelectCurrentDateTo();
        genericStep.iEnterValueToTextField(assignedTo, "AllAlerts.ASSIGNED_TO");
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
        //        genericStep.iHoveOverElementWithTitle("ssign");
        genericStep.iHoveOverSectionWithTitle("collapsibleButtonsOuter");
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
        genericStep.iSelectMenuOptionToCallScreen("Group Work->All Alerts");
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
        genericStep.iSelectMenuOptionToCallScreen("Group Work->All Alerts");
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
        genericStep.iSelectMenuOptionToCallScreen("Group Work->All Alerts");
        iSelectViewWithName("Generic");
        genericStep.iClickButtonWithLabel("Clear");
        iSelectCurrentDateTo();
        genericStep.iClickSectionWithLabel("Supplementary Attributes");
        genericStep.iSelectValueFromDropdownListWithName(type, "DOMAIN_ID");
        genericStep.iSelectValueFromDropdownListWithName("Active", "ACTIVE_FLAG");
        genericStep.iSelectValueFromDropdownListWithName(status, "STATUS_RESOURCE_KEY");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iWaitForProcessingEnd();
        genericStep.iClickOnFirstUnlockedLinkInFieldInSectionName("ALERT_IDENTIFIER","Matching Alerts");
        genericStep.iWaitForProcessingEnd();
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
     * I select last updated current date to
     *
     * @throws Throwable exception
     */
    @And("^I select last updated current date to$")
    public void iSelectLastUpdatedCurrentDateTo() throws Throwable {
        genericStep.iClickCalendarIconButtonWithHint("Last Updated Between To Calendar Control");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Today");
        genericStep.iWaitHereForSeconds("1");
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
     * I select performed current date to
     *
     * @throws Throwable exception
     */
    @And("^I select performed current date to$")
    public void iSelectPerformedCurrentDateTo() throws Throwable {
        genericStep.iClickCalendarIconButtonWithHint("Performed Between To Calendar Control");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Today");
        genericStep.iWaitHereForSeconds("1");
    }

    /**
     * I select Transaction current date to
     *
     * @throws Throwable exception
     */
    @And("^I select transaction current date to$")
    public void iSelectTransactionCurrentDateTo() throws Throwable {
        genericStep.iClickCalendarIconButtonWithHint("Transaction Date Between To Calendar Control");
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Today");
        genericStep.iWaitHereForSeconds("1");
    }

    /**
     * I select performed current date to (Performed between To Calendar Control)
     *
     * @throws Throwable exception
     */
    @And("^I select performed current date to with hint performed between to$")
    public void iSelectPerformedCurrentDateToPerformedBetweenTo() throws Throwable {
        genericStep.iClickCalendarIconButtonPerformedTo();
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Today");
        genericStep.iWaitHereForSeconds("1");
    }

    /**
     * I select performed current date from (Performed between from Calendar Control)
     *
     * @throws Throwable exception
     */
    @And("^I select performed current date from with hint performed between from$")
    public void iSelectPerformedCurrentDateFromPerformedBetweenFrom() throws Throwable {
        genericStep.iClickCalendarIconButtonPerformedFrom();
        genericStep.iWaitHereForSeconds("1");
        genericStep.iClickButtonWithLabel("Today");
        genericStep.iWaitHereForSeconds("1");
    }

    /**
     * I select performed current date from
     *
     * @throws Throwable exception
     */
    @And("^I select performed current date from$")
    public void iSelectPerformedCurrentDateFrom() throws Throwable {
        genericStep.iClickCalendarIconButtonWithHint("Performed Between From Calendar Control");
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

        for (int i = 0; i <= 4; i++) {
            genericStep.iWaitHereForSeconds("60");
            genericStep.iClickRefreshButton();
        }
    }

    /**
     * I wait 60 sec, refresh after rescore x10 times
     *
     * @param value e.g. value="Test1"
     * @throws Throwable exception
     */
    @Then("^I wait and refresh after rescore, check value with name: \"([^\"]*)\"$")
    public void iWaitRefreshAfterRescoreCheckValue(String value) throws Throwable {
        String currentValue = "";
        String xpath = ".//td[@class='cell_CDD_Comment']/textarea[1]";

        for (int i = 0; i <= 5; i++) {
            genericStep.iWaitHereForSeconds("60");
            genericStep.iClickIconButtonWithHint("[Alt+R] Refresh");
            WebElement element = genericStep.utils.waitForElementVisibility(By.xpath(xpath));
            currentValue = element.getText();
            if (currentValue.equals(value)) {
                break;
            }
        }
        assertThat(currentValue).isEqualTo(value);
    }

    /**
     * It selects Subjects tab in Assemble and View Alert Information menu option and calls the given screen (link) [8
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
     * It selects Subjects tab in Assemble and View Case Information menu option and calls the given screen (link)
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
     * It selects Entities tab in Assemble and View Alert Information menu option and calls the given screen (link).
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
     * It selects Entities tab in Assemble and View Case Information menu option and calls the given screen (link).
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
     * It selects Content tab in Assemble and View Alert Information menu option and calls the given screen (link).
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
     * It selects Content tab in Assemble and View Case Information menu option and calls the given screen (link).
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
     * It selects tab in Assemble and View Case Information menu (link).
     *
     * @param tab e.g. tab="Customers
     * @throws Throwable exception
     */
    @And("^I select tab: \"([^\"]*)\" in Assemble and View Case Information menu$")
    public void iSelectTabMenuOptionToCallPage(String tab) throws Throwable {
        genericStep.iHoveOverElementWithTitle("Case Details");
        genericStep.iClickElementInAssembleAndViewInformationWithLabel(tab);
        genericStep.iWaitForProcessingEnd();
    }

    /**
     * It selects tab in Assemble and View Alert Information menu (link).
     *
     * @param tab e.g. tab="Customers
     * @throws Throwable exception
     */
    @And("^I select tab: \"([^\"]*)\" in Assemble and View Alert Information menu$")
    public void iSelectTabMenuOptionToCallPageInAlert(String tab) throws Throwable {
        genericStep.iHoveOverElementWithTitle("Alert Details");
        genericStep.iClickElementInAssembleAndViewInformationWithLabel(tab);
        genericStep.iWaitForProcessingEnd();
    }


    /**
     * It selects text link after click on arrow icon button
     *
     * @param hint e.g. hint="MainActionButton"
     * @param link e.g. link="AML"
     * @throws Throwable exception
     */
    @When("^I click arrow icon button with hint: \"([^\"]*)\" and choose text link: \"([^\"]*)\"$")
    public void iClickArrowIconButtonWithHintAndChooseTextLink(String hint, String link) throws Throwable {
        genericStep.iClickArrowIconButtonWithHint(hint);
        // span has to be set up as 'equals' because otherwise it selects wrong value i.e. WLM - Sanctions and PEP
        // instead of WLM. WLM - Sanction and PEP is first in the dropdown list
        String xpath = String.format("//a[contains(@title,'%s')]//ancestor::ul//following-sibling::ul"
                + "//span[text()= '%s']", hint, link);
        genericStep.iConvertXpathToCssSelectorAndClickOnElementUsingCssSelector(xpath);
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
     * It clicks WLM Payments Key Action Button in Alerts.
     *
     * @param label e.g. label="Assign"
     * @throws Throwable exception
     */
    @When("^I click WLM Payments Key Action button with label: \"([^\"]*)\"$")
    public void iClickWLMPaymentsKeyActionButtonWithLabel(String label) throws Throwable {
        genericStep.iSelectValueFromDropdownListWithName(label, "ACTION_CODE");
        genericStep.iEnterValueToTextField("Test", "COMMENT");
        genericStep.iClickButtonWithLabel("Save");
        genericStep.iWaitForProcessingEnd();
    }


    /**
     * It clicks WLM Batch Alert Key Action Button in Alerts.
     *
     * @param label e.g. label="Assign"
     * @throws Throwable exception
     */
    @When("^I click WLM Key Action button with label: \"([^\"]*)\"$")
    public void iClickKeyActionWLMButtonWithLabel(String label) throws Throwable {
        genericStep.iHoveOverKeyActions();
        genericStep.iClickButtonWithLabel(label);
        genericStep.iWaitForProcessingEnd();
    }


    /**
     * It selects view on screen. Pass '-' if you need a user without view choice i.e. read-only user
     *
     * @param screenName e.g. screenName="Generic"
     * @throws Throwable exception
     */
    @When("^I select View with name: \"([^\"]*)\"$")
    public void iSelectViewWithName(String screenName) throws Throwable {
        if (screenName.equals("-")) {
            System.out.println("No choice of view for particular user");
        } else {
            genericStep.iHoveOverElementWithTitle("Select View");
            genericStep.iClickButtonWithLabel(screenName);
        }
        genericStep.iWaitForProcessingEnd();
    }


    /**
     * I see field as disabled
     *
     * @param fieldName e.g. fieldName="CASE_NARRATIVE"
     * @throws Throwable exception
     */
    @Then("^Field with name: \"([^\"]*)\" is disabled$")
    public void checkIfFieldIsDisabled(String fieldName) {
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
        genericStep.iSeeHtmlAttributeDisabledButtonInIconWithTitle(title);
    }


    @Then("^I see Add, Edit and Delete audit logs for Entity Linking$")
    public void iSeeAddEditAndDeleteAuditLogsForEntityLinking() throws Throwable {
        iSelectContentTabMenuOptionToCallPage("Audit");
        genericStep.iSelectValueFromDropdownListWithName("Add Entity Link", "DNB_ACTION_CASE");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iSeeValueInFieldInRowInSectionName("Add Entity Link", "cell_EIM_AuditLog_Action", "1", "Audit Log");

        genericStep.iSelectValueFromDropdownListWithName("Edit Entity Link", "DNB_ACTION_CASE");
        genericStep.iClickButtonWithLabel("Search");
        genericStep.iSeeValueInFieldInRowInSectionName("Edit Entity Link", "cell_EIM_AuditLog_Action", "1",
                "Audit Log");

        genericStep.iSelectValueFromDropdownListWithName("Delete Entity Link", "DNB_ACTION_CASE");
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
     * @param value e.g. value="Personal" or title="[CASE_ID]"
     * @param title e.g. title="Select View" or title="[CASE_ID]"
     * @throws Throwable exception
     */
    @And("^I click value: \"([^\"]*)\" from toolbar button with name: \"([^\"]*)\"$")
    public void iHoveOverToolbarButton(String value, String title) throws Throwable {
        genericStep.iHoveOverToolbarButton(title);
        genericStep.iClickOnLinkWithText(value);
    }

    /**
     * It clicks value e.g. Peronal in toolbar button with hint: "Create new Associated Party"
     * <p>HTML snippet to inspect: {@code
     * <a title="Select View" class="menuClickPoint" id="EIM_buttonSection_14_context_">
     * <img src="/netreveal/imgs/empty.gif" "="" border="0" alt="Select View">
     * </a>}</p>
     *
     * @throws Throwable exception
     */
    @And("^I reset to default view$")
    public void iResetToDefaultView() throws Throwable {
        genericStep.iClickSpecialViewButton("Select to load a view or reset view to default");
        genericStep.iClickSpecialViewButton("Reset to default view settings");
        genericStep.iWaitForProcessingEnd();
    }
}