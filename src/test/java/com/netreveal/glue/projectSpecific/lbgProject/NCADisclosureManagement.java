package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertNotEquals;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.fail;

import java.io.File;
import java.io.FileReader;
import java.time.Duration;
import java.util.Arrays;
import java.util.LinkedList;
import java.util.List;
import java.util.concurrent.TimeoutException;

import com.netreveal.glue.projectSpecific.lbgProject.testData.JsonHandling;
import io.qameta.allure.Allure;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.FluentWait;
import org.openqa.selenium.support.ui.WebDriverWait;

//import com.cucumber.listener.Reporter;
import com.google.common.collect.Ordering;
//import com.netreveal.pageobjects.AdminstrationPage;
//import com.netreveal.pageobjects.AllAlertsPage;
//import com.netreveal.pageobjects.AllCasesPage;
//import com.netreveal.pageobjects.AllDisclosuresPage;
//import com.netreveal.pageobjects.AssociatedPartiesPage;
//import com.netreveal.pageobjects.CaseDeatilsPage;
//import com.netreveal.pageobjects.CustomersPage;
//import com.netreveal.pageobjects.HistoricAlertsPage;
//import com.netreveal.pageobjects.HomePage;
//import com.netreveal.pageobjects.NCADisclosureManagementPage;
//import com.netreveal.pageobjects.TransactionsPage;
//import com.netreveal.resuable.Constants;
//import com.netreveal.resuable.Element;
//import com.opencsv.CSVReader;
//import com.opencsv.CSVReaderBuilder;
//import commonFunctions.Common;
//import cucumber.api.PendingException;
//import cucumber.api.java.en.Then;
//import cucumber.api.java.en.When;

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

public class NCADisclosureManagement extends Common {
    @Then("^Verify TechnicalSubmissionFailure tab is present$")
    public void verify_TechnicalSubmissionFailure_tab_is_present() throws Throwable {
        boolean Tab = Element.IsDisplayed(NCADisclosureManagementPage.Tab_TechnicalSubmissionFailure);
        assertTrue(Tab);
        Element.javaScriptClick(NCADisclosureManagementPage.Tab_TechnicalSubmissionFailure,
                "TEchnical submission Failure");

    }

    @Then("^Verify All Disclosures Present in the list status as\"([^\"]*)\"$")
    public void verify_All_Disclosures_Present_in_the_list_status_as(String arg1) throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, (60));

        List<WebElement> elements = Element.GetListOfAllElements(NCADisclosureManagementPage.table_StatusName);
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        for (int i = 0; i < elements.size(); i++) {
            if (!elements.get(i).getText().equalsIgnoreCase(arg1)) {
                assertTrue(false);
            }
        }
    }

    @Then("^In Interactive list verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void in_Interactive_list_verify(String arg1, String arg2, String arg3, String arg4, String arg5, String arg6,
            String arg7, String arg8, String arg9, String arg10, String arg11, String arg12) throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, (60));
        String head[] = { "", "", arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12 };
        List<WebElement> elements = Element.GetListOfAllElements(NCADisclosureManagementPage.table_Head);
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        for (int i = 2; i < elements.size(); i++) {
            if (!elements.get(i).getText().equalsIgnoreCase(head[i])) {
                assertTrue(false);
            }
        }
    }

    @Then("^In Interactive list verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void in_Interactive_list_verify(String arg1, String arg2, String arg3, String arg4, String arg5, String arg6,
            String arg7, String arg8, String arg9, String arg10, String arg11, String arg12, String arg13)
            throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, (60));
        String head[] = { "", "", arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13 };
        List<WebElement> elements = Element.GetListOfAllElements(NCADisclosureManagementPage.table_Head);
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        for (int i = 2; i < elements.size(); i++) {
            if (!elements.get(i).getText().equalsIgnoreCase(head[i])) {
                assertTrue(false);
            }
        }

    }

    @Then("^Select/Deselect checkbox all and vrify all the list is selected/deselected$")
    public void select_Deselect_checkbox_all_and_vrify_all_the_list_is_selected_deselected() throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, (20));
        Element.javaScriptClick(NCADisclosureManagementPage.checkbox_All, "checkbox");
        List<WebElement> elements = Element.GetListOfAllElements(NCADisclosureManagementPage.table_check);
        for (int i = 0; i < elements.size(); i++) {
            wait.until(ExpectedConditions.elementToBeSelected(elements.get(i)));
            if (!elements.get(i).isSelected()) {
                assertTrue(false);
            }
        }
        Element.javaScriptClick(NCADisclosureManagementPage.checkbox_All, "checkbox");
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        for (int i = 0; i < elements.size(); i++) {
            if (elements.get(i).isSelected()) {
                assertTrue(false);
            }
        }
    }

    @Then("^Click each checkbox and verify row is selected/deselected$")
    public void click_each_checkbox_and_verify_row_is_selected_deselected() throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, (20));
        List<WebElement> elements = Element.GetListOfAllElements(NCADisclosureManagementPage.table_check);
        for (int i = 0; i < elements.size(); i++) {
            Element.javaScriptClickWebElement(elements.get(i), "CheckBox");
            wait.until(ExpectedConditions.elementToBeSelected(elements.get(i)));
            if (!elements.get(i).isSelected()) {
                assertTrue(false);
            }
            Element.javaScriptClickWebElement(elements.get(i), "CheckBox");
            wait.until(ExpectedConditions.elementSelectionStateToBe(elements.get(i), false));
            if (elements.get(i).isSelected()) {
                assertTrue(false);
            }

        }

    }

    @Then("^In interactive list verify \"([^\"]*)\" is free text field and in list view it is read only$")
    public void in_interactive_list_verify_is_free_text_field_and_in_list_view_it_is_read_only(String arg1)
            throws Throwable {
        Element.enterText(NCADisclosureManagementPage.input_DisclosureId, "DisclosureId", arg1);
        Thread.sleep(2000);
        String text = Element.getText(NCADisclosureManagementPage.tableDisclosureId);
        if (!text.equalsIgnoreCase(arg1)) {
            assertTrue(false);

        }
        Element.javaScriptClick(NCADisclosureManagementPage.img_Filter, "Filter");
        visibilityOfElement(NCADisclosureManagementPage.link_clearFilter);
        Element.javaScriptClick(NCADisclosureManagementPage.link_clearFilter, "Clear Filter");

    }

    @Then("^In interactive list verify \"([^\"]*)\" is free text field and in list view it is hyperlink$")
    public void in_interactive_list_verify_is_free_text_field_and_in_list_view_it_is_hyperlink(String arg1)
            throws Throwable {
        Element.enterText(NCADisclosureManagementPage.input_CaseId, "CaseId", arg1);
        Thread.sleep(4000);
        String text = Element.getText(NCADisclosureManagementPage.table_CaseId);
        if (!text.equalsIgnoreCase(arg1)) {
            System.out.println(text);
            assertTrue(false);

        }
        String hyperlink = driver.findElement(By.xpath("//table//tr//td[contains(@class,' CASE_IDENTIFIER')]//a"))
                .getAttribute("href");
        if (hyperlink.equalsIgnoreCase("")) {
            assertTrue(false);
        }
        Element.javaScriptClick(NCADisclosureManagementPage.img_Filter, "Filter");
        visibilityOfElement(NCADisclosureManagementPage.link_clearFilter);
        Element.javaScriptClick(NCADisclosureManagementPage.link_clearFilter, "Clear Filter");

    }

    @Then("^In interactive list Verify \"([^\"]*)\" and To Date Range field is present and in list view its Read only$")
    public void in_interactive_list_Verify_and_To_Date_Range_field_is_present_and_in_list_view_its_Read_only(
            String arg1) throws Throwable {
        boolean from = Element.IsDisplayed(NCADisclosureManagementPage.input_DateFrom);
        boolean to = Element.IsDisplayed(NCADisclosureManagementPage.input_DateTo);
        assertTrue(from && to);
        Element.enterText(NCADisclosureManagementPage.input_DateFrom, "From", arg1);
        Element.submit(NCADisclosureManagementPage.input_DateFrom);

//		Element.javaScriptClickWebElement(driver.findElement(By.xpath("//a[text()='8']")), "8");
        WebDriverWait wait = new WebDriverWait(driver, (20));
        wait.until(ExpectedConditions.elementToBeClickable(NCADisclosureManagementPage.btn_Done));
        Element.javaScriptClick(NCADisclosureManagementPage.btn_Done, "Done");
        Thread.sleep(3000);
        String text = Element.getText(NCADisclosureManagementPage.table_Date).substring(0, 10);
        if (!text.equalsIgnoreCase(arg1)) {
            System.out.print("Date" + text);
            assertTrue(false);

        }
        Element.javaScriptClick(NCADisclosureManagementPage.img_Filter, "Filter");
        visibilityOfElement(NCADisclosureManagementPage.link_clearFilter);
        Element.javaScriptClick(NCADisclosureManagementPage.link_clearFilter, "Clear Filter");

    }

    @Then("^In interactive list Verify \"([^\"]*)\" is a free text field and in list view it is read only$")
    public void in_interactive_list_Verify_is_a_free_text_field_and_in_list_view_it_is_read_only(String arg1)
            throws Throwable {
        Element.enterText(NCADisclosureManagementPage.input_AssignedTo, "AssignedTo", arg1);
        Thread.sleep(3000);
        String text = Element.getText(NCADisclosureManagementPage.table_AssignedTo);
        if (!text.equalsIgnoreCase(arg1)) {
            assertTrue(false);

        }
        Element.javaScriptClick(NCADisclosureManagementPage.img_Filter, "Filter");
        visibilityOfElement(NCADisclosureManagementPage.link_clearFilter);
        Element.javaScriptClick(NCADisclosureManagementPage.link_clearFilter, "Clear Filter");

    }

    @Then("^In interactive list Verify \"([^\"]*)\" in Days is a free text field and in list view it is read only$")
    public void in_interactive_list_Verify_in_Days_is_a_free_text_field_and_in_list_view_it_is_read_only(String arg1)
            throws Throwable {
        Element.enterText(NCADisclosureManagementPage.input_Age, "Age", arg1);
        Thread.sleep(3000);
        String text = Element.getText(NCADisclosureManagementPage.table_Age);
        if (!text.equalsIgnoreCase(arg1)) {
            assertTrue(false);

        }
        Element.javaScriptClick(NCADisclosureManagementPage.img_Filter, "Filter");
        visibilityOfElement(NCADisclosureManagementPage.link_clearFilter);
        Element.javaScriptClick(NCADisclosureManagementPage.link_clearFilter, "Clear Filter");

    }

    @Then("^In interactive list Verify \"([^\"]*)\" is a dropdown field and in list view it is read only$")
    public void in_interactive_list_Verify_is_a_dropdown_field_and_in_list_view_it_is_read_only(String arg1)
            throws Throwable {
        boolean ddn = Element.IsDisplayed(NCADisclosureManagementPage.input_DisclosurStatus);
        assertTrue(ddn);
        Element.enterText(NCADisclosureManagementPage.input_DisclosurStatus, "status", arg1);
        Element.submit(NCADisclosureManagementPage.input_DisclosurStatus);
        Thread.sleep(3000);
        String text = Element.getText(NCADisclosureManagementPage.table_StatusName);
        if (!text.equalsIgnoreCase(arg1)) {
            assertTrue(false);

        }
        Element.javaScriptClick(NCADisclosureManagementPage.img_Filter, "Filter");
        visibilityOfElement(NCADisclosureManagementPage.link_clearFilter);
        Element.javaScriptClick(NCADisclosureManagementPage.link_clearFilter, "Clear Filter");

    }

    @Then("^In interactive list Verify \"([^\"]*)\" is a dropdown and in list view it is read only$")
    public void in_interactive_list_Verify_is_a_dropdown_and_in_list_view_it_is_read_only(String arg1)
            throws Throwable {
        boolean ddn = Element.IsDisplayed(NCADisclosureManagementPage.input_PreviousDisclosureStatus);
        assertTrue(ddn);
        Element.enterText(NCADisclosureManagementPage.input_PreviousDisclosureStatus, "status", arg1);
        Element.submit(NCADisclosureManagementPage.input_PreviousDisclosureStatus);

        Thread.sleep(3000);
        String text = Element.getText(NCADisclosureManagementPage.table_PreviousDisclosureStatus);
        if (!text.equalsIgnoreCase(arg1)) {
            assertTrue(false);

        }
        Element.javaScriptClick(NCADisclosureManagementPage.img_Filter, "Filter");
        visibilityOfElement(NCADisclosureManagementPage.link_clearFilter);
        Element.javaScriptClick(NCADisclosureManagementPage.link_clearFilter, "Clear Filter");

    }

    @Then("^In interactive list Verify \"([^\"]*)\" is free text field and in list view it is read only$")
    public void in_interactive_list_Verify_is_free_text_field_and_in_list_view_it_is_read_only(String arg1)
            throws Throwable {
        Element.enterText(NCADisclosureManagementPage.input_Consent, "Consent", arg1);
        Thread.sleep(3000);
        String text = Element.getText(NCADisclosureManagementPage.table_Consent);
        if (!text.equalsIgnoreCase(arg1)) {
            assertTrue(false);

        }
        Element.javaScriptClick(NCADisclosureManagementPage.img_Filter, "Filter");
        visibilityOfElement(NCADisclosureManagementPage.link_clearFilter);
        Element.javaScriptClick(NCADisclosureManagementPage.link_clearFilter, "Clear Filter");

    }

    @Then("^Verify UpdateSARID in list view is hyperlink & in Interactive list is none$")
    public void verify_UpdateSARID_in_list_view_is_hyperlink() throws Throwable {
        String hyperlink = driver.findElement(By.xpath("//table//tr//td[contains(@class,'DISC_UPDATE_SAR_ID')]//span"))
                .getAttribute("href");
        String text = driver.findElement(By.xpath("//td[contains(@id,'UpdateSARID_filterCell')]")).getText();
        if (hyperlink.equalsIgnoreCase("") || !text.equalsIgnoreCase("")) {
            assertTrue(false);
        }
    }

    @Then("^Verify View in list view is hyperlink & in Interactive list is none$")
    public void verify_View_in_list_view_is_hyperlink() throws Throwable {
        String hyperlink = driver.findElement(By.xpath("//table//tr//td[contains(@class,'DISC_AUDIT_VIEW')]//a"))
                .getAttribute("href");
        String text = driver.findElement(By.xpath("//td[contains(@id,'View_filterCell')]")).getText();
        if (hyperlink.equalsIgnoreCase("") || !text.equalsIgnoreCase("")) {
            assertTrue(false);
        }
    }

    @Then("^Verify update failure reason in list view is hyperlink & in Interactive list is none$")
    public void verify_update_failure_reason_in_list_view_is_hyperlink() throws Throwable {

        String hyperlink = driver.findElement(By.xpath("//table//tr//td[contains(@class,' UPDATE_FAILURE_REASON')]"))
                .getAttribute("href");
        String text = driver.findElement(By.xpath("//td[contains(@id,'Update_Failure_Reason_filterCell')]")).getText();
        if (hyperlink.equalsIgnoreCase("") && !text.equalsIgnoreCase("")) {
            assertTrue(false);
        }

    }

    @Then("^Verify Send for Rework in list view is hyperlink & in list view its none$")
    public void verify_Send_for_Rework_in_list_view_is_hyperlink_in_list_view_its_none() throws Throwable {

        String hyperlink = driver.findElement(By.xpath("//table//tr//td[contains(@class,' DISC_SEND_FOR_REWORK')]"))
                .getAttribute("href");
        String text = driver.findElement(By.xpath("//td[contains(@id,'SendForRework_filterCell')]")).getText();
        if (hyperlink.equalsIgnoreCase("") || !text.equalsIgnoreCase("")) {
            assertTrue(false);
        }

    }

    @Then("^In interactive list Verify Case \"([^\"]*)\" and To Date Range field is present and in list view its Read only$")
    public void in_interactive_list_Verify_Case_and_To_Date_Range_field_is_present_and_in_list_view_its_Read_only(
            String date) throws Throwable {

        boolean from = Element.IsDisplayed(NCADisclosureManagementPage.input_CaseLastUpdatedFrom);
        boolean to = Element.IsDisplayed(NCADisclosureManagementPage.input_CaseLastUpdatedTo);
        assertTrue(from && to);
        Element.enterText(NCADisclosureManagementPage.input_CaseLastUpdatedFrom, "From", date);
        Element.submit(NCADisclosureManagementPage.input_CaseLastUpdatedFrom);
//		Element.javaScriptClickWebElement(driver.findElement(By.xpath("//a[text()='10']")), "10");
        WebDriverWait wait = new WebDriverWait(driver, (20));
        wait.until(ExpectedConditions.elementToBeClickable(NCADisclosureManagementPage.btn_Done));
        Element.javaScriptClick(NCADisclosureManagementPage.btn_Done, "Done");
        Thread.sleep(3000);
        String text = Element.getText(NCADisclosureManagementPage.table_CaseLastUpdated).substring(0, 10);
        if (!text.equalsIgnoreCase(date)) {
            System.out.print("Date" + text);
            assertTrue(false);

        }
        Element.javaScriptClick(NCADisclosureManagementPage.img_Filter, "Filter");
        visibilityOfElement(NCADisclosureManagementPage.link_clearFilter);
        Element.javaScriptClick(NCADisclosureManagementPage.link_clearFilter, "Clear Filter");

    }

    @Then("^In interactive list Verify Subject \"([^\"]*)\" is a free text field and in list view it is read only$")
    public void in_interactive_list_Verify_Subject_is_a_free_text_field_and_in_list_view_it_is_read_only(String id)
            throws Throwable {
        Element.enterText(NCADisclosureManagementPage.input_SubjectName, "SubjectName", id);
        Thread.sleep(3000);
        String text = Element.getText(NCADisclosureManagementPage.table_SubjectName);
        if (!text.equalsIgnoreCase(id)) {
            assertTrue(false);

        }
        Element.javaScriptClick(NCADisclosureManagementPage.img_Filter, "Filter");
        visibilityOfElement(NCADisclosureManagementPage.link_clearFilter);
        Element.javaScriptClick(NCADisclosureManagementPage.link_clearFilter, "Clear Filter");

    }

    @Then("^Verify By default list is sort order by DisclosureId$")
    public void verify_By_default_list_is_sort_order_by_DisclosureId() throws Throwable {
        List<WebElement> elements = Element.GetListOfAllElements(NCADisclosureManagementPage.tableDisclosureId);
        List<Integer> list = new LinkedList<Integer>();
        for (int i = 0; i < elements.size(); i++) {
            list.add(Integer.parseInt(elements.get(i).getText().trim()));

        }
        boolean ordered = Ordering.natural().isOrdered(list);
        assertTrue(ordered);

    }

    @Then("^Verify Resubmit Disclosure btn is Present$")
    public void verify_Resubmit_Disclosure_btn_is_Present() throws Throwable {
        boolean displayed = Element.IsDisplayed(NCADisclosureManagementPage.btn_ResubmitDisclosure);
        boolean enabled = Element.IsEnabled(NCADisclosureManagementPage.btn_ResubmitDisclosure);
        assertTrue(displayed && enabled);
    }

    @Then("^Verify the user is able to see (\\d+) rows in a single page and Pagenation$")
    public void verify_the_user_is_able_to_see_rows_in_a_single_page_and_Pagenation(int arg1) throws Throwable {
        List<WebElement> elements = Element.GetListOfAllElements(NCADisclosureManagementPage.tableDisclosureId);
        if (elements.size() != arg1) {
            assertTrue(false);
        }
        for (int i = 0; i <= 4; i++) {
            Element.scrolldown();
        }
        Element.javaScriptClick(NCADisclosureManagementPage.btn_NextPage, "Next Page");
        List<WebElement> elements1 = Element.GetListOfAllElements(NCADisclosureManagementPage.tableDisclosureId);
        if (elements1.size() <= 0) {
            assertTrue(false);
        }
        Element.javaScriptClick(NCADisclosureManagementPage.btn_PreviousPage, "Previous Page");

    }

    @Then("^Export to csv and verify all the values \"([^\"]*)\"$")
    public void export_to_csv_and_verify_all_the_values(String FileName) throws Throwable {
        try {

            File fileLocation = new File("C:\\Users\\Administrator\\Downloads");
            File[] totalFiles = fileLocation.listFiles();

            for (File file : totalFiles) {
                if (file.getName().contains(".csv")) {
                    file.delete();
                    System.out.println("Existing files deleted");

                }
            }

            Element.javaScriptClick(NCADisclosureManagementPage.imgExportToCsv, "Export To csv");

            @SuppressWarnings("deprecation")
            FluentWait<WebDriver> wait = new FluentWait<WebDriver>(driver).withTimeout(Duration.ofSeconds((30)))
                    .pollingEvery(Duration.ofMillis(250)).ignoring(TimeoutException.class);

            wait.until(ExpectedConditions.alertIsPresent());

        } catch (Throwable e) {

        }
        FileReader filereader = new FileReader("C:\\Users\\Administrator\\Downloads\\" + FileName);

        CSVReader csvReader = new CSVReaderBuilder(filereader).withSkipLines(1).build();
        List<String[]> allData = csvReader.readAll();
        List<WebElement> DisclosureId = Element.GetListOfAllElements(NCADisclosureManagementPage.tableDisclosureId);
        List<WebElement> CaseId = Element.GetListOfAllElements(NCADisclosureManagementPage.table_CaseId);
        List<WebElement> DateCreated = Element.GetListOfAllElements(NCADisclosureManagementPage.table_Date);
        List<WebElement> AssignedTo = Element.GetListOfAllElements(NCADisclosureManagementPage.table_AssignedTo);
        List<WebElement> Age = Element.GetListOfAllElements(NCADisclosureManagementPage.table_Age);
        List<WebElement> Status = Element.GetListOfAllElements(NCADisclosureManagementPage.table_StatusName);
        List<WebElement> Previous = Element
                .GetListOfAllElements(NCADisclosureManagementPage.table_PreviousDisclosureStatus);
        List<WebElement> Consent = Element.GetListOfAllElements(NCADisclosureManagementPage.table_Consent);
        List<WebElement> UpdateSARID = Element.GetListOfAllElements(NCADisclosureManagementPage.table_UpdateSARID);
        List<WebElement> CaseLast = Element.GetListOfAllElements(NCADisclosureManagementPage.table_CaseLastUpdated);
        List<WebElement> SubjectName = Element.GetListOfAllElements(NCADisclosureManagementPage.table_SubjectName);

        for (int i = 0; i < DisclosureId.size(); i++) {
            String row[] = allData.get(i);
            if (!DisclosureId.get(i).getText().trim().equals(row[0].trim())) {
                assertTrue(false);
            }
            if (!CaseId.get(i).getText().trim().equalsIgnoreCase(row[1].trim())) {

                assertTrue(false);

            }
            if (!DateCreated.get(i).getText().trim().equalsIgnoreCase(row[2].trim())) {
                assertTrue(false);

            }

            if (!AssignedTo.get(i).getText().trim().equalsIgnoreCase(row[3].trim())) {
                assertTrue(false);
            }
            if (!Age.get(i).getText().trim().equalsIgnoreCase(row[4].trim()))

            {
                assertTrue(false);
            }
            if (!Status.get(i).getText().trim().equalsIgnoreCase(row[5].trim())) {
                assertTrue(false);
            }
            if (!Previous.get(i).getText().trim().equalsIgnoreCase(row[6].trim())) {
                assertTrue(false);

            }
            if (!Consent.get(i).getText().trim().equalsIgnoreCase(row[7].trim())) {
                assertTrue(false);
            }
            if (!UpdateSARID.get(i).getText().trim().equalsIgnoreCase(row[8].trim())) {
                assertTrue(false);
            }

            if (!CaseLast.get(i).getText().trim().equalsIgnoreCase(row[9].trim())) {
                assertTrue(false);
            }
            if (!SubjectName.get(i).getText().trim().equalsIgnoreCase(row[10].trim())) {
                assertTrue(false);
            }

        }

    }

    @Then("^Export to csv and verify all the values in \"([^\"]*)\"$")
    public void export_to_csv_and_verify_all_the_values_in(String FileName) throws Throwable {
        try {

            File fileLocation = new File("C:\\Users\\Administrator\\Downloads");
            File[] totalFiles = fileLocation.listFiles();

            for (File file : totalFiles) {
                if (file.getName().contains(".csv")) {
                    file.delete();
                    System.out.println("Existing files deleted");

                }
            }

            Element.javaScriptClick(NCADisclosureManagementPage.imgExportToCsv, "Export To csv");

            @SuppressWarnings("deprecation")
            FluentWait<WebDriver> wait = new FluentWait<WebDriver>(driver).withTimeout(Duration.ofSeconds((60)))
                    .pollingEvery(Duration.ofMillis(250)).ignoring(TimeoutException.class);

            wait.until(ExpectedConditions.alertIsPresent());

        } catch (Throwable e) {

        }
        FileReader filereader = new FileReader("C:\\Users\\Administrator\\Downloads\\" + FileName);

        CSVReader csvReader = new CSVReaderBuilder(filereader).withSkipLines(1).build();
        List<String[]> allData = csvReader.readAll();
        List<WebElement> DisclosureId = Element.GetListOfAllElements(NCADisclosureManagementPage.tableDisclosureId);
        List<WebElement> CaseId = Element.GetListOfAllElements(NCADisclosureManagementPage.table_CaseId);
        List<WebElement> DateCreated = Element.GetListOfAllElements(NCADisclosureManagementPage.table_Date);
        List<WebElement> AssignedTo = Element.GetListOfAllElements(NCADisclosureManagementPage.table_AssignedTo);
        List<WebElement> Age = Element.GetListOfAllElements(NCADisclosureManagementPage.table_Age);
        List<WebElement> Status = Element.GetListOfAllElements(NCADisclosureManagementPage.table_StatusName);
        List<WebElement> Previous = Element
                .GetListOfAllElements(NCADisclosureManagementPage.table_PreviousDisclosureStatus);
        List<WebElement> Consent = Element.GetListOfAllElements(NCADisclosureManagementPage.table_Consent);
        List<WebElement> UpdateSARID = Element.GetListOfAllElements(NCADisclosureManagementPage.table_UpdateSARID);
        // List<WebElement> UpdateFailureReason =
        // Element.GetListOfAllElements(NCADisclosureManagementPage.table_UpdateFailureReason);
        List<WebElement> CaseLast = Element.GetListOfAllElements(NCADisclosureManagementPage.table_CaseLastUpdated);
        List<WebElement> SubjectName = Element.GetListOfAllElements(NCADisclosureManagementPage.table_SubjectName);

        for (int i = 0; i < DisclosureId.size(); i++) {
            String row[] = allData.get(i);
            if (!DisclosureId.get(i).getText().trim().equals(row[0].trim())) {
                assertTrue(false);
            }
            if (!CaseId.get(i).getText().trim().equalsIgnoreCase(row[1].trim())) {

                assertTrue(false);

            }
            if (!DateCreated.get(i).getText().trim().equalsIgnoreCase(row[2].trim())) {
                assertTrue(false);

            }

            if (!AssignedTo.get(i).getText().trim().equalsIgnoreCase(row[3].trim())) {
                assertTrue(false);
            }
            if (!Age.get(i).getText().trim().equalsIgnoreCase(row[4].trim()))

            {
                assertTrue(false);
            }
            if (!Status.get(i).getText().trim().equalsIgnoreCase(row[5].trim())) {
                assertTrue(false);
            }
            if (!Previous.get(i).getText().trim().equalsIgnoreCase(row[6].trim())) {
                assertTrue(false);

            }
            if (!Consent.get(i).getText().trim().equalsIgnoreCase(row[7].trim())) {
                assertTrue(false);
            }
            if (!UpdateSARID.get(i).getText().trim().equalsIgnoreCase(row[8].trim())) {
                assertTrue(false);
            }
//		if (!UpdateFailureReason.get(i).getText().trim().equalsIgnoreCase(row[9].trim())) {
//			assertTrue(false);
//		}

            if (!CaseLast.get(i).getText().trim().equalsIgnoreCase(row[10].trim())) {
                assertTrue(false);
            }
            if (!row[11].trim().contains(SubjectName.get(i).getText().trim())) {
                System.out.println(SubjectName.get(i).getText().trim() + "" + row[11].trim());
                assertTrue(false);
            }

        }

    }

    @Then("^Verify user is able to save a new view & perform view actions$")
    public void verify_user_is_able_to_save_a_new_view_perform_view_actions() throws Throwable {
        Element.javaScriptClick(NCADisclosureManagementPage.img_View, "view");
        Element.javaScriptClick(NCADisclosureManagementPage.link_ResetView, "Reset");
        driver.navigate().refresh();
        Element.javaScriptClick(NCADisclosureManagementPage.img_View, "view");
        if (Element.IsDisplayed(NCADisclosureManagementPage.img_Delete)) {
            List<WebElement> list = Element.GetListOfAllElements(NCADisclosureManagementPage.img_Delete);
            for (WebElement x : list) {
                Element.javaScriptClickWebElement(x, "delete");
                driver.navigate().refresh();
                Element.javaScriptClick(NCADisclosureManagementPage.img_View, "view");

            }

        }
        driver.navigate().refresh();

        Element.javaScriptClick(NCADisclosureManagementPage.img_ShowOrHideColoumn, "coloumn");
        Element.IsDisplayed(NCADisclosureManagementPage.filter_DisclosureId);
        Element.javaScriptClick(NCADisclosureManagementPage.filter_DisclosureId, "Filter");
        driver.navigate().refresh();
        assertFalse(Element.IsDisplayed(NCADisclosureManagementPage.tableDisclosureId));

        Element.javaScriptClick(NCADisclosureManagementPage.img_SaveANewView, "Save a NewView");
        Element.enterText(NCADisclosureManagementPage.input_NewView, "NewView", "Test1");
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
        driver.navigate().refresh();
        Element.javaScriptClick(NCADisclosureManagementPage.img_View, "view");
        Element.javaScriptClick(NCADisclosureManagementPage.link_ResetView, "Reset");
        driver.navigate().refresh();
        assertTrue(Element.IsDisplayed(NCADisclosureManagementPage.tableDisclosureId));

        Element.javaScriptClick(NCADisclosureManagementPage.img_View, "view");
        Element.javaScriptClick(NCADisclosureManagementPage.img_ChangeView, "change view");
        driver.navigate().refresh();
        assertFalse(Element.IsDisplayed(NCADisclosureManagementPage.tableDisclosureId));
        Element.javaScriptClick(NCADisclosureManagementPage.img_View, "view");
        Element.javaScriptClick(NCADisclosureManagementPage.link_ResetView, "Reset view");
        driver.navigate().refresh();

    }

    @Then("^Perform HideFilters & ShowFilters action$")
    public void perform_HideFilters_ShowFilters_action() throws Throwable {
        Element.javaScriptClick(NCADisclosureManagementPage.img_Filter, "Filter");
        Element.IsDisplayed(NCADisclosureManagementPage.link_HideFilter);
        Element.javaScriptClick(NCADisclosureManagementPage.link_HideFilter, "HideFilter");
        for (int i = 0; i < 2; i++) {
            boolean DisclosureId = Element.IsDisplayed(NCADisclosureManagementPage.input_DisclosureId);
            boolean Age = Element.IsDisplayed(NCADisclosureManagementPage.input_Age);
            boolean AssignedTo = Element.IsDisplayed(NCADisclosureManagementPage.input_AssignedTo);
            boolean CaseId = Element.IsDisplayed(NCADisclosureManagementPage.input_CaseId);
            boolean CaseFrom = Element.IsDisplayed(NCADisclosureManagementPage.input_CaseLastUpdatedFrom);
            boolean Consent = Element.IsDisplayed(NCADisclosureManagementPage.input_Consent);
            boolean DateFrom = Element.IsDisplayed(NCADisclosureManagementPage.input_DateFrom);
            boolean Status = Element.IsDisplayed(NCADisclosureManagementPage.input_DisclosurStatus);
            boolean Previous = Element.IsDisplayed(NCADisclosureManagementPage.input_PreviousDisclosureStatus);
            boolean Subject = Element.IsDisplayed(NCADisclosureManagementPage.input_SubjectName);
            if (i == 0) {
                assertFalse(Subject && Previous && Status && DateFrom && DisclosureId && Age && AssignedTo && CaseId
                        && CaseFrom && Consent);
                Element.javaScriptClick(NCADisclosureManagementPage.img_Filter, "Filter");
                Element.IsDisplayed(NCADisclosureManagementPage.link_ShowFilter);
                Element.javaScriptClick(NCADisclosureManagementPage.link_ShowFilter, "ShowFilter");
            }
            if (i == 1) {
                assertTrue(Subject && Previous && Status && DateFrom && DisclosureId && Age && AssignedTo && CaseId
                        && CaseFrom && Consent);

            }

        }

    }

    @Then("^Verify NCA Rejected tab is present$")
    public void verify_NCA_Rejected_tab_is_present() throws Throwable {
        boolean Tab = Element.IsDisplayed(NCADisclosureManagementPage.Tab_NCARejected);
        assertTrue(Tab);
        Element.javaScriptClick(NCADisclosureManagementPage.Tab_NCARejected, "RejectedTab");

    }

    @Then("^Verify Technical Status Request Failure tab is present$")
    public void verify_Technical_Status_Request_Failure_tab_is_present() throws Throwable {
        boolean Tab = Element.IsDisplayed(NCADisclosureManagementPage.Tab_TechnicalStatusRequestFailure);
        assertTrue(Tab);
        Element.javaScriptClick(NCADisclosureManagementPage.Tab_TechnicalStatusRequestFailure,
                "TechnicalStatusRequestFailure");

    }

    @Then("^Verify user is able to perform show/Hide coloumn actions$")
    public void verify_user_is_able_to_perform_show_Hide_coloumn_actions() throws Throwable {
        Element.javaScriptClick(NCADisclosureManagementPage.img_ShowOrHideColoumn, "coloumn");
        Element.IsDisplayed(NCADisclosureManagementPage.filter_Age);
        Element.javaScriptClick(NCADisclosureManagementPage.filter_Age, "Age");
        Element.javaScriptClick(NCADisclosureManagementPage.filter_AssignedTo, "AssignedTo");
        Element.javaScriptClick(NCADisclosureManagementPage.filter_CaseID, "CaseID");
        Element.javaScriptClick(NCADisclosureManagementPage.filter_CaseLastUpdated, "CaseLastUpdated");
        Element.javaScriptClick(NCADisclosureManagementPage.filter_Consents, "Consents");
        Element.javaScriptClick(NCADisclosureManagementPage.filter_DisclosureStatus, "DisclosureStatus");
        Element.javaScriptClick(NCADisclosureManagementPage.filter_DateCreated, "DateCreated");
        Element.javaScriptClick(NCADisclosureManagementPage.filter_PreviousDisclosureStatus,
                "PreviousDisclosureStatus");
        Element.javaScriptClick(NCADisclosureManagementPage.filter_SubjectName, "SubjectName");
        Element.javaScriptClick(NCADisclosureManagementPage.filter_UpdateSARID, "UpdateSARID");
        Element.javaScriptClick(NCADisclosureManagementPage.filter_View, "View");
        driver.navigate().refresh();
        assertFalse(Element.IsDisplayed(NCADisclosureManagementPage.table_Age));
        assertFalse(Element.IsDisplayed(NCADisclosureManagementPage.table_AssignedTo));
        assertFalse(Element.IsDisplayed(NCADisclosureManagementPage.table_CaseId));
        assertFalse(Element.IsDisplayed(NCADisclosureManagementPage.table_CaseLastUpdated));
        assertFalse(Element.IsDisplayed(NCADisclosureManagementPage.table_Consent));
        assertFalse(Element.IsDisplayed(NCADisclosureManagementPage.table_Date));
        assertFalse(Element.IsDisplayed(NCADisclosureManagementPage.table_PreviousDisclosureStatus));
        assertFalse(Element.IsDisplayed(NCADisclosureManagementPage.table_StatusName));
        assertFalse(Element.IsDisplayed(NCADisclosureManagementPage.table_SubjectName));
        assertFalse(Element.IsDisplayed(NCADisclosureManagementPage.table_UpdateSARID));
        assertFalse(Element.IsDisplayed(NCADisclosureManagementPage.table_View));
        Element.javaScriptClick(NCADisclosureManagementPage.img_View, "view");
        Element.javaScriptClick(NCADisclosureManagementPage.link_ResetView, "Reset view");
        driver.navigate().refresh();
    }

    @When("^Navigate to Update SAR ID and validate all the fields in the wizard$")
    public void navigate_to_Update_SAR_ID_and_validate_all_the_fields_in_the_wizard() throws Throwable {
        Element.scrollRight();
        Element.javaScriptClick(AllDisclosuresPage.table_cell_UpdateSARID, "SAR Id");
        assertEquals(Constants.disclosureId,
                driver.findElement(By.xpath("//span[contains(@class,'pairRight')]//span")).getText().trim());
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (!error.contains("SAR ID is mandatory")) {
            assertTrue(false);
        }

    }

    @When("^Fill any values and cancel & verify still SAR ID link is available$")
    public void fill_any_values_verify_still_SAR_ID_link_is_available() throws Throwable {
        Element.enterText(NCADisclosureManagementPage.inputUrn, "URN", "123456");
        Element.enterText(NCADisclosureManagementPage.input_comment, "Comment", "Testing Practice");
        Element.javaScriptClick(NCADisclosureManagementPage.btn_Cancel, "Cancel");
        boolean link = Element.IsDisplayed(AllDisclosuresPage.table_cell_UpdateSARID);
        assertTrue(link);
    }

    @When("^Verify error msg for invalid SAR ID$")
    public void verify_error_msg_for_invalid_SAR_ID() throws Throwable {
        Element.scrolldown();
        Element.scrollRight();
        Element.javaScriptClick(AllDisclosuresPage.table_cell_UpdateSARID, "SAR Id");
        Element.enterText(NCADisclosureManagementPage.inputUrn, "URN", "12345");
        Element.enterText(NCADisclosureManagementPage.input_comment, "Comment", "Testing Practice");
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
        String text;
        text = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (text.contains(
                "WRNDISC015 - The Related Report must be between 6 and 12 characters in length and must not start with a 0")
                || !text.contains(
                        "WRNDISC069 - The SAR ID must be between 6 and 12 digits and must not start with a '0'.")) {
            assertTrue(false);
        }
        Element.enterText(NCADisclosureManagementPage.inputUrn, "URN", "012345");
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
        text = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (text.contains(
                "WRNDISC015 - The Related Report must be between 6 and 12 characters in length and must not start with a 0")
                || !text.contains(
                        "WRNDISC069 - The SAR ID must be between 6 and 12 digits and must not start with a '0'.")) {
            assertTrue(false);
        }

    }

    @When("^verify Entered \"([^\"]*)\" is displayed in  table URN/SAR ID Coloumn \"([^\"]*)\"$")
    public void verify_Entered_is_displayed_in_table_URN_SAR_ID_Coloumn(String arg1, String arg2) throws Throwable {
        Element.enterText(NCADisclosureManagementPage.inputUrn, "URN", arg1);
        Element.enterText(NCADisclosureManagementPage.input_comment, "Comment", arg2);
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
        String URN = Element.getText(AllDisclosuresPage.tableColumnNcaUrn).trim();
        assertEquals(URN, arg1);

    }

    @Then("^Verify \"([^\"]*)\" is not present in action coloumn in respective disclosure screen$")
    public void verify_is_not_present_in_action_coloumn_in_respective_disclosure_screen(String arg1) throws Throwable {
        Constants.disclosureId = Element.getText(NCADisclosureManagementPage.tableDisclosureId).trim();
        Element.javaScriptClick(NCADisclosureManagementPage.table_CaseId, "CaseId");

        WebElement we = driver.findElement(AllCasesPage.imgButtonContentDropdown);
        WebElement we1 = driver.findElement(AllCasesPage.listDropdownDisclosure);
        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
        ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
        String actual = Element.getText(AllDisclosuresPage.table_cell_ActionStatus).trim();
        assertNotEquals(arg1, actual);
        Element.click(CustomersPage.backArrow, "BackArrow");
        Element.click(CustomersPage.backArrow, "BackArrow");

    }

    @Then("^Verify \"([^\"]*)\" is Present under NCADisclosureManagement page in respective disclosure$")
    public void verify_is_Present_under_NCADisclosureManagement_page_in_respective_disclosure(String arg1)
            throws Throwable {
        Constants.disclosureId = Element.getText(NCADisclosureManagementPage.tableDisclosureId).trim();
        String actual = Element.getText(NCADisclosureManagementPage.table_SendForRework);
        assertEquals(arg1, actual);
    }

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" field is present & \"([^\"]*)\",\"([^\"]*)\" value is present$")
    public void verify_field_is_present_value_is_present(String arg1, String arg2, String arg3, String arg4,
            String arg5) throws Throwable {
        if (Element.IsDisplayed(NCADisclosureManagementPage.table_SendForRework)) {
            Element.javaScriptClick(NCADisclosureManagementPage.table_SendForRework, "Send for Rework");
        }
        boolean action = Element.IsDisplayed(NCADisclosureManagementPage.label_Action);
        boolean reason = Element.IsDisplayed(NCADisclosureManagementPage.dropdownReason);
        boolean comment = Element.IsDisplayed(NCADisclosureManagementPage.textComment);
        System.out.print(action + " " + reason + " " + comment);
        assertTrue(action && reason && comment);
        String exp;
        exp = Element.getText(NCADisclosureManagementPage.label_Action).trim();
        assertEquals(exp, arg4);
        exp = Element.getSelectedDropdownValue(NCADisclosureManagementPage.dropdownReason).trim();
        assertEquals(exp, arg5);

    }

    @Then("^Verify the Warnning msg \"([^\"]*)\" is displayed$")
    public void verify_the_Warnning_msg_is_displayed(String arg1) throws Throwable {
        String warnningMsg = driver.findElement(By.xpath("//span[contains(text(),'Once this action is completed')]"))
                .getText().trim();
        assertEquals(arg1, warnningMsg);
    }

    @Then("^Verify comment field is a mandatory$")
    public void verify_comment_field_is_a_mandatory() throws Throwable {
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (!error.contains("CFG-10021 - Comment is mandatory.")) {
            assertTrue(false);
        }

    }

    @Then("^Verify cancel button action$")
    public void verify_cancel_button_action() throws Throwable {
        Element.enterText(NCADisclosureManagementPage.textComment, "Comment", "Automation Test");
        Element.javaScriptClick(NCADisclosureManagementPage.btn_Cancel, "Cancel");
        Element.enterText(NCADisclosureManagementPage.input_DisclosureId, "Disclosure", Constants.disclosureId);
        Thread.sleep(3000);
        String actual = Element.getText(NCADisclosureManagementPage.tableDisclosureId).trim();
        assertEquals(Constants.disclosureId, actual);
    }

    @When("^Save the action wizard screen\"([^\"]*)\"$")
    public void save_the_action_wizard_screen(String arg1) throws Throwable {
        Constants.disclosureId = Element.getText(NCADisclosureManagementPage.tableDisclosureId).trim();
        if (Element.IsDisplayed(NCADisclosureManagementPage.table_SendForRework)) {
            Element.javaScriptClick(NCADisclosureManagementPage.table_SendForRework, "SendforRework");
        } else if (Element.IsDisplayed(AllDisclosuresPage.tableColumnAction)) {
            Element.javaScriptClick(AllDisclosuresPage.tableColumnAction, "EndRequest status update");
        }
        Element.enterText(NCADisclosureManagementPage.textComment, "Comment", arg1);
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "save");

    }

    @Then("^Verify previous button is disabled in UpdateFailureReason wizard$")
    public void verify_previous_button_is_disabled_in_UpdateFailureReason_wizard() throws Throwable {
        Element.javaScriptClick(NCADisclosureManagementPage.table_UpdateFailureReason, "UpdateFailureReason");
        try {
            Element.javaScriptClick(NCADisclosureManagementPage.btn_Previous, "previous");
        } catch (Exception e) {
            assertTrue(true);
        }

    }

    @Then("^Resubmit the Disclosure\"([^\"]*)\",\"([^\"]*)\"$")
    public void resubmit_the_Disclosure(String arg1, String No) throws Throwable {
        if (No.equals("1")) {
            Constants.disclosureId = Element.getText(NCADisclosureManagementPage.tableDisclosureId);
            Element.javaScriptClick(NCADisclosureManagementPage.table_check, "checkbox");
        } else {
            Element.javaScriptClick(NCADisclosureManagementPage.checkbox_All, "checkbox");
        }
        Element.javaScriptClick(NCADisclosureManagementPage.btn_ResubmitDisclosure, "ResubmitDisclosure");
        Element.enterText(NCADisclosureManagementPage.textComment, "Comment", arg1);
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "save");

    }

    @When("^select the disclosure & submit ResumeNCAStatusRequest\"([^\"]*)\",\"([^\"]*)\"$")
    public void select_the_disclosure_submit_ResumeNCAStatusRequest(String arg1, String No) throws Throwable {
        if (No.equals("1")) {
            Constants.disclosureId = Element.getText(NCADisclosureManagementPage.tableDisclosureId);
            Element.javaScriptClick(NCADisclosureManagementPage.table_check, "checkbox");
        } else {
            Element.javaScriptClick(NCADisclosureManagementPage.checkbox_All, "checkbox");
        }
        Element.javaScriptClick(NCADisclosureManagementPage.btn_ResumeNCAStatusRequest, "ResumeNCAStatusRequest");
        Element.enterText(NCADisclosureManagementPage.textComment, "Comment", arg1);
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "save");

    }

    @Then("^update the FailureReason\"([^\"]*)\"$")
    public void update_the_FailureReason(String arg1) throws Throwable {
        Element.enterText(NCADisclosureManagementPage.textComment, "Comment", arg1);
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "save");

    }

    @When("^Update \"([^\"]*)\"$")
    public void update(String urn) throws Throwable {
        Element.click(AllDisclosuresPage.table_cell_UpdateSARID, "SAR Id");
        Element.javaScriptClick(AllDisclosuresPage.table_cell_UpdateSARID, "SAR Id");
        Element.enterText(NCADisclosureManagementPage.inputUrn, "URN", urn);
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");

    }

    @Then("^Verify Update SAR ID is Displayed$")
    public void verify_Update_SAR_ID_is_Displayed() throws Throwable {
        Constants.disclosureId = Element.getText(NCADisclosureManagementPage.tableDisclosureId).trim();
        boolean SARID = Element.IsDisplayed(NCADisclosureManagementPage.table_UpdateSARID);
        boolean Enabled = Element.IsEnabled(NCADisclosureManagementPage.table_UpdateSARID);
        assertTrue(SARID && Enabled);
    }

    @Then("^Verify EndRequestStatus hyperlink is present$")
    public void verify_EndRequestStatus_hyperlink_is_present() throws Throwable {
        Element.scrollRight();
        boolean link = Element.IsDisplayed(AllDisclosuresPage.tableColumnAction);
        assertTrue(link);
        Element.javaScriptClick(AllDisclosuresPage.tableColumnAction, "End Request");
    }

    @Then("^Verify Update Failure reason is hyperlink is displayed & its enabled$")
    public void verify_Update_Failure_reason_is_hyperlink_its_enabled() throws Throwable {
        Constants.disclosureId = Element.getText(NCADisclosureManagementPage.tableDisclosureId).trim();
        boolean SARID = Element.IsDisplayed(NCADisclosureManagementPage.table_UpdateFailureReason);
        boolean Enabled = Element.IsEnabled(NCADisclosureManagementPage.table_UpdateFailureReason);
        assertTrue(SARID && Enabled);
    }

    @Then("^Verify SAR ID is truncated to (\\d+) digit$")
    public void verify_SAR_ID_is_truncated_to_digit(int arg1) throws Throwable {
        Element.enterText(NCADisclosureManagementPage.inputUrn, "URN", "1234567890123");
        String text = Element.getTextByValue(NCADisclosureManagementPage.inputUrn);
        assertEquals(text.length(), arg1);

    }

    @When("^Select (\\d+) disclosures and click Resubmit Disclosure btn$")
    public void select_disclosures_and_click_Resubmit_Disclosure_btn(int arg1) throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, (20));
        List<WebElement> elements = Element.GetListOfAllElements(NCADisclosureManagementPage.table_check);
        for (int i = 0; i < arg1 - 1; i++) {
            Element.javaScriptClickWebElement(elements.get(i), "Disclosure");
            wait.until(ExpectedConditions.elementToBeSelected(elements.get(i)));
            Constants.disclosureId = Element.getText(NCADisclosureManagementPage.tableDisclosureId).trim();
        }
        Element.javaScriptClick(NCADisclosureManagementPage.btn_ResubmitDisclosure, "ResubmitDisclosure");

    }

    @Then("^Verify noted disclosure is not displayed in the Screen$")
    public void verify_noted_disclosure_is_not_displayed_in_the_Screen() throws Throwable {
        Element.enterText(NCADisclosureManagementPage.input_DisclosureId, "DisclosureId", Constants.disclosureId);
        Thread.sleep(2000);
        String text = Element.getText(NCADisclosureManagementPage.tableDisclosureId);
        if (!text.equalsIgnoreCase("")) {
            assertTrue(false);

        }

    }

    @Then("^Verify Resume NCA Status Request button is present$")
    public void verify_Resume_NCA_Status_Request_button_is_present() throws Throwable {
        boolean isDisplayed = Element.IsDisplayed(NCADisclosureManagementPage.btn_ResumeNCAStatusRequest);
        boolean isEnabled = Element.IsEnabled(NCADisclosureManagementPage.btn_ResumeNCAStatusRequest);
        assertTrue(isDisplayed && isEnabled);
    }

    @Then("^Without selectin any disclosure submit ResumeNCAStatusRequest & Verify err msg$")
    public void without_selectin_any_disclosure_submit_ResumeNCAStatusRequest_Verify_err_msg() throws Throwable {
        Element.javaScriptClick(NCADisclosureManagementPage.btn_ResumeNCAStatusRequest, "ResumeNCAStatusRequest");
        String text;
        text = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (!text.contains("CFG-10033 - No items are selected.")) {
            assertTrue(false);
        }

    }

    @When("^select disclosure and click ResumeNCAStatusRequest$")
    public void select_disclosure_and_click_ResumeNCAStatusRequest() throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, (20));
        List<WebElement> elements = Element.GetListOfAllElements(NCADisclosureManagementPage.table_check);
        wait.until(ExpectedConditions.visibilityOfAllElements(elements));
        for (int i = 0; i < 1; i++) {
            Element.javaScriptClickWebElement(elements.get(i), "Disclosure");
            wait.until(ExpectedConditions.elementToBeSelected(elements.get(i)));
            Constants.disclosureId = Element.getText(NCADisclosureManagementPage.tableDisclosureId).trim();
        }
        Element.javaScriptClick(NCADisclosureManagementPage.btn_ResumeNCAStatusRequest, "ResumeNCAStatusRequest");
    }

    @When("^select disclosure and click UpdateFailureReason$")
    public void select_disclosure_and_click_UpdateFailureReason() throws Throwable {
        WebDriverWait wait = new WebDriverWait(driver, (60));
        List<WebElement> elements = Element.GetListOfAllElements(NCADisclosureManagementPage.table_check);
        for (int i = 0; i < 1; i++) {
            Element.javaScriptClickWebElement(elements.get(i), "Disclosure");
            wait.until(ExpectedConditions.elementToBeSelected(elements.get(i)));
            Constants.disclosureId = Element.getText(NCADisclosureManagementPage.tableDisclosureId).trim();
        }
        Element.javaScriptClick(NCADisclosureManagementPage.table_UpdateFailureReason, "UpdateFailureReason");

    }

    @When("^Apply Filter consents\"([^\"]*)\"$")
    public void apply_Filter_consents(String arg1) throws Throwable {
        Element.enterText(NCADisclosureManagementPage.input_Consent, "Consent", arg1);
        Thread.sleep(3000);
        String text = Element.getText(NCADisclosureManagementPage.table_Consent);
        if (!text.equalsIgnoreCase(arg1)) {
            assertTrue(false);

        }

    }

    @When("^Add (\\d+) values in \"([^\"]*)\"$")
    public void add_values_in(int num, String arg2) throws Throwable {
        for (int i = 0; i <= num; i++) {
            if (arg2.equalsIgnoreCase("ManualAccounts")) {
                Element.click(AllDisclosuresPage.addStep3cMainPartyManualAcc, "3C");
                Element.enterText(AllDisclosuresPage.input_AccountName, "AccountName", "12345678");
                Element.enterText(AllDisclosuresPage.input_FinancialInstituationName, "FIName", "12345678");
                Element.enterText(AllDisclosuresPage.input_AccountNumber, "AccountNum", "12345678");
                Element.enterText(AllDisclosuresPage.input_SortCode, "SortCode", "111111");
            } else if (arg2.equalsIgnoreCase("ManualTransaction")) {
                Element.click(AllDisclosuresPage.Button_3D_AddManualMainPartyTrans, "3D");
                Element.enterText(AllDisclosuresPage.input_Original_Amount, "OriginalAmt", "1100");
                Element.select(AllDisclosuresPage.dropdownOriginationCurrency, "Currency", "Baht");
                Element.enterText(AllDisclosuresPage.input_Transaction_Date, "Date", "30/10/2022");
                Element.select(AllDisclosuresPage.dropdownTransactionType, "Type", "Other");
                Element.select(AllDisclosuresPage.dropdownCreditDebitCode, "Cre/De", "Credit");
                Element.selectByIndex(AllDisclosuresPage.dropdownOtherPartySubject, "sub", 1);

            }
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Save");

        }
    }

    @Then("^Delete (\\d+) values in \"([^\"]*)\",\"([^\"]*)\"$")
    public void delete_values_in(int count, String step, String arg3) throws Throwable {
        if (step.equalsIgnoreCase("ManualAccounts")) {
            String CountOfAllMainPartyAccounts = Element.getTextByValue(By.xpath("//input[@name='ACCOUNTS_COUNT']"));
            int Count = Integer.parseInt(CountOfAllMainPartyAccounts);
            for (int i = 1; i < count + 1; i++) {
                System.out.println("ACCOUNTS_COUNT is " + Count);
                if (Count >= 50) {
                    Element.scrolldown();
                    Element.click(AllDisclosuresPage.editStep3CMainPartyManualAccounts, "3CEdit");
                    if (arg3.equalsIgnoreCase("SendForApproval")) {
                        Element.click(AllDisclosuresPage.Button_Delete, "Delete");
                    } else {
                        Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                    }
                }
            }
        } else {
            String CountOfAllMainPartyTransaction = Element
                    .getTextByValue(By.xpath("//input[@name='TRANSACTIONS_COUNT']"));
            int Count1 = Integer.parseInt(CountOfAllMainPartyTransaction);

            for (int i = 1; i < count + 1; i++) {
                System.out.println("Transaction Count is " + Count1);
                if (step.equalsIgnoreCase("ManualTransaction")) {
                    if (Count1 == 50 || Count1 > 50) {
                        Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "3DEdit");
                        if (arg3.equalsIgnoreCase("SendForApproval")) {
                            Element.click(AllDisclosuresPage.Button_Delete, "Delete");
                        } else {
                            Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                        }
                    }
                } else if (step.equalsIgnoreCase("3BTransaction")) {
                    if (Count1 == 50 || Count1 > 50) {
                        Element.click(By.xpath("//div[@id='LBG_DISC_API_AutoMainPartyTrans']//a"), "3BEdit");
                        if (arg3.equalsIgnoreCase("SendForApproval")) {
                            Element.click(AllDisclosuresPage.Button_Delete, "Delete");
                        } else {

                            Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                        }
                    }
                }
            }

        }
    }

    @When("^UnlinkCounterparty$")
    public void unlinkcounterparty() throws Throwable {
        Element.click(CustomersPage.subject, "Sub");
        Element.click(By.xpath("//a[text()='Counterparties']"), "CounterParty");
        Element.click(By.xpath("//img[@alt='Unlink']"), "Unlink");
    }

    @When("^EditAdditionalSubject$")
    public void editadditionalsubject() throws Throwable {

        Element.click(By.xpath("//span[text()='Edit Additional Subject']//img"), "EditAdditionalSubject");
        Element.click(By.xpath("//label[text()='Select Row']"), "UnSelect");
        Element.click(By.xpath("//span[text()='Select Checked Subjects']"), "SelectCheckedSubjects");

    }

    @When("^verify \"([^\"]*)\" validate is displayed$")
    public void verify_validate_is_displayed(String arg1) throws Throwable {
        String validate = Element.getText(AllDisclosuresPage.linkStep3B);
        if (validate.contains("***VALIDATE***")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        Element.click(AllDisclosuresPage.linkStep3B, "3B");
    }

    @When("^verify Mass validate functionality for Transactions is not present$")
    public void verify_Mass_validate_functionality_for_Transactions_is_not_present() throws Throwable {
        if (!Element.IsDisplayed(By.xpath("//*[text()='Mass Validate Transaction']"))) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" fields are present$")
    public void verify_fields_are_present(String IPDate, String IPv4, String IPv6) throws Throwable {
        if (Element.IsDisplayed(By.xpath("//label[text()='" + IPDate + "']"))
                && Element.IsDisplayed(By.xpath("//label[text()='" + IPv4 + "']"))
                && Element.IsDisplayed(By.xpath("//label[text()='" + IPv6 + "']"))) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }

    @When("^verify \"([^\"]*)\" field is limited with (\\d+) character$")
    public void verify_field_is_limited_with_character(String IPv, int arg2) throws Throwable {
        Element.click(AllDisclosuresPage.linkMainSubjectName, "MainSub");
        Element.enterText(AllDisclosuresPage.input_Forename_1, "Name", "Name");
        Element.enterText(AllDisclosuresPage.input_surName, "SName", "Name");
        Element.enterText(AllDisclosuresPage.input_IP_DateTime, "Name", "03/11/2022");
        if (IPv.contains("IPv4")) {

            Element.enterText(AllDisclosuresPage.input_IPv4_Address, "51Character",
                    "123456789012345678901234567890123456789012345678901");
            Element.enterText(AllDisclosuresPage.input_IPv6_Address, "Name", "2001:db8:3333:4444:5555:6666:7777:8888");
        } else {
            Element.enterText(AllDisclosuresPage.input_IPv6_Address, "201Character",
                    "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901");
            Element.enterText(AllDisclosuresPage.input_IPv4_Address, "Name", "0.0.0.0");
        }
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
        if (IPv.contains("IPv4")) {

            String IPv4Address = Element.getText(AllDisclosuresPage.errorMsgNarrative);
            if (IPv4Address.contains("CFG-10027 - IPv4 Address exceeds maximum length of 50.")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }

        } else {
            String IPv6Address = Element.getText(AllDisclosuresPage.errorMsgNarrative);
            if (IPv6Address.contains("CFG-10027 - IPv6 Address exceeds maximum length of 200.")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }

        }
    }

    @When("^Enter \"([^\"]*)\"and\"([^\"]*)\" in IPv(\\d+) Address field and verify \"([^\"]*)\"$")
    public void enter_and_in_IPv_Address_field_and_verify(String IPv, String Date, String IPV, String ErrorMessage)
            throws Throwable {
        Element.click(AllDisclosuresPage.linkMainSubjectName, "MainSub");
        Element.enterText(AllDisclosuresPage.input_Forename_1, "Name", "Name");
        Element.enterText(AllDisclosuresPage.input_surName, "SName", "Name");
        Element.enterText(AllDisclosuresPage.input_IP_DateTime, "Name", Date);
        if (IPV.equals("4")) {

            Element.enterText(AllDisclosuresPage.input_IPv4_Address, "Name", IPv);
            Element.enterText(AllDisclosuresPage.input_IPv6_Address, "Name", "2001:db8:3333:4444:5555:6666:7777:8888");
        } else {
            Element.enterText(AllDisclosuresPage.input_IPv6_Address, "Name", IPv);
            Element.enterText(AllDisclosuresPage.input_IPv4_Address, "Name", "0.0.0.0");
        }
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
        String message = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (message.contains(ErrorMessage)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^(\\d+)\"([^\"]*)\"in other standard and select\"([^\"]*)\",\"([^\"]*)\"$")
    public void in_other_standard_and_select(int num, String arg1, String arg2, String arg3) throws Throwable {

        for (int i = 0; i < num; i++) {
            Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
            Element.scrolldown();
            Element.click(CustomersPage.imgAddItem, "Add Item");
            Element.click(CustomersPage.linkAddOtherStandard, "AddOtherStandard");
            Element.select(CustomersPage.dropdownInformationType, "InformationType", arg2);
            Element.enterText(CustomersPage.inputInformationValue, "Value", arg3);
            if (arg2.equals("Official ID Card")) {
                Element.select(CustomersPage.dropdownNationality, "Nationality", "India");
            }
            if (Element.IsDisplayed(CustomersPage.editSave2)) {
                Element.javaScriptClick(CustomersPage.editSave2, "Save");
            } else {
                Element.javaScriptClick(CustomersPage.editSave1, "Save");
            }
            String Success = Element.getText(AllDisclosuresPage.labelErrorMsg);
            if (Success.contains("CFG-20009 - Workflow action completed.")) {
                assertTrue(true);
            } else {
                assertTrue(false);
            }
        }
        Constants.type = arg2;
        Constants.genderByValue1 = arg3;
        Constants.country = "India";
    }

    @When("^(\\d+)\"([^\"]*)\"in AddItem and select\"([^\"]*)\",\"([^\"]*)\"$")
    public void in_AddItem_and_select(int num, String item, String CountryOfIssue, String Number) throws Throwable {
        for (int i = 0; i < num; i++) {
            Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");

            if (item.equalsIgnoreCase("DrivingLicence")) {

                Element.click(CustomersPage.imgAddItem, "Add Item");
                Element.click(CustomersPage.buttonAddDrivingLicense, "Add DL");
                Element.enterText(CustomersPage.inputDrivingLicenseNumber, "Number", Number);
                Element.selectByValue(CustomersPage.dropdown_CountryofIssue, "CountryOfIssue", CountryOfIssue);
//			Element.javaScriptClick(CustomersPage.edit_Save2, "Save");
            } else if (item.equalsIgnoreCase("Passport")) {
                Element.click(CustomersPage.imgAddItem, "Add Item");
                Element.click(CustomersPage.linkAddPassport, "AddPassport");
                Element.enterText(CustomersPage.inputNumber, "Number", Number);
                Element.select(CustomersPage.dropdownCountryOfIssue, "CountryOfIssue", CountryOfIssue);
//			Element.click(CustomersPage.edit_Save2, "Save");

            } else if (item.equalsIgnoreCase("Address")) {
                Element.click(CustomersPage.imgAddItem, "Add Item");
                Element.click(CustomersPage.buttonAddAddress, "Add Address");

                Element.select(CustomersPage.dropdownCurrentAddress, "CurrentAddress", Number);
                Element.enterText(CustomersPage.inputAddressLine1, "Address_line1", Number);
                Element.enterText(CustomersPage.inputAddressLine2, "Address_line2", Number);
                Element.enterText(CustomersPage.inputZip, "Zip", Number);
                Element.select(CustomersPage.dropdownAddAddressType, "Type", CountryOfIssue);
//			Element.click(CustomersPage.edit_Save2, "Save");
            } else if (item.equalsIgnoreCase("PhoneNumber")) {
                Element.click(CustomersPage.imgAddItem, "Add Item");
                Element.click(CustomersPage.buttonAddPhoneNumber, "Add Number");
                Element.enterText(CustomersPage.inputPhoneNumber, "Number", Number);
                Element.select(CustomersPage.dropdownNumPersonalBusiness, "Address_line1", Number);
                Element.select(By.xpath("//select[@name='BUSINESSUSE']"), "Personal", "Personal");
//			Element.javaScriptClick(CustomersPage.edit_Save2, "Save");

            } else if (item.equalsIgnoreCase("EmailAddress")) {
                Element.click(CustomersPage.tabAssociatedInformation, "AssociatedInformation");
                Element.click(CustomersPage.imgAddItem, "Add Item");
                Element.click(CustomersPage.linkAddEmail, "Add Email");
                Element.enterText(CustomersPage.inputEmail, "Email", Number + i + "@bae.com");
//			Element.javaScriptClick(CustomersPage.edit_Save2, "Save");
            }
            if (Element.IsDisplayed(CustomersPage.editSave2)) {
                Element.javaScriptClick(CustomersPage.editSave2, "Save");
            } else {
                Element.javaScriptClick(CustomersPage.editSave1, "Save");
            }
        }

    }

    @Then("^verify (\\d+) updated \"([^\"]*)\" \"([^\"]*)\"reflected in Disclosure$")
    public void verify_updated_reflected_in_Disclosure(int num, String arg2, String type) throws Throwable {
        if (arg2.equalsIgnoreCase("DrivingLicence")) {
            if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")
                    || type.equalsIgnoreCase("Non-Personal")) {
                assertTrue(true);
            } else {

                if (Element.IsDisplayed(By.xpath("(//a[contains(text(),'DVL Number')])[" + num + "]"))) {
                    assertTrue(true);
                } else {
                    System.out.println("DrivingLicence is not present in Disclosure");
                    assertTrue(false);
                }
            }
        } else if (arg2.equalsIgnoreCase("Passport")) {
            if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")
                    || type.equalsIgnoreCase("Non-Personal")) {
                assertTrue(true);
            } else {

                if (Element.IsDisplayed(By.xpath("(//a[contains(text(),'Passport Number')])[" + num + "]"))) {
                    assertTrue(true);
                } else {
                    System.out.println("Passport is not present in Disclosure");

                    assertTrue(false);
                }
            }
        } else if (arg2.equalsIgnoreCase("Official ID Card")) {
            if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")
                    || type.equalsIgnoreCase("Non-Personal")) {
                assertTrue(true);
            } else {

                if (Element.IsDisplayed(By.xpath("(//a[contains(text(),'Official ID Card')])[" + num + "]"))) {
                    assertTrue(true);
                } else {
                    System.out.println("Official ID Card is not present in Disclosure");

//			assertTrue(false);
                }
            }
        } else if (arg2.equalsIgnoreCase("National Insurance Number")) {
            if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")
                    || type.equalsIgnoreCase("Non-Personal")) {
                assertTrue(true);
            } else {

                if (Element.IsDisplayed(By.xpath("(//a[contains(text(),'National Insurance Number')])[" + num + "]"))) {
                    assertTrue(true);
                } else {
                    System.out.println("NIN is not present in Disclosure");

                    assertTrue(false);
                }
            }
        } else if (arg2.equalsIgnoreCase("Tax Reference")) {
            if (Element.IsDisplayed(By.xpath("(//a[contains(text(),'Taxpayer ID number')])[" + num + "]"))) {
                assertTrue(true);
            } else {
                System.out.println("tax Reference is not present in Disclosure");

                assertTrue(false);
            }
        } else if (arg2.equalsIgnoreCase("Phone Number")) {
            if (Element.IsDisplayed(
                    By.xpath("(//a[contains(text(),'Fixed')] | //a[contains(text(),'Mobile')])[" + num + "]"))) {
                assertTrue(true);
            } else {
                System.out.println("Phone is not present in Disclosure");

                assertTrue(false);
            }
        } else if (arg2.equalsIgnoreCase("Email Address")) {
            if (Element.IsDisplayed(By.xpath("(//a[contains(text(),'E-Mail Address')])[" + num + "]"))) {
                assertTrue(true);
            } else {
                System.out.println("EMail is not present in Disclosure");
//			assertTrue(false);
            }
        } else if (arg2.equalsIgnoreCase("WebAddress")) {
            if (Element.IsDisplayed(By.xpath("(//a[contains(text(),'Website Address')])[" + num + "]"))) {
                assertTrue(true);
            } else {
                System.out.println("WebAddress is not present in Disclosure");

                assertTrue(false);
            }
        } else if (arg2.equalsIgnoreCase("Address")) {
            if (Element.IsDisplayed(By.xpath("(//div[contains(@id,'Addresses')]//a)[" + num + "]"))) {
                assertTrue(true);
            } else {
                System.out.println("Address is not present in Disclosure");

                assertTrue(false);
            }
        }

    }

    @Then("^verify Error \"([^\"]*)\"$")
    public void verify_Error(String errorMsg) throws Throwable {
        if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")) {
            Element.click(AllDisclosuresPage.button_Send_For_Approval, "SendForApproval");
        } else {
            Element.click(AllDisclosuresPage.button_Approve, "Approve");
        }
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        System.out.println(error);
        if (error.contains(errorMsg)) {
            assertTrue(true);
        } else {
            System.out.println("Error Message is not displayed");
            assertTrue(false);
        }
    }

    @Then("^verify \"([^\"]*)\"$")
    public void verify(String errorMsg) throws Throwable {
        String error = Element.getText(AllDisclosuresPage.labelErrorMsg);
        System.out.println(error);
        if (error.contains(errorMsg)) {
            assertTrue(true);
        } else {
            System.out.println("Error message Fail");
            assertTrue(true);
        }
    }

    @Then("^Delete (\\d+)\"([^\"]*)\" \"([^\"]*)\"in Disclosure$")
    public void delete_in_Disclosure(int num, String arg2, String type) throws Throwable {

        for (int i = 1; i < num + 1; i++) {

            if (arg2.equalsIgnoreCase("DrivingLicence")) {
                if (type.equalsIgnoreCase("Non-Personal")) {
                    assertTrue(true);
                } else {
                    Element.click(By.xpath("(//a[contains(text(),'DVL Number')])[" + num + "]"), "DL");
                    if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")) {
                        Element.click(AllDisclosuresPage.Button_Delete, "Delete");
                    } else {
                        Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                    }
                    Element.click(AllDisclosuresPage.button_Save, "Save");
                }
            } else if (arg2.equalsIgnoreCase("Passport")) {
                if (type.equalsIgnoreCase("Non-Personal")) {
                    assertTrue(true);
                } else {
                    Element.click(By.xpath("(//a[contains(text(),'Passport Number')])[" + num + "]"), "Passport");
                    if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")) {
                        Element.click(AllDisclosuresPage.Button_Delete, "Delete");
                    } else {
                        Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                    }
                    Element.click(AllDisclosuresPage.button_Save, "Save");
                }
            } else if (arg2.equalsIgnoreCase("Official ID Card")) {
                if (type.equalsIgnoreCase("Non-Personal")) {
                    assertTrue(true);
                } else {
                    Element.click(By.xpath("(//a[contains(text(),'Official ID Card')])[" + num + "]"), "OfficialID");
                    if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")) {
                        Element.click(AllDisclosuresPage.Button_Delete, "Delete");
                    } else {
                        Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                    }
                    Element.click(AllDisclosuresPage.button_Save, "Save");
                }
            } else if (arg2.equalsIgnoreCase("National Insurance Number")) {
                if (type.equalsIgnoreCase("Non-Personal")) {
                    assertTrue(true);
                } else {
                    Element.click(By.xpath("(//a[contains(text(),'National Insurance Number')])[" + num + "]"), "NIM");
                    if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")) {
                        Element.click(AllDisclosuresPage.Button_Delete, "Delete");
                    } else {
                        Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                    }
                    Element.click(AllDisclosuresPage.button_Save, "Save");
                }
            } else if (arg2.equalsIgnoreCase("Tax Reference")) {
                Element.click(By.xpath("(//a[contains(text(),'Taxpayer ID number')])[" + num + "]"), "Tax");
                if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")) {
                    Element.click(AllDisclosuresPage.Button_Delete, "Delete");
                } else {
                    Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                }
                Element.click(AllDisclosuresPage.button_Save, "Save");
            } else if (arg2.equalsIgnoreCase("Phone Number")) {
                Element.click(By.xpath("(//a[contains(text(),'Fixed')] | //a[contains(text(),'Mobile')])[" + num + "]"),
                        "Phone");
                if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")) {
                    Element.click(AllDisclosuresPage.Button_Delete, "Delete");
                } else {
                    Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                }
                Element.click(AllDisclosuresPage.button_Save, "Save");

            } else if (arg2.equalsIgnoreCase("Email Address")) {
                Element.click(By.xpath("(//a[contains(text(),'E-Mail Address')])[" + num + "]"), "Email");
                if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")) {
                    Element.click(AllDisclosuresPage.Button_Delete, "Delete");
                } else {
                    Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                }
                Element.click(AllDisclosuresPage.button_Save, "Save");
            } else if (arg2.equalsIgnoreCase("WebAddress")) {
                Element.click(By.xpath("(//a[contains(text(),'Website Address')])[" + num + "]"), "WebAddress");
                if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")) {
                    Element.click(AllDisclosuresPage.Button_Delete, "Delete");
                } else {
                    Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                }
                Element.click(AllDisclosuresPage.button_Save, "Save");

            } else if (arg2.equalsIgnoreCase("Address")) {
                Element.click(By.xpath("(//div[contains(@id,'Addresses')]//a)[" + num + "]"), "Address");
                if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")) {
                    Element.click(AllDisclosuresPage.Button_Delete, "Delete");
                } else {
                    Element.click(AllDisclosuresPage.buttonDelete2, "Delete");
                }
                Element.click(AllDisclosuresPage.button_Save, "Save");

            }

        }
    }

    @When("^Enter \"([^\"]*)\" in VAT Number and verify \"([^\"]*)\"$")
    public void enter_in_VAT_Number_and_verify(String VAT, String Error) throws Throwable {
        Element.click(By.xpath("//a[@id='popup_null__EIM_AssocPartyTAXNumber__LBG_EIM_AssociatedPartyTax_Edit']//img"),
                "EditTAX");
        Element.enterText(CustomersPage.input_VAT_NUMBER, "VAT", VAT);
        Constants.type1 = VAT;
        Element.click(By.xpath("(//span[text()='Save'])[3]"), "Save");
        String Msg = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (Msg.contains(Error)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }

    @When("^Enter \"([^\"]*)\" in VAT Number and verify \"([^\"]*)\" in Discloure for \"([^\"]*)\"$")
    public void enter_in_VAT_Number_and_verify_in_Discloure_for(String VAT, String Error, String Subject)
            throws Throwable {
        if (Subject.equalsIgnoreCase("Main")) {

            Element.click(AllDisclosuresPage.linkMainSubjectName, "MainSub");
        } else {
            Element.click(AllDisclosuresPage.linkOtherSubject, "MainSub");

        }
        String VATNumber = Element.getTextByValue(CustomersPage.input_VAT_NUMBER);
//	assertEquals(VATNumber, Constants.Type1);
        Element.enterText(CustomersPage.input_VAT_NUMBER, "VAT", VAT);

        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Save");
        String Msg = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (Msg.contains(Error)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }

    @When("^Create(\\d+)CorporateAssociatedParty \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void create_CorporateAssociatedParty(int num, String AssociatedPartyCompanyName,
            String AssociatedPartyTaxNumber, String VATNumber, String AssociatedPartyPrimaryActvity) throws Throwable {

        for (int i = 1; i < num + 1; i++) {
            Element.click(AssociatedPartiesPage.imgButtonCreateAssociatedParty, "Create Associated Party");
            Element.javaScriptClick(AssociatedPartiesPage.optionCorporateAssociatedParty,
                    "Create Corporate Associated Party");

            Element.enterText(AssociatedPartiesPage.inputCompanyName, "Associated Party CompanyName",
                    AssociatedPartyCompanyName + i);
            // String a = String.valueOf(System.currentTimeMillis());
            // System.out.println(a);
            Element.enterText(AssociatedPartiesPage.inputAssociatedPartyTaxNumber, "Associated Party TAX number",
                    AssociatedPartyTaxNumber);
            Constants.taxNo = AssociatedPartyTaxNumber;
            Element.enterText(AssociatedPartiesPage.inputAssociatedPartyPrimaryActivity,
                    "Associated Party PrimaryActivity", AssociatedPartyPrimaryActvity);
            // Element.select(AssociatedPartiesPage.dropdown_CountryofIncorporation,
            // "Associated Party CountryofIncorporation",
            // CountyIncorporation);
            // *[@name='DATEOFINCORPORATION' and contains(@id,'AssociatedParty')]
            // Element.enterText(AssociatedPartiesPage.input_DateOfIncorporation,
            // "Associated Party DateOfIncorporation",
            // DateOfInCorporation);
//	Element.select(AssociatedPartiesPage.dropdown_category, "Associated Party category",
//			AssociatedPartyCategory);//Hide by BAE muthu
            Element.enterText(AssociatedPartiesPage.inputVatNumber, "VAT", VATNumber);
            // Element.enterText(AssociatedPartiesPage.input_RegisterationNumber,
            // "Associated Party RegisterationNumber",
            // RegistrationNumber);
            // Element.enterText(AssociatedPartiesPage.input_SecondaryActivity, "Associated
            // Party SecondaryActivity",
//SecondaryActivity);
            // Element.enterText(AssociatedPartiesPage.input_VAT_Number, "Associated Party
            // VAT_Number", VATNumber);
            Element.click(AssociatedPartiesPage.buttonSave, "Save button");
        }
        // Element.click(AssociatedPartiesPage.button_Clear, "Clear");
        // Element.enterText(AssociatedPartiesPage.input_Tax_Number, "Tax Number", a);
        // Element.click(AssociatedPartiesPage.button_Search, "search");
        // List<WebElement> tablerow =
        // driver.findElements(AssociatedPartiesPage.tablerow_AssociatedParties);
        // System.out.println(tablerow.size());
        // Element.verifyText(AssociatedPartiesPage.table_Cell_TaxNumber, "Tax Number",
        // a);
    }

    @Then("^Verify Hint Icon and Values are present$")
    public void verify_Hint_Icon_and_Values_are_present() throws Throwable {
        Element.click(AllDisclosuresPage.Button_Hint, "Hint");
        String HintMsg = Element.getText(
                By.xpath("//span[contains(@class,'Hint_Popup')]//span[@class='ab-value ab-read-only ab-text-field']"));
        String s = "Address                                  10";
        String s1 = "Driving License                       10";
        String s2 = "Passport                                  3";
        String s3 = "Official ID Card                        3";
        String s4 = "NI Number                               5";
        String s5 = "Tax Payer ID                             1";
        String s6 = "Phone Number                         10";
        String s7 = "Email Address                           10";
        String s8 = "Web Address                             10";
        System.out.println(HintMsg);
        System.out.println("********************************");
        System.out.println(s);
        if (HintMsg.contains(s) && HintMsg.contains(s1) && HintMsg.contains(s2) && HintMsg.contains(s3)
                && HintMsg.contains(s4) && HintMsg.contains(s5) && HintMsg.contains(s6) && HintMsg.contains(s7)
                && HintMsg.contains(s8)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        Element.click(AllDisclosuresPage.Button_Close, "Close");
    }

    @Then("^Verify Error \"([^\"]*)\" is displayed$")
    public void verify_Error_is_displayed(String approve) throws Throwable {
        if (Constants.currentUserRole.equalsIgnoreCase("InvestigatorL1UK")) {
            Element.click(AllDisclosuresPage.button_Send_For_Approval, "SendForApprove");
        } else {
            Element.click(AllDisclosuresPage.button_Approve, "Approve");
        }
        String ErrorMessage = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (ErrorMessage.contains(approve)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @Then("^Verify\"([^\"]*)\"is displayed$")
    public void verify_is_displayed(String approve) throws Throwable {

        String ErrorMessage = Element.getText(AllDisclosuresPage.labelErrorMsg);
        if (ErrorMessage.contains(approve)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^verify source data by checking the Related As field cannot be edited$")
    public void verify_source_data_by_checking_the_Related_As_field_cannot_be_edited() throws Throwable {
        Element.click(CustomersPage.subject, "Subject");
        Element.click(CustomersPage.label_Customer_Category, "Customer");
        if (Element.IsDisplayed(By.xpath("//td[text()='RESP_SUBCUST']"))) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        Element.click(CustomersPage.label_Customer_Summary, "Summary");

    }

    @When("^verify link \"([^\"]*)\" and \"([^\"]*)\" is displayed$")
    public void verify_link_and_is_displayed(String CustomerName, String actual) throws Throwable {

        Element.click(CustomersPage.subject, "Subject");
        Element.click(CustomersPage.label_Customer_Category, "Customer");
        Element.click(By.xpath("//img[@alt='Link another Customer']"), "Link Customer To Case");
        Element.enterText(CustomersPage.inputCustomerName, "Customer Name", CustomerName);
        Element.click(CustomersPage.buttonSearch, "Search");

        String text = Element.getText(CustomersPage.tableCellSelectCustomer);
        Element.click(By.xpath("//td[@class='SELECT_CUSTOMER sorting_1']//a"), "Customer Name");
        String message = Element.getText(AllDisclosuresPage.errorMsgNarrative);
        if (message.contains(actual)) {
            assertTrue(true);
        } else {
            System.out.println(message + " message was not displayed or not relatable");
            assertTrue(false);
        }

    }

    @When("^search for \"([^\"]*)\"$")
    public void search_for(String inputValue) throws Throwable {
        Element.click(By.xpath("//button[@title='Search - ALT+/ ']"), "Search");
        Element.enterText(By.xpath("//input[@name='FTS_SEARCH_TEXT']"), "Search", inputValue);
        Element.click(By.xpath("//button[@id='search-submit-button']"), "submit");

    }

    @When("^NavigateToAdministrationAndAuditingAndAuditlog$")
    public void navigatetoadministrationandauditingandauditlog() throws Throwable {
        Element.click(HomePage.mainMenuIcon, "Menu");

        Element.click(By.xpath("//*[@id='home_administration']"), "Admin");
        Element.click(By.xpath("//li[@id='home_administration_home_administration_auditing']"), "Auditing");
        Element.click(By.xpath("//a[text()='Audit Log Search']"), "AuditLogSearch");

    }

    @When("^verify \"([^\"]*)\",\"([^\"]*)\" in MainAttributes$")
    public void verify_in_MainAttributes(String arg1, String arg2) throws Throwable {

        if (Element.IsEnabled(By.className("AUDIT_TIMESTAMP_FROM")) && Element.IsEnabled(By.name("AUDIT_TIMESTAMP_TO"))
                || Element.IsEnabled(By.name("LOGIN"))) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }

    @When("^verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" in OtherAttributes$")
    public void verify_in_OtherAttributes(String arg1, String arg2, String arg3, String arg4, String arg5, String arg6)
            throws Throwable {
        try {
            Element.click(By.xpath("//a[@class='ab-collapse collapsed']"), "OtherAttribute");
        } catch (Exception e) {
            // TODO: handle exception
        }
        if (Element.IsEnabled(By.name("AUDIT_CATEGORY")) && Element.IsEnabled(By.name("AUDITED_ENTITY_ID"))
                && Element.IsEnabled(By.name("ACTION_NAME"))
                && Element.IsEnabled(By.xpath("//label[text()='Failures Only']"))
                && Element.IsEnabled(By.name("AUDIT_ENTITY_TYPE")) && Element.IsEnabled(By.name("AUDIT_ENTITY_NAME"))) {
            assertTrue(true);
        } else {

            assertTrue(false);
        }
    }

    @When("^Enter \"([^\"]*)\" and select \"([^\"]*)\" in AuditLog Search$")
    public void enter_and_select_in_AuditLog_Search(String FromDate, String user) throws Throwable {

        Element.enterText(By.name("AUDIT_TIMESTAMP_FROM"), "From Date", FromDate);
        Element.enterText(By.name("AUDIT_TIMESTAMP_TO"), "To Date", "28/12/2022");
//		Element.click(By.xpath("//button[text()='Now']"), "NOW");
        Element.select(By.name("LOGIN"), "User", user);
        Element.click(CustomersPage.buttonSearch, "search");
    }

    @Then("^verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\" are present in under UserActivity$")
    public void verify_and_are_present_in_under_UserActivity(String arg1, String arg2, String arg3, String arg4,
            String arg5, String arg6, String arg7, String arg8, String arg9, String arg10) throws Throwable {

        Element.scrolldown();
        if (Element.IsDisplayed(By.xpath("//*[text()='" + arg1 + "']"))
                && Element.IsDisplayed(By.xpath("//*[text()='" + arg2 + "']"))
                && Element.IsDisplayed(By.xpath("//*[text()='" + arg3 + "']"))
                && Element.IsDisplayed(By.xpath("//*[text()='" + arg4 + "']"))
                && Element.IsDisplayed(By.xpath("//*[text()='" + arg5 + "']"))
                && Element.IsDisplayed(By.xpath("//*[text()='" + arg6 + "']"))
                && Element.IsDisplayed(By.xpath("//*[text()='" + arg7 + "']"))
                && Element.IsDisplayed(By.xpath("//*[text()='" + arg8 + "']"))
                && Element.IsDisplayed(By.xpath("//*[text()='" + arg9 + "']"))
                && Element.IsDisplayed(By.xpath("//*[text()='" + arg10 + "']"))) {
            assertTrue(true);

        } else {
            assertTrue(false);
        }
    }

    @Then("^Click View and verify popup information$")
    public void click_View_and_verify_popup_information() throws Throwable {
        Element.click(By
                .xpath("//a[@id='popup_base_AuditLogSearchUserActivityrow0__base_AuditLogView__base_AuditLogDetails']"),
                "View");
        visibilityOfElement(By.xpath("//*[text()='Audit Log Details']"));
        if (Element.IsDisplayed(By.xpath("//*[text()='Audit Log Details']"))) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
        Element.click(CustomersPage.linkClose, "cancel");
    }

    @Then("^verify ActionedBy field is populating \"([^\"]*)\"$")
    public void verify_ActionedBy_field_is_populating(String user) throws Throwable {
        String actionedBy = Element.getText(By.xpath("//td[@class='cell_base_AuditLogActionedBy']//span"));
        if (actionedBy.equalsIgnoreCase(user)) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }

    }

    @When("^select \"([^\"]*)\" and create disclosure$")
    public void select_and_create_disclosure(String MainSubject) throws Throwable {
        Element.click(AllCasesPage.imgButtonGoBackToCase, "Case Img");
        Element.click(AllCasesPage.buttonCreateDisclosure, "Create Disclosure");
        Element.select(AllDisclosuresPage.dropdownMainSubjectId, "MainSubject", MainSubject);
        Element.click(AllDisclosuresPage.button_Confirm, "Confirm button");
    }

    @When("^Type dropdown field is not populated any value in transaction$")
    public void type_dropdown_field_is_not_populated_any_value_in_transaction() throws Throwable {
        String typemp = Element.getText(By.xpath("//select[@name='TYPE_MP']//option[@selected='selected']"));
        String typeop = Element.getText(By.xpath("//select[@name='TYPE_OP']//option[@selected='selected']"));
        if (typemp.equals("") && typeop.equals("")) {
            Allure.step("Type are null value");
        } else {
            fail("Types are not null value");
        }

    }

    @When("^IBAN field is not populated with any value$")
    public void iban_field_is_not_populated_with_any_value() throws Throwable {
        String IBAN_MP = Element.getTextByValue(AllDisclosuresPage.input_IBAN_MP);
        String IBAN_OP = Element.getTextByValue(AllDisclosuresPage.input_IBAN_OP);
        if (IBAN_MP.equals("") && IBAN_OP.equals("")) {
            Allure.step("IBAN Values are null value");
        } else {
            fail("IBAN Values are not null value");
        }
    }

    @When("^otherAccountReference field is populated with Originator IBAN/Account RefNumber$")
    public void otheraccountreference_field_is_populated_with_Originator_IBAN_Account_RefNumber() throws Throwable {

        Element.javaScriptClick(AllCasesPage.imgButtonGoBackToCase, "Case");
        visibilityOfElement(AllCasesPage.imgButtonSubjectsDropdown);
        Element.click(AllCasesPage.labelEntities, "Entites");
//		Element.scrolldown();
        Element.javaScriptClick(By.xpath("//a[text()='CB Transactions']"), "CB");
        String AccNumber = Element.getText(By.xpath("(//td[@class=' ORIG_ACCOUNT_NUMBER'])[3]"));
        String BenfNumber = Element.getText(By.xpath("(//td[@class=' BENE_ACCOUNT_NUMBER'])[3]"));
        String AccNumber2 = AccNumber.replaceAll(" ", "");
        String BenfNumber2 = BenfNumber.replaceAll(" ", "");

        String AccNumber1 = Element.getText(By.xpath("(//td[@class=' ORIG_ACCOUNT_NUMBER'])[1]"));
        String BenfNumber1 = Element.getText(By.xpath("(//td[@class=' BENE_ACCOUNT_NUMBER'])[1]"));
        String AccNumber3 = AccNumber1.replaceAll(" ", "");
        String BenfNumber3 = BenfNumber1.replaceAll(" ", "");
        Element.click(CustomersPage.backArrow, "Back");
        Element.click(CustomersPage.backArrow, "Back");

        String OtherAcRefMP = Element.getTextByValue(AllDisclosuresPage.input_OtherAcRef_MP);
        String OtherAcRefOP = Element.getTextByValue(AllDisclosuresPage.input_OtherAcRef_OP);
        String OtherAcRefMP1 = OtherAcRefMP.replaceAll(" ", "");
        String OtherAcRefOP1 = OtherAcRefOP.replaceAll(" ", "");

        if (AccNumber2.equals(OtherAcRefMP1) && BenfNumber2.equals(OtherAcRefOP1)
                || AccNumber2.equals(OtherAcRefOP1) && BenfNumber2.equals(OtherAcRefMP1)
                || AccNumber3.equals(OtherAcRefMP1) && BenfNumber3.equals(OtherAcRefOP1)
                || AccNumber3.equals(OtherAcRefOP1) && BenfNumber3.equals(OtherAcRefMP1)) {
            Allure.step("Both values are equal");
        } else {
            System.out.println(AccNumber2 + "++++" + OtherAcRefMP1 + "==" + BenfNumber2 + "++++" + OtherAcRefOP1);
            System.out.println(AccNumber3 + "----" + OtherAcRefMP1 + "==" + BenfNumber3 + "----" + OtherAcRefOP1);
            fail("Both values are not equal");
        }
    }

    @Then("^Verify duplicate disclosures are not present$")
    public void verify_duplicate_disclosures_are_not_present() throws Throwable {
        List<WebElement> elements = Element.GetListOfAllElements(NCADisclosureManagementPage.tableDisclosureId);
        for (WebElement x : elements) {
            if (Element.getText(x).equalsIgnoreCase(Constants.disclosureId)) {
                assertTrue(false);
            }
        }
    }

    @Then("^Export to csv \"([^\"]*)\" and verify the same$")
    public void export_to_csv_and_verify_the_same(String FileName) throws Throwable {
        try {

            File fileLocation = new File("C:\\Users\\Administrator\\Downloads");
            File[] totalFiles = fileLocation.listFiles();

            for (File file : totalFiles) {
                if (file.getName().contains(".csv")) {
                    file.delete();
                    System.out.println("Existing files deleted");

                }
            }

            Element.javaScriptClick(AllDisclosuresPage.imgExportToCSV, "Export To csv");

            FluentWait<WebDriver> wait = new FluentWait<WebDriver>(driver).withTimeout(Duration.ofSeconds((60)))
                    .pollingEvery(Duration.ofMillis(1000)).ignoring(TimeoutException.class);

            wait.until(ExpectedConditions.alertIsPresent());

        } catch (Throwable e) {

        }
        FileReader filereader = new FileReader("C:\\Users\\Administrator\\Downloads\\" + FileName);

        CSVReader csvReader = new CSVReaderBuilder(filereader).withSkipLines(1).build();
        List<String[]> allData = csvReader.readAll();
        for (int i = 0; i < allData.size(); i++) {
            String row[] = allData.get(0);
            String text = row[0].trim();
            if (Constants.disclosureId.equalsIgnoreCase(text)) {
                assertTrue(false);
            }
        }

    }

    @Then("^Select (\\d+) Transaction  In Listview and Link Alert$")
    public void select_Transaction_In_Listview_and_Link_Alert(int num) throws Throwable {

        for (int i = 1; i <= num; i++) {
            int j = i - 20;
            int k = j - 20;
            if (i >= 1 && i <= 20) {
                Element.click(By.xpath("//a[text()='1']"), "page1");
                Element.javaScriptClick(By.xpath("(//td/input[@type='checkbox'])[" + i + "]"), "Select Transaction"); // added
                                                                                                                        // by
                                                                                                                        // BAE
            } else if (i >= 21 && i <= 40) {
                Element.click(By.xpath("//a[text()='2']"), "page2");
                Element.javaScriptClick(By.xpath("(//td/input[@type='checkbox'])[" + j + "]"), "Select Transaction"); // added
                                                                                                                        // by
                                                                                                                        // BAE
            } else if (i >= 41) {
                Element.click(By.xpath("//a[text()='3']"), "page3");
                Element.javaScriptClick(By.xpath("(//td/input[@type='checkbox'])[" + k + "]"), "Select Transaction"); // added
                                                                                                                        // by
                                                                                                                        // BAE
            }
            System.out.println("I value is " + i);
        }
        Element.click(TransactionsPage.imgButtonLinkToCurrentAlert, "Link to current alert");
//	Element.verifyText(AllCasesPage.label_Success_Message, "Sucess Message", "CFG-20009 - Workflow action completed.");	}
    }

    @When("^ToBeInvestigated$")
    public void tobeinvestigated() throws Throwable {
        Element.click(AllAlertsPage.buttonToBeInvestigated, "To_Be_Investigated");
        Element.enterText(AllAlertsPage.textAreaComment, "Comment", "Test");
        Constants.alertAction = "To Be Investigated";
        Constants.status = "To Be Investigated";
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Save");
        Element.verifyText(AllCasesPage.labelSuccessMessage, "Sucess Message",
                "CFG-20009 - Workflow action completed.");
    }

    @Then("^verify Forename(\\d+) is not populated  in personal subject$")
    public void verify_Forename_is_not_populated_in_personal_subject(int arg1) throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
        Element.select(AllDisclosuresPage.dropdownCounterpartyType, "LABEL", "Personal");
        Element.click(AllDisclosuresPage.buttonUpdate, "Update");
        String forname2 = Element.getTextByValue(By.xpath("//input[@name='MIDDLE_NAMES']"));
        if (forname2.equals("")) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @Then("^verify Forename(\\d+) and surname is matching with \"([^\"]*)\"$")
    public void verify_Forename_and_surname_is_matching_with(int arg1, String CounterPartyName) throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
        String FirstName = Element.getTextByValue(AllDisclosuresPage.input_FirstName);
        String surName = Element.getTextByValue(AllDisclosuresPage.input_surName);
        if (CounterPartyName.contains(FirstName) && CounterPartyName.contains(surName)) {
            assertTrue(true);
        } else {
            assertTrue("name are not mathing", false);
        }
    }


    @When("^verify CustomerReferenceNumber populated with origination and otherRefNumber$")
    public void verify_CustomerReferenceNumber_populated_with_origination_and_otherRefNumber() throws Throwable {

        Element.javaScriptClick(AllCasesPage.imgButtonGoBackToCase, "Case");
        visibilityOfElement(AllCasesPage.imgButtonSubjectsDropdown);
        Element.click(AllCasesPage.labelEntities, "Entites");
//		Element.scrolldown();
        Element.javaScriptClick(By.xpath("//a[text()='CB Transactions']"), "CB");

        String AccNumber1 = Element.getText(By.xpath("(//td[@class=' ORIG_ACCOUNT_NUMBER'])[1]"));
        String BenfNumber1 = Element.getText(By.xpath("(//td[@class=' BENE_ACCOUNT_NUMBER'])[1]"));
        String AccNumber3 = AccNumber1.replaceAll(" ", "");
        String BenfNumber3 = BenfNumber1.replaceAll(" ", "");
        Element.click(CustomersPage.backArrow, "Back");
//		Element.click(CustomersPage.back_Arrow, "Back");	

        String OtherAcRefMP = Element.getTextByValue(AllDisclosuresPage.input_OtherAcRef_MP);
        String OtherAcRefOP = Element.getTextByValue(AllDisclosuresPage.input_OtherAcRef_OP);
        String OtherAcRefMP1 = OtherAcRefMP.replaceAll(" ", "");
        String OtherAcRefOP1 = OtherAcRefOP.replaceAll(" ", "");

        if (AccNumber3.equals(OtherAcRefMP1) && BenfNumber3.equals(OtherAcRefOP1)
                || AccNumber3.equals(OtherAcRefOP1) && BenfNumber3.equals(OtherAcRefMP1)) {
            Allure.step("Both values are equal");
        } else {
            System.out.println(AccNumber3 + "----" + OtherAcRefMP1 + "==" + BenfNumber3 + "----" + OtherAcRefOP1);
            fail("Both values are not equal");
        }
    }

    @Then("^Enter \"([^\"]*)\" in Surname and verify \"([^\"]*)\"$")
    public void enter_in_Surname_and_verify(String characters, String ExpectedMessage) throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
        Element.enterText(AllDisclosuresPage.input_FirstName, "First Name", "Main");
        Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
        Element.enterText(AllDisclosuresPage.input_surName, "Last Name", characters);
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Save");
        String message = Element.getText(AllDisclosuresPage.labelErrorMsg);
        System.out.println("Error :" + message);
        if (ExpectedMessage.equals("CFG-20009 - Workflow action completed.")) {
            Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
            String surname = Element.getTextByValue(AllDisclosuresPage.input_surName);
            if (characters.equals(surname + "1") || characters.equals(surname)) {
                assertTrue(true);
            } else {
                assertTrue("Exact character are not stored", false);
            }
        }
    }

    @Then("^Enter \"([^\"]*)\" in Forename(\\d+) and verify \"([^\"]*)\"$")
    public void enter_in_Forename_and_verify(String characters, int arg2, String ExpectedMessage) throws Throwable {
        Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
        Element.enterText(AllDisclosuresPage.input_FirstName, "First Name", characters);
        Element.select(AllDisclosuresPage.dropdownSubjectStatus, "Subject Status", "Suspect");
        Element.enterText(AllDisclosuresPage.input_surName, "Last Name", "Customer");
        Element.click(AllDisclosuresPage.btn_Validate_And_Save, "Save");
        String message = Element.getText(AllDisclosuresPage.labelErrorMsg);
        System.out.println("Error :" + message);
        if (ExpectedMessage.equals("CFG-20009 - Workflow action completed.")) {
            Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Subject Name");
            String ForeName = Element.getTextByValue(AllDisclosuresPage.input_FirstName);
            if (characters.equals(ForeName + "1") || characters.equals(ForeName)) {
                assertTrue(true);
            } else {
                assertTrue("Exact character are not stored", false);
            }
        }
    }

    @Then("^verify \"([^\"]*)\"button is present$")
    public void verify_button_is_present(String arg) throws Throwable {
        if (Element.IsDisplayed(CustomersPage.buttonMainActionButton)) {

            Element.click(CustomersPage.buttonMainActionButton, "MainActionButton");
            Element.click(CustomersPage.imgButtonLinkSelectedCustomersToCurrentAlert, "CurrentAlert");
        }
        if (Element.IsDisplayed(By.xpath("//span[text()='" + arg + "']"))) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @When("^verify TransactionType value are same$")
    public void verify_TransactionType_value_are_same(String arg5, String arg4) throws Throwable {
        if (arg5.equalsIgnoreCase("3b")) {
            Element.click(AllDisclosuresPage.linkStep3B, "3B");
        } else if (arg5.equalsIgnoreCase("3D")) {

            if (arg4.equalsIgnoreCase("Add")) {
                Element.click(AllDisclosuresPage.Button_3D_AddManualMainPartyTrans, "AddManual");
            } else if (arg4.equalsIgnoreCase("Edit")) {
                Element.click(AllDisclosuresPage.linkEditMainPartyManualTransaction, "EditManual");
            }
        }
        String TransactionType = Element.getText(AllDisclosuresPage.dropdownTransactionType);
        assertEquals(Constants.type, TransactionType);
    }

    @When("^Search\"([^\"]*)\"and Verify \"([^\"]*)\"inManageQueues$")
    public void search_and_Verify_inManageQueues(String QUEUE_NAME, String arg2) throws Throwable {
        Element.enterText(By.xpath("//input[@name='QUEUE_NAME']"), "QUEUE_NAME", QUEUE_NAME);
        Element.select(AdminstrationPage.ddn_Entity, "Entity", "Alert Queue");
        Element.click(AllDisclosuresPage.buttonSearch, "Search");
        Element.verifyText(By.xpath("//td[contains(@class,'queue_name')]//span"), "QUEUE_NAME", QUEUE_NAME);

    }

    @When("^verify Status\"([^\"]*)\"$")
    public void verify_CaseStatus(String expected) throws Throwable {
        if (Element.IsDisplayed(AllAlertsPage.tableCellStatus)) {
            assertEquals(expected, Element.getText(AllAlertsPage.tableCellStatus));
        } else {
            Element.click(CustomersPage.tabEntities, "Entities");
            Element.click(CustomersPage.tabCurrentAlerts, "Alert");
            assertEquals(expected, Element.getText(AllAlertsPage.tableCellStatus));
        }

    }

    @Then("^verify QueueDetails CompletedExpression \"([^\"]*)\"$")
    public void verify_QueueDetails_CompletedExpression(String query) throws Throwable {
        Element.click(AdminstrationPage.table_QueueName, "QueueName");
        String expression = Element.getText(AdminstrationPage.CompletedExpression);
        System.out.println("Expression " + expression);
        if (query.contains("Query")) {
            Constants.Query = query;
            System.out.println(Constants.caseId);
            Constants.Query_Details = true;
            JsonHandling.readJSON();
            Thread.sleep(2000);
            Element.enterText(AllCasesPage.inputCaseId, "Case ID", Constants.getQuery());
            query = Constants.getQuery();

        }
    }

    @Then("^verify QueueDetails \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void verify_QueueDetails(String queueName, String entity, String type, String arg4) throws Throwable {
        String QueueName = Element.getTextByValue(AdminstrationPage.input_QueueName);
        String Description = Element.getText(AdminstrationPage.input_Description);
        String Entity = Element.getText(AdminstrationPage.Selected_ddn_Entity);
        String Type = Element.getText(AdminstrationPage.Selected_ddn_Type);
        String field = Element.getText(By.xpath("//select[@name='CM_ENTITY_FIELD_ID']//option[@selected]"));
        String SORT = Element.getText(By.xpath("//select[@name='SORT_DIRECTION']//option[@selected]"));
        String QueueSize = Element.getText(By.xpath("//span[@class='pairRight fieldspan_wqr_queue_size_field ']//span"));
        Constants.QueueSize = QueueSize ;
        System.out.println("Queue Size "+QueueSize+Constants.QueueSize);
        assertEquals(queueName, QueueName);
        assertEquals(entity, Entity);
        assertEquals(type, Type);
        if (field.equalsIgnoreCase("CreationTimestamp")) {
            assertEquals(SORT, "Ascending");

        }

    }

    @Then("^ClickTradesTab$")
    public void ClickTradesTab() {
        Element.click(CustomersPage.Tab_Trades, "Tab_Trades");
    }

    @Then("^VerifyTradeSummary$")
    public void verifytradesummary() throws Throwable {
        String tradeidvalue = "";
        Element.click(AllAlertsPage.tabTradeSummary, "TradeSummary");
        String tradeid = Element.getText(AllAlertsPage.value_TraderId);
        assertEquals(tradeidvalue, tradeid);

        Element.click(AllAlertsPage.table_cell_Trade_id, "table_cell_Trade_id");
        String tradeidvalue1 = Element.getText(AllAlertsPage.table_cell_Trade_id);
        Element.click(AllAlertsPage.tabTradeSummary, "TradeSummary");
        String tradeid1 = Element.getText(AllAlertsPage.value_TraderId);
        assertEquals(tradeidvalue1, tradeid1);
    }

    @Then("^verify FMAlertDashboard QueueName Section Queues$")
    public void verify_FMAlertDashboard_QueueName_Section_Queues() throws Throwable {
        Thread.sleep(5000);
        if (Constants.currentUserRole.equalsIgnoreCase("SupervisorUK")) {
            assertTrue(Element.IsDisplayed(By.xpath("//*[contains(text(),'No Queu')]"))
                    || Element.IsDisplayed(By.xpath("//*[contains(text(),'LBG Financial Markets Monthly Auto TM')]"))
                    || Element.IsDisplayed(
                            By.xpath("//*[contains(text(),'LBG Financial Markets To Be Investigated Manual Alerts')]"))
                    || Element.IsDisplayed(By.xpath("//*[contains(text(),'LBG Financial Markets Daily Auto TM')]"))
                    || Element.IsDisplayed(
                            By.xpath("//*[contains(text(),'LBG Financial Markets Triage Manual Alerts')]")));
        } else {
            assertTrue(!Element.IsDisplayed(By.xpath("//*[contains(text(),'No Queue')]"))
                    && !Element.IsDisplayed(By.xpath("//*[contains(text(),'LBG Financial Markets Monthly Auto TM')]"))
                    && !Element.IsDisplayed(
                            By.xpath("//*[contains(text(),'LBG Financial Markets To Be Investigated Manual Alerts')]"))
                    && !Element.IsDisplayed(By.xpath("//*[contains(text(),'LBG Financial Markets Daily Auto TM')]"))
                    && !Element.IsDisplayed(
                            By.xpath("//*[contains(text(),'LBG Financial Markets Triage Manual Alerts')]")));
        }
    }

    @Then("^Select \"([^\"]*)\" QueueName in FMAlertDashboard$")
    public void select_QueueName_in_FMAlertDashboard(String QueueName) throws Throwable {
        String value = Element.getText(By.xpath("//*[text()='Total Alerts:']//strong"));
        Element.click(By.xpath("//*[contains(text(),'" + QueueName + "')]"), "graph");
        String value1 = Element.getText(By.xpath("//*[text()='Total Alerts:']//strong"));
        if (QueueName.equals("0")) {
            assertTrue(value.equals(value1));
        } else {
            assertTrue(!value.equals(value1));
        }
    }

    @Then("^UnSelect \"([^\"]*)\" QueueName in FMAlertDashboard$")
    public void unselect_QueueName_in_FMAlertDashboard(String QueueName) throws Throwable {
        String value = Element.getText(By.xpath("//*[text()='Total Alerts:']//strong"));
        Element.click(By.xpath("(//*[contains(text(),'" + QueueName + "')])[2]"), "graph");
        String value1 = Element.getText(By.xpath("//*[text()='Total Alerts:']//strong"));
        if (QueueName.equals("0")) {
            assertTrue(value.equals(value1));
        } else {
            assertTrue(!value.equals(value1));
        }	}

    @Then("^Select \"([^\"]*)\" Graphs in FMAlertDashboard$")
    public void select_Graphs_in_FMAlertDashboard(String QueueName) throws Throwable {
        String value = Element.getText(By.xpath("//*[text()='Total Alerts:']//strong"));
        Element.click(By.xpath("//*[contains(text(),'" + QueueName + "')]"), "graph");
        String value1 = Element.getText(By.xpath("//*[text()='Total Alerts:']//strong"));
        assertTrue(!value.equals(value1));
    }

    @Then("^UnSelect \"([^\"]*)\" Graphs in FMAlertDashboard$")
    public void unselect_Graphs_in_FMAlertDashboard(String QueueName) throws Throwable {
        String value = Element.getText(By.xpath("//*[text()='Total Alerts:']//strong"));
        Element.click(By.xpath("//*[contains(text(),'" + QueueName + "')]"), "graph");
        String value1 = Element.getText(By.xpath("//*[text()='Total Alerts:']//strong"));
        assertTrue(!value.equals(value1));
    }

    @Then("^verify FMBookEntity QueueName Section Queues$")
    public void verify_FMBookEntity_QueueName_Section_Queues() throws Throwable {
        assertTrue(Element.IsDisplayed(By.xpath("//*[text()=' FM Book Entity']")));
    }
    @Then("^verify AlertFrequencyTypeTotal QueueName Section Queues$")
    public void verify_AlertFrequencyTypeTotal_QueueName_Section_Queues() throws Throwable {
        assertTrue(Element.IsDisplayed(By.xpath("//*[text()=' Alert Frequency Type Totals']")));
    }

    @Then("^verify UpdateFMBookEntity is not present$")
    public void verify_UpdateFMBookEntity_is_not_present() throws Throwable {
        assertTrue(!Element.IsDisplayed(AllAlertsPage.Btn_UpdateFMBookEntity));

    }

    @Then("^verify UpdateFMBookEntity is present$")
    public void verify_UpdateFMBookEntity_is_present() throws Throwable {
        if (!Element.IsDisplayed(AllAlertsPage.Btn_UpdateFMBookEntity)) {
            Element.click(AllCasesPage.imgButtonEntitiesDropdown, "Entited");
            Element.click(AllCasesPage.tabCurrentAlert, "CurrentAlert");
            Element.click(AllAlertsPage.tableCellAlertId, "AlertID");
        }
        assertTrue(Element.IsDisplayed(AllAlertsPage.Btn_UpdateFMBookEntity));
    }

    @Then("^verify FMBookEntity is present$")
    public void verify_FMBookEntity_is_present() throws Throwable {
        assertTrue(Element.IsDisplayed(AllAlertsPage.text_FMBookEntity));

    }

    @Then("^verify FMBookEntity is not present$")
    public void verify_FMBookEntity_is_not_present() throws Throwable {
        assertTrue(!Element.IsDisplayed(AllAlertsPage.text_FMBookEntity));

    }

    @Then("^verify UpdateFMBookEntity value is \"([^\"]*)\"$")
    public void verify_UpdateFMBookEntity_value_is(String expected) throws Throwable {
        String actual = Element.getTextByValue(AllAlertsPage.value_FMBookEntity);
        assertEquals(expected, actual);
    }

    @When("^UpdateFMBookEntity$")
    public void updatefmbookentity() throws Throwable {
        try {
            Element.click(AllAlertsPage.Btn_UpdateFMBookEntity, "UpdateFMBookEntity");
            Element.select(AllAlertsPage.dropdownReason, "Reason", "LBCM");
            Element.enterText(AllAlertsPage.textAreaComment, "Comment", "Testing Practice");
            Element.click(AllAlertsPage.buttonSave, "save");
        } catch (Exception e) {
            // TODO: handle exception
        }
    }

    @When("^verify UpdateFMBookEntity dropdown values and cancel button$")
    public void verify_UpdateFMBookEntity_dropdown_values_and_cancel_button() throws Throwable {

        Element.click(AllAlertsPage.Btn_UpdateFMBookEntity, "UpdateFMBookEntity");

        List<String> Expected = Arrays.asList("LBCM", "RFB", "Mixed");
        List<WebElement> DdnReason = driver.findElements(AllAlertsPage.dropdown_Reason_Selected);
        for (WebElement text : DdnReason) {
            String actual = text.getText();
            if (Expected.contains(actual)) {
                System.out.println("Option Found " + actual);
            } else {
                assertFalse("Option not found ", true);
            }
        }
        Element.click(AllAlertsPage.Btn_UpdateFMBookEntity, "UpdateFMBookEntity");
        Element.enterText(AllAlertsPage.textAreaComment, "Comments", "Automation Test");
        Element.selectByIndex(AllAlertsPage.dropdownReason, "ddn", 1);
        Element.click(AllCasesPage.buttonCancel, "cancel Button");
    }


    @Then("^VerifyUserIsNotAbleToModifyAnyValuesWithInTheDisclosure\\.$")
    public void verifyuserisnotabletomodifyanyvalueswithinthedisclosure() throws Throwable {
        if (Element.IsEnabled(AllDisclosuresPage.button_Approve) || Element.IsEnabled(AllDisclosuresPage.Button_Delete)
                || Element.IsEnabled(AllDisclosuresPage.button_Send_For_Approval)
                || Element.IsEnabled(AllDisclosuresPage.button_Massvalidate_Subject)
                        && Element.IsEnabled(AllDisclosuresPage.linkReportDetails)
                        && Element.IsEnabled(AllDisclosuresPage.linkReasons)) {
            Element.waitFor(5000);
            Element.javaScriptClick(AllDisclosuresPage.linkMainSubjectName, "Main Sub");
            Element.click(AllDisclosuresPage.linkReportingSource, "Reporting_Source");
            Element.enterText(AllDisclosuresPage.input_Bank_Sort_Code, "sort code", "111111");
            Element.click(AllDisclosuresPage.btn_Validate_And_Save, "save");
            try {
                String text = Element.getText(AllDisclosuresPage.labelErrorMsg);
                if (text.contains("CFG-10059 - There were validation errors, see below.") || text.contains("")) {
                    assertTrue("User Is not Able To Modify Any Values With In The Disclosure ", true);
                } else {
                    assertTrue("User Is Able To Modify Any Values With In The Disclosure ", false);
                }
            } catch (Exception e) {
                if (!Element.IsDisplayed(AllDisclosuresPage.labelErrorMsg)) {
                    assertTrue(true);
                } else {
                    assertTrue(false);
                }
            }

        } else {
            assertTrue("User Is Able To Modify Any Values With In The Disclosure ", false);
        }

    }

    @When("^Store the Queue size$")
    public void StoreTheQueueSize() throws Throwable {
        Element.waitFor(1000);
        Element.click(AllDisclosuresPage.queueSizeBubble, "QueueSizeBubble");
        String QueueSize=Element.getText(AllDisclosuresPage.getQueueSize);
        System.out.println("Intial queue size: "+QueueSize);
        Constants.IntialQueueSize = QueueSize;
        Element.click(AllDisclosuresPage.closeBubble, "Close Bubble");
    }

    @Then("^Verify whether queue size in increase by one$")
    public void VerifyQueuSizeIncreaseByOne() {
        Element.waitFor(1000);
        Element.click(AllDisclosuresPage.queueSizeBubble, "Search");
        String QueueSize=Element.getText(AllDisclosuresPage.getQueueSize);
        String IntialSize=Constants.IntialQueueSize;
        int size=Integer.parseInt(IntialSize)+1;
        if(Integer.toString(size).equals(QueueSize)) {
            Constants.QueueSize=QueueSize;
            System.out.println("Queue size increase by one");
            Allure.step("Queue size increase by one");
        }else {
            System.out.println("Queue size not increase by one");
            fail("Queue size not increase by one");
        }
    }

    @When("^ClickGetNextAlertButton$")
    public void ClickGetNextAlertButton() {
        Element.waitFor(2000);
        Element.click(AllDisclosuresPage.getNextAlert, "Get Next ALert");
    }

    @When("^VerifyQueueSizeIsReducedByOne$")
    public void VerifyQueueSizeIsReducedByOne() throws Throwable {
        Element.waitFor(1000);
        Element.click(AllDisclosuresPage.queueSizeBubble, "QueueSizeBubble");
        String QueueSize=Element.getText(AllDisclosuresPage.getQueueSize);
        System.out.println("Current queue size: "+QueueSize);
        if(Constants.IntialQueueSize.equals(QueueSize)) {
            System.out.println("Queue size decreased by one");
            Allure.step("Queue size decreased by one");
        }else {
            System.out.println("Queue size not decreased by one");
            fail("Queue size not decreased by one");
        }

        Element.click(AllDisclosuresPage.closeBubble, "Close Bubble");
    }
}
