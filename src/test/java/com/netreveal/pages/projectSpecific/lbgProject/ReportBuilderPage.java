package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class ReportBuilderPage extends CommonNetRevealPage<HomePage> {

    // Tabs
    @FindBy(xpath = "//a[text()='Summary View']")
    public static WebElement tabSummaryView;

    @FindBy(xpath = "//a[text()='Detailed View']")
    public static WebElement tabDetailedView;

    @FindBy(xpath = "//a[text()='Chart View']")
    public static WebElement tabChartView;

    // Links
    @FindBy(linkText =  "Current Report")
    public static WebElement linkCurrentReport;

    @FindBy(linkText = "Saved Reports")
    public static WebElement linkSavedReports;

    @FindBy(xpath = "//a[text()='Manual Submission Intervention']")
    public static WebElement linkManualSubmissionIntervention;

    @FindBy(xpath = "//a[text()='Portal Submission Required']")
    public static WebElement linkPortalSubmissionRequired;

    @FindBy(xpath = "//a[text()='Technical Submission Failure']")
    public static WebElement linkTechnicalSubmissionFailure;

    // Labels
    @FindBy(xpath = "//td[text()='AML - Correspondent Banking']")
    public static WebElement labelAmlCorrespondentBanking;

    @FindBy(xpath = "//td[text()='AML - Suspicious Activity']")
    public static WebElement labelAmlSuspiciousActivity;

    // Dropdowns
    @FindBy(name = "CHANNEL_ID")
    public static WebElement dropdownChannel;

    @FindBy(name = "DATASOURCE_ID")
    public static WebElement dropdownDataSource;

    @FindBy(name = "CATEGORY_ID")
    public static WebElement dropdownCategory;

    @FindBy(name = "DIMENSION_ID")
    public static WebElement dropdownDimension;

    @FindBy(name = "METRIC_ID")
    public static WebElement dropdownMetric;

    @FindBy(name = "SERIES_ID")
    public static WebElement dropdownSeries;

    @FindBy(name = "TIME_WINDOW_REL_PERIOD")
    public static WebElement dropdownRelativeTimeWindow;

    @FindBy(name = "GRAPH_TYPE")
    public static WebElement dropdownGraphType;

    // Input boxes
    @FindBy(name = "TIME_WINDOW_REL_NUMBER")
    public static WebElement inputRelativeTimeWindow;

    @FindBy(name = "TIME_WINDOW_ABS_FROM")
    public static WebElement inputAbsoluteTimeWindow;

    // Buttons
    @FindBy(xpath = "//a[span='Plot']")
    public static WebElement buttonPlot;

    @FindBy(xpath = "//img[@class='ab-image sort']")
    public static WebElement imgSort;

    // Table heads
    @FindBy(xpath = "//table[contains(@id,'detailed_view')]//tr//th//a")
    public static WebElement detailedViewTableHead;

    // Texts
    @FindBy(xpath = "//*[text()='No data available']")
    public static WebElement textNoData;

    @FindBy(xpath = "//*[text()='no rows found']")
    public static WebElement textNoRow;

    // Tables
    @FindBy(xpath = "//tr[contains(@id,'report_detailed_view')]/td[1]")
    public static WebElement tableAlertId;

    @FindBy(xpath = "//tr[contains(@id,'report_detailed_view')]/td[35]/span")
    public static WebElement tableFmBookEntity;

    @FindBy(xpath = "//td[@class='cell_field_1709']//span")
    public static WebElement tableCellPreviousStatus;

    @FindBy(xpath = "//td[@class='cell_field_1711']//span")
    public static WebElement tableCellPreviousPreviousStatus;

    @FindBy(xpath = "//*[text()='Detailed View']")
    public static WebElement detailedViewTab;

    @FindBy(xpath = "//*[text()='Export Detailed View']")
    public static WebElement exportDetailView;

    // Dynamic strings remain unchanged
    public static String uiDetailedViewRowList = "(//tr[contains(@id,'HeaderRow')]/th/a)[X]";

    @FindBy(xpath = "//tr[contains(@id,'HeaderRow')]/th/a")
    public static WebElement uiDetailedViewRow;

    @FindBy(xpath = "//*[@title='Export to CSV']")
    public static WebElement exportConsentReport;

    @FindBy(xpath = "//a[text()='Alert QA']//parent::th//parent::tr//th//following-sibling::*")
    public static WebElement uiSummaryViewRow;

    @FindBy(xpath = "//*[text()='Export Summary View']")
    public static WebElement exportSummaryView;

    @FindBy(xpath = "(//*[contains(@class,'sectionContent')]//table//tbody//tr[2])[2]//th")
    public static WebElement summaryViewColumns;

    @FindBy(xpath = "//a[text()='Saved Reports']")
    public static WebElement savedReportTab;

    @FindBy(name = "SEARCH_CHANNEL_ID")
    public static WebElement selectChannel;

    @FindBy(xpath = "//*[text()='Search']")
    public static WebElement searchChannel;

    @FindBy(xpath = "//a[contains(@title,'Name')][1]")
    public static WebElement selectReportName;

    @FindBy(xpath = "//*[@class='crossFilterChartsDiv']//div[contains(@id,'chart')]//span[@class='title']")
    public static WebElement fmDashboardGraphs;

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
    public static WebElement alertIdFmDashboard;

    @FindBy(xpath = "//*[@id='dcDataTable']//tbody//tr[2]//td[3]/a")
    public static WebElement customerIdFmDashboard;

    @FindBy(id = "exportImg")
    public static WebElement dashboardReportExportImg;

    public static String caseStatusDvReport = "//*[text()='X']//parent::td//parent::tr//td[6]//span";

    @FindBy(xpath = "//a[text()='Case ID']")
    public static WebElement descendingSort;

    public static String latestDecisionDvReport = "//*[text()='X']//parent::td//parent::tr//td[33]//span";
    public static String decisionChangeDvReport = "//*[text()='X']//parent::td//parent::tr//td[34]//span";
    public static String latestPendingReasonDvReport = "//*[text()='X']//parent::td//parent::tr//td[35]//span";
    public static String disclosureIdDvReport = "//*[text()='X']//parent::td//parent::tr//td[1]//span";
    public static String subNameIdDvReport = "//*[text()='X']//parent::td//parent::tr//td[12]//span";
    public static String subIdIdDvReport = "//*[text()='X']//parent::td//parent::tr//td[13]//span";

    @FindBy(xpath = "//a[text()='Disclosure ID']")
    public static WebElement disclosureIdSort;

    public static String alertIdFmDashboardDynamic = "//*[@id='dcDataTable']//tbody//tr[X]//td[2]/a";
    public static String customerIdFmDashboardDynamic = "//*[@id='dcDataTable']//tbody//tr[X]//td[3]/a";

}
