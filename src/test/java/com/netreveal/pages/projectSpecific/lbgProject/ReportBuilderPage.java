package com.netreveal.pages.projectSpecific.lbgProject;

import org.openqa.selenium.By;

public class ReportBuilderPage {
	//tab
	public static By tab_SummaryView             =By.xpath("//a[text()='Summary View']");
	public static By tab_DetailedView            =By.xpath("//a[text()='Detailed View']");
	public static By tab_ChartView               =By.xpath("//a[text()='Chart View']");
	
	//links <a href>
	public static By link_Cuurent_Report                                =By.linkText("Current Report");
	public static By link_Saved_Reports                                 =By.linkText("Saved Reports");
	public static By link_ManualSubmissionIntervention                  =By.xpath("//a[text()='Manual Submission Intervention']");
	public static By link_PortalSubmissionRequired                      =By.xpath("//a[text()='Portal Submission Required']");
	public static By link_TechnicalSubmissionFailure                    =By.xpath("//a[text()='Technical Submission Failure']");
	
	//label
	public static By label_AML_Correspondent_Banking                     =By.xpath("//td[text()='AML - Correspondent Banking']");
	public static By label_AML_SuspiciousActivity                     =By.xpath("//td[text()='AML - Suspicious Activity']");
	
	//Dropdown list
	public static By dropdown_channel=By.name("CHANNEL_ID");
	public static By dropdown_Data_Source=By.name("DATASOURCE_ID");
	public static By dropdown_Category=By.name("CATEGORY_ID");
	public static By dropdown_Dimension=By.name("DIMENSION_ID");
	public static By dropdown_Metric	=By.name("METRIC_ID");
	public static By dropdown_Series	=By.name("SERIES_ID");
	public static By dropdonw_Relative_Time_Window=By.name("TIME_WINDOW_REL_PERIOD");
	public static By dropdown_Graph_Type=By.name("GRAPH_TYPE");
	//input box
	public static By input_Raltive_Time_window=By.name("TIME_WINDOW_REL_NUMBER");
	public static By input_Absolute_Time_Window=By.name("TIME_WINDOW_ABS_FROM");
	
	
	//button
	public static By button_Plot=By.xpath("//a[span='Plot']");
	public static By img_sort   =By.xpath("//img[@class='ab-image sort']");
	
	public static By DetailedView_TableHead=By.xpath("//table[contains(@id,'detailed_view')]//tr//th//a");
	
	//text
	public static By text_NoData     = By.xpath("//*[text()='No data available']");
	public static By text_NoRow      = By.xpath("//*[text()='no rows found']");
	//table
	public static By table_AlertId     = By.xpath("//tr[contains(@id,'report_detailed_view')]/td[1]");
	public static By table_FmBookEntity=By.xpath("//tr[contains(@id,'report_detailed_view')]/td[35]/span");

	public static By table_cell_PreviousStatus=By.xpath("//td[@class='cell_field_1709']//span");
	public static By table_cell_PreviousPreviousStatus=By.xpath("//td[@class='cell_field_1711']//span");
	public static By detailView_Tab = By.xpath("//*[text()='Detailed View']");
	public static By export_detailView = By.xpath("//*[text()='Export Detailed View']");
	public static String UI_detailView_row_list = "(//tr[contains(@id,'HeaderRow')]/th/a)[X]";
	public static By UI_detailView_row = By.xpath("//tr[contains(@id,'HeaderRow')]/th/a");
	public static By export_consent_report = By.xpath("//*[@title='Export to CSV']");
	public static By UI_SummayrView_row = By.xpath("//a[text()='Alert QA']//parent::th//parent::tr//th//following-sibling::*");
	public static By export_summary_view = By.xpath("//*[text()='Export Summary View']");
	public static By summary_view_columns = By.xpath("(//*[contains(@class,'sectionContent')]//table//tbody//tr[2])[2]//th");
	public static By saved_report_tab = By.xpath("//a[text()='Saved Reports']");
	public static By selectChannel = By.name("SEARCH_CHANNEL_ID");
	public static By searchChannel = By.xpath("//*[text()='Search']");
	public static By selectReportName = By.xpath("//a[contains(@title,'Name')][1]");
	public static By FMDashBoardGraphs = By.xpath("//*[@class='crossFilterChartsDiv']//div[contains(@id,'chart')]//span[@class='title']");
	public static By ageInDaysTwentyEight = By.xpath("//*[@class='crossFilterChartsDiv']//div[contains(@id,'chart')]//span[@class='title' and text()=' Age in Days']//..//..//*[contains(text(),'>28 days')][1]");
	public static By ageInDaysEightToFourteen = By.xpath("//*[@class='crossFilterChartsDiv']//div[contains(@id,'chart')]//span[@class='title' and text()=' Age in Days']//..//..//*[contains(text(),'8-14 days')][1]");
	public static By ageInDaysThreeToSeven = By.xpath("//*[@class='crossFilterChartsDiv']//div[contains(@id,'chart')]//span[@class='title' and text()=' Age in Days']//..//..//*[contains(text(),'3-7 days')][1]");
	public static By ageInDaysFifteenToTwentyEight = By.xpath("//*[@class='crossFilterChartsDiv']//div[contains(@id,'chart')]//span[@class='title' and text()=' Age in Days']//..//..//*[contains(text(),'15-28 days')][1]");
	public static By totalAlertLabel = By.xpath("//*[text()='Total Alerts:']");
	public static By oldAlertDate = By.xpath("//*[text()='Oldest Alert Date (Timestamp):']");
	public static By oldAlertAge = By.xpath("//*[text()='Oldest Alert Age:']");
	public static By alertIDFMdashboard = By.xpath("//*[@id='dcDataTable']//tbody//tr[2]//td[2]/a");
	public static By customerIDFMdashboard = By.xpath("//*[@id='dcDataTable']//tbody//tr[2]//td[3]/a");
	public static By dashboardReportExportImg= By.id("exportImg");
	public static String caseStatusDVReport="//*[text()='X']//parent::td//parent::tr//td[6]//span";
	public static By descendingSort=By.xpath("//a[text()='Case ID']");
	public static String latestDecisionDVReport="//*[text()='X']//parent::td//parent::tr//td[33]//span";
	public static String decisionChangeDVReport="//*[text()='X']//parent::td//parent::tr//td[34]//span";
	public static String latestPendingReasonDVReport="//*[text()='X']//parent::td//parent::tr//td[35]//span";
	public static String disclosureIDDVReport="//*[text()='X']//parent::td//parent::tr//td[1]//span";
	public static String subNameIDDVReport="//*[text()='X']//parent::td//parent::tr//td[12]//span";
	public static String subIDIDDVReport="//*[text()='X']//parent::td//parent::tr//td[13]//span";
	public static By disclosureIDSort=By.xpath("//a[text()='Disclosure ID']");
	public static String alertIDFMdashboardDynamic = "//*[@id='dcDataTable']//tbody//tr[X]//td[2]/a";
	public static String customerIDFMdashboardDynamic = "//*[@id='dcDataTable']//tbody//tr[X]//td[3]/a";

}
