package com.netreveal.glue;

import com.netreveal.pages.*;
import com.netreveal.pages.menuItems.Administration.Authentication.CreateUserPage;
import com.netreveal.pages.menuItems.Administration.Authentication.UsersPage;
import com.netreveal.pages.menuItems.BackOffice.AccountsPage;
import com.netreveal.pages.menuItems.BackOffice.Subjects.CounterpartiesPage;
import com.netreveal.pages.menuItems.BackOffice.Subjects.CounterpartsFSGs;
import com.netreveal.pages.menuItems.BackOffice.TransactionsPage;
import com.netreveal.pages.menuItems.CommandAndControl.ReportBuilderPage;
import com.netreveal.pages.menuItems.GroupWork.AllAlertsPage;
import com.netreveal.pages.menuItems.GroupWork.AllCasesPage;
import com.netreveal.pages.menuItems.GroupWork.AllMinorGroupsPage;
import com.netreveal.pages.menuItems.Help.EIMInvestigatorUserGuidePage;
import com.netreveal.pages.menuItems.MyWork.MyActiveCasesPage;
import com.netreveal.pages.menuItems.MyWork.MyAlerts.CreateAlertPage;
import com.netreveal.pages.menuItems.MyWork.MyAlerts.MyAlertsPage;
import com.netreveal.pages.menuItems.MyWork.MyCases.CreateCasePage;
import com.netreveal.pages.menuItems.MyWork.MyCases.MyCasesPage;
import com.netreveal.pages.menuItems.MyWork.MyMinorGroups.CreateMinorGroupPage;
import com.netreveal.pages.menuItems.MyWork.MyMinorGroups.MyMinorGroupsPage;
import com.netreveal.pages.menuItems.MyWork.MyNotifications.InboxPage;
import com.netreveal.pages.menuItems.ServicesManager.SendTestMessagePage;
import com.netreveal.pages.other.*;
import com.netreveal.support.*;
import com.util.Config;
import cucumber.api.DataTable;
import cucumber.api.java.en.Given;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.InvalidArgumentException;
import org.openqa.selenium.WebElement;

import java.io.IOException;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;
import static com.util.Config.getLoginURL;

public class StepDefs {
    private ScenarioDataContainer scenarioDataContainer;


    public StepDefs(ScenarioDataContainer scenarioDataContainer) {
        this.scenarioDataContainer = scenarioDataContainer;
    }

    private AccountsPage accountsPage;
    private AlertDetailsManualPage alertDetailsManualPage;
    private AlertEntitiesPage alertEntitiesPage;
    private AllAlertsPage allAlertsPage;
    private AllCasesPage allCasesPage;
    private AllMinorGroupsPage allMinorGroupsPage;
    private AmlAlertDetailsPage amlAlertDetailsPage;
    private CaseDetailsPage caseDetailsPage;
    private CaseReassignUserSearchPage caseReassignUserSearchPage;
    private CommonNetRevealPage commonNetRevealPage;
    private CounterpartiesPage counterpartiesPage;
    private CounterpartsFSGs counterpartsFSGs;
    private CounterpartsFSGsDetailPage counterpartsFSGsDetailPage;
    private CreateAlertPage createAlertPage;
    private CreateCasePage createCasePage;
    private CreateMinorGroupPage createMinorGroupPage;
    private CreateUserPage createUserPage;
    private EimCounterpartPage eimCounterpartPage;
    private EIMInvestigatorUserGuidePage eimInvestigatorUserGuidePage;
    private FreeTextSearchPage freeTextSearchPage;
    private HomePage homePage;
    private LoginPage loginPage;
    private MainMenuPage mainMenuPage;
    private MassReassignUserSearch massReassignUserSearch;
    private MyActiveCasesPage myActiveCasesPage;
    private MyAlertsPage myAlertsPage;
    private MyCasesPage myCasesPage;
    private MyMinorGroupsPage myMinorGroupsPage;
    private PersonalCustomerSummaryPage personalCustomerSummaryPage;
    private ReportBuilderPage reportBuilderPage;
    private SearchCaseForLinkingToAlertPage searchCaseForLinkingToAlertPage;
    private SearchCasePage searchCasePage;
    private SearchUserPage searchUserPage;
    private SelectReasonAndCommentPage selectReasonAndCommentPage;
    private SendTestMessagePage sendTestMessagePage;
    private SimpleSupport simpleSupport;
    private TransactionDetailsPage transactionDetailsPage;
    private TransactionsPage transactionsPage;
    private TransactionSummaryDetailsPage transactionSummaryDetailsPage;
    private UserDetailPage userDetailPage;
    private UsersPage usersPage;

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
    public void iLogIntoNetRevealAs(String userType) throws Exception {
        switch (userType.toLowerCase()) {
            case "admin":
                loginPage.loginToNetReveal(Config.getUserDataAdminUsername(),
                        Config.getUserDataAdminPassword());
                break;
            case "demo.alertinvestigator":
            case "alert_investigator":
            case "demo eim aml investigator":
                loginPage.loginToNetReveal(Config.getUserDataDemoEimAmlInvestigatorUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.amlinvestigatorbgl":
            case "aml_investigator_blg":
            case "demo aml investigator bgl":
                loginPage.loginToNetReveal(Config.getUserDataDemoAMLInvestigatorBGLUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.amloptimization":
            case "aml_optimization":
            case "demo aml optimization":
                loginPage.loginToNetReveal(Config.getUserDataDemoAMLOptimizationUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.amloptimizationanalystbasic":
            case "aml_optimization_analyst_basic":
            case "demo aml optimization data analyst basic":
                loginPage.loginToNetReveal(Config.getUserDataDemoAMLOptimizationAnalystBasicUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.amloptimizationdataanalyst":
            case "aml_optimization_analyst":
            case "demo aml optimization data analyst":
                loginPage.loginToNetReveal(Config.getUserDataDemoAMLOptimizationDataAnalystUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.amloptimizationsupervisor":
            case "aml_optimization_supervisor":
            case "demo aml optimization supervisor":
                loginPage.loginToNetReveal(Config.getUserDataDemoAMLOptimizationSupervisorUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.amlscenariomanager":
            case "aml_scenario_manager":
            case "demo aml scenario manager":
                loginPage.loginToNetReveal(Config.getUserDataDemoAMLScenarioManagerUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.bgladministration":
            case "bgl_administration":
            case "demo bgl administration":
                loginPage.loginToNetReveal(Config.getUserDataDemoBGLAdministrationUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.bglreporting":
            case "bgl_reporting":
            case "demo bgl reporting":
                loginPage.loginToNetReveal(Config.getUserDataDemoBGLReportingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.commandandcontroladministrator":
            case "command_and_control_administrator":
            case "demo command and control administrator":
                loginPage.loginToNetReveal(Config.getUserDataDemoCommandAndControlAdministratorUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.commandandcontrolreportbuilder":
            case "command_and_control_report_builder":
            case "demo command and control report builder":
                loginPage.loginToNetReveal(Config.getUserDataDemoCommandAndControlReportBuilderUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.configuratorrole":
            case "configurator role":
            case "demo configurator role":
                loginPage.loginToNetReveal(Config.getUserDataDemoConfiguratorRoleUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.eimcaseinvestigatorbgl":
            case "eim_case_investigator_bgl":
            case "demo eim case investigator bgl":
                loginPage.loginToNetReveal(Config.getUserDataDemoEIMCaseInvestigatorBGLUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.encoderbgl":
            case "encoder_bgl":
            case "demo encoder uar other department":
                loginPage.loginToNetReveal(Config.getUserDataDemoEncoderUAROtherDepartmentUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.encoderuarodcommercial":
            case "encoder_uar_other_department_commercial":
            case "demo encoder uar other department commercial":
                loginPage.loginToNetReveal(Config.getUserDataDemoEncoderUAROtherDepartmentCommercialUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.encoderuarodemployee":
            case "encoder_uar_other_department_employee":
            case "demo encoder uar other department employee":
                loginPage.loginToNetReveal(Config.getUserDataDemoEncoderUAROtherDepartmentEmployeeUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.encoderuarodmerchant":
            case "encoder_uar_other_department_merchant":
            case "demo encoder uar other department merchant":
                loginPage.loginToNetReveal(Config.getUserDataDemoEncoderUAROtherDepartmentMerchantUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.encoderuarodprivatebanking":
            case "encoder_uar_other_department_private_banking":
            case "demo encoder uar other department private banking":
                loginPage.loginToNetReveal(Config.sUserDataDemoEncoderUAROtherDepartmentPrivateBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.encoderuarodretailbanking":
            case "encoder_uar_other_department_retail_banking":
            case "demo encoder uar other department retail banking":
                loginPage.loginToNetReveal(Config.getUserDataDemoEncoderUAROtherDepartmentRetailBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.externalcomplianceusercommercial":
            case "external_compliance_user_comercial":
            case "demo external compliance user commercial":
                loginPage.loginToNetReveal(Config.getUserDataDemoExternalComplianceUserCommercialUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.externalcomplianceuseremployee":
            case "external_compliance_user_employee":
            case "demo external compliance user employee":
                loginPage.loginToNetReveal(Config.getUserDataDemoExternalComplianceUserEmployeeUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.externalcomplianceusermerchant":
            case "external compliance user merchant":
            case "demo external compliance user mechant":
                loginPage.loginToNetReveal(Config.getUserDataDemoExternalComplianceUserMerchantUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.externalcomplianceuserprivatebanking":
            case "external_compliance_user_private_banking":
            case "demo external compliance user private banking":
                loginPage.loginToNetReveal(Config.getUserDataDemoExternalComplianceUserPrivateBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.externalcomplianceuserretailbanking":
            case "external_compliance_user_retail_banking":
            case "demo external compliance user retail banking":
                loginPage.loginToNetReveal(Config.getUserDataDemoExternalUserComplianceRetailBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.itadministrator":
            case "it_administrator":
            case "demo it administrator":
                loginPage.loginToNetReveal(Config.getUserDataDemoITAdministratorUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l1analystcommercial":
            case "l1_analyst_commercial":
            case "demo l1 analyst commercial":
                loginPage.loginToNetReveal(Config.getUserDataDemoL1AnalystCommercialUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l1analystmerchant":
            case "l1_analyst_merchant":
            case "l1 analyst merchant":
            case "demo l1 analyst merchant":
                loginPage.loginToNetReveal(Config.getUserDataDemoL1AnalystMerchantUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l1analystprivatebanking":
            case "l1_analyst_private_banking":
            case "demo l1 analyst private banking":
                loginPage.loginToNetReveal(Config.getUserDataDemoL1AnalystPrivateBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l1analystretailbanking":
            case "l1_analyst_retail_banking":
            case "demo l1 analyst retail banking":
                loginPage.loginToNetReveal(Config.getUserDataDemoL1AnalystRetailBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l1qualityreviewercommercial":
            case "l1_qa_reviewer_commercial":
            case "demo l1 qa reviewer commercial":
                loginPage.loginToNetReveal(Config.getUserDataDemoL1QualityReviewerCommercialUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l1qualityreviewermerchant":
            case "l1_qa_reviewer_merchant":
            case "demo l1 qa reviewer merchant":
                loginPage.loginToNetReveal(Config.getUserDataDemoL1QualityReviewerMerchantUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l1qualityreviewerprivatebanking":
            case "l1_qa_reviewer_private_banking":
            case "demo l1 qa reviewer private banking":
                loginPage.loginToNetReveal(Config.getUserDataDemoL1QualityReviewerPrivateBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l1qualityreviewerretailbanking":
            case "l1_qa_reviewer_retail_banking":
            case "demo l1 qa reviewer retail banking":
                loginPage.loginToNetReveal(Config.getUserDataDemoL1QualityReviewerRetailBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l1supervisorcommercial":
            case "l1_supervisor_commercial":
            case "demo l1 supervisor commercial":
                loginPage.loginToNetReveal(Config.getUserDataDemoL1SupervisorCommercialUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l1supervisormerchant":
            case "l1_supervisor_merchant":
            case "demo l1 supervisor merchant":
                loginPage.loginToNetReveal(Config.getUserDataDemoL1SupervisorMerchantUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l1supervisorprivatebanking":
            case "l1_supervisor_private_banking":
            case "demo l1 supervisor private banking":
                loginPage.loginToNetReveal(Config.getUserDataDemoL1SupervisorPrivateBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l1supervisorretailbanking":
            case "l1_supervisor_retail_banking":
            case "demo l1 supervisor retail banking":
                loginPage.loginToNetReveal(Config.getUserDataDemoL1SupervisorRetailBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l1supportcommercial":
            case "l1_support_commercial":
            case "demo l1 support commercial":
                loginPage.loginToNetReveal(Config.getUserDataDemoL1SupportCommercialUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l1supportmerchant":
            case "l1_support_merchant":
            case "demo l1 support merchant":
                loginPage.loginToNetReveal(Config.getUserDataDemoL1SupportMerchantUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l1supportprivatebanking":
            case "l1_support_private_banking":
            case "demo l1 support private banking":
                loginPage.loginToNetReveal(Config.getUserDataDemoL1SupportPrivateBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l1supportretailbanking":
            case "l1_support_retail_banking":
            case "demo l1 support retail banking":
                loginPage.loginToNetReveal(Config.getUserDataDemoL1SupportRetailBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l2investigatorcommercial":
            case "l2_investigator_commercial":
            case "demo l2 investigator commercial":
                loginPage.loginToNetReveal(Config.getUserDataDemoL2InvestigatorCommercialUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l2investigatoremployee":
            case "l2_investigator_employee":
            case "demo l2 investigator employee":
                loginPage.loginToNetReveal(Config.getUserDataDemoL2InvestigatorEmployeeUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l2investigatormerchant":
            case "l2_investigator_merchant":
            case "demo l2 investigator merchant":
                loginPage.loginToNetReveal(Config.getUserDataDemoL2InvestigatorMerchantUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l2investigatorprivatebanking":
            case "l2_investigator_private_banking":
            case "demo l2 investigator private banking":
                loginPage.loginToNetReveal(Config.getUserDataDemoL2InvestigatorPrivateBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l2investigatorretailbanking":
            case "l2_investigator_retail_banking":
            case "demo l2 investigator retail banking":
                loginPage.loginToNetReveal(Config.getUserDataDemoL2InvestigatorRetailBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l2seniorinvestigatorcommercial":
            case "l2_senior_investigator_commercial":
            case "demo l2 senior investigator commercial":
                loginPage.loginToNetReveal(Config.getUserDataDemoL2SeniorInvestigatorCommercialUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l2seniorinvestigatoremployee":
            case "l2_senior_investigator_employee":
            case "demo l2 senior investigator employee":
                loginPage.loginToNetReveal(Config.getUserDataDemoL2SeniorInvestigatorEmployeeUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l2seniorinvestigatormerchant":
            case "l2_senior_investigator_merchant":
            case "demo l2 senior investigator merchant":
                loginPage.loginToNetReveal(Config.getUserDataDemoL2SeniorInvestigatorMerchantUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l2seniorinvestigatorprivatebanking":
            case "l2_senior_investigator_private_banking":
            case "demo l2 senior investigator private banking":
                loginPage.loginToNetReveal(Config.getUserDataDemoL2SeniorInvestigatorPrivateBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l2seniorinvestigatorretailbanking":
            case "l2_senior_investigator_retail_banking":
            case "demo l2 senior investigator retail banking":
                loginPage.loginToNetReveal(Config.getUserDataDemoL2SeniorInvestigatorRetailBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l2supportcommercial":
            case "l2_support_commercial":
            case "demo l2 support commercial":
                loginPage.loginToNetReveal(Config.getUserDataDemoL2SupportCommercialUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l2supportemployee":
            case "l2_support_employee":
            case "demo l2 support employee":
                loginPage.loginToNetReveal(Config.getUserDataDemoL2SupportEmployeeUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l2supportmerchant":
            case "l2_support_merchant":
            case "demo l2 support merchant":
                loginPage.loginToNetReveal(Config.getUserDataDemoL2SupportMerchantUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l2supportprivatebanking":
            case "l2_support_private_banking":
            case "demo l2 support private banking":
                loginPage.loginToNetReveal(Config.getUserDataDemoL2SupportPrivateBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l2supportretailbanking":
            case "l2_support_retail_banking":
            case "demo l2 support retail banking":
                loginPage.loginToNetReveal(Config.getUserDataDemoL2SupportRetailBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l3investigatorcommercial":
            case "l3_investigator_commercial":
            case "demo l3 investigator commercial":
                loginPage.loginToNetReveal(Config.getUserDataDemoL3InvestigatorCommercialUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l3investigatoremployee":
            case "l3_investigator_employee":
            case "demo l3 investigator employee":
                loginPage.loginToNetReveal(Config.getUserDataDemoL3InvestigatorEmployeeUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l3investigatormerchant":
            case "l3_investigator_merchant":
            case "demo l3 investigator merchant":
                loginPage.loginToNetReveal(Config.getUserDataDemoL3InvestigatorMerchantUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l3investigatorprivatebanking":
            case "l3_investigator_private_banking":
            case "demo l3 investigator private banking":
                loginPage.loginToNetReveal(Config.getUserDataDemoL3InvestigatorPrivateBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l3investigatorretailbanking":
            case "l3_investigator_retail_banking":
            case "demo l3 investigator retail banking":
                loginPage.loginToNetReveal(Config.getSerDataDemoL3InvestigatorRetailBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l3seniorinvestigatorcommercial":
            case "l3_senior_investigator_commercial":
            case "demo l3 senior investigator commercial":
                loginPage.loginToNetReveal(Config.getUserDataDemoL3SeniorInvestigatorCommercialUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l3seniorinvestigatoremployee":
            case "l3_senior_investigator_employee":
            case "demo l3 senior investigator employee":
                loginPage.loginToNetReveal(Config.getUserDataDemoL3SeniorInvestigatorEmployeeUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l3seniorinvestigatormerchant":
            case "l3_senior_investigator_merchant":
            case "demo l3 senior investigator merchant":
                loginPage.loginToNetReveal(Config.sUserDataDemoL3SeniorInvestigatorMerchantUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l3seniorinvestigatorprivatebanking":
            case "l3_senior_investigator_private_banking":
            case "demo l3 senior investigator private banking":
                loginPage.loginToNetReveal(Config.getUserDataDemoL3SeniorInvestigatorPrivateBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.l3seniorinvestigatorretailbanking":
            case "l3_senior_investigator_retail_banking":
            case "demo l3 senior investigator retail banking":
                loginPage.loginToNetReveal(Config.getUserDataDemoL3SeniorInvestigatorRetailBankingUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.queuesupervisor":
            case "queue_supervisor":
            case "demo queue supervisor":
                loginPage.loginToNetReveal(Config.getUserDataDemoQueueSupervisorUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.smadmincompliance":
            case "sm_admin_compliance":
            case "demo sm admin compliance":
                loginPage.loginToNetReveal(Config.getUserDataDemoSMAdminComplianceUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "demo.useradministrator":
            case "user_administrator":
            case "demo user administrator":
                loginPage.loginToNetReveal(Config.getUserDataDemoUserAdministratorUsername(),
                        Config.getUserDataDemoUsersPassword());
                break;
            case "test.l1analyst":
            case "test_l1_analyst":
            case "test l1 analyst":
                loginPage.loginToNetReveal(Config.getUserDataTestL1Analyst(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.l1analyst2":
            case "test_l1_anlyst_2":
            case "test l1 analyst 2":
                loginPage.loginToNetReveal(Config.getUserDataTestL1Analyst2(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.l1supervisor":
            case "test_l1_supervisor":
            case "test l1 supervisor":
                loginPage.loginToNetReveal(Config.getUserDataTestL1Supervisor(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.l1supervisor2":
            case "test_l1_supervisor_2":
            case "test l1 supervisor 2":
                loginPage.loginToNetReveal(Config.getUserDataTestL1Supervisor2(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.l1qareviewer":
            case "test_l1_qa_reviewer":
            case "test l1 qa reviewer":
                loginPage.loginToNetReveal(Config.getUserDataTestL1QAReviewer(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.l1qareviewer2":
            case "test_l1_qa_reviewer_2":
            case "test l1 qa reviewer 2":
                loginPage.loginToNetReveal(Config.getUserDataTestL1QAReviewer2(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.l1support":
            case "test_l1_support":
            case "test l1 support":
                loginPage.loginToNetReveal(Config.getUserDataTestL1Support(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.l1.support2":
            case "test_l1_support_2":
            case "test l1 support 2":
                loginPage.loginToNetReveal(Config.getUserDataTestL1Support2(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.l2investigator":
            case "test_l2_investigator":
            case "test l2 investigator":
                loginPage.loginToNetReveal(Config.getUserDataTestL2Investigator(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.l2investigator2":
            case "test_l2_investigator_2":
            case "test l2 investigator 2":
                loginPage.loginToNetReveal(Config.getUserDataTestL2Investigator2(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.encoderuarotherdepartment":
            case "test_encoder_uar_other_department":
            case "test encoder uar other department":
                loginPage.loginToNetReveal(Config.getUserDataTestEncoderUAROtherDepartment(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.encoderuarotherdepartment2":
            case "test_encoder_uar_other_department_2":
            case "test encoder uar other department 2":
                loginPage.loginToNetReveal(Config.getUserDataTestEncoderUAROtherDepartment2(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.l2seniorinvestigator":
            case "test_l2_senior_investigator":
            case "test l2 senior investigator":
                loginPage.loginToNetReveal(Config.getUserDataTestL2SeniorInvestigator(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.l2seniorinvestigator2":
            case "test_l2_senior_investigator_2":
            case "test l2 senior investigator 2":
                loginPage.loginToNetReveal(Config.getUserDataTestL2SeniorInvestigator2(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.l2support":
            case "test_l2_support":
            case "test l2 support":
                loginPage.loginToNetReveal(Config.getUserDataTestL2Support(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.l2support2":
            case "test_l2_support_2":
            case "test l2 support 2":
                loginPage.loginToNetReveal(Config.getUserDataTestL2Support2(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.l3investigator":
            case "test_l3_investigator":
            case "test l3 investigator":
                loginPage.loginToNetReveal(Config.getUserDataTestL3Investigator(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.l3investigator2":
            case "test_l3_investigator_2":
            case "test l3 investigator 2":
                loginPage.loginToNetReveal(Config.getUserDataTestL3Investigator2(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.l3seniorinvestigator":
            case "test_l3_senior_investigator":
            case "test l3 senior investigator":
                loginPage.loginToNetReveal(Config.getUserDataTestL3SeniorInvestigator(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.l3seniorinvestigator2":
            case "test_l3_senior_investigator_2":
            case "test l3 senior investigator 2":
                loginPage.loginToNetReveal(Config.getUserDataTestL3SeniorInvestigator2(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.smadmincompliance":
            case "test_sm_admin_compliance":
            case "test sm admin compliance":
                loginPage.loginToNetReveal(Config.getUserDataTestSMAdminCompliance(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.smadmincompliance2":
            case "test_sm_admin_compliance_2":
            case "test sm admin compliance 2":
                loginPage.loginToNetReveal(Config.getUserDataTestSMAdminCompliance2(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.useradministrator":
            case "test_user_administrator":
            case "test user administrator":
                loginPage.loginToNetReveal(Config.getUserDataTestUserAdministrator(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.useradministrator2":
            case "test_user_administrator_2":
            case "test user administrator 2":
                loginPage.loginToNetReveal(Config.getUserDataTestUserAdministrator2(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.itadministrator":
            case "test_it_administrator":
            case "test it administrator":
                loginPage.loginToNetReveal(Config.getUserDataTestITAdministrator(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.itadministrator2":
            case "test_it_administrator_2":
            case "test it administrator 2":
                loginPage.loginToNetReveal(Config.getUserDataTestITAdministrator2(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.externaluser":
            case "test_external_user":
            case "test external user":
                loginPage.loginToNetReveal(Config.getUserDataTestExternalUser(),
                        Config.getUserDataTestUsersPassword());
                break;
            case "test.externaluser2":
            case "test_external_user_2":
            case "test external user 2":
                loginPage.loginToNetReveal(Config.getUserDataTestExternalUser2(),
                        Config.getUserDataTestUsersPassword());
                break;
            default:
                throw new Exception("USER NOT RECOGNIZED " + userType);
                //System.out.println("Enter the correct user type: [admin, AmlInquiry, [...]] " + userType);
                //break;
        }
    }

    @When("^I am on Main Menu")
    public void iAmOnMainMenu() {
        mainMenuPage = MainMenuPage.initMainMenuPage();
        for (int i = 0; i < 3; i++) {
            try {
                mainMenuPage.goToMainMenuSection();
                break;
            } catch (Exception tryOneMoreTime) {
                i++;
            }
        }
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

    @When("^I am providing and submitting a search criteria on All Alerts:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnAllAlerts(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setAllAlerts(list);
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillAllAlertsFields(simpleSupport.getAllAlerts(), list);
        allAlertsPage.clickSearch();
    }

    @When("^I open menu item: \"(.*)\"$")
    public void iOpenMenuItem(String pageName) {
        mainMenuPage = MainMenuPage.initMainMenuPage();
        for (int i = 0; i < 3; i++) {
            try {
                commonNetRevealPage = mainMenuPage.goToPage(pageName);
                break;
            } catch (Exception tryOneMoreTime) {
                mainMenuPage.closeMenu();
                mainMenuPage.goToMainMenuSection();
                i++;
            }
        }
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

    @Then("^I see successfully created Manual Alert with alert ID, status and description$")
    public void iSeeSuccessfullyCreatedManualAlertWithAlertIDStatusAndDescription() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.verifyAlertCreatedSuccessfully());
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

    @Then("^I double-check if Description column can be added to my alerts$")
    public void iDoubleCheckIfDescriptionColumnCanBeAddedToMyAlerts() {
        myAlertsPage = MyAlertsPage.initMyAlertsPage();
        myAlertsPage.selectDescriptionToBeVisible();
        assertThat(myAlertsPage.isDescriptionVisible()).isTrue();
        myAlertsPage.selectDescriptionToBeInvisible();
        assertThat(myAlertsPage.isDescriptionVisible()).isFalse();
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

    @When("^I am searching for all alerts in status \"(.*)\"$")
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

    @Then("^I assert that \"(.*)\" button is not displayed on My Active Cases section on homepage$")
    public void iAssertThatButtonIsNotDisplayedOnMyActiveCasesSection(String buttonName) {
        homePage = HomePage.initHomePage();
        assertThat(homePage.isButtonDisplayed(buttonName)).isFalse();
    }

    @Then("^I assert that \"(.*)\" button is not displayed on My Cases page$")
    public void iAssertThatButtonIsNotDisplayedOnMyCasesPage(String buttonName) {
        myCasesPage = MyCasesPage.initMyCasesPage();
        assertThat(myCasesPage.isButtonDisplayed(buttonName)).isFalse();
    }

    @Then("^I assert that \"(.*)\" button is not displayed on Alert Details Manual page$")
    public void iAssertThatButtonIsNotDisplayedOnAlertDetailsManualPage(String buttonName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isButtonDisplayed(buttonName)).isFalse();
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

    @When("^I am providing and submitting a search criteria on My Cases:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnMyAlerts(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setMyCasesList(list);
        myCasesPage = MyCasesPage.initMyCasesPage();
        myCasesPage.fillMyAlertsFields(simpleSupport.getMyCases());
        myCasesPage.clickSearch();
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

    @Then("^I assert that the \"(.*)\" option is \"(.*)\" on the label Create New Alert drop down list on Home Page$")
    public void iAssertThatTheOptionIsOnTheLabelCreateNewAlertDropDownListOnHomePage(String option, String isVisible) {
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

    @When("^I am searching for alert with ID \"(.*)\" on all alerts page$")
    public void iAmSearchingForAlertWithIdOnAllAlertsPage(String id) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.fillDateFromField("01/05/2009");
        allAlertsPage.fillSearchAlertIdField(id);
        allAlertsPage.clickSearch();
    }

    @When("^I am searching for an alert with ID on all alerts page$")
    public void iAmSearchingForAlertWithIdOnAllAlertsPage() throws Exception {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        String id = scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId);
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
        assertThat(simpleSupport.getTransactionSummaryDetails().getAmountInOperationCurrency().replaceAll("\\s", ""))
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

    @When("^I search for a customer using Customer ID: \"(.*)\"$")
    public void iSearchForACustomerUsingCustomerId(String customerId) {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        createAlertPage.searchForCustomerUsingId(customerId);
    }

    @When("^I search for a customer using Pep's Customer ID")
    public void iSearchForACustomerUsingPepsCustomerId() throws Exception {
        String pepCustomerId = scenarioDataContainer.getValue(ScenarioDataContainer.Property.pepCustomerId);
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        createAlertPage.searchForCustomerUsingId(pepCustomerId);
    }

    @When("^I search for a customer using non PEP's and non EoB customer Id")
    public void iSearchForACustomerUsingNonPepsAndNonEobCustomerId() throws Exception {
        String nonPepsAndNonEobCustomerId = scenarioDataContainer.getValue(
                ScenarioDataContainer.Property.nonPepsAndNonEobCustomerId);
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        createAlertPage.searchForCustomerUsingId(nonPepsAndNonEobCustomerId);
    }

    @When("^I select first customer from the list$")
    public void iSelectFirstCustomerFromTheList() {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        createAlertPage.selectFirstCustomerFromTheList();
    }

    @Then("^The alert is created and I am on details page$")
    public void theAlertIsCreatedAndIAmOnDetailsPage() throws Exception {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.verifyAlertCreatedSuccessfully()).isTrue();
        String alertId = alertDetailsManualPage.getAlertId();
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.alertId, alertId);
    }

    @Then("^The alert Y is created and I am on details page$")
    public void theAlertYIsCreatedAndIAmOnDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.verifyAlertCreatedSuccessfully()).isTrue();
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.alertIdY, alertDetailsManualPage.getAlertId());
    }

    @When("^I fill the step2 fields with the following data:$")
    public void iFillTheStep2FieldsWithTheFollowingData(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateAlert(list);
        createAlertPage.fillStep2NewAlertFields(simpleSupport.getCreateAlert());
    }

    @When("^I click save button to create new alert$")
    public void iClickSaveButtonToCreateNewAlert() {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        createAlertPage.saveNewAlert();
    }

    @Then("^I assert that there are (\\d+) options on the Alert Category drop down list BGL Create Alert Page$")
    public void iAssertThatThereAreOptionsOnTheAlertCategoryDropDownListBglCreateAlertPage(int noOptionsExpected) {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        assertThat(createAlertPage.getNumberOfAlertCategoryOptions()).isEqualTo(noOptionsExpected);
    }

    @Then("^I assert that following options are visible on the Alert Category drop down list BGL Create Alert Page:$")
    public void iAssertThatFollowingOptionsAreVisibleOnTheAlertCategoryDropDownListBglCreateAlertPage(DataTable table) {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        List<String> options = table.asList(String.class);
        for (String option : options) {
            assertThat(createAlertPage.isOptionVisibleInAlertCategoryDropDown(option)).isTrue();
        }
    }

    @Then("^I assert that new alert properties are correct:$")
    public void iAssertThatNewAlertPropertiesAreCorrect(DataTable dataTable) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        Map<String, String> map = dataTable.asMap(String.class, String.class);
        assertThat(alertDetailsManualPage.verifyNewAlertProperties(map)).isTrue();
    }

    @When("^I am on Alert Details Page and I complete Analysis section$")
    public void iAmOnAlertDetailsPageAndICompleteAnalysisSection() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.switchToAnalysisTab();
        alertDetailsManualPage.putNoteIntoAnalysisTextarea("AutoTest");
        alertDetailsManualPage.saveAnalysisNote();
        scenarioDataContainer.putValue(
                ScenarioDataContainer.Property.analystNote, alertDetailsManualPage.getNoteFromAnalysisTextarea());
    }

    @When("^I am on Alert Details Page and I update Analysis section$")
    public void iAmOnAlertDetailsPageAndIUpdateAnalysisSection() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.switchToAnalysisTab();
        if (!alertDetailsManualPage.getNoteFromAnalysisTextarea().isEmpty()) {
            alertDetailsManualPage.putNoteIntoAnalysisTextarea("AutoTest - update");
            alertDetailsManualPage.saveAnalysisNote();
            scenarioDataContainer.putValue(
                    ScenarioDataContainer.Property.analystNote, alertDetailsManualPage.getNoteFromAnalysisTextarea());
        }
    }

    @Then("^I am on Alert Details Page and I assert that Analyst note is correct$")
    public void iAmOnAlertDetailsPageAndIAssertThatAnalystNoteIsCorrect() throws Exception {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.switchToAnalysisTab();
        assertThat(alertDetailsManualPage.isAnalystNoteCorrect(
                scenarioDataContainer.getValue(ScenarioDataContainer.Property.analystNote))).isTrue();
    }

    @Then("^I am on Alert Details Page and I complete QA Review section$")
    public void iAmOnAlertDetailsPageAndICompleteQaReviewSection() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.switchToQaReviewTab();
        alertDetailsManualPage.putNoteIntoQaReviewTextArea("AutoTest");
        alertDetailsManualPage.performQaReview();
    }

    @Then("^I assert that action is visible in audit log and has correct data:$")
    public void iAssertThatActionIsVisibleInAuditLogAndHasCorrectData(DataTable dataTable) throws Exception {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.goToAuditLogAndListActions();
        Map<String, String> map = dataTable.asMap(String.class, String.class);
        assertThat(alertDetailsManualPage.isActionCorrectlyVisibleInAuditLog(map)).isTrue();
    }

    @Then("^I assert that action is not visible in audit log:$")
    public void iAssertThatActionIsNotVisibleInAuditLog(DataTable dataTable) throws Exception {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.goToAuditLogAndListActions();
        Map<String, String> map = dataTable.asMap(String.class, String.class);
        assertThat(alertDetailsManualPage.isActionCorrectlyVisibleInAuditLog(map)).isFalse();
    }

    @Then("^I assert that action is visible in case audit log and has correct data:$")
    public void iAssertThatActionIsVisibleInCaseAuditLogAndHasCorrectData(DataTable dataTable) throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.goToAuditLogAndListActions();
        Map<String, String> map = dataTable.asMap(String.class, String.class);
        assertThat(caseDetailsPage.isActionCorrectlyVisibleInAuditLog(map)).isTrue();
        caseDetailsPage.returnFromAuditLogToCaseDetailsPage();
    }

    @Then("^I assert that action is not visible in case audit log:$")
    public void iAssertThatActionIsNotVisibleInCaseAuditLog(DataTable dataTable) throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.goToAuditLogAndListActions();
        Map<String, String> map = dataTable.asMap(String.class, String.class);
        assertThat(caseDetailsPage.isActionCorrectlyVisibleInAuditLog(map)).isFalse();
        caseDetailsPage.returnFromAuditLogToCaseDetailsPage();
    }

    @Then("^I assert that the alert is correctly displayed on Home Page Sections:$")
    public void iAssertThatTheAlertIsCorrectlyDisplayedOnHomePageSections(DataTable dataTable) throws Exception {
        homePage = HomePage.initHomePage();
        Map<String, String> tabs = dataTable.asMap(String.class, String.class);
        String alertId = scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId);
        System.out.println("The checked alert id: " + alertId);
        for (String tab : tabs.keySet()) {
            if (tabs.get(tab).toLowerCase().equals("visible")) {
                assertThat(homePage.isAlertDisplayedCorrectly(alertId, tab)).isTrue();
            } else {
                assertThat(homePage.isAlertDisplayedCorrectly(alertId, tab)).isFalse();
            }
        }
    }

    @Then("^I assert that the alert Y is correctly displayed on Home Page Sections:$")
    public void iAssertThatTheAlertYIsCorrectlyDisplayedOnHomePageSections(DataTable dataTable) throws Exception {
        homePage = HomePage.initHomePage();
        Map<String, String> tabs = dataTable.asMap(String.class, String.class);
        String alertIdY = scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertIdY);
        for (String tab : tabs.keySet()) {
            if (tabs.get(tab).toLowerCase().equals("visible")) {
                assertThat(homePage.isAlertDisplayedCorrectly(alertIdY, tab)).isTrue();
            } else {
                assertThat(homePage.isAlertDisplayedCorrectly(alertIdY, tab)).isFalse();
            }
        }
    }

    @Then("^I assert that the case is correctly displayed on Home Page Sections:$")
    public void iAssertThatTheCaseIsCorrectlyDisplayedOnHomePageSections(DataTable dataTable) throws Exception {
        homePage = HomePage.initHomePage();
        Map<String, String> tabs = dataTable.asMap(String.class, String.class);
        String caseName = scenarioDataContainer.getValue(ScenarioDataContainer.Property.caseName);
        for (String tab : tabs.keySet()) {
            if (tabs.get(tab).toLowerCase().equals("visible")) {
                assertThat(homePage.isCaseDisplayedCorrectly(caseName, tab)).isTrue();
            } else {
                assertThat(homePage.isCaseDisplayedCorrectly(caseName, tab)).isFalse();
            }
        }
    }

    @When("^At Home Page I switch to \"(.*)\" tab$")
    public void atHomePageISwitchToTab(String tabName) {
        homePage = HomePage.initHomePage();
        homePage.switchToSectionTab(tabName);
    }

    @Then("^I am on Alert Details Page and I assign the alert to myself$")
    public void iAmOnAlertDetailsPageAndIAssignTheAlertToMyself() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.assignAlertToMe();
    }

    @Then("^I assert that the alert properties are correct:$")
    public void iAssertThatTheAlertPropertiesAreCorrect(DataTable dataTable) throws Exception {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        Map<String, String> map = dataTable.asMap(String.class, String.class);
        assertThat(alertDetailsManualPage.verifyAlertProperties(map)).isTrue();
    }

    @Then("^I am on case details page and  assert that linked alerts properties are correct:$")
    public void iAmOnCaseDetailsPageAndIAssertThatLinkedAlertsPropertiesAreCorrect(DataTable dataTable)
            throws Exception {
        CaseDetailsPage caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        Map<String, String> map = dataTable.asMap(String.class, String.class);
        assertThat(caseDetailsPage.verifyLinkedAlertsPropertiesOnCaseDetailsPage(map)).isTrue();
    }

    @Then("^I am on \"(.*)\" page and I assert that matching alerts properties are correct:$")
    public void iAmOnPageAndIAssertThatMatchingAlertsPropertiesAreCorrect(String pageName, DataTable dataTable)
            throws Exception {
        Map<String, String> map = dataTable.asMap(String.class, String.class);
        switch (pageName.toLowerCase()) {
            case "all alerts":
                allAlertsPage = allAlertsPage.initAllAlertsPage();
                allAlertsPage.showAllSubsections();
                assertThat(allAlertsPage.verifyMatchingAlertsProperties(map)).isTrue();
                break;
            default:
                break;
        }
    }

    @Then("^I am on \"(.*)\" page and I assert that \"(.*)\" field is not visible$")
    public void iAmOnPageAndIAssertThatField(String pageName, String fieldName)
            throws Exception {
        switch (pageName.toLowerCase()) {
            case "all alerts":
                allAlertsPage = allAlertsPage.initAllAlertsPage();
                assertThat(allAlertsPage.isElementPresent(fieldName)).isFalse();
                break;
            default:
                break;
        }
    }

    @When("^I select the first alert from My Active Alerts$")
    public void iSelectTheFirstAlertFromMyActiveAlerts() throws Exception {
        homePage = HomePage.initHomePage();
        String alertId = homePage.selectTheFirstNonLockedAlertOnMyActiveAlertsTab();
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.alertId, alertId);
    }

    @When("^I select the first alert from QA Flagging$")
    public void iSelectTheFirstAlertFromQaFlagging() throws Exception {
        homePage = HomePage.initHomePage();
        String alertId = homePage.selectTheFirstAlertOnQaFlaggingTab();
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.alertId, alertId);
    }

    @When("^I am on Alert Details Page and I click close button from Key Actions$")
    public void iAmOnAlertDetailsPageAndIClickCloseButtonFromKeyActions() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickCloseAlertKeyActionButton();
    }

    @Then("^I assert that there are following options available on Reason Dropdown:$")
    public void iAssertThatThereAreFollowingOptionsAvailableOnReasonDropdown(DataTable dataTable) {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        List<String> options = dataTable.asList(String.class);
        for (String option : options) {
            assertThat(selectReasonAndCommentPage.isOptionVisibleOnReasonDropdown(option)).isTrue();
        }
    }

    @When("^I am on Alert Detail Page and I click Escalate button from Key Actions$")
    public void iAmOnAlertDetailPageAndIClickEscalateButtonFromKeyActions() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickEscalateAlertKeyActionButton();
    }

    @Then("^I provide reason and comment and click save button:$")
    public void iProvideReasonAndCommentAndClickSaveButton(DataTable dataTable) {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        Map<String, String> map = dataTable.asMap(String.class, String.class);
        selectReasonAndCommentPage.provideReasonAndComment(map.get("Reason"), map.get("Comment"));
        selectReasonAndCommentPage.clickSaveButton();
    }

    @When("^I select the first alert from New Alerts L1$")
    public void iSelectTheFirstAlertFromNewAlertsL1() throws Exception {
        homePage = HomePage.initHomePage();
        String alertId = homePage.selectTheFirstNotLockedAlertFromNewAlertsL1Tab();
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.alertId, alertId);
    }

    @When("^I select the first alert from New Escalated Alerts L2$")
    public void iSelectTheFirstAlertFromNewEscalatedAlertsL2() throws Exception {
        homePage = HomePage.initHomePage();
        String alertId = homePage.selectTheFirstAlertFromNewEscalatedAlertsL2Tab();
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.alertId, alertId);
    }

    @When("^I am on Alert Details Page and I click Link Alert to New Case$")
    public void iAmOnAlertDetailsPageAndiClickLinkAlertToNewCase() throws Exception {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkToNewCaseButton();
    }

    @When("^I click Link Alert to Existing Case button from Key Actions$")
    public void iClickLinkAlertToExistingCaseButtonFromKeyActions() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkToExistingCaseButton();
    }

    @When("^I create a new case with the following data:$")
    public void iCreateANewCaseWithTheFollowingData(DataTable dataTable) throws Exception {
        createCasePage = CreateCasePage.initCreateCasePage();
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setCreateCaseList(list);
        createCasePage.fillCreateCaseFields(simpleSupport.getCreateCase(),
                scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId));
        createCasePage.clickContinueButton(simpleSupport.getCreateCase());
        createCasePage.clickSaveButton();
    }

    @Then("^The case is created and I am on alert details page$")
    public void theCaseIsCreatedAndIAmOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isSuccessLabelDisplayed()).isTrue();
        scenarioDataContainer.putValue(
                ScenarioDataContainer.Property.caseName, alertDetailsManualPage.getCaseName());
    }

    @Then("^The case is created and I am on case details page$")
    public void theCaseIsCreatedAndIAmOnCaseDetailsPage() {
        caseDetailsPage = caseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isSuccessLabelVisible()).isTrue();
    }

    @Then("^I assert that new case is displayed on My Active Cases tab$")
    public void iAssertThatNewCaseIsDisplayedOnMyActiveCasesTab() throws Exception {
        homePage = HomePage.initHomePage();
        assertThat(homePage.isCaseDisplayedOnMyActiveCasesTab(
                scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId))).isTrue();
    }

    @When("^I search for and select the alert on New Alerts L1$")
    public void iSearchForAndSelectTheAlertOnNewAlertsL1() throws Exception {
        homePage = HomePage.initHomePage();
        String alertId = scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId);
        homePage.selectAlertFromNewAlertsL1(alertId);
    }

    @When("^I search for and select the alert on New Escalated Alerts L2$")
    public void iSearchForAndSelectTheAlertOnNewEscalatedAlertsL2() throws Exception {
        homePage = HomePage.initHomePage();
        String alertId = scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId);
        homePage.selectAlertFromNewEscalatedAlertsL2(alertId);
    }

    @When("^I search for and select the alert Y on New Escalated Alerts L2$")
    public void iSearchForAndSelectTheAlertYOnNewEscalatedAlertsL2() throws Exception {
        homePage = HomePage.initHomePage();
        String alertIdY = scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertIdY);
        homePage.selectAlertFromNewEscalatedAlertsL2(alertIdY);
    }

    @When("^I search for and select the alert on New Escalated Automated Alerts L2$")
    public void iSearchForAndSelectTheAlertOnNewEscalatedAutomatedAlertsL2() throws Exception {
        homePage = HomePage.initHomePage();
        String alertId = scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId);
        homePage.selectAlertFromNewEscalatedAutomatedAlertsL2(alertId);
    }

    @When("^I search for and select the alert Y on New Escalated Automated Alerts L2$")
    public void iSearchForAndSelectTheAlertYOnNewEscalatedAutomatedAlertsL2() throws Exception {
        homePage = HomePage.initHomePage();
        String alertIdY = scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertIdY);
        homePage.selectAlertFromNewEscalatedAutomatedAlertsL2(alertIdY);
    }

    @When("^I am on New Escalated Alerts L2 and I link selected alert to a new case$")
    public void iamOnNewEscalatedAlertsL2AndILinkSelectedAlertToANewCase() throws Exception {
        homePage = HomePage.initHomePage();
        String alertId = scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId);
        homePage.linkSelectedAlertToNewCaseOnNewEscalatedAlertsL2(alertId);
    }

    @When("^I am on New Escalated Automated Alerts L2 and I link selected alert to a new case$")
    public void iamOnNewEscalatedAutomatedAlertsL2AndILinkSelectedAlertToANewCase() throws Exception {
        homePage = HomePage.initHomePage();
        String alertId = scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId);
        homePage.linkSelectedAlertToNewCaseOnNewEscalatedAlertsL2(alertId);
    }

    @When("^I select the first case from the all cases list$")
    public void iSelectTheFirstCaseFromTheAllCasesList() throws Exception {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.clickTheFirstCaseFromTheList();
    }

    @When("^I am on Case Details page and select the first alert from Related Alerts tab$")
    public void iAmOnCaseDetailsPageAndSelectTheFirstAlertFromRelatedAlertsTab() throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectTheFirstRelatedAlert();
    }

    @When("^I am on Case Details page and select the first alert from Current Alerts tab$")
    public void iAmOnCaseDetailsPageAndSelectTheFirstAlertFromCurrentAlertsTab() throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectTheFirstCurrentAlert();
    }

    @Then("^I am on All Cases page$")
    public void iAmOnAllCasesPage() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        assertThat(allCasesPage.isAllCasesTableVisible()).isTrue();
    }

    @When("^I am on Alert Details Page and I put some text into Analysis section$")
    public void iAmOnAlertDetailsPageAndIPutSomeTextIntoAnalysisSection() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.switchToAnalysisTab();
        alertDetailsManualPage.putNoteIntoAnalysisTextarea("AutoTest");
    }

    @Then("^I get ID of the first alert from the list$")
    public void iGetIDOfTheFirstAlertFromTheList() throws Exception {
        homePage = HomePage.initHomePage();
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.alertId,
                homePage.getIdOfTheFirstAlertFromNewEscalatedAlertsL2());
    }

    @Then("^I get ID of the first alert from the New Escalated Alerts L2 list$")
    public void iGetIDOfTheFirstAlertFromTheNewEscalatedAlertsL2List() throws Exception {
        homePage = HomePage.initHomePage();
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.alertId,
                homePage.getIdOfTheFirstAlertFromNewEscalatedAlertsL2());
    }

    @Then("^I get ID of the first alert from the New Escalated Automated Alerts L2 list$")
    public void iGetIDOfTheFirstAlertFromTheNewEscalatedAutomatedAlertsL2List() throws Exception {
        homePage = HomePage.initHomePage();
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.alertId,
                homePage.getIdOfTheFirstAlertFromNewEscalatedAutomatedAlertsL2());
    }

    @When("^I click Get Next Alert Button$")
    public void iClickGetNextAlertButton() {
        homePage = HomePage.initHomePage();
        homePage.clickGetNextAlertButton();
    }

    @When("^I click Get Next Alert Button on New Escalated Alerts L2$")
    public void iClickGetNextAlertButtonOnNewEscalatedAlertsL2() {
        homePage = HomePage.initHomePage();
        homePage.clickGetNextAlertButton();
    }

    @When("^I click Get Next Alert Button on New Escalated Automated Alerts L2$")
    public void iClickGetNextAlertButtonOnNewEscalatedAutomatedAlertsL2() {
        homePage = HomePage.initHomePage();
        homePage.clickGetNextAlertAutomatedButton();
    }

    @Then("^I am on Alert Details Page and I check the alert ID$")
    public void iAmOnAlertDetailsPageAndICheckTheAlertID() throws Exception {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.getAlertId())
                .matches(scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId));
    }

    @When("^I search for and select the alert on Workload L1$")
    public void iSearchForAndSelectTheAlertOnWorkloadL1() throws Exception {
        homePage = HomePage.initHomePage();
        String alertId = scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId);
        homePage.selectAlertFromWorkloadL1(alertId);
    }

    @When("^I search for and select the alert on My Active Alerts")
    public void iSearchForAndSelectTheAlertOnMyActiveAlerts() throws Exception {
        homePage = HomePage.initHomePage();
        String alertId = scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId);
        homePage.selectAlertFromMyActiveAlerts(alertId);
    }

    @Then("^I select searched alert on All Alerts Page$")
    public void iSelectSearchedAlertOnAllAlertsPage() throws Exception {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.selectSearchedAlertFromTheList(
                scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId));
    }

    @Then("^I am on Alert Details Page and I check Last Updated On date$")
    public void iAmOnAlertDetailsPageAndICheckLastUpdatedOnDate() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.date,
                alertDetailsManualPage.getLastUpdatedOnDate());
    }

    @When("^I am on Alert Details Page and I click Reopen Action Button$")
    public void iAmOnAlertDetailsPageAndIClickReopenActionButton() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickReopenActionButton();
    }

    @Then("^I assert that Last Updated On date is different$")
    public void iAssertThatLastUpdatedOnDateIsDifferent() throws Exception {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.getLastUpdatedOnDate()).isNotEqualTo(
                scenarioDataContainer.getValue(ScenarioDataContainer.Property.date));
    }

    @When("^I list all alerts with TF flag option$")
    public void iListAllAlertsWithTFFlagOption() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.listAllAlertsWithTfFlag();
    }

    @Then("^I note alert ID as \"(.*)\"$")
    public void iNoteAlertIDAs(String variableName) throws Exception {
        switch (variableName.toLowerCase()) {
            case "alert a":
                scenarioDataContainer.putValue(
                        ScenarioDataContainer.Property.alertIdA,
                        scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId));
                break;
            case "alert b":
                scenarioDataContainer.putValue(
                        ScenarioDataContainer.Property.alertIdB,
                        scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId));
                break;
            default:
                throw new Exception("Parameter not recognised in function iNoteAlertIDAs()");
        }
    }

    @When("^I am searching for \"(.*)\" with ID on all alerts page$")
    public void iAmSearchingForWithIDOnAllAlertsPage(String alert) throws Exception {
        switch (alert.toLowerCase()) {
            case "alert a":
                scenarioDataContainer.putValue(
                        ScenarioDataContainer.Property.alertId,
                        scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertIdA));
                break;
            case "alert b":
                scenarioDataContainer.putValue(
                        ScenarioDataContainer.Property.alertIdB,
                        scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertIdB));
                break;
            default:
                throw new Exception("Parameter not recognised in function iNoteAlertIDAs()");
        }
        iAmSearchingForAlertWithIdOnAllAlertsPage();
    }

    @Then("^I am on Alert Details Page and I click Unlink action button$")
    public void iAmOnAlertDetailsPageAndIClickUnlinkActionButton() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickUnlinkActionButton();
    }

    @Then("^I am on Alert Details Page and I  save alert ID in data container$")
    public void iAmOnAlertDetailsPageAndISaveAlertIdInDataContainer() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.alertId, alertDetailsManualPage.getAlertId());
    }

    @Then("^I am on Alert Details Page and I  save alert branch in data container$")
    public void iAmOnAlertDetailsPageAndISaveAlertBranchInDataContainer() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        scenarioDataContainer.putValue(
                ScenarioDataContainer.Property.alertBranch, alertDetailsManualPage.getAlertBranch());
    }

    @Then("^I am on Alert Details Page and I click Link to Existing Case Action button$")
    public void iAmOnAlertDetailsPageAndIClickLinkToExistingCaseActionButton() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkToExistingCaseButton();
    }

    @Then("^I search for and choose case B$")
    public void iSearchForAndChooseCaseB() throws Exception {
        searchCaseForLinkingToAlertPage = SearchCaseForLinkingToAlertPage.initSearchCaseForLinkingToAlertPage();
        searchCaseForLinkingToAlertPage.searchForAndSelectACaseByName(
                "AutoTest" + scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertIdB));
    }

    @Then("^I am on All Cases page and I search for and select case A$")
    public void iAmOnAllCasesPageAndISearchForAndSelectCaseA() throws Exception {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.searchForACaseUsingCaseName(
                "AutoTest" + scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertIdA));
        allCasesPage.clickTheFirstCaseFromTheList();
    }

    @Then("^I am on Case Details page and I click 4EYE Action Button$")
    public void iAmOnCaseDetailsPageAndIClick4EYEActionButton() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.click4EyeActionButton();
    }

    @Then("^I am on Alert Details Page and I go to attached case$")
    public void iAmOnAlertDetailsPageAndIGoToAttachedCase() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickNewCaseNameLink();
    }

    @Then("^I am on Case Details page and I change priority flag to \"(.*)\"$")
    public void iAmOnCaseDetailsPageAndIChangePriorityFlagTo(String flag) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        if (flag.toLowerCase().equals("yes")) {
            caseDetailsPage.changePriorityFlagTo(true);
        } else {
            caseDetailsPage.changePriorityFlagTo(false);
        }
    }

    @Then("^I am on Case Details page and I see success label$")
    public void iAmOnCaseDetailsPageAndISeeSuccessLabel() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isSuccessLabelVisible()).isTrue();
    }

    @Then("^I assert that listed alerts have Priority \"(.*)\"$")
    public void iAssertThatListedAlertsHavePriority(String priority) throws InvalidArgumentException {
        List<String> priorityOptions = Arrays.asList("Very High", "High", "Normal");
        if (!priorityOptions.contains(priority)) {
            throw new InvalidArgumentException("The priority argument is invalid. Available options are:\n"
                    + Arrays.toString(priorityOptions.toArray()));
        }
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        List<WebElement> priorities = allAlertsPage.getListOfPrioritiesOfListedAlerts();
        for (WebElement p : priorities) {
            assertThat(p.getText()).matches(priority);
        }
    }

    @When("^I select the newest alert from New Escalated Alerts$")
    public void iSelectTheNewestAlertFromNewEscalatedAlerts() {
        String alertId = homePage.selectTheNewestAlertFromNewEscalatedAlertsL2Tab();
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.alertId, alertId);
    }

    @Then("^I return to alert details page from audit log$")
    public void iReturnToAlertDetailsPageFromAuditLog() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.returnToAlertDetailsPageFromAuditLog();
    }

    @Then("^I click on case name link and go to case details page$")
    public void iClickOnCaseNameLinkAndGoToCaseDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickNewCaseNameLink();
    }

    @Then("^I assert that New Case properties are correct:$")
    public void iAssertThatNewCasePropertiesAreCorrect(DataTable dataTable) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        Map<String, String> map = dataTable.asMap(String.class, String.class);
        try {
            assertThat(caseDetailsPage.verifyCaseProperties(map)).isTrue();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Then("^I assert that case properties are correct:$")
    public void iAssertThatCasePropertiesAreCorrect(DataTable dataTable) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        Map<String, String> map = dataTable.asMap(String.class, String.class);
        try {
            assertThat(caseDetailsPage.verifyCaseProperties(map)).isTrue();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Then("^I search for and select the case on My Active Cases tab$")
    public void iSearchForAndSelectTheCaseOnMyActiveCasesTab() throws Exception {
        homePage = HomePage.initHomePage();
        String caseName = scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId);
        homePage.iSearchForAndSelectTheCaseOnMyActiveCasesTab(caseName);
    }

    @Then("^I search for and select the case on 4Eye Cases tab$")
    public void iSearchForAndSelectTheCaseOn4EyeCasesTab() throws Exception {
        homePage = HomePage.initHomePage();
        String caseName = scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId);
        homePage.iSearchForAndSelectTheCaseOnfourEyeCasesTab(caseName);
    }

    @Then("^I am on case details page and I complete \"(.*)\" section$")
    public void iAmOnCaseDetailsPageAndICompleteSection(String sectionName) throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        String note;
        switch (sectionName.toLowerCase()) {
            case "investigation":
                note = caseDetailsPage.iAmOnCaseDetailsPageAndICompleteSection(sectionName,
                        scenarioDataContainer.getValue(ScenarioDataContainer.Property.investigationNote));
                scenarioDataContainer.putValue(ScenarioDataContainer.Property.investigationNote, note);
                break;
            case "sar":
                note = caseDetailsPage.iAmOnCaseDetailsPageAndICompleteSection(sectionName,
                        scenarioDataContainer.getValue(ScenarioDataContainer.Property.sarNote));
                scenarioDataContainer.putValue(ScenarioDataContainer.Property.sarNote, note);
                break;
            case "analyst":
                note = caseDetailsPage.iAmOnCaseDetailsPageAndICompleteSection(sectionName,
                        scenarioDataContainer.getValue(ScenarioDataContainer.Property.analystNote));
                scenarioDataContainer.putValue(ScenarioDataContainer.Property.analystNote, note);
                break;
            default:
                break;
        }
    }

    @Then("^I am on case details page and I complete \"(.*)\" section using multiline string$")
    public void iAmOnCaseDetailsPageAndICompleteSectionUsingMultilineString(String sectionName) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        String note = caseDetailsPage.iAmOnCaseDetailsPageAndICompleteSectionUsingMultilineString(sectionName);
        switch (sectionName.toLowerCase()) {
            case "sar":
                scenarioDataContainer.putValue(ScenarioDataContainer.Property.sarNote, note);
                break;
            default:
                break;
        }
    }

    @When("^I am on case details page and select \"(.*)\" button$")
    public void iAmOnCaseDetailsPageAndSelectButton(String buttonName) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.iAmOnCaseDetailsPageAndSelectButton(buttonName);
    }

    @When("^I search for and select the case on SAR Review Cases tab$")
    public void iSearchForAndSelectTheCaseOnSARReviewCasesTab() throws Exception {
        homePage = HomePage.initHomePage();
        String caseName = scenarioDataContainer.getValue(ScenarioDataContainer.Property.caseName);
        homePage.iSearchForAndSelectTheCaseOnSarReviewCasesTab(caseName);
    }

    @When("^I search for and select the case on Challenge Cases tab$")
    public void iSearchForAndSelectTheCaseOnChallengeCasesTab() throws Exception {
        homePage = HomePage.initHomePage();
        String caseName = scenarioDataContainer.getValue(ScenarioDataContainer.Property.caseName);
        homePage.iSearchForAndSelectTheCaseOnChallengeCasesTab(caseName);
    }

    @When("^I select the alert from current alerts section on case details page$")
    public void iSelectTheAlertFromCurrentAlertsSectionOnCaseDetailsPage() throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        String alertId = scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId);
        caseDetailsPage.iSelectTheAlertFromCurrentAlertsSectionOnCaseDetailsPage(alertId);
    }

    @Then("^I am on case details page and I assert that content of \"(.*)\" section is visible$")
    public void iAmOnCaseDetailsPageAndIAssertThatContentOfSectionIsVisible(String sectionName) throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        switch (sectionName.toLowerCase()) {
            case "investigation":
                String investigationNote = scenarioDataContainer.getValue(
                        ScenarioDataContainer.Property.investigationNote);
                assertThat(caseDetailsPage.isInvestigationNotesMatches(investigationNote)).isTrue();
                break;
            case "sar":
                String sarNote = scenarioDataContainer.getValue(ScenarioDataContainer.Property.sarNote);
                assertThat(caseDetailsPage.isSarNotesMatches(sarNote)).isTrue();
                break;
            default:
                break;
        }
    }

    @Then("^I am on action comment section and select reason \"(.*)\" and complete comment$")
    public void iAmOnActionCommentSectionAndSelectReasonAndCompleteComment(String reason) {
        selectReasonAndCommentPage = SelectReasonAndCommentPage.initSelectReasonAndCommentPage();
        String comment = "new comment";
        selectReasonAndCommentPage.provideReasonAndComment(reason, comment);
        selectReasonAndCommentPage.clickSaveButton();
    }

    @When("^I find in database in table customers first PEP's customer Id$")
    public void iFindInDatabaseInTableCustomersFirstPepsCustomerId() {
        DatabaseConnection databaseConnection = new DatabaseConnection();
        try {
            String pepCustomerId = databaseConnection.getCustomerWithPepFlagFromCustomersTable();
            scenarioDataContainer.putValue(ScenarioDataContainer.Property.pepCustomerId, pepCustomerId);
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @When("^I find in database in table customers first non PEP's and non EoB customer Id$")
    public void iFindInDatabaseInTableCustomersFirstNonPepsAndNonEoBCustomerId() {
        DatabaseConnection databaseConnection = new DatabaseConnection();
        try {
            String nonPepsCustomerId = databaseConnection.getCustomerWithNoPepFlagAndNoEobFlagFromCustomersTable();
            scenarioDataContainer.putValue(
                    ScenarioDataContainer.Property.nonPepsAndNonEobCustomerId, nonPepsCustomerId);
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @When("^I find in database alert:$")
    public void iFindInDatabaseAlert(DataTable dataTable) throws Exception {
        DatabaseConnection databaseConnection = new DatabaseConnection();
        Map<String, String> map = dataTable.asMap(String.class, String.class);
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.alertId,
                databaseConnection.getAlertIdFromAlertsListViewWithConditions(map));
        System.out.println(databaseConnection.getAlertIdFromAlertsListViewWithConditions(map));
    }

    @Then("^I find in database Business Line list and I assert that list is not empty$")
    public void iFindInDatabaseBusinessLineListAndIAssertThatListIsNotEmpty() throws Exception {
        DatabaseConnection databaseConnection = new DatabaseConnection();
        List<String> list = databaseConnection.getBusinessLineList();
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.propertyList, list);
        assertThat(list.isEmpty()).isFalse();
    }

    @Then("^I find in database Branch list and I assert that list is not empty$")
    public void iFindInDatabaseBranchList() throws SQLException {
        DatabaseConnection databaseConnection = new DatabaseConnection();
        List<String> list = databaseConnection.getBranchList();
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.propertyList, list);
        assertThat(list.isEmpty()).isFalse();
    }

    @Then("^I find in database BGL market list and I assert that list is not empty$")
    public void iFindInDatabaseBglMarketList() throws SQLException {
        DatabaseConnection databaseConnection = new DatabaseConnection();
        List<String> list = databaseConnection.getMarketList();
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.propertyList, list);
        assertThat(list.isEmpty()).isFalse();
    }

    @When("^I find in database alerts:$")
    public void iFindInDatabaseAlerts(DataTable dataTable) throws SQLException {
        DatabaseConnection databaseConnection = new DatabaseConnection();
        Map<String, String> map = dataTable.asMap(String.class, String.class);
    }

    @When("^I am on Search Case Page and search and select matching case using caseName$")
    public void iAmOnSearchCasePageAndSearchAndSelectMatchingCaseUsingCaseName() throws Exception {
        searchCasePage = SearchCasePage.initSearchCasePage();
        String caseName = scenarioDataContainer.getValue(ScenarioDataContainer.Property.caseName);
        searchCasePage.searchCaseByCaseNameAndSelectTheCase(caseName);
    }

    @When("^I am on Workload L2L3 section and search for cases on status \"(.*)\"$")
    public void iSearchForCasesOnStatusOnWorkloadL2L3Section(String caseStatus) {
        homePage = HomePage.initHomePage();
        homePage.searchCasesOnStatus(caseStatus);
    }

    @When("^I am on Workload L2L3 section and mark 5 first cases on and select Assign to user button$")
    public void iAmOnWorkloadL2L3SectionAndMark5FirstCasesOnAndSelectAssignToUserButton() {
        homePage = HomePage.initHomePage();
        homePage.markFirstFiveCasesOnWorkloadLLSection();
        homePage.clickAssignToUserButton();
    }

    @When("^I reassign cases to user named \"(.*)\" in group \"(.*)\"$")
    public void iReassignCasesToUserNamedInGroup(String userName, String userGroup) {
        massReassignUserSearch = MassReassignUserSearch.initMassReassignUserSearch();
        massReassignUserSearch.provideNameAndUserGroup(userName, userGroup);
        massReassignUserSearch.clickSearchButton();
        massReassignUserSearch.selectUser(userName);
    }

    @Then("^I am on Workload L2L3 section and assert that 5 first cases are assigned to \"(.*)\"$")
    public void iAmOnWorkloadL2L3SectionAndAssertThat5FirstCasesAreAssignedTo(String userName) {
        homePage = HomePage.initHomePage();
        assertThat(homePage.checkFirstFiveCasesOnWorkloadLLSectionOwner(userName)).isTrue();
    }

    @Then("^I assert that EIM Investigator UI Guide PDF is available$")
    public void iAssertThatEIMInvestigatorUIGuidePDFIsAvailable() {
        eimInvestigatorUserGuidePage = EIMInvestigatorUserGuidePage.initEIMInvestigatorUserGuidePage();
        assertThat(eimInvestigatorUserGuidePage.isPdfInUrl()).isTrue();
    }

    @When("^I am on notifications inbox page and I open first notification$")
    public void iAmOnNotificationsInboxPageAndIOpenFirstNotification() {
        InboxPage inboxPage = InboxPage.initInboxPage();
        inboxPage.selectFirstNotification();
    }

    @Then("^I am on notification inbox page and I assert that notification text is correct:$")
    public void iAmOnNotificationInboxPageAndIAssertThatNotificationTextIsCorrect(DataTable dataTable) {
        InboxPage inboxPage = InboxPage.initInboxPage();
        List<String> list = dataTable.asList(String.class);
        assertThat(inboxPage.isNotificationCorrect(list.get(0))).isTrue();

    }

    @Then("^I am  on notification inbox page and I assert that assigned cases are correct$")
    public void iAmOnNotificationInboxPageAndIAssertThatAssignedCasesAreCorrect() throws Exception {
        InboxPage inboxPage = InboxPage.initInboxPage();
        List<String> list = null;
        ArrayList<String> listToCompare = new ArrayList(
                scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertIdList, list));
        assertThat(inboxPage.isAssignedCasesAreCorrect(listToCompare)).isTrue();
    }

    @Then("^I am on homepage on \"(.*)\" section and I assert that table field:$")
    public void iAmOnHomepageOnSectionAndIAssertThatTableField(String sectionName, DataTable dataTable) {
        homePage = HomePage.initHomePage();
        Map<String, String> fields = dataTable.asMap(String.class, String.class);
        for (String field : fields.keySet()) {
            if (fields.get(field).toLowerCase().equals("is visible")) {
                assertThat(homePage.isFieldDisplayed(sectionName, field)).isTrue();
            } else if (fields.get(field).toLowerCase().equals("is hidden")) {
                assertThat(homePage.isFieldHidden(sectionName, field)).isTrue();
            } else {
                assertThat(homePage.isFieldDisplayed(sectionName, field)).isFalse();
            }
        }
    }

    @Then("^I am on homepage on \"(.*)\" section and I assert that button:$")
    public void iAmOnHomepageOnSectionAndIAssertThatButton(String sectionName, DataTable dataTable) {
        homePage = HomePage.initHomePage();
        Map<String, String> buttons = dataTable.asMap(String.class, String.class);
        for (String button : buttons.keySet()) {
            if (buttons.get(button).toLowerCase().equals("is visible")) {
                assertThat(homePage.isButtonDisplayed(sectionName, button)).isTrue();
            } else {
                assertThat(homePage.isButtonDisplayed(sectionName, button)).isFalse();
            }
        }
    }

    @When("^I create \"(.*)\" alerts")
    public void iCreateNAlerts(int numberOfAlerts, DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        for (int i = 0; i < numberOfAlerts; i++) {
            mainMenuPage = MainMenuPage.initMainMenuPage();
            mainMenuPage.goToMainMenuSection();
            commonNetRevealPage = mainMenuPage.goToPage("My Work->My Alerts->Create Alert");
            createAlertPage = CreateAlertPage.initCreateAlertPage();
            createAlertPage.searchForCustomerUsingId("%");
            createAlertPage.selectFirstCustomerFromTheList();
            simpleSupport = new SimpleSupport();
            simpleSupport.setCreateAlert(list);
            createAlertPage.fillStep2NewAlertFields(simpleSupport.getCreateAlert());
            createAlertPage.saveNewAlert();
        }
    }

    @Then("^I check are the following options available at Report Builder Page:$")
    public void iCheckAreTheFollowingOptionsAvailableAtReportBuilderPage(DataTable dataTable) throws Exception {
        reportBuilderPage = ReportBuilderPage.initReportBuilderPage();
        List<Map<String, String>> data = dataTable.asMaps(String.class, String.class);
        assertThat(reportBuilderPage.areReportOptionsAvailable(data)).isTrue();
    }

    @When("^I select the first alert from Workload L1$")
    public void iSelectTheFirstAlertFromWorkloadL1() throws Exception {
        homePage = HomePage.initHomePage();
        String alertId = homePage.selectTheFirstNonLockedAlertFromWorkloadL1Tab();
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.alertId, alertId);
    }

    @Then("^I am on Alert Details Page and I see success label$")
    public void iAmOnAlertDetailsPageAndISeeSuccessLabel() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isSuccessLabelDisplayed()).isTrue();
    }

    @Then("^I assert that domain dropdown contains only options:$")
    public void iAssertThatDomainDropdownContainsOnlyOptions(DataTable dataTable) {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        List<String> expectedOptions = dataTable.asList(String.class);
        assertThat(createAlertPage.getNumberOfOptionsInDomainTypeDropDown()).isEqualTo(expectedOptions.size());
        for (String option : expectedOptions) {
            assertThat(createAlertPage.isOptionVisibleInDomainTypeDropdown(option)).isTrue();
        }
    }

    @Then("^I am on \"(.*)\" page and I assert that \"(.*)\" dropdown contains only options:$")
    public void iAmOnPageAndIAssertThatDropdownContainsOnlyOptions(
            String pageName, String dropdownName, DataTable dataTable) {
        List<String> expectedOptions = dataTable.asList(String.class);
        switch (pageName.toLowerCase()) {
            case "all alerts":
                allAlertsPage = AllAlertsPage.initAllAlertsPage();
                allAlertsPage.showAllSubsections();
                assertThat(
                        allAlertsPage.getNumberOfOptionsDropdown(dropdownName)).isEqualTo(expectedOptions.size());
                for (String option : expectedOptions) {
                    assertThat(allAlertsPage.isOptionVisibleInDropdown(dropdownName, option)).isTrue();
                }
                break;
            default:
                break;
        }
    }

    @Then("^I am on \"(.*)\" page and I assert that \"(.*)\" dropdown contains only options from database table$")
    public void iAmOnPageAndIAssertThatDropdownContainsOnlyOptionsFromTable(
            String pageName, String dropdownName) throws Exception {
        switch (pageName.toLowerCase()) {
            case "all alerts":
                allAlertsPage = AllAlertsPage.initAllAlertsPage();
                List<String> oType = new ArrayList<String>();
                List<String> list = scenarioDataContainer.getValue(
                        ScenarioDataContainer.Property.propertyList, oType);
                for (String element : list) {
                    System.out.println(element);
                }
                assertThat(allAlertsPage.getNumberOfOptionsDropdown(dropdownName)).isEqualTo(list.size() + 1);
                for (String option : list) {
                    assertThat(allAlertsPage.isOptionVisibleInDropdown(dropdownName, option)).isTrue();
                }
                break;
            default:
                break;
        }
    }

    @Then("^I am on create case page and I assert that domain dropdown contains only options:$")
    public void iAmOnCreateCasePageAndAssertThatDomainDropdownContainsOnlyOptions(DataTable dataTable) {
        createCasePage = CreateCasePage.initCreateCasePage();
        List<String> expectedOptions = dataTable.asList(String.class);
        assertThat(createCasePage.getNumberOfOptionsInDomainTypeDropDown()).isEqualTo(expectedOptions.size());
        for (String option : expectedOptions) {
            assertThat(createCasePage.isOptionVisibleInDomainTypeDropdown(option)).isTrue();
        }
    }

    @When("^I am on Alert Details Page and I click Assign key action button$")
    public void iAmOnAlertDetailsPageAndIClickAssignKeyActionButton() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickAssignKeyActionButton();
    }

    @When("^I am on Alert Details Page and I click Request Information button$")
    public void iAmOnAlertDetailsPageAndIClickRequestInformationButton() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickRequestInformationButton();
    }

    @When("^I am on Alert Details Page and I click Info Result button$")
    public void iAmOnAlertDetailsPageAndIClicInfoResultButton() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickInfoResultButton();
    }

    @When("^I am on Search User Page and I select \"(.*)\"$")
    public void iAmOnSearchUserPageAndISelect(String userName) {
        searchUserPage = SearchUserPage.initSearchUserPage();
        searchUserPage.searchForAndSelectTheUser(userName);
    }

    @Then("^I assert that domain dropdown does not contain options:$")
    public void iAssertThatDomainDropdownDoesNotContainOptions(DataTable dataTable) {
        createAlertPage = CreateAlertPage.initCreateAlertPage();
        List<String> expectedOptions = dataTable.asList(String.class);
        for (String option : expectedOptions) {
            assertThat(createAlertPage.isOptionVisibleInDomainTypeDropdown(option)).isFalse();
        }
    }

    @Then("^I am on Case Details page and I see the alert on list on Current Alerts tab$")
    public void iAmOnCaseDetailsPageAndISeeTheAlertOnListOnCurrentAlertsTab() throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isAlertVisibleOnCurrentAlertsTab(
                scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId)
        )).isTrue();
    }

    @Then("^I am on Case Details page and I see \"(.*)\" on list on Current Alerts tab$")
    public void iAmOnCaseDetailsPageAndISeeTheAlertOnListOnCurrentAlertsTab(String alert) throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        switch (alert) {
            case "alertY":
                alert = scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertIdY);
                break;
            default:
                break;
        }
        assertThat(caseDetailsPage.isAlertVisibleOnCurrentAlertsTab(alert)).isTrue();
    }

    @When("^I list all cases on Search for Cases Page$")
    public void iListAllCasesOnSearchForCasesPage() {
        searchCasePage = SearchCasePage.initSearchCasePage();
        searchCasePage.listAllCases();
    }

    @Then("^I assert that the list of searched cases is empty for all the status options except for:$")
    public void iAssertThatTheListOfSearchedCasesIsEmptyForAllTheStatusOptionsExceptFor(DataTable dataTable) {
        searchCasePage = SearchCasePage.initSearchCasePage();
        List<String> allStatusOptions = searchCasePage.getStatusSearchOptions();
        List<String> nonemptyListOptions = dataTable.asList(String.class);
        for (String option : nonemptyListOptions) {
            allStatusOptions.remove(option);
        }
        allStatusOptions.remove("");
        assertThat(searchCasePage.isListEmptyForStatuses(allStatusOptions)).isTrue();
    }

    @When("^I am on Alert Details Page and I click Link To Current Case Action button$")
    public void iAmOnAlertDetailsPageAndIClickLinkToCurrentCaseActionButton() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkToCurrentCaseButton();
    }

    @When("^I select the case from My Active Cases tab$")
    public void iSelectTheCaseFromMyActiveCasesTab() throws Exception {
        homePage = HomePage.initHomePage();
        homePage.selectCaseOnMyActiveCasesTab(
                scenarioDataContainer.getValue(ScenarioDataContainer.Property.caseName));
    }

    @When("^I am on All Cases Page and I list all cases$")
    public void iAmOnAllCasesPageAndIListAllCases() {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.listAllCases();
    }

    @When("^I am on All Cases Page and I filter the list with Status \"(.*)\"$")
    public void iAmOnAllCasesPageAndIFilterTheListWithStatus(String caseStatus) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.filterListWithStatus(caseStatus);
    }

    @When("^I am on All Cases Page and I filter the list with user Assignee \"(.*)\"$")
    public void iAmOnAllCasesPageAndIFilterTheListWithUserAssignee(String assignedTo) {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.filterListWithAssignee(assignedTo);
    }

    @When("^I am on All Cases Page and I select the first not locked case from the list$")
    public void iAmOnAllCasesPageAndISelectTheFirstNotLockedCaseFromTheList() throws Exception {
        allCasesPage = AllCasesPage.initAllCasesPage();
        allCasesPage.selectFirstNotLockedCase();
    }

    @When("^I am on Case Details Page and I click Assign to me action button$")
    public void iAmOnCaseDetailsPageAndIClickAssignToMeActionButton() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickAssignToMeActionButton();
    }

    @Then("^I am on Case Details page and I assert that Priority flag is set to \"(.*)\"$")
    public void iAmOnCaseDetailsPageAndIAssertThatPriorityFlagIsSetTo(String flag) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getPriorityFlagValue().toLowerCase()).contains(flag.toLowerCase());
    }

    @Then("^I am on Create Case Page and I asserts that following domain options are available:$")
    public void iAmOnCreateCasePageAndIAssertsThatFollowingDomainOptionsAreAvailable(DataTable dataTable) {
        createCasePage = CreateCasePage.initCreateCasePage();
        List<String> expectedOptions = dataTable.asList(String.class);
        assertThat(createCasePage.getDomainOptions()).isEqualTo(expectedOptions);
    }

    @Then("^I am on Case Details Page and I assert that priority flag change is not available$")
    public void iAmOnCaseDetailsPageAndIAssertThatPriorityFlagChangeIsNotAvailable() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isPriorityFlagChangeAvailable()).isFalse();
    }

    @Then("^I am on Case Details Page and I assert that TF flag change is not available$")
    public void iAmOnCaseDetailsPageAndIAssertThatTfFlagChangeIsNotAvailable() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isTfFlagChangeAvailable()).isFalse();
    }

    @When("^I start generation of external alerts$")
    public void iStartGenerationOfExternalAlerts() throws Throwable {
        new ServerConnection().startBatchProcessingForExternalAlerts();
    }

    @When("^I wait for files to be processed$")
    public void iWaitForFilesToBeProcessed() throws Exception {
        DatabaseConnection databaseConnection = new DatabaseConnection();
        int numberOfCheck = 0;
        while (databaseConnection.getAlertFromTheDatabase(
                scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId)) == null && numberOfCheck < 5
        ) {
            Thread.sleep(60000);
            numberOfCheck++;
            System.out.println("I check " + numberOfCheck + "/6 time if alert is in database. "
                    + "Check is made every 60 sec.");
        }
    }

    @Then("^I assert that files were properly processed - file correct: \"(.*)\"$")
    public void iAssertThatFilesWereProperlyProcessedFileCorrect(String fileCorrect) throws Exception {
        if (fileCorrect.toLowerCase().equals("yes")) {
            assertThat(new ServerConnection().isFileProcessedCorrectly()).isTrue();
        } else {
            assertThat(new ServerConnection().isFileProcessedCorrectly()).isFalse();
        }
    }

    @Given("^Prepare external alerts data file$")
    public void prepareExternalAlertsDataFile() throws SQLException, IOException {
        String newAlertId = ExternalAlertDataFileBuilder.prepareExternalAlertsBatchFile(
                (new DatabaseConnection()).getTheHighestExternalAlertId());
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.alertId, newAlertId);
    }

    @When("^I am on Case Details page and I change TF flag to \"(.*)\"$")
    public void iAmOnCaseDetailsPageAndIChangeTFFlagTo(String flag) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        if (flag.toLowerCase().equals("yes")) {
            caseDetailsPage.changeTfFlagTo(true);
        } else {
            caseDetailsPage.changeTfFlagTo(false);
        }
    }

    @Then("^I am on Case Details page and I assert that TF flag is set to \"(.*)\"$")
    public void iAmOnCaseDetailsPageAndIAssertThatTFFlagIsSetTo(String flag) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getTfFlagValue().toLowerCase()).contains(flag.toLowerCase());
    }

    @Then("^I am on Case Details Page and I assert that Complex flag change is not available$")
    public void iAmOnCaseDetailsPageAndIAssertThatComplexFlagChangeIsNotAvailable() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isComplexFlagChangeAvailable()).isFalse();
    }

    @When("^I am on Case Details page and I change Complex flag to \"(.*)\"$")
    public void iAmOnCaseDetailsPageAndIChangeComplexFlagTo(String flag) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        if (flag.toLowerCase().equals("yes")) {
            caseDetailsPage.changeComplexFlagTo(true);
        } else {
            caseDetailsPage.changeComplexFlagTo(false);
        }
    }

    @Then("^I am on Case Details page and I assert that Complex flag is set to \"(.*)\"$")
    public void iAmOnCaseDetailsPageAndIAssertThatComplexFlagIsSetTo(String flag) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.getComplexFlagValue().toLowerCase()).contains(flag.toLowerCase());
    }

    @When("^I am on Case Details page and I change Fiscal flag to \"(.*)\"$")
    public void iAmOnCaseDetailsPageAndIChangeFiscalFlagTo(String flag) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        if (flag.toLowerCase().equals("yes")) {
            caseDetailsPage.changeFiscalFlagTo(true);
        } else {
            caseDetailsPage.changeFiscalFlagTo(false);
        }
    }

    @Then("^I am on Case Details page and I assert that Fiscal flag is set to \"([^\"]*)\"$")
    public void iAmOnCaseDetailsPageAndIAssertThatFiscalFlagIsSetTo(String flag) {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        switch (flag.toLowerCase()) {
            case "empty":
                flag = "";
                break;
            default:
                break;
        }
        assertThat(caseDetailsPage.getFiscalFlagValue().toLowerCase()).contains(flag.toLowerCase());
    }

    @Then("^I am on Case Details Page and I assert that fiscal flag change is not available$")
    public void iAmOnCaseDetailsPageAndIAssertThatFiscalFlagChangeIsNotAvailable() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isFiscalFlagChangeAvailable()).isFalse();
    }

    @When("^I am on All Alerts Page and I list all alerts$")
    public void iAmOnAllAlertsPageAndIListAllAlerts() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.listAllAlerts();
    }

    @When("^I am on All Alerts Page and I filter the list with Status \"(.*)\"$")
    public void iAmOnAllAlertsPageAndIFilterTheListWithStatus(String alertStatus) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.filterListWithStatus(alertStatus);
    }

    @When("^I am on All Alerts Page and I filter the list with user Assignee \"(.*)\"$")
    public void iAmOnAllAlertsPageAndIFilterTheListWithUserAssignee(String assignedTo) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.filterListWithAssignee(assignedTo);
    }

    @When("^I am on All Alerts Page and I select the first non locked alert from the list$")
    public void iAmOnAllAlertsPageAndISelectTheFirstNonLockedAlertFromTheList() throws Exception {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.alertId,
                allAlertsPage.selectFirstNotLockedAlert());
    }

    @When("^I am on Alert Details Page and I change Fiscal flag to \"(.*)\"$")
    public void iAmOnAlertDetailsPageAndIChangeFiscalFlagTo(String flag) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        if (flag.toLowerCase().equals("yes")) {
            alertDetailsManualPage.changeFiscalFlagTo(true);
        } else {
            alertDetailsManualPage.changeFiscalFlagTo(false);
        }
    }

    @Then("^I am on Alert Details Page and I assert that fiscal flag change is not available$")
    public void iAmOnAlertDetailsPageAndIAssertThatFiscalFlagChangeIsNotAvailable() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isFiscalFlagChangeAvailable()).isFalse();
    }

    @Then("^I am on Alerts Details page and I assert that Fiscal flag is set to \"(.*)\"$")
    public void iAmOnAlertsDetailsPageAndIAssertThatFiscalFlagIsSetTo(String flag) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.getFiscalFlagValue().toLowerCase()).contains(flag.toLowerCase());
    }

    @When("^I am on Case Details page and I select the first alert from Current Alerts$")
    public void iAmOnCaseDetailsPageAndISelectTheFirstAlertFromCurrentAlerts() throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.selectTheFirstCurrentAlert();
    }

    @When("^I am on Alert Details Page and I check branch$")
    public void iAmOnAlertDetailsPageAndICheckBranch() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.branch,
                alertDetailsManualPage.getBranch());
    }

    @Then("^I am on Case Details Page and I assert that case branch is the same as alerts$")
    public void iAmOnCaseDetailsPageAndIAssertThatCaseBranchIsTheSameAsAlerts() throws Exception {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        assertThat(scenarioDataContainer.getValue(ScenarioDataContainer.Property.branch).trim())
                .matches(caseDetailsPage.getBranch().trim());
    }

    @Then("^I am on case details page and I assert that branch of the case equals branch of the alert$")
    public void iAmOnCaseDetailsPageAndIAssertThatBranchOfTheCaseEqualsBranchOfTheAlert() throws Exception {
        caseDetailsPage = caseDetailsPage.initCaseDetailsPage();
        assertThat(caseDetailsPage.isCaseAndAlertBranchEqual(
                scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertBranch))).isTrue();
    }

    @When("^I am on Alert Details Page and I edit:$")
    public void iAmOnAlertDetailsPageAndIEdit(DataTable dataTable) throws Exception {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        Map<String, String> properties = dataTable.asMap(String.class, String.class);
        alertDetailsManualPage.editProperties(properties);
    }

    @Then("^I am on case details page and I edit:$")
    public void iAmOnCaseDetailsPageAndIEdit(DataTable dataTable) throws Exception {
        caseDetailsPage = caseDetailsPage.initCaseDetailsPage();
        Map<String, String> properties = dataTable.asMap(String.class, String.class);
        caseDetailsPage.editProperties(properties);
    }

    @Then("^I assert that user can not perform any action on alert$")
    public void iAssertThatUserCanNotPerformAnyActionOnAlert() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.userCanEditAlertProperties()).isFalse();
    }

    @When("^I click Link Alert to New Case button from Key Actions$")
    public void iClickLinkAlertToNewCaseButtonFromKeyActions() throws Exception {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkToNewCaseButton();
    }

    @Then("^I assert on database that alert category equals \"(.*)\"$")
    public void iAssertOnDatabaseThatAlertCategoryEquals(String alertCategory) throws Exception {
        DatabaseConnection databaseConnection = new DatabaseConnection();
        String alertId = scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId);
        assertThat(databaseConnection.getAlertCategory(alertId).equals(alertCategory)).isTrue();
    }

    @Then("^I am on All Alerts Page and I search for proceeded External Alert$")
    public void iAmOnAllAlertsPageAndISearchForProceededExternalAlert() throws Exception {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        String alertId = scenarioDataContainer.getValue(ScenarioDataContainer.Property.alertId);
        allAlertsPage.fillSearchAlertIdField(alertId);
        allAlertsPage.clickSearch();
        allAlertsPage.selectSearchedAlertFromTheList(alertId);
    }

    @When("^I am on Case Details Page and I click Analyse action button$")
    public void iAmOnCaseDetailsPageAndIClickAnalyseActionButton() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickAnalyseActionButton();
    }

    @When("^I am on Case Details Page and I click Request For Info action button$")
    public void iAmOnCaseDetailsPageAndIClickRequestForInfoActionButton() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickRequestForInfoActionButton();
    }

    @When("^I am on Case Details Page and I click SAR Sign Off action button$")
    public void iAmOnCaseDetailsPageAndIClickSARSignOffActionButton() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickSarSignOffActionButton();
    }

    @When("^I am on Case Details Page and I click File action button$")
    public void iAmOnCaseDetailsPageAndIClickFileActionButton() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickFileActionButton();
    }

    @When("^I search for and select \"(.*)\" user on case reassign user search page$")
    public void iSearchForAndSelectUserOnCaseReassignUserSearchPage(String userName) throws Exception {
        caseReassignUserSearchPage = CaseReassignUserSearchPage.initCaseReassignUserSearchPage();
        caseReassignUserSearchPage.findUser(userName);
    }

    @When("^I am on Case Details Page and I click Rework action button$")
    public void iAmOnCaseDetailsPageAndIClickReworkActionButton() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickReworkActionButton();
    }

    @When("^I am on Case Details Page and I click Decline action button$")
    public void iAmOnCaseDetailsPageAndIClickDeclineActionButton() {
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.clickDeclineActionButton();
    }

    @When("^I am on All Alerts Page and I filter the list with Description \"(.*)\"$")
    public void iAmOnAllAlertsPageAndIFilterTheListWithDescription(String description) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.filterListWithDescription(description);

    }

    @When("^I am on All Alerts Page and I filter the list with FS Incident \"(.*)\"$")
    public void iAmOnAllAlertsPageAndIFilterTheListWithFsIncident(String fsIncident) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.filterListWithFsIncident(fsIncident);
    }

    @When("^I am on Alert Details Page and I click Quality Assurance action button$")
    public void iAmOnAlertDetailsPageAndIClickQualityAssuranceActionButton() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickQualityAssuranceActionButton();
    }

    @When("^I am on Alert Details Page and I click Assurance NOK action button$")
    public void iAmOnAlertDetailsPageAndIClickAssuranceNOKActionButton() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickAssuranceNOKActionButton();
    }


    @Then("^I assert that \"(.*)\" of the alert equals to property of the alerted customer$")
    public void iAssertThatOfTheAlertEqualsToPropertyOfTheAlertedCustomer(String propertyName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.compareAlertAndCustomerProperty(propertyName)).isTrue();
    }
}
