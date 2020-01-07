package com.netreveal.glue;

import com.netreveal.pages.*;
import com.netreveal.pages.Alert.CreateAlertStepOnePage;
import com.netreveal.pages.Alert.CreateAlertStepTwoPage;
import com.netreveal.pages.Alert.SearchEimUserToAssignAlertPage;
import com.netreveal.pages.menuItems.Administration.Authentication.CreateUserPage;
import com.netreveal.pages.menuItems.Administration.Authentication.UsersPage;
import com.netreveal.pages.menuItems.BackOffice.AccountsPage;
import com.netreveal.pages.menuItems.BackOffice.Subjects.CounterpartiesPage;
import com.netreveal.pages.menuItems.BackOffice.Subjects.CounterpartsFSGs;
import com.netreveal.pages.menuItems.BackOffice.TransactionsPage;
import com.netreveal.pages.menuItems.GroupWork.AllAlertsPage;
import com.netreveal.pages.menuItems.GroupWork.AllCasesPage;
import com.netreveal.pages.menuItems.GroupWork.AllMinorGroupsPage;
import com.netreveal.pages.menuItems.MyWork.MyActiveCasesPage;
import com.netreveal.pages.menuItems.MyWork.MyAlerts.CreateAlertPage;
import com.netreveal.pages.menuItems.MyWork.MyAlerts.MyAlertsPage;
import com.netreveal.pages.menuItems.MyWork.MyCases.CreateCasePage;
import com.netreveal.pages.menuItems.MyWork.MyCases.MyCasesPage;
import com.netreveal.pages.menuItems.MyWork.MyMinorGroups.CreateMinorGroupPage;
import com.netreveal.pages.menuItems.MyWork.MyMinorGroups.MyMinorGroupsPage;
import com.netreveal.pages.menuItems.ServicesManager.SendTestMessagePage;
import com.netreveal.pages.other.*;
import com.netreveal.support.*;
import com.util.Config;
import cucumber.api.DataTable;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;
import org.openqa.selenium.By;

import java.io.IOException;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDate;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;
import static com.util.Config.getLoginURL;

public class StepDefs {
    private AccountsPage accountsPage;
    private AlertDetailsManualPage alertDetailsManualPage;
    private AlertEntitiesPage alertEntitiesPage;
    private AllAlertsPage allAlertsPage;
    private AllCasesPage allCasesPage;
    private AllMinorGroupsPage allMinorGroupsPage;
    private AmlAlertDetailsPage amlAlertDetailsPage;
    private CaseDetailsPage caseDetailsPage;
    private CommonNetRevealPage commonNetRevealPage;
    private CounterpartiesPage counterpartiesPage;
    private CounterpartsFSGs counterpartsFSGs;
    private CounterpartsFSGsDetailPage counterpartsFSGsDetailPage;
    private CreateAlertPage createAlertPage;
    private CreateAlertStepOnePage createAlertStepOnePage;
    private CreateAlertStepTwoPage createAlertStepTwoPage;
    private CreateCasePage createCasePage;
    private CreateMinorGroupPage createMinorGroupPage;
    private CreateUserPage createUserPage;
    private EimCounterpartPage eimCounterpartPage;
    private FreeTextSearchPage freeTextSearchPage;
    private HomePage homePage;
    private LoginPage loginPage;
    private MainMenuPage mainMenuPage;
    private MyActiveCasesPage myActiveCasesPage;
    private MyAlertsPage myAlertsPage;
    private MyCasesPage myCasesPage;
    private MyMinorGroupsPage myMinorGroupsPage;
    private PersonalCustomerSummaryPage personalCustomerSummaryPage;
    private SearchCasePage searchCasePage;
    private SearchEimUserToAssignAlertPage searchEimUserToAssignAlertPage;
    private SendTestMessagePage sendTestMessagePage;
    private SimpleSupport simpleSupport;
    private TransactionDetailsPage transactionDetailsPage;
    private TransactionSummaryDetailsPage transactionSummaryDetailsPage;
    private TransactionsPage transactionsPage;
    private UserDetailPage userDetailPage;
    private UsersPage usersPage;
    private SqlInstructions sqlInstructions;
    private NetRevealDatabase netRevealDatabase;

    @Given("^I open NetReveal Environment$")
    public void iOpenNetRevealEnvironment() {
        loginPage = LoginPage.initLoginPage();
        loginPage = loginPage.get().open(getLoginURL());
    }

    @Then("^I am on the NetReveal LoginPage$")
    public void iAmOnTheNetRevealLoginPage() {
        assertThat(loginPage.getLoginFormTitle())
                .contains("Login");
    }

    @When("^I log into NetReveal as \"(.*)\"$")
    public void iLogIntoNetRevealAs(String userType) {
        switch (userType.toLowerCase()) {
            case "admin":
                loginPage.loginToNetReveal(Config.getUserDataAdminUsername(),
                        Config.getUserDataAdminPassword());
                break;
            case "aml_analyst":
                loginPage.loginToNetReveal(Config.getUserDataAmlAnalystUsername(),
                        Config.getUserDataAmlAnalystPassword());
                break;
            case "aml_officer":
                loginPage.loginToNetReveal(Config.getUserDataAmlOfficerUsername(),
                        Config.getUserDataAmlOfficerPassword());
                break;
            case "aml_governance":
                loginPage.loginToNetReveal(Config.getUserDataAmlGovernanceUsername(),
                        Config.getUserDataAmlGovernancePassword());
                break;
            case "reviewer":
                loginPage.loginToNetReveal(Config.getUserDataReviewerUsername(),
                        Config.getUserDataReviewerPassword());
                break;
            case "relationship_manager":
                loginPage.loginToNetReveal(Config.getUserDataRelationshipManagerUsername(),
                        Config.getUserDataRelationshipManagerPassword());
                break;
            case "assistant_relationship_manager":
                loginPage.loginToNetReveal(Config.getUserDataAssistantRelationshipManagerUsername(),
                        Config.getUserDataAssistantRelationshipManagerPassword());
                break;
            case "general_manager":
                loginPage.loginToNetReveal(Config.getUserDataGeneralManagerUsername(),
                        Config.getUserDataGeneralManagerPassword());
                break;
            case "aml_governance2":
                loginPage.loginToNetReveal(Config.getUserDataAmlGovernance2Username(),
                        Config.getUserDataAmlGovernance2Password());
                break;
            case "group_delegate":
                loginPage.loginToNetReveal(Config.getUserDataGroupDelegateUsername(),
                        Config.getUserDataGroupDelegatePassword());
                break;
            case "quality_assurance_local":
                loginPage.loginToNetReveal(Config.getUserDataQualityAssuranceLocalUsername(),
                        Config.getUserDataQualityAssuranceLocalPassword());
                break;
            case "quality_assurance":
                loginPage.loginToNetReveal(Config.getUserDataQualityAssuranceUsername(),
                        Config.getUserDataQualityAssurancePassword());
                break;
            case "it_administrator_monitoring":
                loginPage.loginToNetReveal(Config.getUserDataItAdministratorMonitoringUsername(),
                        Config.getUserDataItAdministratorMonitoringPassword());
                break;
            case "it_administrator_dispositive":
                loginPage.loginToNetReveal(Config.getUserDataItAdministratorDispositiveUsername(),
                        Config.getUserDataItAdministratorDispositivePassword());
                break;
            default:
                System.out.println("Enter the correct user type: [admin, AmlInquiry, [...]] " + userType);
                break;
        }
    }

    @When("^I am on Main Menu")
    public void iAmOnMainMenu() {
        mainMenuPage = MainMenuPage.initMainMenuPage();
        mainMenuPage.goToMainMenuSection();
    }

    @When("^I choose group: \"(.*)\", fill description: \"(.*)\" and score: \"(.*)\"")
    public void iChooseGroupFillDescriptionAndScore(String group, String description, String score) {
        searchEimUserToAssignAlertPage = SearchEimUserToAssignAlertPage.initSearchEimUserToAssignAlertPage();
        searchEimUserToAssignAlertPage.chooseUserGroup(group);
        searchEimUserToAssignAlertPage.chooseUser();
        createAlertStepOnePage = CreateAlertStepOnePage.initCreateAlertStepOnePage();
        createAlertStepOnePage.fillAlertDescription(description);
        createAlertStepOnePage.clickNextPageButton();
        createAlertStepTwoPage = CreateAlertStepTwoPage.initCreateAlertStepTwoPage();
        createAlertStepTwoPage.fillScore(score);
        createAlertStepTwoPage.clickNextPageButton();
    }

    @When("^I \"(.*)\" able to create a manual alert on the home page")
    public void iAbleToCreateManualAlertOnHomePage(String ableToDoSo) {
        try {
            homePage = HomePage.initHomePage();
            if (ableToDoSo.equals("am")) {
                assertThat(homePage.isCreateNewAlertOptionPresent()).isTrue();
            } else {
                assertThat(homePage.isCreateNewAlertOptionPresent()).isFalse();
            }
        } catch (Exception e) {
            assertThat(true).isFalse();
        }
    }

    @When("^I \"(.*)\" able to edit an alert on All Alerts screen")
    public void iAbleToEditAlertOnAllAlertsScreen(String ableToDoSo) {
        try {
            allAlertsPage = AllAlertsPage.initAllAlertsPage();
            if (ableToDoSo.equals("am")) {
                assertThat(allAlertsPage.isEditAlertOptionPresent()).isTrue();
            } else {
                assertThat(allAlertsPage.isEditAlertOptionPresent()).isFalse();
            }
        } catch (Exception e) {
            assertThat(true).isFalse();
        }
    }

    @When("^I assign one of alerts to me on All Alerts screen")
    public void iAssignOneOfAlertsToMeOnAllAlertsScreen() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.assignToMe();
    }

    @When("^I am not able to assign one of alerts to me on All Alerts screen")
    public void iAmNotAbleToAssignOneOfAlertsToMeOnAllAlertsScreen() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isAssignToMePresent()).isFalse();
    }

    @When("^I am logging out")
    public void iLogOut() {
        loginPage = mainMenuPage.clickOnLogout();
    }

    @When("^On the page User Create I am filling fields with value and random id added to login:$")
    public void onThePageUserCreateIAmFillingFieldsWithValueAndRandomIdAddedToLogin(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setUser(list);
        createUserPage = CreateUserPage.initCreateUserPage();
        createUserPage.fillUserFields(simpleSupport.getUser());
    }

    @When("^I am saving User Create$")
    public void iAmSavingUserCreate() {
        createUserPage.saveCreatedUser();
    }

    @When("^I am going to User Create Role Tab$")
    public void iAmGoingToUserCreateRoleTab() {
        userDetailPage = UserDetailPage.initUserDetailPage();
        userDetailPage.goToRolesTab();
    }

    @When("^I am creating user role with values - Role: \"(.*)\", Domain: \"(.*)\", Organization Unit: \"(.*)\"$")
    public void iAmCreatingUserCreateRoleWithRoleDomainOrganizationUnit(String role, String domain, String unit) {
        userDetailPage.grantRole(role, domain, unit);
    }

    @Then("^I am searching created User Login from list$")
    public void iAmSearchingCreatedUserLoginFromList() {
        usersPage = UsersPage.initUserPage();
        userDetailPage = usersPage.findUser(simpleSupport.getUser().getLogin());
    }

    @When("^on the page Send Real-Time Message I am filling Message Text field with message$")
    public void onThePageSendRealTimeMessageIAmFillingMessageTextFieldWithMessage() {
        sendTestMessagePage = SendTestMessagePage.initSendTestMessagePage();
        sendTestMessagePage.fillMessageFieldHardcoded();
    }

    @When("^I am clicking Send on Send Real-Time Message page$")
    public void iAmClickingSendOnSendRealTimeMessagePage() {
        sendTestMessagePage = SendTestMessagePage.initSendTestMessagePage();
        sendTestMessagePage.clickOnSend();
    }

    @Then("^I am checking success message on Send Real-Time Message page$")
    public void iAmCheckingSuccessMessageOnSendRealTimeMessagePage() {
        assertThat(sendTestMessagePage.getSuccessMessage())
                .contains("Action completed successfully");
    }

    @Then("^I am checking success message for all files in svn message directory")
    public void iAmCheckingSuccessMessageForAllFilesInSvnMessageDirectory() {
        sendTestMessagePage = SendTestMessagePage.initSendTestMessagePage();
        sendTestMessagePage.checkSuccessMessageForAllFilesInSvnMessageDirectory();
    }

    @When("^I am searching default alerts$")
    public void iAmSearchingDefaultAlerts() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickSearch();
    }

    @Then("^I see at least: \"(.*)\" rows in All Alerts section$")
    public void iSeeAtLeastRowsInAllAlertsSection(String rowNumber) {
        assertThat(allAlertsPage.getListOfAlertsSearchResults().size()).isAtLeast(Integer.parseInt(rowNumber));
    }

    @Then("^I see at least: \"(.*)\" rows in My Alerts section$")
    public void iSeeAtLeastRowsInMyAlertsSection(String rowNumber) {
        assertThat(myAlertsPage.getListOfAlertsSearchResults().size()).isAtLeast(Integer.parseInt(rowNumber));
    }

    @When("^I am providing and submitting a search criteria on All Alerts:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnAllAlerts(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllAlerts(list);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillAllAlertsFields(simpleSupport.getAllAlerts(), list);
        allAlertsPage.clickSearch();
    }

    @When("^I am providing and submitting a search criteria on My Alerts:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnMyAlerts(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setMyAlertsList(list);
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.maximiseLinkedToSection();
        myAlertsPage.fillAllAlertsFields(simpleSupport.getMyAlerts(), list);
        myAlertsPage.clickSearch();
    }

    @When("^I open menu item: \"(.*)\"$")
    public void iOpenMenuItem(String pageName) {
        commonNetRevealPage = mainMenuPage.goToPage(pageName);
    }

    @Then("^I assert that the title of the page contains: \"(.*)\"$")
    public void iAssertThatTheTitleOfThePageContains(String title) {
        Utils utils = new Utils();
        if (!title.equals("")) {
            assertThat(commonNetRevealPage.getHeader().getText().contains(title));
        } else if ((utils.isElementPresent(By.id(commonNetRevealPage.getsHeaderId())))
                || (utils.isElementPresent(By.id(commonNetRevealPage.getsAlternativeHeaderId())))) {
            assertThat(commonNetRevealPage.getHeader().getText().contains(title));
        } else {
            assertThat((commonNetRevealPage.getFooter().getText().contains("NRK-HOM")));
        }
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

    @Then("^I verify that the account: \"(.*)\" exists$")
    public void iVerifyThatTheAccountExists(String accountName) {
        accountsPage = AccountsPage.initAccountsPage();
        assertThat(accountsPage.verifyCustomerExists(accountName));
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
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateAlert(list);
        createAlertPage.fillCreateAlertFirstFields(simpleSupport.getCreateAlert());
    }

    @Then("^I see successfully created or assigned Manual Alert with alert ID, status: \"(.*)\" and description on "
            + "Manual Alert Details screen$")
    public void iSeeSuccessfullyCreatedOrAssignedManualAlertWithAlertIDStatusAndDescriptionOnManualAlertDetailsScreen(
            String status) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isThereStatus(status)).isTrue();
        assertThat(alertDetailsManualPage.isThereSuccessLabel()).isTrue();
    }

    @Then("^I check if there is word \"(.*)\" in the file \"(.*)\"$")
    public void iCheckIfThereIsWordInTheFile(String word, String filePath) throws IOException {
        Utils utils = new Utils();
        Path tempPath = Paths.get(filePath);
        Path path = Paths.get(tempPath.getParent() + "/" + LocalDate.now() + "/" + tempPath.getFileName());
        assertThat(utils.isWordInTheFile(word, path)).isFalse();
    }

    @Then("^In the Matching Alerts section table there should be a column \"(.*)\"$")
    public void inTheMatchingAlertsSectionTableThereShouldBeAColumn(String name) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.checkOpenForColumn(name)).isTrue();
    }

    @Then("^In the My Alerts section table there should be a column \"(.*)\"$")
    public void inTheMyAlertsSectionTableThereShouldBeAColumn(String name) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        assertThat(myAlertsPage.checkOpenForColumn(name)).isTrue();
    }

    @Then("^I double-check if Description column can be added to all alerts$")
    public void iDoubleCheckIfDescriptionColumnCanBeAddedToAllAlerts() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectDescriptionToBeVisible();
        assertThat(allAlertsPage.isDescriptionVisible()).isTrue();
        allAlertsPage.selectDescriptionToBeInvisible();
        assertThat(allAlertsPage.isDescriptionVisible()).isFalse();
    }

    @Then("^I double-check if the \"(.*)\" column can be added and deleted from all alerts$")
    public void iDoubleCheckIfTheColumnCanBeAddedAndDeletedFromAllAlerts(String column) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectColumnToBeVisible(column);
        assertThat(allAlertsPage.isColumnVisible(column)).isTrue();
        allAlertsPage.selectColumnToBeInvisible(column);
        assertThat(allAlertsPage.isColumnVisible(column)).isFalse();
    }

    @Then("^I add the \"(.*)\" column to the result section on all alerts$")
    public void iAddTheColumnToTheResultSectionOnAllAlerts(String column) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectColumnToBeVisible(column);
        assertThat(allAlertsPage.isColumnVisible(column)).isTrue();
    }

    @Then("^I add the \"(.*)\" column to the result section on my alerts$")
    public void iAddTheColumnToTheResultSectionOnMyAlerts(String column) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.selectColumnToBeVisible(column);
        assertThat(myAlertsPage.isColumnVisible(column)).isTrue();
    }

    @When("^I make sure that Search My Alerts section is maximized$")
    public void iMakeSureThatSearchMyAlertsSectionIsMaximized() {
        assertThat(myAlertsPage.isSearchForMyAlertsMaximized()).isTrue();
    }

    @When("^I maximize Search My Alerts section$")
    public void iMaximizeSearchMyAlertsSection() {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.maximiseSearchWindow();
    }

    @Then("^I dynamically filter based on All Alerts:$")
    public void iDynamicallyFilterBasedOnAllAlerts(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllAlerts(list);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.dynamicallyFilterBasedOnTheColumn(simpleSupport.getAllAlerts(), list);
    }

    @Then("^I dynamically filter based on My Alerts:$")
    public void iDynamicallyFilterBasedOnTheColumnOnFromMyAlerts(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setMyAlertsList(list);
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.dynamicallyFilterBasedOnTheColumn(simpleSupport.getMyAlerts(), list);
    }

    @Then("^I double-check if Description column can be added to my alerts$")
    public void iDoubleCheckIfDescriptionColumnCanBeAddedToMyAlerts() {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.selectDescriptionToBeVisible();
        assertThat(myAlertsPage.isDescriptionVisible()).isTrue();
        myAlertsPage.selectDescriptionToBeInvisible();
        assertThat(myAlertsPage.isDescriptionVisible()).isFalse();
    }

    @Then("^I double-check if the \"(.*)\" column can be added and deleted from my alerts$")
    public void iDoubleCheckIfTheColumnCanBeAddedAndDeletedFromMyAlerts(String column) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.selectColumnToBeVisible(column);
        assertThat(myAlertsPage.isColumnVisible(column)).isTrue();
        myAlertsPage.selectColumnToBeInvisible(column);
        assertThat(myAlertsPage.isColumnVisible(column)).isFalse();
    }

    @When("^I search for counterpart from date: \"(.*)\"$")
    public void iSearchForCounterpartFromDate(String dateFrom) {
        counterpartiesPage = CounterpartiesPage.initCounterpartiesPage();
        counterpartiesPage.setDateFrom(dateFrom);
        counterpartiesPage.clickSearch();
    }

    @When("^I click on Alerts Tab on CounterpartiesPage$")
    public void iClickOnAlertsTabOnCounterpartiesPage() {
        eimCounterpartPage = EimCounterpartPage.initEimCounterpartPage();
        eimCounterpartPage.clickAlertsTab();
    }

    @Then("^In the All Alerts table there should be a column \"(.*)\"$")
    public void inTheAllAlertsTableThereShouldBeAColumn(String name) {
        eimCounterpartPage = EimCounterpartPage.initEimCounterpartPage();
        assertThat(eimCounterpartPage.checkOpenForColumn(name)).isTrue();
    }

    @When("^I am searching for all alerts in status \"(.*)\" on All Alerts Page$")
    public void iAmSearchingForAllAlertsInStatus(String status) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.fillSearchAlertIdField("A%");
        allAlertsPage.openAdditionalAttributesSection();
        allAlertsPage.selectStatus(status);
        allAlertsPage.clickSearch();
    }

    @When("^I open alert in status \"(.*)\"$")
    public void iOpenAlertInStatus(String status) {
        allAlertsPage.openAlertInStatus(status);
    }

    @Then("^The alert status should be \"(.*)\"$")
    public void theAlertStatusShouldBe(String status) {
        amlAlertDetailsPage.selectManagementOfTheAlertTab();
        assertThat(amlAlertDetailsPage.getAlertStatus().contains(status)).isTrue();
    }

    @Then("^The alert is assigned to: \"(.*)\"$")
    public void theAlertIsAssignedTo(String user) {
        assertThat(amlAlertDetailsPage.getAssignedTo().contains(user)).isTrue();
    }

    @When("^I click on \"(.*)\" alert link on All Alerts$")
    public void iClickOnFirstAlertLinkOnAllAlerts(String row) {
        allAlertsPage.openAlertFromListWithRow(row);
    }

    @Then("^I assert that there is \"(.*)\" button displayed$")
    public void iAssertThatThereIsButtonDisplayed(String buttonName) {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        assertThat(amlAlertDetailsPage.isButtonDisplayed(buttonName)).isTrue();
    }

    @When("^I select action type: \"(.*)\"$")
    public void iSelectActionType(String action) {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        amlAlertDetailsPage.selectAlertAction(action);
    }

    @When("^I select action type: \"(.*)\" to save$")
    public void iSelectActionTypeToSave(String action) {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        amlAlertDetailsPage.selectAlertAction(action, simpleSupport.getAlertDetails());
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list All Alerts Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListAllAlertsPage(String option) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list My Alerts Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListMyAlertsPage(String option) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        assertThat(myAlertsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "Alert Details Manual Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListAlertDetailsManualPage(String option) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "Create Alert Page \"(.*)\"$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListCreateAlertPage(String option,
                                                                                                 String screenNumber) {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        assertThat(createAlertPage.isOrgUnitOptionPresent(option, screenNumber)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list All Cases Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListAllCasesPage(String option) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list My Cases Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListMyCasesPage(String option) {
        myActiveCasesPage = MyActiveCasesPage.initMyActiveCasesPage();
        assertThat(myActiveCasesPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @When("^I am providing and submitting a search criteria on Transactions:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnTransactions(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setTransactions(list);
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.fillTransactionsFields(simpleSupport.getTransactions());
        transactionsPage.clickSearch();
    }

    @When("^I check \"(.*)\" alert on Transactions and click Link selected Transactions to an existing case$")
    public void iCheckAlertOnTransactionsAndClickLinkSelectedTransactionSToAnExistingCase(String row) {
        transactionsPage.checkAlertFromListWithRow(row);
        transactionsPage.clickLinkTransactionToCase();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list Search Case Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListSearchCasePage(String option) {
        searchCasePage = SearchCasePage.initSearchCasePage();
        assertThat(searchCasePage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @When("^I am providing a search criteria on My Cases:$")
    public void iAmProvidingASearchCriteriaOnMyCases(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setMyCasesList(list);
        myCasesPage = MyCasesPage.initMyCasesPage();
        myCasesPage.fillMyCasesFields(simpleSupport.getMyCases());
    }

    @When("^I click on \"(.*)\" alert link on My Cases$")
    public void iClickOnAlertLinkOnMyCases(String row) {
        myCasesPage.openAlertFromListWithRow(row);
    }

    @When("^I am searching for Counterpart with ID: \"(.*)\"$")
    public void iAmSearchingForCounterpartWithID(String idValue) {
        counterpartsFSGs = CounterpartsFSGs.initCounterpartsFSGs();
        counterpartsFSGs.searchForCounterpartUsingId(idValue);
    }

    @When("^I open Customer with ID: \"(.*)\" on counterparts screen$")
    public void iOpenCustomerWithIdOnCounterpartsScreen(String idValue) {
        counterpartsFSGs.openCustomerWithId(idValue);
    }

    @Then("^I assert that Customer status is: \"(.*)\"$")
    public void iAssertThatCustomerStatusIs(String status) {
        counterpartsFSGsDetailPage = CounterpartsFSGsDetailPage.initCounterpartsFSGsDetailPage();
        assertThat(counterpartsFSGsDetailPage.getCustomerStatus().equals(status)).isTrue();
    }

    @When("^I select view full details on counterparts screen$")
    public void iSelectViewFullDetailsOnCounterpartscreen() {
        counterpartsFSGsDetailPage.viewFullDetails();
    }

    @Then("^I assert that the value \"(.*)\" is present in the list$")
    public void iAssertThatTheValueIsPresentInTheList(String value) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isElementPresentOnPlusMinusList(value)).isTrue();
    }

    @Then("^I assert that Activites constatees is displayed$")
    public void iAssertThatActivitesConstateesIsDisplayed() {
        counterpartsFSGsDetailPage = CounterpartsFSGsDetailPage.initCounterpartsFSGsDetailPage();
        assertThat(counterpartsFSGsDetailPage.isActivitesConstateesDisplayed()).isTrue();
    }

    @Then("^I assert that Activites constatees is displayed on list table$")
    public void iAssertThatActivitesConstateesIsDisplayedOnListTable() {
        counterpartsFSGsDetailPage = CounterpartsFSGsDetailPage.initCounterpartsFSGsDetailPage();
        assertThat(counterpartsFSGsDetailPage.isActivitesConstateesDisplayedOnListTable()).isTrue();
    }

    @When("^I select \"(.*)\" tab on Counterparts screen$")
    public void iSelectTabOnCounterpartsScreen(String tab) {
        counterpartsFSGsDetailPage = CounterpartsFSGsDetailPage.initCounterpartsFSGsDetailPage();
        counterpartsFSGsDetailPage.selectTab(tab);
    }

    @Then("^I assert that Search for Transactions section on counterparts screen is maximized$")
    public void iAssertThatSearchForTransactionsSectionOnCounterpartsScreenIsMaximized() {
        assertThat(counterpartsFSGsDetailPage.isSearchForTransactionsMaximized()).isTrue();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "Create Case Page \"(.*)\"$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListCreateCasePage(String option,
                                                                                                String screenNumber) {
        createCasePage = CreateCasePage.initCreateCasePage();
        assertThat(createCasePage.isOrgUnitOptionPresent(option, screenNumber)).isFalse();
    }

    @When("^I am providing and submitting a search criteria on Create Case:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnCreateCase(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateCaseList(list);
        createCasePage = CreateCasePage.initCreateCasePage();
        createCasePage.fillCreateCaseFields(simpleSupport.getCreateCase());
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "All Minor Group Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListAllMinorGroupPage(String option) {
        allMinorGroupsPage = AllMinorGroupsPage.initAllMinorGroupsPage();
        assertThat(allMinorGroupsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "My Minor Group Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListMyMinorGroupPage(String option) {
        myMinorGroupsPage = MyMinorGroupsPage.initMyMinorGroupsPage();
        assertThat(myMinorGroupsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "Create Minor Group Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListCreateMinorGroupPage(String option) {
        createMinorGroupPage = CreateMinorGroupPage.initCreateMyMinorGroupsPage();
        assertThat(createMinorGroupPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "Counterparts / FSGs Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListCounterpartsFSGsPage(String option) {
        counterpartsFSGs = CounterpartsFSGs.initCounterpartsFSGs();
        assertThat(counterpartsFSGs.isOrgUnitOptionPresent(option)).isFalse();
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "Transactions Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListTransactionsPage(String option) {
        transactionsPage = TransactionsPage.initTransactionsPage();
        assertThat(transactionsPage.isOrgUnitOptionPresent(option)).isFalse();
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

    @When("^I am searching for alert with ID \"(.*)\" on all alerts page$")
    public void iAmSearchingForAlertWithIdOnAllAlertsPage(String id) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.fillSearchAlertIdField(id);
        allAlertsPage.clickSearch();
    }

    @Then("^I assert that Scenario Name popup on all alerts page contains more than \"(.*)\" characters$")
    public void iAssertThatScenarioNamePopupOnAllAlertsPageContainsMoreThanCharacters(String numberOfChars) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.getNumberOfCharsScenarioNamePopup() > Integer.parseInt(numberOfChars)).isTrue();
    }

    @When("^I filter Scenario name on all alerts page using: \"(.*)\"$")
    public void iFilterScenarioNameOnAllAlertsPageUsing(String value) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.filterResultsTableByScenarioName(value);
    }

    @Then("^I see exactly: \"(.*)\" rows in All Alerts section$")
    public void iSeeExactlyRowsInAllAlertsSection(String rowNumber) {
        assertThat(allAlertsPage.getListOfAlertsSearchResults().size()).isEqualTo(Integer.parseInt(rowNumber));
    }

    @When("^I am searching for alert with ID \"(.*)\" on My alerts page$")
    public void iAmSearchingForAlertWithIdOnMyAlertsPage(String id) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.fillDateFromField("01/05/2009");
        myAlertsPage.fillSearchAlertIdField(id);
        myAlertsPage.clickSearch();
    }

    @Then("^I assert that Scenario Name popup on my alerts page contains more than \"(.*)\" characters$")
    public void iAssertThatScenarioNamePopupOnMyAlertsPageContainsMoreThanCharacters(String numberOfChars) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        assertThat(myAlertsPage.getNumberOfCharsScenarioNamePopup() > Integer.parseInt(numberOfChars)).isTrue();
    }

    @When("^I filter Scenario name on my alerts page using: \"(.*)\"$")
    public void iFilterScenarioNameOnMyAlertsPageUsing(String value) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.filterResultsTableByScenarioName(value);
    }

    @Then("^I see exactly: \"(.*)\" rows in My Alerts section$")
    public void iSeeExactlyRowsInMyAlertsSection(String rowNumber) {
        assertThat(myAlertsPage.getListOfAlertsSearchResults().size()).isEqualTo(Integer.parseInt(rowNumber));
    }

    @Then("^I assert that Accounting Date from Transactions screen is in correct format$")
    public void iAssertThatAccountingDateFromTransactionsScreenIsInCorrectFormat() {
        transactionsPage = TransactionsPage.initTransactionsPage();
        assertThat(transactionsPage.utils.checkDateFormat(transactionsPage.getFirstAccountingDate())).isTrue();
    }

    @Then("^I assert that Value Date from Transactions screen is in correct format$")
    public void iAssertThatValueDateFromTransactionsScreenIsInCorrectFormat() {
        assertThat(transactionsPage.utils.checkDateFormat(transactionsPage.getValueDate())).isTrue();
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

    @Then("^I assert that Creation Date from All Alerts screen is in correct format$")
    public void iAssertThatCreationDateFromAllAlertsScreenIsInCorrectFormat() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.utils.checkDateFormat(allAlertsPage.getFirstCreationDate())).isTrue();
    }

    @Then("^I assert that Accounting Date from Alert Entities for first transaction is in correct format$")
    public void iAssertThatAccountingDateFromAlertEntitiesForFirstTransactionIsInCorrectFormat() {
        alertEntitiesPage = AlertEntitiesPage.initAlertEntitiesPage();
        alertEntitiesPage.waitForTransactionToBeDisplayed();
        assertThat(alertEntitiesPage.utils.checkDateFormat(
                alertEntitiesPage.getFirstAccountingOriginDate())).isTrue();
    }

    @When("^I select value: \"(.*)\" from \"(.*)\" dropdown list on aml Alert Details Page$")
    public void iSelectValueFromDropdownListOnAmlAlertDetailsPage(String value, String dropdownName) {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        amlAlertDetailsPage.selectElementFromDropdown(amlAlertDetailsPage.hoverOverDropdown(dropdownName), value);
    }

    @When("^I click on \"(.*)\" transaction link on Transactions")
    public void iClickOnTransactionLinkOnTransactions(String rowNumber) {
        transactionsPage.openTransactionFromListWithRow(rowNumber);
    }

    @When("^I save value of Amount, Currency and Amount in operation Currency on Transaction Summary Details")
    public void iSaveValueOfAmountCurrencyAndAmountInOperationCurrencyOnTransactionSummaryDetails() {
        transactionSummaryDetailsPage = TransactionSummaryDetailsPage.initTransactionSummaryDetailsPage();
        simpleSupport = new SimpleSupport();
        simpleSupport.setTransactionSummaryDetails(
                transactionSummaryDetailsPage.getAmountValue(),
                transactionSummaryDetailsPage.getCurrencyValue(),
                transactionSummaryDetailsPage.getAmountInOperationCurrencyValue()
        );
    }

    @When("^I click on Counterpart / FSG ID on Transaction Summary Details$")
    public void iClickOnCounterpartFSGIDOnTransactionSummaryDetails() {
        transactionSummaryDetailsPage.clickCounterpartFsgId();
    }

    @When("^I am searching for Transaction \"(.*)\" on Personal Customer Summary$")
    public void iAmSearchingForTransactionOnPersonalCustomerSummary(String transactionId) {
        personalCustomerSummaryPage = PersonalCustomerSummaryPage.initPersonalCustomerSummaryPage();
        personalCustomerSummaryPage.searchTransaction(transactionId);
    }

    @When("^I click on \"(.*)\" transaction link on Transaction Personal Customer Summary$")
    public void iClickOnTransactionLinkOnTransactionPersonalCustomerSummary(String rowNumber) {
        personalCustomerSummaryPage.openTransactionFromListWithRow(rowNumber);
    }

    @Then("^I assert that saved values of Amount, Currency and Amount in operation Currency on Counterpart / FSG "
            + "screen are correct$")
    public void iAssertThatSavedValuesOfAmountCurrencyAndAmountInOperationCurrencyOnCounterpartFSGScreenAreCorrect() {
        assertThat(simpleSupport.getTransactionSummaryDetails().getAmount())
                .isEqualTo(personalCustomerSummaryPage.getAmountValue());
        assertThat(simpleSupport.getTransactionSummaryDetails().getCurrency())
                .isEqualTo(personalCustomerSummaryPage.getCurrencyValue());
        assertThat(simpleSupport.getTransactionSummaryDetails().getAmountInOperationCurrency()
                .replaceAll("\\s", ""))
                .isEqualTo(personalCustomerSummaryPage.getAmountInOperationCurrencyValue());
    }

    @Then("^I assert that Value Date from Alert Entities for transaction: \"(.*)\" is in correct format$")
    public void iAssertThatValueDateFromAlertEntitiesForTransactionIsInCorrectFormat(String transactionId) {
        assertThat(alertEntitiesPage.utils.checkDateFormat(
                alertEntitiesPage.getValueDateByTransactionId(transactionId))).isTrue();
    }

    @Then("^I check on transactions screen if dropdown fields have values:$")
    public void iCheckOnTransactionsScreenIfDropdownFieldsHaveValues(DataTable dataTable) {
        transactionsPage = TransactionsPage.initTransactionsPage();
        assertThat(transactionsPage.checkIfDropdownsHaveCorrectCountryValues(dataTable)).isTrue();
    }

    @Then("^I assert that on first \"(.*)\" record pages column \"(.*)\" contains only values from list \"(.*)\"$")
    public void iAssertThatOnFirstRecordPagesColumnContainsOnlyValuesFromList(
            String numberOfPages, String columnName, String allowedList) {
        transactionsPage = TransactionsPage.initTransactionsPage();
        assertThat(transactionsPage
                .areOnlyAllowedCountriesInTheColumn(numberOfPages, columnName, allowedList)).isTrue();
    }

    @When("^I proceed to the first list view page on Transactions page$")
    public void iProceedToTheFirstListViewPageOnTransactionsPage() {
        transactionsPage = TransactionsPage.initTransactionsPage();
        transactionsPage.clickFirstPageSelector();
    }

    @Then("^I assert that menu item: \"(.*)\" is \"(.*)\"$")
    public void iAssertThatMenuItemIs(String menuItem, String isVisible) {
        if (isVisible.startsWith("visible")) {
            assertThat(mainMenuPage.isMenuItemPresent(menuItem)).isTrue();
        } else {
            assertThat(mainMenuPage.isMenuItemPresent(menuItem)).isFalse();
        }
    }

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list "
            + "Case Details Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListCaseDetailsPage(String option) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isOrgUnitOptionPresent(option)).isFalse();
    }

    @When("^I open Alert Management tab on the Alert details screen$")
    public void iOpenAlertManagementTabOnTheAlertDetailsScreen() {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        amlAlertDetailsPage.selectManagementOfTheAlertTab();
        amlAlertDetailsPage.openPeoplesAndDates();
    }

    @Then("^I save value of \"(.*)\" field on Alert details screen$")
    public void iSaveValueOfFieldOnAlertDetailsScreen(String userValueType) {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        simpleSupport = new SimpleSupport();
        switch (userValueType) {
            case "Assigné à":
                simpleSupport.setAlertDetails(userValueType, amlAlertDetailsPage.getAssignedToValue());
                break;
            case "Mis à jour par":
                simpleSupport.setAlertDetails(userValueType, amlAlertDetailsPage.getUpdatedByValue());
                break;
            case "Assigné par":
                simpleSupport.setAlertDetails(userValueType, amlAlertDetailsPage.getAssignedByValue());
                break;
            default:
                break;
        }
    }

    @Then("^I assert that \"(.*)\" user haven't change$")
    public void iAssertThatUserHaventChange(String userValueType) {
        amlAlertDetailsPage = AmlAlertDetailsPage.initAmlAlertDetailsPage();
        amlAlertDetailsPage.selectManagementOfTheAlertTab();
        switch (userValueType) {
            case "Assigné à":
                assertThat(amlAlertDetailsPage.getAssignedToValue()
                        .equals(simpleSupport.getAlertDetails().getAssignedTo())).isTrue();
                break;
            case "Mis à jour par":
                assertThat(amlAlertDetailsPage.getUpdatedByValue()
                        .equals(simpleSupport.getAlertDetails().getUpdatedBy())).isTrue();
                break;
            case "Assigné par":
                assertThat(amlAlertDetailsPage.getAssignedByValue()
                        .equals(simpleSupport.getAlertDetails().getAssignedBy())).isTrue();
                break;
            default:
                break;
        }
    }

    @Then("^I create case with following data and save:$")
    public void iCreateCaseWithFollowingDataAndSave(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateCaseList(list);
        createCasePage = CreateCasePage.initCreateCasePage();
        createCasePage.fillCreateCaseFields(simpleSupport.getCreateCase());
    }

    @Then("^I see successfully created Case$")
    public void iSeeSuccessfullyCreatedCase() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.verifyCaseCreatedSuccessfully());
    }

    @Then("^I assert that case cannot be create$")
    public void iAssertThatCaseCannotBeCreate() {
        homePage = HomePage.initHomePage();
        assertThat(homePage.isCreateNewCaseOptionPresent()).isFalse();
    }

    @Then("^I am searching for all Cases in status \"(.*)\" on All Cases Page$")
    public void iAmSearchingForAllCasesInStatusOnAllCasesPage(String status) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.openSupplementaryAttributesSection();
        allCasesPage.selectStatus(status);
        allCasesPage.clickSearch();
    }

    @When("^I am clicking on Assign To Me text to assign Case")
    public void iAmClickingOnAssignToMeTextToAssignCase() {
        allCasesPage.assignToMeCase();
    }

    @Then("^I assert that Case is Assigned to \"(.*)\"$")
    public void iAssertThatCaseIsAssignedTo(String assignment) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.openCaseManagementSection();
        assertThat(caseDetailsPage.getAssignedToValue().equals(assignment)).isTrue();
    }

    @Then("^I am not able to access all cases as business group accessed from a Home Page$")
    public void iAmNotAbleToAccessAllCasesAsBusinessGroupAccessedFromAHomePage() {
        homePage = HomePage.initHomePage();
        assertThat(homePage.isAllCasesOptionPresent()).isFalse();
    }

    @Then("^I am not able to assign cases to me accessed from a All Cases Page$")
    public void iAmNotAbleToAssignCasesToMeAccessedFromAAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isAssignToMeButtonPresent()).isFalse();
    }

    @When("^I am clicking on Case Name to see Case Details$")
    public void iAmClickingOnCaseNameToSeeCaseDetails() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickOnCaseName();
    }

    @Then("^I am clicking on key action type: \"(.*)\" depending on the status \"(.*)\"$")
    public void iAmClickingOnKeyActionTypeDependingOnTheStatus(String action, String status) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectCaseAction(action, status);
    }

    @Then("^I enter the comment on Action Comment Section for action \"(.*)\" on Case Details Page$")
    public void iEnterTheCommentOnActionCommentSectionForActionOnCaseDetailsPage(String action) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.fillCommentField(action);
    }

    @Then("^I enter the comment on Action Comment Section on Case Details Page$")
    public void iEnterTheCommentOnActionCommentSectionOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.fillCommentField();
        caseDetailsPage.clickSave();
    }

    @Then("^The Case status should be: \"(.*)\"$")
    public void theCaseStatusShouldBe(String status) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isCorrectStatusPresent(status)).isTrue();
    }

    @Then("^I am not able to select key action type: \"(.*)\"$")
    public void andINotAbleToSelectKeyActionType(String action) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isCorrectButtonPresent(action)).isFalse();
    }

    @When("^I am getting Case ID from main content$")
    public void iAmGettingCaseIdFromMainContent() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getCaseIdFromMainContent();
    }

    @Then("^I assert that Case with correct ID is displayed$")
    public void iAmSearchingCaseWithCorrectIDIsDisplayed() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isAppropriateCaseIdPresent()).isTrue();
    }

    @When("^I am searching for all Cases in status \"(.*)\" without open Supplementary Attributes Section$")
    public void iAmSearchingForAllCasesInStatusWithoutOpenSupplementaryAttributesSection(String status) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectStatus(status);
        allCasesPage.clickSearch();
    }

    @When("^I am linking Alert to current Case$")
    public void iAmLinkingAlertToCurrentCase() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseFirstAlertCheckBox();
        allAlertsPage.linkAlertToCurrentCase();
        allAlertsPage.provideLinkActionComment();
    }

    @Then("^I am checking if Case has appropriate Alert with correct status \"(.*)\" in Current Alerts tab$")
    public void iAmCheckingIfCaseHasAppropriateAlertWithCorrectStatusInCurrentAlertsTab(String status) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isAppropriateLinkdAlertStatusPresent(status)).isTrue();
    }

    @When("^I am getting Alert ID from main content$")
    public void iAmGettingAlertIDFromMainContent() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getAlertIdFromMainContent();
    }

    @Then("^Come back to All Alerts page$")
    public void comeBackToAllAlertsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.comeBackToAllAlertsPage();
    }

    @When("^I am providing and submitting a search criteria on My Cases:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnMyCases(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setMyCasesList(list);
        myCasesPage = MyCasesPage.initMyCasesPage();
        myCasesPage.fillMyAlertsFields(simpleSupport.getMyCases());
        myCasesPage.clickSearch();
    }

    @When("^I am updating description area with text on Case Details Page$")
    public void iAmUpdatingDescriptionAreaWithTextOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.fillDescriptionField();
    }

    @Then("^I assert that description area contains text entered during the edition on Case Details Page$")
    public void iAssertThatDescriptionAreaContainsTextEnteredDuringTheEditionOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isTextEnteredDuringEditionPresent()).isTrue();
    }

    @Then("^I assert that there is no Update Case Details Button on Case Details Page$")
    public void iAssertThatThereIsNoUpdateCaseDetailsButtonOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isUpdateCaseDetailsButtonPresent()).isFalse();
    }

    @When("^I am searching for all alerts in status \"(.*)\" on My Alerts Page$")
    public void iAmSearchingForAllAlertsInStatusOnMyAlertsPage(String status) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.fillDateFromField("01/05/2009");
        myAlertsPage.fillSearchAlertIdField("A%");
        myAlertsPage.selectStatus(status);
        myAlertsPage.clickSearch();
    }

    @When("^I select the first available alert on My Alerts Page$")
    public void iSelectTheFirstAvailableAlertOnMyAlertsPage() {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.selectFirstAvailableAlert();
    }

    @When("^I select key action type: \"(.*)\"$")
    public void iSelectKeyActionType(String action) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectAlertAction(action);
    }

    @When("^I am linking a Card to Alert on Alert Details Page$")
    public void iAmLinkingACardToAlertOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.getIntoCardsTab();
        alertDetailsManualPage.clickLinkACardToTheAlertButton();
        alertDetailsManualPage.fillSearchCaseNameField("%C%");
        alertDetailsManualPage.clickSearch();
    }

    @When("^I enter the comment on Action Comment Section and choosing checkbox \"(.*)\" on Alert Details Page$")
    public void iEnterTheCommentOnActionCommentSectionAndChoosingCheckboxOnAlertDetailsPage(String checkbox) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.fillCommentField();
        alertDetailsManualPage.chooseCheckbox(checkbox);
        alertDetailsManualPage.clickSave();
    }

    @When("^I am getting Card ID from related Card$")
    public void iAmGettingCardIdFromRelatedCard() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectFirstAvailableCard();
        alertDetailsManualPage.getCardId();
    }

    @Then("^I assert that entities that are linked to the selected alert are also linked to the case$")
    public void iAssertThatEntitiesThatAreLinkedToTheSelectedAlertAreAlsoLinkedToTheCase() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getIntoCardsTab();
        assertThat(caseDetailsPage.isAppropriateCardIdPresent()).isTrue();
    }

    @When("^I am going back to current Alert$")
    public void iAmGoingBackToCurrentAlert() {
        caseDetailsPage.clickCurrentAlertButton();
    }

    @Then("^I assert that Alert status is \"(.*)\"$")
    public void iAssertThatAlertStatusIs(String status) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isCorrectStatusPresent(status)).isTrue();
    }

    @When("^I select the first available alert on All Alerts Page$")
    public void iSelectTheFirstAvailableAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectFirstAvailableAlert();
    }

    @Then("^I assert that I am not able to select key action type: \"(.*)\" for Alert$")
    public void iAssertThatIAmNotAbleToSelectKeyActionTypeForAlert(String action) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isCorrectButtonPresent(action)).isFalse();
    }

    @When("^I am on Alert Details Page$")
    public void iAmOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.manualAlertDetailsClick();
    }

    @When("^I am searching for alerts in status \"(.*)\", and type \"(.*)\" on My Alerts Page$")
    public void iAmSearchingForAlertsInStatusAndTypeOnMyAlertsPage(String status, String type) {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.fillDateFromField("01/05/2009");
        myAlertsPage.fillSearchAlertIdField("A%");
        myAlertsPage.selectType(type);
        myAlertsPage.selectStatus(status);
        myAlertsPage.clickSearch();
    }

    @When("^I am searching for alerts in status \"(.*)\", and type \"(.*)\" on All Alerts Page$")
    public void iAmSearchingForAllAlertsInStatusAndTypeOnAllAlertsPage(String status, String type) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.fillSearchAlertIdField("A%");
        allAlertsPage.openAdditionalAttributesSection();
        allAlertsPage.selectType(type);
        allAlertsPage.selectStatus(status);
        allAlertsPage.clickSearch();
    }

    @When("^I am linking Alert to new Case \\(Mass Action\\)$")
    public void iAmLinkingAlertToNewCaseMassAction() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseFirstAlertCheckBox();
        allAlertsPage.linkAlertToNewCase();
        allAlertsPage.provideLinkActionComment();
    }

    @When("^I am linking Alert to Existing Case$")
    public void iAmLinkingAlertToExistingCase() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillSearchCaseIdField("%C%");
        allAlertsPage.clickSearch();
        allAlertsPage.selectFirstAvailableCase();
    }

    @When("^I select alert and choose icon link Alert to existing Case \\(Mass Action\\)$")
    public void iSelectAlertAndChooseIconLinkAlertToExistingCaseMassAction() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseFirstAlertCheckBox();
        allAlertsPage.chooseLinkAlertToExistingCaseIcon();
    }

    @When("^I enter the comment on Action Comment Section on Alert Details Page$")
    public void iEnterTheCommentOnActionCommentSectionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.fillCommentField();
        alertDetailsManualPage.clickSave();
    }

    @Then("^I assert that I am not able to select icon type: \"(.*)\" for Mass Action Alerts on All Alerts Page$")
    public void iAssertThatIAmNotAbleToSelectIconTypeForMassActionAlertsOnAllAlertsPage(String iconType) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isCorrectIconPresent(iconType)).isFalse();
    }

    @When("^I select the first available case on All Cases Page$")
    public void iSelectTheFirstAvailableCaseOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectFirstAvailableCase();
    }

    @When("^I link an Alert to Current Case on Case Details Page$")
    public void iLinkAnAlertToCurrentCaseOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkAlertToCurrentCaseButton();
        caseDetailsPage.fillSearchAlertIdField("%A%");
        caseDetailsPage.clickSearch();
        caseDetailsPage.selectFirstAvailableAlert();
    }

    @When("^I link a specific Alert to Current Case on Case Details Page - Mass Action$")
    public void iLinkASpecificAlertToCurrentCaseOnCaseDetailsPageMassAction() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickLinkAlertToCurrentCaseButton();
        caseDetailsPage.fillSearchAlertIdFieldWithSpecificId();
        caseDetailsPage.clickSearch();
        caseDetailsPage.selectFirstAvailableAlert();
    }

    @Then("^I assert that button \"(.*)\" is not displayed on Case Details Page$")
    public void iAssertThatButtonIsNotDisplayedOnCaseDetailsPage(String buttonName) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isCorrectButtonPresent(buttonName)).isFalse();
    }

    @When("^I select alert and choose icon link Alert to current Case \\(Mass Action\\)$")
    public void iSelectAlertAndChooseIconLinkAlertToCurrentCaseMassAction() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseFirstAlertCheckBox();
        allAlertsPage.chooseLinkAlertToCurentCaseIcon();
    }

    @Then("^I assert that warning is displayed and Alert status is still \"(.*)\"$")
    public void iAssertThatWarningIsDisplayedAndAlertStatusIsStill(String status) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isCorrectStatusPresent(status)).isTrue();
        assertThat(alertDetailsManualPage.isCorrectWaringPresent()).isTrue();
    }

    @When("^I log into NetReveal as \"(.*)\" - ISP$")
    public void iLogIntoNetRevealAsISP(String userType) {
        switch (userType.toLowerCase()) {
            case "admin":
                loginPage.loginToNetRevealISP(Config.getUserDataAdminUsername());
                break;
            case "aml_analyst":
                loginPage.loginToNetRevealISP(Config.getUserDataAmlAnalystUsername());
                break;
            case "aml_officer":
                loginPage.loginToNetRevealISP(Config.getUserDataAmlOfficerUsername());
                break;
            case "aml_governance":
                loginPage.loginToNetRevealISP(Config.getUserDataAmlGovernanceUsername());
                break;
            case "reviewer":
                loginPage.loginToNetRevealISP(Config.getUserDataReviewerUsername());
                break;
            case "relationship_manager":
                loginPage.loginToNetRevealISP(Config.getUserDataRelationshipManagerUsername());
                break;
            case "assistant_relationship_manager":
                loginPage.loginToNetRevealISP(Config.getUserDataAssistantRelationshipManagerUsername());
                break;
            case "general_manager":
                loginPage.loginToNetRevealISP(Config.getUserDataGeneralManagerUsername());
                break;
            case "aml_governance2":
                loginPage.loginToNetRevealISP(Config.getUserDataAmlGovernance2Username());
                break;
            case "group_delegate":
                loginPage.loginToNetRevealISP(Config.getUserDataGroupDelegateUsername());
                break;
            case "quality_assurance_local":
                loginPage.loginToNetRevealISP(Config.getUserDataQualityAssuranceLocalUsername());
                break;
            case "quality_assurance":
                loginPage.loginToNetRevealISP(Config.getUserDataQualityAssuranceUsername());
                break;
            case "it_administrator_monitoring":
                loginPage.loginToNetRevealISP(Config.getUserDataItAdministratorMonitoringUsername());
                break;
            case "it_administrator_dispositive":
                loginPage.loginToNetRevealISP(Config.getUserDataItAdministratorDispositiveUsername());
                break;
            default:
                System.out.println("Enter the correct user type: [admin, AmlInquiry, [...]] " + userType);
                break;
        }
    }

    @Then("^I assert that I can not go to Alert Details Page by clicking Alert Identifier$")
    public void iAssertThatICanNotGoToAlertDetailsPageByClickingAlertIdentifier() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isAlertIdentifierHyperlinkPresent()).isFalse();
    }

    @When("^I select first alert and choose icon Close as Non Suspicious \\(Mass Action\\)$")
    public void iSelectFirstAlertAndChooseIconCloseAsNonSuspiciousMassAction() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.chooseFirstAlertCheckBox();
        alertDetailsManualPage.closeAlertAsNonSuspicious();
        alertDetailsManualPage.fillCloseAsNonSuspiciousCommentSecion();
        alertDetailsManualPage.clickSaveForCloseAsNonSuspicious();
    }

    @When("^I navigate to Related Alerts tab on Case Details Page$")
    public void iNavigateToRelatedAlertsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickOnRelatedAlertsTab();
    }

    @When("^I link first Alert to Current Case from Related Alerts tab on Case Details Page$")
    public void iLinkFirstAlertToCurrentCaseFromRelatedAlertsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickOnFirstCheckboxInRelatedAlertsTab();
        caseDetailsPage.clickLinkAlertToCurrentCaseIcon();
    }

    @When("^I am getting Alert ID from first Alert in Related Alerts tab on Case Details Page$")
    public void iAmGettingAlertIDFromFirstAlertInRelatedAlertsTabOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.getAlertIdFromFirstAlertInRelatedAlertsTab();
    }

    @Then("^I assert that storage Alert is not displayed in Related Alerts Tab on Case Detail Page$")
    public void iAssertThatStorageAlertIsNotDisplayedInRelatedAlertsTabOnCaseDetailPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isStoredAlerIdPresent()).isFalse();
    }

    @When("^I am going to Current Alerts tab$")
    public void iAmGoingToCurrentAlertsTab() {
        caseDetailsPage.clickCurrentAlertTab();
    }

    @Then("^I assert that storage Alert is displayed in Current Alerts Tab on Case Detail Page$")
    public void iAssertThatStorageAlertIsDisplayedInCurrentAlertsTabOnCaseDetailPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isStoredAlerIdPresent()).isTrue();
    }

    @When("^I search Alert with specific Alert Identifier on Related Alerts Section on Case Details Page$")
    public void iSearchAlertWithSpecificAlertIdentifierOnRelatedAlertsSectionOnCaseDetailsPage() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickOnSearchFieldInRelatedAlertsSection();
        caseDetailsPage.provideStoredIdToSearchFieldInRelatedAlertsSection();
    }

    @When("^I open AML Alerts Tab on Alert Details Page$")
    public void iOpenAmlAlertsTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickOpenAmlAlertsTab();
    }

    @Then("^I assert that Alert with correct ID is displayed on All Alert Page$")
    public void iAssertThatAlertWithCorrectIdIsDisplayedOnAllAlertPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isAppropriateAlertIdPresent()).isTrue();
    }

    @When("^I am clearing search criteria on All Alerts Page$")
    public void iAmClearingSearchCriteriaOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickClearButtonToClearSearchCriteria();
    }

    @Then("^I assert that warning with id \"(.*)\" is displayed on Alert Details Page$")
    public void iAssertThatWarningWithIdIsDisplayedOnAlertDetailsPage(String warningId) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(allAlertsPage.isAppropriateWarningPresent(warningId)).isTrue();
    }

    @Then("^I select group \"(.*)\" to whom the alert will be assigned$")
    public void iSelectGroupToWhomTheAlertWillBeAssigned(String groupName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectGroupToWhomTheAlertWillBeAssigned(groupName);
    }

    @Then("^I select second alert and choose icon Assign \\(Mass Action\\) in Open AML Alerts Tab$")
    public void iSelectSecondAlertAndChooseIconAssignMassActionInOpenAMLAlertsTab() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.chooseSecondAlertCheckBox();
        alertDetailsManualPage.assignAlertByClickinIcon();
    }

    @Then("^I select the first available alert in Open AML Alert Tab$")
    public void iSelectTheFirstAvailableAlertInOpenAmlAlertTab() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectFirstAvailableAlert();
    }

    @Then("^I assert that Alert is assigned to \"(.*)\"$")
    public void iAssertThatAlertIsAssignedTo(String assignment) {
        alertDetailsManualPage.makeSureThatPeopleAndDatesSectionIsOpen();
        assertThat(alertDetailsManualPage.isAppropriateAssignmentPresent(assignment)).isTrue();
    }

    @Then("^I select first alert and choose icon Assign \\(Mass Action\\) on All Alerts Page$")
    public void iSelectFirstAlertAndChooseIconAssignMassActionOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseFirstAlertCheckBoxAllAlertsPage();
        allAlertsPage.assignIconByClickinIcon();
    }

    @Then("^I am getting Alert ID from first Alert on All Alerts Page$")
    public void iAmGettingAlertIdFromFirstAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.getAlertIdFromFirstAlert();
    }

    @Then("^I assert that first Alert is assigned to user \"(.*)\" on All Alerts Page$")
    public void iAssertThatFirstAlertIsAssignedToUserOnAllAlertsPage(String assignment) {
        assertThat(allAlertsPage.getAssignment().contains(assignment));
    }

    @When("^I am updating description area with text on Alert Details Page$")
    public void iAmUpdatingDescriptionAreaWithTextOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.fillDescriptionField();
    }

    @Then("^I assert that description area contains text entered during the edition on Alert Details Page$")
    public void iAssertThatDescriptionAreaContainsTextEnteredDuringTheEditionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isTextEnteredDuringEditionPresent()).isTrue();
    }

    @Then("^I assert that I can not Update Alert on Alert Details Page$")
    public void iAssertThatICanNotUpdateAlertOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isUpdateAlertDetailsButtonPresent()).isFalse();
    }
}