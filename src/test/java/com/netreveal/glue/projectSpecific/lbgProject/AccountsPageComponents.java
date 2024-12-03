package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.fail;


import java.time.Duration;
import java.util.List;

//import com.cucumber.listener.Reporter;

import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.pages.projectSpecific.lbgProject.LoginPage;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
//import com.netreveal.resuable.Constants;
//import com.netreveal.resuable.Element;
//import com.netreveal.resuable.Reusable;


//import BusinessComponents.CreateAlertPageComponents;
//import BusinessComponents.CreateCasePageComponents;
//import SeleniumHelper.SeleniumHelper;
//import SupportLibraries.CRAFT_DB;
//import SupportLibraries.CRAFT_Report;
//import SupportLibraries.CRAFT_Report.Status;
//import commonFunctions.Common;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import io.qameta.allure.Allure;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

public class AccountsPageComponents extends Common {

	@When("^SearchAccountByAccountNumber \"([^\\\"]*)\"$")
	public void SearchAccountByAccountNumber(String AccountNumber) throws InterruptedException {
		Element.click(AccountsPage.button_Clear, "Clear");
		Element.enterText(AccountsPage.input_Account_Number, "Enter Account Number", AccountNumber);
		Element.click(AccountsPage.button_Search, "Search");
		while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
			Element.waitFor(1000);
		}
		Element.scrolldown();
		Reusable.VerifySerachResultsInTable(AccountsPage.table_cell_AccountID, AccountNumber, "Account ID", "Accounts");
	}

	@When("^SearchAccountByAccountName \"([^\\\"]*)\"$")
	public void SearchAccountByAccountName(String AccountName) {
		Element.click(AccountsPage.button_Clear, "Clear");
		Element.enterText(AccountsPage.input_Account_Name, "Enter Account Name", AccountName);
		Element.click(AccountsPage.button_Search, "Search");
		Element.scrolldown();
		Reusable.VerifySerachResultsInTable(AccountsPage.table_cell_AccountName, AccountName, "Account Name",
				"Accounts");
	}

	@When("^SearchAccountByCustomerName \"([^\\\"]*)\"$")
	public void SearchAccountByCustomerName(String CUSTOMER_NAME) {
		Element.click(AccountsPage.button_Clear, "Clear");
		Element.enterText(AccountsPage.input_Customer_Name, "Enter Customer_Name", CUSTOMER_NAME);
		Element.click(AccountsPage.button_Search, "Search");
		Element.scrolldown();
		Reusable.VerifySerachResultsInTable(AccountsPage.table_cell_CustomerName, CUSTOMER_NAME, "Customer Name",
				"Accounts");
	}

	@When("^SearchAccountByCustomerID \"([^\\\"]*)\"$")
	public void SearchAccountByCustomerID (String CustomerID) {
		Element.click(AccountsPage.button_Clear, "Clear");
		Element.enterText(AccountsPage.input_Customer_Id, "Enter Customer_Id", CustomerID);
		Element.click(AccountsPage.button_Search, "Search");
		/*Element.scrolldown();
		List<WebElement> customer_list = Element.GetListOfAllElements(AccountsPage.table_cell_CustomerName);
		for (int i = 0; i < customer_list.size(); i++) {
			customer_list = Element.GetListOfAllElements(AccountsPage.table_cell_CustomerName);
			String cusotmer_name = customer_list.get(i).getText();
			Element.clickWebElement(customer_list.get(i), "Customer Name " + cusotmer_name);
			Element.verifyText(AllAlertsPage.label_Customer_ID, "Cusotmer ID", CustomerID);
			Element.click(HomePage.button_Back, "Back");
			Element.scrolldown();
		}*/
	}

	@When("^SearchAccountByBranchName \"([^\\\"]*)\"$")
	public void SearchAccountByBranchName(String Branch_Name) throws InterruptedException {
		Element.click(AccountsPage.button_Clear, "Clear");
		Element.enterText(AccountsPage.input_Branch_Name, "Enter Branch_Name", Branch_Name);
		Element.click(AccountsPage.button_Search, "Search");
		while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
			Element.waitFor(1000);
		}
		Element.scrolldown();
		List<WebElement> accounts_list = Element.GetListOfAllElements(AccountsPage.table_cell_AccountID);
		for (int i = 0; i < accounts_list.size(); i++) {
			while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
				Element.waitFor(1000);
			}
			accounts_list = Element.GetListOfAllElements(AccountsPage.table_cell_AccountID);
			String acc_id = accounts_list.get(i).getText();
			Element.javaScriptClickWebElement(accounts_list.get(i), "Account Id " + acc_id);
			Element.click(AccountsPage.imgbutton_ViewFullDetails, "View Full Details");

			Element.verifyText(AccountsPage.link_BranchName, "Branch Name", Branch_Name);
			Element.click(HomePage.button_Back, "Back");
			Thread.sleep(4000);
			Element.click(HomePage.button_Back, "Back"); //line uncommented by BAE
			Element.scrolldown();
			break;
		}
	}

	@When("^SearchAccountBySortCode \"([^\\\"]*)\"$")
	public void SearchAccountBySortCode(String Bank_Sort_Code) throws InterruptedException {
		Element.click(AccountsPage.button_Clear, "Clear");
		System.out.println("SortCode:" + Bank_Sort_Code);
		Element.enterText(AccountsPage.input_Sort_Code, "Enter Sort_Code", Bank_Sort_Code);
		Element.click(AccountsPage.button_Search, "Search");
		Element.waitForProcessingPopup1();
		Element.scrolldown();
		boolean tax = false;
		List<WebElement> accounts_list = Element.GetListOfAllElements(AccountsPage.table_cell_AccountID);
		for (int i = 0; i < accounts_list.size(); i++) {
			accounts_list = Element.GetListOfAllElements(AccountsPage.table_cell_AccountID);
			String acc_id = accounts_list.get(i).getText();
			Element.javaScriptClickWebElement(accounts_list.get(i), "Account Id " + acc_id);
			if(!Element.IsDisplayed(CustomersPage.lockedNotification)) {
			Element.click(AccountsPage.imgbutton_ViewFullDetails, "View Full Details");
			String rel_manager_name = Element.getText(AccountsPage.label_SortCode);			
			if (rel_manager_name.contains(Bank_Sort_Code.replaceAll("%", ""))) {
				tax = true;
			} else {
				tax = false;
			}
			}
			if (tax == true) {
				Allure.step("Sort Code successfully displayed to the user");
				Allure.step(" Sort Code successfully displayed to the user");				
			} else {
				fail("Sort Code not displayed to the user");
			}
//			Element.verifyText(AccountsPage.label_SortCode, "Sort Code", Bank_Sort_Code);
			Element.click(HomePage.button_Back, "Back");
			Element.click(HomePage.button_Back, "Back");
			
			break;
	}
//			Thread.sleep(4000);
//			Element.scrolldown();
		
	}

	@When("^SearchAccountByRelationshipManger \"([^\\\"]*)\"$")
	public void SearchAccountByRelationshipManger(String Relationship_Manager) {
		Element.click(AccountsPage.button_Clear, "Clear");
		Element.enterText(AccountsPage.input_Relationship_Manger, "Enter Relationship_Manger", Relationship_Manager);
		Element.click(AccountsPage.button_Search, "Search");

		Element.scrolldown();
		WebDriverWait wait = new WebDriverWait(driver, (30));
		wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popup_processing));

		List<WebElement> accounts_list = Element.GetListOfAllElements(AccountsPage.table_cell_AccountID);
		for (int i = 0; i < accounts_list.size(); i++) {
			accounts_list = Element.GetListOfAllElements(AccountsPage.table_cell_AccountID);
			String acc_id = accounts_list.get(i).getText();
			Element.javaScriptClickWebElement(accounts_list.get(i), "Account Id " + acc_id);
			Element.click(AccountsPage.imgbutton_ViewFullDetails, "View Full Details");

			Element.verifyText(AccountsPage.link_Relationship_Manager, "Relationship_Manger", Relationship_Manager);
			Element.click(HomePage.button_Back, "Back");
			break;
			/*Element.click(HomePage.button_Back, "Back");
			Element.scrolldown();
			while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
				Element.waitFor(1000);
			}
			if (i == 1) {
				break;
			}

			 */
		}
	}

	@When("^SearchAccountByAccountType \"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void SearchAccountByAccountType(String Bank_Sort_Code, String Account_Type) throws InterruptedException {

		Element.click(AccountsPage.button_Clear, "Clear");
		Element.enterText(AccountsPage.input_Sort_Code, "Enter Sort_Code", Bank_Sort_Code);
		if (Element.IsDisplayed(AccountsPage.plusbutton_OtherAccountAttributes)) {
			Element.click(AccountsPage.plusbutton_OtherAccountAttributes, "Click Plus button");
		}
		Element.select(AccountsPage.dropdown_Account_Type, "Enter Account_Type", Account_Type);
		Element.click(AccountsPage.button_Search, "Search");
		while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
			Element.waitFor(1000);
		}
		Element.scrolldown();
		Reusable.VerifySerachResultsInTableIgnoreCase(AccountsPage.table_cell_AccountType, Account_Type, "Account Type",
				"Accounts");
	}

	@When("^SearchAccountByOrganizationUnit \"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void SearchAccountByOrganizationUnit(String AccountNumber, String ORGANIZATION_UNIT) throws InterruptedException {
		if (Element.IsDisplayed(AccountsPage.plusbutton_OtherAccountAttributes)) {
			Element.click(AccountsPage.plusbutton_OtherAccountAttributes, "Click Plus button");
		}
		Element.click(AccountsPage.button_Clear, "Clear");
		Element.enterText(AccountsPage.input_Account_Number, "Enter Account Number", AccountNumber);
		Element.select(AccountsPage.dropdown_Organization_Unit, "Enter Organization_Unit", ORGANIZATION_UNIT);
		Element.click(AccountsPage.button_Search, "Search");
		Element.scrolldown();
		List<WebElement> accounts_list = Element.GetListOfAllElements(AccountsPage.table_cell_AccountID);
		for (int i = 0; i < accounts_list.size(); i++) {
			accounts_list = Element.GetListOfAllElements(AccountsPage.table_cell_AccountID);
			String acc_id = accounts_list.get(i).getText();
			Element.javaScriptClickWebElement(accounts_list.get(i), "Account Id " + acc_id);
			Element.click(AccountsPage.imgbutton_ViewFullDetails, "View Full Details");

			Element.verifyText(AccountsPage.label_Org_Unit, "Organization_Unit", ORGANIZATION_UNIT);
			Element.click(HomePage.button_Back, "Back");
			Element.click(HomePage.button_Back, "Back");
			Element.scrolldown();
		}
	}

	@When("^SearchAccountByOpenFor \"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void SearchAccountByOpenFor(String Bank_Sort_Code, String Open_For) throws InterruptedException {

		Element.click(AccountsPage.button_Clear, "Clear");
		Element.enterText(AccountsPage.input_Sort_Code, "Enter Sort_Code", Bank_Sort_Code);
		if (Element.IsDisplayed(AccountsPage.plusbutton_OtherAccountAttributes)) {
			Element.click(AccountsPage.plusbutton_OtherAccountAttributes, "Click Plus button");
		}
		Element.select(AccountsPage.dropdown_Open_For, "Enter Open_For", Open_For);
		Element.click(AccountsPage.button_Search, "Search");
		while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
			Element.waitFor(9000);
		}
		Element.scrolldown();
		List<WebElement> accounts_list = Element.GetListOfAllElements(AccountsPage.table_cell_AccountID);
		for (int i = 0; i < accounts_list.size(); i++) {
			accounts_list = Element.GetListOfAllElements(AccountsPage.table_cell_AccountID);
			String acc_id = accounts_list.get(i).getText();
			Element.javaScriptClickWebElement(accounts_list.get(i), "Account Id " + acc_id);
			Element.verifyText(AccountsPage.label_Open_For, "Open_For", Open_For);
			Element.click(HomePage.button_Back, "Back");
			Element.scrolldown();
			break;
		}
	}

	@When("^SearchAccountByDormantFlag \"([^\\\"]*)\"$")
	public void SearchAccountByDormantFlag(String AccountNumber) throws InterruptedException {
		if (Element.IsDisplayed(AccountsPage.plusbutton_OtherAccountAttributes)) {
			Element.click(AccountsPage.plusbutton_OtherAccountAttributes, "Click Plus button");
		}
		Element.click(AccountsPage.button_Clear, "Clear");
		Element.enterText(AccountsPage.input_Account_Number, "Enter Account Number", AccountNumber);
		Element.click(AccountsPage.checkbox_Dormant_Flag, "Dormant Flag ");
		Element.click(AccountsPage.button_Search, "Search");
		Element.scrolldown();
		Reusable.VerifySerachResultsInTable(AccountsPage.table_cell_Dormant_Account, "Y", "Account Type", "Accounts");
	}

	@When("^SelectThreeAccountFromSearchResult$")
	public void SelectThreeAccountFromSearchResult() {
		List<WebElement> account_checkbox_list = Element.GetListOfAllElements(CustomersPage.table_column_checkBox);
		List<WebElement> account_id_list = Element.GetListOfAllElements(AccountsPage.table_cell_AccountID);
		Constants.Accounts = "";
		for (int i = 0; i < 3; i++) {
			String account_id = account_id_list.get(i).getText();
			Constants.Accounts = Constants.Accounts + account_id + "|";
			// checkbox_list.get(i).click();
			Element.javaScriptClickWebElement(account_checkbox_list.get(i), "Check Box of " + account_id);

		}

	}

	@Then("^LinkAccountsToCurrentCase$")
	public void LinkAccountsToCurrentCase() throws InterruptedException {
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK")) {
			if (Element.IsDisplayed(AccountsPage.imgbuttoon_LinkSelectedAccountsToCurrentCase)) {
				Allure.step("Link to Current Case Icon is disabled");
	         	Element.javaScriptClick(AccountsPage.imgbuttoon_LinkSelectedAccountsToCurrentCase, "Link to case");
			} else {
				fail("Link to Current Case Icon is not disabled");
				// CRAFT_Report.LogInfo("Verify Link to Current Case Icon", "Link to Current
				// Case Icon is not disabled", Status.FAIL);
			}
		} else {
			if (!Element.IsDisplayed(AccountsPage.imgbuttoon_LinkSelectedAccountsToCurrentCase)) {
				Allure.step("Link to  Current Case icon is not shown for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Link to Current Case icon", "Link to Current
				// Case icon is not shown for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Link to  Current Case icon is shown for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Link to Current Case icon", "Link to Current
				// Case icon is shown for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
		// Element.click(AccountsPage.imgbuttoon_LinkSelectedAccountsToCurrentCase1,
		// "Link selected account(s) to the current case");

		// Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action
		// Completed Text", SuccessMessage);
	}

	@Then("^LinkAccountsToCurrentCaseMass$")
	public void LinkAccountsToCurrentCaseMass() throws InterruptedException {
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK")) {
			if (Element.IsDisplayed(AccountsPage.imgbutton_Link_To_Case)) {
				Element.MouseOver(AccountsPage.imgbutton_Link_To_Case, "MainActionButton");
				Element.click(AccountsPage.dropdown_LinkAccToCurrentCase,"Link to Current Case");
				Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", "CFG-20009 - Workflow action completed.");
				Allure.step("Link to Current case is completed successfully");
				// CRAFT_Report.LogInfo("Verify Link to Current Case Icon", "Link to Current
				// Case Icon is disabled", Status.PASS);
			} else {
				fail("Link to Current Case is not completed");
				// CRAFT_Report.LogInfo("Verify Link to Current Case Icon", "Link to Current
				// Case Icon is not disabled", Status.FAIL);
			}
		} else {
			if (!Element.IsDisplayed(AccountsPage.dropdown_LinkAccToCurrentCase)) {
				Allure.step("Link to  Current Case icon is not shown for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Link to Current Case icon", "Link to Current
				// Case icon is not shown for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Link to  Current Case icon is shown for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Link to Current Case icon", "Link to Current
				// Case icon is shown for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
		// Element.click(AccountsPage.imgbuttoon_LinkSelectedAccountsToCurrentCase1,
		// "Link selected account(s) to the current case");

		// Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action
		// Completed Text", SuccessMessage);
	}
	
	@Then("^LinkAccountsToCurrentAlert$")
	public static void LinkAccountsToCurrentAlert() throws InterruptedException {
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
		/* if (!Element.IsDisplayed(AccountsPage.imgbuttoon_LinkSelectedAccountsToCurrentAlert)) {
				Allure.step("Link to Current Alert Icon is hidden for \"+Constants.CurrentUserRole");
			} else {
				fail("Link to Current Alert Icon is not hidden for \"+Constants.CurrentUserRole");
			}
		} else {
			if (!Element.IsDisplayed(AccountsPage.imgbuttoon_LinkSelectedAccountsToCurrentAlert)) {
				Allure.step("Link to  Current Alert icon is not shown for \"+Constants.CurrentUserRole");
			} else {
				fail("Link to  Current Alert icon is shown for  \"+Constants.CurrentUserRole");
			}
		}*/

			WebElement we = driver.findElement(AccountsPage.mousehoverLinkingSingleCaseorAlert);
			WebElement we1 = driver.findElement(AccountsPage.Disable_LinkToCurrentAlert);

			String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
			((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
			Thread.sleep(5000);
			((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
			Thread.sleep(5000);
			((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
			Thread.sleep(5000);


			//Element.click(AccountsPage.imgbuttoon_LinkSelectedAccountsToCurrentAlert, "Link selected account(s) to the current Alert");

			// Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action
			// Completed Text", CRAFT_DB.getData("SuccessMessage"));
		}
	}

	@Then("^LinkAccountsToCurrentAlert Other User$")
	public void LinkAccountsToCurrentAlert_Other_User() throws InterruptedException {
		{
			if (!Element.IsDisplayed(AccountsPage.imgbuttoon_LinkSelectedAccountsToCurrentAlert)) {
				Allure.step("Link to  Current Alert icon is not shown for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Link to Current Alert icon", "Link to
				// Current Alert icon is not shown for "+Constants.CurrentUserRole,
				// Status.PASS);
			} else {

				fail("Link to  Current Alert icon is shown for  \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Link to Current Alert icon", "Link to
				// Current Alert icon is shown for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}

		Element.click(AccountsPage.imgbuttoon_LinkSelectedAccountsToCurrentAlert,
				"Link selected account(s) to the current Alert");

		// Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action
		// Completed Text", CRAFT_DB.getData("SuccessMessage"));
	}

	@Then("^LinkAccountsToNewCase \"([^\\\"]*)\"$")
	public void LinkAccountsToNewCase(String SuccessMessage) throws InterruptedException {
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
			//Element.MouseOver(AccountsPage.imgbutton_Create_Case_FOr_Selected_Accounts, "Create case on selected Associated Parties");
			//Element.click(AccountsPage.option_Create_Case_AML_Suspicious_Accounts, "AML - Suspicious Activity");

			WebElement we=driver.findElement(AccountsPage.imgbutton_Create_Case_FOr_Selected_Accounts);
			WebElement we1=driver.findElement(AccountsPage.option_Create_Case_AML_Suspicious_Accounts);

			String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
			((JavascriptExecutor) driver).executeScript(mouseOverScript,we);
			((JavascriptExecutor) driver).executeScript(mouseOverScript,we1);
			((JavascriptExecutor)driver).executeScript("arguments[0].click();",we1);





			Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);
		} else {
			if (!Element.IsDisplayed(AccountsPage.imgbutton_Create_Case_FOr_Selected_Accounts)) {
				Allure.step("Create Case icon is not shown for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Create Case icon", "Create Case icon is not
				// shown for "+Constants.CurrentUserRole, Status.PASS);
			} else {

				fail("Create Case icon is shown for  \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Create Case icon", "Create Case icon is
				// shown for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}
	@Then("^LinkAccountsToNewCase To Other Customer Summary Screen$")
	public void LinkAccountsToNewCase_To_Other_Customer_Summary_Screen() throws InterruptedException {
		WebElement we = driver.findElement(AccountsPage.mousehoverLinkingSingleCaseorAlert);
		WebElement we1 = driver.findElement(AccountsPage.Disable_LinkToNewCase);

		String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
		((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
		Thread.sleep(5000);
		((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
		Thread.sleep(5000);

		if (Constants.CurrentUserRole.equals("SupervisorUK")){
			((JavascriptExecutor)driver).executeScript("arguments[0].click();",we1);
			Thread.sleep(5000);

			Element.enterText(CreateCasePage.text_area_case_description1, "Enter Case Description", "CASE_DESCRIPTION");
			Element.click(CreateCasePage.button_Continue, "Click Continue");
			Element.click(CreateCasePage.button_Save, "Click Save");
			Element.verifyText(CreateCasePage.label_sucess_message, "Verify Success Message", "CFG-20009 - Workflow action completed.");
		}
		else{

			if (Element.IsEnabled(AccountsPage.Disable_LinkToNewCase)) {
				Allure.step("Link icon is disabled shown for \"+Constants.CurrentUserRole");

			} else {
				fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
			}
		}

	}
	@Then("^LinkAccountsToNewAlert To Other Customer Summary Screen$")
	public void LinkAccountsToNewAlert_To_Other_Customer_Summary_Screen() throws InterruptedException {
		WebElement we = driver.findElement(AccountsPage.mousehoverLinkingSingleCaseorAlert);
		WebElement we1 = driver.findElement(AccountsPage.Disable_LinkToNewAlert);

		String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
		((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
		Thread.sleep(5000);
		((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
		Thread.sleep(5000);

		if (Constants.CurrentUserRole.equals("SupervisorUK")){
			((JavascriptExecutor)driver).executeScript("arguments[0].click();",we1);
			Thread.sleep(5000);

			Element.enterText(CreateAlertPage.textarea_Alert_Description, "Type Alert Description", "Alert_Description");
			Element.click(CreateAlertPage.btn_continue, "Click Continue Button");
			Element.enterText(CreateAlertPage.input_Reporting_Sort_Code2, "Enter Reporting Sort code", "111111");
			Element.click(CreateAlertPage.btn_Save, "Click Save");
			Element.verifyText(CreateAlertPage.label_success, "Verify Alert creation", "CFG-20009 - Workflow action completed.");
		}

		else

		{
			if (Element.IsEnabled(AccountsPage.Disable_LinkToNewAlert)) {
				Allure.step("Link icon is disabled shown for \"+Constants.CurrentUserRole");

			} else {
				fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
			}
		}

	}





	@Then("^LinkAccountsToNewAlert \"([^\\\"]*)\"$")
	public void LinkAccountsToNewAlert(String SuccessMessage) throws InterruptedException {
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
			Element.click(AccountsPage.imgbutton_Create_Alert_FOr_Selected_Accounts,
					"Create Alert on selected Associated Parties");
			Element.click(AccountsPage.option_Create_Alert_AML_MAnual_SAR, "AML - Manual SAR");
			Element.verifyText(AllCasesPage.label_Success_Message, "Work Flow Action Completed Text", SuccessMessage);
		} else {
			if (!Element.IsDisplayed(AccountsPage.imgbutton_Create_Alert_FOr_Selected_Accounts)) {
				Allure.step("Create Alert icon is not shown for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Create Alert icon", "Create Alert icon is
				// not shown for "+Constants.CurrentUserRole, Status.PASS);
			} else {

				fail("Create Alert icon is shown for  \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Create Alert icon", "Create Alert icon is
				// shown for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^LinkAccountsToExistingCase \"([^\\\"]*)\"$")
	public void LinkAccountsToExistingCase(String SuccessMessage) throws InterruptedException {
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
			Element.click(AccountsPage.imgbuttoon_LinkSelectedAccountsToExistingCase,
					"Link Associated Parties to an existing case");
			Element.enterText(AllCasesPage.input_Case_ID, "Case ID", "%C%");
			Element.click(AllCasesPage.Serach_btn, "Search");
			Element.click(AllCasesPage.table_column_Select_Case, "Select Case");
			Element.verifyText(AllAlertsPage.label_Success_Message, " Workflow Action", SuccessMessage);
		} else {
			if (!Element.IsDisplayed(AccountsPage.imgbuttoon_LinkSelectedAccountsToExistingCase)) {
				Allure.step("Link to existing Case icon is not shown for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Link to existing Case icon", "Link to
				// existing Case icon is not shown for "+Constants.CurrentUserRole,
				// Status.PASS);
			} else {

				fail("Link to existing Case icon is shown");
				// CRAFT_Report.LogInfo("Verify the Link to existing Case icon", "Link to
				// existing Case icon is shown for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^CreateCaseAccountDetails$")
	public void CreateCaseAccountDetails() throws InterruptedException {
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
			Element.click(AccountsPage.account_details_Create_Case, "Create Case on this Account");
			CreateCasePageComponents.VerifyMandatoryFieldsAndCreateCase("Automation Case Name",
					"Automation Case Discription", "United Kingdom", "AML - Suspicious Activity",
					"CFG-20009 - Workflow action completed.");
		} else {
			if (!Element.IsDisplayed(AccountsPage.account_details_Create_Case)) {
				Allure.step("Create Case icon is not shown for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Create Case icon", "Create Case icon is not
				// shown for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Create Case icon is shown");
				// CRAFT_Report.LogInfo("Verify the Create Case icon", "Create Case icon is
				// shown for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^CreateCaseAccountDetails Other User$")
	public void CreateCaseAccountDetails_Other_User() throws InterruptedException {

		{
			if (!Element.IsDisplayed(AccountsPage.account_details_Create_Case)) {
				Allure.step("Create Case icon is not shown for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Create Case icon", "Create Case icon is not
				// shown for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Create Case icon is shown");
				// CRAFT_Report.LogInfo("Verify the Create Case icon", "Create Case icon is
				// shown for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}

	@Then("^CreateAlertAccountDetails$")
	public void CreateAlertAccountDetails() throws InterruptedException {
		if (Constants.CurrentUserRole.equals("InvestigatorL1UK") || Constants.CurrentUserRole.equals("InvestigatorL2UK")
				|| Constants.CurrentUserRole.equals("SupervisorUK")
				|| Constants.CurrentUserRole.equals("FrontLineManagerUK") || Constants.CurrentUserRole.equals("")) {
			Element.click(TransactionsPage.link_Alerts, "Alerts Tab");
			Element.click(AccountsPage.account_details_Create_Alert, "Create an Alert on this Account");
			CreateAlertPageComponents.CreateAlertAndVerify("002_FLM_Alert_Link Account to New Alert",
					"AML - Suspicious Activity", "United Kingdom", "111111", "", "Cash", "", "", "",
					"Large cash withdrawal amount(s)", "", "No","");
		} else {
			if (!Element.IsDisplayed(AccountsPage.account_details_Create_Alert)) {
				Allure.step("Create Alert icon is not shown for \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Create Alert icon", "Create Alert icon is
				// not shown for "+Constants.CurrentUserRole, Status.PASS);
			} else {
				fail("Create Alert icon is shown for  \"+Constants.CurrentUserRole");
				// CRAFT_Report.LogInfo("Verify the Create Alert icon", "Create Alert icon is
				// shown for "+Constants.CurrentUserRole, Status.FAIL);
			}
		}
	}
	
	@When("^OpenAccount$")
	public void OpenAccount() {
		Constants.Accounts = Element.getText(AccountsPage.table_cell_AccountID);
		Element.click(AccountsPage.table_cell_AccountID, "Account ID " + Constants.Accounts);
	}

	@When("^OpenTranscation$")
	public void OpenTranscation() {
		Constants.Transactions = Element.getText(TransactionsPage.table_cell_Transaction_Id);
		Element.javaScriptClick(TransactionsPage.table_cell_Transaction_Id, "Transcation ID " + Constants.Transactions);
	}
	
	@When("^Search account by \"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void SearchAccountBy(String BranchName, String Account_Type) throws InterruptedException {
		Element.click(AccountsPage.button_Clear, "Clear");
		Element.enterText(AccountsPage.input_Branch_Name, "Enter Branch_Name", BranchName);	
		if (Element.IsDisplayed(AccountsPage.plusbutton_OtherAccountAttributes)) {
			Element.click(AccountsPage.plusbutton_OtherAccountAttributes, "Click Plus button");
		}
		Element.select(AccountsPage.dropdown_Account_Type, "Enter Account_Type", Account_Type);
		Element.click(AccountsPage.button_Search, "Search");
		while (Element.IsDisplayed(AllAlertsPage.popup_processing)) {
			Element.waitFor(1000);
		}
		Element.scrolldown();
		Reusable.VerifySerachResultsInTableIgnoreCase(AccountsPage.table_cell_AccountType, Account_Type, "Account Type",
				"Accounts");
		if (Element.IsDisplayed(CustomersPage.errorText)) {
			   fail("Error message displayed for the counterparty search");
		}
	}
	
	@Then("^CreateNewAlertFromAccount \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void CreateNewAlertFromAccount(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit,
			String ReportingSortCode, String E2E, String Category, String Alert_Reason, String Reported_By,
			String Alert_Type, String Sub_Category, String Due_Date, String Bureau, String consent)
			throws InterruptedException {		
		Element.javaScriptClick(CustomersPage.alertTabCP, "Alert Tab");
		Element.javaScriptClick(CustomersPage.createAlertOnAccount, "New Alert");	
		CreateAlertPageComponents.CreateAlertAndVerify(Alert_Description, AlertTypeOrSubType, AlertOrgUnit,
				ReportingSortCode, E2E, Category, Alert_Reason, Reported_By, Alert_Type, Sub_Category, Due_Date, Bureau,
				consent);
	}
	
	@Then("^CreateNewAlertFromAccountThroughMainAction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void CreateNewAlertFromAccountThroughMainAction(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit,
			String ReportingSortCode, String E2E, String Category, String Alert_Reason, String Reported_By,
			String Alert_Type, String Sub_Category, String Due_Date, String Bureau, String consent)
			throws InterruptedException {		
		Element.waitFor(1000);
		Element.javaScriptClick(CustomersPage.customerMainAction, "Main Action");
		Element.waitFor(1000);
		Element.javaScriptClick(CustomersPage.createNewAlertFromMain, "Create NewAlert FromMain");		
		CreateAlertPageComponents.CreateAlertAndVerify(Alert_Description, AlertTypeOrSubType, AlertOrgUnit,
				ReportingSortCode, E2E, Category, Alert_Reason, Reported_By, Alert_Type, Sub_Category, Due_Date, Bureau,
				consent);
	}
	
	@When("^SelectAccountCheckBoxFromResults$")
	public void SelectAccountCheckBoxFromResults() {
		Element.waitFor(2000);
		Element.waitForProcessingPopup();
		Element.scrolldown();
		Element.javaScriptClick(AccountsPage.selectAccountcheckbox, "Select checkbox");
	}
	
	@Then("^CreateNewAlertFromSelectedAccount \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void CreateNewAlertFromSelectedAccount(String Alert_Description, String AlertTypeOrSubType, String AlertOrgUnit,
			String ReportingSortCode, String E2E, String Category, String Alert_Reason, String Reported_By,
			String Alert_Type, String Sub_Category, String Due_Date, String Bureau, String consent)
			throws InterruptedException {		
		Element.waitFor(1000);
		Element.javaScriptClick(AccountsPage.createAlertOnSelectedAccount, "Create NewAlert From Selected Account");		
		CreateAlertPageComponents.CreateAlertAndVerify(Alert_Description, AlertTypeOrSubType, AlertOrgUnit,
				ReportingSortCode, E2E, Category, Alert_Reason, Reported_By, Alert_Type, Sub_Category, Due_Date, Bureau,
				consent);
	}
	
	@When("^CreateNewCaseFromAccount \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void CreateNewCaseFromAccount(String CASE_NAME, String CASE_DESCRIPTION,
			String ORGANIZATION_UNIT, String TypeSubType, String SuccessMessage) throws InterruptedException {
		Element.waitFor(2000);
		Element.scrolldown();		
		Element.javaScriptClick(CustomersPage.createCaseAcnt, "createNewCase");
		CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
		createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);		
	}
	
	@When("^CreateNewCaseFromAccountThroughMainAction \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void CreateNewCaseFromAccountThroughMainAction(String CASE_NAME, String CASE_DESCRIPTION,
			String ORGANIZATION_UNIT, String TypeSubType, String SuccessMessage) throws InterruptedException {
		Element.waitFor(1000);		
		Element.javaScriptClick(CustomersPage.customerMainAction, "Main Action");
		Element.waitFor(1000);
		Element.javaScriptClick(CustomersPage.createNewCaseFromMain, "Create New Case FromMain");
		CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
		createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);		
	}
	
	@When("^CreateNewCaseFromSelectedAccount \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
	public void CreateNewCaseFromSelectedAccount(String CASE_NAME, String CASE_DESCRIPTION,
			String ORGANIZATION_UNIT, String TypeSubType, String SuccessMessage) throws InterruptedException {
		Element.scrolldown();
		Element.waitFor(1000);
		Element.javaScriptClick(AccountsPage.createCaseOnSelectedAccount, "Create New Case From Selected Account");
		Element.waitFor(1000);
		CreateCasePageComponents createCasePageComponents=new CreateCasePageComponents();
		createCasePageComponents.VerifyMandatoryFieldsAndCreateCase(CASE_NAME,CASE_DESCRIPTION,ORGANIZATION_UNIT,TypeSubType,SuccessMessage);		
	}
}
