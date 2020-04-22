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