package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
//import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class ReportBuilderPage extends CommonNetRevealPage<HomePage> {
    // Tabs
    @FindBy(xpath = "//a[text()='Summary View']")
    public static WebElement tab_SummaryView;

    @FindBy(xpath = "//a[text()='Detailed View']")
    public static WebElement tab_DetailedView;

    @FindBy(xpath = "//a[text()='Chart View']")
    public static WebElement tab_ChartView;

    // Links
    @FindBy(linkText =  "Current Report")
    public static WebElement link_Cuurent_Report;

    @FindBy(linkText = "Saved Reports")
    public static WebElement link_Saved_Reports;

    @FindBy(xpath = "//a[text()='Manual Submission Intervention']")
    public static WebElement link_ManualSubmissionIntervention;

    @FindBy(xpath = "//a[text()='Portal Submission Required']")
    public static WebElement link_PortalSubmissionRequired;

    @FindBy(xpath = "//a[text()='Technical Submission Failure']")
    public static WebElement link_TechnicalSubmissionFailure;

    // Labels
    @FindBy(xpath = "//td[text()='AML - Correspondent Banking']")
    public static WebElement label_AML_Correspondent_Banking;

    @FindBy(xpath = "//td[text()='AML - Suspicious Activity']")
    public static WebElement label_AML_SuspiciousActivity;

    // Dropdowns
    @FindBy(name = "CHANNEL_ID")
    public static WebElement dropdown_channel;

    @FindBy(name = "DATASOURCE_ID")
    public static WebElement dropdown_Data_Source;

    @FindBy(name = "CATEGORY_ID")
    public static WebElement dropdown_Category;

    @FindBy(name = "DIMENSION_ID")
    public static WebElement dropdown_Dimension;

    @FindBy(name = "METRIC_ID")
    public static WebElement dropdown_Metric;

    @FindBy(name = "SERIES_ID")
    public static WebElement dropdown_Series;

    @FindBy(name = "TIME_WINDOW_REL_PERIOD")
    public static WebElement dropdonw_Relative_Time_Window;

    @FindBy(name = "GRAPH_TYPE")
    public static WebElement dropdown_Graph_Type;

    // Input boxes
    @FindBy(name = "TIME_WINDOW_REL_NUMBER")
    public static WebElement input_Raltive_Time_window;

    @FindBy(name = "TIME_WINDOW_ABS_FROM")
    public static WebElement input_Absolute_Time_Window;

    // Buttons
    @FindBy(xpath = "//a[span='Plot']")
    public static WebElement button_Plot;

    @FindBy(xpath = "//img[@class='ab-image sort']")
    public static WebElement img_sort;

    // Table heads
    @FindBy(xpath = "//table[contains(@id,'detailed_view')]//tr//th//a")
    public static WebElement DetailedView_TableHead;

    // Texts
    @FindBy(xpath = "//*[text()='No data available']")
    public static WebElement text_NoData;

    @FindBy(xpath = "//*[text()='no rows found']")
    public static WebElement text_NoRow;

    // Tables
    @FindBy(xpath = "//tr[contains(@id,'report_detailed_view')]/td[1]")
    public static WebElement table_AlertId;

    @FindBy(xpath = "//tr[contains(@id,'report_detailed_view')]/td[35]/span")
    public static WebElement table_FmBookEntity;

    @FindBy(xpath = "//td[@class='cell_field_1709']//span")
    public static WebElement table_cell_PreviousStatus;

    @FindBy(xpath = "//td[@class='cell_field_1711']//span")
    public static WebElement table_cell_PreviousPreviousStatus;

    @FindBy(xpath = "//*[text()='Detailed View']")
    public static WebElement detailView_Tab;

    @FindBy(xpath = "//*[text()='Export Detailed View']")
    public static WebElement export_detailView;

    // Dynamic strings remain unchanged
    public static String UI_detailView_row_list = "(//tr[contains(@id,'HeaderRow')]/th/a)[X]";

    @FindBy(xpath = "//tr[contains(@id,'HeaderRow')]/th/a")
    public static WebElement UI_detailView_row;

    @FindBy(xpath = "//*[@title='Export to CSV']")
    public static WebElement export_consent_report;

    @FindBy(xpath = "//a[text()='Alert QA']//parent::th//parent::tr//th//following-sibling::*")
    public static WebElement UI_SummayrView_row;

    @FindBy(xpath = "//*[text()='Export Summary View']")
    public static WebElement export_summary_view;

    @FindBy(xpath = "(//*[contains(@class,'sectionContent')]//table//tbody//tr[2])[2]//th")
    public static WebElement summary_view_columns;

    @FindBy(xpath = "//a[text()='Saved Reports']")
    public static WebElement saved_report_tab;

    @FindBy(name = "SEARCH_CHANNEL_ID")
    public static WebElement selectChannel;

    @FindBy(xpath = "//*[text()='Search']")
    public static WebElement searchChannel;

    @FindBy(xpath = "//a[contains(@title,'Name')][1]")
    public static WebElement selectReportName;

    @FindBy(xpath = "//*[@class='crossFilterChartsDiv']//div[contains(@id,'chart')]//span[@class='title']")
    public static WebElement FMDashBoardGraphs;

    @FindBy(xpath = "//*[@class='crossFilterChartsDiv']//div[contains(@id,'chart')]//span[@class='title' and text()=' Age in Days']//..//..//*[contains(text(),'>28 days')][1]")
    public static WebElement ageInDaysTwentyEight;

    @FindBy(xpath = "//*[@class='crossFilterChartsDiv']//div[contains(@id,'chart')]//span[@class='title' and text()=' Age in Days']//..//..//*[contains(text(),'8-14 days')][1]")
    public static WebElement ageInDaysEightToFourteen;

    @FindBy(xpath = "//*[@class='crossFilterChartsDiv']//div[contains(@id,'chart')]//span[@class='title' and text()=' Age in Days']//..//..//*[contains(text(),'3-7 days')][1]")
    public static WebElement ageInDaysThreeToSeven;

    @FindBy(xpath = "//*[@class='crossFilterChartsDiv']//div[contains(@id,'chart')]//span[@class='title' and text()=' Age in Days']//..//..//*[contains(text(),'15-28 days')][1]")
    public static WebElement ageInDaysFifteenToTwentyEight;

    @FindBy(xpath = "//*[text()='Total Alerts:']")
    public static WebElement totalAlertLabel;

    @FindBy(xpath = "//*[text()='Oldest Alert Date (Timestamp):']")
    public static WebElement oldAlertDate;

    @FindBy(xpath = "//*[text()='Oldest Alert Age:']")
    public static WebElement oldAlertAge;

    @FindBy(xpath = "//*[@id='dcDataTable']//tbody//tr[2]//td[2]/a")
    public static WebElement alertIDFMdashboard;

    @FindBy(xpath = "//*[@id='dcDataTable']//tbody//tr[2]//td[3]/a")
    public static WebElement customerIDFMdashboard;

    @FindBy(id = "exportImg")
    public static WebElement dashboardReportExportImg;

    public static String caseStatusDVReport = "//*[text()='X']//parent::td//parent::tr//td[6]//span";

    @FindBy(xpath = "//a[text()='Case ID']")
    public static WebElement descendingSort;

    public static String latestDecisionDVReport = "//*[text()='X']//parent::td//parent::tr//td[33]//span";
    public static String decisionChangeDVReport = "//*[text()='X']//parent::td//parent::tr//td[34]//span";
    public static String latestPendingReasonDVReport = "//*[text()='X']//parent::td//parent::tr//td[35]//span";
    public static String disclosureIDDVReport = "//*[text()='X']//parent::td//parent::tr//td[1]//span";
    public static String subNameIDDVReport = "//*[text()='X']//parent::td//parent::tr//td[12]//span";
    public static String subIDIDDVReport = "//*[text()='X']//parent::td//parent::tr//td[13]//span";

    @FindBy(xpath = "//a[text()='Disclosure ID']")
    public static WebElement disclosureIDSort;

    public static String alertIDFMdashboardDynamic = "//*[@id='dcDataTable']//tbody//tr[X]//td[2]/a";
    public static String customerIDFMdashboardDynamic = "//*[@id='dcDataTable']//tbody//tr[X]//td[3]/a";



}
