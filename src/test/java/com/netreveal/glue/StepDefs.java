package com.netreveal.glue;

import com.netreveal.pages.*;
import com.netreveal.pages.other.*;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.Utils;
import com.util.Config;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;
import org.openqa.selenium.By;

import java.io.IOException;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDate;

import static com.google.common.truth.Truth.assertThat;
import static com.util.Config.getLoginURL;

public class StepDefs {
    private CommonNetRevealPage commonNetRevealPage;
    private CounterpartsFSGsDetailPage counterpartsFSGsDetailPage;
    private EimCounterpartPage eimCounterpartPage;
    private FreeTextSearchPage freeTextSearchPage;
    private HomePage homePage;
    private LoginPage loginPage;
    private MainMenuPage mainMenuPage;
    private PersonalCustomerSummaryPage personalCustomerSummaryPage;
    private SearchCasePage searchCasePage;
    private SimpleSupport simpleSupport;
    private TransactionDetailsPage transactionDetailsPage;
    private TransactionSummaryDetailsPage transactionSummaryDetailsPage;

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

    @When("^I am logging out")
    public void iLogOut() {
        loginPage = mainMenuPage.clickOnLogout();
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

    @Then("^I check if there is word \"(.*)\" in the file \"(.*)\"$")
    public void iCheckIfThereIsWordInTheFile(String word, String filePath) throws IOException {
        Utils utils = new Utils();
        Path tempPath = Paths.get(filePath);
        Path path = Paths.get(tempPath.getParent() + "/" + LocalDate.now() + "/" + tempPath.getFileName());
        assertThat(utils.isWordInTheFile(word, path)).isFalse();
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

    @Then("^I assert that the \"(.*)\" option is not visible on the Organization Unit drop down list Search Case Page$")
    public void iAssertThatTheOptionIsNotVisibleOnTheOrganizationUnitDropDownListSearchCasePage(String option) {
        searchCasePage = SearchCasePage.initSearchCasePage();
        assertThat(searchCasePage.isOrgUnitOptionPresent(option)).isFalse();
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

    @Then("^I assert that menu item: \"(.*)\" is \"(.*)\"$")
    public void iAssertThatMenuItemIs(String menuItem, String isVisible) {
        if (isVisible.startsWith("visible")) {
            assertThat(mainMenuPage.isMenuItemPresent(menuItem)).isTrue();
        } else {
            assertThat(mainMenuPage.isMenuItemPresent(menuItem)).isFalse();
        }
    }

    @Then("^I assert that case cannot be create$")
    public void iAssertThatCaseCannotBeCreate() {
        homePage = HomePage.initHomePage();
        assertThat(homePage.isCreateNewCaseOptionPresent()).isFalse();
    }

    @Then("^I am not able to access all cases as business group accessed from a Home Page$")
    public void iAmNotAbleToAccessAllCasesAsBusinessGroupAccessedFromAHomePage() {
        homePage = HomePage.initHomePage();
        assertThat(homePage.isAllCasesOptionPresent()).isFalse();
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
}