package com.netreveal.pages.projectSpecific.lbgProject;

import org.openqa.selenium.By;

public class HomePage {

    //button
    public static By button_Back			=By.xpath("//*[@id='back']");
    public static By button_Refresh			=By.xpath("//img[@alt='Refresh']");
    public static By button_Refresh1		=By.xpath("//span[@class='ab-icon ab-icon-refresh']");
    public static By button_Get_Next_Alert  =By.xpath("//span[text()='Get Next Alert']");

    //
    public static By header_text			=By.id("main-content");
    public static By main_menu_icon			=By.xpath("//*[@id='menu-trigger']");
    public static By main_menu_text			=By.className("headerMenuTitle");

    /**********************Menu items***********************************************************************************/
    public static By main_menu_Home_Page	=By.id("home.page");
    public static By main_menu_Change_Pwd	=By.id("change.password");
    public static By User_Icon		        =By.xpath("//*[@id='menu_0.li0']/a");
    public static By main_menu_logout		=By.xpath("//*[@id='cbp_logout']");
    public static By Home_Button    		=By.xpath("//a[contains(@title,'Home')]");
    //My Work
    public static By main_menu_My_Work		=By.xpath("//*[@id='menu-item_my_work_path']");
    public static By main_menu_My_Alerts	=By.xpath("//*[@id='menu-item_my_work_path_menu-item_my_alerts_path']");
    public static By main_menu_My_Active_Alerts=By.xpath("//*[@id='menu-item_my_work_path_menu-item_my_alerts_path_menu-item_my_activealerts_path']/a");
    public static By main_menu_My_Active_Cases=By.xpath("//*[contains(@id,'my_active_cases')]//a");
    public static By main_menu_Create_Alerts=By.xpath("//*[@id='menu-item_my_work_path_menu-item_my_alerts_path_menu-item_create_alert_path']/a");
    public static By main_menu_My_Cases		=By.xpath("//*[@id='menu-item_my_work_path_menu-item_my_cases_path']");
    public static By main_menu_Create_Case	=By.xpath("//*[@id='menu-item_my_work_path_menu-item_my_cases_path_menu-item_create_case_path']/a");
    public static By main_menu_My_Delegated_Task=By.id("menu-item.my_work.path:menu-item.my_delegated_tasks.path");
    public static By main_menu_My_Delegated_Task_Daily_view	=By.id("menu-item.my_work.path:menu-item.my_delegated_tasks.path:menu-item.daily_view.path");
    public static By main_menu_My_Minor_Groups=By.id("menu-item.my_work.path:menu-item.my_minor_groups.path");
    public static By main_menu_Create_Minor_Group=By.xpath("//a[contains(@id,'create_minor_group')]");
    public static By Tab_My_Open_Cases		=By.xpath("//a[text()='My Open Cases']");


    //Group work
    public static By main_menu_Group_Work	       =By.xpath("//*[@id='menu-item_group_work_path']");
    public static By main_menu_All_Alerts	       =By.xpath("//*[@id='menu-item_group_work_path_menu-item_all_alerts_path']");
    public static By main_menu_Search_All_Alerts   =By.xpath("//*[@id='menu-item_group_work_path_menu-item_all_alerts_path_menu-item_search_all_alerts_path']/a");
    public static By main_menu_All_Cases	       =By.xpath("//*[@id='menu-item_group_work_path_menu-item_all_cases_path']/a");
    public static By main_menu_All_Disclosures     =By.xpath("//*[@id='menu-item_group_work_path_all_disclosures']/a");
    public static By main_menu_All_MinorGroups     =By.id("menu-item.group_work.path:menu-item.all_minor_groups.path");
    public static By main_menu_disclosure_Pending_For_Approval=By.xpath("//*[@id='menu-item_group_work_path_disclosures__pending_approval']/a");
    public static By main_menu_resend_failed_disclosures=By.xpath("//*[@id='menu-item_group_work_path_disclosures__resend_nca_file']/a");
    public static By main_menu_HRCMcases           =By.xpath("//a[normalize-space()='HRCM Cases'] ");
    public static By NCADisclosureManagement       =By.xpath("//a[text()='NCA Disclosure Management']");
    //Back office
    public static By main_menu_Back_Office		   =By.xpath("//*[@id='menu-item_back_office_path']");
    public static By main_menu_Subjects			   =By.xpath("//*[@id='menu-item_back_office_path_menu-item_subjects_path']");
    public static By main_menu_associated_parties  =By.xpath("//*[@id='menu-item_back_office_path_menu-item_subjects_path_menu-item_associated_parties_path']/a");
    public static By main_menu_Customer			   =By.xpath("//*[@id='menu-item_back_office_path_menu-item_subjects_path_menu-item_customers_path']/a");
    public static By main_menu_Accounts			   =By.xpath("//*[@id='menu-item_back_office_path_menu-item_accounts_path']/a");
    public static By main_menu_Transactions		   =By.xpath("//*[@id='menu-item_back_office_path_menu-item_transactions_path']/a");
    //administration
    public static By main_menu_Administration      =By.id("home_administration");
    public static By main_Menu_Authentication      =By.id("home_administration_home_administration_authentication");
    public static By main_menu_CreateUser          =By.id("home_administration_home_administration_authentication_base_usercreate_caption");
    public static By main_menu_DisclosureFilingAutoOrManual                    =By.xpath("//li[@class='menu-item']//a[text()='Disclosure Filing Auto or Manual']");
    public static By main_menu_System              =By.xpath("//span[text()='System']");
    public static By main_menu_SystemParameter     =By.xpath("//a[text()='System Parameters']");
    //Application Builder
    //Workflow Configurator
    public static By main_menu_WorkFlowConfigurator=By.id("home_workflowconfigurator");
    public static By main_menu_WorkFlows           =By.xpath("//a[text()=\"Workflows\"]");
    //Scenario Manager
    //Services Manager
    //Command And Control
    public static By main_menu_CommandAndControl         =By.cssSelector("#home_command_and_control");
    public static By main_menu_Report_Builder            =By.xpath("//a[text()='Report Builder']");
    //Optimization
    public static By main_menu_optimization              =By.xpath("//span[text()='Optimization']");
    public static By main_menu_AmlCbOptimization         =By.xpath("//span[text()='AML CB Optimization']");
    public static By main_menu_cbSimulation              =By.xpath("//a[text()='CB Simulation']");
    //Optimization

    //--------------->17thMay2022       Author------>Prasanth
    public static By main_menu_GroupWork_AllAlerts_ConsentAlertDash             =By.xpath("//a[@tabindex='false'][normalize-space()='Consent Alerts Dashboard']");
    public static By main_menu_Historic_Alerts                                 	=By.xpath("//*[@id='menu-item_group_work_path_menu-item_historic_alerts_path']");
    public static By main_menu_Historic_Alerts_Search_Historic_Alert_ByCustomer	=By.xpath("//*[@id='menu-item_group_work_path_menu-item_historic_alerts_path_menu-item_searchhistoricalertbycustomer_path']/a");
    public static By main_menu_Counterparties			                        =By.xpath("//*[@id='menu-item_back_office_path_menu-item_subjects_path_menu-item_counterparties_path']");
    public static By main_menu_Historic_Alerts_Search_Historic_Alert_ByAccount	=By.xpath("//*[@id='menu-item_group_work_path_menu-item_historic_alerts_path_menu-item_searchhistoricalertbyaccount_path']/a");
    public static By main_menu_Historic_Alerts_Search_Historic_Alerts	        =By.xpath("//*[@id='menu-item_group_work_path_menu-item_historic_alerts_path_menu-item_searchhistoricalerts_path']/a");
    public static By main_menu_HistoricAlerts_SearchHistoricDisclosures         =By.xpath("//a[text()='Search Historic Disclosures']");
    public static By main_menu_Transaction_Volume_And_Values                    =By.xpath("//li[@id='menu-item_group_work_path_transaction_volume_and_values']");
    public static By Input_Status_Dropdown=By.xpath("//select[contains(@id,'EIM_AlertStatus')]");
    public static By main_menu_Queuing_And_Routing               =By.xpath("//*[@id='home_administration_administration_queuing_and_routing']");
    public static By main_menu_Manage_Subscribers               =By.xpath("//*[text()='Manage Subscribers']");
    public static By main_menu_Manage_Queues  =By.xpath("//*[text()='Manage Queues']");
    public static By main_menu_GroupWork_AllAlerts_FMAlertDashboard =By.xpath("//a[text()='FM Alerts Dashboard']");
    public static By main_menu_GroupWork_AllAlerts_CBAlertDashboard =By.xpath("//a[text()='CB Alerts Dashboard']");
    public static By main_menu_GroupWork_AllAlerts_ConsentCaseDash  =By.xpath("//a[@tabindex='false'][normalize-space()='Consent Cases Dashboard']");
    public static By main_menu_GroupWork_AutoTMAllAlerts_ConsentCaseDash  =By.xpath("//a[@tabindex='false'][normalize-space()='Auto TM Alerts Dashboard']");
    public static By main_menu_GroupWork_ManulaSARAlerts_Dashboard =By.xpath("//a[@tabindex='false'][normalize-space()='Manual SAR Alerts Dashboard']");
    public static By detectionDashboard = By.xpath("//*[text()='Detection Dashboard']");
    public static By alertDetails_From_CaseDetails = By.xpath("//*[contains(@id,'GoToAlertDetails')]//img");
    public static By main_menu_Queuing_And_Routing_ReloadConfig = By.xpath("//a[text()='Reload Configuration']");

}
