package com.netreveal.glue.projectSpecific.lbgProject;

import io.cucumber.java.After;
import io.cucumber.java.Before;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;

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
        Constants.caseId = "";
        Constants.alertId = "";
        Constants.alert_Assigned_To = "";
        Constants.minorGroupName = "";
        Constants.minorGroupId = "";
        Constants.notificationMessage = "";
        Constants.taskDescription = "";
        Constants.customers = "";
        Constants.accounts = "";
        Constants.transactions = "";
        Constants.currentUserRole = "";
        Constants.CurrentUserName = "";
        Constants.disclosureId = "";
        Constants.logout = "";

        Constants.associatedPartyName = "";
        Constants.AssociatedPartyFirstName = "";
        Constants.AssociatedPartyLastName = "";
        Constants.taxNo = "";
        Constants.CreatedFrom = "";
        Constants.CreatedTo = "";
        Constants.apDetails = false;
        Constants.caseDetails = false;
        Constants.alertDetails = false;
        Constants.createdDatesDetails = false;
        Constants.CounterParties = "";

        Constants.email = "";
        Constants.currentAddress = "";
        Constants.currentAddress1 = "";
        Constants.currentAddress2 = "";
        Constants.addressLineOne = "";
        Constants.AddressLineOne1 = "";
        Constants.addressLineTwo = "";

        Constants.type = "";
        Constants.type1 = "";
        Constants.type2 = "";
        Constants.genderByValue1 = "";
        Constants.genderByValue2 = "";
        Constants.Asso_genderByValue = "";
        Constants.Asso_genderByValue2 = "";

        Constants.mainSubject = "";
        Constants.otherCustomer = "";
        Constants.number = "";
        Constants.number1 = "";
        Constants.RequestDefenceorThresholdVariation = "";
        Constants.expDate = "";
        Constants.pep = "";
        Constants.pepType = "";
        Constants.pep1 = "";
        Constants.pepType1 = "";
        Constants.country = "";
        Constants.country1 = "";
        Constants.nationality1 = "";
        Constants.nationality2 = "";
        Constants.associatedPartyName = "";
    }

    //    @After
    public void logout() throws InterruptedException {


        if (Element.isDisplayed(By.xpath("//span[contains(text(),'Login authentication failed.')]"))) {
            driver.close();
        }
        if (Element.isDisplayed(HomePage.Home_Button)) {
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
