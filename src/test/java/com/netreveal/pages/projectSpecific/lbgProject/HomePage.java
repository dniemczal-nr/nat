package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
//import org.openqa.selenium.By;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;

public class HomePage extends CommonNetRevealPage<com.netreveal.pages.HomePage> {

    //button
    @FindBy(xpath = "//*[@id='back']")
    public static WebElement button_Back;

    @FindBy(xpath = "//img[@alt='Refresh']")
    public static WebElement button_Refresh;

    @FindBy(xpath = "//span[@class='ab-icon ab-icon-refresh']")
    public static WebElement button_Refresh1;

    @FindBy(xpath = "//span[text()='Get Next Alert']")
    public static WebElement button_Get_Next_Alert;

    //
    @FindBy(id = "main-content")
    public static WebElement header_text;

    @FindBy(xpath = "//*[@id='menu-trigger']")
    public static WebElement main_menu_icon;

    @FindBy(className = "headerMenuTitle")
    public static WebElement main_menu_text;

    /**********************Menu items***********************************************************************************/

        @FindBy(id = "home.page")
        public static WebElement main_menu_Home_Page;

        @FindBy(id = "change.password")
        public static WebElement main_menu_Change_Pwd;

        @FindBy(xpath = "//*[@id='menu_0.li0']/a")
        public static WebElement User_Icon;

        @FindBy(xpath = "//*[@id='cbp_logout']")
        public static WebElement main_menu_logout;

        @FindBy(xpath = "//a[contains(@title,'Home')]")
        public static WebElement Home_Button;

        // My Work
        @FindBy(xpath = "//*[@id='menu-item_my_work_path']")
        public static WebElement main_menu_My_Work;

        @FindBy(xpath = "//*[@id='menu-item_my_work_path_menu-item_my_alerts_path']")
        public static WebElement main_menu_My_Alerts;

        @FindBy(xpath = "//*[@id='menu-item_my_work_path_menu-item_my_alerts_path_menu-item_my_activealerts_path']/a")
        public static WebElement main_menu_My_Active_Alerts;

        @FindBy(xpath = "//*[contains(@id,'my_active_cases')]//a")
        public static WebElement main_menu_My_Active_Cases;

        @FindBy(xpath = "//*[@id='menu-item_my_work_path_menu-item_my_alerts_path_menu-item_create_alert_path']/a")
        public static WebElement main_menu_Create_Alerts;

        @FindBy(xpath = "//*[@id='menu-item_my_work_path_menu-item_my_cases_path']")
        public static WebElement main_menu_My_Cases;

        @FindBy(xpath = "//*[@id='menu-item_my_work_path_menu-item_my_cases_path_menu-item_create_case_path']/a")
        public static WebElement main_menu_Create_Case;

        @FindBy(id = "menu-item.my_work.path:menu-item.my_delegated_tasks.path")
        public static WebElement main_menu_My_Delegated_Task;

        @FindBy(id = "menu-item.my_work.path:menu-item.my_delegated_tasks.path:menu-item.daily_view.path")
        public static WebElement main_menu_My_Delegated_Task_Daily_view;

        @FindBy(id = "menu-item.my_work.path:menu-item.my_minor_groups.path")
        public static WebElement main_menu_My_Minor_Groups;

        @FindBy(xpath = "//a[contains(@id,'create_minor_group')]")
        public static WebElement main_menu_Create_Minor_Group;

        @FindBy(xpath = "//a[text()='My Open Cases']")
        public static WebElement Tab_My_Open_Cases;


    //Group work
    @FindBy(xpath = "//*[@id='menu-item_group_work_path']")
    public static WebElement main_menu_Group_Work;

    @FindBy(xpath = "//*[@id='menu-item_group_work_path_menu-item_all_alerts_path']")
    public static WebElement main_menu_All_Alerts;

    @FindBy(xpath = "//*[@id='menu-item_group_work_path_menu-item_all_alerts_path_menu-item_search_all_alerts_path']/a")
    public static WebElement main_menu_Search_All_Alerts;

    @FindBy(xpath = "//*[@id='menu-item_group_work_path_menu-item_all_cases_path']/a")
    public static WebElement main_menu_All_Cases;

    @FindBy(xpath = "//*[@id='menu-item_group_work_path_all_disclosures']/a")
    public static WebElement main_menu_All_Disclosures;

    @FindBy(id = "menu-item.group_work.path:menu-item.all_minor_groups.path")
    public static WebElement main_menu_All_MinorGroups;

    @FindBy(xpath = "//*[@id='menu-item_group_work_path_disclosures__pending_approval']/a")
    public static WebElement main_menu_disclosure_Pending_For_Approval;

    @FindBy(xpath = "//*[@id='menu-item_group_work_path_disclosures__resend_nca_file']/a")
    public static WebElement main_menu_resend_failed_disclosures;

    @FindBy(xpath = "//a[normalize-space()='HRCM Cases']")
    public static WebElement main_menu_HRCMcases;

    @FindBy(xpath = "//a[text()='NCA Disclosure Management']")
    public static WebElement NCADisclosureManagement;
    //Back office
    @FindBy(xpath = "//*[@id='menu-item_back_office_path']")
    public static WebElement main_menu_Back_Office;

    @FindBy(xpath = "//*[@id='menu-item_back_office_path_menu-item_subjects_path']")
    public static WebElement main_menu_Subjects;

    @FindBy(xpath = "//*[@id='menu-item_back_office_path_menu-item_subjects_path_menu-item_associated_parties_path']/a")
    public static WebElement main_menu_associated_parties;

    @FindBy(xpath = "//*[@id='menu-item_back_office_path_menu-item_subjects_path_menu-item_customers_path']/a")
    public static WebElement main_menu_Customer;

    @FindBy(xpath = "//*[@id='menu-item_back_office_path_menu-item_accounts_path']/a")
    public static WebElement main_menu_Accounts;

    @FindBy(xpath = "//*[@id='menu-item_back_office_path_menu-item_transactions_path']/a")
    public static WebElement main_menu_Transactions;

    @FindBy(id = "home_administration")
    public static WebElement main_menu_Administration;

    @FindBy(id = "home_administration_home_administration_authentication")
    public static WebElement main_Menu_Authentication;

    @FindBy(id = "home_administration_home_administration_authentication_base_usercreate_caption")
    public static WebElement main_menu_CreateUser;

    @FindBy(xpath = "//li[@class='menu-item']//a[text()='Disclosure Filing Auto or Manual']")
    public static WebElement main_menu_DisclosureFilingAutoOrManual;

    @FindBy(xpath = "//span[text()='System']")
    public static WebElement main_menu_System;

    @FindBy(xpath = "//a[text()='System Parameters']")
    public static WebElement main_menu_SystemParameter;

    @FindBy(id = "home_workflowconfigurator")
    public static WebElement main_menu_WorkFlowConfigurator;

    @FindBy(xpath = "//a[text()=\"Workflows\"]")
    public static WebElement main_menu_WorkFlows;

    @FindBy(css = "#home_command_and_control")
    public static WebElement main_menu_CommandAndControl;

    @FindBy(xpath = "//a[text()='Report Builder']")
    public static WebElement main_menu_Report_Builder;

    @FindBy(xpath = "//span[text()='Optimization']")
    public static WebElement main_menu_optimization;

    @FindBy(xpath = "//span[text()='AML CB Optimization']")
    public static WebElement main_menu_AmlCbOptimization;

    @FindBy(xpath = "//a[text()='CB Simulation']")
    public static WebElement main_menu_cbSimulation;

    @FindBy(xpath = "//a[@tabindex='false'][normalize-space()='Consent Alerts Dashboard']")
    public static WebElement main_menu_GroupWork_AllAlerts_ConsentAlertDash;

    @FindBy(xpath = "//*[@id='menu-item_group_work_path_menu-item_historic_alerts_path']")
    public static WebElement main_menu_Historic_Alerts;

    @FindBy(xpath = "//*[@id='menu-item_group_work_path_menu-item_historic_alerts_path_menu-item_searchhistoricalertbycustomer_path']/a")
    public static WebElement main_menu_Historic_Alerts_Search_Historic_Alert_ByCustomer;

    @FindBy(xpath = "//*[@id='menu-item_back_office_path_menu-item_subjects_path_menu-item_counterparties_path']")
    public static WebElement main_menu_Counterparties;

    @FindBy(xpath = "//*[@id='menu-item_group_work_path_menu-item_historic_alerts_path_menu-item_searchhistoricalertbyaccount_path']/a")
    public static WebElement main_menu_Historic_Alerts_Search_Historic_Alert_ByAccount;

    @FindBy(xpath = "//*[@id='menu-item_group_work_path_menu-item_historic_alerts_path_menu-item_searchhistoricalerts_path']/a")
    public static WebElement main_menu_Historic_Alerts_Search_Historic_Alerts;

    @FindBy(xpath = "//a[text()='Search Historic Disclosures']")
    public static WebElement main_menu_HistoricAlerts_SearchHistoricDisclosures;

    @FindBy(xpath = "//li[@id='menu-item_group_work_path_transaction_volume_and_values']")
    public static WebElement main_menu_Transaction_Volume_And_Values;

    @FindBy(xpath = "//select[contains(@id,'EIM_AlertStatus')]")
    public static WebElement Input_Status_Dropdown;

    @FindBy(xpath = "//*[@id='home_administration_administration_queuing_and_routing']")
    public static WebElement main_menu_Queuing_And_Routing;

    @FindBy(xpath = "//*[text()='Manage Subscribers']")
    public static WebElement main_menu_Manage_Subscribers;

    @FindBy(xpath = "//*[text()='Manage Queues']")
    public static WebElement main_menu_Manage_Queues;

    @FindBy(xpath = "//a[text()='FM Alerts Dashboard']")
    public static WebElement main_menu_GroupWork_AllAlerts_FMAlertDashboard;

    @FindBy(xpath = "//a[text()='CB Alerts Dashboard']")
    public static WebElement main_menu_GroupWork_AllAlerts_CBAlertDashboard;

    @FindBy(xpath = "//a[@tabindex='false'][normalize-space()='Consent Cases Dashboard']")
    public static WebElement main_menu_GroupWork_AllAlerts_ConsentCaseDash;

    @FindBy(xpath = "//a[@tabindex='false'][normalize-space()='Auto TM Alerts Dashboard']")
    public static WebElement main_menu_GroupWork_AutoTMAllAlerts_ConsentCaseDash;

    @FindBy(xpath = "//a[@tabindex='false'][normalize-space()='Manual SAR Alerts Dashboard']")
    public static WebElement main_menu_GroupWork_ManulaSARAlerts_Dashboard;

    @FindBy(xpath = "//*[text()='Detection Dashboard']")
    public static WebElement detectionDashboard;

    @FindBy(xpath = "//*[contains(@id,'GoToAlertDetails')]//img")
    public static WebElement alertDetails_From_CaseDetails;

    @FindBy(xpath = "//a[text()='Reload Configuration']")
    public static WebElement main_menu_Queuing_And_Routing_ReloadConfig;
}
