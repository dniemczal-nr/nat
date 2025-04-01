package com.netreveal.glue.projectSpecific.lbgProject;

import io.cucumber.java.After;
import io.cucumber.java.Before;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;

public class Hooks extends Common {
    @Before
    public void clear() throws InterruptedException {
        Constants.caseId = "";
        Constants.alertId = "";
        Constants.alertAssignedTo = "";
        Constants.minorGroupName = "";
        Constants.minorGroupId = "";
        Constants.notificationMessage = "";
        Constants.taskDescription = "";
        Constants.customers = "";
        Constants.accounts = "";
        Constants.transactions = "";
        Constants.currentUserRole = "";
        Constants.currentUsername = "";
        Constants.disclosureId = "";
        Constants.logout = "";
        Constants.associatedPartyName = "";
        Constants.associatedPartyFirstName = "";
        Constants.associatedPartyLastName = "";
        Constants.taxNo = "";
        Constants.createdFrom = "";
        Constants.createdTo = "";
        Constants.apDetails = false;
        Constants.caseDetails = false;
        Constants.alertDetails = false;
        Constants.createdDatesDetails = false;
        Constants.counterparties = "";
        Constants.email = "";
        Constants.currentAddress = "";
        Constants.currentAddress1 = "";
        Constants.currentAddress2 = "";
        Constants.addressLineOne = "";
        Constants.addressLineOne1 = "";
        Constants.addressLineTwo = "";
        Constants.type = "";
        Constants.type1 = "";
        Constants.type2 = "";
        Constants.genderByValue1 = "";
        Constants.genderByValue2 = "";
        Constants.associatedPartyGenderByValue = "";
        Constants.associatedPartyGenderByValue2 = "";
        Constants.mainSubject = "";
        Constants.otherCustomer = "";
        Constants.number = "";
        Constants.number1 = "";
        Constants.requestDefenceOrThresholdVariation = "";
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

    public void logout() throws InterruptedException {
        if (Element.IsDisplayed(By.xpath("//span[contains(text(),'Login authentication failed.')]"))) {
            driver.close();
        }
        if (Element.IsDisplayed(HomePage.homeButton)) {
            Element.click(HomePage.homeButton, "Home Button");
        }
        WebElement we = driver.findElement(HomePage.userIcon);
        WebElement we1 = driver.findElement(HomePage.mainMenuLogout);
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