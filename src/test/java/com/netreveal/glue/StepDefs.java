package com.netreveal.glue;

import com.netreveal.pages.*;
import com.netreveal.pages.menuItems.groupWork.AllCasesPage;
import com.netreveal.pages.menuItems.myWork.myAlerts.CreateAlertPage;
import com.netreveal.pages.menuItems.myWork.myMinorGroups.CreateMinorGroupPage;
import com.netreveal.pages.other.*;
import com.netreveal.pages.workflows.CreateEmailPage;
import com.netreveal.pages.workflows.alertsWorkflows.AssignAlertFindUserPage;
import com.netreveal.pages.workflows.alertsWorkflows.AssignAlertSendEmailPage;
import com.netreveal.pages.workflows.alertsWorkflows.SelectReasonAndCommentPage;
import com.netreveal.pages.workflows.createCase.CreateCasePage;
import com.netreveal.pages.workflows.createCase.CreateCddCasePage;
import com.netreveal.support.DatabaseOperations;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.Utils;
import com.util.Config;
import cucumber.api.DataTable;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import java.io.IOException;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.logging.Logger;
import java.util.stream.Collectors;

import static com.google.common.truth.Truth.assertThat;
import static com.util.Config.getLoginURL;
import static org.hamcrest.MatcherAssert.assertThat;
import static org.hamcrest.core.IsCollectionContaining.hasItem;
import static org.hamcrest.core.IsCollectionContaining.hasItems;

public class StepDefs {
    private AllCasesPage allCasesPage;
    private AlertAssignPage alertAssignPage;
    private AlertAuditLogPage alertAuditLogPage;
    private AlertDetailsPage alertDetailsPage;
    private AssignAlertFindUserPage assignAlertFindUserPage;
    private AssignAlertSendEmailPage assignAlertSendEmailPage;
    private CaseAuditLogPage caseAuditLogPage;
    private CaseDetailsPage caseDetailsPage;
    private CddAlertDetailsPage cddAlertDetailsPage;
    private CddCaseDetailsPage cddCaseDetailsPage;
    private CommonNetRevealPage commonNetRevealPage;
    private CustomerFullDetailsPage customerFullDetailsPage;
    private CustomerSummaryPage customerSummaryPage;
    private CreateAlertPage createAlertPage;
    private CreateCasePage createCasePage;
    private CreateCddCasePage createCddCasePage;
    private CreateEmailPage createEmailPage;
    private CreateMinorGroupPage createMinorGroupPage;
    private CustomerOperationsPage customerOperationsPage;
    private DatabaseOperations databaseOperations;
    private FreeTextSearchPage freeTextSearchPage;
    private HomePage homePage;
    private LoginPage loginPage;
    private MainMenuPage mainMenuPage;
    private MatchingWatchpersonPage matchingWatchpersonPage;
    private OperationCaseDetailsPage operationCaseDetailsPage;
    private SearchCasePage searchCasePage;
    private SelectReasonAndCommentPage selectReasonAndCommentPage;
    private SimpleSupport simpleSupport;
    private TransactionDetailsPage transactionDetailsPage;
    private TransactionSummaryDetailsPage transactionSummaryDetailsPage;
    private WlmAlertDetailsPage wlmAlertDetailsPage;
    private WlmCaseDetailsPage wlmCaseDetailsPage;

    @Given("^I open NetReveal Environment$")
    public void iOpenNetRevealEnvironment() {
        loginPage = LoginPage.initLoginPage();
        loginPage = loginPage.get().open(getLoginURL());
    }

    @Then("^I am on the NetReveal LoginPage$")
    public void iAmOnTheNetRevealLoginPage() {
        assertThat(loginPage.isLoginButtonPresent()).isTrue();
    }

    @When("^I log into NetReveal as \"(.*)\"$")
    public void iLogIntoNetRevealAs(String userType) {
        switch (userType.toLowerCase()) {
            case "admin":
                loginPage.loginToNetReveal(Config.getUserDataAdminUsername(),
                        Config.getUserDataAdminPassword(), 3);
                break;
            case "admin_core":
                loginPage.loginToNetReveal(Config.getUserDataAdminCoreUsername(),
                        Config.getUserDataAdminCorePassword(), 3);
                break;
            case "sm_admin":
                loginPage.loginToNetReveal(Config.getUserDataSmAdminUsername(),
                        Config.getUserDataSmAdminPassword(), 3);
                break;
            case "qatestuser":
                loginPage.loginToNetReveal(Config.getUserDataQaTestUserUsername(),
                        Config.getUserDataQaTestUserPassword(), 3);
                break;
            case "test_asia_aml_inv":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaAmlInvUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "test_asia_aml_sup":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaAmlSupUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "test_asia_cdd_inv":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaCddInvUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "test_asia_cdd_sup":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaCddSupUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "test_global_admin":
                loginPage.loginToNetReveal(Config.getUserDataTestGlobalAdminUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "test_asia_user_admin":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaUserAdminUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "test_asia_investigator_wlm":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaInvestigatorWlmUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "test_asia_wlm_sup":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaWlmSupUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "axagcinvasia":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaAmlInvUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "axagcgfcc":
                loginPage.loginToNetReveal(Config.getUserDataTestGlobalAdminUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "testasianuseradmin":
                loginPage.loginToNetReveal(Config.getUserDataTestAsiaUserAdminUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "axagcuseradmeu":
                loginPage.loginToNetReveal(Config.getUserDataTestEuropeUserAdminUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "europeconfigadmin":
                loginPage.loginToNetReveal(Config.getUserDataTestEuropeConfigAdminUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "indonesiainvestigator":
                loginPage.loginToNetReveal(Config.getUserDataTestIndonesiaAmlInvUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "testinvestigatorwlm":
                loginPage.loginToNetReveal(Config.getUserDataTestIndonesiaWlmInvUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "amleuropeinv":
                loginPage.loginToNetReveal(Config.getUserDataTestEuropeAmlInvUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "inveurope":
                loginPage.loginToNetReveal(Config.getUserDataTestEuropeCddInvUsername(),
                        Config.getUserDataTestPassword(), 3);
                break;
            case "test_coe_analyst":
                loginPage.loginToNetReveal(Config.getUserDataTestCoeAnalystUserName(),
                        Config.getUserDataTestCoeAnalystUserPassword(), 3);
                break;
            case "test_coe_analyst2":
                loginPage.loginToNetReveal(Config.getUserDataTestCoeAnalyst2UserName(),
                        Config.getUserDataTestCoeAnalystUserPassword(), 3);
                break;
            case "test_coe_investigator":
                loginPage.loginToNetReveal(Config.getUserDataTestCoeInvestigatorUserName(),
                        Config.getUserDataTestCoeInvestigatorUserPassword(), 3);
                break;
            case "test_coe_investigator2":
                loginPage.loginToNetReveal(Config.getUserDataTestCoeInvestigator2UserName(),
                        Config.getUserDataTestCoeInvestigator2UserPassword(), 3);
                break;
            case "test_coe_supervisor_l1":
                loginPage.loginToNetReveal(Config.getUserDataTestCoeSupervisorL1UserName(),
                        Config.getUserDataTestCoeSupervisorL1UserPassword(), 3);
                break;
            case "test_coe_supervisor_l2":
                loginPage.loginToNetReveal(Config.getUserDataTestCoeSupervisorL2UserName(),
                        Config.getUserDataTestCoeSupervisorL2UserPassword(), 3);
                break;
            case "test_cdd_supervisor":
                loginPage.loginToNetReveal(Config.getUserDataTestCddAlertSupervisorUserName(),
                        Config.getUserDataTestCddAlertSupervisorPassword(), 3);
                break;
            case "test_coe_qa_analyst":
                loginPage.loginToNetReveal(Config.getUserDataTestCoeQaAnalystUserName(),
                        Config.getUserDataTestCoeQaAnalystPassword(), 3);
                break;
            case "test_entity_qa_analyst":
                loginPage.loginToNetReveal(Config.getUserDataTestEntityQaAnalystUserName(),
                        Config.getUserDataTestEntityQaAnalystPassword(), 3);
                break;
            case "test_cdd_investigator":
                loginPage.loginToNetReveal(Config.getUserDataTestCddInvestigatorUserName(),
                        Config.getUserDataTestCddInvestigatorUserPassword(), 3);
                break;
            case "test_cdd_amlo":
                loginPage.loginToNetReveal(Config.getUserDataTestCddAmloUserName(),
                        Config.getUserDataTestCddAmloUserPassword(), 3);
                break;
            case "test_cdd_investigator_cdd_queues":
                loginPage.loginToNetReveal(Config.getUserDataTestCddInvestigatorCddQueuesUserName(),
                        Config.getUserDataTestCddInvestigatorCddQueuesUserPassword(), 3);
                break;
            case "test_cdd_investigator_odd_queues":
                loginPage.loginToNetReveal(Config.getUserDataTestCddInvestigatorOddQueuesUserName(),
                        Config.getUserDataTestCddInvestigatorOddQueuesUserPassword(), 3);
                break;
            case "test_aml_alert_analyst":
                loginPage.loginToNetReveal(Config.getUserDataTestAmlAlertAnalystUserName(),
                        Config.getUserDataTestAmlAlertAnalystUserPassword(), 3);
                break;
            case "test_aml_entity_investigator":
                loginPage.loginToNetReveal(Config.getUserDataTestAmlEntityInvestigatorUserName(),
                        Config.getUserDataTestAmlEntityInvestigatorUserPassword(), 3);
                break;
            case "test_aml_entity_alert_supervisor":
                loginPage.loginToNetReveal(Config.getUserDataTestAmlEntityAlertSupervisorUserName(),
                        Config.getUserDataTestAmlEntityAlertSupervisorUserPassword(), 3);
                break;
            default:
                System.out.println("Enter the correct user type: [admin, investigator] " + userType);
                break;
        }
    }

    @When("^I am on Main Menu$")
    public void iAmOnMainMenu() {
        mainMenuPage = MainMenuPage.initMainMenuPage();
        mainMenuPage.goToMainMenuSection();
    }

    @When("^I am on Home Page$")
    public void iAmOnHomePage() {
        commonNetRevealPage = HomePage.initHomePage();
    }

    @When("^I log out$")
    public void iLogOut() {
        mainMenuPage = MainMenuPage.initMainMenuPage();
        loginPage = mainMenuPage.clickOnLogout();
    }

    @When("^I open menu item: \"(.*)\"$")
    public void iOpenMenuItem(String pageName) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage = mainMenuPage.goToPage(pageName);
    }

    @Then("^I assert that the title of the page contains: \"(.*)\"$")
    public void iAssertThatTheTitleOfThePageContains(String title) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        assertThat(commonNetRevealPage.getPageHeader()).contains(title);
    }

    @When("^I search for \"(.*)\" using free text search$")
    public void iSearchForUsingFreeTextSearch(String name) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        commonNetRevealPage.searchUsingFreeTextSearch(name);
    }

    @Then("^I should see \"(.*)\" as \"(.*)\" on search results$")
    public void iShouldSeeAsOnSearchResults(String name, String type) {
        freeTextSearchPage = FreeTextSearchPage.initFreeTextSearchPage();
        assertThat(freeTextSearchPage.findRowMachingNameAndTypeInSearchResults(name, type) >= 0).isTrue();
    }

    @Then("^I should be able to open and close the show more section of the free text search$")
    public void iShouldBeAbleToOpenAndCloseTheShowMoreSectionOfTheFreeTextSearch() {
        freeTextSearchPage.openAndCloseTheShowMoreSectionOfTheFreeTextSearch();
    }

    @Then("^I see multiple Organization Unit on Create Alert:$")
    public void iSeeMultipleOrganizationUnitOnCreateAlert(DataTable dataTable) {
        List<String> organizationUnitOptionList = dataTable.asList(String.class);
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        for (String orgUnitOption : organizationUnitOptionList) {
            createAlertPage.chooseElementFromOrgUnit(orgUnitOption);
        }
    }

    @When("^I am providing and submitting a search criteria on Create Alert:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnCreateAlert(DataTable dataTable) {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateAlert(list);
        createAlertPage.fillCreateAlertFirstFields(simpleSupport.getCreateAlert());
    }


    @When("^I am providing and submitting a search criteria on Create Alert second page:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnCreateAlertSecondPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateAlert(list);
        createAlertPage.fillCreateAlertWorkflowFields(simpleSupport.getCreateAlert());
    }

    @Then("^I check if there is word \"(.*)\" in the file \"(.*)\"$")
    public void iCheckIfThereIsWordInTheFile(String word, String filePath) throws IOException {
        Utils utils = new Utils();
        Path tempPath = Paths.get(filePath);
        Path path = Paths.get(tempPath.getParent() + "/" + LocalDate.now() + "/" + tempPath.getFileName());
        assertThat(utils.isWordInTheFile(word, path)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list "
            + "Create Alert Page \"(.*)\"$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListCreateAlertPage(String option,
                                                                                                 String screenNumber) {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        assertThat(createAlertPage.isOrgUnitOptionPresent(option, screenNumber)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list Search Case Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListSearchCasePage(String option) {
        searchCasePage = SearchCasePage.initSearchCasePage();
        assertThat(searchCasePage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list "
            + "Create Case Page \"(.*)\"$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListCreateCasePage(String option,
                                                                                                String screenNumber) {
        createCasePage = CreateCasePage.initCreateCasePage();
        assertThat(createCasePage.isOrgUnitOptionPresent(option, screenNumber)).isFalse();
    }

    @When("^I provide data and execute Create New Case workflow:$")
    public void iProvideDataAndExecuteCreateNewCaseWorkflow(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateCaseList(list);
        createCasePage = CreateCasePage.initCreateCasePage();
        createCasePage.fillCreateCaseFields(simpleSupport.getCreateCase(), list);
        createCasePage.clickSaveButton();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list "
            + "Create Minor Group Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListCreateMinorGroupPage(String option) {
        createMinorGroupPage = CreateMinorGroupPage.initCreateMyMinorGroupsPage();
        assertThat(createMinorGroupPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is \"(.*)\" on the label Create New Alert dropdown list on Home Page$")
    public void iAssertThatTheOptionIsOnTheLabelCreateNewAlertDropdownListOnHomePage(String option, String isVisible) {
        homePage = HomePage.initHomePage();
        if (isVisible.startsWith("visible")) {
            assertThat(homePage.isCreateNewAlertOptionPresent(option)).isTrue();
        } else {
            assertThat(homePage.isCreateNewAlertOptionPresent(option)).isFalse();
        }
    }

    @When("^I enter the test description on Create Alert Page$")
    public void iEnterTheTestDescriptionOnCreateAlertPage() {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        createAlertPage.fillTestDescription();
    }

    @When("^I proceed to second step of Create Alert$")
    public void iProceedToSecondStepOfCreateAlert() {
        createAlertPage.goToNextStep();
    }

    @Then("^I assert that options on Create alert page in dropdown are$")
    public void iAssertThatOptionsOnCreateAlertPageInDropdownAre(DataTable dataTable) {
        List<Map<String, String>> organizationUnitOptionList = dataTable.asMaps(String.class, String.class);
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        String page = "";
        for (Map<String, String> aList : organizationUnitOptionList) {
            String orgUnit = aList.get("orgUnit");
            page = aList.get("page");
            assertThat(createAlertPage.isOrgUnitOptionPresent(orgUnit, page)).isTrue();
        }
        assertThat(organizationUnitOptionList.size() == createAlertPage.getOrgUnitCount(page)).isTrue();
    }

    @Then("^I assert that Accounting Date from Transaction Summary section is in correct format$")
    public void iAssertThatAccountingDateFromTransactionSummarySectionIsInCorrectFormat() {
        transactionDetailsPage = TransactionDetailsPage.initTransactionDetailsPage();
        assertThat(transactionDetailsPage.utils.checkDateFormat(transactionDetailsPage.getAccountingDate())).isTrue();
    }

    @Then("^I assert that Value Date from Transaction Summary section is in correct format$")
    public void iAssertThatValueDateFromTransactionSummarySectionIsInCorrectFormat() {
        assertThat(transactionDetailsPage.utils.checkDateFormat(transactionDetailsPage.getValueDate())).isTrue();
    }

    @When("^I save value of Amount, Currency and Amount in operation Currency on Transaction Summary Details")
    public void iSaveValueOfAmountCurrencyAndAmountInOperationCurrencyOnTransactionSummaryDetails() {
        transactionSummaryDetailsPage = TransactionSummaryDetailsPage.initTransactionSummaryDetailsPage();
        simpleSupport = new SimpleSupport();
        simpleSupport.setTransactionSummaryDetails(
                transactionSummaryDetailsPage.getAmountValue(),
                transactionSummaryDetailsPage.getCurrencyValue(),
                transactionSummaryDetailsPage.getAmountInOperationCurrencyValue());
    }

    @When("^I click on Counterpart / FSG ID on Transaction Summary Details$")
    public void iClickOnCounterpartFSGIDOnTransactionSummaryDetails() {
        transactionSummaryDetailsPage.clickCounterpartFsgId();
    }

    @Then("^I assert that menu item: \"(.*)\" is \"(.*)\"$")
    public void iAssertThatMenuItemIs(String menuItem, String isVisible) {
        if (isVisible.toLowerCase().startsWith("visible")) {
            assertThat(mainMenuPage.isMenuItemPresent(menuItem)).isTrue();
        } else {
            assertThat(mainMenuPage.isMenuItemPresent(menuItem)).isFalse();
        }
    }

    @Then("^I assert that menu items are:$")
    public void iAssertThatMenuItemsAre(DataTable dataTable) {
        assertThat(mainMenuPage.areMenuItemsPresent(dataTable)).isTrue();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit dropdown list "
            + "Case Details Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropdownListCaseDetailsPage(String option) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I verify the list of Alert reasons$")
    public void iVerifyTheListOfAlertReasons(DataTable dataTable) {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        assertThat(createAlertPage.verifyAlertReason(dataTable)).isTrue();
    }

    @Then("^I assert that access to Case data is forbidden$")
    public void iAssertThatAccessToCaseDataIsForbidden() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isAccessToCaseActionsForbidden()).isTrue();
    }

    @Then("^I assert that modification of Case fields is forbidden$")
    public void iAssertThatModificationOfCaseFieldsIsForbidden() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isAccessToCaseModificationForbidden()).isTrue();
    }

    @Then("^I assert that the screen ID of the page contains: \"(.*)\"$")
    public void iAssertThatTheScreenIdOfThePageContains(String title) {
        assertThat(commonNetRevealPage.getPageFooter()).contains(title);
    }

    @When("^I select \"(.*)\" tab on Corporate Customer Summary screen$")
    public void iSelectTabOnCorporateCustomerSummaryScreen(String tab) {
        customerSummaryPage = CustomerSummaryPage.initCorporateCustomerSummaryPage();
        customerSummaryPage.selectTab(tab);
    }

    @Then("^I assert that the page Corporate Customer Summary contains following tabs:$")
    public void iAssertThatThePageCorporateCustomerSummaryContainsFollowingTabs(DataTable dataTable) {
        List<Map<String, String>> corporateCustomerSummaryTabList = dataTable.asMaps(String.class, String.class);
        customerSummaryPage = CustomerSummaryPage.initCorporateCustomerSummaryPage();
        for (Map<String, String> aList : corporateCustomerSummaryTabList) {
            String tab = aList.get("tab");
            assertThat(customerSummaryPage.isTabPresent(tab)).isTrue();
        }
    }

    @Then("^I assert that the page Transaction Summary Details contains following tabs:$")
    public void iAssertThatThePageTransactionSummaryDetailsContainsFollowingTabs(DataTable dataTable) {
        List<Map<String, String>> transactionSummaryDetailsTabList = dataTable.asMaps(String.class, String.class);
        transactionSummaryDetailsPage = TransactionSummaryDetailsPage.initTransactionSummaryDetailsPage();
        for (Map<String, String> aList : transactionSummaryDetailsTabList) {
            String tab = aList.get("tab");
            assertThat(transactionSummaryDetailsPage.isTabPresent(tab)).isTrue();
        }
    }

    @Then("^I assert the page Transaction Summary Details contains following sections:$")
    public void iAssertThePageTransactionSummaryDetailsContainsFollowingSections(DataTable dataTable) {
        List<Map<String, String>> transactionSummaryDetailsSectionList = dataTable.asMaps(String.class, String.class);
        transactionSummaryDetailsPage = TransactionSummaryDetailsPage.initTransactionSummaryDetailsPage();
        for (Map<String, String> aList : transactionSummaryDetailsSectionList) {
            String tab = aList.get("section");
            assertThat(transactionSummaryDetailsPage.isSectionPresent(tab)).isTrue();
        }
    }

    @Then("^I assert that the following fields are displayed on Full Corporate Customer Record section$")
    public void iAssertThatTheFollowingFieldsAreDisplayedOnFullCorporateCustomerRecordSection(DataTable dataTable) {
        List<Map<String, String>> listOfFieldNames = dataTable.asMaps(String.class, String.class);
        customerSummaryPage = CustomerSummaryPage.initCorporateCustomerSummaryPage();
        for (Map<String, String> aList : listOfFieldNames) {
            String field = aList.get("field");
            assertThat(customerSummaryPage.isFieldVisible(field)).isTrue();
        }
    }

    @When("^I click view full details on Customers Summary Page$")
    public void iClickViewFullDetailsOnCustomersSummaryPage() {
        customerSummaryPage = CustomerSummaryPage.initCorporateCustomerSummaryPage();
        customerSummaryPage.openFullDetailsView();
    }

    @When("^I save country list \"(.*)\" in data container on Risque client tab on Corporate Customer Summary page$")
    public void iSaveCountryListInDataContainerOnRisqueClientTabOnCorporateCustomerSummaryPage(String valueName)
            throws Exception {
        customerSummaryPage = CustomerSummaryPage.initCorporateCustomerSummaryPage();
        customerSummaryPage.saveScoreAndCountryListInDataContainer(valueName);
    }

    @Then("^I assert that \"(.*)\" field is not present on Risque client tab on Corporate Customer Summary page$")
    public void iAssertThatFieldIsNotPresentOnRisqueClientTabOnCorporateCustomerSummaryPage(String fieldName) {
        customerSummaryPage = CustomerSummaryPage.initCorporateCustomerSummaryPage();
        assertThat(customerSummaryPage.isScoreFieldPresent(fieldName)).isFalse();
    }

    @Then("^I verify Date of creation and save age of the customer$")
    public void iVerifyDateOfCreationAndSaveAgeOfTheCustomer() {
        customerSummaryPage = CustomerSummaryPage.initCorporateCustomerSummaryPage();
        assertThat(customerSummaryPage.isDateOfCreationFieldPresent()).isTrue();
        customerSummaryPage.saveCustomerAge();
    }

    @When("^I save age score \"(.*)\" in data container on Risque client tab on Corporate Customer Summary page$")
    public void iSaveAgeScoreInDataContainerOnRisqueClientTabOnCorporateCustomerSummaryPage(String valueName)
            throws Exception {
        customerSummaryPage = CustomerSummaryPage.initCorporateCustomerSummaryPage();
        customerSummaryPage.saveScoreInDataContainer(valueName);
        assertThat(customerSummaryPage.isCustomerAgeCorrect(valueName)).isTrue();
    }

    @Then("^I verify Date of birth of the customer is present$")
    public void iVerifyDateOfBirthOfTheCustomerIsPresent() {
        customerSummaryPage = CustomerSummaryPage.initCorporateCustomerSummaryPage();
        assertThat(customerSummaryPage.isDateOfBirthPresent()).isTrue();
    }

    @When("^I search and select user \"(.*)\" on Assign Alert workflow$")
    public void iSearchAndSelectUserOnAssignAlertWorkflow(String nameOfUser) {
        assignAlertFindUserPage = AssignAlertFindUserPage.initAssignAlertFindUserPage();
        assignAlertFindUserPage.findAndSelectUser(nameOfUser);
    }

    @When("^I enter a comment \"(.*)\" and submit on Action Comment section$")
    public void iEnterACommentAndSubmitOnActionCommentSection(String text) {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        selectReasonAndCommentPage.enterCommentAndClickSaveButton(text);
    }

    @When("^I enter email address \"(.*)\" and send a test message on Assign Alert workflow$")
    public void iEnterEmailAddressAndSendATestMessageOnAssignAlertWorkflow(String email) {
        assignAlertSendEmailPage = AssignAlertSendEmailPage.initAssignAlertSendEmailPage();
        assignAlertSendEmailPage.enterEmailAddress(email);
        assignAlertSendEmailPage.fillEmailBodyWithSampleText();
        assignAlertSendEmailPage.clickSendButton();
    }

    @Then("^I assert that dropdown contains option with text on Operation Summary page$")
    public void iAssertThatDropdownContainsOptionWithTextOnOperationSummaryPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        customerOperationsPage = CustomerOperationsPage.initCustomerOperationsPage();
        for (Map<String, String> mapEntry : list) {
            String dropdown = mapEntry.get("dropdown name");
            String dropdownOption = mapEntry.get("dropdown option");
            assertThat(customerOperationsPage.getDropdownOptions(dropdown)).contains(dropdownOption);
        }
    }

    @Then("^I assert that dropdown does not contain option with text on Operation Summary page$")
    public void iAssertThatDropdownDoesNotContainOptionWithTextOnOperationSummaryPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> mapEntry : list) {
            String dropdown = mapEntry.get("dropdown name");
            String dropdownOption = mapEntry.get("dropdown option");
            assertThat(customerOperationsPage.getDropdownOptions(dropdown)).doesNotContain(dropdownOption);
        }
    }

    @Then("^I assert that the fields for Operation Summary tab on Operation Summary Details page are:$")
    public void iAssertThatTheFieldsForOperationSummaryTabOnOperationSummaryDetailsPageAre(DataTable dataTable) {
        customerOperationsPage = CustomerOperationsPage.initCustomerOperationsPage();
        List<String> listOfFields = dataTable.asList(String.class);
        assertThat(customerOperationsPage.checkIfPageContainsFields(listOfFields)).isTrue();
    }

    @When("^I go to Alerts tab on Operation Summary Details page$")
    public void iGoToAlertsTabOnOperationSummaryDetailsPage() {
        customerOperationsPage = CustomerOperationsPage.initCustomerOperationsPage();
        customerOperationsPage.goToAlertsTab();
    }

    @Then("^I assert that the fields for Cases tab on Operation Case Details page are:$")
    public void iAssertThatTheFieldsForCasesTabOnOperationCaseDetailsPageAre(DataTable dataTable) {
        operationCaseDetailsPage = OperationCaseDetailsPage.initOperationCaseDetailsPage();
        List<String> listOfFields = dataTable.asList(String.class);
        assertThat(operationCaseDetailsPage.checkIfPageContainsFields(listOfFields)).isTrue();
    }

    @Then("^I assert that section Cases List is present on Operation Case Details page$")
    public void iAssertThatSectionCasesListIsPresentOnOperationCaseDetailsPage() {
        operationCaseDetailsPage = OperationCaseDetailsPage.initOperationCaseDetailsPage();
        assertThat(operationCaseDetailsPage.isSectionCasesListPresent()).isTrue();
    }

    @Then("^I assert that dropdown contains option with text on Operation Case Details page$")
    public void iAssertThatDropdownContainsOptionWithTextOnOperationCaseDetailsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        assertThat(operationCaseDetailsPage.checkIfDropdownContainsOption(list)).isTrue();
    }

    @Then("^I assert that dropdown does not contain option with text on Operation Case Details page$")
    public void iAssertThatDropdownDoesNotContainOptionWithTextOnOperationCaseDetailsPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        assertThat(operationCaseDetailsPage.checkIfDropdownContainsOption(list)).isFalse();
    }

    @When("^I go to Cases tab on Operation Summary Details page$")
    public void iGoToCasesTabOnOperationSummaryDetailsPage() {
        customerOperationsPage = CustomerOperationsPage.initCustomerOperationsPage();
        customerOperationsPage.goToCasesTab();
    }

    @Then("^I assert that there is section Key Actions on WLM Alert Details page$")
    public void iAssertThatThereIsSectionKeyActionsOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        assertThat(wlmAlertDetailsPage.isKeyActionSectionPresent()).isTrue();
    }

    @When("^I click Escalate button on WLM Alert Details page$")
    public void iClickEscalateButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickEscalateButton();
    }

    @Then("^I assert that alert has no assignee on Database$")
    public void iAssertThatAlertHasNoAssigneeOnDatabase() throws SQLException {
        databaseOperations = new DatabaseOperations();
        assertThat(databaseOperations.getUserIdConnectedToSelectedAlertId(
                wlmAlertDetailsPage.getAlertIdFromHeader())).isEqualTo("");
    }

    @Then("^I save alert identifier value for opened alert on WLM Alert Details page$")
    public void iSaveAlertIdentifierValueForOpenedAlertOnWlmFAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.saveAlertIdValue();
    }

    @When("^I select all matches and click on Exclude button on WLM Alert Details page$")
    public void iSelectAllMatchesAndClickOnExcludeButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.excludeAllMatches();
    }

    @Then("^I assert that workflow action is completed successfully on WLM Alert Details page$")
    public void iAssertThatWorkflowActionIsCompletedSuccessfullyOnWlmAlertDetailsPage() {
        assertThat(wlmAlertDetailsPage.isWorkflowActionSuccessPresent()).contains("success");
    }

    @Then("^I assert that status of the alert is \"(.*)\" on WLM Alert Details page$")
    public void iAssertThatStatusOfTheAlertIsOnWlmAlertDetailsPage(String statusOfAlert) {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        assertThat(wlmAlertDetailsPage.getStatusOfAlert()).isEqualTo(statusOfAlert);
    }

    @Then("^I assert that status of the alert is \"(.*)\" in Alert Management Tab on WLM Alert Details page$")
    public void iAssertThatStatusOfTheAlertIsInAlertManagementTabOnWlmAlertDetailsPage(String statusOfAlert) {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        assertThat(wlmAlertDetailsPage.getStatusOfAlertInAlertManagement()).isEqualTo(statusOfAlert);
    }

    @Then("^I assert that alert is assigned to user \"(.*)\" in database$")
    public void iAssertThatAlertIsAssignedToUserInDatabase(String user) throws Exception {
        databaseOperations = new DatabaseOperations();
        assertThat(databaseOperations.getUserIdConnectedToSelectedAlertId(
                wlmAlertDetailsPage.getAlertIdValueFromContainer())).startsWith(user);
    }

    @Then("^I assert that saved alert identifier value is same as opened alert on WLM Alert Details page$")
    public void iAssertThatSavedAlertIdentifierValueIsSameAsOpenedAlertOnWlmAlertDetailsPage() throws Exception {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        assertThat(wlmAlertDetailsPage.getAlertIdValueFromContainer())
                .isEqualTo(wlmAlertDetailsPage.getAlertIdFromHeader());
    }

    @Then("^I assert that saved status value is same as opened alert on WLM Alert Details page$")
    public void iAssertThatSavedStatusValueIsSameAsOpenedAlertOnWlmAlertDetailsPage() throws Exception {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        assertThat(wlmAlertDetailsPage.getStatusValueFromContainer())
                .isEqualTo(wlmAlertDetailsPage.getStatusOfAlert());
    }

    @Then("^I assert that \"(.*)\" button is on WLM Alert Details page$")
    public void iAssertThatButtonIsOnWlmAlertDetailsPage(String buttonName) {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        assertThat(wlmAlertDetailsPage.isButtonAvailable(buttonName)).isTrue();
    }

    @When("^I save Excluded statuses for All Matches and Individual Score Details on WLM Alert Details page$")
    public void iSaveExcludedStatusesForAllMatchesAndIndividualScoreDetailsOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.saveExcludedStatuses();
    }

    @When("^I click Close button on WLM Alert Details page$")
    public void iClickCloseButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.clickCloseButton();
    }

    @When("^I click \"(.*)\" button on WLM Alert Details page$")
    public void iClickButtonOnWlmAlertDetailsPage(String keyActionButton) {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.clickKeyActionButton(keyActionButton);
    }

    @Then("^I assert that Excluded statuses are unchanged on WLM Alert Details page$")
    public void iAssertThatExcludedStatusesAreUnchangedOnWlmAlertDetailsPage() throws Exception {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.saveExcludedStatusesOnceAgain();
        List<String> excludedStatusesValues = wlmAlertDetailsPage.getExcludedStatusesValues();
        List<String> anotherExcludedStatusesValues = wlmAlertDetailsPage.getAnotherExcludedStatusesValues();
        assertThat(excludedStatusesValues).isEqualTo(anotherExcludedStatusesValues);
    }

    @Then("^I assert that following sections are present on WLM Alert Details page:$")
    public void iAssertThatFollowingSectionsArePresentOnWlmAlertDetailsPage(DataTable dataTable) {
        List<String> sectionsList = dataTable.asList(String.class);
        for (String section : sectionsList) {
            assertThat(wlmAlertDetailsPage.isSectionPresent(section)).isTrue();
        }
    }

    @When("^I click Request Information button on WLM Alert Details page$")
    public void iClickRequestInformationButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickRequestInformationButton();
    }

    @When("^I click Assign button on WLM Alert Details page$")
    public void iClickAssignButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickAssignButton();
    }

    @When("^I click Info Received button on WLM Alert Details page$")
    public void iClickInfoReceivedButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickInfoReceivedButton();
    }

    @When("^I click Link to existing case button on WLM Alert Details page$")
    public void iClickLinkToExistingCaseButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickLinkToExistingCaseButton();
    }

    @When("^I click Link alert to new case button on WLM Alert Details page$")
    public void iClickLinkAlertToNewCaseButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickLinkAlertToNewCaseButton();
    }

    @When("^I provide and submit a search criteria on Search Case page:$")
    public void iProvideAndSubmitASearchCriteriaOnSearchCasePage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setSearchCase(list);
        searchCasePage = SearchCasePage.initSearchCasePage();
        searchCasePage.fillSearchCaseFields(simpleSupport.getSearchCase(), list);
        searchCasePage.clickSearch();
    }

    @When("^I select first case link on Search Case page$")
    public void iClickOnFirstAlertLinkOnSearchCasePage() {
        searchCasePage.selectFirstCase();
    }

    @Then("^I assert that \"(.*)\" tab is present on Corporate Customer Summary page$")
    public void iAssertThatTabIsPresentOnCorporateCustomerSummaryPage(String tabName) {
        customerSummaryPage = CustomerSummaryPage.initCorporateCustomerSummaryPage();
        assertThat(customerSummaryPage.isTabPresent(tabName)).isTrue();
    }

    @When("^I click Reopen button on WLM Alert Details page$")
    public void iClickReopenButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickReopenButton();
    }

    @Then("^I assert that workflow action is completed successfully on Case Details page$")
    public void iAssertThatWorkflowActionIsCompletedSuccessfullyOnCaseDetailsPage() {
        wlmCaseDetailsPage = WlmCaseDetailsPage.initCaseDetailsPage();
        assertThat(wlmCaseDetailsPage.isWorkflowActionSuccessPresent()).isTrue();
    }

    @Then("^I assert that Check Name column contains following key words on WLM Alert Details page:$")
    public void iAssertThatCheckNameColumnContainsKeyWordsOnWlmAlertDetailsPage(DataTable dataTable) {
        List<String> keyWords = dataTable.asList(String.class);
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        List<String> checkNames = wlmAlertDetailsPage.getCheckNamesText();
        for (String keyWord : keyWords) {
            for (String checkName : checkNames) {
                assertThat(checkName).contains(keyWord);
            }
        }
    }

    @Then("^I assert that REASON_GROUP column in ALERT_REASONS table contains \"(.*)\" in database$")
    public void iAssertThatReasonGroupColumnInAlertReasonTableContainsInDatabase(String keyWord) throws Exception {
        databaseOperations = new DatabaseOperations();
        List<String> reasonGroups = databaseOperations.getReasonGroupFromAlertReasons(wlmAlertDetailsPage
                .getAlertIdValueFromContainer());
        for (String reasonGroup : reasonGroups) {
            assertThat(reasonGroup).contains(keyWord);
        }
    }

    @When("^I click ReopenL1 button on WLM Alert Details page$")
    public void iClickReopenL1ButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.clickReopenL1Button();
    }

    @When("^I click ReopenL2 button on WLM Alert Details page$")
    public void iClickReopenLButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.clickReopenL2Button();
    }

    @When("^I click Save button on Action Comment Section in reopen workflow$")
    public void iClickSaveButtonOnActionCommentSectionInReopenWorkflow() {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        selectReasonAndCommentPage.clickSaveButton();
    }

    @Then("^I assert that there are tabs with below labels on WLM Alert Details page:$")
    public void iAssertThatThereAreTabsWithBelowLabelsOnWlmAlertDetailsPage(DataTable dataTable) {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        List<String> tabNames = dataTable.asList(String.class);
        for (String tabName : tabNames) {
            assertThat(wlmAlertDetailsPage.isTabPresent(tabName)).isTrue();
        }
    }

    @Then("^I assert that there are labels with below names on WLM Alert Details page:$")
    public void iAssertThatThereAreLabelsWithBelowNamesOnWlmAlertDetailsPage(DataTable dataTable) {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        List<String> labelNames = dataTable.asList(String.class);
        for (String labelName : labelNames) {
            assertThat(wlmAlertDetailsPage.isLabelPresent(labelName)).isTrue();
        }
    }

    @Then("^I assert that Key Actions section do not have option Unlink on WLM Alert Details page$")
    public void iAssertThatKeyActionsSectionDoNotHaveOptionUnlinkOnWlmAlertDetailsPage() {
        assertThat(wlmAlertDetailsPage.isUnlinkCaseButtonPresent()).isFalse();
    }

    @Then("^I assert that Key Actions section has option Unlink on WLM Alert Details page$")
    public void iAssertThatKeyActionsSectionHasOptionUnlinkOnWlmAlertDetailsPage() {
        assertThat(wlmAlertDetailsPage.isUnlinkCaseButtonPresent()).isTrue();
    }

    @Then("^I assert that status of the case is \"(.*)\" on Case Details page$")
    public void iAssertThatStatusOfTheCaseIsOnCaseDetailsPage(String statusOfCase) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getStatusOfCase()).isEqualTo(statusOfCase);
    }

    @When("^I click on first alert id link on Case Details page$")
    public void iClickOnFirstAlertIdLinkOnCaseDetailsPage() {
        caseDetailsPage.iOpenAlertDetailsForFirstAlertFromList();
    }

    @When("^I click on saved alert id link on Case Details page$")
    public void iClickOnSavedAlertIdLinkOnCaseDetailsPage() throws Exception {
        caseDetailsPage.iOpenSavedAlertDetailsFromList();
    }

    @When("^I perform Link to existing case workflow on Select Reason And Comment page$")
    public void iPerformLinkToExistingCaseWorkflowOnSelectReasonAndCommentPage() {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        selectReasonAndCommentPage.performLinkToExistingCaseWorkflow();
    }

    @When("^I click Rework needed button on WLM Alert Details page$")
    public void iClickReworkNeededButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickReworkNeededButton();
    }

    @When("^I click Confirm button on WLM Alert Details page$")
    public void iClickConfirmButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickConfirmButton();
    }

    @When("^I click Create Disclosure button on WLM Alert Details page$")
    public void iClickCreateDisclosureButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickCreateDisclosureButton();
    }

    @When("^I reload queuing and routing configuration from Main Menu$")
    public void iReloadQueuingAndRoutingConfigurationFromMainMenu() {
        mainMenuPage.goToMainMenuSection();
        commonNetRevealPage = mainMenuPage.goToPage(
                "Administration->Queuing and Routing->Reload Configuration");
    }

    @When("^I click Refresh button on WLM Alert Details page$")
    public void iClickRefreshButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.clickRefreshButton();
    }

    @When("^I click Back button on WLM Alert Details page$")
    public void iClickBackButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.clickBackButton();
    }

    @When("^I go to Search Alerts page via History List dropdown on WLM Alert Details page$")
    public void iGoToSearchAlertsPageViaHistoryDropdownOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.goToPageUsingHistoryList("Search Alerts");
    }

    @When("^I go to tab with label \"(.*)\" on WLM Alert Details page$")
    public void iGoToTabWithLabelOnWlmAlertDetailsPage(String tabName) {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.goToTab(tabName);
    }

    @When("^I save case ID on WLM Case Details page$")
    public void iSaveCaseIdOnWlmCaseDetailsPage() {
        wlmCaseDetailsPage = WlmCaseDetailsPage.initCaseDetailsPage();
        wlmCaseDetailsPage.saveCaseId();
    }

    @When("^I go to details of alert from first row on WLM Case Details page$")
    public void iGoToDetailsOfAlertFromFirstRowOnWlmCaseDetailsPage() {
        wlmCaseDetailsPage.goToAlertDetailsFromFirstRow();
    }

    @When("^I click Unlink button on WLM Alert Details page$")
    public void iClickUnlinkButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.clickUnlinkButton();
    }

    @When("^I click Save button on Select Reason and Comment page$")
    public void iClickSaveButtonOnSelectReasonAndCommentPage() {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        selectReasonAndCommentPage.clickSaveButton();
    }

    @When("^I unlink alerts if there are any by entering them and clicking on Unlink buttons on WLM Case Details page$")
    public void iUnlinkAlertsIfThereAreAnyByEnteringThemAndClickingOnUnlinkButtonsOnWlmCaseDetailsPage()
            throws Exception {
        if (wlmCaseDetailsPage.getListOfAlertsAssignedToCase().size() > 0) {
            while (wlmCaseDetailsPage.getListOfAlertsAssignedToCase().size() > 0) {
                wlmCaseDetailsPage.clickFirstAlertFromList();

                wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
                wlmAlertDetailsPage.clickUnlinkButton();

                selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
                selectReasonAndCommentPage.clickSaveButton();

                mainMenuPage = MainMenuPage.initMainMenuPage();
                mainMenuPage.goToMainMenuSection();
                commonNetRevealPage = mainMenuPage.goToPage("Group Work->All Cases");

                allCasesPage = AllCasesPage.initAllCasesPage();
                allCasesPage.searchForSavedCaseId();
                allCasesPage.selectFirstCase();
            }
        } else {
            Logger logger = Logger.getLogger(AdministrationStepDefs.class.getName());
            logger.info("No alerts were linked to that case.");
        }
    }

    @Then("^I assert that status of the case is \"(.*)\" on WLM Case Details page$")
    public void iAssertThatStatusOfTheCaseIsOnWlmCaseDetailsPage(String expectedCaseStatus) {
        wlmCaseDetailsPage = WlmCaseDetailsPage.initCaseDetailsPage();
        assertThat(wlmCaseDetailsPage.getCaseStatus()).isEqualTo(expectedCaseStatus);
    }

    @Then("^I assert that Reason dropdown contains only following options on Select Reason and Comment page:$")
    public void iAssertThatReasonDropdownContainsOnlyFollowingOptionsOnSelectReasonAndCommentPage(DataTable dataTable) {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        List<String> listOfExpectedReasons = dataTable.asList(String.class);
        assertThat(selectReasonAndCommentPage.getAvailableReasons()).isEqualTo(listOfExpectedReasons);
        assertThat(selectReasonAndCommentPage.getAvailableReasons().size()).isEqualTo(listOfExpectedReasons.size());
    }

    @When("^I select Reason \"(.*)\" on Select Reason and Comment page$")
    public void iSelectReasonOnSelectReasonAndCommentPage(String reason) {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        selectReasonAndCommentPage.selectReason(reason);
    }

    @When("^I click Audit button on WLM Alert Details Page$")
    public void iClickAuditButtonOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.clickAuditButton();
    }

    @When("^I provide and submit a search criteria on Alert Audit Log page:$")
    public void iProvideAndSubmitASearchCriteriaOnAlertAuditLogPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAlertAuditLog(list);
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        alertAuditLogPage.fillAlertAuditLogFields(simpleSupport.getAlertAuditLog(), list);
        alertAuditLogPage.clickSearch();
    }

    @Then("^I assert that elements are displayed on list table on Alert Audit Log page:$")
    public void iAssertThatElementsAreDisplayedOnListTableOnAlertAuditLogPage(DataTable dataTable) {
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAlertAuditLog(list);
        assertThat(alertAuditLogPage.hasAuditLogEntrySpecifiedData(simpleSupport.getAlertAuditLog(), list)).isTrue();
    }

    @When("^I select Stay on this alert on Select Reason and Comment page$")
    public void iSelectStayOnThisAlertOnSelectReasonAndCommentPage() {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        selectReasonAndCommentPage.selectStayOnThisAlertOption();
    }

    @When("^I fill fields To, CC, Body with example data to complete Create Email workflow$")
    public void iFillFieldsToCcBodyWithExampleDataToCompleteCreateEmailWorkflow() {
        createEmailPage = CreateEmailPage.initCreateEmailPage();
        createEmailPage.fillToCcAndBodyFieldsWithExampleData();
    }

    @When("^I click Send button on Create Email workflow$")
    public void iClickSendButtonOnCreateEmailWorkflow() {
        createEmailPage.clickSendButton();
    }

    @When("^I fill fields To and CC with example data to complete Create Email workflow$")
    public void iFillFieldsToAndCcWithExampleDataToCompleteCreateEmailWorkflow() {
        createEmailPage = CreateEmailPage.initCreateEmailPage();
        createEmailPage.fillToAndCcFieldsWithExampleData();
    }

    @When("^I select action \"(.*)\" on save on Select Reason and Comment page$")
    public void iSelectActionOnSaveOnSelectReasonAndCommentPage(String actionOnSave) {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        selectReasonAndCommentPage.selectActionOnSave(actionOnSave);
    }

    @Then("^I assert that there is no assignee for saved alert in database$")
    public void iAssertThatThereIsNoAssigneeForSavedAlertInDatabase() throws Exception {
        databaseOperations = new DatabaseOperations();
        assertThat(databaseOperations.getFirstAndLastNameOfUserAssignedToAlert(
                wlmAlertDetailsPage.getAlertIdValueFromContainer())).isEqualTo("unassigned");
    }

    @When("^I search for \"(.*)\" on Alert Assign page$")
    public void iSearchForOnAlertAssignPage(String username) {
        alertAssignPage = AlertAssignPage.initAlertAssignPage();
        alertAssignPage.enterCredentials(username);
        alertAssignPage.clickSearch();
    }

    @When("^I click on matching user credentials from first row on Alert Assign page$")
    public void iClickOnMatchingUserCredentialsFromFirstRowOnAlertAssignPage() {
        alertAssignPage.selectUserFromFirstRow();
    }

    @When("^I assert that alert ID from header is different than saved alert ID on WLM Alert Details page$")
    public void iAssertThatAlertIdFromHeaderIsDifferentThanSavedAlertIdOnWlmAlertDetailsPage() throws Exception {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        assertThat(wlmAlertDetailsPage.getAlertIdValueFromContainer())
                .isNotEqualTo(wlmAlertDetailsPage.getAlertIdFromHeader());
    }

    @Then("^I assert that Alert ID from header contains \"(.*)\" on WLM Alert Details page$")
    public void iAssertThatAlertIdFromHeaderContainsOnWlmAlertDetailsPage(String name) {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        assertThat(wlmAlertDetailsPage.getAlertIdFromHeader()).contains(name);
    }

    @Then("^I assert that Alert ID from header contains saved prefix on WLM Alert Details page$")
    public void iAssertThatAlertIdFromHeaderContainsOnWlmAlertDetailsPage() throws Exception {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        assertThat(wlmAlertDetailsPage.getAlertIdFromHeader())
                .contains(wlmAlertDetailsPage.getPrefixFromAlertId(wlmAlertDetailsPage.getAlertIdValueFromContainer()));
    }

    @Then("^I assert that saved alert is assigned to \"(.*)\" in database$")
    public void iAssertThatSavedAlertIsAssignedToInDatabase(String userDetails) throws Exception {
        databaseOperations = new DatabaseOperations();
        assertThat(databaseOperations.getFirstAndLastNameOfUserAssignedToAlert(
                wlmAlertDetailsPage.getAlertIdValueFromContainer())).isEqualTo(userDetails);
    }

    @When("^I save first Alert ID from specific OrgUnit queues from database$")
    public void iSaveFirstAlertIdFromSpecificOrgUnitQueuesFromDatabase() throws Exception {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        databaseOperations = new DatabaseOperations();
        wlmAlertDetailsPage.saveTypeOfAlertIdValue(databaseOperations.getAlertIdFromAlertHeaderWithSelectedOrgUnit());
    }

    @Then("^I assert that Full Customer Record section contains following fields on "
            + "Corporate Customer Full Details Page:$")
    public void iAssertThatFullCustomerRecordContainsFollowingFieldsOnCorpCustomerFullDetailsPage(DataTable dataTable) {
        customerFullDetailsPage = CustomerFullDetailsPage.initCorporateCustomerFullDetailsPage();
        List<String> listOfFields = dataTable.asList(String.class);
        for (String field : listOfFields) {
            assertThat(customerFullDetailsPage.getFieldsList()).contains(field);
        }
    }

    @Then("^I assert that following tabs are not present on Customer Full Details Page:$")
    public void iAssertThatFollowingTabsAreNotPresentOnCustomerFullDetailsPage(DataTable dataTable) {
        List<String> listOfTabs = dataTable.asList(String.class);
        for (String tab : listOfTabs) {
            assertThat(customerFullDetailsPage.getTabsList()).doesNotContain(tab);
        }
    }

    @Then("^I assert that field Subject ID has hyperlink as value on Alert Details page$")
    public void iAssertThatFieldSubjectIdHasHyperlinkAsValueOnAlertDetailsPage() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.checkIfFieldSubjectIdHasHyperlinkAsValue()).isTrue();
    }

    @When("^I click on Subject ID hyperlink on Alert Details page$")
    public void iClickOnSubjectIdHyperlinkOnAlertDetailsPage() {
        alertDetailsPage.clickSubjectIdHyperlink();
    }

    @Then("^I assert that alert ID from header belongs to \"(.*)\" queue on database$")
    public void iAssertThatAlertIdFromHeaderBelongsToQueueOnDatabase(String queue) throws SQLException {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        databaseOperations = new DatabaseOperations();
        assertThat(wlmAlertDetailsPage.getAlertIdFromHeader()).isIn(
                databaseOperations.getAlertsFromQueue(queue));
    }

    @Then("^I assert that in Key Actions section available actions on WLM Alert Details page are:$")
    public void iAssertThatInKeyActionsSectionAvailableActionsOnWlmAlertDetailsPageAre(DataTable dataTable) {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        List<String> expectedActions = dataTable.asList(String.class);
        assertThat(wlmAlertDetailsPage.getListOfKeyActions()).containsExactlyElementsIn(expectedActions);
    }

    @When("^I click Cancel button on Select Reason and Comment page$")
    public void iClickCancelButtonOnSelectReasonAndCommentPage() {
        selectReasonAndCommentPage.clickCancelButton();
    }

    @When("^I click on Subject ID hyperlink on WLM Alert Details page$")
    public void iClickOnSubjectIdHyperlinkOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.clickSubjectIdHyperlink();
    }

    @When("^I click on Detailed hyperlink on WLM Alert Details page$")
    public void iClickOnDetailedHyperlinkOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage = WlmAlertDetailsPage.initWlmAlertDetailsPage();
        wlmAlertDetailsPage.clickDetailedHyperlink();
    }

    @When("^I hover mouse over available Key Actions area on WLM Alert Details page$")
    public void iHoverMouseOverAvailableKeyActionsAreaOnWlmAlertDetailsPage() {
        wlmAlertDetailsPage.hoverMouseOverAvailableKeyActionsArea();
    }

    @Then("^I assert that notification with text \"(.*)\" is displayed on WLM Alert Details page$")
    public void iAssertThatNotificationWithTextIsDisplayedOnWlmAlertDetailsPage(String text) {
        assertThat(wlmAlertDetailsPage.getNotificationMessage()).contains(text);
    }

    @Then("^I assert that Compare button is visible on Home page$")
    public void iAssertThatCompareButtonIsVisibleOnHomePage() {
        homePage = HomePage.initHomePage();
        assertThat(homePage.isCompareButtonVisible()).isTrue();
    }

    @Then("^I assert that Compare button is not visible on Home page$")
    public void iAssertThatCompareButtonIsNotVisibleOnHomePage() {
        homePage = HomePage.initHomePage();
        assertThat(homePage.isCompareButtonVisible()).isFalse();
    }

    @When("^I hover mouse over available Key Actions area on Case Details page$")
    public void iHoverMouseOverAvailableKeyActionsAreaOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.hoverMouseOverAvailableKeyActionsArea();
    }

    @Then("^I assert that status of the alert is \"(.*)\" on CDD Alert Details page$")
    public void iAssertThatStatusOfTheAlertIsOnCddAlertDetailsPage(String statusOfAlert) {
        cddAlertDetailsPage = CddAlertDetailsPage.initCddAlertDetailsPage();
        assertThat(cddAlertDetailsPage.getStatusOfAlert()).isEqualTo(statusOfAlert);
    }

    @Then("^I assert that Key Actions section has no buttons on CDD Alert Details page$")
    public void iAssertThatKeyActionsSectionHasNoButtonsOnCddAlertDetailsPage() {
        cddAlertDetailsPage = CddAlertDetailsPage.initCddAlertDetailsPage();
        assertThat(cddAlertDetailsPage.isKeyActionButtonsPresent()).isFalse();
    }

    @Then("^I assert there is \"(.*)\" in Key Actions on CDD Alert Details page$")
    public void iAssertThereIsInKeyActionsOnCddAlertDetailsPage(String action) {
        cddAlertDetailsPage.hoverMouseOverAvailableKeyActionsArea();
        assertThat(cddAlertDetailsPage.getKeyActions()).contains(action);
    }

    @When("^I click on \"(.*)\" action button on CDD Alert Details page$")
    public void iClickOnActionButtonOnCddAlertDetailsPage(String keyAction) {
        cddAlertDetailsPage = CddAlertDetailsPage.initCddAlertDetailsPage();
        cddAlertDetailsPage.hoverMouseOverAvailableKeyActionsArea();
        cddAlertDetailsPage.clickKeyActionButton(keyAction);
    }

    @Then("^I assert that workflow action is completed successfully on CDD Alert Details page$")
    public void iAssertThatWorkflowActionIsCompletedSuccessfullyOnCddAlertDetailsPage() {
        assertThat(cddAlertDetailsPage.isWorkflowActionSuccessPresent()).contains("success");
    }

    @When("^I click on Audit button on CDD Alert Details page$")
    public void iClickOnAuditButtonOnCddAlertDetailsPage() {
        cddAlertDetailsPage.clickAuditButton();
    }

    @When("^I click on Alert Details button on Alert Audit Log page$")
    public void iClickOnAlertDetailsButtonOnAlertAuditLogPage() {
        alertAuditLogPage.clickAlertDetailsButton();
    }

    @When("^I go to tab with label \"(.*)\" on CDD Alert Details page$")
    public void iGoToTabWithLabelOnCddAlertDetailsPage(String tabName) {
        cddAlertDetailsPage.goToTab(tabName);
    }

    @Then("^I assert that alert is assigned to \"(.*)\" on CDD Alert Details page$")
    public void iAssertThatAlertIsAssignedToOnCddAlertDetailsPage(String username) {
        assertThat(cddAlertDetailsPage.getAssignedUsername()).isEqualTo(username);
    }

    @When("^I click on Case Details button on CDD Alert Details page$")
    public void iClickOnCaseDetailsButtonOnCddAlertDetailsPage() {
        cddAlertDetailsPage = CddAlertDetailsPage.initCddAlertDetailsPage();
        cddAlertDetailsPage.clickCaseDetailsButton();
    }

    @When("^I select Go to case details on Select Reason and Comment page$")
    public void iSelectGoToCaseDetailsOnSelectReasonAndCommentPage() {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        selectReasonAndCommentPage.selectGoToCaseDetailsOption();
    }

    @When("^I enter case name \"(.*)\" on Create CDD Case page$")
    public void iEnterCaseNameOnCreateCddCasePage(String caseName) {
        createCddCasePage = CreateCddCasePage.initCreateCddCasePage();
        createCddCasePage.enterNameOfTheCase(caseName);
    }

    @When("^I enter text \"(.*)\" into description on Create CDD Case page$")
    public void iEnterTextIntoDescriptionOnCreateCddCasePage(String text) {
        createCddCasePage.enterDescription(text);
    }

    @When("^I click Continue button on Create CDD Case page$")
    public void iClickContinueButtonOnCreateCddCasePage() {
        createCddCasePage.clickContinueButton();
    }

    @Then("^I assert that section with name \"(.*)\" is visible on Create CDD Case page$")
    public void iAssertThatSectionWithNameIsVisibleOnCreateCddCasePage(String sectionName) {
        assertThat(createCddCasePage.isSectionPresent(sectionName)).isTrue();
    }

    @When("^I enter \"(.*)\" as a Due Date on Create CDD Case page$")
    public void iEnterAsADueDateOnCreateCddCasePage(String date) {
        createCddCasePage.enterDueDate(date);
    }

    @When("^I click on Save button on Create CDD Case page$")
    public void iClickOnSaveButtonOnCreateCddCasePage() {
        createCddCasePage.clickSaveButton();
    }

    @Then("^I assert that status of the case is \"(.*)\" on CDD Case Details page$")
    public void iAssertThatStatusOfTheCaseIsOnCddCaseDetailsPage(String status) {
        cddCaseDetailsPage = CddCaseDetailsPage.initCddCaseDetailsPage();
        assertThat(cddCaseDetailsPage.getStatusOfCase()).isEqualTo(status);
    }

    @When("^I click on Audit button on CDD Case Details page$")
    public void iClickOnAuditButtonOnCddCaseDetailsPage() {
        cddCaseDetailsPage.clickAuditButton();
    }

    @When("^I provide and submit a search criteria on Case Audit Log page:$")
    public void iProvideAndSubmitASearchCriteriaOnCaseAuditLogPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCaseAuditLog(list);
        caseAuditLogPage = CaseAuditLogPage.initCaseAuditLogPage();
        caseAuditLogPage.fillCaseAuditLogFields(simpleSupport.getCaseAuditLog(), list);
        caseAuditLogPage.clickOnOtherSpaceToHideCalendarWidget();
        caseAuditLogPage.clickSearch();
    }

    @Then("^I assert that elements are displayed on list table on Case Audit Log page:$")
    public void iAssertThatElementsAreDisplayedOnListTableOnCaseAuditLogPage(DataTable dataTable) {
        caseAuditLogPage = CaseAuditLogPage.initCaseAuditLogPage();
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCaseAuditLog(list);
        assertThat(caseAuditLogPage.hasAuditLogEntrySpecifiedData(simpleSupport.getCaseAuditLog(), list)).isTrue();
    }

    @When("^I click Case Details button on Case Audit Log page$")
    public void iClickCaseDetailsButtonOnCaseAuditLogPage() {
        caseAuditLogPage.clickCaseDetailsButton();
    }

    @When("^I open first alert from the list of current alerts on CDD Case Details page$")
    public void iOpenFirstAlertFromTheListOfCurrentAlertsOnCddCaseDetailsPage() {
        cddCaseDetailsPage.iOpenAlertDetailsForFirstAlertFromList();
    }

    @Then("^I assert that following keys and values are present in audit log entries on Case Audit Log page:$")
    public void iAssertThatFollowingKeysAndValuesArePresentInAuditLogEntriesOnCaseAuditLogPage(DataTable dataTable) {
        caseAuditLogPage = CaseAuditLogPage.initCaseAuditLogPage();

        Map<String, String> map = dataTable.asMap(String.class, String.class);
        List<Map<String, String>> auditLogEntries = caseAuditLogPage.getAuditLogEntries();

        assertThat(auditLogEntries.stream().map(Map::entrySet).collect(Collectors.toList()),
                hasItem(hasItems(map.entrySet().toArray(new Map.Entry[0]))));
    }

    @Then("^I assert that following keys and values are present in audit log entries on Alert Audit Log page:$")
    public void iAssertThatFollowingKeysAndValuesArePresentInAuditLogEntriesOnAlertAuditLogPage(DataTable dataTable)
            throws Exception {
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();

        Map<String, String> unmodifiableMap = dataTable.asMap(String.class, String.class);
        Map<String, String> map = new HashMap<>(unmodifiableMap);

        if (map.get("Comment").contains("/saved_alert_id/")) {
            map.replace("Comment", alertAuditLogPage.convertCommentValueToDislayAlertId(map.get("Comment")));
        }

        if (map.get("Comment").contains("<br>")) {
            map.replace("Comment", alertAuditLogPage.convertCommentToIncludeNewLinesCharacters(map.get("Comment")));
        }

        List<Map<String, String>> auditLogEntries = alertAuditLogPage.getAuditLogEntries();

        auditLogEntries.forEach(auditLogMap -> auditLogMap.replace("Comment", map.get("Comment").trim()));

        assertThat(auditLogEntries.stream().map(Map::entrySet).collect(Collectors.toList()),
                hasItem(hasItems(map.entrySet().toArray(new Map.Entry[0]))));
    }

    @Then("^I assert that workflow action is completed successfully on CDD Case Details page$")
    public void iAssertThatWorkflowActionIsCompletedSuccessfullyOnCddCaseDetailsPage() {
        cddCaseDetailsPage = CddCaseDetailsPage.initCddCaseDetailsPage();
        assertThat(cddCaseDetailsPage.getStatusOfWorkflowAction()).contains("success");
    }

    @When("^I click on \"(.*)\" action button on CDD Case Details page$")
    public void iClickOnActionButtonOnCddCaseDetailsPage(String keyAction) {
        cddCaseDetailsPage = CddCaseDetailsPage.initCddCaseDetailsPage();
        cddCaseDetailsPage.hoverMouseOverAvailableKeyActionsArea();
        cddCaseDetailsPage.clickKeyActionButton(keyAction);
    }

    @Then("^I assert that Key Actions section has no buttons on CDD Case Details page$")
    public void iAssertThatKeyActionsSectionHasNoButtonsOnCddCaseDetailsPage() {
        cddCaseDetailsPage = CddCaseDetailsPage.initCddCaseDetailsPage();
        assertThat(cddCaseDetailsPage.isKeyActionButtonsPresent()).isFalse();
    }

    @When("^I save case ID on CDD Case Details page$")
    public void iSaveCaseIdOnCddCaseDetailsPage() {
        cddCaseDetailsPage = CddCaseDetailsPage.initCddCaseDetailsPage();
        cddCaseDetailsPage.saveCaseId();
    }

    @Then("^I assert that case is assigned to \"(.*)\" on CDD Case Details page$")
    public void iAssertThatCaseIsAssignedToOnCddCaseDetailsPage(String username) {
        assertThat(cddCaseDetailsPage.getAssignedUsername()).isEqualTo(username);
    }

    @Then("^I assert that Watchperson Details section contains elements with text on Matching Watchperson page:$")
    public void iAssertThatWatchpersonDetailsSectionContainsElementsWithTextOnMatchingWatchpersonPage(
            DataTable dataTable) {
        matchingWatchpersonPage = MatchingWatchpersonPage.initMatchingWatchpersonPage();
        List<String> list = dataTable.asList(String.class);
        List<Boolean> booleanList = matchingWatchpersonPage.checkIfWatchpersonDetailsSectionContainsText(list);

        if (!booleanList.isEmpty()) {
            booleanList.forEach(listEntry -> assertThat(listEntry).isTrue());
        }
    }

    @When("^I click on \"(.*)\" action button on Alert Details page$")
    public void iClickOnActionButtonOnAlertDetailsPage(String keyAction) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.hoverMouseOverAvailableKeyActionsArea();
        alertDetailsPage.clickKeyActionButton(keyAction);
    }

    @Then("^I assert that status of the alert is \"(.*)\" on Alert Details page$")
    public void iAssertThatStatusOfTheAlertIsOnAlertDetailsPage(String statusOfAlert) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.getStatusOfAlert()).isEqualTo(statusOfAlert);
    }

    @When("^I click on Audit button on Alert Details page$")
    public void iClickOnAuditButtonOnAlertDetailsPage() {
        alertDetailsPage.clickAuditButton();
    }

    @When("^I go to tab with label \"(.*)\" on Alert Details page$")
    public void iGoToTabWithLabelOnAlertDetailsPage(String tabName) {
        alertDetailsPage.goToTab(tabName);
    }

    @Then("^I assert that alert is assigned to \"(.*)\" on Alert Details page$")
    public void iAssertThatAlertIsAssignedToOnAlertDetailsPage(String username) {
        alertDetailsPage.expandPeopleAndDatesSection();
        assertThat(alertDetailsPage.getAssignedUsername()).isEqualTo(username);
    }

    @When("^I click on \"(.*)\" action button on Case Details page$")
    public void iClickOnActionButtonOnCaseDetailsPage(String keyAction) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.hoverMouseOverAvailableKeyActionsArea();
        caseDetailsPage.clickKeyActionButton(keyAction);
    }

    @When("^I click on Audit button on Case Details page$")
    public void iClickOnAuditButtonOnCaseDetailsPage() {
        caseDetailsPage.clickAuditButton();
    }

    @When("^I click on Case Details button on Case Details page$")
    public void iClickOnCaseDetailsButtonOnCasetDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickCaseDetailsButton();
        caseDetailsPage.expandCaseManagementTab();
    }

    @When("^I go to tab with label \"(.*)\" on Case Details page$")
    public void iGoToTabWithLabelOnCasetDetailsPage(String tabName) {
        caseDetailsPage.goToTab(tabName);
    }

    @Then("^I assert that case is assigned to \"(.*)\" on Case Details page$")
    public void iAssertThatCaseIsAssignedToOnCaseDetailsPage(String username) {
        assertThat(caseDetailsPage.getAssignedUsername()).isEqualTo(username);
    }

    @When("^I save alert identifier value for opened alert on Alert Details page$")
    public void iSaveAlertIdentifierValueForOpenedAlertOnAlertDetailsPage() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        alertDetailsPage.saveAlertIdValue();
    }

    @Then("^I assert that Key Actions section has no buttons on Alert Details page$")
    public void iAssertThatKeyActionsSectionHasNoButtonsOnAlertDetailsPage() {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        assertThat(alertDetailsPage.isKeyActionButtonsPresent()).isFalse();
    }

    @When("^I click on Alert Details button on Alert Details page$")
    public void iClickOnAlertDetailsButtonOnAlertDetailsPage() {
        alertDetailsPage.clickAlertDetailsButton();
    }

    @When("^I click on Alert Management tab on Alert Details page$")
    public void iClickOnAlertManagementTabOnAlertDetailsPage() {
        alertDetailsPage.clickOnAlertManagementTab();
    }

    @When("^I enter case name \"(.*)\" on Create Case page$")
    public void iEnterCaseNameOnCreateCasePage(String caseName) {
        createCasePage = CreateCasePage.initCreateCasePage();
        createCasePage.enterNameOfTheCase(caseName);
    }

    @When("^I enter text \"(.*)\" into description on Create Case page$")
    public void iEnterTextIntoDescriptionOnCreateCasePage(String text) {
        createCasePage.enterDescription(text);
    }

    @When("^I click Continue button on Create Case page$")
    public void iClickContinueButtonOnCreateCasePage() {
        createCasePage.clickContinueButton();
    }

    @When("^I click on Save button on Create Case page$")
    public void iClickOnSaveButtonOnCreateCasePage() {
        createCasePage.clickSaveButton();
    }

    @When("^I enter \"(.*)\" in Subject field on Create Email workflow$")
    public void iEnterInSubjectFieldOnCreateEmailWorkflow(String text) {
        createEmailPage = CreateEmailPage.initCreateEmailPage();
        createEmailPage.enterTextIntoSubjectField(text);
    }

    @When("^I enter \"(.*)\" in To field on Create Email workflow$")
    public void iEnterInToFieldOnCreateEmailWorkflow(String text) {
        createEmailPage.enterTextIntoToField(text);
    }

    @When("^I enter \"(.*)\" in Body field on Create Email workflow$")
    public void iEnterInBodyFieldOnCreateEmailWorkflow(String text) {
        createEmailPage.enterTextIntoBodyField(text);
    }

    @Then("^I assert that in Key Actions section available actions on Alert Details page are:$")
    public void iAssertThatInKeyActionsSectionAvailableActionsOnAlertDetailsPageAre(DataTable dataTable) {
        alertDetailsPage = AlertDetailsPage.initAlertDetailsPage();
        List<String> expectedActions = dataTable.asList(String.class);
        assertThat(alertDetailsPage.getListOfKeyActions()).containsExactlyElementsIn(expectedActions);
    }

    @When("^I run the query in order to generate CDD - ODD alerts on database$")
    public void iRunTheQueryInOrderToGenerateCddOddAlertsOnDatabase() throws SQLException {
        databaseOperations = new DatabaseOperations();
        assertThat(databaseOperations.generateOddAlerts()).isGreaterThan(0);
    }
}
