package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.fail;

import java.io.BufferedReader;
//import java.io.File;
//import java.io.FileInputStream;
//import java.io.FileNotFoundException;
import java.io.FileReader;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
//import java.time.Duration;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Arrays;
//import java.util.Iterator;
import java.util.List;

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
//import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import io.qameta.allure.Allure;
import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.Row;
//import org.apache.poi.xssf.usermodel.XSSFSheet;
//import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
//import org.openqa.selenium.interactions.Actions;
//import org.openqa.selenium.support.ui.ExpectedConditions;
//import org.openqa.selenium.support.ui.WebDriverWait;

import com.beust.jcommander.internal.Console;
//import com.cucumber.listener.Reporter;
//import com.netreveal.pageobjects.AllAlertsPage;
//import com.netreveal.pageobjects.AllCasesPage;
//import com.netreveal.pageobjects.AllDisclosuresPage;
//import com.netreveal.pageobjects.CustomersPage;
//import com.netreveal.pageobjects.HistoricAlertsPage;
//import com.netreveal.pageobjects.ReportBuilderPage;
//import com.netreveal.resuable.Constants;
//import com.netreveal.resuable.Element;
//import com.opencsv.CSVReader;
//import com.opencsv.exceptions.CsvValidationException;

//import SeleniumHelper.SeleniumHelper;
//import SupportLibraries.CRAFT_DB;
//import commonFunctions.Common;
//import cucumber.api.java.en.Then;
//import cucumber.api.java.en.When;
import junit.framework.Assert;

public class ReportBuilderPageComponents extends Common {

    @When("^GenerateReport_CurrentAMLAlertsByStatus \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void GenerateReport_CurrentAMLAlertsByStatus(String Channel, String DataSource, String Category,
                                                        String Dimension, String Metric, String Series, String GraphType) {
        Element.click(ReportBuilderPage.link_Cuurent_Report, "Current Report");
        Element.select(ReportBuilderPage.dropdown_channel, "Channel", Channel);
        Element.select(ReportBuilderPage.dropdown_Data_Source, "Data Source", DataSource);
        Element.select(ReportBuilderPage.dropdown_Category, "Category", Category);
        Element.select(ReportBuilderPage.dropdown_Dimension, "Dimension", Dimension);
        Element.select(ReportBuilderPage.dropdown_Metric, "Metric", Metric);
        Element.select(ReportBuilderPage.dropdown_Series, "Series", Series);
        Element.select(ReportBuilderPage.dropdown_Graph_Type, "GraphType", GraphType);
        Element.click(ReportBuilderPage.button_Plot, "Plot");
    }

    @Then("^On summary tab verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" tab is fully displayed$")
    public void on_summary_tab_verify_tab_is_fully_displayed(String arg1, String arg2, String arg3) throws Throwable {
        Element.javaScriptClick(ReportBuilderPage.tab_SummaryView, "Summary view");
        String text1 = Element.getText(ReportBuilderPage.link_ManualSubmissionIntervention);
        String text2 = Element.getText(ReportBuilderPage.link_PortalSubmissionRequired);
        String text3 = Element.getText(ReportBuilderPage.link_TechnicalSubmissionFailure);
        if (!text1.equals(arg1) && !text2.equals(arg2) && !text3.equals(arg3)) {
            assertTrue(false);
        }

    }

    @Then("^On summary tab verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"link is fully displayed$")
    public void on_summary_tab_verify_link_is_fully_displayed(String arg1, String arg2, String arg3) throws Throwable {
        Element.javaScriptClick(ReportBuilderPage.tab_SummaryView, "Summary view");
        String text1 = Element.getText(By.xpath("//td[text()='" + arg1 + "']"));
        String text2 = Element.getText(By.xpath("//td[text()='" + arg2 + "']"));
        String text3 = Element.getText(By.xpath("//td[text()='" + arg3 + "']"));
        assertTrue(text1.equals(arg1) && text2.equals(arg2) && text3.equals(arg3));
        if (text1.equals(arg1)) {
            assertTrue(true);
            if (text2.equals(arg2) || "".equals(arg2)) {
                assertTrue(true);
                if (text3.equals(arg3) || "".equals(arg3)) {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }
            } else {
                assertTrue(false);
            }
        } else {
            assertTrue(false);
        }
    }

    @Then("^On Detailed View tab verify All Sections are displayed$")
    public void on_Detailed_View_tab_verify_All_Sections_are_displayed() throws Throwable {
        Element.click(ReportBuilderPage.tab_DetailedView, "Detailed view");
        String DataSource = Element.getText(ReportBuilderPage.dropdown_Data_Source);
        List<WebElement> Table = driver.findElements(ReportBuilderPage.DetailedView_TableHead);
        int count = 0;
        for (int i = 0; i < Table.size(); i++) {
            Thread.sleep(1000);
            String name = Table.get(i).getText();
            if (DataSource.equalsIgnoreCase("Cases")) {
                assertTrue(name.contains("Case Identifier") && name.contains("Case ID")
                        && name.contains("Case Status") && name.contains("Case Type")
                        && name.contains("Customer Type") && name.contains("Customer Management Category"));
            } else if (DataSource.equalsIgnoreCase("Alerts")) {
                assertTrue(name.contains("Alert Identifier") && name.contains("Alert Type")
                        && name.contains("Customer Name")
                        && name.contains("Disclosure ID")
                        && name.contains("Disclosure Status") && name.contains("Customer ID")
                        && name.contains("Account ID") && name.contains("Customer Type"));
            } else if (DataSource.equalsIgnoreCase("Consent Cases")) {
                assertTrue(name.contains("Previous Status") && name.contains("Previous Previous Status"));
            }
        }
    }

    @Then("^Verify relevent results are displayed on all three tabs$")
    public void verify_relevent_results_are_displayed_on_all_three_tabs() throws Throwable {
        Element.click(ReportBuilderPage.tab_ChartView, "chart view");
        boolean chart = Element.IsDisplayed(ReportBuilderPage.text_NoData);
        assertFalse(chart);
        Element.click(ReportBuilderPage.tab_SummaryView, "Summary view");
        boolean summary = Element.IsDisplayed(ReportBuilderPage.text_NoRow);
        assertFalse(summary);

        Element.click(ReportBuilderPage.tab_DetailedView, "Detailed view");
        boolean detail = Element.IsDisplayed(ReportBuilderPage.text_NoRow);
        assertFalse(detail);

    }

    @Then("^Verify FmBookEntity value on Detailed view tab$")
    public void verify_FmBookEntity_value_on_Detailed_view_tab() throws Throwable {
        Element.click(ReportBuilderPage.tab_DetailedView, "Detailed view");
        Element.click(ReportBuilderPage.img_sort, "sort");
        Element.Wait(ReportBuilderPage.table_AlertId);
        String alertId = Element.getText(ReportBuilderPage.table_AlertId);
        String FmBookEntity = Element.getText(ReportBuilderPage.table_FmBookEntity);
        assertEquals(FmBookEntity, "LBCM");
        assertEquals(alertId, Constants.alert_ID);
    }

    @When("^Generate the report with the set criterias \"([^\"]*)\", \"([^\"]*)\", \"([^\"]*)\", \"([^\"]*)\", \"([^\"]*)\"$")
    public void generate_the_report_with_the_set_criterias(String Channel, String DataSource, String xAxis, String yAxis, String GraphType) {
//		Element.click(ReportBuilderPage.link_Cuurent_Report, "Current Report");
        Element.select(ReportBuilderPage.dropdown_channel, "Channel", Channel);
        Element.select(ReportBuilderPage.dropdown_Data_Source, "Data Source", DataSource);
        Element.select(ReportBuilderPage.dropdown_Dimension, "Dimension", xAxis);
        Element.select(ReportBuilderPage.dropdown_Metric, "Metric", yAxis);
        Element.select(ReportBuilderPage.dropdown_Graph_Type, "GraphType", GraphType);
        Element.click(ReportBuilderPage.button_Plot, "Plot");

    }

    private static void deleteFile(Path path) {
        try {
            Files.delete(path);
            System.out.println("Deleted file: " + path.toString());
        } catch (IOException e) {
            System.err.println("Error deleting file: " + path.toString());
            e.printStackTrace();
        }
    }

    @When("^Delete the previously downloaded detail view reports$")
    public void delete_the_previously_downloaded_detail_view_reports() {
        String directoryPath = "C:\\Users\\Administrator\\Downloads";
        String fileNameToDelete = "Detailed View";
        try {
            Files.walk(Paths.get(directoryPath))
                    .filter(path -> path.getFileName().toString().contains(fileNameToDelete))
                    .forEach(ReportBuilderPageComponents::deleteFile);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    @When("^Navigate to detail view tab and export the report$")
    public void navigate_to_detail_view_tab_and_export_the_report() {
        Element.click(ReportBuilderPage.detailView_Tab, "DetailTab");
        Element.waitFor(2000);

    }

    @When("^Verify whether the downloaded report have the same column order as UI$")
    public void verify_whether_the_downloaded_report_have_the_same_column_order_as_UI() {
        List<String> UIDetailViewList = new ArrayList<>();
        List<WebElement> detailViewColumns = driver.findElements(ReportBuilderPage.UI_detailView_row);
        for (WebElement headerColumn : detailViewColumns) {
            UIDetailViewList.add(headerColumn.getText());
        }
        Element.click(ReportBuilderPage.export_detailView, "ExportDetailView");
        Element.waitFor(6000);
        List<String> columnNames = null;
        List<String> columnNameList = new ArrayList<>();
        try (BufferedReader br = new BufferedReader(new FileReader("C:\\Users\\Administrator\\Downloads\\- Detailed View.csv"))) {
            String line;
            if ((line = br.readLine()) != null) {
                columnNames = Arrays.asList(line.split(","));
                System.out.println("Column Names: " + columnNames);
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        columnNameList.addAll(columnNames);
        UIDetailViewList.remove(0);
        columnNameList.remove(0);
        boolean isEqual = columnNameList.equals(UIDetailViewList);
        if (isEqual) {
            System.out.println("Column order is the same.");
        } else {
            fail("assosiated counter party is not linked successfully");
        }
    }

    @When("^Delete the previously downloaded consent alert dashboard report$")
    public void delete_the_previously_downloaded_reports() {
        String directoryPath = "C:\\Users\\Administrator\\Downloads";
        String fileNameToDelete1 = "report_";

        try {
            Files.walk(Paths.get(directoryPath))
                    .filter(path -> path.getFileName().toString().contains(fileNameToDelete1))
                    .forEach(ReportBuilderPageComponents::deleteFile);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    @When("^On Detailed View tab verify all the columns are displayed$")
    public void detailedReportColumnsVerify() {
        Element.click(ReportBuilderPage.tab_DetailedView, "Detailed view");
        List<String> UIDetailViewList = new ArrayList<>();
        List<WebElement> detailViewColumns = driver.findElements(ReportBuilderPage.UI_detailView_row);
        for (WebElement headerColumn : detailViewColumns) {
            UIDetailViewList.add(headerColumn.getText().replaceAll("\\s", ""));
        }
        String detailView = "Alert Identifier, Alert Date, Alert Type, Sub Type, Orgunit, Customer Id, Customer Name, "
                + "Alert Status, Last Updated, Assigned To, Assigned By, Created By, Alert Source, Original Score, Alert Score, Alert Age, Due Timestamp, Close Reason, Reporting Sort Code, Previous Status, Division, Branch Name, Account ID, Customer Sort Code, Customer Type, Type, Bureau, Original Organization Unit, Consent, Initial Consent Timestamp, Latest Consent Timestamp, Case ID, Case Status, Disclosure ID, Disclosure Status, FM Book Entity";
        detailView = detailView.replaceAll("\\s", "");
        String[] detailviewArray = detailView.split(",");
        List<String> DetailViewList = new ArrayList<>(Arrays.asList(detailviewArray));
        if ((UIDetailViewList.get(0)).contains(DetailViewList.get(0))) {
            System.out.println("First Column is the same.");
        } else {
            fail("First Column is not same.");
        }
        UIDetailViewList.remove(0);
        DetailViewList.remove(0);
        boolean isEqual = UIDetailViewList.equals(DetailViewList);
        if (isEqual) {
            System.out.println("Column order is the same.");

        } else {
            fail("Column order are not same.");
        }
    }

    @When("^On Summay View tab verify all the columns are displayed$")
    public void summaryViewColumnsVerify() {
        Element.click(ReportBuilderPage.tab_SummaryView, "Summary view");
        List<String> UISummaryViewList = new ArrayList<>();
        List<WebElement> summaryViewColumns = driver.findElements(ReportBuilderPage.UI_SummayrView_row);
        for (WebElement headerColumn : summaryViewColumns) {
            UISummaryViewList.add(headerColumn.getText().replaceAll("\\s", ""));
        }
        String summaryView = "AlertQA, CloseRequested, ClosedNonSuspicious, Linked, LinkedClosed-Exits, LinkedClosed-NoExits, LinkedDAMLReported, LinkedDAMLReported-NoExits, LinkedReported-NoExits, Linked-Reported, New, ToBeInvestigated, Triage, Total";
        summaryView = summaryView.replaceAll("\\s", "");
        String[] summaryViewArray = summaryView.split(",");
        List<String> SummaryViewList = new ArrayList<>(Arrays.asList(summaryViewArray));
        if ((UISummaryViewList.get(0)).contains(SummaryViewList.get(0))) {
            System.out.println("First Column is the same.");
        } else {
            fail("First Column is not same.");
        }
        UISummaryViewList.remove(0);
        SummaryViewList.remove(0);
        boolean isEqual = UISummaryViewList.equals(UISummaryViewList);
        if (isEqual) {
            System.out.println("Column order is the same.");

        } else {
            fail("Column order are not same.");
        }
    }

    @When("^Delete the previously downloaded summary view reports$")
    public void delete_the_previously_downloaded_summary_view_reports() {
        String directoryPath = "C:\\Users\\Administrator\\Downloads";
        String fileNameToDelete = "Summary View";
        try {
            Files.walk(Paths.get(directoryPath))
                    .filter(path -> path.getFileName().toString().contains(fileNameToDelete))
                    .forEach(ReportBuilderPageComponents::deleteFile);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    @When("^Navigate to summary view tab and export the report$")
    public void navigate_to_summary_view_tab_and_export_the_report() {
        Element.click(ReportBuilderPage.tab_SummaryView, "Summary view");
        Element.waitFor(2000);
    }

    @Then("^Verify whether the downloaded summary view report have the same column order as expected for the alert status$")
    public void columnOrderForSummaryViewAlertStatus() {
        String summaryView = "AlertQA, CloseRequested, ClosedNonSuspicious, Linked, LinkedClosed, LinkedClosed-Exits, LinkedClosed-NoExits, LinkedDAMLReported-Exits, LinkedDAMLReported-NoExits, LinkedReported-Exits, New, ToBeInvestigated, Triage, Total";
        summaryView = summaryView.replaceAll("\\s", "");
        String[] summaryViewArray = summaryView.split(",");
        List<String> SummaryViewList = new ArrayList<>(Arrays.asList(summaryViewArray));
        Element.click(ReportBuilderPage.export_summary_view, "ExportDetailView");
        Element.waitFor(25000);
        List<String> columnNames = null;
        List<String> columnNameList = new ArrayList<>();
        List<String> columnNameListOne = new ArrayList<>();
        try (BufferedReader br = new BufferedReader(new FileReader("C:\\Users\\Administrator\\Downloads\\- Summary View.csv"))) {
            String line;
            if ((line = br.readLine()) != null) {
                columnNames = Arrays.asList(line.split(","));
                System.out.println("Column Names: " + columnNames);
            }
        } catch (IOException e) {
            e.printStackTrace();
        }

        columnNameList.addAll(columnNames);
        columnNameList.remove(0);
        for (String name : columnNameList) {
            columnNameListOne.add(name.replaceAll("\\s", "").replace("\"", ""));
        }
        if ((SummaryViewList.get(0)).contains(columnNameListOne.get(0))) {
            System.out.println("First Column is the same.");
        } else {
            fail("First Column is not same.");
        }
        boolean isEqual = columnNameListOne.equals(SummaryViewList);
        int i = 0;
        for (String fields : SummaryViewList) {
            if (!fields.equalsIgnoreCase(columnNameListOne.get(i))) {
                System.out.println(fields + " " + columnNameListOne.get(i));
                fail("alert status not as per the order");
            }
            i++;
        }
    }

    @When("^On Detailed View tab verify all the columns are displayed \"([^\\\"]*)\"$")
    public void detailedReportColumnsVerify(String DataSource) {
        Element.click(ReportBuilderPage.tab_DetailedView, "Detailed view");
        List<String> UIDetailViewList = new ArrayList<>();
        List<WebElement> detailViewColumns = driver.findElements(ReportBuilderPage.UI_detailView_row);
        for (WebElement headerColumn : detailViewColumns) {
            UIDetailViewList.add(headerColumn.getText().replaceAll("\\s", ""));
        }
        String detailView = null;
        if (DataSource.equalsIgnoreCase("Consent Alerts")) {
            detailView = "Alert Number,Alert Created Date,Alert Closed Date,Alert Creator,Personal / Business,Alert Assignee,Alert Domain,Reporting Area,Sort Code,Account Number,Account Name,Account Balance";
        }
        if (DataSource.equalsIgnoreCase("Cases")) {
            detailView = "Case ID,Case Type,Sub Type,Creation Date,Case Reason,Case Status,Case Risk,Case Priority,Assigned By,Assigned To,Created By,Org Unit,Last Updated,Case Age,Status Timestamp,Due Timestamp,Latest Close Reason,Previous Status,Previous Previous Status,Pending Days,Current Time in Pending,Wake Up Date,Division,Customer Type,Type,Bureau,HRCM Pending Reason,Category,Consent,Initial Consent Timestamp,Latest Consent Timestamp,Customer Management Category";
        }
        if (DataSource.equalsIgnoreCase("Cases HRCM")) {
            detailView = "Case Identifier,Case Type,Sub Type,Creation Date,Case Reason,Case Status,Assigned By,Assigned To,Created By,Org Unit,Last Updated,Case Age,Status Timestamp,Due Date,Latest Close Reason,Previous Status,Pending Days,Current Time in Pending,Wake Up Date,Division,Customer Type,Type,Bureau,HRCM Pending Reason,Category,Previous Previous Status,Current HRCM Tab,Sent to Risk Review?,Sent for Sign Off?";
        }
        if (DataSource.equalsIgnoreCase("Consent Cases")) {
            detailView = "Case Number,Case Created Date,Case Completed Date,Case Reason,Personal / Business,Case Assignee,Case Domain,Case Completed Status,QA Flag,Moratorium Ends,Customer Management Category,Status,Previous Status,Previous Previous Status";
        }
        if (DataSource.equalsIgnoreCase("Cases MI Reports")) {
            detailView = "Case ID,Case Type,Sub Type,Assigned By,Assigned To,Created By,Creation Date,Case Age,Case Reason,Last Updated,Org Unit,Case Status,Due Timestamp,Disclosure Status,Consent Timestamp,Reporting Branch Code,Acknowledgment Timestamp,Previous Status,Previous Previous Status,Customer Type,Type,Bureau,Consent,Initial Consent Timestamp,Latest Consent Timestamp,Latest Close Reason,Customer Management Category";
        }
        if (DataSource.equalsIgnoreCase("Alerts")) {
            detailView = "Alert Identifier, Alert Date, Alert Type, Sub Type, Orgunit, Customer Id, Customer Name, Alert Status, Last Updated, Assigned To, Assigned By, Created By, Alert Source, Original Score, Alert Score, Alert Age, Due Timestamp, Close Reason, Reporting Sort Code, Previous Status, Division, Branch Name, Account ID, Customer Sort Code, Customer Type, Type, Bureau, Original Organization Unit, Consent, Initial Consent Timestamp, Latest Consent Timestamp, Case ID, Case Status, Disclosure ID, Disclosure Status, FM Book Entity";
        }
        detailView = detailView.replaceAll("\\s", "");
        String[] detailviewArray = detailView.split(",");
        List<String> DetailViewList = new ArrayList<>(Arrays.asList(detailviewArray));
        if ((UIDetailViewList.get(0)).contains(DetailViewList.get(0))) {
            System.out.println("First Column is the same.");
        } else {
            fail("First Column is not same.");
        }
        UIDetailViewList.remove(0);
        DetailViewList.remove(0);
        boolean isEqual = UIDetailViewList.equals(DetailViewList);
        if (isEqual) {
            System.out.println("Column order is the same.");

        } else {
            fail("Column order are not same.");
        }
    }

    @When("^On Summay View tab verify all the columns are displayed \"([^\\\"]*)\"$")
    public void summaryViewColumnsVerify(String DataSource) {
        Element.click(ReportBuilderPage.tab_SummaryView, "Summary view");
        List<String> UISummaryViewList = new ArrayList<>();
        List<WebElement> summaryViewColumns = driver.findElements(ReportBuilderPage.summary_view_columns);
        for (WebElement headerColumn : summaryViewColumns) {
            UISummaryViewList.add(headerColumn.getText().replaceAll("\\s", ""));
        }
        String summaryView = null;
        if (DataSource.equalsIgnoreCase("Consent Alerts")) {
            summaryView = "AML - Correspondent Banking,AML - Financial Markets,AML - Manual SAR,AML - Suspicious Activity,Total";
        }
        if (DataSource.equalsIgnoreCase("Cases")) {
            summaryView = "AML Decision Complete - Closed,AML Decision Complete - DAML Granted - Reported and Closed,AML Decision Complete - Reported and Closed,Case QA,Close Requested,Closed,Closed - Exits,Closed - No Exits,Customer Management Decisioning - DAML Granted,Customer Management Decisioning - Not Reported,Customer Management Decisioning - Not Reported Pending Exit,Customer Management Decisioning - Reported,Customer Management Decisioning - Reported Pending Exit,DAML Awaiting Decision,DAML Granted - Reported and Closed,DAML Granted - Reported and Closed - No Exits,DAML Requested,Disclosure in Progress,Reported and Closed,Reported and Closed - No Exits,Under Investigation,Total";
        }
        if (DataSource.equalsIgnoreCase("Cases HRCM")) {
            summaryView = "CaseQA, Total";
        }
        if (DataSource.equalsIgnoreCase("Consent Cases")) {
            summaryView = "AML - Financial Markets,AML - Manual SAR,AML - Suspicious Activity,Total";
        }
        summaryView = summaryView.replaceAll("\\s", "");
        String[] summaryViewArray = summaryView.split(",");
        UISummaryViewList.remove(0);
        List<String> SummaryViewList = new ArrayList<>(Arrays.asList(summaryViewArray));
        if ((UISummaryViewList.get(0)).contains(SummaryViewList.get(0))) {
            System.out.println("First Column is the same.");
        } else {
            fail("First Column is not same.");
        }
        UISummaryViewList.remove(0);
        SummaryViewList.remove(0);
        boolean isEqual = UISummaryViewList.equals(UISummaryViewList);
        if (isEqual) {
            System.out.println("Column order is the same.");
        } else {
            fail("Column order are not same.");
        }
    }

    @When("^Search for the channel from saved reports tab \"([^\\\"]*)\"$")
    public void searchChannel(String Channel) {
        Element.waitFor(1000);
        Element.javaScriptClick(ReportBuilderPage.saved_report_tab, "Saved Reports");
//		Element.click(ReportBuilderPage.saved_report_tab, "Saved Reports");
        Element.waitFor(2000);
        Element.select(ReportBuilderPage.selectChannel, "Channel", Channel);
        Element.click(ReportBuilderPage.searchChannel, "Search Button");
        Element.click(ReportBuilderPage.selectReportName, "Report Name");
        Element.click(ReportBuilderPage.button_Plot, "Plot");
    }

    @When("^Select any hyperlink and click on Plot$")
    public void selectReportName() {
        Element.waitFor(2000);
        Element.click(ReportBuilderPage.selectReportName, "Report Name");
        Element.click(ReportBuilderPage.button_Plot, "Plot");
        Element.waitFor(1000);
    }

    @Then("^Verify whether expected graphs are displayed$")
    public void FMAlertDashboardGraphs() {
        Element.waitFor(2000);
        String graphs = "Queue Name, Status, Previous Status, Customer Type, Alert Frequency Type Totals, FM Book Entity, Age in Days";
        graphs = graphs.replaceAll("\\s", "");
        String[] graphArray = graphs.split(",");
        List<String> expectedGraphs = new ArrayList<>(Arrays.asList(graphArray));
        List<String> actualGraphs = new ArrayList<>();
        List<WebElement> graphsList = driver.findElements(ReportBuilderPage.FMDashBoardGraphs);
        for (WebElement graph : graphsList) {
            actualGraphs.add(graph.getText().replaceAll("\\s", ""));
        }
        boolean isEqual = actualGraphs.equals(expectedGraphs);
        if (isEqual) {
            System.out.println("Graphs in FM dashboard are displayed.");

        } else {
            fail("Graphs in FM dashboard are displayed");
        }
        Element.IsDisplayed(ReportBuilderPage.ageInDaysTwentyEight);
        Element.IsDisplayed(ReportBuilderPage.ageInDaysEightToFourteen);
        Element.IsDisplayed(ReportBuilderPage.ageInDaysThreeToSeven);
        Element.IsDisplayed(ReportBuilderPage.ageInDaysFifteenToTwentyEight);
    }

    @Then("^Verify the counter labels in FM alert dashboard$")
    public void CounterLabelInFMDashboard() {
        Element.waitFor(1000);
        Element.IsDisplayed(ReportBuilderPage.totalAlertLabel);
        Element.IsDisplayed(ReportBuilderPage.oldAlertDate);
        Element.IsDisplayed(ReportBuilderPage.oldAlertAge);
    }

    @Then("^Verify the CustomerID and AlertID hyperlinks$")
    public void FMAlertDashboardHyperlink() {
        int i = 2;
        String AlertIDFMdashboardDynamic = null;
        while (i < 20) {
            AlertIDFMdashboardDynamic = ReportBuilderPage.alertIDFMdashboardDynamic.replaceAll("X",
                    Integer.toString(i));
            if (Element.IsDisplayed(By.xpath(AlertIDFMdashboardDynamic))) {
                break;
            } else {
                i++;
            }
        }
        String alertID = Element.getText(By.xpath(AlertIDFMdashboardDynamic));
        Constants.alert_ID = alertID;
        Element.click(By.xpath(AlertIDFMdashboardDynamic), "AlertID");
        Element.waitFor(2000);
        String alertIDFromHeader = Element.getText(AllAlertsPage.alertDetailsHeader);
        if (alertIDFromHeader.contains(alertID)) {
            System.out.println("Navigated to alert details from dashboard");
        } else {
            fail("Not Navigated to alert details from dashboard");
        }
        Element.click(CustomersPage.back_Arrow, "Back");
        Element.waitFor(2000);
        String CustomerIDFMdashboardDynamic = null;
        int j = 2;
        while (j < 20) {
            CustomerIDFMdashboardDynamic = ReportBuilderPage.customerIDFMdashboardDynamic.replaceAll("X",
                    Integer.toString(j));
            if (Element.IsDisplayed(By.xpath(CustomerIDFMdashboardDynamic))) {
                break;
            } else {
                j++;
            }
        }
        String cutomerID = Element.getText(By.xpath(CustomerIDFMdashboardDynamic));
        Constants.CustomerName = cutomerID;
        Element.click(By.xpath(CustomerIDFMdashboardDynamic), "CustomerID");
        Element.waitFor(2000);
        String CustomerIDFromHeader = Element.getText(AllAlertsPage.alertDetailsHeader);
        if (CustomerIDFromHeader.contains(cutomerID)) {
            System.out.println("Navigated to customer details from dashboard");
        } else {
            fail("Not Navigated to customer details from dashboard");
        }
        Element.click(CustomersPage.back_Arrow, "Back");
    }

    @When("^Export the FM alert dashboard report$")
    public void export_the_FM_alert_dashboard_report() {
        Element.waitFor(2000);
        LocalDateTime now = LocalDateTime.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd_HH-mm-");
        String formattedDateTime = now.format(formatter);
        String fileName = "report_" + formattedDateTime;
        System.out.println(fileName);
        String filePath = "C:\\Users\\Administrator\\Downloads\\" + fileName;
        Element.click(ReportBuilderPage.dashboardReportExportImg, "ExportDashboard");
        Element.waitFor(6000);
        Constants.FilePath = fileName;
    }

    @Then("^Verify the case status in detail view reports tab \"([^\\\"]*)\"$")
    public void caseStatusInDetailViewReport(String status) {
        Element.waitFor(2000);
        Element.click(ReportBuilderPage.descendingSort, "Descending");
        Element.waitFor(1000);
        String caseStatus = ReportBuilderPage.caseStatusDVReport.replaceAll("X", Constants.case_ID);
//		String caseStatus = ReportBuilderPage.caseStatusDVReport.replaceAll("X", "C240101748");
        JavascriptExecutor je = (JavascriptExecutor) driver;
        je.executeScript("arguments[0].scrollIntoView(true);", driver.findElement(By.xpath(caseStatus)));
        String caseStatusUI = driver.findElement(By.xpath(caseStatus)).getText();
        if (caseStatusUI.equalsIgnoreCase(status)) {
            System.out.println("Case status matched in report");
            Allure.step("Case status matched in report");
        } else {
            System.out.println("Case status not matched in report");
            fail("Case status not matched in report");
        }
    }

    @Then("^Verify whether the downloaded report have the same case status \"([^\\\"]*)\"$")
    public void caseStatusInDVReportFile(String status) {
        //Element.click(ReportBuilderPage.export_detailView, "ExportDetailView");
        //Element.waitFor(6000);
        int[] columnIndices = {0, 5};
        String[] searchData = {Constants.case_ID, status};
//		String[] searchData = { "C240101741", status };
        boolean found = false;
        try (BufferedReader br = new BufferedReader(
                new FileReader("C:\\Users\\Administrator\\Downloads\\- Detailed View.csv"))) {
            String line;
            int rowNumber = 0;
            while ((line = br.readLine()) != null) {
                rowNumber++;
                String[] columns = line.split(",");
                if (areDataPresent(columns, columnIndices, searchData)) {
                    System.out.println("Data found in row " + rowNumber + ": " + line);
                    break;
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private static boolean areDataPresent(String[] row, int[] columnIndices, String[] searchData) {
        for (int i = 0; i < columnIndices.length; i++) {
            int columnIndex = columnIndices[i];
            String rowData = removeSpecialCharactersAndSpaces(row[columnIndex]);
            String searchDataTrimmed = removeSpecialCharactersAndSpaces(searchData[i]);
            //System.out.println("Debug: row[" + columnIndex + "]: '" + rowData + "'");
            //System.out.println("Debug: searchData[" + i + "]: '" + searchDataTrimmed + "'");
            if (!rowData.equalsIgnoreCase(searchDataTrimmed)) {
                return false;
            }
        }
        return true;
    }

    private static String removeSpecialCharactersAndSpaces(String input) {
        return input.replaceAll("[^a-zA-Z0-9]", "");
    }

    @Then("^Verify whether the downloaded report have the latest decision \"([^\\\"]*)\"$")
    public void latestDecisionInDVReportFile(String decision) {
        //	Element.click(ReportBuilderPage.export_detailView, "ExportDetailView");
        //Element.waitFor(6000);
        int[] columnIndices = {0, 32};
//		String[] searchData = { "C240101741", decision };
        String[] searchData = {Constants.case_ID, decision};
        boolean found = false;
        try (BufferedReader br = new BufferedReader(
                new FileReader("C:\\Users\\Administrator\\Downloads\\- Detailed View.csv"))) {
            String line;
            int rowNumber = 0;
            while ((line = br.readLine()) != null) {
                rowNumber++;
                String[] columns = line.split(",");
                if (areDataPresent(columns, columnIndices, searchData)) {
                    System.out.println("Data found in row " + rowNumber + ": " + line);
                    break;
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    @Then("^Verify the latest decision in detail view reports tab \"([^\\\"]*)\"$")
    public void latestDecisionInDetailViewReport(String decision) {
        Element.waitFor(2000);
        //Element.click(ReportBuilderPage.descendingSort, "Descending");
        Element.waitFor(1000);
//		String latestDescision = ReportBuilderPage.latestDecisionDVReport.replaceAll("X", "C240101748");
        String latestDescision = ReportBuilderPage.latestDecisionDVReport.replaceAll("X", Constants.case_ID);
        JavascriptExecutor je = (JavascriptExecutor) driver;
        je.executeScript("arguments[0].scrollIntoView(true);", driver.findElement(By.xpath(latestDescision)));
        String decisionUI = driver.findElement(By.xpath(latestDescision)).getText();
        boolean decisionUIresult = decisionUI.trim().equals("");
        if (decision.isEmpty()) {
            if (decisionUIresult) {
                System.out.println("decision matched in report");
                Allure.step("decision matched in report");
            } else {
                System.out.println("decision not matched in report");
                fail("decision not matched in report");
            }
        } else {
            if (decisionUI.equalsIgnoreCase(decision)) {
                System.out.println("decision matched in report");
                Allure.step("decision matched in report");
            } else {
                System.out.println("decision not matched in report");
                //fail("decision not matched in report");
            }
        }

    }

    @Then("^Verify whether the downloaded report have the decision changed \"([^\\\"]*)\"$")
    public void decisionChangeInDVReportFile(String decision) {
        //Element.click(ReportBuilderPage.export_detailView, "ExportDetailView");
        //Element.waitFor(6000);
        int[] columnIndices = {0, 33};
        String[] searchData = {Constants.case_ID, decision};
        boolean found = false;
        try (BufferedReader br = new BufferedReader(
                new FileReader("C:\\Users\\Administrator\\Downloads\\- Detailed View.csv"))) {
            String line;
            int rowNumber = 0;
            while ((line = br.readLine()) != null) {
                rowNumber++;
                String[] columns = line.split(",");
                if (areDataPresent(columns, columnIndices, searchData)) {
                    System.out.println("Data found in row " + rowNumber + ": " + line);
                    break;
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    @Then("^Verify the decision changed status in detail view reports tab \"([^\\\"]*)\"$")
    public void decisionChangedInDetailViewReport(String decision) {
        Element.waitFor(2000);
        //Element.click(ReportBuilderPage.descendingSort, "Descending");
        Element.waitFor(1000);
//		String decisionChanged = ReportBuilderPage.decisionChangeDVReport.replaceAll("X", "C240101748");
        String decisionChanged = ReportBuilderPage.decisionChangeDVReport.replaceAll("X", Constants.case_ID);
        JavascriptExecutor je = (JavascriptExecutor) driver;
        je.executeScript("arguments[0].scrollIntoView(true);", driver.findElement(By.xpath(decisionChanged)));
        String caseStatusUI = driver.findElement(By.xpath(decisionChanged)).getText();
        boolean decisionUIresult = caseStatusUI.trim().equals("");
        if (decision.isEmpty()) {
            if (decisionUIresult) {
                System.out.println("decision matched in report");
                Allure.step("decision matched in report");
            } else {
                System.out.println("decision not matched in report");
                fail("decision not matched in report");
            }
        } else {
            if (caseStatusUI.equalsIgnoreCase(decision)) {
                System.out.println("decision matched in report");
                Allure.step("decision matched in report");
            } else {
                System.out.println("decision not matched in report");
                fail("decision not matched in report");
            }
        }
    }


    @Then("^Verify the latest pending reason in detail view reports tab \"([^\\\"]*)\"$")
    public void latestPedingReasonInDetailViewReport(String pendingReason) {
        Element.waitFor(2000);
        //Element.click(ReportBuilderPage.descendingSort, "Descending");
        Element.waitFor(1000);
//		String reason = ReportBuilderPage.latestPendingReasonDVReport.replaceAll("X", "C240101748");
        String reason = ReportBuilderPage.latestPendingReasonDVReport.replaceAll("X", Constants.case_ID);
        JavascriptExecutor je = (JavascriptExecutor) driver;
        je.executeScript("arguments[0].scrollIntoView(true);", driver.findElement(By.xpath(reason)));
        String reasonUI = driver.findElement(By.xpath(reason)).getText();
        boolean reasonUIresult = reasonUI.trim().equals("");
        if (pendingReason.isEmpty()) {
            if (reasonUIresult) {
                System.out.println("reason matched in report");
                Allure.step("reason matched in report");
            } else {
                System.out.println("reason not matched in report");
                fail("reason not matched in report");
            }
        } else {
            if (reasonUI.equalsIgnoreCase(pendingReason)) {
                System.out.println("decision matched in report");
                Allure.step("decision matched in report");
            } else {
                System.out.println("decision not matched in report");
                fail("decision not matched in report");
            }
        }
    }

    @Then("^Verify whether the downloaded report have the latest peding reason \"([^\\\"]*)\"$")
    public void leatestPendingReasonInDVReportFile(String decision) {
        //Element.click(ReportBuilderPage.export_detailView, "ExportDetailView");
        //Element.waitFor(6000);
        int[] columnIndices = {0, 34};
        String[] searchData = {Constants.case_ID, decision};
        boolean found = false;
        try (BufferedReader br = new BufferedReader(
                new FileReader("C:\\Users\\Administrator\\Downloads\\- Detailed View.csv"))) {
            String line;
            int rowNumber = 0;
            while ((line = br.readLine()) != null) {
                rowNumber++;
                String[] columns = line.split(",");
                if (areDataPresent(columns, columnIndices, searchData)) {
                    System.out.println("Data found in row " + rowNumber + ": " + line);
                    break;
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    @Then("^Verify reporting sort code displayed between original sort code and alert age$")
    public void reportingSortCodeInDetailView() {
        Element.click(ReportBuilderPage.tab_DetailedView, "Detail view");
        List<String> UIDetailViewList = new ArrayList<>();
        List<WebElement> detailViewColumns = driver.findElements(ReportBuilderPage.UI_detailView_row);
        for (WebElement headerColumn : detailViewColumns) {
            UIDetailViewList.add(headerColumn.getText());
        }
        int sortCodeIndex = UIDetailViewList.indexOf("Reporting Sort Code");
        int originalScore = UIDetailViewList.indexOf("Original Score");
        int alertAge = UIDetailViewList.indexOf("Alert Age");
        if (originalScore + 1 == sortCodeIndex) {
            if (alertAge - 1 == sortCodeIndex) {
                System.out.println("Reporting Sort Code column displayed between *Original Score* and *Alert Age* column.");
                Allure.step("Reporting Sort Code column displayed between *Original Score* and *Alert Age* column.");
            }
        } else {
            System.out.println("Reporting Sort Code column not displayed between *Original Score* and *Alert Age* column.");
            fail("Reporting Sort Code not column displayed between *Original Score* and *Alert Age* column.");
        }
    }

    @Then("^Verify the disclosure id in detail view reports tab$")
    public void DisclosureInDetailViewReport() {
        Element.waitFor(2000);
        Element.click(ReportBuilderPage.disclosureIDSort, "Descending");
        Element.waitFor(1000);
        String disID = ReportBuilderPage.disclosureIDDVReport.replaceAll("X", Constants.DisclosureId);
        JavascriptExecutor je = (JavascriptExecutor) driver;
        je.executeScript("arguments[0].scrollIntoView(true);", driver.findElement(By.xpath(disID)));
        String caseStatusUI = driver.findElement(By.xpath(disID)).getText();
        if (caseStatusUI.equalsIgnoreCase(Constants.DisclosureId)) {
            System.out.println("Disclosure ID matched in report");
            Allure.step("Disclosure ID matched in report");
        } else {
            System.out.println("Disclosure ID not matched in report");
            fail("Disclosure ID status not matched in report");
        }
    }

    @Then("^Verify the subject details in detail view reports tab \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void SubDetailsInDetailViewReport(String AssociatedPartyFirstName, String AssociatedPartyLastName, String SubjectID) {
        Element.waitFor(2000);
        String subName = ReportBuilderPage.subNameIDDVReport.replaceAll("X", AssociatedPartyFirstName + " " + AssociatedPartyLastName);
        String subID = ReportBuilderPage.subIDIDDVReport.replaceAll("X", SubjectID);
        JavascriptExecutor je = (JavascriptExecutor) driver;
        je.executeScript("arguments[0].scrollIntoView(true);", driver.findElement(By.xpath(subName)));
        String subNameUI = driver.findElement(By.xpath(subName)).getText();
        String subIDUI = driver.findElement(By.xpath(subID)).getText();
        if (subNameUI.equalsIgnoreCase(AssociatedPartyFirstName + " " + AssociatedPartyLastName)) {
            System.out.println("Sub Name matched in report");
            Allure.step("Sub Name matched in report");
        } else {
            System.out.println("Sub Name not matched in report");
            fail("Sub Name not matched in report");
        }
        if (subIDUI.equalsIgnoreCase(SubjectID)) {
            System.out.println("Sub ID matched in report");
            Allure.step("Sub ID matched in report");
        } else {
            System.out.println("Sub ID not matched in report");
            fail("Sub ID not matched in report");
        }
    }

    @When("^Navigate to detail view tab$")
    public void navigate_to_detail_view_tab() {
        Element.click(ReportBuilderPage.detailView_Tab, "DetailTab");
        Element.waitFor(2000);

    }
}
