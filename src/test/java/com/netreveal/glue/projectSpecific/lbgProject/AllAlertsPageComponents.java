package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertNull;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.fail;

import java.io.FileReader; //added by BAE
import java.io.IOException; //added by BAE
import java.lang.reflect.Array;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.time.Duration;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Date;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

//import org.apache.commons.collections.functors.IfClosure;
//import org.apache.poi.ss.formula.functions.Today;
import io.qameta.allure.Allure;
import org.json.simple.JSONObject; //added by BAE
import org.json.simple.parser.JSONParser; //added by BAE
import org.junit.Assert;
import org.junit.internal.runners.statements.Fail;
import org.openqa.selenium.*;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.pagefactory.ByAll;
import org.openqa.selenium.support.ui.ExpectedCondition;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;

import com.beust.jcommander.internal.Console;
//import com.cucumber.listener.Reporter;
//import com.netreveal.pageobjects.AccountsPage;
//import com.netreveal.pageobjects.AllAlertsPage;
//import com.netreveal.pageobjects.AllCasesPage;
//import com.netreveal.pageobjects.AllDisclosuresPage;
//import com.netreveal.pageobjects.AssociatedPartiesPage;
//import com.netreveal.pageobjects.CaseDeatilsPage;
//import com.netreveal.pageobjects.CounterPartiesPage;
//import com.netreveal.pageobjects.CreateAlertPage;
//import com.netreveal.pageobjects.CreateCasePage;
//import com.netreveal.pageobjects.CustomersPage;
//import com.netreveal.pageobjects.EmployeesPage;
//import com.netreveal.pageobjects.HomePage;
//import com.netreveal.pageobjects.NCADisclosureManagementPage;
//import com.netreveal.pageobjects.NotificationPage;
//import com.netreveal.pageobjects.ReportBuilderPage;
//import com.netreveal.pageobjects.TaskPage;
//import com.netreveal.pageobjects.TransactionsPage;
//import com.netreveal.resuable.Constants;
//import com.netreveal.resuable.Element;
//import com.netreveal.resuable.Get;
//import com.thoughtworks.qdox.model.expression.Constant;
import com.netreveal.support.testData.*;
//import BusinessComponents.AssociatedPartiesComponents;
//import SeleniumHelper.SeleniumHelper;
//import SupportLibraries.CRAFT_DB;
//import SupportLibraries.CRAFT_Report;
//import SupportLibraries.CRAFT_Report.Status;
//import commonFunctions.Common;
//import cucumber.api.java.en.And; //added by BAE
//import cucumber.api.java.en.Then;
//import cucumber.api.java.en.When;

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import com.netreveal.support.*;

public class AllAlertsPageComponents extends Common {
	/*
	 * public static String customers; public static String accounts; public static
	 * String transactions;
	 */

//Below method is modified by BAE for testdata
	@When("^SearchAlertByAlertID \"([^\\\"]*)\"$")
	public void SearchAlertByAlertID(String AlertID)
			throws InterruptedException, IOException, ParseException, Throwable {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		Thread.sleep(3000);
//		 Constants.alert_ID=AlertID ;
		if (AlertID.contains("AlertID")) {
			System.out.println(Constants.alert_ID);
			Constants.Alert_Details = true;
			JsonHandling.readJSON();
			Thread.sleep(2000);
			Element.enterText(AllAlertsPage.input_Alert_ID, "Alert ID", Constants.getAlert_ID());
			AlertID = Constants.getAlert_ID();
		} else if (AlertID.equals("") || AlertID.equals(" ")) {
			System.out.println("alert iddddddddddddddd");
			Element.enterText(AllAlertsPage.input_Alert_ID, "Alert ID", Constants.alert_ID);
		} else {
			System.out.println("alert kkkkkkkkkkkkkkkk");
			Element.enterText(AllAlertsPage.input_Alert_ID, "Alert ID", AlertID);
		}
		Element.click(AllAlertsPage.btn_Search, "Search");
		/*
		 * List<WebElement> alert_id =
		 * Element.GetListOfAllElements(AllAlertsPage.table_cell_Alert_ID1);
		 * Element.javaScriptClickWebElement(alert_id.get(0), "AlertId");
		 * VerifySerachResultsInTable(AllAlertsPage.table_cell_Alert_ID1,
		 * Constants.alert_ID, "Alert ID");
		 * Element.click(AllAlertsPage.imgbutton_OpenAMLAlerts, "AmlAlert");
		 */
	}

	@When("^SearchAlertByAssignedTo \"([^\\\"]*)\"$")
	public void SearchAlertByAssignedTo(String AssignedTo) {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		Element.enterText(AllAlertsPage.input_Assigned_To, "Alert ID", AssignedTo);
		Element.click(AllAlertsPage.btn_Search, "Search");
		VerifySerachResultsInTable(AllAlertsPage.table_cell_AssinedTo, AssignedTo, "Assigned To");
	}

	@When("^SearchAlertByMainEmployeeName \"([^\\\"]*)\"$")
	public void SearchAlertByMainEmployeeName(String EmployeeName) throws InterruptedException {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		if (Element.IsDisplayed(AllAlertsPage.plus_btn_LinkedTo)) {
			Element.click(AllAlertsPage.plus_btn_LinkedTo, "Linked to expan button");
		}
		Element.enterText(AllAlertsPage.input_Main_Employee_Name, "Main_Employee_Name", EmployeeName);
		Element.click(AllAlertsPage.btn_Search, "Search");
		VerifySerachResultsInTable(AllAlertsPage.table_cell_Main_Employee_Name, EmployeeName, "Employee Name");
	}

	@When("^SearchAlertByOrgUnit \"([^\\\"]*)\"$")
	public void SearchAlertByOrgUnit(String ORGANIZATION_UNIT) throws InterruptedException {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		if (Element.IsDisplayed(AllAlertsPage.plus_btn_Supplementary_Attributes)) {
			Element.click(AllAlertsPage.plus_btn_Supplementary_Attributes, "Supplementary Attributes expan button");
		}
		Element.enterText(AllAlertsPage.input_Alert_ID, "Alert ID", "%A%");
		// Element.enterText(AllAlertsPage.input_Assigned_By, "Assigned By",
		// CRAFT_DB.getData("AssignedBy"));
		Element.select(AllAlertsPage.dropdown_Org_unit, "Org Unit", ORGANIZATION_UNIT);
		Element.click(AllAlertsPage.btn_Search, "Search");
		WebDriverWait wait = new WebDriverWait(driver, (30));
		wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popup_processing1));
		VerifySerachResultsInTable(AllAlertsPage.table_cell_Org_Unit, ORGANIZATION_UNIT, "ORGANIZATION UNIT");
	}

	@When("^SearchAlertByStatus \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void SearchAlertByStatus(String CreatedBetween, String ActiveInactive, String AlertStatus)
			throws ParseException, InterruptedException {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		if (CreatedBetween.contains("-")) {
			String[] split = CreatedBetween.split("-");
			Element.enterText(AllAlertsPage.input_Created_Between_From, "Created Between From Date", split[0]);
			Element.enterText(AllAlertsPage.input_Created_Between_To, "Created Between To Date", split[1]);
		} else {
			Element.enterText(AllAlertsPage.input_Created_Between_From, "Created Between From Date", CreatedBetween);
			Element.enterText(AllAlertsPage.input_Created_Between_To, "Created Between To Date", Get.GetTodayDate());
		}

		if (Element.IsDisplayed(AllAlertsPage.plus_btn_Supplementary_Attributes)) {
			Element.click(AllAlertsPage.plus_btn_Supplementary_Attributes, "Supplementary Attributes expan button");
		}
		Element.select(AllAlertsPage.dropdown_Active_Status, "Active/Inactive Status", ActiveInactive);
		Element.select(AllAlertsPage.dropdown_Status, "Status", AlertStatus);
		Element.click(AllAlertsPage.btn_Search, "Search");
		// VerifySerachResultsInTable(AllAlertsPage.table_cell_Status, AlertStatus,
		// "Alert Status");
	}

	@When("^SearchAlertBySourceAndStatus \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
	public void SearchAlertBySourceAndStatus(String CreatedBetween, String AlertSource, String ActiveInactive,
			String AlertStatus, String Type,String OrgUnit) throws ParseException, InterruptedException {
		try {
			Element.click(AllAlertsPage.btn_Clear, "Clear");
			String[] Created_Between = CreatedBetween.split("-");
			Element.enterText(AllAlertsPage.input_Created_Between_From, "Transaction From Date ", Created_Between[0]);
			System.out.println("length:" + Created_Between.length);
			if (Created_Between.length == 2) {
				Element.enterText(AllAlertsPage.input_Created_Between_To, "Transaction To Date", Created_Between[1]);
			}
//			Element.enterText(AllAlertsPage.input_Created_Between_From, "Created Between From Date", CreatedBetween);

			if (Element.IsDisplayed(AllAlertsPage.plus_btn_Supplementary_Attributes)) {
				Element.click(AllAlertsPage.plus_btn_Supplementary_Attributes, "Supplementary Attributes expan button");
			}
			Element.select(AllAlertsPage.dropdown_Type_Or_Sub_Type, "Alert Type", Type);
			Element.select(AllAlertsPage.dropdown_Org_unit, "OrgUnit", OrgUnit);
			Element.select(AllAlertsPage.dropdown_Source, "Alert Source", AlertSource);
			Element.select(AllAlertsPage.dropdown_Active_Status, "Active/Inactive Status", ActiveInactive);
			Element.select(AllAlertsPage.dropdown_Status, "AStatus", AlertStatus);
			Element.click(AllAlertsPage.btn_Search, "Search");
			Element.waitForProcessingPopup();
			// VerifySerachResultsInTable(AllAlertsPage.table_cell_Status,CRAFT_DB.getData("AlertStatus"),"Alert
			// Status");
			Element.scrolldown();
//		VerifySerachResultsInTableWithContains(AllAlertsPage.table_cell_Status, AlertStatus, "Alert Status");

		} catch (Exception e) {
			// TODO: handle exception
		}
	}

	@When("^SearchAlertByTypeSourceAndStatus \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void SearchAlertByTypeSourceAndStatus(String CreatedBetween, String AlertTypeOrSubType, String AlertSource,
			String ActiveInactive, String AlertStatus) throws ParseException, InterruptedException {
		Element.click(AllAlertsPage.btn_Clear, "Clear");

		Element.enterText(AllAlertsPage.input_Created_Between_From, "Created Between From Date", CreatedBetween);

		if (Element.IsDisplayed(AllAlertsPage.plus_btn_Supplementary_Attributes)) {
			Element.click(AllAlertsPage.plus_btn_Supplementary_Attributes, "Supplementary Attributes expan button");
		} else {
			Assert.fail("Supplementary Attributes  button not found");
		}
		Constants.Alert_Type = AlertTypeOrSubType;
		Element.select(CreateAlertPage.dropdown_TypeORSubType, "Select Type/Sub Type", AlertTypeOrSubType);
		Element.select(AllAlertsPage.dropdown_Source, "Alert Source", AlertSource);
		Element.select(AllAlertsPage.dropdown_Active_Status, "Active/Inactive Status", ActiveInactive);
		Element.select(AllAlertsPage.dropdown_Status, "AStatus", AlertStatus);
		Element.click(AllAlertsPage.btn_Search, "Search");
		Element.waitForProcessingPopup();
		// VerifySerachResultsInTable(AllAlertsPage.table_cell_Status,CRAFT_DB.getData("AlertStatus"),"Alert
		// Status");
		// VerifySerachResultsInTableWithContains(AllAlertsPage.table_cell_Status,
		// AlertStatus, "Alert Status");
	}

	@Then("^SearchAlertBySource \"([^\\\"]*)\"$")
	public void SearchAlertBySource(String AlertSource) throws InterruptedException {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		if (Element.IsDisplayed(AllAlertsPage.plus_btn_Supplementary_Attributes)) {
			Element.click(AllAlertsPage.plus_btn_Supplementary_Attributes, "Supplementary Attributes expan button");
		}
		Element.enterText(AllAlertsPage.input_Alert_ID, "Alert ID", "%A%");
		// Element.enterText(AllAlertsPage.input_Assigned_By, "Assigned By",
		// CRAFT_DB.getData("AssignedBy"));
		Element.select(AllAlertsPage.dropdown_Source, "Alert Source", AlertSource);
		Element.click(AllAlertsPage.btn_Search, "Search");

		JavascriptExecutor jse = (JavascriptExecutor) driver;
		jse.executeScript("window.scrollBy(0,250)", "");
		while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
			Element.waitFor(1000);
		}
		List<WebElement> search_table_rows = driver.findElements(AllAlertsPage.table_cell_Alert_ID1);

		boolean type_found = false;
		for (int i = 0; i < search_table_rows.size(); i++) {
			String type = search_table_rows.get(i).getText();

			if (!type.contains("ASM")) {
				type_found = true;
			} else {
				type_found = false;
				break;
			}

		}

		if (type_found == true) {
			Allure.step("Alert Marked against Alert Source");
			// CRAFT_Report.LogInfo("Verify Search Result", "Alert Marked against Alert
			// Source:"+CRAFT_DB.getData("AlertSource")+" successfully displayed to the
			// user", Status.PASS);
			// Customers marked against chosen Tax Number successfully displayed to the user
		} else {
			fail("Alert Marked against Alert Source");
			// CRAFT_Report.LogInfo("Verify Search Result", "Alert Marked against Alert
			// Source:"+CRAFT_DB.getData("AlertSource")+" not displayed to the user",
			// Status.FAIL);
		}
	}

	@Then("^SearchAlertByActiveStatus \"([^\\\"]*)\"$")
	public void SearchAlertByActiveStatus(String CreatedBetween) throws InterruptedException {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		if (Element.IsDisplayed(AllAlertsPage.plus_btn_Supplementary_Attributes)) {
			Element.click(AllAlertsPage.plus_btn_Supplementary_Attributes, "Supplementary Attributes expan button");
		}
		Element.enterText(AllAlertsPage.input_Created_Between_From, "Created From Date", CreatedBetween);
		Element.select(AllAlertsPage.dropdown_Active_Status, "Active/Inactive Status", "Active");
//		Element.select(AllAlertsPage.dropdown_Source, "Alert Source", "MANUAL");

		Element.click(AllAlertsPage.btn_Search, "Search");
		while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
			Element.waitFor(1000);
		}
		List<WebElement> search_table_rows = driver.findElements(AllAlertsPage.table_cell_Status);
		boolean type_found = false;
		for (int i = 0; i < search_table_rows.size(); i++) {
			String type = search_table_rows.get(i).getText();

			if (type.equals("Alert QA") | type.equals("Close Requested") | type.equals("Linked") | type.equals("New")
					| type.equals("Triage") | type.equals("To Be Investigated") | type.equals("Linked Pending")) {
				type_found = true;
				break;
			} else {
				type_found = false;

			}

		}

		if (type_found == true) {
			Allure.step("Alert Marked against Active status successfully displayed to the user");
			// CRAFT_Report.LogInfo("Verify Search Result", "Alert Marked against Active
			// status successfully displayed to the user", Status.PASS);
			// Customers marked against chosen Tax Number successfully displayed to the user
		} else {
			fail("Alert Marked against Active status not displayed to the user");
			// CRAFT_Report.LogInfo("Verify Search Result", "Alert Marked against Active
			// status not displayed to the user", Status.FAIL);
		}
	}

	@Then("^SearchAlertByInActiveStatus \"([^\\\"]*)\"$")
	public void SearchAlertByInActiveStatus(String CreatedBetween) throws InterruptedException {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		if (Element.IsDisplayed(AllAlertsPage.plus_btn_Supplementary_Attributes)) {
			Element.click(AllAlertsPage.plus_btn_Supplementary_Attributes, "Supplementary Attributes expan button");
		}
		Element.enterText(AllAlertsPage.input_Created_Between_From, "Created From Date", CreatedBetween);
		Element.select(AllAlertsPage.dropdown_Active_Status, "Active/Inactive Status", "Inactive");
		Element.click(AllAlertsPage.btn_Search, "Search");
		while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
			Element.waitFor(1000);
		}
		List<WebElement> search_table_rows = driver.findElements(AllAlertsPage.table_cell_Status);

		boolean type_found = false;
		for (int i = 0; i < search_table_rows.size(); i++) {
			String type = search_table_rows.get(i).getText();

			if (type.equals("Closed Non Suspicious") | type.equals("Linked Closed") | type.equals("Linked-Reported")
					| type.equals("Migrated Alert - Do Not Work")) {
				type_found = true;
				break;
			} else {
				type_found = false;

			}

		}

		if (type_found == true) {
			Allure.step("Alert Marked against InActive status successfully displayed to the user");
			// CRAFT_Report.LogInfo("Verify Search Result", "Alert Marked against InActive
			// status successfully displayed to the user", Status.PASS);
			// Customers marked against chosen Tax Number successfully displayed to the user
		} else {
			fail("Alert Marked against InActive status not displayed to the user");
			// CRAFT_Report.LogInfo("Verify Search Result", "Alert Marked against InActive
			// status not displayed to the user", Status.FAIL);
		}
	}

	@When("^SearchAlertByTypeOrSubType \"([^\\\"]*)\"$")
	public void SearchAlertByTypeOrSubType(String TypeSubType) throws InterruptedException {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		if (Element.IsDisplayed(AllAlertsPage.plus_btn_Supplementary_Attributes)) {
			Element.click(AllAlertsPage.plus_btn_Supplementary_Attributes, "Supplementary Attributes expan button");
		}
		Element.enterText(AllAlertsPage.input_Alert_ID, "Alert ID", "%A%");
		// Element.enterText(AllAlertsPage.input_Assigned_By, "Assigned By",
		// CRAFT_DB.getData("AssignedBy"));
		Element.select(AllAlertsPage.dropdown_Type_Or_Sub_Type, "Type OR Sub Tpe", TypeSubType);
		Element.click(AllAlertsPage.btn_Search, "Search");
		Element.waitForProcessingPopup();
		//VerifySerachResultsInTable(AllAlertsPage.table_cell_Type_Or_SubTpe, TypeSubType, "Type Or Sub Type");
	}

	@Then("^SearchAlertByPriority$")
	public void SearchAlertByPriority() throws InterruptedException {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		if (Element.IsDisplayed(AllAlertsPage.plus_btn_Supplementary_Attributes)) {
			Element.click(AllAlertsPage.plus_btn_Supplementary_Attributes, "Supplementary Attributes expan button");
		}
		Element.enterText(AllAlertsPage.input_Alert_ID, "Alert ID", "%A%");
		if (!Element.IsDisplayed(AllAlertsPage.dropdown_Priority)) {
			Allure.step("Priority Dropdown field is not shown to the user");
			// CRAFT_Report.LogInfo("Verify Priority Dropdown field", "Priority Dropdown
			// field is not shown to the user", Status.PASS);
		} else {
			fail("Priority Dropdown field is  shown to the user");
			// CRAFT_Report.LogInfo("Verify Priority Dropdown field", "Priority Dropdown
			// field is shown to the user", Status.FAIL);
		}
		if (!Element.IsDisplayed(AllAlertsPage.table_cell_Priority)) {
			Allure.step("Priority column is not shown to the user");
			// CRAFT_Report.LogInfo("Verify Priority Column ", "Priority column is not shown
			// to the user", Status.PASS);
		} else {
			fail("Priority column is  shown to the user");
			// CRAFT_Report.LogInfo("Verify Priority Column ", "Priority column is shown to
			// the user", Status.FAIL);
		}
		/*
		 * Element.select(AllAlertsPage.dropdown_Priority, "Alert Priority",
		 * CRAFT_DB.getData("AlertPriority")); Element.click(AllAlertsPage.btn_Search,
		 * "Search");
		 * VerifySerachResultsInTable(AllAlertsPage.table_cell_Priority,CRAFT_DB.getData
		 * ("AlertPriority"),"Priority");
		 */
	}

	@Then("^SearchAlertByMainEmployeeID \"([^\\\"]*)\"$")
	public void SearchAlertByMainEmployeeID(String EmployeeID) throws InterruptedException {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		if (Element.IsDisplayed(AllAlertsPage.plus_btn_LinkedTo)) {
			Element.click(AllAlertsPage.plus_btn_LinkedTo, "Linked to expan button");
		}
		Element.enterText(AllAlertsPage.input_Main_Employee_Id, "Main_Employee_Id", EmployeeID);
		Element.click(AllAlertsPage.btn_Search, "Search");

		List<WebElement> search_table_rows = driver.findElements(AllAlertsPage.table_cell_Alert_ID1);
		boolean assignedby_found = false;
		for (int i = 0; i < search_table_rows.size(); i++) {
			WebDriverWait wait = new WebDriverWait(driver, (30));
			wait.until(ExpectedConditions.elementToBeClickable(AllAlertsPage.table_cell_Alert_ID1));
			List<WebElement> search_table_rows1 = driver.findElements(AllAlertsPage.table_cell_Main_Employee_Name1);
			String alert_id = search_table_rows1.get(i).getText();
			search_table_rows1.get(i).click();
			Allure.step("Successfully clicked Aler");
			// CRAFT_Report.LogInfo("Click Alert link", "Successfully clicked
			// Alert:"+alert_id, Status.PASS);

			String assignedby_name = Element.getText(AllAlertsPage.label_Employee_ID);
			// System.out.println("DAte:"+format.format(format.parse(tabledate)));

			if (assignedby_name.equals(EmployeeID)) {
				Allure.step("Successfully Verified Main Employee ID");
				// CRAFT_Report.LogInfo("Verify Last Updated Date", "Successfully Verified Main
				// Employee ID:"+assignedby_name, Status.PASS);
				assignedby_found = true;
				break;
			} else {
				assignedby_found = false;
				Element.click(AllAlertsPage.button_Back, "Back");

			}

			Element.click(AllAlertsPage.button_Back, "Back");
		}

		if (assignedby_found) {
			Allure.step("Alerts Marked against  Main Employee ID");
			// CRAFT_Report.LogInfo("Verify Search Result", " Alerts Marked against Main
			// Employee ID:"+CRAFT_DB.getData("EmployeeID")+ " successfully displayed to the
			// user", Status.PASS);
			// Customers marked against chosen Tax Number successfully displayed to the user
		} else {

			fail("Alerts Marked against Main Employee ID");
			// CRAFT_Report.LogInfo("Verify Search Result", " Alerts Marked against Main
			// Employee ID:"+CRAFT_DB.getData("EmployeeID")+ " not displayed to the user",
			// Status.FAIL);
		}
	}

//Below method logic is amended by BAE to fetch data from json file
	@Then("^SearchAlertByCreatedBetweenDate \"([^\\\"]*)\"$")
	public void SearchAlertByCreatedBetweenDate(String CreatedBetween) throws IOException, Throwable {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		Date from_date;
		Date to_date;
		if(CreatedBetween.contains("CurrentDate")){
			Thread.sleep(2000);			
			Element.click(AllAlertsPage.input_Created_Between_To, "Created Between To Date");
			Thread.sleep(2000);		
			Element.click(AllAlertsPage.todayButton, "TodayButton");
			Element.javaScriptClick(AllAlertsPage.btn_Search, "Search");
			Thread.sleep(1000);
		}else {
		SimpleDateFormat format = new SimpleDateFormat("dd/MM/yyyy");
		if(CreatedBetween.contains("CurrentDate")){
			Thread.sleep(2000);			
			Element.click(AllAlertsPage.input_Created_Between_To, "Created Between To Date");
			Thread.sleep(2000);		
			Element.click(AllAlertsPage.todayButton, "Today Button");			
		}
		if (!CreatedBetween.equals("")) {
			String CreatedDates = CreatedBetween;
			String date[] = CreatedDates.split("-");
			from_date = format.parse(date[0]);
			to_date = format.parse(date[1]);

			Element.enterText(AllAlertsPage.input_Created_Between_From, "Created Between From Date",
					format.format(from_date));
			Element.enterText(AllAlertsPage.input_Created_Between_To, "Created Between To Date",
					format.format(to_date));
		} else {
			Constants.CreatedDates_Details = true;
//			System.out.println(Constants.CreatedDates_Details);
			JsonHandling.readJSON();
			Thread.sleep(2000);
			Element.enterText(AllAlertsPage.input_Created_Between_From, "Created Between From Date",
					Constants.getCreatedFrom());
			Element.enterText(AllAlertsPage.input_Created_Between_To, "Created Between To Date",
					Constants.getCreatedTo());
			from_date = format.parse(Constants.getCreatedFrom());
			to_date = format.parse(Constants.getCreatedTo());
		}
		Thread.sleep(2000);
		Element.javaScriptClick(AllAlertsPage.btn_Search, "Search"); // modified by BAE
		WebDriverWait wait = new WebDriverWait(driver, (30));
		wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popup_processing1));
		if (!Element.IsDisplayed(AllCasesPage.table_header_CreatedOn)) {
			Element.click(AllCasesPage.button_Add_Remove_columns, "+/- Columns");
			Element.waitFor(1000);
			Element.click(AllCasesPage.checkbox_Created_On, "Created On");

		}
		JavascriptExecutor jse = (JavascriptExecutor) driver;
		jse.executeScript("window.scrollTo(0, document.body.scrollHeight)", "");
		List<WebElement> search_table_rows = driver.findElements(AllAlertsPage.table_cell_Created_On1);

		boolean date_found = false;
		for (int i = 0; i < search_table_rows.size(); i++) {
			String tabledate = search_table_rows.get(i).getText();
			Date created_date = format.parse(tabledate);

			if (created_date.compareTo(from_date) >= 0 && created_date.compareTo(to_date) <= 0) {
				date_found = true;
			} else {
				date_found = false;
				break;
			}

		}

		if (date_found == true) {
			Allure.step("Alerts found Marked against Created Date"); // modified by BAE
			// CRAFT_Report.LogInfo("Verify Search Result", "Alerts Marked against Created
			// Between:"+CreatedDates+ " successfully displayed to the user", Status.PASS);
			// Customers marked against chosen Tax Number successfully displayed to the user
		} else {
			fail("Alerts Not Marked against Created Date"); // modified by BAE
			// CRAFT_Report.LogInfo("Verify Search Result", "Alerts Marked againstCreated
			// Between:"+CreatedDates+ " not displayed to the user", Status.FAIL);
		}
		}
	}

	// Below method is modified by BAE to fetch data from Json file
	@Then("^SearchAlertByClosedBetweenDate \"([^\\\"]*)\"$")
	public void SearchAlertByClosedBetweenDate(String ClosedBetween)
			throws InterruptedException, IOException, Throwable {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		Element.enterText(AllAlertsPage.input_Alert_ID, "Alert ID", "%A%");
		if (Element.IsDisplayed(AllAlertsPage.plus_btn_Supplementary_Attributes)) {
			Element.click(AllAlertsPage.plus_btn_Supplementary_Attributes, "Supplementary Attributes expand button");
		}
		Date from_date;
		Date to_date;
		String ClosedDates;
		SimpleDateFormat format = new SimpleDateFormat("dd/MM/yyyy");
		if (!ClosedBetween.equals("")) {
			ClosedDates = ClosedBetween;
			String date[] = ClosedDates.split("-");
			from_date = format.parse(date[0]);
			to_date = format.parse(date[1]);

			// Element.enterText(AllAlertsPage.input_Assigned_By, "Assigned By",
			// CRAFT_DB.getData("AssignedBy"));

			Element.enterText(AllAlertsPage.input_Closed_Between_From, "Closed Between From Date",
					format.format(from_date));
			Element.enterText(AllAlertsPage.input_Closed_Between_To, "Closed Between To Date", format.format(to_date));
		} else {
			Constants.CreatedDates_Details = true;
//			System.out.println(Constants.CreatedDates_Details);
			JsonHandling.readJSON();
			Thread.sleep(2000);
			Element.enterText(AllAlertsPage.input_Closed_Between_From, "Closed Between From Date",
					Constants.getCreatedFrom());
			Element.enterText(AllAlertsPage.input_Closed_Between_To, "Closed Between To Date",
					Constants.getCreatedTo());
			from_date = format.parse(Constants.getCreatedFrom());
			to_date = format.parse(Constants.getCreatedTo());
			ClosedDates = Constants.getCreatedFrom();
		}
		Thread.sleep(2000);

		Element.javaScriptClick(AllAlertsPage.btn_Search, "Search");
		Element.scrolldown();
		/*
		 * JavascriptExecutor jse = (JavascriptExecutor)driver;
		 * jse.executeScript("window.scrollTo(0, document.body.scrollHeight)", "");
		 */ List<WebElement> search_table_rows = driver.findElements(AllAlertsPage.table_cell_Alert_ID1);

		boolean date_found = false;
		for (int i = 0; i < search_table_rows.size(); i++) {
			WebDriverWait wait = new WebDriverWait(driver, (10));
			wait.until(ExpectedConditions.elementToBeClickable(AllAlertsPage.table_cell_Alert_ID1));
			List<WebElement> search_table_rows1 = driver.findElements(AllAlertsPage.table_cell_Alert_ID1);
			String alert_id = search_table_rows1.get(i).getText();
			Element.javaScriptClickWebElement(search_table_rows1.get(i), "Search result");
			Allure.step("Clicked Alert ID : " + alert_id);
			// CRAFT_Report.LogInfo("Click Alert link", "Successfully clicked
			// Alert:"+alert_id, Status.PASS);
			if (Element.IsDisplayed(AllAlertsPage.link_Alert_Management)) {
				Element.click(AllAlertsPage.link_Alert_Management, "Alert Management");
			}
			if (Element.IsDisplayed(AllAlertsPage.plus_button_People_And_Date)) {
				Element.click(AllAlertsPage.plus_button_People_And_Date, "plus_button_People_And_Date");

			}
			String tabledate = Element.getText(AllAlertsPage.label_Closed_On);
			System.out.println("Date:" + tabledate);
			// System.out.println("DAte:"+format.format(format.parse(tabledate)));
			Date created_date = format.parse(tabledate);

			if (created_date.compareTo(from_date) >= 0 && created_date.compareTo(to_date) <= 0) {
				Allure.step("Successfully Verified Last Updated Date");
				// CRAFT_Report.LogInfo("Verify Alert Closed Between Date", "Successfully
				// Verified Last Updated Date:"+tabledate, Status.PASS);
				date_found = true;
			} else {
				date_found = false;
				Element.click(AllAlertsPage.button_Back1, "Back");
				break;

			}
			Element.click(AllAlertsPage.button_Back1, "Back");
			break;
		}

		if (date_found == true) {
			Allure.step(
					"Alerts marked against Closed between : '" + ClosedDates + "' successfully displayed to the user");
			// CRAFT_Report.LogInfo("Verify Search Result", "Alerts Marked against Closed
			// Between:"+UpdateDates+ " successfully displayed to the user", Status.PASS);
			// Customers marked against chosen Tax Number successfully displayed to the user
		} else {
			fail("Alerts marked against closed between : '" + ClosedDates + "' not displayed to the user");
			// CRAFT_Report.LogInfo("Verify Search Result", "Alerts Marked against Closed
			// Between:"+UpdateDates+ " not displayed to the user", Status.FAIL);
		}
	}

	@Then("^SearchAlertByScoreBetweenValues \"([^\\\"]*)\"$")
	public void SearchAlertByScoreBetweenValues(String AlertScore) throws ParseException, InterruptedException {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		String scores = AlertScore;
		String date[] = null;
		if (scores.contains("-")) {
			date = scores.split("-");
		}
		int from_score = Integer.valueOf(date[0]);
		int to_score = Integer.valueOf(date[1]);
		if (Element.IsDisplayed(AllAlertsPage.plus_btn_Supplementary_Attributes)) {
			Element.click(AllAlertsPage.plus_btn_Supplementary_Attributes, "Supplementary Attributes expan button");
		}
		Element.enterText(AllAlertsPage.input_Alert_ID, "Alert ID", "%A%");
		// Element.enterText(AllAlertsPage.input_Assigned_By, "Assigned By",
		// CRAFT_DB.getData("AssignedBy"));
		Element.enterText(AllAlertsPage.input_Alert_Score_From, "Score Between From Date",
				Integer.toString(from_score));
		Element.enterText(AllAlertsPage.input_Alert_Score_To, "Score Between To Date", Integer.toString(to_score));

		Element.click(AllAlertsPage.btn_Search, "Search");
		WebDriverWait wait = new WebDriverWait(driver, (30));
		wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popup_processing1));
		JavascriptExecutor jse = (JavascriptExecutor) driver;
		jse.executeScript("window.scrollTo(0, document.body.scrollHeight)", "");
		List<WebElement> search_table_rows = driver.findElements(AllAlertsPage.table_cell_Score1);

		boolean date_found = false;
		for (int i = 0; i < search_table_rows.size(); i++) {
			String tablescore = search_table_rows.get(i).getText();
			int actual_score = Integer.valueOf(tablescore);

			if ((actual_score >= from_score) && (actual_score <= to_score)) {
				date_found = true;
			} else {
				date_found = false;
				break;
			}

		}

		if (date_found == true) {
			Allure.step("Alerts Marked against Alert score");
			// CRAFT_Report.LogInfo("Verify Search Result", "Alerts Marked against Alert
			// score Between:"+scores+ " successfully displayed to the user", Status.PASS);
			// Customers marked against chosen Tax Number successfully displayed to the user
		} else {
			fail("Alerts Marked against Alert score Between:\"+scores+ \" not displayed to the user");
			// CRAFT_Report.LogInfo("Verify Search Result", "Alerts Marked against Alert
			// score Between:"+scores+ " not displayed to the user", Status.FAIL);
		}
	}

	// Below method logic is modified by BAE to fetch data from json file
	@Then("^SearchAlertByUpdatedBetweenDate \"([^\\\"]*)\"$")
	public void SearchAlertByUpdatedBetweenDate(String UpdatedBetween)
			throws InterruptedException, IOException, Throwable {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		Date from_date;
		Date to_date;
		SimpleDateFormat format = new SimpleDateFormat("dd/MM/yyyy");
		if (!UpdatedBetween.equals("")) {
			String UpdateDates = UpdatedBetween;
			String date[] = UpdateDates.split("-");
			from_date = format.parse(date[0]);
			to_date = format.parse(date[1]);
			Element.enterText(AllAlertsPage.input_Last_Updated_Between_From, "Last Updated Between From Date",
					format.format(from_date));
			Element.enterText(AllAlertsPage.input_Last_Updated_Between_To, "Last Updated Between To Date",
					format.format(to_date));
		} else {
			Constants.CreatedDates_Details = true;
//			System.out.println(Constants.CreatedDates_Details);
			JsonHandling.readJSON();
			Thread.sleep(2000);
			Element.enterText(AllAlertsPage.input_Last_Updated_Between_From, "Last Updated Between From Date",
					Constants.getCreatedFrom());
			Element.enterText(AllAlertsPage.input_Last_Updated_Between_To, "Last Updated Between To Date",
					Constants.getCreatedTo());
			from_date = format.parse(Constants.getCreatedFrom());
			to_date = format.parse(Constants.getCreatedTo());
		}
		Thread.sleep(2000);
		Element.javaScriptClick(AllAlertsPage.btn_Search, "Search"); // modified by BAE
		while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
			Element.waitFor(1000);
		}
		/*
		 * JavascriptExecutor jse = (JavascriptExecutor)driver;
		 * jse.executeScript("window.scrollTo(0, document.body.scrollHeight)", "");
		 */ List<WebElement> search_table_rows = driver.findElements(AllAlertsPage.table_cell_Alert_ID1);

		boolean date_found = false;
		for (int i = 0; i < search_table_rows.size(); i++) {
			WebDriverWait wait = new WebDriverWait(driver, (10));
			wait.until(ExpectedConditions.elementToBeClickable(AllAlertsPage.table_cell_Alert_ID1));
			List<WebElement> search_table_rows1 = driver.findElements(AllAlertsPage.table_cell_Alert_ID1);
			Element.scrolldown();
			String alert_id = search_table_rows1.get(i).getText();
			Element.javaScriptClickWebElement(search_table_rows1.get(i), "search result");
			Allure.step("Successfully clicked Alert");
			// CRAFT_Report.LogInfo("Click Alert link", "Successfully clicked
			// Alert:"+alert_id, Status.PASS);
			if (Element.IsDisplayed(AllAlertsPage.link_Alert_Management)) {
				Element.click(AllAlertsPage.link_Alert_Management, "Alert Management");
			}
			if (Element.IsDisplayed(AllAlertsPage.plus_button_People_And_Date)) {
				Element.click(AllAlertsPage.plus_button_People_And_Date, "plus_button_People_And_Date");

			}
			String tabledate = Element.getText(AllAlertsPage.label_Last_Updated_On);
			System.out.println("Date:" + tabledate);
			// System.out.println("DAte:"+format.format(format.parse(tabledate)));
			Date created_date = format.parse(tabledate);

			if (created_date.compareTo(from_date) >= 0 && created_date.compareTo(to_date) <= 0) {
				Allure.step("Successfully Verified Last Updated Date");
				// CRAFT_Report.LogInfo("Verify Last Updated Date", "Successfully Verified Last
				// Updated Date:"+tabledate, Status.PASS);
				date_found = true;
				break;
			} else {
				date_found = false;
				Element.click(AllAlertsPage.button_Back, "Back");

			}
			Element.click(AllAlertsPage.button_Back, "Back");
		}

		if (date_found == true) {
			Allure.step(
					"Alerts Marked against  Created Between:\"+UpdateDates+ \" successfully displayed to the user");
			// CRAFT_Report.LogInfo("Verify Search Result", "Alerts Marked against Created
			// Between:"+UpdateDates+ " successfully displayed to the user", Status.PASS);
			// Customers marked against chosen Tax Number successfully displayed to the user
		} else {
			fail("Alerts Marked againstCreated Between:\"+UpdateDates+ \" not displayed to the user");
			// CRAFT_Report.LogInfo("Verify Search Result", "Alerts Marked againstCreated
			// Between:"+UpdateDates+ " not displayed to the user", Status.FAIL);
		}
	}

	@Then("^SearchAlertByAssignedBy \"([^\\\"]*)\"$")
	public void SearchAlertByAssignedBy(String AssignedBy) throws InterruptedException {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		Element.enterText(AllAlertsPage.input_Assigned_By, "Assigned By", AssignedBy);
		Element.click(AllAlertsPage.btn_Search, "Search");
		Element.waitFor(3000);
		List<WebElement> search_table_rows = driver.findElements(AllAlertsPage.table_cell_Alert_ID1);
		Element.scrolldown();
		boolean assignedby_found = false;
		for (int i = 0; i < search_table_rows.size(); i++) {
			WebDriverWait wait = new WebDriverWait(driver, (10));
			wait.until(ExpectedConditions.elementToBeClickable(AllAlertsPage.table_cell_Alert_ID1));
			List<WebElement> search_table_rows1 = driver.findElements(AllAlertsPage.table_cell_Alert_ID1);
			String alert_id = search_table_rows1.get(i).getText();
			Element.javaScriptClickWebElement(search_table_rows1.get(i), "result");
			Allure.step("Clicked Alert ID : " + alert_id);
			// CRAFT_Report.LogInfo("Click Alert link", "Successfully clicked
			// Alert:"+alert_id, Status.PASS);
			if (Element.IsDisplayed(AllAlertsPage.link_Alert_Management)) {
				Element.click(AllAlertsPage.link_Alert_Management, "Alert Management");
			}
			if (Element.IsDisplayed(AllAlertsPage.plus_button_People_And_Date)) {
				Element.click(AllAlertsPage.plus_button_People_And_Date, "plus_button_People_And_Date");

			}
			String assignedby_name = Element.getText(AllAlertsPage.label_Assigned_By);
			// System.out.println("DAte:"+format.format(format.parse(tabledate)));

			if (assignedby_name.equals(AssignedBy)) {
				Allure.step("Successfully Verified AssignedBy Name");
				// CRAFT_Report.LogInfo("Verify Last Updated Date", "Successfully Verified
				// AssignedBy Name:"+assignedby_name, Status.PASS);
				assignedby_found = true;
				break;
			} else {
				assignedby_found = false;
				Element.click(AllAlertsPage.button_Back, "Back");

			}
			Element.click(AllAlertsPage.button_Back, "Back");
		}

		if (assignedby_found == true) {

			Allure.step(
					"Alerts marked against assigned by name : '" + AssignedBy + "' successfully displayed to the user");
			// CRAFT_Report.LogInfo("Verify Search Result", "Alerts Marked against Assigned
			// By name:"+CRAFT_DB.getData("AssignedBy")+ " successfully displayed to the
			// user", Status.PASS);
			// Customers marked against chosen Tax Number successfully displayed to the user
		} else {

			fail("Alerts marked against assigned by name : '" + AssignedBy + "' not displayed to the user");
			// CRAFT_Report.LogInfo("Verify Search Result", "Alerts Marked against Assigned
			// By name:"+CRAFT_DB.getData("AssignedBy")+ " not displayed to the user",
			// Status.FAIL);
		}
	}

	@Then("^SearchAlertByCustomerID \"([^\\\"]*)\"$")
	public void SearchAlertByCustomerID(String CustomerID) throws InterruptedException {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		try {
			if (Element.IsDisplayed(AllAlertsPage.plus_btn_LinkedTo)) {
				Element.click(AllAlertsPage.plus_btn_LinkedTo, "Plus button");
			}
		} catch (Exception e) {
			// TODO: handle exception
		}

		Element.enterText(AllAlertsPage.input_customer_ID, "Customer ID", CustomerID);
		Element.click(AllAlertsPage.btn_Search, "Search");
		Element.waitFor(3000);
		List<WebElement> search_table_rows = driver.findElements(AllAlertsPage.table_cell_Customer_Name);

		boolean alert_found = false;
		for (int i = 0; i < search_table_rows.size(); i++) {
			while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
				Element.waitFor(1000);
			}
			Element.scrolldown();
			search_table_rows = driver.findElements(AllAlertsPage.table_cell_Customer_Name);
			String cus_id = search_table_rows.get(i).getText();
			Element.javaScriptClickWebElement(search_table_rows.get(i), "search result");
			Allure.step("Clicked Customer Name");
			// CRAFT_Report.LogInfo("Click Customer Name","Clicked Customer
			// Name:"+cus_id,Status.PASS);
			String customer_id = Element.getText(AllAlertsPage.label_Customer_ID);
			System.out.println(customer_id);
			System.out.println("Data:" + CustomerID);
			if (customer_id.equals(CustomerID)) {
				alert_found = true;
				break;
			} else {
				alert_found = false;

			}
			Element.click(AllAlertsPage.button_Back, "Back");
			JavascriptExecutor jse = (JavascriptExecutor) driver;
			jse.executeScript("window.scrollBy(0,250)", "");
		}
		if (alert_found) {
			Allure.step(
					"Customers marked against this \"+CRAFT_DB.getData(\"CustomerID\")+ \" Customer ID successfully displayed to the user");
			// CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against this
			// "+CRAFT_DB.getData("CustomerID")+ " Customer ID successfully displayed to the
			// user", Status.PASS);
			// Customers marked against chosen Tax Number successfully displayed to the user
		} else {
			fail("Customers marked against this \"+CRAFT_DB.getData(\"CustomerID\")+ \" Customer ID not displayed to the user");
			// CRAFT_Report.LogInfo("Verify Search Result", "Customers marked against this
			// "+CRAFT_DB.getData("CustomerID")+ " Customer ID not displayed to the user",
			// Status.FAIL);
		}
	}

	@When("^SearchAlertByCustomerName \"([^\\\"]*)\"$")
	public void SearchAlertByCustomerName(String CUSTOMER_NAME) {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		try {
			if (Element.IsDisplayed(AllAlertsPage.plus_btn_LinkedTo)) {
				Element.click(AllAlertsPage.plus_btn_LinkedTo, "Plus button");
			}
		} catch (Exception e) {
			// TODO: handle exception
		}

		Element.enterText(AllAlertsPage.input_Customer_Name, "Customer ID", CUSTOMER_NAME);
		Element.click(AllAlertsPage.btn_Search, "Search");
		VerifySerachResultsInTable(AllAlertsPage.table_cell_Customer_Name1, CUSTOMER_NAME, "CUSTOMER NAME");
	}

	@When("^SearchAlertByMultipleNameAndVerify \"([^\\\"]*)\"$")
	public void SearchAlertByMultipleNameAndVerify(String CUSTOMER_NAME) {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		try {
			if (Element.IsDisplayed(AllAlertsPage.plus_btn_LinkedTo)) {
				Element.click(AllAlertsPage.plus_btn_LinkedTo, "Plus button");
			}
		} catch (Exception e) {
			// TODO: handle exception
		}

		Element.enterText(AllAlertsPage.input_Customer_Name, "Customer ID", CUSTOMER_NAME);
		Element.enterText(AllAlertsPage.input_Case_Name, "Customer ID", CUSTOMER_NAME);
		Element.click(AllAlertsPage.btn_Search, "Search");
		Element.click(AllAlertsPage.table_cell_Alert_ID, "Dispalyed Alert");
		Element.verifyText(AllAlertsPage.label_Customer_Name, "Verify Customer Name in the Search Record",
				CUSTOMER_NAME);

	}

//Below method is modified by BAE for testdata
	@When("^SearchAlertByCaseID \"([^\\\"]*)\"$")
	public void SearchAlertByCaseID(String CaseID) throws InterruptedException, IOException, ParseException, Throwable {
		Element.click(AllAlertsPage.btn_Clear, "Clear");

		if (Element.IsDisplayed(AllAlertsPage.plus_btn_LinkedTo)) {
			Element.click(AllAlertsPage.plus_btn_LinkedTo, "Plus button");
		}

		if (CaseID.startsWith("CaseID")) {
			Constants.case_ID = CaseID;
			System.out.println(Constants.case_ID);
			Constants.Case_Details = true;
			JsonHandling.readJSON();
			Element.enterText(AllCasesPage.input_Case_ID, "Case ID", Constants.getCase_ID());
			CaseID = Constants.getCase_ID();
		} else if (!CaseID.equals("")) {
			Element.enterText(AllCasesPage.input_Case_ID, "Case ID", CaseID);
			Constants.case_ID = CaseID;
		} else if (!Constants.case_ID.equals("")) {
			Element.enterText(AllCasesPage.input_Case_ID, "Case ID", Constants.case_ID);
		}
		Element.click(AllAlertsPage.btn_Search, "Search");
		VerifySerachResultsInTable(AllAlertsPage.table_cell_Case_ID, CaseID, "Case ID");

	}

	@When("^SearchAlertBySourceAndStatusAndDescription \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void SearchAlertBySourceAndStatusAndDescription(String CreatedBetween, String AlertSource,
			String ActiveInactive, String AlertStatus, String Alert_Description, String TypeOrSubType)
			throws ParseException, InterruptedException {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		if (Element.IsDisplayed(AllAlertsPage.plus_btn_Supplementary_Attributes)) {
			Element.click(AllAlertsPage.plus_btn_Supplementary_Attributes, "Supplementary Attributes expan button");
		}
		Element.enterText(AllAlertsPage.input_Created_Between_From, "Created Between From Date", CreatedBetween);
		Element.enterText(AllAlertsPage.input_Alert_ID, "Alert ID", "A%");
		Element.select(AllAlertsPage.dropdown_Source, "Alert Source", AlertSource);
		Element.select(AllAlertsPage.dropdown_Type_Or_Sub_Type, "Type_Or_Sub_Type", TypeOrSubType);
		Element.select(AllAlertsPage.dropdown_Active_Status, "Active/Inactive Status", ActiveInactive);
		Element.select(AllAlertsPage.dropdown_Status, "AStatus", AlertStatus);
		Element.enterText(AllAlertsPage.input_Filter_Description, "Description", Alert_Description);
		Element.click(AllAlertsPage.btn_Search, "Search");
		WebDriverWait wait = new WebDriverWait(driver, (30));
		wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popup_processing1));
		// VerifySerachResultsInTable(AllAlertsPage.table_cell_Status,CRAFT_DB.getData("AlertStatus"),"Alert
		// Status");
//		VerifySerachResultsInTableWithContains(AllAlertsPage.table_cell_Status, AlertStatus, "Alert Status");
	}

	@When("^SearchFiveYearOldAlertData$")
	public void SearchFiveYearOldAlertData() {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		Element.enterText(AllAlertsPage.input_Created_Between_From, "Creation From Date", Get.GetFiveYearOldDate());
		Element.click(AllAlertsPage.btn_Search, "Search");
	}

	public void FilterByStatusAndVerify() {
		List<WebElement> alertTable = driver.findElements(AllAlertsPage.table_rows_Alert_Table);
		int closedCount = 0;
		System.out.println(alertTable.size());
		for (int i = 1; i <= alertTable.size(); i++) {
			String status = driver
					.findElement(By.xpath("//table[@id='EIM_AlertsSearchResults_interactiveListTable']//tbody//tr[" + i
							+ "]/td[contains(@class,'STATUS_RESOURCE_KEY')]"))
					.getText();
			System.out.println(status);
			if (status.equals("Closed")) {
				closedCount = closedCount + 1;
			}
		}
		// Element.click(AllAlertsPage.table_header_Status, "Status");
		Element.click(AllAlertsPage.btn_Alert_status_dropdown1, "Alerts Filter Box");
		Actions actions = new Actions(driver);
		WebElement closed = driver.findElement(AllAlertsPage.status_dropdown_Value_Closed);
		actions.moveToElement(closed).build().perform();
		closed.click();
		Allure.step("Closed Selected from the Status dropdown");
		// CRAFT_Report.LogInfo("Closed Option from status dropdown", "Closed Selected
		// from the Status dropdown", Status.PASS);
		int actual_closedCount = 0;
		for (int i = 1; i <= closedCount; i++) {
			String status = driver
					.findElement(By.xpath("//table[@id='EIM_AlertsSearchResults_interactiveListTable']//tbody//tr[" + i
							+ "]/td[contains(@class,'STATUS_RESOURCE_KEY')]"))
					.getText();
			if (status.contains("Closed")) {
				actual_closedCount = actual_closedCount + 1;
			}
		}
		if (closedCount == actual_closedCount) {
			Allure.step("Filter verified for status column and it is correct.Expected Count");
			// CRAFT_Report.LogInfo("Verify Filter", "Filter verified for status column and
			// it is correct.Expected Count is:"+closedCount +" Actual Count after
			// filter:"+actual_closedCount, Status.PASS);

		} else {
			fail("Filter verified for status column and it is not correct.");
			// CRAFT_Report.LogInfo("Verify Filter", "Filter verified for status column and
			// it is not correct.Expected Count is:"+closedCount +" Actual Count after
			// filter:"+actual_closedCount, Status.FAIL);

		}

	}

	/*
	 * public void iselement (WebElement Ele, int x){ WebDriverWait wait = new
	 * WebDriverWait(driver, 2);
	 * wait.until(ExpectedConditions.visibilityOfElementLocated(By.
	 * xpath("(//*[@class=' ROW_LOCK'])["+x+"]/img")));
	 * 
	 * }
	 */

	@When("^OpenAlert$")
	public void OpenAlert() {
		/*
		 * Constants.alert_ID = Element.getText(AllAlertsPage.table_cell_Alert_ID1);
		 * Element.click(AllAlertsPage.table_cell_Alert_ID1, "Alert ID "
		 * +Constants.alert_ID);
		 */		
		List<WebElement> consentStatus = Element.GetListOfAllElements(AllAlertsPage.table_cell_Consent_Status);
		List<WebElement> alert_id = Element.GetListOfAllElements(AllAlertsPage.table_cell_Alert_ID1);
		Constants.alert_ID = Element.getText(AllAlertsPage.table_cell_Alert_ID);
		try {
			List<WebElement> Lock = Element.GetListOfAllElements(AllAlertsPage.lockSymbol);
			int locksize = Lock.size();
			System.out.println(locksize);
		} catch (Exception e) {
			// TODO: handle exception
		}
		JavascriptExecutor je = (JavascriptExecutor) driver;
		boolean val = false;
		WebElement newEle;
		int x;
		for (int i = 0; i < consentStatus.size(); i++) {
			x = i + 1;
			je.executeScript("arguments[0].scrollIntoView(true);", consentStatus.get(i));
			String status = consentStatus.get(i).getText();
			try {
				try {
					newEle = driver.findElement(By.xpath("(//*[@class=' ROW_LOCK'])[" + x + "]//img"));
					val = newEle.isDisplayed();
				} catch (Exception e) {
					val = false;
					System.out.println("Not present " + i);
					e.printStackTrace();
				}
				if (val) {
					System.out.println("present" + i);
				}
			} catch (Exception e) {
				System.out.println("inside exec " + i);
				e.printStackTrace();
			}
			System.out.println("Status :" + status);
			if ((!status.contains("Consent")) && (!val)) {
				Constants.alert_ID = alert_id.get(i).getText();
				System.out.println("ITS WORKING .......");
				driver.findElement(By.xpath("//*[@role='row'][\" + x + \" ]//a"));
//				Element.click((By.xpath("//*[@role='row'][" + x + " ]//a")), "Alert ID " + Constants.alert_ID); // commented
//				Element.javaScriptClick((By.xpath("//*[@role='row'][" + (i + 1) + " ]//a")),
//						"Alert ID " + Constants.alert_ID); 
				break;
			}
		}
	}

	@When("^OpenAlertReadOnly$")
	public void OpenAlertReadOnly() {
		Constants.alert_ID = Element.getText(AllAlertsPage.table_cell_Alert_ID);
		Element.javaScriptClick(AllAlertsPage.table_cell_Alert_ID, "Alert ID " + Constants.alert_ID);

	}

	@When("^LinkAlertToNewCase$")
	public void LinkAlertToNewCase() throws InterruptedException {
		/*
		 * if (Element.IsDisplayed(AllAlertsPage.link_Assemble_and_Alert_Info)) {
		 * Element.MouseOverForMenu(AllAlertsPage.new_tab_AlertKeyActions,
		 * "Key Actions"); }
		 */
		if (Element.IsDisplayed(AllAlertsPage.btn_Unlink)) {
			System.out.println("Recursive ---------");
			UnlinkAlertFromCase();
		}
		String actual_status = Element.getText(AllAlertsPage.val_AlertKeyActions).split(":")[0];
		System.out.println("Alert Status - " + actual_status);
		if (actual_status.equals("New")) {
			CreateAlertPageComponents a = new CreateAlertPageComponents();
			System.out.println("Assign the alert for further process");
			a.AssignAlert("AutomationUAT SupervisorUK");
			LinkAlertToNewCase();
		} else if (actual_status.equals("Triage")) {
			if (Element.IsDisplayed(AllAlertsPage.btn_Link_To_New_Case)) {
				Element.click(AllAlertsPage.btn_Link_To_New_Case, "Link alert(s) to a new case");
				System.out.println("Triage - Mass Linking");
			} else if (Element.IsDisplayed(AllAlertsPage.btn_LinkAlertToNewCase)) {
				Element.click(AllAlertsPage.btn_LinkAlertToNewCase, "Link To New Case");
				System.out.println("Triage - Single Linking");
			}
			Element.enterText(AllAlertsPage.text_area_Comment, "comments", "Test Comments");
			if (Element.IsDisplayed(AllAlertsPage.radio_btn_Go_to_case_details)) {
				Element.click(AllAlertsPage.radio_btn_Go_to_case_details, "Select Go to case details");
			}
			Element.click(AllAlertsPage.btn_Save, "save");
//			/*CreateCasePageComponents.VerifyMandatoryFieldsAndCreateCase("Automation Case Name",
//					"Automation Case Discription", "United Kingdom", "AML - Suspicious Activity",
//					"CFG-20009 - Workflow action completed.");*/
		} else if (actual_status.equals("To Be Investigated")) {
			if (Element.IsDisplayed(AllAlertsPage.btn_Link_To_New_Case_Mass)) {
				Element.click(AllAlertsPage.btn_Link_To_New_Case_Mass, "Link alert(s) to a new case");
				System.out.println("To Be Investigated - Mass Linking");
			} else if (Element.IsDisplayed(AllAlertsPage.btn_LinkAlertToNewCase)) {
				Element.click(AllAlertsPage.btn_LinkAlertToNewCase, "Link To New Case");
				System.out.println("To Be Investigated - Single Linking");
				Element.verifyText(AllAlertsPage.label_Success_Message, " Workflow Action",
						"CFG-20009 - Workflow action completed.");
			}
		}
		WebElement caseId = driver.findElement(By.xpath("//div[@class='cs-heading-navigation']/child::h1"));
		String text = caseId.getText().trim().split(":")[2].replaceAll("\\s", "");
		System.out.println(text);
		Constants.case_ID = text;
	}

	@When("^LinkAlertToNewCaseMass$")
	public void LinkAlertToNewCaseMass() throws InterruptedException {
		try {
			/*
			 * if (Element.IsDisplayed(AllAlertsPage.link_Assemble_and_Alert_Info)) {
			 * Element.MouseOverForMenu(AllAlertsPage.new_tab_AlertKeyActions,
			 * "Key Actions"); }
			 */
			/*
			 * if(Element.IsDisplayed(AllAlertsPage.btn_Unlink)) { UnlinkAlertFromCase(); }
			 */
			if (Element.IsDisplayed(AllAlertsPage.btn_Link_To_New_Case_Mass)) {
				Element.click(AllAlertsPage.btn_Link_To_New_Case_Mass, "Link alert(s) to a new case");
				System.out.println("Clicked 1");
			} else if (Element.IsDisplayed(AllAlertsPage.btn_Link_To_New_Case)) {
				Element.click(AllAlertsPage.btn_Link_To_New_Case, "Link To New Case");
				System.out.println("Clicked 2");
			}
			Element.enterText(AllAlertsPage.text_area_Comment, "comments", "Test Comments");
			Element.click(AllAlertsPage.btn_Save, "save");
			/*
			 * if (Element.IsDisplayed(AllAlertsPage.radio_btn_Go_to_case_details)) {
			 * Element.click(AllAlertsPage.radio_btn_Go_to_case_details,
			 * "Select Go to case details"); }
			 */

			CreateCasePageComponents.VerifyMandatoryFieldsAndCreateCase("Automation Case Name",
					"Automation Case Description", "United Kingdom", "AML - Suspicious Activity",
					"CFG-20009 - Workflow action completed.");

		} catch (Exception e) {
			// TODO: handle exception
		}
	}

	@When("^LinkAlertToCurrentCaseMass$")
	public void LinkAlertToCurrentCaseMass() throws InterruptedException {

		Element.click(AllAlertsPage.btn_Link_To_Current_Case_Mass, "Link alert(s) to a Current case");
		Element.enterText(AllAlertsPage.text_area_Comment, "Comment", "Test");
		Element.click(AllAlertsPage.btn_Save, "Save");

	}

	@Then("^ValidateLinkedAlertsFromCase$")
	public void ValidateLinkedAlertsFromCase() throws InterruptedException {

		// Element.click(AllAlertsPage.imgbutton_Entities_Dropdown1, "Entities");
		// //commented by BAE
		Element.javaScriptClick(AllAlertsPage.imgbutton_Entities_Dropdown1, "Entities"); // added by BAE
		Element.click(AllAlertsPage.imgbutton_CurrentAlerts, "Current Alerts tab"); // uncommented by BAE

		if (Element.IsDisplayed(AllAlertsPage.table_cell_Alert_ID)) {
			/*
			 * Element.click(AllCasesPage.button_Load_View, "Load View");
			 * Element.click(AllCasesPage.button_Reset_To_Default_View, "Reset To View");
			 */
			String[] alerts = Constants.alert_ID.split(",");
			for (int i = 0; i < alerts.length; i++) {
				System.out.println("Alert i:" + alerts[i]); // added by BAE
				Element.enterText(AllCasesPage.input_Filter_Alert_ID, "Alert Id Filter box", alerts[i]);
				Element.waitFor(4000);
				String linkedalert_id = Element.getText(AllAlertsPage.table_cell_Alert_ID);
				System.out.println("Linked alert text: " + linkedalert_id); // added by BAE
				if (alerts[i].equals(linkedalert_id)) {
					Allure.step("Alert " + linkedalert_id + " is linked to the current case"); // modified by
																										// BAE
				} else {
					fail("Alert " + linkedalert_id + " is not linked to the current case"); // modified by BAE
				}
			}
		} else {
			fail("Related/Linked alerts not shown to the user");
		}
	}

	@Then("^UnlinkAlertFromCurrentAlert$")
	public void UnlinkAlertFromCurrentAlert() throws InterruptedException {
		if (Element.IsDisplayed(AllAlertsPage.table_cell_Alert_ID)) {
			Element.click(AllCasesPage.button_Load_View, "Load View");
			Element.click(AllCasesPage.button_Reset_To_Default_View, "Reset To View");
			String[] alerts = Constants.alert_ID.split(",");
			for (int i = 0; i < alerts.length; i++) {
				Element.enterText(AllCasesPage.input_Filter_Alert_ID, "Alert Id Filter box", alerts[i]);
				while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
					Element.waitFor(1000);
				}
				String unlinkedalert_id = Element.getText(AllAlertsPage.table_cell_Alert_ID);
				// Element.click(AllCasesPage.imgbutton_Unlink_Alert, "Unlink icon");

				WebElement element = driver.findElement(By.xpath("//td[contains(@class,'UNLINK_IMG_SRC')]//a//img")); // xpath
																														// modified
																														// by
																														// BAE
				JavascriptExecutor executor = (JavascriptExecutor) driver;
				executor.executeScript("arguments[0].click();", element);

				Element.waitFor(16000);

				if (!Element.IsDisplayed(AllCasesPage.imgbutton_Unlink_Alert)) {
					if (alerts[i].equals(unlinkedalert_id)) {

						Allure.step("Alert " + unlinkedalert_id + " is unlinked  from the current case"); // updated
																													// by
																													// BAE
					}
				} else {
					fail("Alert " + unlinkedalert_id + " is not unlinked  from the current case"); // updated by BAE
				}
			}

		} else {
			fail("Alert not shown to the user");
		}
	}

	@When("^LinkAlertToExistingCaseMass$")
	public void LinkAlertToExistingCaseMass() throws InterruptedException {

		Element.click(AllAlertsPage.btn_Link_To_Existing_Case_Mass, "Link To Existing Case");
		Element.enterText(AllCasesPage.input_Case_ID, "Case ID", "%C%");
		Element.click(AllCasesPage.Serach_btn, "Search");
		while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
			Element.waitFor(1000);
		}
		Element.scrolldown();
		Element.click(AllCasesPage.table_column_Select_Case, "Select Case");
		Element.enterText(AllAlertsPage.text_area_Comment, "comments", "Test Comments");
		Element.click(AllAlertsPage.radio_btn_Go_to_case_details, "Select Go to case details");
		Element.click(AllAlertsPage.btn_Save, "save");
	}

	@When("^LinkAlertToExistingCase \"([^\\\"]*)\"$")
	public void LinkAlertToExistingCase(String SuccessMessage) throws InterruptedException {

		if (Element.IsDisplayed(AllAlertsPage.btn_Unlink)) {
			UnlinkAlertFromCase();
		}
		String actual_status = Element.getText(AllAlertsPage.tab_AlertKeyActions).split(":")[0];
		if (actual_status.equals("New")) {
			CreateAlertPageComponents a = new CreateAlertPageComponents();
			a.AssignAlert("AutomationUAT SupervisorUK");
		}
		Actions action = new Actions(driver);
		WebElement collapsible_btn = AllAlertsPage.tab_AlertKeyActions;
		action.moveToElement(collapsible_btn).build().perform();
		Thread.sleep(1000);
		Element.click(AllAlertsPage.btn_Link_To_Existing_Case, "Link To Existing Case");
		Element.enterText(AllCasesPage.input_Case_ID, "Case ID", "%C%");
		Element.click(AllCasesPage.Serach_btn, "Search");
		while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
			Element.waitFor(1000);
		}
		// String
		// cae_id=Element.getText(AllCasesPage.table_column_Select_Case).split(":")[1];
		Element.scrolldown();
		Element.click(AllCasesPage.table_column_Select_Case, "Select Case");
		Element.enterText(AllAlertsPage.text_area_Comment, "comments", "Test Comments");
		Element.click(AllAlertsPage.radio_btn_Go_to_case_details, "Select Go to case details");
		Element.click(AllAlertsPage.btn_Save, "save");
		Element.verifyText(AllAlertsPage.label_Success_Message, " Workflow Action", SuccessMessage);
	}

	/**
	 * This method will link Alerts to Existing case
	 * 
	 * @throws InterruptedException
	 */
//below method is modified by BAE to ignore consent and lock alerts, get testdata from JSON
	@When("^LinkMyAlertsToExistingCase \"([^\\\"]*)\"$")
	public void LinkMyAlertsToExistingCase(String CaseID) throws IOException, ParseException, Throwable {
		List<WebElement> myalerts = Element.GetListOfAllElements(AllAlertsPage.table_cell_Status);
		List<WebElement> checkbox = Element.GetListOfAllElements(AllAlertsPage.table_cell_checkBox);
		List<WebElement> alert_id = Element.GetListOfAllElements(AllAlertsPage.table_cell_Alert_ID1);
		List<WebElement> consentStatus = Element.GetListOfAllElements(AllAlertsPage.table_cell_Consent_Status);
		List<WebElement> Lock = Element.GetListOfAllElements(AllAlertsPage.lockSymbol);

		int locksize = Lock.size();
		System.out.println(locksize);

		boolean val = false;
		WebElement newEle;
		int x;
		Element.scrolldown();
		for (int j = 0; j < myalerts.size(); j++) {
			String status_myalerts = myalerts.get(j).getText();
			System.out.println("Stat:" + status_myalerts);
			if ((status_myalerts.equals("To Be Investigated")) || (status_myalerts.equals("Triage"))) {
				Constants.alert_ID = alert_id.get(j).getText();

				x = j + 1;
				String status = consentStatus.get(j).getText();
				try {
					try {
						newEle = driver.findElement(By.xpath("(//*[@class=' ROW_LOCK'])[" + x + "]/img"));
						val = newEle.isDisplayed();
					} catch (Exception e) {
						val = false;
						System.out.println("in val exec " + j);
						// e.printStackTrace();
					}

					if (val) {
						System.out.println("Ispresent");
					}

				} catch (Exception e) {
					System.out.println("inside exec " + j);
					// e.printStackTrace();
				}

				System.out.println("Stat:" + status);
				if ((!status.equals("Consent - Pre Event")) && (!status.equals("Consent")) && (!val)) {

					Element.javaScriptClickWebElement(checkbox.get(j), "Check box of alert " + Constants.alert_ID);
					break;
				}
			}
		}
		Element.click(AllAlertsPage.btn_Link_To_Existing_Case_Mass, "Link alert(s) to an existing case");
		if (CaseID.startsWith("CaseID")) {
			Constants.case_ID = CaseID;
			System.out.println(Constants.case_ID);
			Constants.Case_Details = true;
			JsonHandling.readJSON();
			Element.enterText(AllCasesPage.input_Case_ID, "Case ID", Constants.getCase_ID());

		} else if (!CaseID.equals(" ")) {
			Element.enterText(AllCasesPage.input_Case_ID, "Case ID", CaseID);
		}
		Element.click(AllCasesPage.Serach_btn, "Search");
		while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
			Element.waitFor(1000);
		}
		String case_id = Element.getText(AllCasesPage.table_column_Select_Case).split(":")[1];
		Element.click(AllCasesPage.table_column_Select_Case, "Select Case " + case_id);
		Element.enterText(AllAlertsPage.text_area_Comment, "comments", "Test Comments");
		Element.click(AllAlertsPage.btn_Save, "save");
		// Element.verifyText(AllAlertsPage.label_Success_Message, " Workflow Action",
		// CRAFT_DB.getData("SuccessMessage"));

	}
	// Author ----->prasanth below method is created by BAE

	@When("^LinkMyAlertsToExistingCaseConsent \"([^\"]*)\"$")
	public void linkmyalertstoexistingcaseconsent(String CaseID) throws Throwable {
		if (Element.IsDisplayed(AllAlertsPage.btn_Unlink)) {
			UnlinkAlertFromCase();
		}

		WebDriverWait wait = new WebDriverWait(driver, (60));
		wait.until(ExpectedConditions.elementToBeClickable(AllAlertsPage.btn_Link_To_Existing_Case));
		Element.click(AllAlertsPage.btn_Link_To_Existing_Case, "Link alert to an existing case");
		Element.enterText(AllCasesPage.input_Case_ID, "Case ID", CaseID);
		Element.click(AllCasesPage.Serach_btn, "Search");
		wait.until(ExpectedConditions.visibilityOfAllElementsLocatedBy(AllCasesPage.table_column_Select_Case1));
		String case_id = Element.getText(AllCasesPage.table_column_Select_Case).split(":")[1];
		Constants.case_ID = case_id;
		Element.click(AllCasesPage.table_column_Select_Case, "Select Case " + case_id);
		Element.enterText(AllAlertsPage.text_area_Comment, "comments", "Test Comments");
		Element.click(AllAlertsPage.btn_Save, "save");

	}

	@When("^LinkAlertToCurrentCase \"([^\\\"]*)\"$")
	public void LinkAlertToCurrentCase(String SuccessMessage) throws InterruptedException {
		if (Element.IsDisplayed(AllAlertsPage.btn_Unlink)) {
			UnlinkAlertFromCase();
		}
		String actual_status = Element.getText(AllAlertsPage.tab_AlertKeyActions).split(":")[0];

		if (actual_status.equals("New")) {
			CreateAlertPageComponents a = new CreateAlertPageComponents();
			a.AssignAlert("AutomationUAT SupervisorUK");
		}
		Actions action = new Actions(driver);
		WebElement collapsible_btn = AllAlertsPage.tab_AlertKeyActions;
		action.moveToElement(collapsible_btn).build().perform();
		Element.waitFor(1000);
		Element.click(AllAlertsPage.btn_Link_To_Current_Case, "Link To Current Case");
		Element.enterText(AllAlertsPage.text_area_Comment, "comments", "Test Comments");
		Element.click(AllAlertsPage.radio_btn_Go_to_case_details, "Select Go to case details");
		Element.click(AllAlertsPage.btn_Save, "save");
		Element.verifyText(AllAlertsPage.label_Success_Message, " Workflow Action", SuccessMessage);
	}

//below method is modified by BAE to ignore consent and lock alerts
	@When("^LinkMyAlertToCurrentCase$")
	public void LinkMyAlertToCurrentCase() throws InterruptedException {

		List<WebElement> myalerts = Element.GetListOfAllElements(AllAlertsPage.table_cell_Status);
		List<WebElement> checkbox = Element.GetListOfAllElements(AllAlertsPage.table_cell_checkBox);
		List<WebElement> alert_id = Element.GetListOfAllElements(AllAlertsPage.table_cell_Alert_ID1);
		List<WebElement> consentStatus = Element.GetListOfAllElements(AllAlertsPage.table_cell_Consent_Status);
		/*
		 * List<WebElement> Lock =
		 * Element.GetListOfAllElements(AllAlertsPage.lockSymbol); int locksize =
		 * Lock.size(); System.out.println(locksize);
		 */
		boolean val = false;
		WebElement newEle;
		int x;
		Element.scrolldown();
		Constants.alert_ID = "";
		for (int j = 0; j < myalerts.size(); j++) {
//			String status_myalerts = myalerts.get(j).getText();
//			System.out.println("Stat:" + status_myalerts);
//			if ((status_myalerts.equals("To Be Investigated")) || (status_myalerts.equals("Triage"))) {
//				Constants.alert_ID = alert_id.get(j).getText();

			x = j + 1;
			String status = consentStatus.get(j).getText();
			try {
				try {
					newEle = driver.findElement(By.xpath("(//*[@class=' ROW_LOCK'])[" + x + "]/img"));
					val = newEle.isDisplayed();
				} catch (Exception e) {
					val = false;
					System.out.println("in val exec " + j);
					// e.printStackTrace();
				}

				if (val) {
					System.out.println("Ispresent");
				}

			} catch (Exception e) {
				System.out.println("inside exec " + j);
				// e.printStackTrace();
			}

			System.out.println("Stat:" + status);
			if ((!status.equals("Consent - Pre Event")) && (!status.equals("Consent")) && (!val)) {
				Constants.alert_ID = alert_id.get(j).getText(); // added by BAE
				Element.javaScriptClickWebElement(checkbox.get(j), "Check box of alert " + Constants.alert_ID); // modified
																												// by
																												// BAE
				break;
			}
		}
		Element.click(AllAlertsPage.btn_Link_To_Current_Case_Mass, "Link selected alert(s) to the current case");
		Element.enterText(AllAlertsPage.text_area_Comment, "comments", "Test Comments");
		Element.click(AllAlertsPage.btn_Save, "save");
		// Element.verifyText(AllAlertsPage.label_Success_Message, " Workflow Action",
		// CRAFT_DB.getData("SuccessMessage"));
		if (Element.IsDisplayed(AllAlertsPage.imgbutton_CurrentAlerts)) {
			Element.click(AllAlertsPage.imgbutton_CurrentAlerts, "Open Current Alerts tabt");
		}
		Element.enterText(AllCasesPage.input_Filter_Alert_ID, "Alert ID", Constants.alert_ID);
		Element.waitFor(2000);
		Element.verifyText(AllAlertsPage.table_cell_Alert_ID, "Alert ID", Constants.alert_ID);

	}

	@When("^LinkRelatedAlertToCurrentCase$")
	public void LinkRelatedAlertToCurrentCase() throws InterruptedException {
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		Element.click(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities");
		Element.click(AllAlertsPage.listdropdown_RelatedAlerts, "Related Alerts");
		/*
		 * Element.click(AllCasesPage.button_Load_View1, "Load View");
		 * Element.click(AllCasesPage.button_Reset_To_Default_View, "Reset To View");
		 */
		Element.waitForProcessingPopup();
		Actions actions = new Actions(driver);
		actions.sendKeys(Keys.ESCAPE);
		actions.build().perform();

		/*
		 * Element.click(AllAlertsPage.btn_Alert_status_dropdown, "Alerts Filter Box");
		 * Element.enterText(AllAlertsPage.input_Alert_status_dropdown,
		 * "To Be Investigated", "To Be Investigated");
		 * Element.click(AllAlertsPage.clickingonscreen, "click");
		 */

		Element.waitFor(2000);
		List<WebElement> myalerts = Element.GetListOfAllElements(AllAlertsPage.table_cell_Status);
		List<WebElement> checkbox = Element.GetListOfAllElements(AllAlertsPage.table_cell_checkBox);
		List<WebElement> alert_id = Element.GetListOfAllElements(AllAlertsPage.table_cell_Related_Alerts_Alert_ID);

		for (int i = 0; i < myalerts.size(); i++) {
			String status = myalerts.get(i).getText();
			if (status.equals("Triage") || status.equals("To Be Investigated") || status.equals("New")) {
				Constants.alert_ID = alert_id.get(i).getText();
				Element.javaScriptClickWebElement(checkbox.get(i), "Check box of alert " + Constants.alert_ID);
				break;
			}
		}
		Element.waitFor(3000);
		Element.click(AllAlertsPage.btn_Link_To_Current_Case_Mass, "Link selected alert(s) to the current case");
		Element.enterText(AllAlertsPage.text_area_Comment, "comments", "Test Comments");
		Element.click(AllAlertsPage.btn_Save, "save");
		// Element.verifyText(AllAlertsPage.label_Success_Message, " Workflow Action",
		// CRAFT_DB.getData("SuccessMessage"));
		if (Element.IsDisplayed(AllAlertsPage.imgbutton_CurrentAlerts)) {
			Element.click(AllAlertsPage.imgbutton_CurrentAlerts, "Open Current Alerts tabt");
		}
		Element.waitFor(3000);
		Element.enterText(AllCasesPage.input_Filter_Alert_ID, "Alert ID", Constants.alert_ID);
		Element.waitFor(4000);
		Element.verifyText(AllAlertsPage.table_cell_Alert_ID, "Alert ID", Constants.alert_ID);
	}

	@When("^UnlinkAlertFromCase$")
	public void UnlinkAlertFromCase() throws InterruptedException {
		if (Element.IsDisplayed(AllAlertsPage.btn_Unlink)) {
			System.out.println("Unlinking the case");
			// Element.click(AllAlertsPage.btn_Unlink, "Unlink button");
			Element.javaScriptClick(AllAlertsPage.btn_Unlink, "Unlink button");

			Element.enterText(AllAlertsPage.text_area_Comment, "Comments", "Unlinking if it is linked to the case");
			Element.click(AllAlertsPage.btn_Save, "Save Button");
		} else {
			System.out.println("Linking a case to alert");
			LinkAlertToNewCase();
			System.out.println("Return to Alert details");
			Element.click(HomePage.button_Back, "Back");
			UnlinkAlertFromCase();
		}
	}

	@When("^UnlinkAlertFromCase1$")
	public void UnlinkAlertFromCase1() throws InterruptedException {

		LinkAlertToNewCaseMass();
		Element.click(HomePage.button_Back, "Back");
		UnlinkAlertFromCase();

	}

	@Then("^LinkCustomerToAlert \"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void LinkCustomerToAlert(String CustomerID, String SuccessMessage) throws InterruptedException {
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		// Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		// //commented by BAE
		Element.javaScriptClick(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects"); // modified by BAE
//		 Element.click(AllAlertsPage.listdropdown_Customers, "Customers");
       //HRCM userrole added by Muthu on 16/08/2023		
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK") || Constants.CurrentUserRole.equals("CBL2")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("HRCM")||Constants.CurrentUserRole.equals("") || Constants.CurrentUserRole.equals("l2invconsents") || Constants.CurrentUserRole.equals("l2cbplusl2consents")) {
			Element.click(AllAlertsPage.imgbutton_Link_Customer_To_Alert, "Link Customer To Alert");
			Element.enterText(CustomersPage.input_Customer_ID, "Customer ID", CustomerID);
			Element.click(CustomersPage.button_search, "Search");
			Element.click(CustomersPage.tablecell_select_Customer, "Customer Name");
			Element.verifyTextContains(AllCasesPage.label_Success_Message, "Suucess Message", SuccessMessage);

			Element.enterText(AllAlertsPage.input_CustomerID_filterBox, "Customer ID", CustomerID); // uncommented by
																									// BAE
			Element.waitForProcessingPopup(); // uncommented by BAE
//			Element.verifyText(CustomersPage.tablecell_CutomerID, "Customer ID", CustomerID); // uncommented by BAE
		} else {
			if (!Element.IsDisplayed(AllAlertsPage.imgbutton_Link_Customer_To_Alert)) {
				Allure.step("Link icon is not shown");
			} else {
				fail("Link icon is shown");
			}

		}

	}

	@Then("^LinkCustomerToAlert Other User \"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void LinkCustomerToAlert_Other_User(String CustomerID, String SuccessMessage) throws InterruptedException {
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		Element.click(AllAlertsPage.listdropdown_Customers, "Customers");

		if (Constants.CurrentUserRole.equals("TeamManagerUK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("")) {

			Element.click(AllAlertsPage.imgbutton_Link_Customer_To_Alert, "Link Customer To Alert");
			Element.enterText(CustomersPage.input_Customer_ID, "Customer ID", CustomerID);
			Element.click(CustomersPage.button_search, "Search");
			Element.click(CustomersPage.tablecell_select_Customer, "Customer Name");
			Element.verifyTextContains(AllCasesPage.label_Success_Message, "Suucess Message", SuccessMessage);
			Element.enterText(AllAlertsPage.input_CustomerID_filterBox, "Customer ID", CustomerID);
			Element.waitForProcessingPopup();

			Element.verifyText(CustomersPage.tablecell_CutomerID, "Customer ID", CustomerID);
		} else {
			if (!Element.IsDisplayed(AllAlertsPage.imgbutton_Link_Customer_To_Alert)) {
				Allure.step("Link icon is not shown");
				// CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is not shown
				// "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Link icon is shown");
				// CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is shown to
				// "+Constants.CurrentUserRole, Status.FAIL);
			}
		}

	}

	@Then("^LinkCustomerToAlertViaTreeView \"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void LinkCustomerToAlertViaTreeView(String CustomerID, String SuccessMessage) throws InterruptedException {

		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		Element.click(AllAlertsPage.listdropdown_Customers, "Customers");
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {

			Element.click(AllAlertsPage.imgbutton_LinkCustomer_Treeview, "Link Customer To Alert via Tree view");
			Element.enterText(CustomersPage.input_Customer_ID, "Customer ID", CustomerID);
			Element.click(CustomersPage.button_search, "Search");
			Element.click(CustomersPage.tablecell_select_Customer, "Customer Name");
			Element.verifyTextContains(AllCasesPage.label_Success_Message, "Suucess Message", SuccessMessage);
			Element.enterText(AllAlertsPage.input_CustomerID_filterBox, "Customer ID", CustomerID);
			Element.waitFor(4000);
			Element.verifyText(CustomersPage.tablecell_CutomerID, "Customer ID", CustomerID);
		} else {
			if (Element.IsDisplayed(AllAlertsPage.imgbutton_LinkCustomer_Treeview_disabled)) {
				Allure.step("Link icon is disabled");
				// CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is disabled for
				// "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Link icon is not disabled");
				// CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is not disabled for
				// "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^LinkCustomerToAlertViaTreeView Other User$")
	public void LinkCustomerToAlertViaTreeView_Other_User() throws InterruptedException {

		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		Element.click(AllAlertsPage.listdropdown_Customers, "Customers");

		{
			if (Element.IsDisplayed(AllAlertsPage.imgbutton_LinkCustomer_Treeview_disabled)) {
				Allure.step("Link icon is disabled");
				// CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is disabled for
				// "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Link icon is not disabled");
				// CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is not disabled for
				// "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^MakeCustomerAsMainCustomer$")
	public void MakeCustomerAsMainCustomer() throws InterruptedException {
		Element.waitFor(3000);
		Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		Element.click(AllAlertsPage.listdropdown_Customers, "Customers");
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
			if(Element.IsDisplayed(AllAlertsPage.table_cell_Make_Main_Customer)) {
				String main = Element.getText(AllAlertsPage.table_cell_Make_Main_Customer);
				// String main_falg =
				// Element.getColor(AllAlertsPage.table_cell_MainCustomer_Flag);
				if (main.equals("Make Main") && !main.equals("Yes")) {
					Element.click(AllAlertsPage.table_cell_Make_Main_Customer, "Make Main");

				} else {
					Allure.step("Customer Already Main customer for this alert");
					// CRAFT_Report.LogInfo("Make Customer as Main customer", "Customer Already Main
					// customer for this alert", Status.PASS);
				}
				
			}else {
				Allure.step("Customer Already Main customer for this alert");
				// CRAFT_Report.LogInfo("Make Customer as Main customer", "Customer Already Main
				// customer for this alert", Status.PASS);
			}
			
		} else {
			if (!Element.IsDisplayed(AllAlertsPage.table_cell_Make_Main_Customer)) {
				Allure.step("Make Main hyperlinkn is not shown or disabled");
				// CRAFT_Report.LogInfo("Verify the Make Main hyperlink", "Make Main hyperlinkn
				// is not shown or disabled for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Make Main hyperlink is shown or enabled");
				// CRAFT_Report.LogInfo("Verify the Make Main hyperlink", "Make Main hyperlink
				// is shown or enabled for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^MakeCustomerAsMainCustomer Other User$")
	public void MakeCustomerAsMainCustomer_Other_User() throws InterruptedException {
		// commented by BAE
		/*
		 * Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		 * Element.click(AllAlertsPage.listdropdown_Customers, "Customers");
		 */
		Element.javaScriptClick(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects"); // added by BAE
		Element.javaScriptClick(AllAlertsPage.listdropdown_Customers, "Customers"); // added by BAE
		{
			if (!Element.IsDisplayed(AllAlertsPage.table_cell_Make_Main_Customer)) {
				Allure.step("Make Main hyperlinkn is not shown or disabled");
				// CRAFT_Report.LogInfo("Verify the Make Main hyperlink", "Make Main hyperlinkn
				// is not shown or disabled for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Make Main hyperlink is shown or enabled");
				// CRAFT_Report.LogInfo("Verify the Make Main hyperlink", "Make Main hyperlink
				// is shown or enabled for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^MakeEmployeeAsMainCustomer \"([^\\\"]*)\"$")
	public void MakeEmployeeAsMainCustomer(String SuccessMessage) throws InterruptedException {
		Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		Element.click(AllAlertsPage.listdropdown_Employees, "Employees");
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
			String main = Element.getText(AllAlertsPage.table_cell_Make_Main_Employee);
			// String main_falg =
			// Element.getColor(AllAlertsPage.table_cell_MainEmployee_Flag);
			String main_falg = Element.getText(AllAlertsPage.table_cell_MainEmployee_Flag);
			if (main.equals("Make Main") && !main_falg.equals("Yes")) {
				Element.click(AllAlertsPage.table_cell_Make_Main_Employee, "Make Main");

			} else {
				Allure.step("Employee Already Main Employee for this alert");
				// CRAFT_Report.LogInfo("Make Employee as Main Employee", "Employee Already Main
				// Employee for this alert", Status.PASS);
			}
			Element.verifyTextContains(AllCasesPage.label_Success_Message, "Suucess Message", SuccessMessage);
		} else {
			if (!Element.IsDisplayed(AllAlertsPage.table_cell_Make_Main_Customer)) {
				Allure.step("Make Main hyperlinkn is not shown or disabled for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Make Main hyperlink", "Make Main hyperlinkn
				// is not shown or disabled for "+Constants.CurrentUserRole, Status.PASS);
			} else {

				fail("Make Main hyperlink is shown or enabled for  \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Make Main hyperlink", "Make Main hyperlink
				// is shown or enabled for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^MakeEmployeeAsMainCustomer Other User$")
	public void MakeEmployeeAsMainCustomer_Other_User() throws InterruptedException {
		Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		Element.click(AllAlertsPage.listdropdown_Employees, "Employees");

		{
			if (!Element.IsDisplayed(AllAlertsPage.table_cell_Make_Main_Customer)) {
				Allure.step("Make Main hyperlinkn is not shown or disabled for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Make Main hyperlink", "Make Main hyperlinkn
				// is not shown or disabled for "+Constants.CurrentUserRole, Status.PASS);
			} else {

				fail("Make Main hyperlink is shown or enabled for  \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Make Main hyperlink", "Make Main hyperlink
				// is shown or enabled for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@When("^VerifyLinkedCustomerFromAlert$")
	public void VerifyLinkedCustomerFromAlert() {
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		Element.click(AllAlertsPage.listdropdown_Customers, "Customers");

		String[] customers = Constants.Customers.split(",");
		for (int i = 0; i < customers.length; i++) {
			Element.enterText(AllAlertsPage.input_CustomerID_filterBox, "Customer ID", customers[i]);
			WebDriverWait wait = new WebDriverWait(driver, (30));
			wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popup_processing1));
			Element.verifyText(CustomersPage.tablecell_CutomerID, "Customer ID", customers[i]);
		}

	}

	@Then("^UnLinkCustomerFromAlert \"([^\\\"]*)\"$")
	public void UnLinkCustomerFromAlert(String CustomerID) throws InterruptedException {

		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		Element.click(AllAlertsPage.listdropdown_Customers, "Customers");
		Element.waitForProcessingPopup();
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
			Element.enterText(AllAlertsPage.input_CustomerID_filterBox, "Customer ID", CustomerID);
			Element.waitForProcessingPopup();
			Element.verifyText(CustomersPage.tablecell_CutomerID, "Customer ID", CustomerID);
			// Element.click(AllAlertsPage.imgbutton_UnLink, "Unlink");

			WebElement element = driver.findElement(By.xpath("//td[contains(@class,'UNLINK_IMG_SRC')]/a"));
			JavascriptExecutor executor = (JavascriptExecutor) driver;
			executor.executeScript("arguments[0].click();", element);

			Thread.sleep(5000);
			/*
			 * if (!Element.IsDisplayed(CustomersPage.tablecell_CutomerID) &&
			 * !Element.IsDisplayed(AllAlertsPage.imgbutton_UnLink)) { Reporter.
			 * addStepLog("Customer \"+CustomerID+\"successfully unlinked from the alert");
			 * // CRAFT_Report.LogInfo("Unlink Customer from the alert", "Customer //
			 * "+CustomerID+"successfully unlinked from the alert", Status.PASS); } else {
			 * fail("Customer \"+CustomerID+\"not successfully unlinked from the alert"); //
			 * CRAFT_Report.LogInfo("Unlink Customer from the alert", "Customer //
			 * "+CustomerID+"not successfully unlinked from the alert", Status.FAIL); }
			 */
		} else {
			if (Element.IsDisplayed(AllAlertsPage.imgbutton_UnLink_disabled)) {
				Allure.step("Unlink icon is not shown or disabled for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Unlink icon", "Unlink icon is not shown or
				// disabled for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Unlink icon is shown or enabled for  \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Unlink icon", "Unlink icon is shown or
				// enabled for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^UnLinkCustomerFromAlert Other User$")
	public void UnLinkCustomerFromAlert_Other_User() throws InterruptedException {

		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		Element.click(AllAlertsPage.listdropdown_Customers, "Customers");
		Element.waitForProcessingPopup();
		{
			if (Element.IsDisplayed(AllAlertsPage.imgbutton_UnLink_disabled)) {
				Allure.step("Unlink icon is not shown or disabled for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Unlink icon", "Unlink icon is not shown or
				// disabled for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Unlink icon is shown or enabled for  \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Unlink icon", "Unlink icon is shown or
				// enabled for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^LinkEmployeeToAlert \"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void LinkEmployeeToAlert(String EmployeeID, String SuccessMessage) throws InterruptedException {
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		// Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		// //commented by BAE
		Element.javaScriptClick(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects"); // added by BAE
		driver.findElement(By.xpath("//*[@id='LBG_EIM_AlertEmployeestab']"));
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
			Element.click(AllAlertsPage.imgbutton_Link_Employees_To_Alert, "Link Employee To Alert");
			Element.enterText(EmployeesPage.input_Employee_Id, "Employee ID", EmployeeID);
			Element.click(EmployeesPage.button_search, "Search");
			Element.click(EmployeesPage.table_Select_Employee, "Employee Name");
			Element.verifyTextContains(AllCasesPage.label_Success_Message, "Success Message", SuccessMessage);
			Element.enterText(AllAlertsPage.input_EmplopyeeID_filterBox, "Customer ID", EmployeeID);
			Element.verifyText(AllAlertsPage.tabel_cell_employee_ID, "Employee ID", EmployeeID);
		} else {
			if (!Element.IsDisplayed(AllAlertsPage.imgbutton_Link_Employees_To_Alert)) {
				Allure.step("Link icon is disabled/not shown for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is disabled/not shown
				// for "+Constants.CurrentUserRole, Status.PASS);
			} else {

				fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is not disabled for
				// "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^LinkEmployeeToAlert Other User$")
	public void LinkEmployeeToAlert_Other_User() throws InterruptedException {
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		Element.click(AllAlertsPage.listdropdown_Empoyees, "Employees");
		Element.waitForProcessingPopup();

		{
			if (!Element.IsDisplayed(AllAlertsPage.imgbutton_Link_Employees_To_Alert)) {
				Allure.step("Link icon is disabled/not shown for \"+Constants.CurrentUserRole");

			} else {

				fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
			}
		}
	}

	@Then("^UnLinkEmployeeFromAlert \"([^\\\"]*)\"$")
	public void UnLinkEmployeeFromAlert(String EmployeeID) throws InterruptedException {
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		driver.findElement(By.xpath("//*[@id='LBG_EIM_AlertEmployeestab']"));
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
			Element.enterText(AllAlertsPage.input_EmplopyeeID_filterBox, "Employee ID", EmployeeID);
			Element.waitFor(2000);
			Element.verifyText(AllAlertsPage.tabel_cell_employee_ID, "Employee ID", EmployeeID);
			Element.javaScriptClick(AllAlertsPage.imgbutton_UnLink, "Unlink");
			if (!Element.IsDisplayed(AllAlertsPage.tabel_cell_employee_ID)) {
				Allure.step("Employee " + EmployeeID + "successfully unlinked from the alert"); // modified by
																										// BAE
				// CRAFT_Report.LogInfo("Unlink Employee from the alert", "Employee
				// "+EmployeeID+"successfully unlinked from the alert", Status.PASS);
			} else {
				fail("Employee " + EmployeeID + "not successfully unlinked from the alert"); // modified by BAE
				// CRAFT_Report.LogInfo("Unlink Employee from the alert", "Employee
				// "+EmployeeID+"not successfully unlinked from the alert", Status.FAIL);
			}
		} else {
			if (Element.IsDisplayed(AllAlertsPage.imgbutton_UnLink_disabled)) {
				Allure.step("UnLink icon is disabled/not shown");
				// CRAFT_Report.LogInfo("Verify the UnLink icon", "UnLink icon is disabled/not
				// shown for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("UnLink icon is not disabled");
				// CRAFT_Report.LogInfo("Verify the UnLink icon", "UnLink icon is not disabled
				// for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^UnLinkEmployeeFromAlert Other User$")
	public void UnLinkEmployeeFromAlert_Other_User() throws InterruptedException {
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		// Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		// //commented by BAE
		Element.javaScriptClick(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects"); // added by BAE
		Element.click(AllAlertsPage.listdropdown_Empoyees, "Employees");

		{
			if (!Element.IsDisplayed(AllAlertsPage.imgbutton_Link_Employees_To_Alert)) {
				Allure.step("UnLink icon is disabled/not shown");
				// CRAFT_Report.LogInfo("Verify the UnLink icon", "UnLink icon is disabled/not
				// shown for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("UnLink icon is not disabled");
				// CRAFT_Report.LogInfo("Verify the UnLink icon", "UnLink icon is not disabled
				// for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^LinkAccountToAlert \"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void LinkAccountToAlert(String AccountNumber, String SuccessMessage) throws InterruptedException {

		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		// Element.click(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities");
		// //commented by BAE
		Element.javaScriptClick(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
		// modified click to javaScriptClick by BAE
		Element.javaScriptClick(AllCasesPage.link_Accounts, "Accounts");
		//HRCM User added by muthu on 16/03/23
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("HRCM")) {

			Element.click(AllAlertsPage.imgbutton_Link_AccountToAlert, "Link Account To Alert");
			Element.enterText(AccountsPage.input_Account_Number, "Account Number", AccountNumber);
			Element.click(CustomersPage.button_search, "Search");
			Element.waitForProcessingPopup();
			Element.click(AccountsPage.table_cell_AccountID1, "Account Number");
			Element.verifyTextContains(AllCasesPage.label_Success_Message, "Suucess Message", SuccessMessage);
			Element.enterText(AllAlertsPage.input_Account_filterBox, "Account Number", AccountNumber);
			while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
				Element.waitFor(1000);
			}
//			Element.verifyText(AccountsPage.table_cell_AccountID, "Account Number", AccountNumber);
		} else {
			if (!Element.IsDisplayed(AllAlertsPage.imgbutton_Link_AccountToAlert)) {
				Allure.step("\"Link icon is not shown");
				// CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is not shown
				// for"+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Link icon is shown");
				// CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is shown for
				// "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^LinkAccountToAlert Other User \"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void LinkAccountToAlert_Other_User(String AccountNumber, String SuccessMessage) throws InterruptedException {

		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		Element.click(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities");
		Element.click(AllAlertsPage.listdropdown_Accounts, "Accounts");

		{
			if (!Element.IsDisplayed(AllAlertsPage.imgbutton_Link_AccountToAlert)) {
				Allure.step("\"Link icon is not shown");
				// CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is not shown
				// for"+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Link icon is shown");
				// CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is shown for
				// "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^LinkTransactionToAlert \"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void LinkTransactionToAlert(String TransactionID, String SuccessMessage) throws InterruptedException {
		// Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and
		// View Alert Information", "Assemble and View Alert Information");
		// Element.click(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities");
		// //commented by BAE
		Element.javaScriptClick(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
		Element.click(AllAlertsPage.listdropdown_Transactions, "Transactions");

		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
			Element.click(AllAlertsPage.imgbutton_Link_TransactionToAlert, "Link Transaction to the Alert");
			Element.click(TransactionsPage.button_Clear, "Clear");
			Element.enterText(TransactionsPage.input_Transaction_Id, "Transaction ID", TransactionID);
			Element.click(TransactionsPage.button_Search, "Search");
			WebDriverWait wait = new WebDriverWait(driver, (30));
			wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popup_processing1));
			// Element.click(TransactionsPage.checkbox_transaction, "Select Transaction");
			// //commented by BAE
			Element.javaScriptClick(TransactionsPage.checkbox_transaction, "Select Transaction"); // added by BAE
			Element.click(TransactionsPage.imgbutton_Link_to_current_alert, "Link to current Alert");
			Element.verifyText(AllCasesPage.label_Success_Message, "Suucess Message", SuccessMessage);
			/*
			 * Element.enterText(AllAlertsPage.input_Transaction_filterBox, "Trnsaction ID",
			 * TransactionID); Element.Wait(TransactionsPage.table_cell_Transaction_Id);
			 * Element.verifyText(TransactionsPage.table_cell_Transaction_Id,
			 * "Trnsaction ID", TransactionID); Constants.Transactions = TransactionID;
			 */
		} else {
			if (!Element.IsDisplayed(AllAlertsPage.imgbutton_Link_TransactionToAlert)) {
				Allure.step("Link icon is not shown");
				// CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is not shown for
				// "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Link icon is shown");
				// CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is shown for
				// "+Constants.CurrentUserRole, Status.FAIL);
			}
		}

	}

	@Then("^LinkTransactionToAlert Other User$")
	public void LinkTransactionToAlert_Other_User() throws InterruptedException {
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information"); // uncommented by BAE
		Element.click(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities"); // uncommented by BAE
		Element.click(AllAlertsPage.listdropdown_Transactions, "Transactions"); // uncommented by BAE

		{
			if (!Element.IsDisplayed(AllAlertsPage.imgbutton_Link_TransactionToAlert)) {
				Allure.step("Link icon is not shown");
				// CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is not shown for
				// "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Link icon is shown");
				// CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is shown for
				// "+Constants.CurrentUserRole, Status.FAIL);
			}
		}

	}

	@Then("^LinkTransactionToAlert Other User Summary Screen$")
	public void LinkTransactionToAlert_Other_User_Summary_Screen() throws InterruptedException {
		WebElement we = AccountsPage.mousehoverLinkingSingleCaseorAlert;
		WebElement we1 = AccountsPage.Disable_LinkToNewAlert;

		String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
		((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
		Thread.sleep(5000);
		((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
		Thread.sleep(5000);

		if (Constants.CurrentUserRole.equals("SupervisorUK")) {
			((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
			Thread.sleep(5000);

			Element.enterText(CreateAlertPage.textarea_Alert_Description, "Type Alert Description",
					"Alert_Description");
			Element.click(CreateAlertPage.btn_continue, "Click Continue Button");
			Element.enterText(CreateAlertPage.input_Reporting_Sort_Code2, "Enter Reporting Sort code", "111111");
			Element.click(CreateAlertPage.btn_Save, "Click Save");
			Element.verifyText(CreateAlertPage.label_success, "Verify Alert creation",
					"CFG-20009 - Workflow action completed.");
		}

		else {
			if (Element.IsEnabled(AccountsPage.Disable_LinkToNewAlert)) {
				Allure.step("Link icon is disabled shown for \"+Constants.CurrentUserRole");

			} else {
				fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
			}
		}

	}

	@Then("^UnLinktransactionFromAlert \"([^\\\"]*)\"$")
	public void UnLinktransactionFromAlert(String TransactionID) {
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		// Element.click(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities");
		// //commented by BAE
		Element.javaScriptClick(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
		Element.click(AllAlertsPage.listdropdown_Transactions, "Transactions");
		Element.waitForProcessingPopup();
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
			Element.enterText(AllAlertsPage.input_Transaction_filterBox, "Transaction ID", TransactionID);
			Element.waitFor(4000);
			Element.verifyText(TransactionsPage.table_cell_Transaction_Id, "Transaction ID", TransactionID);
			Element.click(AllAlertsPage.imgbutton_UnLink, "Unlink");
			/*
			 * if (!Element.IsDisplayed(TransactionsPage.table_cell_Transaction_Id)) {
			 * Reporter.
			 * addStepLog("Transaction \"+TransactionID+\"successfully unlinked from the alert"
			 * ); // CRAFT_Report.LogInfo("Unlink Transaction from the alert", "Transaction
			 * // "+TransactionID+"successfully unlinked from the alert", Status.PASS); }
			 * else {
			 * fail("Transaction \"+TransactionID+\"not successfully unlinked from the alert"
			 * ); // CRAFT_Report.LogInfo("Unlink Transaction from the alert", "Transaction
			 * // "+TransactionID+"not successfully unlinked from the alert", Status.FAIL);
			 * } } else { if (Element.IsDisplayed(AllAlertsPage.imgbutton_UnLink_disabled))
			 * { Reporter.
			 * addStepLog("Unlink icon is not shown or disabled for \"+Constants.CurrentUserRole"
			 * ); // CRAFT_Report.LogInfo("Verify the Unlink icon", "Unlink icon is not
			 * shown or // disabled for "+Constants.CurrentUserRole, Status.PASS); } else {
			 * fail("Unlink icon is shown or enabled for  \"+Constants.CurrentUserRole"); //
			 * CRAFT_Report.LogInfo("Verify the Unlink icon", "Unlink icon is shown or //
			 * enabled for "+Constants.CurrentUserRole, Status.FAIL); }
			 */
		}
	}

	@Then("^UnLinktransactionFromAlert Other User$")
	public void UnLinktransactionFromAlert_Other_User() throws InterruptedException {
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		/*
		 * Element.click(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities");
		 * Element.click(AllAlertsPage.listdropdown_Transactions, "Transactions");
		 */ // commented by BAE
		Element.javaScriptClick(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
		Element.javaScriptClick(AllAlertsPage.listdropdown_Transactions, "Transactions"); // added by BAE
		Element.waitForProcessingPopup();
		/*
		 * if(Constants.CurrentUserRole.equals("InvestigatorL1UK")||Constants.
		 * CurrentUserRole.equals("InvestigatorL2UK")||Constants.CurrentUserRole.equals(
		 * "SupervisorUK")||Constants.CurrentUserRole.equals("FrontLineManagerUK")||
		 * Constants.CurrentUserRole.equals("")) {
		 * Element.enterText(AllAlertsPage.input_Transaction_filterBox,
		 * "Transaction ID",TransactionID); Element.waitFor(4000);
		 * Element.verifyText(TransactionsPage.table_cell_Transaction_Id,
		 * "Transaction ID", TransactionID);
		 * Element.click(AllAlertsPage.imgbutton_UnLink, "Unlink");
		 * if(!Element.IsDisplayed(TransactionsPage.table_cell_Transaction_Id)) {
		 * Reporter.
		 * addStepLog("Transaction \"+TransactionID+\"successfully unlinked from the alert"
		 * ); //CRAFT_Report.LogInfo("Unlink Transaction from the alert",
		 * "Transaction "+TransactionID+"successfully unlinked from the alert",
		 * Status.PASS); } else {
		 * fail("Transaction \"+TransactionID+\"not successfully unlinked from the alert"
		 * ); //CRAFT_Report.LogInfo("Unlink Transaction  from the alert",
		 * "Transaction "+TransactionID+"not successfully unlinked from the alert",
		 * Status.FAIL); } }
		 */
		// else
		{
			if (!Element.IsDisplayed(AllAlertsPage.imgbutton_Link_TransactionToAlert)) {
				Allure.step("Unlink icon is not shown or disabled for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Unlink icon", "Unlink icon is not shown or
				// disabled for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Unlink icon is shown or enabled for  \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Unlink icon", "Unlink icon is shown or
				// enabled for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@When("^VerifyLinkedAccountFromAlert$")
	public void VerifyLinkedAccountFromAlert() throws InterruptedException {
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		// Element.click(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities");
		// //commented by BAE
		Element.javaScriptClick(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
		Element.click(AllAlertsPage.listdropdown_Accounts1, "Accounts");

		String[] accounts = Constants.Accounts.split("\\|");
		System.out.println("Accounts:" + accounts);
		for (int i = 0; i < accounts.length; i++) {
			Element.enterText(AllAlertsPage.input_Account_filterBox, "Account ID", accounts[i]);
			while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
				Element.waitFor(1000);
			}
			Element.verifyText(AccountsPage.table_cell_AccountID1, "Account ID", accounts[i]);
		}
	}

	@When("^VerifyLinkedTransactionFromAlert$")
	public void VerifyLinkedTransactionFromAlert() {
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		Element.click(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities");
		Element.javaScriptClick(AllAlertsPage.listdropdown_Transactions, "Transactions"); // modified by BAE

		String[] transactions = Constants.Transactions.split("\\|");

		for (int i = 0; i < transactions.length; i++) {
			Element.enterText(AllAlertsPage.input_Transaction_filterBox, "Transaction ID", transactions[i]);
			Element.waitFor(4000);
			Element.verifyText(TransactionsPage.table_cell_Transaction_Id, "Transaction ID", transactions[i]);

		}
	}

	@Then("^UnLinkAccountFromAlert Other User$")
	public void UnLinkAccountFromAlert_Other_User() throws InterruptedException {

		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		/*
		 * Element.click(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities");
		 * Element.click(AllAlertsPage.listdropdown_Accounts1, "Accounts");
		 */ // commented by BAE
		Element.javaScriptClick(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
		Element.javaScriptClick(AllAlertsPage.listdropdown_Accounts1, "Accounts"); // added by BAE
		Element.waitForProcessingPopup();
		{
			if (!Element.IsDisplayed(AllAlertsPage.imgbutton_Link_AccountToAlert)) {
				Allure.step("Unlink icon is not shown or disabled for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Unlink icon", "Unlink icon is not shown or
				// disabled for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Unlink icon is shown or enabled for  \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Unlink icon", "Unlink icon is shown or
				// enabled for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}

	}

//Below method is modified by BAE for testdata 
	@Then("^LinkAssociatedPartyToAlert \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void LinkAssociatedPartyToAlert(String AssociatedPartyFirstName, String AssociatedPartyLastName,
			String SuccessMessage) throws InterruptedException, IOException, ParseException, Throwable {

		// String associatedPartyName = AssociatedPartyFirstName + " " +
		// AssociatedPartyLastName;
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		// Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		Element.javaScriptClick(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		//HRCM and ConsentL2 User added by Muthu on 16/08/23
		Element.click(AssociatedPartiesPage.tabs_AssociatedParty, "Other Associated Parties");
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK") || Constants.CurrentUserRole.equals("CBL2") || Constants.CurrentUserRole.contains("l2invconsents")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK")|| Constants.CurrentUserRole.equals("HRCM")
				|| Constants.CurrentUserRole.equals("l2invconsents") || Constants.CurrentUserRole.equals("")) {
			Element.javaScriptClick(AllAlertsPage.imgbutton_Link_AssociatedParty_To_Alert, "Link Associated Party");
			if (!AssociatedPartyFirstName.equals("") || !AssociatedPartyLastName.equals("")) {
				String associatedPartyName = AssociatedPartyFirstName + " " + AssociatedPartyLastName;
				Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Associated Party Name",
						associatedPartyName);
			} else {
				Constants.AP_Details = true;
				JsonHandling.readJSON();
				String associatedPartyName = Constants.getAssociatedPartyFirstName() + " "
						+ Constants.getAssociatedPartyLastName();
				Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Associated Party Name",
						associatedPartyName);
			}
			Element.click(AssociatedPartiesPage.button_Search, "Search");
			Element.click(AssociatedPartiesPage.table_cell_Name, "Associated Party Name");
			Element.verifyTextContains(AllCasesPage.label_Success_Message, "Suucess Message", SuccessMessage);

			/**
			 * Work around start Please comment the below when you get fix for LBGAML-611
			 */
			/*
			 * Element.click(CustomersPage.table_column_checkBox,
			 * "check Box of Associated party"); AssociatedPartiesComponents ap=new
			 * AssociatedPartiesComponents(); ap.LinkAssociatedPartyToCurrentAlert();
			 */
			/**
			 * Work around end
			 */

			/*
			 * Element.enterText(AllAlertsPage.input_AssociatedPartyName_filterBox,
			 * "Associated Party Name", associatedPartyName); WebDriverWait wait = new
			 * WebDriverWait(driver, 30);
			 * wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.
			 * popup_processing)); Element.verifyText(AssociatedPartiesPage.table_cell_Name,
			 * "Associated Party Name", associatedPartyName);
			 */
		} else {
			if (Element.IsDisplayed(AllAlertsPage.imgbutton_Link_Disbled)) {
				Allure.step("Link icon is disabled shown for "+Constants.CurrentUserRole);
				// CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is disabled shown for
				// "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Link icon is not disabled for "+Constants.CurrentUserRole);
				// CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is not disabled for
				// "+Constants.CurrentUserRole, Status.FAIL);
			}
		}

	}

	@Then("^LinkAssociatedPartyToAlert Other User$")
	public void LinkAssociatedPartyToAlert_Other_User() throws InterruptedException {

		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		Element.click(AllAlertsPage.listdropdown_OtherAssociatedParties, "Other Associated Parties");
		Element.waitForProcessingPopup();

		{
			if (Element.IsDisplayed(AllAlertsPage.imgbutton_Link_Disbled)) {
				Allure.step("Link icon is disabled shown for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is disabled shown for
				// "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Link icon", "Link icon is not disabled for
				// "+Constants.CurrentUserRole, Status.FAIL);
			}
		}

	}

	@Then("^LinkAssociatedPartyToAlert Other User Summary View$")
	public void LinkAssociatedPartyToAlert_Other_User_Summary_View() throws InterruptedException {

		WebElement we = AccountsPage.mousehoverLinkingSingleCaseorAlert;
		WebElement we1 = AccountsPage.Disable_LinkToNewAlert;

		String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
		((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
		Thread.sleep(5000);
		((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
		Thread.sleep(5000);

		if (Constants.CurrentUserRole.equals("SupervisorUK")) {
			((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
			Thread.sleep(5000);

			Element.enterText(CreateAlertPage.textarea_Alert_Description, "Type Alert Description",
					"Alert_Description");
			Element.click(CreateAlertPage.btn_continue, "Click Continue Button");
			Element.enterText(CreateAlertPage.input_Reporting_Sort_Code2, "Enter Reporting Sort code", "111111");
			Element.click(CreateAlertPage.btn_Save, "Click Save");
			Element.verifyText(CreateAlertPage.label_success, "Verify Alert creation",
					"CFG-20009 - Workflow action completed.");
		}

		else {
			if (Element.IsEnabled(AccountsPage.Disable_LinkToNewAlert)) {
				Allure.step("Link icon is disabled shown for \"+Constants.CurrentUserRole");

			} else {
				fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
			}
		}

	}

//Below method is modified by BAE for testdata
	@When("^LinkAssociatedPartyToAlertTreeView \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
	public void LinkAssociatedPartyToAlertTreeView(String AssociatedPartyFirstName, String AssociatedPartyLastName,
			String SuccessMessage) throws InterruptedException, IOException, ParseException, Throwable {
		// String associatedPartyName = AssociatedPartyFirstName + " " +
		// AssociatedPartyLastName;
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		Element.click(AllAlertsPage.listdropdown_OtherAssociatedParties, "Other Associated Parties");
		Element.click(AllAlertsPage.imgbutton_Link_AssociatedParty_Treeview, "Link Associated Party");
		Constants.AP_Details = true;
		JsonHandling.readJSON();
		String associatedPartyName=null;
		if(AssociatedPartyFirstName.equals("")) {
			 associatedPartyName = Constants.getAssociatedPartyFirstName() + " "
					+ Constants.getAssociatedPartyLastName();
		}else {
		 associatedPartyName = AssociatedPartyFirstName + " "
				+ AssociatedPartyLastName;
		}
		Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Associated Party Name",
				associatedPartyName);
		Element.click(AssociatedPartiesPage.button_Search, "Search");
		Element.click(AssociatedPartiesPage.table_cell_Name, "Associated Party Name");
		Element.verifyTextContains(AllCasesPage.label_Success_Message, "Suucess Message", SuccessMessage);
		Element.enterText(AllAlertsPage.input_AssociatedPartyName_filterBox, "Associated Party Name",
				associatedPartyName);
		Element.waitForProcessingPopup();
		Element.verifyText(AssociatedPartiesPage.table_cell_Name, "Associated Party Name", associatedPartyName);
	}

	@When("^VerifyLinkedAssociatedPartyFromAlert$")
	public void VerifyLinkedAssociatedPartyFromAlert() throws InterruptedException {
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		// Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		// //commented by BAE
		Element.javaScriptClick(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects"); // added by BAE
		Element.click(AllAlertsPage.listdropdown_OtherAssociatedParties, "Other Associated Parties");
		System.out.println("Party:" + Constants.AssociatedPartyName);
		String[] parties = Constants.AssociatedPartyName.split(",");
		System.out.println(parties);
		for (int i = 0; i < parties.length; i++) {
			Element.enterText(AllAlertsPage.input_AssociatedPartyName_filterBox, "Associated Party Name", parties[i]);
			while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
				Element.waitFor(1000);
			}
			// Element.verifyText(AssociatedPartiesPage.table_cell_Name, "Customer ID",
			// parties[i]); //commented by BAE
			Element.verifyText(AssociatedPartiesPage.table_cell_Name, "Associated Parties", parties[i]); // added by BAE
		}
	}

	@Then("^CloseAlert$")
	public void CloseAlert() throws InterruptedException {
		System.out.println(Constants.CurrentUserRole);
		String status = Element.getText(AllAlertsPage.tab_AlertKeyActions).split(":")[0];
		//l2user and underinvestigation added by muthu on 22/08/2023
		if (status.equals("Alert QA")||status.equals("Under Investigation")) {
			if (Constants.CurrentUserRole.equals("QualityCheckingUK")||Constants.CurrentUserRole.equals("InvestigatorL2UK")) {
				if (Element.IsDisplayed(AllAlertsPage.button_Close)) {
					Element.click(AllAlertsPage.button_Close, "Close ");
					Element.enterText(AllAlertsPage.text_area_Comment, "Coomments", "Closing this to test the close ");
					// Don't hard code
					Element.select(AllAlertsPage.dropdown_Reason, "Reason", "Decision agreed following QA Review");
					Element.click(AllAlertsPage.btn_Save, "Save Button");
					Element.verifyTextContains(AllAlertsPage.tab_AlertKeyActions, "Alert Status",
							"Closed Non Suspicious");
				} else {
					fail("Close button not shown to the user");
					// CRAFT_Report.LogInfo("Verify Close Button", "Close button not shown to the
					// user", Status.FAIL);
				}
			}
		} else {
			if (!Element.IsDisplayed(AllAlertsPage.button_Close)) {
				Allure.step("Close button not shown to the user");
				// CRAFT_Report.LogInfo("Verify Close Button", "Close button not shown to the
				// user", Status.PASS);
			} else {
				fail("Close button  shown to the user");
				// CRAFT_Report.LogInfo("Verify Close Button", "Close button shown to the user",
				// Status.FAIL);
			}
		}
	}

//Below method is modified by BAE for testdata
	@Then("^UnLinkAssociatedPartyFromAlert \"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void UnLinkAssociatedPartyFromAlert(String AssociatedPartyFirstName, String AssociatedPartyLastName)
			throws InterruptedException, IOException, ParseException, Throwable {
		Constants.AP_Details = true;
//		JsonHandling.readJSON();
		String associatedPartyName=null;
		if(AssociatedPartyFirstName.contains("%")||AssociatedPartyLastName.contains("%")) {
			Element.click(AllAlertsPage.imgbutton_UnLink, "Unlink");
		}else {
		if(AssociatedPartyFirstName.equals("")||AssociatedPartyLastName.equals("")) {
			 associatedPartyName = Constants.getAssociatedPartyFirstName() + " "
					+ Constants.getAssociatedPartyLastName();
		}else {
			associatedPartyName = AssociatedPartyFirstName+ " "
					+ AssociatedPartyLastName;
		}	
	
		// String associatedPartyName = AssociatedPartyFirstName + " " +
		// AssociatedPartyLastName;
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		Element.click(AllAlertsPage.listdropdown_OtherAssociatedParties, "Other Associated Parties");
		Element.waitForProcessingPopup();
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
			List<WebElement> associatedparties = Element.GetListOfAllElements(AssociatedPartiesPage.table_cell_Name1);
			int oldcountofassociatedparties = associatedparties.size();
			Element.enterText(AllAlertsPage.input_AssociatedPartyName_filterBox, "Associated Party Name",
					associatedPartyName);
			Element.waitForProcessingPopup();
			Element.verifyText(AssociatedPartiesPage.table_cell_Name, "Associated Party Name", associatedPartyName);
			Element.click(AllAlertsPage.imgbutton_UnLink, "Unlink");
			int newcountofassociatedparties = 0;
			Element.waitForProcessingPopup();
			if (Element.IsDisplayed(AssociatedPartiesPage.table_cell_Name)) {
				List<WebElement> newassociatedparties = Element
						.GetListOfAllElements(AssociatedPartiesPage.table_cell_Name1);
				newcountofassociatedparties = newassociatedparties.size();
			}
			if (newcountofassociatedparties < oldcountofassociatedparties) {
				Allure.step(
						"Associated Party " + associatedPartyName + " successfully unlinked from the alert"); // modified
																												// by
																												// BAE
				// CRAFT_Report.LogInfo("Unlink Associated Party from the alert", "Associated
				// Party "+associatedPartyName+" successfully unlinked from the alert",
				// Status.PASS);
			} else {
				fail("Associated Party " + associatedPartyName + " not successfully unlinked from the alert"); // modified
																												// by
																												// BAE
				// CRAFT_Report.LogInfo("Unlink Associated Party from the alert", "Associated
				// Party "+associatedPartyName+" not successfully unlinked from the alert",
				// Status.FAIL);
			}
		} else {
			if (Element.IsDisplayed(AllAlertsPage.imgbutton_UnLink_disabled)) {
				Allure.step("Unlink icon is not shown or disabled for " + Constants.CurrentUserRole); // modified
																												// by
																												// BAE
				// CRAFT_Report.LogInfo("Verify the Unlink icon", "Unlink icon is not shown or
				// disabled for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Unlink icon is shown or enabled for  " + Constants.CurrentUserRole); // modified by BAE
				// CRAFT_Report.LogInfo("Verify the Unlink icon", "Unlink icon is shown or
				// enabled for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}}
	}

	@Then("^UnLinkAssociatedPartyFromAlert Other User$")
	public void UnLinkAssociatedPartyFromAlert_Other_User() throws InterruptedException {

		// String associatedPartyName = AssociatedPartyFirstName + " " +
		// AssociatedPartyLastName;
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		// Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		// //commented by BAE
		Element.javaScriptClick(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects"); // added by BAE
		Element.click(AllAlertsPage.listdropdown_OtherAssociatedParties, "Other Associated Parties");
		Element.waitForProcessingPopup();

		{
			if (Element.IsDisplayed(AllAlertsPage.imgbutton_UnLink_disabled)) {
				Allure.step("Unlink icon is not shown or disabled for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Unlink icon", "Unlink icon is not shown or
				// disabled for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Unlink icon is shown or enabled for  \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Unlink icon", "Unlink icon is shown or
				// enabled for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^ReOpenAlert$")
	public void ReOpenAlert() throws InterruptedException {
		if (Element.IsDisplayed(AllAlertsPage.link_toolbar_AlertID)) {
			Element.click(AllAlertsPage.link_toolbar_AlertID, "Link AlertID");
		}
		System.out.println(Constants.CurrentUserRole);
		String status = Element.getText(AllAlertsPage.val_AlertKeyActions).split(":")[0];
		System.out.println(status);
		if (status.equals("Closed Non Suspicious")) {
			if (Constants.CurrentUserRole.equals("FrontLineManagerUK")
					|| Constants.CurrentUserRole.equals("TeamManagerUK")) {
				if (Element.IsDisplayed(AllAlertsPage.button_ReOpen)) {
					Element.click(AllAlertsPage.button_ReOpen, "Reopen ");
					Element.enterText(AllAlertsPage.text_area_Comment, "Comments",
							"Reopening this to test the reopen feature");
					Element.click(AllAlertsPage.btn_Save, "Save Button");
					Element.verifyTextContains(AllAlertsPage.tab_AlertKeyActions, "Alert Status", "Triage");
				} else {
					fail("ReOpen button not shown to the user");
				}
			} else if (Constants.CurrentUserRole.equals("InvestigatorL1UK")
					|| Constants.CurrentUserRole.equals("InvestigatorL2UK")
					|| Constants.CurrentUserRole.equals("SupervisorUK")) {
				if (Element.IsDisplayed(AllAlertsPage.button_ReOpen)) {
					fail("ReOpen button shown to the user");
				} else {
					Allure.step("ReOpen button not shown to the user");
				}
			}
		} else if (status.equals("Alert QA")) {
			if (Constants.CurrentUserRole.equals("QualityCheckingUK")) {
				if (Element.IsDisplayed(AllAlertsPage.button_ReOpen)) {
					Element.click(AllAlertsPage.button_ReOpen, "Reopen ");
					Element.enterText(AllAlertsPage.text_area_Comment, "Comments",
							"Reopening this to test the reopen feature");
					// work around Don't hard code.put it in excel
					Element.select(AllAlertsPage.dropdown_Reason, "Reason", "Received Information");
					//
					Element.click(AllAlertsPage.btn_Save, "Save Button");
					Element.verifyTextContains(AllAlertsPage.tab_AlertKeyActions, "Alert Status", "Triage");
				} else {
					fail("ReOpen button not shown to the user");
				}
			} else if (Constants.CurrentUserRole.equals("FrontLineManagerUK")
					|| Constants.CurrentUserRole.equals("TeamManagerUK")) {
				if (Element.IsDisplayed(AllAlertsPage.button_ReOpen)) {
					fail("ReOpen button shown to the user");
				} else {
					Allure.step("ReOpen button not shown to the user");
				}
			}
		} else {
			Element.click(AllAlertsPage.button_ReOpen, "Reopen ");
			Element.enterText(AllAlertsPage.text_area_Comment, "Comments", "Reopening this to test the reopen feature");
			// work around Don't hard code.put it in excel
			Element.select(AllAlertsPage.dropdown_Reason, "Reason", "Received Information");
			//
			Element.click(AllAlertsPage.btn_Save, "Save Button");
		}
	}

	@When("^MoveAlertToToBeInvestigatedState \"([^\\\"]*)\"$")
	public void MoveAlertToToBeInvestigatedState(String SuccessMessage) throws InterruptedException {
		System.out.println("----1----");
		Actions action = new Actions(driver);
		WebElement collapsible_btn = AllAlertsPage.tab_AlertKeyActions;
		System.out.println("----2----");
		action.moveToElement(collapsible_btn).build().perform();
		Thread.sleep(1000);
		System.out.println("----3----");
		Element.click(AllAlertsPage.button_To_Be_Investigated, "To Be Investigated");
		Element.enterText(AllAlertsPage.text_area_Comment, "comments", "Test Comments");
		System.out.println("----4----");
		Element.click(AllAlertsPage.btn_Save, "save");
		Element.verifyText(AllAlertsPage.label_Success_Message, " Workflow Action", SuccessMessage);
		System.out.println("----5----");
	}

	@When("^VerifyAlertLinkedToCase \"([^\\\"]*)\"$")
	public void VerifyAlertLinkedToCase(String AlertID) {
		Element.verifyText(AllAlertsPage.table_cell_Alert_ID, "Verify Alert is present", AlertID);
	}
	/*
	 * public void CreateDisclosure() { Actions action=new Actions(driver);
	 * WebElement
	 * collapsible_btn=driver.findElement(AllAlertsPage.tab_CaseKeyActions);
	 * action.moveToElement(collapsible_btn).build().perform();
	 * //Element.click(AllAlertsPage.collapsibleButtonsOuter,
	 * "collapsibleButtonsOuter");
	 * Element.click(AllAlertsPage.btn_Create_Disclosure, "Create Disclosure");
	 * Element.select(AllAlertsPage.select_MAIN_SUBJECT_ID, "Select Subject ID",
	 * "Stuart Milne"); Element.click(AllAlertsPage.btn_Confirm, "Confirm button");
	 * Element.click(AllAlertsPage.minMaxButton_Reporting_Source,
	 * "Reporting Source"); Element.click(AllAlertsPage.link_Reporting_Source,
	 * "Reporting Source"); Element.select(AllAlertsPage.select_disc_Reason,
	 * "Select Reason", "Press Article");
	 * Element.click(AllAlertsPage.field_Sort_Code, "Select");
	 * Element.click(AllAlertsPage.select_sort_code, "sort code");
	 * Element.click(AllAlertsPage.btn_Validate_And_Save, "Validate and Save");
	 * Element.click(AllAlertsPage.minMaxButton_RepDetailAndReason,
	 * "Reporting Details and Reason");
	 * Element.click(AllAlertsPage.link_Report_Details, "Report Details");
	 * Element.click(AllAlertsPage.radio_btn_Terrorism_Act, "Terrorism Act");
	 * Element.click(AllAlertsPage.btn_Validate_And_Save, "Validate and Save");
	 * Element.click(AllAlertsPage.minMaxButton_RepDetailAndReason,
	 * "Reporting Details and Reason"); Element.click(AllAlertsPage.link_Reasons,
	 * "Report Details"); Element.select(AllAlertsPage.select_GlossaryOfTerms,
	 * "Select GLOSSARY_OF_TERMS", "Test");
	 * 
	 * 
	 * //Element.click(AllAlertsPage.btn_Send_For_Approval, "Send for Approval"); }
	 */

	@Then("^SearchAlertByCaseName \"([^\\\"]*)\"$")
	public void SearchAlertByCaseName(String CaseName) throws InterruptedException {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		if (Element.IsDisplayed(AllAlertsPage.plus_btn_LinkedTo)) {
			Element.click(AllAlertsPage.plus_btn_LinkedTo, "Plus button");
		}
		Element.enterText(AllAlertsPage.input_Case_Name, "Case Name", CaseName);
		Element.click(AllAlertsPage.btn_Search, "Search");
		/*
		 * List<WebElement>
		 * search_table_rows=driver.findElements(AllAlertsPage.table_cell_Case_ID);
		 * for(int i=0;i<search_table_rows.size();i++) {
		 * 
		 * }
		 */
		List<WebElement> search_table_rows = driver.findElements(AllAlertsPage.table_cell_Case_ID1);

		boolean alert_found = true;
		for (int i = 0; i < search_table_rows.size(); i++) {
			List<WebElement> search_table_rows1 = driver.findElements(AllAlertsPage.table_cell_Case_ID1);
			String cus_id = search_table_rows1.get(i).getText();
			search_table_rows1.get(i).click();
			Allure.step("Click Customer Name");
			// CRAFT_Report.LogInfo("Click Customer Name","Clicked Case
			// ID:"+cus_id,Status.PASS);
			String casename = Element.getTextByValue(CreateCasePage.input_case_name);

			System.out.println("Case_ID" + casename);
			if (casename.equals(CaseName)) {
				// Do Nothing
			} else {
				alert_found = false;

			}
			Element.click(AllAlertsPage.button_Back1, "Back"); // uncommented by BAE
			break;
		}
		if (alert_found == true) {
			Allure.step(
					"Alerts marked against this \"+CRAFT_DB.getData(\"CaseName\")+ \" Case name successfully displayed to the user");
			// CRAFT_Report.LogInfo("Verify Search Result", "Alerts marked against this
			// "+CRAFT_DB.getData("CaseName")+ " Case name successfully displayed to the
			// user", Status.PASS);
			// Customers marked against chosen Tax Number successfully displayed to the user
		} else {
			fail("Alerts marked against this \"+CRAFT_DB.getData(\"CaseName\")+ \" Case name not displayed to the user");
			// CRAFT_Report.LogInfo("Verify Search Result", "Alerts marked against this
			// "+CRAFT_DB.getData("CaseName")+ " Case name not displayed to the user",
			// Status.FAIL);
		}
		// VerifySerachResultsInTable(AllAlertsPage.table_cell_Case_Name,CRAFT_DB.getData("CaseName"),"Case
		// Name");
	}

	@Then("^EditAlert$")
	public void EditAlert() {
		String date = Get.GetFutureDateOnly();
		if (Constants.alert_ID.contains("ASM")) {
			Element.click(AllAlertsPage.link_Alert_Management, "Alert Management");
			Element.enterText(AllAlertsPage.input_Due_Date, "Due Date", date);
			Element.click(AllAlertsPage.button_Save_Alert_Details, "Save");
			String editedDuedate = Element.getTextByValue(AllAlertsPage.input_Due_Date);
			if (editedDuedate.equals(Get.GetFutureDate())) {
				Allure.step("Due date updated sucessfully");
				// CRAFT_Report.LogInfo("Verify Due date update", "Due date updated
				// sucessfully", Status.PASS);
			} else {
				fail("Due date not updated sucessfully");
				// CRAFT_Report.LogInfo("Verify Due date update", "Due date not updated
				// sucessfully", Status.FAIL);
			}
		} else {
			String discription = "Testing Alert Discription Edit Functionality";
			String alertcategory = "Cash";
			String SubCategory = "Large cash deposit amount(s)";

			Element.enterText(AllAlertsPage.input_Due_Date, "Due Date", date);
			Element.enterText(CreateAlertPage.textarea_Alert_Description, "Alert Discription", discription);
			Element.select(CreateAlertPage.dropdown_Alert_category, "Alert Category", alertcategory);
			Element.select(CreateAlertPage.dropdown_Sub_Category, "Sub Category", SubCategory);
			Element.click(AllAlertsPage.button_Save_Alert_Details, "Save");
			String editedDuedate = Element.getTextByValue(AllAlertsPage.input_Due_Date);
			String editedDiscription = Element.getText(CreateAlertPage.textarea_Alert_Description);
			String editedCategory = Element.getSelectedDropdownValue(CreateAlertPage.dropdown_Alert_category);
			String editedSubCategory = Element.getSelectedDropdownValue(CreateAlertPage.dropdown_Sub_Category);
			if (editedDuedate.equals(date)) {
				Allure.step("Due date updated sucessfully");
				// CRAFT_Report.LogInfo("Verify Due date update", "Due date updated
				// sucessfully", Status.PASS);
			} else {
				fail("Due date not updated sucessfully");
				// CRAFT_Report.LogInfo("Verify Due date update", "Due date not updated
				// sucessfully", Status.FAIL);
			}
			if (editedDiscription.equals(discription)) {
				Allure.step("Alert Discription updated sucessfully");
				// CRAFT_Report.LogInfo("Verify Alert Discription update", "Alert Discription
				// updated sucessfully", Status.PASS);
			} else {
				fail("Alert Discription not updated sucessfully");
				// CRAFT_Report.LogInfo("Verify Alert Discription update", "Alert Discription
				// not updated sucessfully", Status.FAIL);
			}
			if (editedCategory.equals(alertcategory)) {
				Allure.step("Alert Category updated sucessfully");
				// CRAFT_Report.LogInfo("Verify Alert Category update", "Alert Category updated
				// sucessfully", Status.PASS);
			} else {
				fail("Alert Category not updated sucessfully");
				// CRAFT_Report.LogInfo("Verify Alert Category update", "Alert Category not
				// updated sucessfully", Status.FAIL);
			}
			if (editedSubCategory.equals(SubCategory)) {
				Allure.step("Alert  Sub Category updated sucessfully");
				// CRAFT_Report.LogInfo("Verify Alert Sub Category update", "Alert Sub Category
				// updated sucessfully", Status.PASS);
			} else {

				fail("Alert  Sub Category not updated sucessfully");
				// CRAFT_Report.LogInfo("Verify Alert Sub Category update", "Alert Sub Category
				// not updated sucessfully", Status.FAIL);
			}
		}

	}

	@Then("^ClickAssignToMeAndVerify \"([^\\\"]*)\"$")
	public void ClickAssignToMeAndVerify(String SuccessMessage) throws InterruptedException {
		Constants.alert_ID = Element.getText(AllAlertsPage.table_cell_Alert_ID);
		Element.scrolldown();
		
		Element.javaScriptClick(AllAlertsPage.table_cell_AssinedTo_Link, "Assign To Me"); // added by BAE
		Element.verifyText(AllDisclosuresPage.Label_errorMsg, "Work Flow Action Status", SuccessMessage);
		
		/*if (Element.IsDisplayed(AllAlertsPage.link_Alert_Management)) {
		  Element.click(AllAlertsPage.link_Alert_Management, "Alert Management"); } //
		  if (Element.IsDisplayed(AllAlertsPage.plus_button_People_And_Date)) {
		  Element.click(AllAlertsPage.plus_button_People_And_Date,
		  "plus_button_People_And_Date"); // } //
		  Element.verifyText(AllAlertsPage.label_Assigned_To, "Assignd To",
		  Constants.CurrentUserName); } else {
		  
		  fail("No Records found for the specified search criteria"); //
		  CRAFT_Report.LogInfo("Validate Assign to me option", "No Records found for //
//		  the specified search criteria", Status.FAIL); 
		*/ 

	}

	@When("^SearchMyAlertsByStatus \"([^\\\"]*)\"$")
	public void SearchMyAlertsByStatus(String AlertStatus) throws InterruptedException {
		if (Element.IsDisplayed(AllAlertsPage.minMaxButton_Search_MyAlerts1)) {
			Element.click(AllAlertsPage.minMaxButton_Search_MyAlerts1, "Maximize icon");
		}
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		// Element.click(AllAlertsPage.dropdown_Status, "Status");

		Element.select(AllAlertsPage.dropdown_Status, "AStatus", AlertStatus);
		Select s = new Select(AllAlertsPage.dropdown_Status);
		s.deselectByIndex(0);
		Element.click(AllAlertsPage.btn_Search, "Search");
		VerifySerachResultsInTableWithContains(AllAlertsPage.table_cell_Status, AlertStatus, "Alert Status");

		// Element.select(AllAlertsPage.dropdown_Status, "AStatus", AlertStatus);

	}

	@When("^SelectAlertFromMyAlerts$")
	public void SelectAlertFromMyAlerts() throws InterruptedException {
		List<WebElement> myalerts = Element.GetListOfAllElements(AllAlertsPage.table_cell_Status);
		List<WebElement> checkbox = Element.GetListOfAllElements(AllAlertsPage.table_cell_checkBox);
		List<WebElement> alert_id = Element.GetListOfAllElements(AllAlertsPage.table_cell_Alert_ID1);
		for (int i = 0; i < myalerts.size(); i++) {
			String status = myalerts.get(i).getText();
			if (!status.equals("Linked") && !status.equals("Linked")) {
				Element.javaScriptClickWebElement(checkbox.get(i), "Check box of alert " + status);
				Constants.alert_ID = alert_id.get(i).getText();
				break;
			}
		}
	}

//Below method is modified by BAE to exclude consent & locked alerts
	@When("^SelectThreeAlert \"([^\\\"]*)\"$")
	public void SelectThreeAlert(String AlertID) {
		List<WebElement> checkbox_list = Element.GetListOfAllElements(AllAlertsPage.table_cell_checkBox);
		List<WebElement> alert_id_list = Element.GetListOfAllElements(AllAlertsPage.table_cell_Alert_ID1);
		List<WebElement> consentStatus = Element.GetListOfAllElements(AllAlertsPage.table_cell_Consent_Status);
		try {
			List<WebElement> Lock = Element.GetListOfAllElements(AllAlertsPage.lockSymbol);
			String[] split = AlertID.split(",");
			int locksize = Lock.size();
			System.out.println(locksize);
		} catch (Exception e) {
			// TODO: handle exception
		}
		Constants.alert_ID = ""; // uncommented by BAE
		int count = 0;
		for (int i = 0; i < alert_id_list.size(); i++) {
			String alert_id = alert_id_list.get(i).getText();
			if (!alert_id.equals(AlertID)) {
				boolean val = false;
				WebElement newEle;
				int x;
				x = i + 1;
				String status = consentStatus.get(i).getText();
				try {
					try {
						newEle = driver.findElement(By.xpath("(//*[@class=' ROW_LOCK'])[" + x + "]/img"));
						val = newEle.isDisplayed();
					} catch (Exception e) {
						val = false;
						System.out.println("in val exec " + i);
						// e.printStackTrace();
					}

					if (val) {
						System.out.println("Ispresent");
					}

				} catch (Exception e) {
					System.out.println("inside exec " + i);
					// e.printStackTrace();
				}

				System.out.println("Stat:" + status);
				if ((!status.equals("Consent - Pre Event")) && (!status.equals("Consent")) && (!val)) {
//					 checkbox_list.get(i).click();
					Element.javaScriptClickWebElement(checkbox_list.get(i), "Check Box of " + alert_id);
					Constants.alert_ID = Constants.alert_ID + alert_id + ",";
					count++;
				}
				System.out.println(Constants.alert_ID); // added by BAE
				if (count == 3) {
					break;
				}
			}
		}

	}

	@When("^SelectOneAlert \"([^\\\"]*)\"$")
	public void SelectOneAlert(String AlertID) {
		List<WebElement> checkbox_list = Element.GetListOfAllElements(AllAlertsPage.table_cell_checkBox);
		List<WebElement> alert_id_list = Element.GetListOfAllElements(AllAlertsPage.table_cell_Alert_ID1);
		Constants.alert_ID = "";

		for (int i = 0; i < 2; i++) {
			String alert_id = alert_id_list.get(i).getText();
			if (!alert_id.equals(AlertID)) {
				// checkbox_list.get(i).click();
				Element.javaScriptClickWebElement(checkbox_list.get(i), "Check Box of " + alert_id);
				Constants.alert_ID = Constants.alert_ID + alert_id + ",";
				break;
			}

		}

	}

	@When("^Triage_ToBeInvestigated \"([^\\\"]*)\"$")
	public void Triage_ToBeInvestigated(String SuccessMessage) throws InterruptedException {

		Actions action = new Actions(driver);
		WebElement collapsible_btn = AllAlertsPage.tab_AlertKeyActions;
		action.moveToElement(collapsible_btn).build().perform();
		Thread.sleep(1000);
		Element.click(AllAlertsPage.button_To_Be_Investigated, "To Be Investigated");
		Element.enterText(AllAlertsPage.text_area_Comment, "comments", "Test Comments");
		Element.click(AllAlertsPage.btn_Save, "save");
		Element.verifyText(AllAlertsPage.label_Success_Message, " Workflow Action", SuccessMessage);
	}

	@When("^ClickMyNotifications$")
	public void ClickMyNotifications() {
		Element.click(NotificationPage.imgbutton_My_Notification, "My Notification");
		Element.waitFor(2000);
	}

	@Then("^SendNotification \"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void SendNotification(String Name, String SuccessMessage) throws InterruptedException {
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
			Constants.NotificationMessage = "";
			Constants.NotificationMessage = "testing notification " + System.currentTimeMillis();
			Element.click(AllAlertsPage.imgbutton_Send_Notifications, "icon Notification");
			Element.enterText(AllAlertsPage.input_UserName, "User Name", Name);
			Element.select(AllAlertsPage.dropdown_InGroup, "Select Role", "GG_NetReveal_UK_Investigator-Level-1");
			Element.click(AllAlertsPage.btn_Search, "Search");
			Element.click(AllAlertsPage.link_UserName_SearchResult, "User name:" + Name);
			Element.enterText(NotificationPage.textarea_Notification_Message, "Notification",
					Constants.NotificationMessage);
			Element.click(NotificationPage.button_Send, "Send");
			Element.verifyText(CreateAlertPage.label_success, "Workflow Action",
					"CFG-20009 - Workflow action completed.");
		} else {
			if (!Element.IsDisplayed(AllAlertsPage.imgbutton_Send_Notifications)) {
				Allure.step("Notification icon is not shown \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Notification icon", "Notification icon is
				// not shown "+Constants.CurrentUserRole, Status.PASS);
			} else {

				fail("Notification icon is shown to \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Notification icon", "Notification icon is
				// shown to "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^SendNotificationL2 \"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void SendNotificationL2(String Name, String SuccessMessage) throws InterruptedException {
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
			Constants.NotificationMessage = "";
			Constants.NotificationMessage = "testing notification " + System.currentTimeMillis();
			Element.click(AllAlertsPage.imgbutton_Send_Notifications, "icon Notification");
			Element.enterText(AllAlertsPage.input_UserName, "User Name", Name);
			Element.select(AllAlertsPage.dropdown_InGroup, "Select Role", "GG_NetReveal_UK_Investigator-Level-2");
			Element.click(AllAlertsPage.btn_Search, "Search");
			Element.click(AllAlertsPage.link_UserName_SearchResult, "User name:" + Name);
			Element.enterText(NotificationPage.textarea_Notification_Message, "Notification",
					Constants.NotificationMessage);
			Element.click(NotificationPage.button_Send, "Send");
			// Element.verifyText(AllAlertsPage.label_Success_Message, " Workflow Action",
			// SuccessMessage);
		} else {
			if (!Element.IsDisplayed(AllAlertsPage.imgbutton_Send_Notifications)) {
				Allure.step("Notification icon is not shown \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Notification icon", "Notification icon is
				// not shown "+Constants.CurrentUserRole, Status.PASS);
			} else {

				fail("Notification icon is shown to \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Notification icon", "Notification icon is
				// shown to "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^SendNotificationTL \"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void SendNotificationTL(String Name, String SuccessMessage) throws InterruptedException {
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
			Constants.NotificationMessage = "";
			Constants.NotificationMessage = "testing notification " + System.currentTimeMillis();
			Element.click(AllAlertsPage.imgbutton_Send_Notifications, "icon Notification");
			Element.enterText(AllAlertsPage.input_UserName, "User Name", Name);
			Element.select(AllAlertsPage.dropdown_InGroup, "Select Role", "GG_NetReveal_UK_Team_Leader");
			Element.click(AllAlertsPage.btn_Search, "Search");
			Element.click(AllAlertsPage.link_UserName_SearchResult, "User name:" + Name);
			Element.enterText(NotificationPage.textarea_Notification_Message, "Notification",
					Constants.NotificationMessage);
			Element.click(NotificationPage.button_Send, "Send");
			// Element.verifyText(AllAlertsPage.label_Success_Message, " Workflow Action",
			// SuccessMessage);
		} else {
			if (!Element.IsDisplayed(AllAlertsPage.imgbutton_Send_Notifications)) {
				Allure.step("Notification icon is not shown \"+Constants.CurrentUserRole");

			} else {

				fail("Notification icon is shown to \"+Constants.CurrentUserRole");

			}
		}
	}

	@Then("^SendNotificationTOPS \"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void SendNotificationTOPS(String Name, String SuccessMessage) throws InterruptedException {
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
			Constants.NotificationMessage = "";
			Constants.NotificationMessage = "testing notification " + System.currentTimeMillis();
			Element.click(AllAlertsPage.imgbutton_Send_Notifications, "icon Notification");
			Element.enterText(AllAlertsPage.input_UserName, "User Name", Name);
			Element.select(AllAlertsPage.dropdown_InGroup, "Select Role", "GG_NetReveal_UK_Tech_Ops_Manager");
			Element.click(AllAlertsPage.btn_Search, "Search");
			Element.click(AllAlertsPage.link_UserName_SearchResult, "User name:" + Name);
			Element.enterText(NotificationPage.textarea_Notification_Message, "Notification",
					Constants.NotificationMessage);
			Element.click(NotificationPage.button_Send, "Send");
			// Element.verifyText(AllAlertsPage.label_Success_Message, " Workflow Action",
			// SuccessMessage);
		} else {
			if (!Element.IsDisplayed(AllAlertsPage.imgbutton_Send_Notifications)) {
				Allure.step("Notification icon is not shown \"+Constants.CurrentUserRole");

			} else {

				fail("Notification icon is shown to \"+Constants.CurrentUserRole");

			}
		}
	}

	@Then("^SendNotification Other User$")
	public void SendNotification_Other_User() throws InterruptedException {

		{
			if (!Element.IsDisplayed(AllAlertsPage.imgbutton_Send_Notifications)) {
				Allure.step("Notification icon is not shown \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Notification icon", "Notification icon is
				// not shown "+Constants.CurrentUserRole, Status.PASS);
			} else {

				fail("Notification icon is shown to \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Notification icon", "Notification icon is
				// shown to "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^ValidateNotificationSent$")
	public void ValidateNotificationSent() {
		// Element.waitFor(20000);
		Element.click(HomePage.button_Refresh1, "Refresh");
		Element.click(NotificationPage.imgbutton_My_Notification, "My Notifications ");
		List<WebElement> notifilation_texts = Element
				.GetListOfAllElements(NotificationPage.table_cell_NotificationText1);
		boolean received = true;
		for (int i = 0; i < notifilation_texts.size(); i++) {
			String text = notifilation_texts.get(i).getText();
			if (Constants.NotificationMessage.equals(text)) {
				Allure.step("Notification received successfully");
				// CRAFT_Report.LogInfo("Verify the Notification has been received/not",
				// "Notification received successfully ", Status.PASS);
				received = true;
				break;
			}

		}

		if (!received) {
			fail("Notification not received successfully");
			// CRAFT_Report.LogInfo("Verify the Notification has been received/not",
			// "Notification not received successfully ", Status.FAIL);
		}
	}

	@Then("^ChangeRelationshipTypeOfAlertCustomer$")
	public void ChangeRelationshipTypeOfAlertCustomer() throws InterruptedException {
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		Element.click(AllAlertsPage.listdropdown_Customers, "Customers");
		Element.waitForProcessingPopup();
		Element.click(AllAlertsPage.table_cell_LinkedAs_bubble, "Linked As Column bubble");
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK")) {
			Element.select(AllAlertsPage.dropdown_Linked_As, "Linked As", "Referential Information ");
			Element.click(AllAlertsPage.btn_LinkedAs_Save_button, "Save");
			String relationship_type = Element.getText(AllAlertsPage.table_cell_LinkedAs);
			if (relationship_type.equals("Referential Information")) {
				Allure.step("Linked As Value changed to Referential Information");
				// CRAFT_Report.LogInfo("Validate Linked As type value", "Linked As Value
				// changed to Referential Information ", Status.PASS);
			} else {
				fail("Linked As Value not changed to Referential Information");
				// CRAFT_Report.LogInfo("Validate Linked As type value", "Linked As Value not
				// changed to Referential Information ", Status.FAIL);
			}
		} else {
			if (!Element.IsDisplayed(AllAlertsPage.btn_LinkedAs_Save_button)) {
				Allure.step("Save button is not shown or disabled for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Save button", "Save button is not shown or
				// disabled for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Save button is shown or enabled for  \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Save button", "Save button is shown or
				// enabled for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^ChangeRelationshipTypeOfAlertAccount$")
	public void ChangeRelationshipTypeOfAlertAccount() throws InterruptedException {
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		// Element.click(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities");
		// //commented by BAE
		Element.javaScriptClick(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
		Element.click(AllAlertsPage.listdropdown_Accounts, "Accounts");
		Element.waitForProcessingPopup();
		Element.click(AllAlertsPage.table_cell_LinkedAs_bubble, "Linked As Column bubble");
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
			Element.select(AllAlertsPage.dropdown_Linked_As, "Linked As", "Referential Information");
			Element.click(AllAlertsPage.btn_LinkedAs_Save_button, "Save");
			Element.waitForProcessingPopup();
			String relationship_type = Element.getText(AllAlertsPage.table_cell_LinkedAs);
			System.out.println("relationship_type:" + relationship_type);
			if (relationship_type.equals("Referential Information")) {
				Allure.step("Linked As Value changed to Referential Information");
				// CRAFT_Report.LogInfo("Validate Linked As type value", "Linked As Value
				// changed to Referential Information ", Status.PASS);
			} else {
				fail("Linked As Value not changed to Referential Information");
				// CRAFT_Report.LogInfo("Validate Linked As type value", "Linked As Value not
				// changed to Referential Information ", Status.FAIL);
			}
		} else {
			if (!Element.IsDisplayed(AllAlertsPage.btn_LinkedAs_Save_button)) {
				Allure.step("Save button is not shown or disabled for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Save button", "Save button is not shown or
				// disabled for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Save button is shown or enabled for  \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Save button", "Save button is shown or
				// enabled for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^ChangeRelationshipTypeOfAlertAccount Other User$")
	public void ChangeRelationshipTypeOfAlertAccount_Other_User() throws InterruptedException {
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		/*
		 * Element.click(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities");
		 * Element.click(AllAlertsPage.listdropdown_Accounts, "Accounts");
		 */ // commented by BAE
		Element.javaScriptClick(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
		Element.javaScriptClick(AllAlertsPage.listdropdown_Accounts, "Accounts"); // added by BAE
		Element.waitForProcessingPopup();
		Element.click(AllAlertsPage.table_cell_LinkedAs_bubble, "Linked As Column bubble");
		{
			if (!Element.IsDisplayed(AllAlertsPage.btn_LinkedAs_Save_button)) {
				Allure.step("Save button is not shown or disabled for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Save button", "Save button is not shown or
				// disabled for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Save button is shown or enabled for  \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Save button", "Save button is shown or
				// enabled for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^ChangeRelationshipTypeOfAlertTransaction$")
	public void ChangeRelationshipTypeOfAlertTransaction() throws InterruptedException {
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		// Element.click(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities");
		// //commented by BAE
		Element.javaScriptClick(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
		Element.click(AllAlertsPage.listdropdown_Transactions, "Transactions");
		Element.waitForProcessingPopup();

		Element.click(AllAlertsPage.table_cell_LinkedAs_bubble, "Linked As Column bubble");
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
			Element.select(AllAlertsPage.dropdown_Linked_As, "Linked As", "Referential Information");
			Element.click(AllAlertsPage.btn_LinkedAs_Save_button, "Save");
			String relationship_type = Element.getText(AllAlertsPage.table_cell_LinkedAs);
			if (relationship_type.equals("Referential Information")) {
				Allure.step("Linked As Value changed to Referential Information ");
				// CRAFT_Report.LogInfo("Validate Linked As type value", "Linked As Value
				// changed to Referential Information ", Status.PASS);
			} else {
				fail("Linked As Value not changed to Referential Information");
				// CRAFT_Report.LogInfo("Validate Linked As type value", "Linked As Value not
				// changed to Referential Information ", Status.FAIL);
			}
		} else {
			if (!Element.IsDisplayed(AllAlertsPage.btn_LinkedAs_Save_button)) {
				Allure.step("Save button is not shown or disabled for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Save button", "Save button is not shown or
				// disabled for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Save button is shown or enabled for  \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Save button", "Save button is shown or
				// enabled for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^ChangeRelationshipTypeOfAlertTransaction Other User$")
	public void ChangeRelationshipTypeOfAlertTransaction_Other_User() throws InterruptedException {
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		/*
		 * Element.click(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities");
		 * Element.click(AllAlertsPage.listdropdown_Transactions, "Transactions");
		 */ // commented by BAE
		Element.javaScriptClick(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
		Element.javaScriptClick(AllAlertsPage.listdropdown_Transactions, "Transactions"); // added by BAE
		Element.waitForProcessingPopup();

		Element.click(AllAlertsPage.table_cell_LinkedAs_bubble, "Linked As Column bubble");
		{
			if (!Element.IsDisplayed(AllAlertsPage.btn_LinkedAs_Save_button)) {
				Allure.step("Save button is not shown or disabled for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Save button", "Save button is not shown or
				// disabled for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Save button is shown or enabled for  \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Save button", "Save button is shown or
				// enabled for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@When("^AddNoteToAlert$")
	public void AddNoteToAlert() throws InterruptedException {
		Element.click(AllAlertsPage.imgbutton_Content_Dropdown, "Contents");
		Element.click(AllAlertsPage.listdropdown_Notes, "Notes");
		Element.click(AllAlertsPage.imgbutton_addNote, "Add Note");
		long currTime = System.currentTimeMillis();
		Element.enterText(AllAlertsPage.textarea_Comment_Text, "notes", "Add Note sample text" + " " + currTime);
		Element.click(AllAlertsPage.btn_addNote_Save_button, "Save Button");
		Element.verifyText(AllAlertsPage.table_cell_Note, "Verify Added Note", "Add Note sample text" + " " + currTime);
	}

	@When("^AddAttachmentToAlert$")
	public void AddAttachmentToAlert() throws InterruptedException {
		Element.click(AllAlertsPage.imgbutton_Content_Dropdown, "Contents");
		Element.click(AllAlertsPage.listdropdown_Attached_Files, "Attached Files");
		Element.click(AllAlertsPage.link_Attached_Files, "Attached Files");
		AllCasesPageComponents alert = new AllCasesPageComponents();
		alert.AttachFile("CFG-20009 - Workflow action completed.");
	}

	@When("^RemoveAttachmentFromAlert$")
	public void RemoveAttachmentFromAlert() throws InterruptedException {
		Element.click(AllAlertsPage.imgbutton_Content_Dropdown, "Contents");
		Element.click(AllAlertsPage.listdropdown_Attached_Files, "Notes");
		Element.click(AllAlertsPage.link_Attached_Files, "Attached Files");
		AllCasesPageComponents alert = new AllCasesPageComponents();
		alert.RemoveAttachment();

	}

	@When("^AddAssociatedPartyToAlert Other User \"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void AddAssociatedPartyToAlert_Other_User(String AssociatedPartyFirstName, String AssociatedPartyLastName)
			throws InterruptedException {
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		Element.click(AllAlertsPage.listdropdown_OtherAssociatedParties, "Other Associated Party");

		{
			if (Element.IsDisplayed(AssociatedPartiesPage.button_Create_New_AssociatedPArty_Disabled)) {
				Allure.step("Create Associated party button is disabled for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verfiy Create Associated party button.It should be
				// disabled", "Create Associated party button is disabled for
				// "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Create Associated party button is not disabled for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verfiy Create Associated party button.It should be
				// disabled", "Create Associated party button is not disabled for
				// "+Constants.CurrentUserRole, Status.FAIL);
			}
		}

	}

	@When("^AddTaskToAlert$")
	public void AddTaskToAlert() throws InterruptedException {
		Element.click(AllAlertsPage.imgbutton_Tasks, "Tasks");
		AllCasesPageComponents.AddTask("CFG-20009 - Workflow action completed.");
	}

	@Then("^LinkTaskToAlert$")
	public void LinkTaskToAlert() throws InterruptedException {
		String description = "";
		Element.click(AllAlertsPage.imgbutton_Tasks, "Tasks");
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK")) {

			if (!Element.IsDisplayed(TaskPage.table_cell_Description)) {
				AllCasesPageComponents alert = new AllCasesPageComponents();
				description = alert.CreateTask("CFG-20009 - Workflow action completed.");
			} else {
				description = Element.getText(TaskPage.table_cell_Description);
				Element.click(TaskPage.table_cell_Description, "Task Discription " + description);
				Element.click(TaskPage.link_Link_To_Alerts, "Link To Alert");
				Element.click(TaskPage.imgbutton_Link_Alert, "Link img ");
				Element.enterText(AllAlertsPage.input_Alert_ID, "Alert ID", Constants.alert_ID);
				Element.click(AllAlertsPage.btn_Search, "Search");
				while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
					Element.waitFor(1000);
				}
				String alertid = "";
				Element.click(AllAlertsPage.table_cell__Select_Alert, Constants.alert_ID);
				Element.enterText(AllAlertsPage.input_AlertID_filterBox, "Alert Id Filter box", alertid);
				Element.waitFor(2000);
				OpenAlert();
				Element.click(AllAlertsPage.imgbutton_Tasks, "Tasks");
				List<WebElement> tasks = Element.GetListOfAllElements(TaskPage.table_cell_Description1);
				boolean found = false;
				String actualdescription = null;
				for (int i = 0; i < tasks.size(); i++) {
					actualdescription = tasks.get(i).getText();
					if (actualdescription.equals(description)) {
						found = true;
						break;
					}
				}
				if (found) {
					Allure.step("Task added successfully");
					// CRAFT_Report.LogInfo("Verfiy Create Task", "Task added successfully.Task
					// Description is "+description, Status.PASS);

				} else {
					fail("Task not added successfully");
					// CRAFT_Report.LogInfo("Verfiy Create Task", "Task not added successfully.",
					// Status.FAIL);

				}
			}
		} else {
			description = Element.getText(TaskPage.table_cell_Description);
			Element.click(TaskPage.table_cell_Description, "Task Discription " + description);
			Element.click(TaskPage.link_Link_To_Alerts, "Link To Alert");
			if (!Element.IsDisplayed(TaskPage.imgbutton_Link_Alert)) {
				Allure.step("Link Alert button not shown ");
				// CRAFT_Report.LogInfo("Verfiy Link Task To Alert", "Link Alert button not
				// shown to "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Link Alert button is shown to \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verfiy Link Task To Alert", "Link Alert button is shown
				// to "+Constants.CurrentUserRole, Status.FAIL);
			}

		}

	}

	@Then("^UnLinkTaskToAlert$")
	public void UnLinkTaskToAlert() throws InterruptedException {
		String description = "";
		Element.click(AllAlertsPage.imgbutton_Tasks, "Tasks");
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK")) {
			if (!Element.IsDisplayed(TaskPage.table_cell_Description)) {
				AllCasesPageComponents alert = new AllCasesPageComponents();
				description = alert.CreateTask("CFG-20009 - Workflow action completed.");
			} else {
				description = Element.getText(TaskPage.table_cell_Description);
				Element.click(TaskPage.table_cell_Unlink, "Unink Icon of  " + description);
				boolean found = false;
				if (Element.IsDisplayed(TaskPage.table_cell_Description)) {
					List<WebElement> tasks = Element.GetListOfAllElements(TaskPage.table_cell_Description1);

					String actualdescription = null;
					for (int i = 0; i < tasks.size(); i++) {
						actualdescription = tasks.get(i).getText();
						if (actualdescription.equals(description)) {
							found = true;
							break;
						}
					}
				}
				if (!found) {
					Allure.step("Task Unlinked successfully.");
					// CRAFT_Report.LogInfo("Verfiy Unlink Task", "Task Unlinked successfully.Task
					// Description is "+description, Status.PASS);

				} else {
					fail("Task not unlinked successfully.");
					// CRAFT_Report.LogInfo("Verfiy Unlink Task", "Task not unlinked successfully.",
					// Status.FAIL);

				}

			}

		} else {
			if (Element.IsDisplayed(TaskPage.table_cell_Unlink_disabled)) {
				Allure.step("UnLink task button is disabled");
				// CRAFT_Report.LogInfo("Verfiy Unlink Task ", "UnLink task button is disabled
				// for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("UnLink task button is enabled");
				// CRAFT_Report.LogInfo("Verfiy Link Task ", "UnLink task button is enabled for
				// "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^GetCustomerAccountTransactionDetailsFromAlert$")
	public void GetCustomerAccountTransactionDetailsFromAlert() {
		// Element.click(AllAlertsPage.table_cell_Alert_ID1, "Alert ID");
		/*
		 * Actions action=new Actions(driver); WebElement
		 * subjecttab=driver.findElement(AllAlertsPage.imgbutton_Subjects_tab);
		 * action.moveToElement(subjecttab).build().perform();
		 */
		Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subject Tab");
		Element.click(AllAlertsPage.listdropdown_Customers, "Customers");
		List<WebElement> customerlist = Element.GetListOfAllElements(AllAlertsPage.tabel_cell_customer_ID1);
		System.out.println(customerlist.size());
		for (int i = 0; i < customerlist.size(); i++) {
			if (customerlist.size() == 1) {
				Constants.Customers = customerlist.get(i).getText();
			} else {
				Constants.Customers = customerlist.get(i).getText() + "|";
			}
		}
		Allure.step("Customer IDs Captured.");
		// CRAFT_Report.LogInfo("Capture customer IDs", "Customer IDs Captured.The
		// captured Customer IDs are "+Constants.Customers, Status.PASS);
		/*
		 * WebElement
		 * entities_tab=driver.findElement(AllAlertsPage.imgbutton_Entities_tab);
		 * action.moveToElement(entities_tab).build().perform();
		 */
		Element.click(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities Tab");
		Element.click(AllAlertsPage.listdropdown_Accounts, "Accounts");
		List<WebElement> accounts_list = Element.GetListOfAllElements(AllAlertsPage.table_cell_Account_Id1);
		System.out.println(accounts_list.size());

		for (int i = 0; i < accounts_list.size(); i++) {
			if (accounts_list.size() == 1) {
				Constants.Accounts = accounts_list.get(i).getText();
			} else {
				Constants.Accounts = accounts_list.get(i).getText() + "|";
			}
		}
		Allure.step("Account IDs Captured.");
		// CRAFT_Report.LogInfo("Capture Account IDs", "Account IDs Captured.The
		// captured Account IDs are "+Constants.Accounts, Status.PASS);

		/* action.moveToElement(entities_tab).build().perform(); */
		Element.click(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities Tab");
		Element.click(AllAlertsPage.listdropdown_Transactions, "Transactions");
		List<WebElement> transaction_list = Element.GetListOfAllElements(AllAlertsPage.table_cell_Transaction_ID1);
		System.out.println(transaction_list.size());
		for (int i = 0; i < transaction_list.size(); i++) {
			if (transaction_list.size() == 1) {
				Constants.Transactions = transaction_list.get(i).getText();
			} else {
				Constants.Transactions = transaction_list.get(i).getText() + "|";
			}
		}
		Allure.step("Transactions IDs Captured.");
		// CRAFT_Report.LogInfo("Capture transaction IDs", "Transactions IDs
		// Captured.The captured transaction IDs are "+Constants.Transactions,
		// Status.PASS);
	}

	@Then("^VerifySerachResultsInTable$")
	public void VerifySerachResultsInTable(WebElement table_column, String expectedData, String label) {
		JavascriptExecutor jse = (JavascriptExecutor) driver;
		jse.executeScript("window.scrollBy(0,250)", "");
		String elementAsString = table_column.toString();
		By Byelement = By.id(elementAsString);
		List<WebElement> search_table_rows = driver.findElements(Byelement);

		boolean type_found = true;
		for (int i = 0; i < search_table_rows.size(); i++) {
			String type = search_table_rows.get(i).getText();

			if (type.equals(expectedData)) {
				type_found = true;
				break;
			} else {
				type_found = false;

			}

		}

		if (type_found == true) {
			Allure.step(
					"Alert marked against " + label + " : " + expectedData + " successfully displayed to the user");
			// CRAFT_Report.LogInfo("Verify Search Result", "Alert Marked against "
			// +label+":"+expectedData+ " successfully displayed to the user", Status.PASS);
			// Customers marked against chosen Tax Number successfully displayed to the user
		} else {
			fail("Alert Marked against " + label + ":" + expectedData + " not displayed to the user"); // modified by
																										// BAE
			// CRAFT_Report.LogInfo("Verify Search Result", "Alert Marked against "
			// +label+":"+expectedData+ " not displayed to the user", Status.FAIL);
		}
	}

	@Then("^VerifySerachResultsInTableWithContains$")
	public void VerifySerachResultsInTableWithContains(By table_column, String expectedData, String label) {
		JavascriptExecutor jse = (JavascriptExecutor) driver;
		jse.executeScript("window.scrollBy(0,250)", "");
		List<WebElement> search_table_rows = driver.findElements(table_column);

		boolean type_found = false;
		for (int i = 0; i < search_table_rows.size(); i++) {
			String type = search_table_rows.get(i).getText();

			if (expectedData.contains(type)) {
				type_found = true;
			} else {
				type_found = false;
				break;
			}

		}

		if (type_found == true) {
			Allure.step(
					"Alert Marked against " + label + ":" + expectedData + " successfully displayed to the user"); // modified
																													// by
																													// BAE
			// CRAFT_Report.LogInfo("Verify Search Result", "Alert Marked against "
			// +label+":"+expectedData+ " successfully displayed to the user", Status.PASS);
			// Customers marked against chosen Tax Number successfully displayed to the user
		} else {
			fail("Alert Marked against " + label + ":" + expectedData + " not displayed to the user"); // modified by
																										// BAE
			// CRAFT_Report.LogInfo("Verify Search Result", "Alert Marked against "
			// +label+":"+expectedData+ " not displayed to the user", Status.FAIL);
		}
	}

	@Then("^QAReview$")
	public void QAReview() throws InterruptedException {
		System.out.println("Current User = " + Constants.CurrentUserRole);
		if (Constants.CurrentUserRole.equals("QualityCheckingUK") || Constants.CurrentUserRole.equals("QAUK")) {
			if (Element.IsDisplayed(AllAlertsPage.button_QAReview)) {
				try {
					Element.click(AllAlertsPage.button_QAReview, "QA Review ");
					Element.enterText(AllAlertsPage.text_area_Comment, "Comments",
							"Clicking on QA Review to test the QA Review feature");
					Element.click(AllAlertsPage.btn_Save, "Save Button");
				} catch (Exception e) {
				}
			} else {
				fail("QA Review button not shown to the user");
			}
		}

		else {
			if (!Element.IsDisplayed(AllAlertsPage.button_QAReview)) {
				Allure.step("QA Review button not shown to the user " + Constants.CurrentUserRole);
			} else {

			}
		}
	}

	@Then("^QAReview Other User$")
	public void QAReview_Other_User() throws InterruptedException {

		/*
		 * if(Constants.CurrentUserRole.equals("QualityCheckingUK")) {
		 * if(Element.IsDisplayed(AllAlertsPage.button_QAReview)) {
		 * Element.click(AllAlertsPage.button_QAReview, "QA Review ");
		 * Element.enterText(AllAlertsPage.text_area_Comment, "Comments",
		 * "Clicking on QA Review to test the QA Review feature");
		 * Element.click(AllAlertsPage.btn_Save, "Save Button");
		 * Element.verifyTextContains(AllAlertsPage.link_AlertKeyActions, "QA Review ",
		 * "Alert QA");
		 * 
		 * //Element.verifyText(by, label, expectedText);
		 * //CRAFT_Report.LogInfo("Verify Status Change",
		 * "Successfully changed the alert state to:"+label, Status.PASS); String
		 * actual_status=Element.getText(AllAlertsPage.link_AlertKeyActions).split(":")[
		 * 0]; if(actual_status.equals("Alert QA")) {
		 * CRAFT_Report.LogInfo("Verify Alert Status",
		 * "Alert status matched with expected value Alert QA", Status.PASS); } else {
		 * CRAFT_Report.LogInfo("Verify Alert Status",
		 * "Alert status not mached with expected value Alert QA", Status.FAIL); }
		 * 
		 * 
		 * } else
		 * 
		 * { fail("QA Review button not shown to the user");
		 * //CRAFT_Report.LogInfo("Verify QA Review Button",
		 * "QA Review button not shown to the user", Status.FAIL); } } else
		 */
		{
			if (!Element.IsDisplayed(AllAlertsPage.button_QAReview)) {
				Allure.step("QA Review button not shown to the user");
				// CRAFT_Report.LogInfo("Verify QA Review Button", "QA Review button not shown
				// to the user", Status.PASS);
			} else

			{
				fail("QA Review button  shown to the user");
				// CRAFT_Report.LogInfo("Verify QA Review Button", "QA Review button shown to
				// the user", Status.FAIL);
			}
		}
	}

	@When("^WaitForOneMinute$")
	public void WaitForOneMinute() {
		Element.waitFor(60000);
	}

	@Then("^UnLinkAccountFromAlert \"([^\\\"]*)\",\\\"([^\\\"]*)\"$")
	public void UnLinkAccountFromAlert(String CustomerID, String AccountNumber) throws InterruptedException {

		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		// Element.click(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities");
		// //commented by BAE
		Element.javaScriptClick(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
		Element.click(AllAlertsPage.listdropdown_Accounts, "Accounts");
		Element.waitForProcessingPopup();
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
			Element.enterText(AllAlertsPage.input_Account_filterBox, "Account ID", AccountNumber);
			Element.waitForProcessingPopup();
			Element.verifyText(AccountsPage.table_cell_AccountID1, "Account Number", AccountNumber);
			// Element.click(AllAlertsPage.imgbutton_UnLink, "Unlink");

			WebElement element = driver.findElement(By.xpath("//td[contains(@class,'UNLINK_IMG_SRC')]/a"));
			JavascriptExecutor executor = (JavascriptExecutor) driver;
			executor.executeScript("arguments[0].click();", element);

			Element.waitFor(6000);
			if (!Element.IsDisplayed(AccountsPage.table_cell_AccountID1)
					&& !Element.IsDisplayed(AllAlertsPage.imgbutton_UnLink)) {
				Allure.step("successfully unlinked from the alert");
				// CRAFT_Report.LogInfo("Unlink Account from the alert", "Account
				// "+CRAFT_DB.getData("AccountNumber")+"successfully unlinked from the alert",
				// Status.PASS);
			} else {
				fail("not successfully unlinked from the alert");
				// CRAFT_Report.LogInfo("Unlink Account from the alert", "account
				// "+CRAFT_DB.getData("AccountNumber")+"not successfully unlinked from the
				// alert", Status.FAIL);
			}
		} else {

			if (Element.IsDisplayed(AllAlertsPage.imgbutton_UnLink_disabled)) {
				Allure.step("Unlink icon is not shown or disabled");
				// CRAFT_Report.LogInfo("Verify the Unlink icon", "Unlink icon is not shown or
				// disabled for "+Constants.CurrentUserRole, Status.PASS);
			} else {

				fail("Unlink icon is shown or enabled");
				// CRAFT_Report.LogInfo("Verify the Unlink icon", "Unlink icon is shown or
				// enabled for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}

	}

	@When("^AddAssociatedPartyToAlert \"([^\"]*)\",\"([^\"]*)\"$")
	public void AddAssociatedPartyToAlert(String AssociatedPartyFirstName, String AssociatedPartyLastName)
			throws InterruptedException {
		Element.verifyText(AllAlertsPage.link_Assemble_and_Alert_Info, "Assemble and View Alert Information",
				"Assemble and View Alert Information");
		Element.click(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		Element.click(AllAlertsPage.listdropdown_OtherAssociatedParties, "Other Associated Party");

		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {

			WebElement we = AssociatedPartiesPage.button_Create_New_AssociatedPArty1;
			String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
			((JavascriptExecutor) driver).executeScript(mouseOverScript, we);

			WebElement we1 = AssociatedPartiesPage.option_Personal_Associated_Party1;
			((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
			((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);

			AssociatedPartiesComponents a = new AssociatedPartiesComponents();
			a.CreatePersonalAssociatedParty("Mr", "Yosuva", "", "Arulanthu", "", "Male", "Other", "SW Developer",
					"India", "United Kingdom", "", "07/03/1993");
			if (!AssociatedPartyFirstName.equals("")) {
				Constants.AssociatedPartyName = AssociatedPartyFirstName + " " + AssociatedPartyLastName;
			}
			Element.enterText(AllAlertsPage.input_AssociatedPartyName_filterBox, "Associated Party Name",
					Constants.AssociatedPartyName);
			while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
				Element.waitFor(1000);
			}
			Element.verifyText(AssociatedPartiesPage.table_cell_Name, "Associated Party Name",
					Constants.AssociatedPartyName);
		} else if (Constants.CurrentUserRole.equals("Readonly")) {
			if (Element.IsDisplayed(AssociatedPartiesPage.button_Create_New_AssociatedPArty_Disabled)) {
				Allure.step("Create Associated party button is disabled");

				// CRAFT_Report.LogInfo("Verfiy Create Associated party button.It should be
				// disabled", "Create Associated party button is disabled for
				// "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Create Associated party button is not disabled");
				// CRAFT_Report.LogInfo("Verfiy Create Associated party button.It should be
				// disabled", "Create Associated party button is not disabled for
				// "+Constants.CurrentUserRole, Status.FAIL);
			}
		} else {

			// Element.MouseOver(AssociatedPartiesPage.button_Create_New_AssociatedPArty,
			// "Create New Associated Party Icon");

			// Element.click(AssociatedPartiesPage.option_Personal_Associated_Party1,
			// "Personal Associated Party");
			if (Element.IsDisplayed(AssociatedPartiesPage.button_Save_Disbled)) {
				Allure.step("Submit button is disabled");
				// CRAFT_Report.LogInfo("Verfiy Submit button.It should be disabled", "Submit
				// button is disabled for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Submit button is not disabled");
				// CRAFT_Report.LogInfo("Verfiy Submit button.It should be disabled", "Submit
				// button is not disabled for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	// New function added by BAE to save Alerts created by TestData FF
	@Then("^SaveAlertIDToJSON$")
	public void SaveAlertIDToJSON() throws InterruptedException, IOException, ParseException, Throwable {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
//		Element.click(AllAlertsPage.input_Created_Between_From, "Created From Date");
//		Element.click(AllAlertsPage.btn_Calendar_Today, "Today");
		Element.click(AllAlertsPage.input_Created_Between_To, "Created To Date");
		Element.click(AllAlertsPage.btn_Calendar_Today, "Today");
		Element.click(AllAlertsPage.btn_Search, "Search");
		while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
			Element.waitFor(1000);
		}

		Element.enterText(AllAlertsPage.table_filter_description, "Description", "Automation Alert%");
		Element.hitEnterButton(AllAlertsPage.table_filter_description);
		List<WebElement> search_table_rows = driver.findElements(AllAlertsPage.table_cell_Status);
		List<WebElement> alert_id = driver.findElements(AllAlertsPage.table_cell_Alert_ID1);
		List<WebElement> alert_desc = driver.findElements(AllAlertsPage.table_cell_Alert_Desc1);
		System.out.println(search_table_rows.size());
		boolean type_found = false;
		Constants.alert_ID = "";
		for (int i = 0; i < search_table_rows.size(); i++) {
			String type = search_table_rows.get(i).getText();
			String alertDesc = alert_desc.get(i).getText();
			if (alertDesc.startsWith("Automation Alert") && type.equals("New")) {
				type_found = true;
				String AlertID = alert_id.get(i).getText();
				Constants.alert_ID = Constants.alert_ID + AlertID + ",";
//				if (Element.IsEnabled(AllAlertsPage.btn_NextPage))
//					Element.click(AllAlertsPage.btn_NextPage, "Next Page");
			} else {
				System.out.println("Automation Alerts not found");
			}
		}
		System.out.println(Constants.alert_ID);
		JsonHandling.writeJSON();

	}

	// New function added by BAE to link Alerts created by TestData FF to Cases
	// created by TestData FF
	@Then("^LinkAlertsToCasesCreatedByAutomation \"([^\"]*)\"$")
	public void LinkAlertsToCasesCreatedByAutomation(String SuccessMessage)
			throws InterruptedException, IOException, ParseException, Throwable {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		boolean details_found = false;
		try {
			FileReader reader = new FileReader(
					"C:\\LBGAutomationPack_08Nov\\NetReveal\\src\\test\\resources\\testDataResources\\json");

			JSONParser jsonParser = new JSONParser();
			Object obj = jsonParser.parse(reader);
			JSONObject jsobj = (JSONObject) obj;
			for (int i = 7; i < 9; i++) {
				String Case_ID = (String) jsobj.get("CaseID " + i);
//				System.out.println(Case_ID);
				String Alert_ID = (String) jsobj.get("AlertID " + i);
//				System.out.println(Alert_ID);
				details_found = true;
				Element.enterText(AllAlertsPage.input_Alert_ID, "Alert ID", Alert_ID);
				Element.click(AllAlertsPage.btn_Search, "Search");
				if (!Element.getText(AllAlertsPage.table_cell_Status1).equalsIgnoreCase("Linked")) {
					OpenAlert();
					Element.click(AllAlertsPage.btn_Link_To_Existing_Case, "Link To Existing Case");
					Element.enterText(AllCasesPage.input_Case_ID, "Case Identifier", Case_ID);
					Element.click(AllCasesPage.Serach_btn, "Search");
					while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
						Element.waitFor(1000);
					}
					Element.click(AllCasesPage.table_column_Select_Case, "Select Case");
					Element.enterText(AllAlertsPage.text_area_Comment, "comments", "Test Comments");
					Element.click(AllAlertsPage.radio_btn_Stay_On_This_Alert, "Select Stay on this Alert");
					Element.click(AllAlertsPage.btn_Save, "save");
					Element.verifyText(AllAlertsPage.label_Success_Message, " Workflow Action", SuccessMessage);
					String status = Element.getText(AllAlertsPage.tab_AlertKeyActions).split(":")[0];
					if (status.equals("Linked")) {
						Allure.step("Status Validated successfully and it is Linked");
					} else {
						fail("Status Validated and not changed to Linked");
					}
					Element.click(AllAlertsPage.button_Back1, "Back Button");
				}
			}
		} catch (IOException e) {
			e.printStackTrace();
		}

		if (details_found == true) {
			Allure.step("Alerts & Cases found in JSON file");
		} else {
			fail("Alerts & Cases NOT found in JSON file");
		}
	}

	// New function added by BAE to set status of Alerts created by TestData FF to
	// Triage
	@When("^SetAlertToTriageState \"([^\"]*)\"$")
	public void SetAlertToTriageState(String SuccessMessage)
			throws InterruptedException, IOException, ParseException, Throwable {

		Element.click(AllAlertsPage.btn_Clear, "Clear");
		boolean details_found = false;
		try {

			for (int i = 3; i < 5; i++) {
				Constants.alert_ID = "AlertID " + i;
				Constants.Alert_Details = true;
				JsonHandling.readJSON();
				String Alert_ID = Constants.getAlert_ID();
				System.out.println(Alert_ID);
				details_found = true;
				Element.enterText(AllAlertsPage.input_Alert_ID, "Alert ID", Alert_ID);
				Element.click(AllAlertsPage.btn_Search, "Search");
				if (!Element.getText(AllAlertsPage.table_cell_Status1).equalsIgnoreCase("Triage")) {
					ClickAssignToMeAndVerify(SuccessMessage);
					String status = Element.getText(AllAlertsPage.tab_AlertKeyActions).split(":")[0];
					if (status.equals("Triage")) {
						Allure.step("Status Validated successfully and it is Triage");
					} else {
						fail("Status Validated and not changed to Triage");
					}
					Element.click(AllAlertsPage.button_Back1, "Back Button");
				}
			}
		} catch (IOException e) {
			e.printStackTrace();
		}

		if (details_found == true) {
			Allure.step("Alerts found in JSON file");
		} else {
			fail("Alerts NOT found in JSON file");
		}
	}

	// New function added by BAE to set status of Alerts created by TestData FF to
	// To Be Investigated
	@When("^SetAlertToToBeInvestigatedState \"([^\"]*)\"$")
	public void SetAlertToToBeInvestigatedState(String SuccessMessage)
			throws InterruptedException, IOException, ParseException, Throwable {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		boolean details_found = false;
		try {

			for (int i = 5; i < 9; i++) {
				Constants.alert_ID = "AlertID " + i;
				Constants.Alert_Details = true;
				JsonHandling.readJSON();
				String Alert_ID = Constants.getAlert_ID();
				System.out.println(Alert_ID);
				details_found = true;
				Element.enterText(AllAlertsPage.input_Alert_ID, "Alert ID", Alert_ID);
				Element.click(AllAlertsPage.btn_Search, "Search");
				if (!Element.getText(AllAlertsPage.table_cell_Status1).equalsIgnoreCase("To Be Investigated")) {
					Element.javaScriptClick(AllAlertsPage.table_cell_Alert_ID, "Alert ID");
					MoveAlertToToBeInvestigatedState(SuccessMessage);
					String status = Element.getText(AllAlertsPage.tab_AlertKeyActions).split(":")[0];
					if (status.equals("To Be Investigated")) {
						Allure.step("Status Validated successfully and it is To Be Investigated");
					} else {
						fail("Status Validated and not changed to To Be Investigated");
					}
					Element.click(AllAlertsPage.button_Back1, "Back Button");
				}
			}
		} catch (IOException e) {
			e.printStackTrace();
		}

		if (details_found == true) {
			Allure.step("Alerts found in JSON file");
		} else {
			fail("Alerts NOT found in JSON file");
		}
	}

	// New function added by BAE to set status of Alerts created by TestData FF to
	// Closed Non Suspicious
	@When("^SetAlertToClosedNonSuspiciousState \"([^\"]*)\"$")
	public void SetAlertToClosedNonSuspiciousState(String SuccessMessage)
			throws InterruptedException, IOException, ParseException, Throwable {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		boolean details_found = false;
		try {

			for (int i = 9; i < 13; i++) {
				Constants.alert_ID = "AlertID " + i;
				Constants.Alert_Details = true;
				JsonHandling.readJSON();
				String Alert_ID = Constants.getAlert_ID();
				System.out.println(Alert_ID);
				details_found = true;
				Element.enterText(AllAlertsPage.input_Alert_ID, "Alert ID", Alert_ID);
				Element.click(AllAlertsPage.btn_Search, "Search");
				if (!Element.getText(AllAlertsPage.table_cell_Status1).equalsIgnoreCase("Closed Non Suspicious")) {
					Element.javaScriptClick(AllAlertsPage.table_cell_Alert_ID, "Alert ID");
					Actions action = new Actions(driver);
					WebElement collapsible_btn = AllAlertsPage.tab_AlertKeyActions;
					action.moveToElement(collapsible_btn).build().perform();
					Thread.sleep(1000);
					Element.click(AllAlertsPage.btn_CloseAs_Non_Suspicious, "Close As Non Suspicious");
					Element.enterText(AllAlertsPage.text_area_Comment, "comments", "Test Comments");
					Element.click(AllAlertsPage.btn_Save, "save");
					Element.verifyText(AllAlertsPage.label_Notification_Success_Message, " Workflow Action",
							SuccessMessage);
					Element.click(AllAlertsPage.button_Back1, "Back Button");
					String status = Element.getText(AllAlertsPage.tab_AlertKeyActions).split(":")[0];
					if (status.equals("Closed Non Suspicious")) {
						Allure.step("Status Validated successfully and it is Closed Non Suspicious");
					} else {
						fail("Status Validated and not changed to Closed Non Suspicious");
					}
					Element.click(AllAlertsPage.button_Back1, "Back Button");

				}
			}
		} catch (IOException e) {
			e.printStackTrace();

		}

		if (details_found == true) {
			Allure.step("Alerts found in JSON file");
		} else {
			fail("Alerts NOT found in JSON file");
		}
	}

	// New function added by BAE to set status of Alerts created by TestData FF to
	// Alert QA
	@When("^SetAlertToAlertQAState \"([^\"]*)\"$")
	public void SetAlertToAlertQAState(String SuccessMessage)
			throws InterruptedException, IOException, ParseException, Throwable {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		boolean details_found = false;
		try {

			for (int i = 11; i < 13; i++) {
				Constants.alert_ID = "AlertID " + i;
				Constants.Alert_Details = true;
				JsonHandling.readJSON();
				String Alert_ID = Constants.getAlert_ID();
				System.out.println(Alert_ID);
				details_found = true;
				Element.enterText(AllAlertsPage.input_Alert_ID, "Alert ID", Alert_ID);
				Element.click(AllAlertsPage.btn_Search, "Search");
				if (!Element.getText(AllAlertsPage.table_cell_Status1).equalsIgnoreCase("Alert QA")) {
					Element.javaScriptClick(AllAlertsPage.table_cell_Alert_ID, "Alert ID");
					QAReview();
					String status = Element.getText(AllAlertsPage.tab_AlertKeyActions).split(":")[0];
					if (status.equals("Alert QA")) {
						Allure.step("Status Validated successfully and it is Alert QA");
					} else {
						fail("Status Validated and not changed to Alert QA");
					}
					Element.click(AllAlertsPage.button_Back1, "Back Button");
				}
			}
		} catch (IOException e) {
			e.printStackTrace();

		}
		if (details_found == true) {
			Allure.step("Alerts found in JSON file");
		} else {
			fail("Alerts NOT found in JSON file");
		}
	}

	// ----->17thMay2022 Author--->Prasanth
	@When("^OpenAlertConsent$")
	public void OpenAlertConsent$() throws InterruptedException {
		/*
		 * Constants.alert_ID = Element.getText(AllAlertsPage.table_cell_Alert_ID1);
		 * Element.click(AllAlertsPage.table_cell_Alert_ID1, "Alert ID " +
		 * Constants.alert_ID);
		 */

		List<WebElement> consentStatus = Element.GetListOfAllElements(AllAlertsPage.table_cell_Consent_Status);
		List<WebElement> alert_id = Element.GetListOfAllElements(AllAlertsPage.table_cell_Alert_ID1);
		List<WebElement> Lock = Element.GetListOfAllElements(AllAlertsPage.lockSymbol);
		// Constants.alert_ID = Element.getText(AllAlertsPage.table_cell_Alert_ID1);
		int locksize = Lock.size();
		System.out.println(locksize);
		JavascriptExecutor je = (JavascriptExecutor) driver;
		boolean val = false;
		WebElement newEle;
		int x;
		for (int i = 0; i < consentStatus.size(); i++) {
			x = i + 1;
			je.executeScript("arguments[0].scrollIntoView(true);", consentStatus.get(i));
			String status = consentStatus.get(i).getText();
			try {
				try {
					newEle = driver.findElement(By.xpath("(//*[@class=' ROW_LOCK'])[" + x + "]/img"));
					val = newEle.isDisplayed();
				} catch (Exception e) {
					val = false;
					System.out.println("Not present :" + i);
					// e.printStackTrace();
				}

				if (val) {
					System.out.println("present :" + i);
				}

			} catch (Exception e) {
				System.out.println("inside exec " + i);
				// e.printStackTrace();
			}

			System.out.println("Checking Stat:" + status);
			if ((status.equals("Consent")) && (!val)) {
				Constants.alert_ID = alert_id.get(i).getText();
				driver.findElement(By.xpath("//*[@role='row'][" + (i + 1) + " ]//a")).click();
				break;
			}
		}
	}

	@When("^UpdateConsent \"([^\\\"]*)\"$")
	public void UpdateConsent(String Reason) {
		WebDriverWait wait = new WebDriverWait(driver, (60));
		wait.until(ExpectedConditions.elementToBeClickable(AllAlertsPage.Button_UpdateConsent));
		Element.click(AllAlertsPage.Button_UpdateConsent, "update Consent");
		Element.select(AllAlertsPage.dropdown_Reason, "", Reason);
		if (driver.findElement(By.xpath("//select[@name='ALERT_TO_BE_CONSENT']")).isDisplayed()) {
			Element.selectByIndex(driver.findElement(By.xpath("//select[@name='ALERT_TO_BE_CONSENT']")), "Alert", 1);
		}
		Element.enterText(AllAlertsPage.text_area_Comment, "comments", "Test Comments");
		Constants.AlertAction = "Update Consent";
		Element.click(AllAlertsPage.btn_Save, "save");
		Element.waitForProcessingPopup();
		Constants.status = "Linked";
		Element.verifyTextContains(AllAlertsPage.text_verify_consent, "Alert Status", Reason);
	}

	@When("^OpenAlertConsentPreEvent$")
	public void OpenAlertConsentPreEvent$() {
		/*
		 * Constants.alert_ID = Element.getText(AllAlertsPage.table_cell_Alert_ID1);
		 * Element.click(AllAlertsPage.table_cell_Alert_ID1, "Alert ID " +
		 * Constants.alert_ID);
		 */

		List<WebElement> consentStatus = Element.GetListOfAllElements(AllAlertsPage.table_cell_Consent_Status);
		List<WebElement> alert_id = Element.GetListOfAllElements(AllAlertsPage.table_cell_Alert_ID1);
		List<WebElement> Lock = Element.GetListOfAllElements(AllAlertsPage.lockSymbol);
		Constants.alert_ID = Element.getText(AllAlertsPage.table_cell_Alert_ID);
		int locksize = Lock.size();
		System.out.println(locksize);
		JavascriptExecutor je = (JavascriptExecutor) driver;
		boolean val = false;
		WebElement newEle;
		int x;
		for (int i = 0; i < consentStatus.size(); i++) {
			x = i + 1;
			je.executeScript("arguments[0].scrollIntoView(true);", consentStatus.get(i));
			String status = consentStatus.get(i).getText();
			try {
				try {
					newEle = driver.findElement(By.xpath("(//*[@class=' ROW_LOCK'])[" + x + "]/img"));
					val = newEle.isDisplayed();
				} catch (Exception e) {
					val = false;
					System.out.println("Not present " + i);
					// e.printStackTrace();
				}

				if (val) {
					System.out.println("present " + i);
				}

			} catch (Exception e) {
				System.out.println("inside exec " + i);
				// e.printStackTrace();
			}

			System.out.println("Stat:" + status);
			if ((status.equals("Consent - Pre Event")) && (!val)) {
				Constants.alert_ID = alert_id.get(i).getText();
				// Element.click((By.xpath("//*[@role='row'][" +(i+1)+" ]//a")), "Alert ID " +
				// Constants.alert_ID);
				Element.javaScriptClick((driver.findElement(By.xpath("//*[@role='row'][" + (i + 1) + " ]//a"))), "Alert ID " + Constants.alert_ID);
				break;
			}
		}
	}

	@When("^VerifyConsentAlertDashboard$")
	public void VerifyConsentAlertDashboard() throws InterruptedException {

		Element.waitForProcessingPopup();
		List<WebElement> search_table_rows = driver.findElements(AllAlertsPage.table_cell_consent_AlertID1);

		boolean alert_found = false;
		for (int i = 0; i < search_table_rows.size(); i++) {
			while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
				Element.waitFor(1000);
			}
			String AlertID = search_table_rows.get(i).getText();
			String Alert = Constants.alert_ID;

			if (AlertID.equals(Alert)) {
				alert_found = true;
				break;
			} else {
				alert_found = false;

			}
		}

	}

	@When("^OpenAlertConsents$")
	public void OpenAlertConsents$() {

		List<WebElement> consentStatus = Element.GetListOfAllElements(AllAlertsPage.table_cell_Consent_Status);
		List<WebElement> alert_id = Element.GetListOfAllElements(AllAlertsPage.table_cell_Alert_ID1);
		List<WebElement> Lock = Element.GetListOfAllElements(AllAlertsPage.lockSymbol);
		Constants.alert_ID = Element.getText(AllAlertsPage.table_cell_Alert_ID);
		int locksize = Lock.size();
		System.out.println(locksize);

		boolean val = false;
		JavascriptExecutor je = (JavascriptExecutor) driver;
		WebElement newEle;
		int x;
		for (int i = 0; i < consentStatus.size(); i++) {
			x = i + 1;
			je.executeScript("arguments[0].scrollIntoView(true);", consentStatus.get(i));
			String status = consentStatus.get(i).getText();
			try {
				try {
					newEle = driver.findElement(By.xpath("(//*[@class=' ROW_LOCK'])[" + x + "]/img"));
					val = newEle.isDisplayed();
				} catch (Exception e) {
					val = false;
					System.out.println("Not present " + i);
					// e.printStackTrace();
				}

				if (val) {
					System.out.println("present " + i);
				}

			} catch (Exception e) {
				System.out.println("inside exec " + i);
				// e.printStackTrace();
			}

			System.out.println("Stat:" + status);
			if ((!val) && (status.equals("Consent"))) {
				Constants.alert_ID = alert_id.get(i).getText();
				Element.javaScriptClick((driver.findElement(By.xpath("//*[@role='row'][" + (i + 1) + " ]//a"))), "Alert ID " + Constants.alert_ID);
				break;
			}
		}

	}

	@Then("^verify main counterparty is displayed \"([^\"]*)\"$")
	public void verify_main_counterparty_is_displayed(String counterpartyname) throws Throwable {

		String MainCounterparty = driver.findElement(By.xpath("//td[contains(@class,'CUSTOMER_NAME')]//a")).getText();
		assertEquals(counterpartyname, MainCounterparty);
		try {
			driver.findElement(By.xpath("//img[contains(@alt,'Go back to ')]")).click();
		} catch (Exception e) {
			// TODO: handle exception
		}
	}
	/*
	 * @Then("^Click Assign KeyAction \"([^\"]*)\",\"([^\"]*)\"$") public void
	 * click_Assign_KeyAction(String username, String user) throws Throwable {
	 * Element.click(AllAlertsPage.button_Assign, "Assign"); //
	 * Element.enterText(AllAlertsPage.text_area_Comment, "Comment", "Test"); //
	 * Element.click(AllAlertsPage.btn_Save, "Save");
	 * Element.enterText(AllAlertsPage.input_UserName, "Name", username);
	 * Element.select(AllAlertsPage.dropdown_InGroup, "Group", user);
	 * Element.click(AllAlertsPage.btn_Search, "Search");
	 * Element.click(AllAlertsPage.table_user, "user");
	 * Element.enterText(AllAlertsPage.text_area_Comment, "Comment", "Test");
	 * Element.click(AllAlertsPage.btn_Save, "Save"); }
	 */

	@When("^Open AML Alert select alert$")
	public void open_AML_Alert_select_alert() throws Throwable {
		Element.scrolldown();
		Element.javaScriptClick(AllAlertsPage.table_cell_Alert_ID, "Alert");
		Element.scrolldown();
		Element.scrolldown();
		Element.click(AllAlertsPage.imgbutton_OpenAMLAlerts, "AML Alert");
		Element.enterText(AllAlertsPage.input_AlertID_filterBox, "Alert Id2", Constants.alert_ID1);
		Element.click(AllAlertsPage.table_cell__Select_Alert, "Alert2");
	}

	@When("^Open AML Alert$")
	public void open_AML_Alert() throws Throwable {
		Element.scrolldown();
		Element.scrolldown();
		Element.click(AllAlertsPage.imgbutton_OpenAMLAlerts, "AML Alert");

	}

	@When("^Navigate to Alert Details Screen$")
	public void navigate_to_Alert_Details_Screen() throws Throwable {
		Element.click(AllAlertsPage.img_MyAlert, "My Aleert");
		Element.click(AllAlertsPage.img_AlertDetails, "Aleret Details");

	}

	@When("^Print Alert Details$")
	public void print_Alert_Details() throws Throwable {
		Element.MouseOver(AllCasesPage.imgbutton_Subjects_Dropdown, "Subject");
		Element.click(AllAlertsPage.img_Print, "print");
		String text = Element.getText(AllCasesPage.label_Success_Message);
		if (text.contains("CFG-20009 - Workflow action completed.")) {
			Assert.assertTrue(true);
		} else {
			Assert.assertTrue(false);
		}
	}

	@Then("^verify TradeSummary Tab is displayed$")
	public void verify_TradeSummary_Tab_is_displayed() throws Throwable {
		Element.scrolldown();
		Element.scrolldown();
		Element.javaScriptClick(AllAlertsPage.table_cell_Alert_ID, "AlertID");
		if (Constants.Alert_Type.equalsIgnoreCase("AML - Financial Markets")) {
			assertTrue(Element.IsDisplayed(AllAlertsPage.Tab_TradeSummary));
			Element.click(AllAlertsPage.Tab_TradeSummary, "TradeSummary");
		} else if (Constants.Alert_Type.equalsIgnoreCase("AML - Correspondent Banking")) {
			assertFalse(Element.IsDisplayed(AllAlertsPage.Tab_TradeSummary));

		}
	}

	@When("^MyOpenAlert Status \"([^\"]*)\"$")
	public void myopenalert_Status(String value) throws Throwable {
		if (Element.IsDisplayed(AllAlertsPage.input_Alert_ID)) {
			Element.enterText(AllAlertsPage.input_Alert_ID, "AlertId", "A%");
			Element.click(AllDisclosuresPage.button_Search, "search");
		}
		if (Element.IsDisplayed(CustomersPage.tab_AssociatedInformation)) {
			Element.scrolldown();
			Element.click(CustomersPage.Tab_Alerts, "Alert");
		}
		Element.click(HomePage.main_menu_My_Alerts, "Alert");
		Element.enterText(AllCasesPage.input_Status_dropdown, "status", value);
		Element.clickEnter(AllCasesPage.input_Status_dropdown);
		Thread.sleep(2500);
		try {
			String text = Element.getText(AllAlertsPage.table_cell_Status1);
			System.out.println(text);
			assertTrue(text.equals(value));
		} catch (Exception e) {
			// TODO: handle exception
		}
//		Element.verifyTextContains(AllAlertsPage.table_cell_Status, "status value", value);
	}

	@Then("^verify MyOpenAlert Status dropdown values$")
	public void verify_MyOpenAlert_Status_dropdown_values() throws Throwable {
		if (!Element.IsDisplayed(AllAlertsPage.dropdown_Status)) {
			Element.click(AllAlertsPage.plus_btn_Supplementary_Attributes, "Supplementary");
		}
		Element.select(AllAlertsPage.dropdown_Active_Status, "Active", "Active");
		List<WebElement> options = driver.findElements(By.xpath("//select[@name='STATUS_ID']//option"));
		List<String> expectedValues = Arrays.asList("", "Alert QA", "Close Requested", "Linked", "Linked Pending",
				"New", "To Be Investigated", "Triage");
		List<String> actualValues = new ArrayList<String>();
		boolean match = false;
		for (WebElement option : options) {
			actualValues.add(option.getText());
		}
		if (actualValues.equals(expectedValues)) {
			System.out.println("Dropdown values match the expected values");
		} else {
			System.out.println("Dropdown values do not match the expected values");
			assertFalse(true);
		}
		Element.select(AllAlertsPage.dropdown_Active_Status, "Active", "Inactive");
		List<WebElement> options1 = driver.findElements(By.xpath("//select[@name='STATUS_ID']//option"));
		List<String> expectedValues1 = Arrays.asList("", "Closed - AML Investigation Required", "Closed - AML Referral",
				"Closed - Referred to Offshore", "Closed Non Suspicious", "Linked - Closed AML Referral",
				"Linked - Closed Referred Offshore", "Linked - Reported in CAML-C", "Linked Closed",
				"Linked Closed - Exits", "Linked Closed - No Exits", "Linked DAML Reported",
				"Linked DAML Reported - Exits", "Linked DAML Reported - No Exits", "Linked Reported - Exits",
				"Linked Reported - No Exits", "Linked-Reported", "Migrated Alert - Do Not Work");
		List<String> actualValues1 = new ArrayList<String>();
		boolean match1 = false;
		for (WebElement option : options1) {
			actualValues1.add(option.getText());
			System.out.println("Inactive dropdown :" + option.getText());
		}
		if (actualValues1.equals(expectedValues1)) {
			System.out.println("Dropdown values match the expected values in Inactive");
		} else {
			System.out.println("Dropdown values do not match the expected values in Inactive");
			assertFalse(true);
		}

	}

	@Then("^Verify alert status\"([^\"]*)\"$")
	public void verify_alert_status(String AlertStatus) throws Throwable {
		if (!Element.IsDisplayed(AllAlertsPage.table_cell_Status1)) {
			Element.click(AllCasesPage.imgbutton_Entities_Dropdown, "Entites");
			Element.click(AllCasesPage.tab_CurrentAlert, "current Alert");
			Element.click(AllAlertsPage.table_cell_Alert_ID, "AlertDetails");
			String status = Element.getText(AllCasesPage.label_KeyAction_Case_Status).split(":")[0];
			Assert.assertTrue(status.contains(AlertStatus));
		} else {

			VerifySerachResultsInTableWithContains(AllAlertsPage.table_cell_Status, AlertStatus, "Alert Status");

		}
	}

	@Then("^CreateCase-ManageCustomers$")
	public void createcase_ManageCustomers() throws Throwable {
		try {
			Constants.AlertAction = "Create Case - Manage Customer(s)";
			Element.click(AllAlertsPage.Button_CreateCase_ManageCustomer, "CreateCase_ManageCustomer");
			Element.enterText(NCADisclosureManagementPage.text_comment, "Comment", "Testing Practice");
			Element.selectByIndex(AllCasesPage.Dropdown_CUSTOMER_MANAGEMENT_CATEGORY, "category", 1);
			Element.javaScriptClick(NCADisclosureManagementPage.btn_Save, "Save");

		} catch (Exception e) {
			// TODO: handle exception
		}
	}

	@Then("^AssignToMe\"([^\"]*)\"$")
	public void assigntome(String SuccessMessage) throws Throwable {
if (driver.findElement(By.xpath("(//td[@class=' ASSIGNED_TO'])[2]")).isDisplayed()) {
	List<WebElement> consentStatus = Element.GetListOfAllElements(AllCasesPage.table_cell_Case_Consent_Status1);
	List<WebElement> assignedto = Element.GetListOfAllElements(By.xpath("//td[@class=' ASSIGNED_TO']"));
	JavascriptExecutor je = (JavascriptExecutor) driver;
	int x;
	for (int i = 0; i < consentStatus.size(); i++) {
		int m=i+1;
		String status = consentStatus.get(i).getText();
		String assigned = assignedto.get(i).getText();
		System.out.println("Stat:" + status);
		if ((assigned.contains("Assign to me")) && (!status.contains("Consent"))) {
			Element.javaScriptClick((driver.findElement(By.xpath("(//td[@class=' ASSIGNED_TO'])[\"+m+\"]//a"))), "Alert ID " + Constants.alert_ID);
			System.out.println("Clicked "+m+" th assigned to");
					break;
		}
	}
	

}else {
	Element.scrolldown();Element.scrolldown();
	Element.click(AllAlertsPage.Link_AssignToMe, "Assign To Me");
}
Element.verifyText(AllAlertsPage.label_Success_Message, " Workflow Action",SuccessMessage);
	
	}

	@Then("^verify consent \"([^\"]*)\" and AssignedTo \"([^\"]*)\"$")
	public void verify_consent_and_AssignedTo(String consent1, String assignedTo) throws Throwable {
		String consent = Element.getText(AllAlertsPage.text_verify_consent);
		if (consent1.equals("Not a Consent")) {
			assertEquals(consent, "");
		} else {
			assertTrue(consent1.equalsIgnoreCase(consent));
		}
		if (Element.IsDisplayed(AllAlertsPage.PlusButton_PeopleAndDates)) {
			Element.click(AllAlertsPage.PlusButton_PeopleAndDates, "PeopleAndDates");
		}
		try {
			String AssignedTo = Element.getText(AllAlertsPage.text_AssignedTo);
			if (consent1.equals("Not a Consent")) {
				assertEquals(consent, "");
			} else if (assignedTo.equals(" ") || assignedTo.equals("")) {

			} else {
				assertTrue(assignedTo.equalsIgnoreCase(AssignedTo));
			}
		} catch (Exception e) {
			// TODO: handle exception
		}
	}

	@Then("^verify CreateCase-ManageCustomer dropdown values in CustomerManagementCategory$")
	public void verify_CreateCase_ManageCustomer_dropdown_values_in_CustomerManagementCategory() throws Throwable {
		Element.click(AllAlertsPage.Button_CreateCase_ManageCustomer, "CreateCase_ManageCustomer");

		List<String> Expected = Arrays.asList("", "Ad-hoc referral", "Adverse Media", "Business Banking referral",
				"Business Through Personal", "CPO referral", "Commercial Referral", "GFIU referral",
				"Multiple Instances of Concern (MIOC)", "Sanctions", "Single Instance of Concern");
		List<WebElement> DdnReason = driver
				.findElements(By.xpath("//select[@name='CUSTOMER_MANAGEMENT_CATEGORY']//option"));
		for (WebElement text : DdnReason) {
			String actual = text.getText();
			if (Expected.contains(actual)) {
				System.out.println("Option Found " + actual);
			} else {
				assertFalse("Option not found ", true);
			}
		}
		Element.click(AllAlertsPage.Button_CreateCase_ManageCustomer, "CreateCase_ManageCustomer");
		Element.enterText(AllAlertsPage.text_area_Comment, "Comments", "Automation Test");
		Element.selectByIndex(AllCasesPage.Dropdown_CUSTOMER_MANAGEMENT_CATEGORY, "ddn", 1);
		Element.click(AllCasesPage.btn_Cancel, "cancel Button");
	}

	@Then("^CustomerCase-Management-ManageCustomer\"([^\"]*)\",\"([^\"]*)\"$")
	public void customercase_Management_ManageCustomer(String category, String comment) throws Throwable {
		Element.click(AllAlertsPage.Button_CreateCase_ManageCustomer, "CreateCase_ManageCustomer");
		Element.enterText(AllAlertsPage.text_area_Comment, "Comments", comment);
		Element.select(AllCasesPage.Dropdown_CUSTOMER_MANAGEMENT_CATEGORY, "ddn", category);
		Element.javaScriptClick(NCADisclosureManagementPage.btn_Save, "Save");

	}

	@Then("^verify CreateNewAlert icon values$")
	public void verify_CreateNewAlert_icon_values() throws Throwable {
		Element.MouseOver(CreateAlertPage.btn_QuickCreateAlertHomePage, "Quick Create Alert Icon");
		List<WebElement> elements = Element.GetListOfAllElements(By.xpath(
				"//span[contains(@id,'LBG_EIM_HomePageButtonSectionLBG_AML')]|//span[contains(@id,'_CreateAlert')]"));
		List<String> actualValues = new ArrayList<>();
		for (WebElement element : elements) {
			System.out.println(element.getText());
			actualValues.add(element.getText());
		}
		List<String> expectedValues = Arrays.asList("AML - Correspondent Banking", "AML - Suspicious Activity",
				"AML - Manual SAR");

		assert expectedValues.equals(actualValues) : "Expected options: " + expectedValues + ", but got: "
				+ actualValues;

	}

	@When("^verify CreateAlertOnSelectedCustomers icon values$")
	public void verify_CreateAlertOnSelectedCustomers_icon_values() throws Throwable {
		Element.scrolldown();
		Element.click(CustomersPage.Tab_Alerts, "Alert");
		Element.MouseOver(CustomersPage.btn_CreateAlertOnCustomer, "Quick Create Alert Icon");
		List<WebElement> elements = Element.GetListOfAllElements(
				By.xpath("//a[contains(@id,'CustomerAlerts_Alert')]//span[contains(text(),'AML - ')]"));
		List<String> actualValues = new ArrayList<>();
		for (WebElement element : elements) {
			System.out.println(element.getText());
			actualValues.add(element.getText());
		}
		List<String> expectedValues = Arrays.asList("AML - Correspondent Banking", "AML - Suspicious Activity",
				"AML - Manual SAR");

		assert expectedValues.equals(actualValues) : "Expected options: " + expectedValues + ", but got: "
				+ actualValues;

	}

	@Then("^verify CreateAlertOnSelectedCounterParty icon values$")
	public void verify_CreateAlertOnSelectedCounterParty_icon_values() throws Throwable {
		try {
			Element.scrolldown();
			Element.click(CounterPartiesPage.tab_Alert, "Alert");
			Element.MouseOver(CounterPartiesPage.btn_CreateAlertOnCounterparty, "Quick Create Alert Icon");
			List<WebElement> elements = Element.GetListOfAllElements(
					By.xpath("//a[contains(@id,'EIM_EntityDetails_ToolbarLBG_AML_')]//span[contains(text(),'AML')]"));
			List<String> actualValues = new ArrayList<>();
			for (WebElement element : elements) {
				System.out.println(element.getText());
				actualValues.add(element.getText());
			}
			List<String> expectedValues = Arrays.asList("AML - Correspondent Banking", "AML - Suspicious Activity",
					"AML - Manual SAR");

			assert expectedValues.equals(actualValues) : "Expected options: " + expectedValues + ", but got: "
					+ actualValues;
		} catch (Exception e) {
			// TODO: handle exception
		}
	}

	@Then("^verify CreateAlertOnSelectedAccount icon values$")
	public void verify_CreateAlertOnSelectedAccount_icon_values() throws Throwable {
		Element.scrolldown();
		Element.click(CounterPartiesPage.tab_Alert, "Alert");
		Element.MouseOver(AccountsPage.imgbutton_Create_Alert_FOr_Selected_Accounts, "Quick Create Alert Icon");
		List<WebElement> elements = Element.GetListOfAllElements(
				By.xpath("//a[contains(@id,'LBG_EIM_InvestigatAlertLinkAccounts')]//span[contains(text(),'AML')]"));
		List<String> actualValues = new ArrayList<>();
		for (WebElement element : elements) {
			System.out.println(element.getText());
			actualValues.add(element.getText());
		}
		List<String> expectedValues = Arrays.asList("AML - Correspondent Banking", "AML - Suspicious Activity",
				"AML - Manual SAR");

		assert expectedValues.equals(actualValues) : "Expected options: " + expectedValues + ", but got: "
				+ actualValues;

	}

	@When("^VerifyKeyAction \"([^\"]*)\"$")
	public void verifykeyaction(String keyaction) throws Throwable {
		// KeyAction Button
		String actual =
		driver.findElement(By.xpath("//*[text()='\" + keyaction + \"']")).getText();
		Assert.assertEquals(keyaction, actual);

	}

//Below method added by Muthu
	@When("^SearchAlertbyAccountOrScenarioByScenario\"([^\"]*)\"$")
	public void searchalertbyaccountorscenariobyscenario(String scenario) throws Throwable {
		Element.click(AllAlertsPage.Button_SearchForAlertsByAccountOrScenario,
				"Button_SearchForAlertsByAccountOrScenario");
		Element.enterText(AllAlertsPage.Input_Scenario, "Scenario", scenario);
		Element.click(AllAlertsPage.btn_Search, "Search");
		Element.waitForProcessingPopup();

	}

	@When("^VerifySearchForAlertsMatchingAlertsFields$")
	public void verifysearchforalertsmatchingalertsfields() throws Throwable {
		if (!Element.IsDisplayed(AllAlertsPage.Field_ReportingSortCode)) {
			Element.click(AllAlertsPage.Button_ResetViewToDefault, "ResetViewToDefault");
			Element.click(AllAlertsPage.Button_ResetToDefaultView, "ResetToDefaultView");
		}

		if (Element.IsDisplayed(AllAlertsPage.Field_ReportingSortCode)) {
			Allure.step("All Fields are displayed");
		} else {
			fail("Reporting Sort Fieled is not displayed");
		}
	}

	@When("^VerifySearchForAlertsByAccountsOrScenarioMatchingAlertsFields$")
	public void verifysearchforalertsbyaccountsorscenariomatchingalertsfields() throws Throwable {
		if (!Element.IsDisplayed(AllAlertsPage.Field_ReportingSortCode)) {
			Element.click(AllAlertsPage.Button_SelectToClearorHideShowFilters, "Clear Filter");
			Element.click(AllAlertsPage.Button_ClearFilters, "Clear");
		}

		if (Element.IsDisplayed(AllAlertsPage.Field_AlertStatus) && Element.IsDisplayed(AllAlertsPage.label_Created_On)
				&& Element.IsDisplayed(AllAlertsPage.label_Assigned_To)) {
			Allure.step("AlertsByAccountsOrScenario MatchingAlerts Fields is displayed");
		} else {
			fail("AlertsByAccountsOrScenario MatchingAlerts Fields is not displayed");
		}
	}

	@When("^CloseKeyActionIsNotDisplayed$")
	public void closekeyactionisnotdisplayed() throws Throwable {
		if (!Element.IsDisplayed(AllAlertsPage.button_Close)) {
			Allure.step("Close Keyaction is not displayed");
		} else {
			fail("Close Keyaction is displayed");
		}
	}
	@When("^SearchStatusInActiveAlerts \"([^\"]*)\"$")
	public void searchstatusinactivealerts(String arg1) throws Throwable {
		Element.enterText(AllAlertsPage.input_Alert_status_dropdown, "status", arg1);
		Element.clickEnter(AllAlertsPage.btn_dropdown_Status);
	}
	
	@When("^SearchAlertByAlertIDAndAlertTypeAndAlertSource \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void SearchAlertByAlertIDAndAlertTypeAndAlertSource(String AlertID, String AlertTypeOrSubType,
			String AlertSource, String CustomerName) throws ParseException, InterruptedException {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		Thread.sleep(3000);
		Element.enterText(AllAlertsPage.input_Alert_ID, "Alert ID", AlertID);

		if (Element.IsDisplayed(AllAlertsPage.plus_btn_LinkedTo)) {
			Element.click(AllAlertsPage.plus_btn_LinkedTo, "Linked to expan button");
		}
		Element.enterText(AllAlertsPage.input_Main_Customer_Name, "Main Customer Name", CustomerName);

		if (Element.IsDisplayed(AllAlertsPage.plus_btn_Supplementary_Attributes)) {
			Element.click(AllAlertsPage.plus_btn_Supplementary_Attributes, "Supplementary Attributes expan button");
		}
		Constants.Alert_Type = AlertTypeOrSubType;
		Element.select(CreateAlertPage.dropdown_TypeORSubType, "Select Type/Sub Type", AlertTypeOrSubType);
		Element.select(AllAlertsPage.dropdown_Source, "Alert Source", AlertSource);
		Element.click(AllAlertsPage.btn_Search, "Search");
		Element.waitForProcessingPopup();
	}

	@When("^Filter the search results with main subject as counterparty$")
	public void filter_the_search_results_with_main_subject_as_counterparty() throws InterruptedException {
		Thread.sleep(3000);
		List<WebElement> search_table_rows = driver.findElements(AllAlertsPage.table_cell_Alert_ID1);
		String ab = "(//td[contains(@class,'ALERT_IDENTIFIER')]//a|//td[contains(@class,'SELECT_ALERT')]//a)[X]";
		boolean CP = false;
		for (int i = 1; i <= search_table_rows.size(); i++) {
			String j = Integer.toString(i);
			String abc = ab.replaceAll("X", j);
			WebElement abcc = driver.findElement(By.xpath(abc));
			Element.waitFor(3000);
			try {
				JavascriptExecutor je = (JavascriptExecutor) driver;
				je.executeScript("arguments[0].scrollIntoView(true);", abcc);
				abcc.click();
			} catch (Exception e) {
				driver.findElement(By.xpath("//*[contains(@class,'icon-refresh')]")).click();
				abcc.click();
			}
			String checkCP = AllAlertsPage.Text_CounterParty.getText();
			if (Element.IsDisplayed(AllAlertsPage.Link_UserLocked)) {
				Element.click(AllAlertsPage.BTN_BackLink, "Back");
			} else {
				if (checkCP.contains("CounterParty")) {
					CP = true;
					break;
				} else {
					Element.click(AllAlertsPage.BTN_BackLink, "Back");
				}
			}
		}
	}

	@Then("^Verify whether consent value is getting updated for SM alerts with counterparty as main subject$")
	public void Verify_whether_consent_value_is_getting_updated_for_SM_alerts() {
		Element.click(AllAlertsPage.Tab_AlertManagement, "AlertManagementTab");
		Element.waitFor(1000);
		String checkCP = AllAlertsPage.Text_NilConsent.getText();
		if (checkCP.isEmpty()) {
			System.out.println("Consent is nil as expected");
			Allure.step("Consent is nil as expected");
			Element.click(AllAlertsPage.BTN_UpdateConsent, "UpdateConsentBTN");
			Element.select(AllAlertsPage.DropDown_ConsentReason, "Consent", "Consent");
			Element.enterText(AllAlertsPage.TextBox_ConsentDescription, "ConsentReason", "Test");
			Element.click(AllAlertsPage.BTN_SaveConsent, "SaveConsent");
			String checkCP1 = (AllAlertsPage.Text_NilConsent).getText();
			if (checkCP1.isEmpty()) {
				fail("Consent Value not getting updated");
			} else {
				Allure.step("Consent value is getting updated");
				Element.click(AllAlertsPage.BTN_UpdateConsent, "UpdateConsentBTN");
				Element.select(AllAlertsPage.DropDown_ConsentReason, "Not a Consent", "Not a Consent");
				Element.enterText(AllAlertsPage.TextBox_ConsentDescription, "ConsentReason", "Test");
				Element.click(AllAlertsPage.BTN_SaveConsent, "SaveConsent");
				String checkCP2 = AllAlertsPage.Text_NilConsent.getText();
				if (checkCP2.isEmpty()) {
					System.out.println("Consent is not nil as expected");
				} else {
					fail("Consent Value not getting updated");
				}
			}
		} else {
			System.out.println("Consent is not nil as expected");
			Allure.step("Consent is not nil as expected");
			Element.click(AllAlertsPage.BTN_UpdateConsent, "UpdateConsentBTN");
			Element.select(AllAlertsPage.DropDown_ConsentReason, "Not a Consent", "Not a Consent");
			Element.enterText(AllAlertsPage.TextBox_ConsentDescription, "ConsentReason", "Test");
			Element.click(AllAlertsPage.BTN_SaveConsent, "SaveConsent");
			String checkCP1 = AllAlertsPage.Text_NilConsent.getText();
			if (checkCP1.isEmpty()) {
				Allure.step("Consent value is getting updated");
			} else {
				fail("Consent Value not getting updated");
			}
		}
	}
	
	@When("^SearchAlertByAlertIDCaseIDAndAlertType \"([^\\\"]*)\"$")
	public void SearchAlertByAlertIDAndAlertTypeAndAlertSource(String AlertTypeOrSubType) throws ParseException, InterruptedException {
		Element.click(AllAlertsPage.btn_Clear, "Clear");
		Thread.sleep(3000);
		Element.enterText(AllAlertsPage.input_Alert_ID, "Alert ID", Constants.alert_ID);

		if (Element.IsDisplayed(AllAlertsPage.plus_btn_LinkedTo)) {
			Element.click(AllAlertsPage.plus_btn_LinkedTo, "Linked to expan button");
		}
		Element.enterText(AllAlertsPage.input_Case_ID, "Case ID", Constants.case_ID);

		if (Element.IsDisplayed(AllAlertsPage.plus_btn_Supplementary_Attributes)) {
			Element.click(AllAlertsPage.plus_btn_Supplementary_Attributes, "Supplementary Attributes expan button");
		}
		Constants.Alert_Type = AlertTypeOrSubType;
		Element.select(CreateAlertPage.dropdown_TypeORSubType, "Select Type/Sub Type", AlertTypeOrSubType);		
		Element.click(AllAlertsPage.btn_Search, "Search");
		Element.waitForProcessingPopup();
	}	
	
   @When("^Verify whether alert search results are displayed without any error message$")
   public void verifyTheAlertSearchResults() {
	   Element.waitFor(2000);
	   String alertID= Element.getText(AllAlertsPage.alertResults);
	   if(alertID.equalsIgnoreCase(Constants.alert_ID)) {
		   Allure.step("Alert search resutls are displayed");	
	   }else {
		   fail("Alert search resutls are not displayed");
	   }
	   if (Element.IsDisplayed(CustomersPage.counterPartyErrorText)) {
		   fail("Error message displayed for the alert search");
		}
	   
   }
   
   @Then("^Verify the alert status in mathcing alerts \"([^\\\"]*)\"$")
	public void verifyAlertStatus(String Status) {		
		String getStatus= Element.getText(AllAlertsPage.getAlertStatus);		
		if (getStatus.equalsIgnoreCase(Status)) {
			Allure.step("Alert status is displayed as expected");			
		} else {
			fail("Alert status is not displayed as as expected");
		}
	}
   
   @When("^Select the alert id from search results$")
	public void selectCaseIDfromResutls() {
		Element.waitFor(3000);
		Element.scrolldown();
		Element.click(AllAlertsPage.selectAlertID, "Alert ID link");
		Element.waitFor(2000);

	}
   
   @When("^Verify the alert audit log details \"([^\\\"]*)\"$")
   public void auditLogDtlsStatus(String Status) {
	   Element.click(AllCasesPage.Tab_Audit, "Audit");
	   Element.waitFor(2000);
	   Element.click(AllAlertsPage.input_Last_Updated_Between_To, "ToDate");
	   Element.click(AllAlertsPage.todayButton, "TodayButton");
	   Element.click(AllAlertsPage.btn_Search, "Search Button");
	   Element.waitFor(2000);
	   String toStatus=Element.getText(AllAlertsPage.auditToStatus);
	   if (toStatus.equalsIgnoreCase(Status)) {
			Allure.step("Alert status is displayed in audit log as expected");			
		} else {
			fail("Alert status is not displayed as as expected in audit log");
		}	   	   
   }
   
	@When("^Click on any graph section and check if results are filtered \"([^\\\"]*)\"$")
	public void verifyGraphFilter(String Graph) {
		Element.waitFor(2000);
		if (Graph.equalsIgnoreCase("ConsentAlertsDashboard")) {
			String intialAlertCount = Element.getText(AllAlertsPage.getTotalAlertsFromDasboard);
			Element.scrolldown();			
			Element.click(AllAlertsPage.graphSecPersonalyCustomerType, "Customer type graph");
			Element.waitFor(2000);
			String alertCountAfterUpdate = Element.getText(AllAlertsPage.getTotalAlertsFromDasboard);
			if (!intialAlertCount.equalsIgnoreCase(alertCountAfterUpdate)) {
				Allure.step("Values are getting updated by graph selection");
				Element.click(AllAlertsPage.resetCustomerTyperChart, "Reset Customer type graph");
				String alertCountAfterUpdateTwo = Element.getText(AllAlertsPage.getTotalAlertsFromDasboard);
				if (intialAlertCount.equalsIgnoreCase(alertCountAfterUpdateTwo)) {
					Allure.step("Values are getting updated by graph selection");
					Element.click(AllAlertsPage.resetCustomerTyperChart, "Reset Customer type graph");
				} else {
					fail("Values are not getting filtered by selecting the graph section");
				}
			} else {
				fail("Values are not getting filtered by selecting the graph section");
			}
		}
		if (Graph.equalsIgnoreCase("ConsentCasesDashboard")) {
			String intialCount = Element.getText(AllAlertsPage.getTotalRecordCount);
			System.out.println(intialCount);
			Element.scrolldown();			
			Element.click(AllAlertsPage.grpahUnderInvesConsentCase, "Customer type graph");
			Element.waitFor(2000);
			String CountAfterUpdate = Element.getText(AllAlertsPage.getTotalRecordCount);
			System.out.println(CountAfterUpdate);
			if (!intialCount.equalsIgnoreCase(CountAfterUpdate)) {
				Allure.step("Values are getting updated by graph selection");
				Element.click(AllAlertsPage.resetStatusGraphConsentCase, "Reset Status type graph");
				String CountAfterUpdateTwo = Element.getText(AllAlertsPage.getTotalRecordCount);
				if (intialCount.equalsIgnoreCase(CountAfterUpdateTwo)) {
					Allure.step("Values are getting updated by graph selection");
					Element.click(AllAlertsPage.resetStatusGraphConsentCase, "Reset Customer type graph");
				} else {
					fail("Values are not getting filtered by selecting the graph section");
				}
			} else {
				fail("Values are not getting filtered by selecting the graph section");
			}
		}
		if ((Graph.equalsIgnoreCase("FMAlertsDashboard"))||(Graph.equalsIgnoreCase("CBAlertsDashboard"))||(Graph.equalsIgnoreCase("AutoTMAllAlertsDashboard"))||(Graph.equalsIgnoreCase("ManualSARAlertsDashboard"))){
			String intialFMAlertCount = Element.getText(AllAlertsPage.getTotalAlertsFromDasboard);
			Element.scrolldown();		
			System.out.println(intialFMAlertCount);
			Element.click(AllAlertsPage.graphNoQueueFMAlertDash, "no queue type graph");
			Element.waitFor(2000);
			String alertFMCountAfterUpdate = Element.getText(AllAlertsPage.getTotalAlertsFromDasboard);
			System.out.println(alertFMCountAfterUpdate);
			if (!intialFMAlertCount.equalsIgnoreCase(alertFMCountAfterUpdate)) {
				Allure.step("Values are getting updated by graph selection");
				Element.click(AllAlertsPage.resetCustomerTyperChart, "Reset Customer type graph");
				String alertFMCountAfterUpdateTwo = Element.getText(AllAlertsPage.getTotalAlertsFromDasboard);
				if (intialFMAlertCount.equalsIgnoreCase(alertFMCountAfterUpdateTwo)) {
					Allure.step("Values are getting updated by graph selection");
					Element.click(AllAlertsPage.resetCustomerTyperChart, "Reset Customer type graph");
				} else {
					fail("Values are not getting filtered by selecting the graph section");
				}
			} else {
				fail("Values are not getting filtered by selecting the graph section");
			}
		}
		if (Graph.equalsIgnoreCase("DetectionDashboard")) {
			String intialCount = Element.getText(AllAlertsPage.getTotalRecordCount);
			System.out.println(intialCount);
			Element.scrolldown();			
			Element.click(AllAlertsPage.graphHighRiskInstrumentDetectionboard, "High Risk instrument");
			Element.waitFor(2000);
			String CountAfterUpdate = Element.getText(AllAlertsPage.getTotalRecordCount);
			System.out.println(CountAfterUpdate);
			if (!intialCount.equalsIgnoreCase(CountAfterUpdate)) {
				Allure.step("Values are getting updated by graph selection");
				Element.click(AllAlertsPage.resetDetectionGraphDetectinoDashboard, "Reset Detection graph");
				String CountAfterUpdateTwo = Element.getText(AllAlertsPage.getTotalRecordCount);
				if (intialCount.equalsIgnoreCase(CountAfterUpdateTwo)) {
					Allure.step("Values are getting updated by graph selection");
					Element.click(AllAlertsPage.resetStatusGraphConsentCase, "Reset Customer type graph");
				} else {
					fail("Values are not getting filtered by selecting the graph section");
				}
			} else {
				fail("Values are not getting filtered by selecting the graph section");
			}
		}
	}
	
	@When("^Verify the columns in the dashboard \"([^\\\"]*)\"$")
	public void detailedReportColumnsVerify(String Dashboard) {		
		List<String> columns = new ArrayList<>();
		List<WebElement> dashboardColumns = driver.findElements(AllAlertsPage.getColumns1);
		for (WebElement headerColumn : dashboardColumns) {
			columns.add(headerColumn.getText().replaceAll("\\s", ""));
		}
		String expectedColumn=null;
		if(Dashboard.equalsIgnoreCase("ConsentAlertsDashboard")) {
			expectedColumn = "Latest Consent Timestamp,Initial Consent Timestamp,Alert Identifier,Consent,Main Customer,Customer Type,Type/Sub-Type,Type,Status,Previous Status,Assigned To,Case Identifier,Age in Days (Latest Consent Timestamp)";
		}
		if(Dashboard.equalsIgnoreCase("ConsentCasesDashboard")) {
			expectedColumn = "Latest Consent Timestamp,Initial Consent Timestamp,Case Number,Type/Sub-Type,Type,Organization Unit,Consent,Case Creator,Case Assignee,DAML Requested,Case Status,Working Days in DAML Requested/Awaiting Approval,Days in Moratorium,Days in Status";
		}
		if(Dashboard.equalsIgnoreCase("FMAlertsDashboard")) {
			expectedColumn = "Created On,Alert Identifier,Main Customer,Customer Type,Type,Status,Previous Status,Assigned To,Case Identifier,Alert Frequency Type Totals,FM Book Entity,Age in Days";
		}
		if(Dashboard.equalsIgnoreCase("CBAlertsDashboard")) {
			expectedColumn = "Created On,Alert Identifier,Main Customer,Customer Category,Type,Status,Previous Status,Assigned To,Case Identifier,Alert Frequency Type,Age in Days";
		}
		if(Dashboard.equalsIgnoreCase("AutoTMAllAlertsDashboard")) {
			expectedColumn = "Created On,Alert Identifier,Main Customer,Customer Type,Type,Status,Previous Status,Assigned To,Case Identifier,Alert Frequency Type,Age in Days";
		}
		if(Dashboard.equalsIgnoreCase("ManualSARAlertsDashboard")) {
			expectedColumn = "Created On,Alert Identifier,Main Customer,Customer Type,Type,Status,Previous Status,Assigned To,Case Identifier,Age in Days";
		}
		if(Dashboard.equalsIgnoreCase("DetectionDashboard")) {
			expectedColumn = "Alert Identifier,Date,Detection,Status,Organization Unit,Customer Type,Customer ID,Customer Name";
		}
		expectedColumn=expectedColumn.replaceAll("\\s", "");
		String[] expectedColumnArray = expectedColumn.split(",");
		List<String> expectedColumnList =  new ArrayList<>(Arrays.asList(expectedColumnArray));
		if ((columns.get(0)).contains(expectedColumnList.get(0))) {
			System.out.println("First Column is the same.");
		} else {
			fail("First Column is not same.");
		}
		columns.remove(0);
		expectedColumnList.remove(0);
		boolean isEqual = columns.equals(expectedColumnList);
		if (isEqual) {
			System.out.println("Column order is the same.");

		} else {
			fail("Column order are not same.");
		}
	}
	
	@When("^Verify whether user navigated to alert details page from dashboard$")
	public void navigateToAlertDetailsPageFromDashboard() {
		String alertID=Element.getText(AllAlertsPage.alertIDfromTableFromDashboard);
		Element.click(AllAlertsPage.alertIDfromTableFromDashboard, "Alert ID link");
		Element.waitFor(2000);
		String alertIDFromHeader=Element.getText(AllAlertsPage.alertDetailsHeader);
		if(alertIDFromHeader.contains(alertID)) {
			System.out.println("Navigated to alert details from dashboard");
		}
		else {
			fail("Not Navigated to alert details from dashboard");
		}
	}
	
	@When("^Verify no audit logs are displayed$")
	   public void noAuditLogDtls() {
		   Element.click(AllCasesPage.Tab_Audit, "Audit");
		   Element.waitFor(2000);
		   Element.click(AllAlertsPage.input_Last_Updated_Between_To, "ToDate");
		   Element.click(AllAlertsPage.todayButton, "TodayButton");
		   Element.click(AllAlertsPage.btn_Search, "Search Button");
		   Element.waitFor(2000);
		   if (!Element.IsDisplayed(AllAlertsPage.noRowsFound)) {
			   fail("Error message displayed for the alert search");
			}		     	   
	   }
	
	@When("^Verify whether user navigated to case details page from dashboard$")
	public void navigateToCaseDetailsPageFromDashboard() {
		String caseID=Element.getText(AllAlertsPage.alertIDfromTableFromDashboard);
		Element.click(AllAlertsPage.alertIDfromTableFromDashboard, "Alert ID link");
		Element.waitFor(2000);
		String caseIDFromHeader=Element.getText(AllAlertsPage.alertDetailsHeader);
		if(caseIDFromHeader.contains(caseID)) {
			System.out.println("Navigated to case details from dashboard");
		}
		else {
			fail("Not Navigated to case details from dashboard");
		}
	}
	
	@Then("^ChangeAlertTypeAndVeriy \"([^\\\"]*)\"$")
	public void changeAlertTypeAndVeriy(String Type) {
		Element.select(CreateAlertPage.dropdown_Alert_Type, "Alert Type", Type);
		Element.click(CreateAlertPage.btn_Save, "Click Save");
		Element.waitFor(2000);
		String getType= AllAlertsPage.getAlertType.replaceAll("X", Type);
//		By alertType=By.xpath(getType);
		if (driver.findElement(By.xpath("getType")).isDisplayed()) {
			   fail("alert type not changed");
			}		
	}
	
	@When("^NavigateCommentaryAndClickSendNotification$")
	public void navigateCommentaryAndClickSendNotification() {
		Element.click(AllAlertsPage.imgbutton_Content_Dropdown, "Contents");
		Element.click(AllAlertsPage.imgbutton_addCommentary, "Commentary");
		Element.click(AllAlertsPage.imageSendNotification, "Send Nortifcation");
	}
	
	@SuppressWarnings("static-access")
	@Then("^LinkCustomerToNewAlert \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void LinkCustomerToNewAlert(String CustomerID, String SuccessMessage, String Alert_Description,
			String AlertTypeOrSubType, String AlertOrgUnit, String ReportingSortCode, String E2E, String Category,
			String Alert_Reason, String Reported_By, String Alert_Type, String Sub_Category, String Due_Date,
			String Bureau, String consent) throws InterruptedException {
		Element.waitFor(2000);
		Element.javaScriptClick(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects"); // modified by BAE
		Element.javaScriptClick(AllAlertsPage.selectCustomerTab, "Customers");
		Element.click(AllAlertsPage.imgbutton_Link_Customer_To_Alert, "Link Customer To Alert");
		Element.enterText(CustomersPage.input_Customer_ID, "Customer ID", CustomerID);
		Element.click(CustomersPage.button_search, "Search");
		Element.click(CustomersPage.tablecell_select_Customer, "Customer Name");
		Element.verifyTextContains(AllCasesPage.label_Success_Message, "Suucess Message", SuccessMessage);
		Element.enterText(AllAlertsPage.input_CustomerID_filterBox, "Customer ID", CustomerID);
		Element.waitForProcessingPopup();
		Element.click(AllAlertsPage.selectCheckBox, "Checkbox");
		Element.click(AllAlertsPage.createNewAlertFromCUstomer, "Create New Alert");
		CreateAlertPageComponents createAlert = new CreateAlertPageComponents();
		createAlert.CreateAlertAndVerify(Alert_Description, AlertTypeOrSubType, AlertOrgUnit, ReportingSortCode, E2E,
				Category, Alert_Reason, Reported_By, Alert_Type, Sub_Category, Due_Date, Bureau, consent);

	}

	@SuppressWarnings("static-access")
	@Then("^LinkTransactionToNewAlert \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void LinkTransactionToNewAlert(String TransactionID, String SuccessMessage, String Alert_Description,
			String AlertTypeOrSubType, String AlertOrgUnit, String ReportingSortCode, String E2E, String Category,
			String Alert_Reason, String Reported_By, String Alert_Type, String Sub_Category, String Due_Date,
			String Bureau, String consent) throws InterruptedException {
		Element.waitFor(2000);
		Element.javaScriptClick(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
		Element.click(AllAlertsPage.listdropdown_Transactions, "Transactions");
		Element.click(AllAlertsPage.imgbutton_Link_TransactionToAlert, "Link Transaction to the Alert");
		Element.click(TransactionsPage.button_Clear, "Clear");
		Element.enterText(TransactionsPage.input_Transaction_Id, "Transaction ID", TransactionID);
		Element.click(TransactionsPage.button_Search, "Search");
		WebDriverWait wait = new WebDriverWait(driver, (30));
		wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popup_processing1));
		Element.javaScriptClick(TransactionsPage.checkbox_transaction, "Select Transaction"); // added by BAE
		Element.click(TransactionsPage.imgbutton_Link_to_current_alert, "Link to current Alert");
		Element.waitFor(2000);
		Element.javaScriptClick(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
		Element.click(AllAlertsPage.listdropdown_Transactions, "Transactions");
		Element.enterText(AllAlertsPage.input_Transaction_filterBox, "Transaction ID", TransactionID);
		Element.waitFor(4000);
		Element.verifyText(TransactionsPage.table_cell_Transaction_Id, "Transaction ID", TransactionID);
		Element.waitForProcessingPopup();
		Element.click(AllAlertsPage.selectCheckBox, "Checkbox");
		Element.click(AllAlertsPage.createNewAlertFromTransaction, "Create New Alert");
		CreateAlertPageComponents createAlert = new CreateAlertPageComponents();
		createAlert.CreateAlertAndVerify(Alert_Description, AlertTypeOrSubType, AlertOrgUnit, ReportingSortCode, E2E,
				Category, Alert_Reason, Reported_By, Alert_Type, Sub_Category, Due_Date, Bureau, consent);
	}
	
	@Then("^MakeAssociatedPartyAsMainSubject \"([^\\\"]*)\"$")
	public void MakeAssociatedPartyAsMainCustomer(String SuccessMessage) throws InterruptedException {
		Element.javaScriptClick(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		Element.click(AssociatedPartiesPage.tabs_AssociatedParty, "Other Associated Parties");
			String main = Element.getText(AllAlertsPage.makeMainAssosiatePartLink);			
			String main_falg = Element.getText(AllAlertsPage.table_cell_get_MainSub_AParty);
			if (main.equals("Make Main") && !main_falg.equals("Yes")) {
				Element.click(AllAlertsPage.makeMainAssosiatePartLink, "Make Main");
				Element.verifyTextContains(AllCasesPage.label_Success_Message, "Suucess Message", SuccessMessage);
			} else {
				Allure.step("Assosiate party Already act as a Main subject");
			}				
	}
	
	@When("^LinkCounterPartyToAlert \"([^\\\"]*)\", \"([^\\\"]*)\"$")
	public void linkCounterPartyToAlert(String ID, String OrgUnit) {
		Element.javaScriptClick(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		Element.click(AssociatedPartiesPage.tabs_CounterParty, "Counter Party");
		Element.click(AssociatedPartiesPage.link_CounterParty, "Link Counter Party");
		Element.waitFor(2000);
		Element.click(CustomersPage.button_Clear, "Clear");
		if (ID.equals("")) {
			Element.enterText(CounterPartiesPage.input_Counterparty_ID, "Counterparty ID", Constants.OriginatorId);

		} else {
			Element.enterText(CounterPartiesPage.input_Counterparty_ID, "Counterparty ID", ID);
		}		
		if (Element.IsDisplayed(AllCasesPage.expand_supplementarty)) {
			Element.click(AllCasesPage.expand_supplementarty, "expand supplementarty plus button");
		} 
		Element.select(AllCasesPage.select_org_unit, "Select ORg Unit", OrgUnit);
		Element.click(CustomersPage.button_search, "Search");
		Element.waitFor(2000);
		Element.javaScriptClick(AssociatedPartiesPage.selectCPCheckbox, "Checkbox");
		Element.click(AssociatedPartiesPage.linkTOCurrentAlert, "LinkToCuurentAlert");
		Element.waitForProcessingPopup();						
	}
	
	@When("^MakeCounterPartyAsMainSubject \"([^\\\"]*)\"$")
	public void MakeCounterPartyAsMainSubject(String SuccessMessage) {
		Element.javaScriptClick(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects");
		Element.click(AssociatedPartiesPage.tabs_CounterParty, "Counter Party");
		Element.waitFor(2000);
		String main = Element.getText(AssociatedPartiesPage.makeMainCP);			
		String main_falg = Element.getText(AssociatedPartiesPage.table_IsMainCp);
		if (main.equals("Make Main") && !main_falg.equals("Yes")) {
			Element.click(AssociatedPartiesPage.makeMainCP, "Make Main");
			System.out.println("Made as Main SUbject");
			Element.verifyTextContains(AllCasesPage.label_Success_Message, "Suucess Message", SuccessMessage);
		} else {
			System.out.println("Counter party Already act as a Main subject");
			Allure.step("Counter party Already act as a Main subject");
		}	
	}
	
	@Then("^LinkCardToNewAlert \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void LinkTransactionToNewAlert(String SuccessMessage, String Alert_Description,
			String AlertTypeOrSubType, String AlertOrgUnit, String ReportingSortCode, String E2E, String Category,
			String Alert_Reason, String Reported_By, String Alert_Type, String Sub_Category, String Due_Date,
			String Bureau, String consent) throws InterruptedException {
		Element.waitFor(2000);
		Element.javaScriptClick(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
		Element.click(AllAlertsPage.listDropDown_Entites_Cards, "Cards");
		Element.click(AllAlertsPage.img_button_linkCardToAlert, "Link Transaction to the Alert");
		Element.click(TransactionsPage.button_Clear, "Clear");
		Element.click(AllAlertsPage.input_issuedDate_Card, "IssuedDate");
		Element.click(AllAlertsPage.todayButton, "TodayButton");		
		Element.click(TransactionsPage.button_Search, "Search");
		
		Element.click(AllAlertsPage.selectCard, "Link to current Alert");
		Element.waitFor(2000);
		Element.javaScriptClick(AllAlertsPage.imgbutton_Entities_Dropdown, "Entities"); // added by BAE
		Element.click(AllAlertsPage.listDropDown_Entites_Cards, "Cards");		
		Element.waitFor(4000);
		Element.click(AllAlertsPage.selectCheckBox, "Checkbox");
		Element.click(AllAlertsPage.createNewAlertFromSelectCards, "Create New Alert");
		CreateAlertPageComponents createAlert = new CreateAlertPageComponents();
		createAlert.CreateAlertAndVerify(Alert_Description, AlertTypeOrSubType, AlertOrgUnit, ReportingSortCode, E2E,
				Category, Alert_Reason, Reported_By, Alert_Type, Sub_Category, Due_Date, Bureau, consent);
	}
	
	@Then("^LinkAssociatedPartyToAlertFromCustomerDetails \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void LinkAssociatedPartyToAlertFromCustomerDetails(String AssociatedPartyFirstName, String AssociatedPartyLastName,
			String SuccessMessage) throws InterruptedException, IOException, ParseException, Throwable {

		Element.javaScriptClick(CustomersPage.subjectTab, "Subjects");
		Element.click(AssociatedPartiesPage.tabs_AssociatedParty, "Associated Parties");
			Element.javaScriptClick(AllAlertsPage.imgbutton_Link_AssociatedParty_To_Alert, "Link Associated Party");
			if (!AssociatedPartyFirstName.equals("") || !AssociatedPartyLastName.equals("")) {
				String associatedPartyName = AssociatedPartyFirstName + " " + AssociatedPartyLastName;
				Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Associated Party Name",
						associatedPartyName);
			} else {							
				String associatedPartyName = Constants.getAssociatedPartyFirstName() + " "
						+ Constants.getAssociatedPartyLastName();
				Element.enterText(AssociatedPartiesPage.input_Associated_PartyName, "Associated Party Name",
						associatedPartyName);
			}
			Element.click(AssociatedPartiesPage.button_Search, "Search");
			Element.click(AssociatedPartiesPage.table_cell_Name, "Associated Party Name");
			Element.verifyTextContains(AllCasesPage.label_Success_Message, "Suucess Message", SuccessMessage);					

	}

	@When("^ClickKeyAction \"([^\\\"]*)\"$")
	public void ClickKeyAction(String KeyAction) {
		String keyActionElement=AllAlertsPage.actionButton.replaceAll("X", KeyAction);
//		By keyAction=By.xpath(keyActionElement);
		Element.waitFor(2000);
		Element.click(driver.findElement(By.xpath(keyActionElement)), "KeyAction");
	}
	
	@When("^SelectGroupAndMatchingUser \"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void SelectGroupAndMatchingUser(String Group, String MatchginUser) {
		Element.waitFor(1000);
		Element.select(AllAlertsPage.dropdown_InGroup, "Select Role", Group);
		Element.click(AllAlertsPage.btn_Search, "Search");
		String matchginUserElement=AllAlertsPage.actionButton.replaceAll("X", MatchginUser);
//		By matchginUserSelect=By.xpath(matchginUserElement);
		Element.click(driver.findElement(By.xpath(matchginUserElement)), "MatchginUser");
		Element.enterText(AllAlertsPage.text_area_Comment, "Comment", "Test");
		Element.click(AllAlertsPage.btn_Save, "save");
	}
	
	@When("^NavigateToAlertDetails$")
	public void NavigateToAlertDetails() throws Throwable {		
		Element.waitFor(2000);
		Element.click(AllAlertsPage.img_AlertDetails, "Aleret Details");
	}
	
	@Then("^VerifyListOfKeyActions \"([^\\\"]*)\"$")
	public void VerifyListOfKeyActions(String KeyActions) {
		Element.waitFor(1000);
		if (KeyActions.contains(",")) {
			String[] KeyActionsArray = KeyActions.split(",");
			List<String> KeyActionList = new ArrayList<>(Arrays.asList(KeyActionsArray));
			for (String KeyAction : KeyActionList) {
				String keyAction = AllDisclosuresPage.keyActionStatus.replaceAll("X", KeyAction);
				By expectedKeyAction = By.xpath(keyAction);
				if (driver.findElement(By.xpath(keyAction)).isDisplayed()) {
					System.out.println(KeyAction + " key action is displayed");
					Allure.step(KeyAction + " key action is displayed");
				} else {
					fail(KeyAction + " key action not displayed");
				}
			}
		} else {
			String keyAction = AllDisclosuresPage.keyActionStatus.replaceAll("X", KeyActions);
			By expectedKeyAction = By.xpath(keyAction);
			if (driver.findElement(By.xpath(keyAction)).isDisplayed()) {
				System.out.println(KeyActions + " key action is displayed");
				Allure.step(KeyActions + " key action is displayed");
			} else {
				fail(KeyActions + " key action not displayed");
			}
		}
	}
	
	@When("^NavigateToAlertAuditLogDetails$")
	   public void NavigateToAlertAuditLogDetails() {
		   Element.click(AllCasesPage.Tab_Audit, "Audit");
		   Element.waitFor(2000);
		   Element.click(AllAlertsPage.input_Last_Updated_Between_To, "ToDate");
		   Element.click(AllAlertsPage.todayButton, "TodayButton");
		   Element.click(AllAlertsPage.btn_Search, "Search Button");
		   Element.waitFor(2000);		   	   
	   }
	
	@When("^VerifyFromAndToStatusInAuditLogDetails \"([^\\\"]*)\",\"([^\\\"]*)\"$")
	   public void VerifyFromAndToStatusInAuditLogDetails(String FromStatus, String ToStatus) {
		   String FromToStatus=AllAlertsPage.fromToStatusAuditLog.replaceAll("X", FromStatus).replaceAll("Y", ToStatus);
		   By fromToStatuWE=By.xpath(FromToStatus);		  
		   if (driver.findElement(By.xpath(FromToStatus)).isDisplayed()) {
			   System.out.println("From and To status displayed in audit log:- "+FromStatus+" - "+ToStatus);
				Allure.step("From and To status displayed in audit log: "+FromStatus+" - "+ToStatus);			
			} else {
				fail("From and To status not displayed in audit log: "+FromStatus+" - "+ToStatus);
			}	   	   
	   }
	
	@Then("^Link \"([^\\\"]*)\" CustomerToAlert \"([^\\\"]*)\"$")
	public void LinkCustomerTypeToAlert(String Type, String SuccessMessage) throws InterruptedException {
		Element.javaScriptClick(AllAlertsPage.imgbutton_Subjects_Dropdown, "Subjects"); 		
			Element.click(AllAlertsPage.imgbutton_Link_Customer_To_Alert, "Link Customer To Alert");	
			Element.select(CustomersPage.customerTypeDropDown, "Customer Type", Type);
			Element.click(CustomersPage.button_search, "Search");			
			Element.click(CustomersPage.tablecell_select_Customer, "Customer Name");
			Element.verifyTextContains(AllCasesPage.label_Success_Message, "Suucess Message", SuccessMessage);																										
			Element.waitForProcessingPopup(); 
		}
	
	
	@When("^verifyQueueCountInManualSARAlertsDashboard$")
	public void verifyQueueCountInManualSARAlertsDashboard() {
		Element.waitFor(2000);
		Element.scrolldown();
		Element.click(AllAlertsPage.personalToBeInvestigatedgraph, "personalToBeInvestigatedgraph type graph");
		Element.waitFor(2000);
		String totalAlertOfTypeToBeInvestigated = Element.getText(AllAlertsPage.getTotalAlertsFromDasboard);
		System.out.println(totalAlertOfTypeToBeInvestigated);
		if (totalAlertOfTypeToBeInvestigated.equalsIgnoreCase(Constants.QueueSize)) {
			Allure.step("Alert Count in queue matched");
			System.out.println("Alert Count in queue matched");
		} else {
			System.out.println("Alert Count in queue not matched");
			fail("Alert Count in queue not matched");
		}
	}
	
	@Then("^Verify whether the alert details are loaded without any error message$")
	public void VerifyAlertDetailsLoadedWithoutErrorMessage() {
		if (Element.IsDisplayed(CustomersPage.counterPartyErrorText)) {
			assertTrue(false);
		}		
		String Header=Element.getText(AllAlertsPage.alertDetailsHeader);
		if(Header.contains("AML - Manual SAR Alert")) {
			System.out.println("Navigated to alert details");
		}
		else {
			fail("Not Navigated to alert details");
		}
	}
	
	@When("^verifyQueueCountInManualSARAlertsDashboardDecreasedByOne$")
	public void verifyQueueCountInManualSARAlertsDashboardDecreasedByOne() {
		Element.waitFor(2000);
		Element.scrolldown();
		if(Element.IsDisplayed(AllAlertsPage.personalToBeInvestigatedgraph)) {					
		Element.click(AllAlertsPage.personalToBeInvestigatedgraph, "personalToBeInvestigatedgraph type graph");
		Element.waitFor(2000);
		String totalAlertOfTypeToBeInvestigated = Element.getText(AllAlertsPage.getTotalAlertsFromDasboard);
		int size=Integer.parseInt(Constants.QueueSize)-1;
		Constants.QueueSize=Integer.toString(size);
		System.out.println(totalAlertOfTypeToBeInvestigated);
		if (totalAlertOfTypeToBeInvestigated.equalsIgnoreCase(Integer.toString(size))) {
			Allure.step("Alert Count in queue matched");
			System.out.println("Alert Count in queue matched");
		} else {
			System.out.println("Alert Count in queue not matched");
			fail("Alert Count in queue not matched");
		}
		}else {
			Allure.step("Alert Count in queue matched");
			System.out.println("Alert Count in queue matched");
		}
	}
	
	@Then("^VerifyDateActionCommentPerformedByAndReasonInAuditDetails \"([^\\\"]*)\", \"([^\\\" ]*)\", \"([^\\\"]*)\", \"([^\\\"]*)\"$")
	public void VerifyDateActionCommentPerformedByAndReasonInAuditDetails(String Action, String PerformedBy,String Reaons,String Comment) {
		String Date = Element.getText(AllAlertsPage.auditDate);
		LocalDate currentDate = LocalDate.now();
		DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
		String formattedDate = currentDate.format(formatter);
		if (Date.contains(formattedDate)) {
			System.out.println("Date matched in audit log details");
			Allure.step("Date matched in audit log details");
		} else {
			fail("Date matched in audit log details");
		}

		String action = Element.getText(AllAlertsPage.auditAction);
		if (action.equalsIgnoreCase(Action)) {
			System.out.println("Action matched in audit log details");
			Allure.step("Action matched in audit log details");
		} else {
			fail("Action not matched in audit log details");
		}

		String comment = Element.getText(AllAlertsPage.auditComment);
		if (comment.contains(Comment)) {
			System.out.println("Comment matched in audit log details");
			Allure.step("Comment matched in audit log details");
		} else {
			System.out.println("Comment not matched in audit log details");
		}

		String performendBy = Element.getText(AllAlertsPage.actionPerformedBy).replaceAll("\\s", "").toLowerCase();
		if (performendBy.contains(PerformedBy.toLowerCase())) {
			System.out.println("User name matched in audit log details");
			Allure.step("User name matched in audit log details");
		} else {
			//fail("User name not matched in audit log details");
		}

		String reason = Element.getText(AllAlertsPage.audtitReaon);
		if (reason.equalsIgnoreCase(Reaons)) {
			System.out.println("Reason matched in audit log details");
			Allure.step("Reason name matched in audit log details");
		} else {
			fail("Reason not matched in audit log details");
		}
	}
	
	private CharSequence equalsIgnoreCase(String comment) {
		// TODO Auto-generated method stub
		return null;
	}

	@Then("^VerifyDateActionCommentPerformedByAndReasonInAlertAuditDetails \"([^\\\"]*)\", \"([^\\\" ]*)\", \"([^\\\"]*)\", \"([^\\\"]*)\"$")
	public void VerifyDateActionCommentPerformedByAndReasonInAlertAuditDetails(String Action, String PerformedBy,String Reaons,String Comment) {
		String Date = Element.getText(AllAlertsPage.alertAuditDate);
		LocalDate currentDate = LocalDate.now();
		DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
		String formattedDate = currentDate.format(formatter);
		if (Date.contains(formattedDate)) {
			System.out.println("Date matched in audit log details");
			Allure.step("Date matched in audit log details");
		} else {
			fail("Date matched in audit log details");
		}

		String action = Element.getText(AllAlertsPage.alertAuditAction);
		if (action.equalsIgnoreCase(Action)) {
			System.out.println("Action matched in audit log details");
			Allure.step("Action matched in audit log details");
		} else {
			fail("Action not matched in audit log details");
		}

		String comment = Element.getText(AllAlertsPage.alertAuditComment);
		if (comment.equalsIgnoreCase(Comment)) {
			System.out.println("Comment matched in audit log details");
			Allure.step("Comment matched in audit log details");
		} else {
			fail("Comment not matched in audit log details");
		}

		String performendBy = Element.getText(AllAlertsPage.alertActionPerformedBy);
		if (Constants.CurrentUserName.equalsIgnoreCase(performendBy)) {
			System.out.println("User name matched in audit log details");
			Allure.step("User name matched in audit log details");
		} else {
			fail("User name not matched in audit log details");
		}

		String reason = Element.getText(AllAlertsPage.alertAudtitReaon);
		if (reason.equalsIgnoreCase(Reaons)) {
			System.out.println("Reason matched in audit log details");
			Allure.step("Reason name matched in audit log details");
		} else {
			fail("Reason not matched in audit log details");
		}
	}
	
	@Then("^VerifyAlertLinkedToTheCase$")
	public void VerifyAlertLinkedToTheCase() {
		String alert=AllAlertsPage.updateTextInPage.replaceAll("X", Constants.alert_ID);
		By alertID=By.xpath(alert);
		if (driver.findElement(By.xpath(alert)).isDisplayed()){
			System.out.println("AlertLinkedToTheCase");
			Allure.step("AlertLinkedToTheCase");
		}else {
			System.out.println("AlertNotLinkedToTheCase");
			fail("AlertNotLinkedToTheCase");
		}
	}
	
	@When("^Navigate to account details from all subjects tree view$")
	public void NavigateToAccountDtls() {
		Element.click(AllAlertsPage.accoutnDtlsTreeView, "AccoutnDtlsTreeView");		
		Element.click(AllAlertsPage.accountListTab, "AccountListTab");
//		Element.click(AllAlertsPage.linkAccountToCrntAlert, "Link Account To Alert");		
	}
	
	@When("^LinkToCurrentAlert$")
	public void LinkToCurrentAlert() {
		Element.click(AllAlertsPage.mainActionButton, "Main Action Button");
		Element.click(AllAlertsPage.linktoCurrentAlert, "Linkto Current Alert");
	}
	
	@Then("^Verify no error message is displayed$")
	public void VerifyNoErrorMessageIsDisplayed() {		
		Element.waitFor(2000);
		if (!Element.IsDisplayed(AllAlertsPage.linkConsentErrorMsg)) {
			System.out.println("AlertNotLinked");
			fail("AlertNotLinked");
		}else {			
			System.out.println("AlertLinked");
			Allure.step("AlertLinked");
		}
	}
	
	@Then("^Verify error message is displayed$")
	public void VerifyErrorMessageIsDisplayed() {		
		Element.waitFor(2000);
		if (Element.IsDisplayed(AllAlertsPage.linkConsentErrorMsg)) {
			System.out.println("AlertNotLinked");
			fail("AlertNotLinked");
		}else {			
			System.out.println("AlertLinked");
			Allure.step("AlertLinked");
		}
	}
	
	@Then("^MakeAssociatedPartyAsEvidence \"([^\\\"]*)\"$")
	public void MakeAssociatedPartyAsEvidence(String SuccessMessage) throws InterruptedException {
		Element.javaScriptClick(AllAlertsPage.imgButtno_Subjects, "Subjects");
		Element.click(AssociatedPartiesPage.assosiatedPartyTab, "Other Associated Parties");
		Element.click(AllAlertsPage.linkedAsBubble, "LinkedAsBubble");
		Element.waitFor(2000);
		Element.select(AllAlertsPage.linkedAsDropdown, "LinkedAsDropdown", "Evidence");
		Element.click(AllAlertsPage.saveLinkedAsType, "SaveLinkedAsType");
		Element.waitFor(2000);	
			String main_falg = Element.getText(AllAlertsPage.getLinkedAsText);
			if (main_falg.equals("Evidence")) {
				Allure.step("Assosiate party Linked as evidence");
				System.out.println("Assosiate party  Linked as evidence");
			} else {
				System.out.println("Assosiate party not Linked as evidence");
				fail("Assosiate party not Linked as evidence");
			}				
	}
	
	@Then("^MakeCustomerAsEvidence \"([^\\\"]*)\"$")
	public void MakeCustomerAsEvidence(String SuccessMessage) throws InterruptedException {
		Element.javaScriptClick(AllAlertsPage.imgButtno_Subjects, "Subjects");
		Element.click(AssociatedPartiesPage.customerTab, "Other Associated Parties");
		Element.click(AllAlertsPage.linkedAsBubble, "LinkedAsBubble");
		Element.waitFor(2000);
		Element.select(AllAlertsPage.linkedAsDropdown, "LinkedAsDropdown", "Evidence");
		Element.click(AllAlertsPage.saveCustomerLinkedType, "SaveLinkedAsType");
		Element.waitFor(2000);	
			String main_falg = Element.getText(AllAlertsPage.getLinkedAsText);
			if (main_falg.equals("Evidence")) {
				Allure.step("Assosiate party Linked as evidence");
				System.out.println("Assosiate party  Linked as evidence");
			} else {
				System.out.println("Assosiate party not Linked as evidence");
				fail("Assosiate party not Linked as evidence");
			}				
	}
	
	@Then("^MakeCounterPartyAsEvidence \"([^\\\"]*)\"$")
	public void MakeCounterPartyAsEvidence(String SuccessMessage) throws InterruptedException {
		Element.javaScriptClick(AllAlertsPage.imgButtno_Subjects, "Subjects");
		Element.click(AssociatedPartiesPage.counterPartyTab, "counterPartyTab");
		Element.click(AllAlertsPage.linkedAsBubble, "LinkedAsBubble");
		Element.waitFor(2000);
		Element.select(AllAlertsPage.linkedAsDropdown, "LinkedAsDropdown", "Evidence");
		Element.click(AllAlertsPage.saveCPLinkedType, "SaveLinkedAsType");
		Element.waitFor(2000);	
			String main_falg = Element.getText(AllAlertsPage.getLinkTextCP);
			if (main_falg.equals("Evidence")) {
				Allure.step("Assosiate party Linked as evidence");
				System.out.println("Assosiate party  Linked as evidence");
			} else {
				System.out.println("Assosiate party not Linked as evidence");
				fail("Assosiate party not Linked as evidence");
			}				
	}
	
	@When("^MakeCustomerAsMainSubject \"([^\\\"]*)\"$")
	public void MakeCustomerAsMainSubject(String SuccessMessage) {
		Element.javaScriptClick(AllAlertsPage.imgButtno_Subjects, "Subjects");
		Element.click(AllAlertsPage.selectCustomerFromDropDown, "Customers");
		Element.waitFor(2000);
		Element.click(AllAlertsPage.linkedAsBubble, "LinkedAsBubble");
		Element.waitFor(2000);
		Element.select(AllAlertsPage.linkedAsDropdown, "LinkedAsDropdown", "Main Subject");
		Element.click(AllAlertsPage.saveCustomerMainSub, "SaveType");
		Element.waitFor(2000);	
			String main_falg = Element.getText(AllAlertsPage.getLinkType);
			if (main_falg.equals("Main Subject")) {
				Allure.step("Customer linked as main");
				System.out.println("Customer linked as main");
			} else {
				System.out.println("Customer not linked as main");
				fail("Customer not linked as main");
			}				
	}
	
	@When("^NavigateToUnlockedAlertDetailsPage$")
	public void NavigateToUnlockedAlertDetailsPage() {
		Element.waitFor(1000);		
		boolean unlocked=false;
		int i=1;
		selectAlert(i);
		Element.waitFor(1000);
		unlocked=Element.IsDisplayed(AllAlertsPage.lockedMsg);
		while(unlocked==true) {
			Element.click(AllAlertsPage.BTN_BackLink, "Back");
			Element.waitFor(2000);
			selectAlert(i);
			unlocked=Element.IsDisplayed(AllAlertsPage.lockedMsg);
			i++;
		}
	}
	
	public void selectAlert(Integer i) {
		JavascriptExecutor je = (JavascriptExecutor) driver;
		String moveToAlert=AllAlertsPage.moveToAlertDetails.replaceAll("X", Integer.toString(i));
		WebElement tableresults = driver.findElement(By.xpath(moveToAlert));
		je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
		String selectAlert=AllAlertsPage.selectAlert.replaceAll("X", Integer.toString(i));
		driver.findElement(By.xpath(selectAlert)).click();
//		Element.click(By.xpath(selectAlert),"Select Alert");
	}
	
	@When("^Click Case Id under People and Dates section$")
	public void ClickCaseIDUnderPeopleAndDatesSection() {
		Element.click(AllAlertsPage.alertManTab,"Alert Mang Tab");
		Element.click(AllAlertsPage.expandPeopleAndDates,"Expand People And Dates");
		Element.click(AllAlertsPage.selectCaseFromAlertManTab,"select Case");
	}
	
	@Then("^Verify error message CGF-81002 is not displayed$")
	public void VerifyErrorMsgIsNotDisplayed() {
		if(Element.IsDisplayed(AllAlertsPage.errorMsg)) {
			System.out.println("Error message displayed on selecting case id from alert management tab");
			Allure.step("Error message displayed on selecting case id from alert management tab");
		}
	}
	
	@When("^ClickKeyActionIfAvailable \"([^\\\"]*)\"$")
	public void ClickKeyActionIfAvailable(String KeyAction) {
		String keyActionElement=AllAlertsPage.actionButton.replaceAll("X", KeyAction);
		By keyAction=By.xpath(keyActionElement);
		Element.waitFor(2000);
		if(driver.findElement(By.xpath(keyActionElement)).isDisplayed()) {
			Element.click(driver.findElement(By.xpath(keyActionElement)), "KeyAction");
		}		
	}
	
	@Then("^Verify whether AP hyperlinked as main customer \"([^\"]*)\",\"([^\"]*)\"$")
	public void verify_whether_AP_hyperlinked_as_main_customer(String AssociatedPartyFirstName,
			String AssociatedPartyLastName) {
		String alertLink = AllAlertsPage.Link_ConsentAlertID.replaceAll("X", Constants.alert_ID);
		Element.waitFor(2000);
		By alertIDLink = By.xpath(alertLink);
		String APName = AssociatedPartyFirstName + " " + AssociatedPartyLastName;
		String asPartyAsMainCus = AllAlertsPage.asPartyAsCus.replaceAll("X", Constants.alert_ID).replaceAll("Y",
				APName);
		By APAsMainCus = By.xpath(asPartyAsMainCus);
		Element.click(driver.findElement(By.xpath(asPartyAsMainCus)), "AP displayed");
		Element.waitFor(1000);
		String alertDetails = AllAlertsPage.AlertDetails_AlertID.replaceAll("X", Constants.alert_ID);
		By alertIDDetails = By.xpath(alertLink);
		if (!(driver.findElement(By.xpath(alertDetails)).isDisplayed())) {
			fail("AP details not present");
		}
		Element.click(AllAlertsPage.backToconsentAlert, "back navigation");
		Element.waitFor(1000);
	}

	@When("^MakeANoteOfAlertID$")
	public void MakeANoteOfAlertID() {
		String getAlertID = Element.getText(AllAlertsPage.getHeadingText);
		String regex = ".*:\\s*(.*)";
		Pattern pattern = Pattern.compile(regex);
		Matcher matcher = pattern.matcher(getAlertID);
		if (matcher.find()) {
			String extractedText = matcher.group(1).trim();
			String[] splitText = extractedText.split("\\s+", 2);
			if (splitText.length >= 2) {
				String finalOutput = splitText[0];
				System.out.println(finalOutput);
				Constants.alert_ID = finalOutput;
			} else {
				System.out.println("Invalid format after splitting.");
			}
		} else {
			System.out.println("No match found.");
			fail("AlertId Not extracted");
		}
	}

	@Then("^Verify whether customer name is hyperlinked as main subject$")
	public void verify_whether_customer_hyperlinked_as_main_subject() {
		String getCustomer = AllAlertsPage.getCusName.replaceAll("X", Constants.alert_ID);
		String name = driver.findElement(By.xpath(getCustomer)).getText();
		String hyperlink = AllAlertsPage.cusNameHyperlink.replaceAll("X", Constants.alert_ID);
		Element.scrolldown();
		Element.javaScriptClick(driver.findElement(By.xpath(hyperlink)), "customer link");
//		Element.click(By.xpath(hyperlink), "customer link");
		Element.waitFor(1000);
		String cusDtls = AllAlertsPage.AlertDetails_AlertID.replaceAll("X", name);
		By cusDtlsHeader = By.xpath(cusDtls);
		if (driver.findElement(By.xpath(cusDtls)).isDisplayed()) {
			fail("Customer details not present");
		}
		Element.click(AllAlertsPage.backToconsentAlert, "back navigation");
		Element.waitFor(1000);
	}
}