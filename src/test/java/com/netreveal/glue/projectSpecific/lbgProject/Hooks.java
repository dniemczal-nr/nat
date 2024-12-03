package com.netreveal.glue.projectSpecific.lbgProject;

import io.cucumber.java.After;
import io.cucumber.java.Before;
import org.codehaus.groovy.ast.stmt.ThrowStatement;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

//import com.netreveal.pageobjects.HomePage;
//import com.netreveal.pageobjects.LoginPage;
//import com.netreveal.resuable.Constants;
//import com.netreveal.resuable.Element;
//
//import commonFunctions.Common;
//import cucumber.api.java.After;
//import cucumber.api.java.Before;

public class Hooks extends Common {
	@Before
	public void clear() throws InterruptedException {
		Constants.case_ID = "";
		Constants.alert_ID = "";
		Constants.alert_Assigned_To = "";
		Constants.MinorGroupName = "";
		Constants.MinorGroupID = "";
		Constants.NotificationMessage = "";
		Constants.TaskDescription = "";
		Constants.Customers = "";
		Constants.Accounts = "";
		Constants.Transactions = "";
		Constants.CurrentUserRole = "";
		Constants.CurrentUserName = "";
		Constants.DisclosureId = "";
		Constants.logout = "";

		Constants.AssociatedPartyName = "";
		Constants.AssociatedPartyFirstName = "";
		Constants.AssociatedPartyLastName = "";
		Constants.TaxNo = "";
		Constants.CreatedFrom = "";
		Constants.CreatedTo = "";
		Constants.AP_Details = false;
		Constants.Case_Details = false;
		Constants.Alert_Details = false;
		Constants.CreatedDates_Details = false;
		Constants.CounterParties = "";

		Constants.email = "";
		Constants.CurrentAddress = "";
		Constants.CurrentAddress1 = "";
		Constants.CurrentAddress2 = "";
		Constants.AddressLineOne = "";
		Constants.AddressLineOne1 = "";
		Constants.AddressLineTwo = "";

		Constants.Type = "";
		Constants.Type1 = "";
		Constants.Type2 = "";
		Constants.genderByValue1 = "";
		Constants.genderByValue2 = "";
		Constants.Asso_genderByValue = "";
		Constants.Asso_genderByValue2 = "";

		Constants.MainSubject = "";
		Constants.OtherCustomer = "";
		Constants.Number = "";
		Constants.Number1 = "";
		Constants.RequestDefenceorThresholdVariation = "";
		Constants.expDate = "";
		Constants.PEP = "";
		Constants.PEPType = "";
		Constants.PEP1 = "";
		Constants.PEPType1 = "";
		Constants.Country = "";
		Constants.Country1 = "";
		Constants.Nationality1 = "";
		Constants.Nationality2 = "";
		Constants.AssociatedPartyName="";
	}
//    @After
	public void logout() throws InterruptedException {
		
		
			if (Element.IsDisplayed(By.xpath("//span[contains(text(),'Login authentication failed.')]"))) {
				driver.close();
			}
			if (Element.IsDisplayed(HomePage.Home_Button)) {
				Element.click(HomePage.Home_Button, "Home Button");
			}
			WebElement we = driver.findElement(HomePage.User_Icon);
			WebElement we1 = driver.findElement(HomePage.main_menu_logout);
			String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
			((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
			Thread.sleep(5000);
			((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
			Thread.sleep(5000);
			((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
			Thread.sleep(5000);
		
	
		driver.quit();
		driver = null;
		
	}
	
	@After
	public void quitDriver() {
		driver.quit();		
	}
}
