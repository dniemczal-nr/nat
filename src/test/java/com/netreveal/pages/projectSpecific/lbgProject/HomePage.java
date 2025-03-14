package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;

public class HomePage extends CommonNetRevealPage<com.netreveal.pages.HomePage> {

    //button
    @FindBy(xpath = "//*[@id='back']")
    public static WebElement buttonBack;

    @FindBy(xpath = "//img[@alt='Refresh']")
    public static WebElement buttonRefresh;

    @FindBy(xpath = "//span[@class='ab-icon ab-icon-refresh']")
    public static WebElement buttonRefresh1;

    @FindBy(xpath = "//span[text()='Get Next Alert']")
    public static WebElement buttonGetNextAlert;

    //
    @FindBy(id = "main-content")
    public static WebElement headerText;

    @FindBy(xpath = "//*[@id='menu-trigger']")
    public static WebElement mainMenuIcon;

    @FindBy(className = "headerMenuTitle")
    public static WebElement mainMenuText;

    /**********************Menu items***********************************************************************************/

        @FindBy(id = "home.page")
        public static WebElement mainMenuHomePage;

        @FindBy(id = "change.password")
        public static WebElement mainMenuChangePassword;

        @FindBy(xpath = "//*[@id='menu_0.li0']/a")
        public static WebElement userIcon;

        @FindBy(xpath = "//*[@id='cbp_logout']")
        public static WebElement mainMenuLogout;

        @FindBy(xpath = "//a[contains(@title,'Home')]")
        public static WebElement homeButton;

        // My Work
        @FindBy(xpath = "//*[@id='menu-item_my_work_path']")
        public static WebElement mainMenuMyWork;

        @FindBy(xpath = "//*[@id='menu-item_my_work_path_menu-item_my_alerts_path']")
        public static WebElement mainMenuMyAlerts;

        @FindBy(xpath = "//*[@id='menu-item_my_work_path_menu-item_my_alerts_path_menu-item_my_activealerts_path']/a")
        public static WebElement mainMenuMyActiveAlerts;

        @FindBy(xpath = "//*[contains(@id,'my_active_cases')]//a")
        public static WebElement mainMenuMyActiveCases;

        @FindBy(xpath = "//*[@id='menu-item_my_work_path_menu-item_my_alerts_path_menu-item_create_alert_path']/a")
        public static WebElement mainMenuCreateAlerts;

        @FindBy(xpath = "//*[@id='menu-item_my_work_path_menu-item_my_cases_path']")
        public static WebElement mainMenuMyCases;

        @FindBy(xpath = "//*[@id='menu-item_my_work_path_menu-item_my_cases_path_menu-item_create_case_path']/a")
        public static WebElement mainMenuCreateCase;

        @FindBy(id = "menu-item.my_work.path:menu-item.my_delegated_tasks.path")
        public static WebElement mainMenuMyDelegatedTasks;

        @FindBy(id = "menu-item.my_work.path:menu-item.my_delegated_tasks.path:menu-item.daily_view.path")
        public static WebElement mainMenuMyDelegatedTasksDailyView;

        @FindBy(id = "menu-item.my_work.path:menu-item.my_minor_groups.path")
        public static WebElement mainMenuMyMinorGroups;

        @FindBy(xpath = "//a[contains(@id,'create_minor_group')]")
        public static WebElement mainMenuCreateMinorGroup;

        @FindBy(xpath = "//a[text()='My Open Cases']")
        public static WebElement tabMyOpenCases;


    //Group work
    @FindBy(xpath = "//*[@id='menu-item_group_work_path']")
    public static WebElement mainMenuGroupWork;

    @FindBy(xpath = "//*[@id='menu-item_group_work_path_menu-item_all_alerts_path']")
    public static WebElement mainMenuAllAlerts;

    @FindBy(xpath = "//*[@id='menu-item_group_work_path_menu-item_all_alerts_path_menu-item_search_all_alerts_path']/a")
    public static WebElement mainMenuSearchAllAlerts;

    @FindBy(xpath = "//*[@id='menu-item_group_work_path_menu-item_all_cases_path']/a")
    public static WebElement mainMenuAllCases;

    @FindBy(xpath = "//*[@id='menu-item_group_work_path_all_disclosures']/a")
    public static WebElement mainMenuAllDisclosures;

    @FindBy(id = "menu-item.group_work.path:menu-item.all_minor_groups.path")
    public static WebElement mainMenuAllMinorGroups;

    @FindBy(xpath = "//*[@id='menu-item_group_work_path_disclosures__pending_approval']/a")
    public static WebElement mainMenuDisclosuresPendingApproval;

    @FindBy(xpath = "//*[@id='menu-item_group_work_path_disclosures__resend_nca_file']/a")
    public static WebElement mainMenuResendFailedDisclosures;

    @FindBy(xpath = "//a[normalize-space()='HRCM Cases']")
    public static WebElement mainMenuHrcmCases;

    @FindBy(xpath = "//a[text()='NCA Disclosure Management']")
    public static WebElement ncaDisclosureManagement;
    //Back office
    @FindBy(xpath = "//*[@id='menu-item_back_office_path']")
    public static WebElement mainMenuBackOffice;

    @FindBy(xpath = "//*[@id='menu-item_back_office_path_menu-item_subjects_path']")
    public static WebElement mainMenuSubjects;

    @FindBy(xpath = "//*[@id='menu-item_back_office_path_menu-item_subjects_path_menu-item_associated_parties_path']/a")
    public static WebElement mainMenuAssociatedParties;

    @FindBy(xpath = "//*[@id='menu-item_back_office_path_menu-item_subjects_path_menu-item_customers_path']/a")
    public static WebElement mainMenuCustomers;

    @FindBy(xpath = "//*[@id='menu-item_back_office_path_menu-item_accounts_path']/a")
    public static WebElement mainMenuAccounts;

    @FindBy(xpath = "//*[@id='menu-item_back_office_path_menu-item_transactions_path']/a")
    public static WebElement mainMenuTransactions;

    @FindBy(id = "home_administration")
    public static WebElement mainMenuAdministration;

    @FindBy(id = "home_administration_home_administration_authentication")
    public static WebElement mainMenuAuthentication;

    @FindBy(id = "home_administration_home_administration_authentication_base_usercreate_caption")
    public static WebElement mainMenuCreateUser;

    @FindBy(xpath = "//li[@class='menu-item']//a[text()='Disclosure Filing Auto or Manual']")
    public static WebElement mainMenuDisclosureFilingAutoOrManual;

    @FindBy(xpath = "//span[text()='System']")
    public static WebElement mainMenuSystem;

    @FindBy(xpath = "//a[text()='System Parameters']")
    public static WebElement mainMenuSystemParameters;

    @FindBy(id = "home_workflowconfigurator")
    public static WebElement mainMenuWorkflowConfigurator;

    @FindBy(xpath = "//a[text()=\"Workflows\"]")
    public static WebElement mainMenuWorkflows;

    @FindBy(css = "#home_command_and_control")
    public static WebElement mainMenuCommandAndControl;

    @FindBy(xpath = "//a[text()='Report Builder']")
    public static WebElement mainMenuReportBuilder;

    @FindBy(xpath = "//span[text()='Optimization']")
    public static WebElement mainMenuOptimization;

    @FindBy(xpath = "//span[text()='AML CB Optimization']")
    public static WebElement mainMenuAmlCbOptimization;

    @FindBy(xpath = "//a[text()='CB Simulation']")
    public static WebElement mainMenuCbSimulation;

    @FindBy(xpath = "//a[@tabindex='false'][normalize-space()='Consent Alerts Dashboard']")
    public static WebElement mainMenuGroupWorkAllAlertsConsentAlertsDashboard;

    @FindBy(xpath = "//*[@id='menu-item_group_work_path_menu-item_historic_alerts_path']")
    public static WebElement mainMenuHistoricAlerts;

    @FindBy(xpath = "//*[@id='menu-item_group_work_path_menu-item_historic_alerts_path_menu-item_searchhistoricalertbycustomer_path']/a")
    public static WebElement mainMenuHistoricAlertsSearchHistoricAlertByCustomer;

    @FindBy(xpath = "//*[@id='menu-item_back_office_path_menu-item_subjects_path_menu-item_counterparties_path']")
    public static WebElement mainMenuCounterparties;

    @FindBy(xpath = "//*[@id='menu-item_group_work_path_menu-item_historic_alerts_path_menu-item_searchhistoricalertbyaccount_path']/a")
    public static WebElement mainMenuHistoricAlertsSearchHistoricAlertByAccount;

    @FindBy(xpath = "//*[@id='menu-item_group_work_path_menu-item_historic_alerts_path_menu-item_searchhistoricalerts_path']/a")
    public static WebElement mainMenuHistoricAlertsSearchHistoricAlerts;

    @FindBy(xpath = "//a[text()='Search Historic Disclosures']")
    public static WebElement mainMenuHistoricAlertsSearchHistoricDisclosures;

    @FindBy(xpath = "//li[@id='menu-item_group_work_path_transaction_volume_and_values']")
    public static WebElement mainMenuTransactionVolumeAndValues;

    @FindBy(xpath = "//select[contains(@id,'EIM_AlertStatus')]")
    public static WebElement inputStatusDropdown;

    @FindBy(xpath = "//*[@id='home_administration_administration_queuing_and_routing']")
    public static WebElement mainMenuQueuingAndRouting;

    @FindBy(xpath = "//*[text()='Manage Subscribers']")
    public static WebElement mainMenuManageSubscribers;

    @FindBy(xpath = "//*[text()='Manage Queues']")
    public static WebElement mainMenuManageQueues;

    @FindBy(xpath = "//a[text()='FM Alerts Dashboard']")
    public static WebElement mainMenuGroupWorkAllAlertsFmAlertsDashboard;

    @FindBy(xpath = "//a[text()='CB Alerts Dashboard']")
    public static WebElement mainMenuGroupWorkAllAlertsCbAlertsDashboard;

    @FindBy(xpath = "//a[@tabindex='false'][normalize-space()='Consent Cases Dashboard']")
    public static WebElement mainMenuGroupWorkAllAlertsConsentCasesDashboard;

    @FindBy(xpath = "//a[@tabindex='false'][normalize-space()='Auto TM Alerts Dashboard']")
    public static WebElement mainMenuGroupWorkAutoTmAlertsDashboard;

    @FindBy(xpath = "//a[@tabindex='false'][normalize-space()='Manual SAR Alerts Dashboard']")
    public static WebElement mainMenuGroupWorkManualSarAlertsDashboard;

    @FindBy(xpath = "//*[text()='Detection Dashboard']")
    public static WebElement detectionDashboard;

    @FindBy(xpath = "//*[contains(@id,'GoToAlertDetails')]//img")
    public static WebElement alertDetailsFromCaseDetails;

    @FindBy(xpath = "//a[text()='Reload Configuration']")
    public static WebElement mainMenuQueuingAndRoutingReloadConfig;
}
