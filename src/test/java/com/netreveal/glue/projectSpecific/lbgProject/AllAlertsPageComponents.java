package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.fail;

import java.io.FileReader;
import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Date;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import io.qameta.allure.Allure;
import org.json.simple.JSONObject;
import org.json.simple.parser.JSONParser;
import org.junit.Assert;
import org.openqa.selenium.*;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;
import com.netreveal.support.testData.*;
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

public class AllAlertsPageComponents extends Common {

    @When("^Search Alert by Alert ID \"([^\\\"]*)\"$")
    public void searchAlertByAlertId(String alertId)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        Thread.sleep(3000);
        if (alertId.contains("AlertID")) {
            Constants.alertDetails = true;
            JsonHandling.readJSON();
            Thread.sleep(2000);
            Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", Constants.getAlertId());
            alertId = Constants.getAlertId();
        } else if (alertId.equals("") || alertId.equals(" ")) {
            Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", Constants.alertId);
        } else {
            Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", alertId);
        }
        Element.click(AllAlertsPage.buttonSearch, "Search");
    }

    @When("^Search Alert by assigned to \"([^\\\"]*)\"$")
    public void searchAlertByAssignedTo(String assignedTo) {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        Element.enterText(AllAlertsPage.inputAssignedTo, "Alert ID", assignedTo);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        verifySearchResultsInTable(AllAlertsPage.tableCellAssignedTo, assignedTo, "Assigned To");
    }

    @When("^Search Alert by main employee name \"([^\\\"]*)\"$")
    public void searchAlertByMainEmployeeName(String employeeName) throws InterruptedException {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        if (Element.IsDisplayed(AllAlertsPage.plusButtonLinkedTo)) {
            Element.click(AllAlertsPage.plusButtonLinkedTo, "Linked to expan button");
        }
        Element.enterText(AllAlertsPage.inputMainEmployeeName, "Main_Employee_Name", employeeName);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        verifySearchResultsInTable(AllAlertsPage.tableCellMainEmployeeName, employeeName, "Employee Name");
    }

    @When("^Search Alert by Org Unit \"([^\\\"]*)\"$")
    public void searchAlertByOrgUnit(String organizationUnit) throws InterruptedException {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        if (Element.IsDisplayed(AllAlertsPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllAlertsPage.plusButtonSupplementaryAttributes, "Supplementary Attributes expan button");
        }
        Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", "%A%");
        Element.select(AllAlertsPage.dropdownOrgUnit, "Org Unit", organizationUnit);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        WebDriverWait wait = new WebDriverWait(driver, (30));
        wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popupProcessing1));
        verifySearchResultsInTable(AllAlertsPage.tableCellOrgUnit, organizationUnit, "ORGANIZATION UNIT");
    }

    @When("^Search Alert by status \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchAlertByStatus(String createdBetween, String activeInactive, String alertStatus)
            throws ParseException, InterruptedException {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        if (createdBetween.contains("-")) {
            String[] split = createdBetween.split("-");
            Element.enterText(AllAlertsPage.inputCreatedBetweenFrom, "Created Between From Date", split[0]);
            Element.enterText(AllAlertsPage.inputCreatedBetweenTo, "Created Between To Date", split[1]);
        } else {
            Element.enterText(AllAlertsPage.inputCreatedBetweenFrom, "Created Between From Date", createdBetween);
            Element.enterText(AllAlertsPage.inputCreatedBetweenTo, "Created Between To Date", Get.GetTodayDate());
        }
        if (Element.IsDisplayed(AllAlertsPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllAlertsPage.plusButtonSupplementaryAttributes, "Supplementary Attributes expan button");
        }
        Element.select(AllAlertsPage.dropdownActiveStatus, "Active/Inactive Status", activeInactive);
        Element.select(AllAlertsPage.dropdownStatus, "Status", alertStatus);
        Element.click(AllAlertsPage.buttonSearch, "Search");
    }

    @When("^Search Alert by source and status \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void searchAlertBySourceAndStatus(String createdBetween, String alertSource, String activeInactive,
            String AlertStatus, String Type,String OrgUnit) throws ParseException, InterruptedException {
        try {
            Element.click(AllAlertsPage.buttonClear, "Clear");
            String[] createdBetween = createdBetween.split("-");
            Element.enterText(AllAlertsPage.inputCreatedBetweenFrom, "Transaction From Date ", createdBetween[0]);
            if (createdBetween.length == 2) {
                Element.enterText(AllAlertsPage.inputCreatedBetweenTo, "Transaction To Date", createdBetween[1]);
            }
            if (Element.IsDisplayed(AllAlertsPage.plusButtonSupplementaryAttributes)) {
                Element.click(AllAlertsPage.plusButtonSupplementaryAttributes, "Supplementary Attributes expan button");
            }
            Element.select(AllAlertsPage.dropdownTypeOrSubType, "Alert Type", Type);
            Element.select(AllAlertsPage.dropdownOrgUnit, "OrgUnit", OrgUnit);
            Element.select(AllAlertsPage.dropdownSource, "Alert Source", alertSource);
            Element.select(AllAlertsPage.dropdownActiveStatus, "Active/Inactive Status", activeInactive);
            Element.select(AllAlertsPage.dropdownStatus, "AStatus", AlertStatus);
            Element.click(AllAlertsPage.buttonSearch, "Search");
            Element.waitForProcessingPopup();
            Element.scrolldown();
        } catch (Exception e) {
            // TODO: handle exception
        }
    }

    @When("^Search Alert by type, source and status \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchAlertByTypeSourceAndStatus(String createdBetween, String alertTypeOrSubType, String alertSource,
            String activeInactive, String alertStatus) throws ParseException, InterruptedException {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        Element.enterText(AllAlertsPage.inputCreatedBetweenFrom, "Created Between From Date", createdBetween);
        if (Element.IsDisplayed(AllAlertsPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllAlertsPage.plusButtonSupplementaryAttributes, "Supplementary Attributes expan button");
        } else {
            Assert.fail("Supplementary Attributes  button not found");
        }
        Constants.alertType = alertTypeOrSubType;
        Element.select(CreateAlertPage.dropdownTypeOrSubType, "Select Type/Sub Type", alertTypeOrSubType);
        Element.select(AllAlertsPage.dropdownSource, "Alert Source", alertSource);
        Element.select(AllAlertsPage.dropdownActiveStatus, "Active/Inactive Status", activeInactive);
        Element.select(AllAlertsPage.dropdownStatus, "AStatus", alertStatus);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
    }

    @Then("^Search Alert by source \"([^\\\"]*)\"$")
    public void searchAlertBySource(String alertSource) throws InterruptedException {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        if (Element.IsDisplayed(AllAlertsPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllAlertsPage.plusButtonSupplementaryAttributes, "Supplementary Attributes expan button");
        }
        Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", "%A%");
        Element.select(AllAlertsPage.dropdownSource, "Alert Source", alertSource);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollBy(0,250)", "");
        while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        List<WebElement> searchTableRows = driver.findElements(AllAlertsPage.tableCellAlertId1);
        boolean typeFound = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            String type = searchTableRows.get(i).getText();
            if (!type.contains("ASM")) {
                typeFound = true;
            } else {
                typeFound = false;
                break;
            }
        }
        if (typeFound == true) {
            Allure.step("Alert Marked against Alert Source");
        } else {
            fail("Alert Marked against Alert Source");
        }
    }

    @Then("^Search Alert by active status \"([^\\\"]*)\"$")
    public void searchAlertByActiveStatus(String createdBetween) throws InterruptedException {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        if (Element.IsDisplayed(AllAlertsPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllAlertsPage.plusButtonSupplementaryAttributes, "Supplementary Attributes expan button");
        }
        Element.enterText(AllAlertsPage.inputCreatedBetweenFrom, "Created From Date", createdBetween);
        Element.select(AllAlertsPage.dropdownActiveStatus, "Active/Inactive Status", "Active");
        Element.click(AllAlertsPage.buttonSearch, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        List<WebElement> searchTableRows = driver.findElements(AllAlertsPage.tableCellStatus);
        boolean typeFound = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            String type = searchTableRows.get(i).getText();
            if (type.equals("Alert QA") | type.equals("Close Requested") | type.equals("Linked") | type.equals("New")
                    | type.equals("Triage") | type.equals("To Be Investigated") | type.equals("Linked Pending")) {
                typeFound = true;
                break;
            } else {
                typeFound = false;
            }
        }
        if (typeFound == true) {
            Allure.step("Alert Marked against Active status successfully displayed to the user");
        } else {
            fail("Alert Marked against Active status not displayed to the user");
        }
    }

    @Then("^Search Alert by inactive status \"([^\\\"]*)\"$")
    public void searchAlertByInActiveStatus(String createdBetween) throws InterruptedException {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        if (Element.IsDisplayed(AllAlertsPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllAlertsPage.plusButtonSupplementaryAttributes, "Supplementary Attributes expan button");
        }
        Element.enterText(AllAlertsPage.inputCreatedBetweenFrom, "Created From Date", createdBetween);
        Element.select(AllAlertsPage.dropdownActiveStatus, "Active/Inactive Status", "Inactive");
        Element.click(AllAlertsPage.buttonSearch, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        List<WebElement> searchTableRows = driver.findElements(AllAlertsPage.tableCellStatus);
        boolean typeFound = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            String type = searchTableRows.get(i).getText();
            if (type.equals("Closed Non Suspicious") | type.equals("Linked Closed") | type.equals("Linked-Reported")
                    | type.equals("Migrated Alert - Do Not Work")) {
                typeFound = true;
                break;
            } else {
                typeFound = false;
            }
        }
        if (typeFound == true) {
            Allure.step("Alert Marked against InActive status successfully displayed to the user");
        } else {
            fail("Alert Marked against InActive status not displayed to the user");
        }
    }

    @When("^Search Alert by type or subtype \"([^\\\"]*)\"$")
    public void searchAlertByTypeOrSubType(String typeSubType) throws InterruptedException {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        if (Element.IsDisplayed(AllAlertsPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllAlertsPage.plusButtonSupplementaryAttributes, "Supplementary Attributes expan button");
        }
        Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", "%A%");
        Element.select(AllAlertsPage.dropdownTypeOrSubType, "Type OR Sub Tpe", typeSubType);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
    }

    @Then("^Search Alert by priority$")
    public void searchAlertByPriority() throws InterruptedException {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        if (Element.IsDisplayed(AllAlertsPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllAlertsPage.plusButtonSupplementaryAttributes, "Supplementary Attributes expan button");
        }
        Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", "%A%");
        if (!Element.IsDisplayed(AllAlertsPage.dropdownPriority)) {
            Allure.step("Priority Dropdown field is not shown to the user");
        } else {
            fail("Priority Dropdown field is  shown to the user");
        }
        if (!Element.IsDisplayed(AllAlertsPage.tableCellPriority)) {
            Allure.step("Priority column is not shown to the user");
        } else {
            fail("Priority column is  shown to the user");
        }
    }

    @Then("^Search Alert by main employee ID \"([^\\\"]*)\"$")
    public void searchAlertByMainEmployeeId(String employeeId) throws InterruptedException {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        if (Element.IsDisplayed(AllAlertsPage.plusButtonLinkedTo)) {
            Element.click(AllAlertsPage.plusButtonLinkedTo, "Linked to expand button");
        }
        Element.enterText(AllAlertsPage.inputMainEmployeeId, "Main_Employee_Id", employeeId);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        List<WebElement> searchTableRows = driver.findElements(AllAlertsPage.tableCellAlertId1);
        boolean assignedByFound = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            WebDriverWait wait = new WebDriverWait(driver, (30));
            wait.until(ExpectedConditions.elementToBeClickable(AllAlertsPage.tableCellAlertId1));
            List<WebElement> searchTableRows1 = driver.findElements(AllAlertsPage.tableCellMainEmployeeName1);
            String alertId = searchTableRows1.get(i).getText();
            searchTableRows1.get(i).click();
            Allure.step("Successfully clicked Alert");
            String assignedByName = Element.getText(AllAlertsPage.labelEmployeeId);
            if (assignedByName.equals(employeeId)) {
                Allure.step("Successfully Verified Main Employee ID");
                assignedByFound = true;
                break;
            } else {
                assignedByFound = false;
                Element.click(AllAlertsPage.buttonBack, "Back");
            }
            Element.click(AllAlertsPage.buttonBack, "Back");
        }
        if (assignedByFound) {
            Allure.step("Alerts Marked against  Main Employee ID");
        } else {
            fail("Alerts Marked against Main Employee ID");
        }
    }

    @Then("^Search Alert by created between date \"([^\\\"]*)\"$")
    public void searchAlertByCreatedBetweenDate(String createdBetween) throws IOException, Throwable {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        Date fromDate;
        Date toDate;
        if (createdBetween.contains("CurrentDate")) {
            Thread.sleep(2000);
            Element.click(AllAlertsPage.inputCreatedBetweenTo, "Created Between To Date");
            Thread.sleep(2000);
            Element.click(AllAlertsPage.todayButton, "TodayButton");
            Element.javaScriptClick(AllAlertsPage.buttonSearch, "Search");
            Thread.sleep(1000);
        } else {
            SimpleDateFormat format = new SimpleDateFormat("dd/MM/yyyy");
            if (createdBetween.contains("CurrentDate")) {
                Thread.sleep(2000);
                Element.click(AllAlertsPage.inputCreatedBetweenTo, "Created Between To Date");
                Thread.sleep(2000);
                Element.click(AllAlertsPage.todayButton, "Today Button");
            }
            if (!createdBetween.equals("")) {
                String CreatedDates = createdBetween;
                String[] date = CreatedDates.split("-");
                fromDate = format.parse(date[0]);
                toDate = format.parse(date[1]);
                Element.enterText(AllAlertsPage.inputCreatedBetweenFrom, "Created Between From Date",
                        format.format(fromDate));
                Element.enterText(AllAlertsPage.inputCreatedBetweenTo, "Created Between To Date",
                        format.format(toDate));
            } else {
                Constants.createdDatesDetails = true;
                JsonHandling.readJSON();
                Thread.sleep(2000);
                Element.enterText(AllAlertsPage.inputCreatedBetweenFrom, "Created Between From Date",
                        Constants.getCreatedFrom());
                Element.enterText(AllAlertsPage.inputCreatedBetweenTo, "Created Between To Date",
                        Constants.getCreatedTo());
                fromDate = format.parse(Constants.getCreatedFrom());
                toDate = format.parse(Constants.getCreatedTo());
            }
            Thread.sleep(2000);
            Element.javaScriptClick(AllAlertsPage.buttonSearch, "Search");
            WebDriverWait wait = new WebDriverWait(driver, (30));
            wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popupProcessing1));
            if (!Element.IsDisplayed(AllCasesPage.tableHeaderCreatedOn)) {
                Element.click(AllCasesPage.buttonAddRemoveColumns, "+/- Columns");
                Element.waitFor(1000);
                Element.click(AllCasesPage.checkboxCreatedOn, "Created On");
            }
            JavascriptExecutor jse = (JavascriptExecutor) driver;
            jse.executeScript("window.scrollTo(0, document.body.scrollHeight)", "");
            List<WebElement> searchTableRows = driver.findElements(AllAlertsPage.tableCellCreatedOn1);
            boolean dateFound = false;
            for (int i = 0; i < searchTableRows.size(); i++) {
                String tabledate = searchTableRows.get(i).getText();
                Date createdDate = format.parse(tabledate);
                if (createdDate.compareTo(fromDate) >= 0 && createdDate.compareTo(toDate) <= 0) {
                    dateFound = true;
                } else {
                    dateFound = false;
                    break;
                }
            }
            if (dateFound == true) {
                Allure.step("Alerts found Marked against Created Date");
            } else {
                fail("Alerts Not Marked against Created Date");
            }
        }
    }

    @Then("^Search Alert by closed between date \"([^\\\"]*)\"$")
    public void searchAlertByClosedBetweenDate(String closedBetween)
            throws InterruptedException, IOException, Throwable {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", "%A%");
        if (Element.IsDisplayed(AllAlertsPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllAlertsPage.plusButtonSupplementaryAttributes, "Supplementary Attributes expand button");
        }
        Date fromDate;
        Date toDate;
        String ClosedDates;
        SimpleDateFormat format = new SimpleDateFormat("dd/MM/yyyy");
        if (!closedBetween.equals("")) {
            ClosedDates = closedBetween;
            String[] date = ClosedDates.split("-");
            fromDate = format.parse(date[0]);
            toDate = format.parse(date[1]);
            Element.enterText(AllAlertsPage.inputClosedBetweenFrom, "Closed Between From Date",
                    format.format(fromDate));
            Element.enterText(AllAlertsPage.inputClosedBetweenTo, "Closed Between To Date", format.format(toDate));
        } else {
            Constants.createdDatesDetails = true;
            JsonHandling.readJSON();
            Thread.sleep(2000);
            Element.enterText(AllAlertsPage.inputClosedBetweenFrom, "Closed Between From Date",
                    Constants.getCreatedFrom());
            Element.enterText(AllAlertsPage.inputClosedBetweenTo, "Closed Between To Date",
                    Constants.getCreatedTo());
            fromDate = format.parse(Constants.getCreatedFrom());
            toDate = format.parse(Constants.getCreatedTo());
            ClosedDates = Constants.getCreatedFrom();
        }
        Thread.sleep(2000);
        Element.javaScriptClick(AllAlertsPage.buttonSearch, "Search");
        Element.scrolldown();
        List<WebElement> searchTableRows = driver.findElements(AllAlertsPage.tableCellAlertId1);
        boolean dateFound = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            WebDriverWait wait = new WebDriverWait(driver, (10));
            wait.until(ExpectedConditions.elementToBeClickable(AllAlertsPage.tableCellAlertId1));
            List<WebElement> searchTableRows1 = driver.findElements(AllAlertsPage.tableCellAlertId1);
            String alertId = searchTableRows1.get(i).getText();
            Element.javaScriptClickWebElement(searchTableRows1.get(i), "Search result");
            Allure.step("Clicked Alert ID : " + alertId);
            if (Element.IsDisplayed(AllAlertsPage.linkAlertManagement)) {
                Element.click(AllAlertsPage.linkAlertManagement, "Alert Management");
            }
            if (Element.IsDisplayed(AllAlertsPage.plusButtonPeopleAndDate)) {
                Element.click(AllAlertsPage.plusButtonPeopleAndDate, "plus_button_People_And_Date");
            }
            String tableDate = Element.getText(AllAlertsPage.labelClosedOn);
            Date createdDate = format.parse(tableDate);
            if (createdDate.compareTo(fromDate) >= 0 && createdDate.compareTo(toDate) <= 0) {
                Allure.step("Successfully Verified Last Updated Date");
                dateFound = true;
            } else {
                dateFound = false;
                Element.click(AllAlertsPage.buttonBack1, "Back");
                break;
            }
            Element.click(AllAlertsPage.buttonBack1, "Back");
            break;
        }
        if (dateFound == true) {
            Allure.step(
                    "Alerts marked against Closed between : '" + ClosedDates + "' successfully displayed to the user");
        } else {
            fail("Alerts marked against closed between : '" + ClosedDates + "' not displayed to the user");
        }
    }

    @Then("^Search Alert by score between values \"([^\\\"]*)\"$")
    public void searchAlertByScoreBetweenValues(String alertScore) throws ParseException, InterruptedException {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        String scores = alertScore;
        String[] date = null;
        if (scores.contains("-")) {
            date = scores.split("-");
        }
        int fromScore = Integer.valueOf(date[0]);
        if (Element.IsDisplayed(AllAlertsPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllAlertsPage.plusButtonSupplementaryAttributes, "Supplementary Attributes expan button");
        }
        Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", "%A%");
        Element.enterText(AllAlertsPage.inputAlertScoreFrom, "Score Between From Date",
                Integer.toString(fromScore));
        int toScore = Integer.valueOf(date[1]);
        Element.enterText(AllAlertsPage.inputAlertScoreTo, "Score Between To Date", Integer.toString(toScore));
        Element.click(AllAlertsPage.buttonSearch, "Search");
        WebDriverWait wait = new WebDriverWait(driver, (30));
        wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popupProcessing1));
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollTo(0, document.body.scrollHeight)", "");
        List<WebElement> searchTableRows = driver.findElements(AllAlertsPage.tableCellScore1);
        boolean dateFound = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            String tablescore = searchTableRows.get(i).getText();
            int actualScore = Integer.valueOf(tablescore);
            if ((actualScore >= fromScore) && (actualScore <= toScore)) {
                dateFound = true;
            } else {
                dateFound = false;
                break;
            }
        }
        if (dateFound == true) {
            Allure.step("Alerts Marked against Alert score");
        } else {
            fail("Alerts Marked against Alert score Between:\"+scores+ \" not displayed to the user");
        }
    }

    @Then("^Search Alert by updated between date \"([^\\\"]*)\"$")
    public void searchAlertByUpdatedBetweenDate(String updatedBetween)
            throws InterruptedException, IOException, Throwable {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        Date fromDate;
        Date toDate;
        SimpleDateFormat format = new SimpleDateFormat("dd/MM/yyyy");
        if (!updatedBetween.equals("")) {
            String updateDates = updatedBetween;
            String[] date = updateDates.split("-");
            fromDate = format.parse(date[0]);
            toDate = format.parse(date[1]);
            Element.enterText(AllAlertsPage.inputLastUpdatedBetweenFrom, "Last Updated Between From Date",
                    format.format(fromDate));
            Element.enterText(AllAlertsPage.inputLastUpdatedBetweenTo, "Last Updated Between To Date",
                    format.format(toDate));
        } else {
            Constants.createdDatesDetails = true;
            JsonHandling.readJSON();
            Thread.sleep(2000);
            Element.enterText(AllAlertsPage.inputLastUpdatedBetweenFrom, "Last Updated Between From Date",
                    Constants.getCreatedFrom());
            Element.enterText(AllAlertsPage.inputLastUpdatedBetweenTo, "Last Updated Between To Date",
                    Constants.getCreatedTo());
            fromDate = format.parse(Constants.getCreatedFrom());
            toDate = format.parse(Constants.getCreatedTo());
        }
        Thread.sleep(2000);
        Element.javaScriptClick(AllAlertsPage.buttonSearch, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        List<WebElement> searchTableRows = driver.findElements(AllAlertsPage.tableCellAlertId1);
        boolean dateFound = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            WebDriverWait wait = new WebDriverWait(driver, (10));
            wait.until(ExpectedConditions.elementToBeClickable(AllAlertsPage.tableCellAlertId1));
            List<WebElement> searchTableRows1 = driver.findElements(AllAlertsPage.tableCellAlertId1);
            Element.scrolldown();
            String alertId = searchTableRows1.get(i).getText();
            Element.javaScriptClickWebElement(searchTableRows1.get(i), "search result");
            Allure.step("Successfully clicked Alert");
            if (Element.IsDisplayed(AllAlertsPage.linkAlertManagement)) {
                Element.click(AllAlertsPage.linkAlertManagement, "Alert Management");
            }
            if (Element.IsDisplayed(AllAlertsPage.plusButtonPeopleAndDate)) {
                Element.click(AllAlertsPage.plusButtonPeopleAndDate, "plus_button_People_And_Date");
            }
            String tabledate = Element.getText(AllAlertsPage.labelLastUpdatedOn);
            Date createdDate = format.parse(tabledate);
            if (createdDate.compareTo(fromDate) >= 0 && createdDate.compareTo(toDate) <= 0) {
                Allure.step("Successfully Verified Last Updated Date");
                dateFound = true;
                break;
            } else {
                dateFound = false;
                Element.click(AllAlertsPage.buttonBack, "Back");
            }
            Element.click(AllAlertsPage.buttonBack, "Back");
        }
        if (dateFound == true) {
            Allure.step(
                    "Alerts Marked against  Created Between:\"+UpdateDates+ \" successfully displayed to the user");
        } else {
            fail("Alerts Marked againstCreated Between:\"+UpdateDates+ \" not displayed to the user");
        }
    }

    @Then("^Search Alert by assigned by \"([^\\\"]*)\"$")
    public void searchAlertByAssignedBy(String assignedBy) throws InterruptedException {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        Element.enterText(AllAlertsPage.inputAssignedBy, "Assigned By", assignedBy);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        Element.waitFor(3000);
        List<WebElement> searchTableRows = driver.findElements(AllAlertsPage.tableCellAlertId1);
        Element.scrolldown();
        boolean assignedByFound = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            WebDriverWait wait = new WebDriverWait(driver, (10));
            wait.until(ExpectedConditions.elementToBeClickable(AllAlertsPage.tableCellAlertId1));
            List<WebElement> searchTableRows1 = driver.findElements(AllAlertsPage.tableCellAlertId1);
            String alertId = searchTableRows1.get(i).getText();
            Element.javaScriptClickWebElement(searchTableRows1.get(i), "result");
            Allure.step("Clicked Alert ID : " + alertId);
            if (Element.IsDisplayed(AllAlertsPage.linkAlertManagement)) {
                Element.click(AllAlertsPage.linkAlertManagement, "Alert Management");
            }
            if (Element.IsDisplayed(AllAlertsPage.plusButtonPeopleAndDate)) {
                Element.click(AllAlertsPage.plusButtonPeopleAndDate, "plus_button_People_And_Date");
            }
            String assignedByName = Element.getText(AllAlertsPage.labelAssignedBy);
            if (assignedByName.equals(assignedBy)) {
                Allure.step("Successfully Verified AssignedBy Name");
                assignedByFound = true;
                break;
            } else {
                assignedByFound = false;
                Element.click(AllAlertsPage.buttonBack, "Back");
            }
            Element.click(AllAlertsPage.buttonBack, "Back");
        }
        if (assignedByFound == true) {
            Allure.step(
                    "Alerts marked against assigned by name : '" + assignedBy + "' successfully displayed to the user");
        } else {
            fail("Alerts marked against assigned by name : '" + assignedBy + "' not displayed to the user");
        }
    }

    @Then("^Search Alert by customer ID \"([^\\\"]*)\"$")
    public void searchAlertByCustomerId(String customerId) throws InterruptedException {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        try {
            if (Element.IsDisplayed(AllAlertsPage.plusButtonLinkedTo)) {
                Element.click(AllAlertsPage.plusButtonLinkedTo, "Plus button");
            }
        } catch (Exception e) {
            // TODO: handle exception
        }
        Element.enterText(AllAlertsPage.inputCustomerId, "Customer ID", customerId);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        Element.waitFor(3000);
        List<WebElement> searchTableRows = driver.findElements(AllAlertsPage.tableCellCustomerName);
        boolean alertFound = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
                Element.waitFor(1000);
            }
            Element.scrolldown();
            searchTableRows = driver.findElements(AllAlertsPage.tableCellCustomerName);
            String cusId = searchTableRows.get(i).getText();
            Element.javaScriptClickWebElement(searchTableRows.get(i), "search result");
            Allure.step("Clicked Customer Name");
            String customerId = Element.getText(AllAlertsPage.label_Customer_ID);
            if (customerId.equals(customerId)) {
                alertFound = true;
                break;
            } else {
                alertFound = false;
            }
            Element.click(AllAlertsPage.buttonBack, "Back");
            JavascriptExecutor jse = (JavascriptExecutor) driver;
            jse.executeScript("window.scrollBy(0,250)", "");
        }
        if (alertFound) {
            Allure.step(
                    "Customers marked against this \"+CRAFT_DB.getData(\"CustomerID\")+ \" Customer ID successfully displayed to the user");
        } else {
            fail("Customers marked against this \"+CRAFT_DB.getData(\"CustomerID\")+ \" Customer ID not displayed to the user");
        }
    }

    @When("^Search Alert by customer name \"([^\\\"]*)\"$")
    public void searchAlertByCustomerName(String customerName) {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        try {
            if (Element.IsDisplayed(AllAlertsPage.plusButtonLinkedTo)) {
                Element.click(AllAlertsPage.plusButtonLinkedTo, "Plus button");
            }
        } catch (Exception e) {
            // TODO: handle exception
        }
        Element.enterText(AllAlertsPage.inputCustomerName, "Customer ID", customerName);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        verifySearchResultsInTable(AllAlertsPage.tableCellCustomerName1, customerName, "CUSTOMER NAME");
    }

    @When("^SearchAlertByMultipleNameAndVerify \"([^\\\"]*)\"$")
    public void searchAlertByMultipleNameAndVerify(String customerName) {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        try {
            if (Element.IsDisplayed(AllAlertsPage.plusButtonLinkedTo)) {
                Element.click(AllAlertsPage.plusButtonLinkedTo, "Plus button");
            }
        } catch (Exception e) {
            // TODO: handle exception
        }
        Element.enterText(AllAlertsPage.inputCustomerName, "Customer ID", customerName);
        Element.enterText(AllAlertsPage.inputCaseName, "Customer ID", customerName);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        Element.click(AllAlertsPage.tableCellAlertId, "Dispalyed Alert");
        Element.verifyText(AllAlertsPage.labelCustomerName, "Verify Customer Name in the Search Record",
                customerName);
    }

    @When("^Search Alert by case ID \"([^\\\"]*)\"$")
    public void searchAlertByCaseId(String caseId) throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        if (Element.IsDisplayed(AllAlertsPage.plusButtonLinkedTo)) {
            Element.click(AllAlertsPage.plusButtonLinkedTo, "Plus button");
        }
        if (caseId.startsWith("CaseID")) {
            Constants.caseId = caseId;
            Constants.caseDetails = true;
            JsonHandling.readJSON();
            Element.enterText(AllCasesPage.inputCaseId, "Case ID", Constants.getCaseId());
            caseId = Constants.getCaseId();
        } else if (!caseId.equals("")) {
            Element.enterText(AllCasesPage.inputCaseId, "Case ID", caseId);
            Constants.caseId = caseId;
        } else if (!Constants.caseId.equals("")) {
            Element.enterText(AllCasesPage.inputCaseId, "Case ID", Constants.caseId);
        }
        Element.click(AllAlertsPage.buttonSearch, "Search");
        verifySearchResultsInTable(AllAlertsPage.tableCellCaseId, caseId, "Case ID");
    }

    @When("^Search Alert by source, status and description \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchAlertBySourceAndStatusAndDescription(String createdBetween, String alertSource,
            String activeInactive, String alertStatus, String alertDescription, String typeOrSubType)
            throws ParseException, InterruptedException {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        if (Element.IsDisplayed(AllAlertsPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllAlertsPage.plusButtonSupplementaryAttributes, "Supplementary Attributes expan button");
        }
        Element.enterText(AllAlertsPage.inputCreatedBetweenFrom, "Created Between From Date", createdBetween);
        Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", "A%");
        Element.select(AllAlertsPage.dropdownSource, "Alert Source", alertSource);
        Element.select(AllAlertsPage.dropdownTypeOrSubType, "Type_Or_Sub_Type", typeOrSubType);
        Element.select(AllAlertsPage.dropdownActiveStatus, "Active/Inactive Status", activeInactive);
        Element.select(AllAlertsPage.dropdownStatus, "AStatus", alertStatus);
        Element.enterText(AllAlertsPage.inputFilterDescription, "Description", alertDescription);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        WebDriverWait wait = new WebDriverWait(driver, (30));
        wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popupProcessing1));
    }

    @When("^Search five year old alert data$")
    public void searchFiveYearOldAlertData() {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        Element.enterText(AllAlertsPage.inputCreatedBetweenFrom, "Creation From Date", Get.GetFiveYearOldDate());
        Element.click(AllAlertsPage.buttonSearch, "Search");
    }

    public void filterByStatusAndVerify() {
        List<WebElement> alertTable = driver.findElements(AllAlertsPage.tableRowsAlertTable);
        int closedCount = 0;
        for (int i = 1; i <= alertTable.size(); i++) {
            String status = driver
                    .findElement(By.xpath("//table[@id='EIM_AlertsSearchResults_interactiveListTable']//tbody//tr[" + i
                            + "]/td[contains(@class,'STATUS_RESOURCE_KEY')]"))
                    .getText();
            if (status.equals("Closed")) {
                closedCount = closedCount + 1;
            }
        }
        Element.click(AllAlertsPage.buttonAlertStatusDropdown1, "Alerts Filter Box");
        Actions actions = new Actions(driver);
        WebElement closed = driver.findElement(AllAlertsPage.statusDropdownValueClosed);
        actions.moveToElement(closed).build().perform();
        closed.click();
        Allure.step("Closed Selected from the Status dropdown");
        int actualClosedCount = 0;
        for (int i = 1; i <= closedCount; i++) {
            String status = driver
                    .findElement(By.xpath("//table[@id='EIM_AlertsSearchResults_interactiveListTable']//tbody//tr[" + i
                            + "]/td[contains(@class,'STATUS_RESOURCE_KEY')]"))
                    .getText();
            if (status.contains("Closed")) {
                actualClosedCount = actualClosedCount + 1;
            }
        }
        if (closedCount == actualClosedCount) {
            Allure.step("Filter verified for status column and it is correct.Expected Count");
        } else {
            fail("Filter verified for status column and it is not correct.");
        }
    }

    @When("^Open Alert$")
    public void openAlert() {
        List<WebElement> consentStatus = Element.GetListOfAllElements(AllAlertsPage.tableCellConsentStatus);
        List<WebElement> alertId = Element.GetListOfAllElements(AllAlertsPage.tableCellAlertId1);
        Constants.alertId = Element.getText(AllAlertsPage.tableCellAlertId);
        try {
            List<WebElement> Lock = Element.GetListOfAllElements(AllAlertsPage.lockSymbol);
            int locksize = Lock.size();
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
                    e.printStackTrace();
                }
                if (val) {
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            if ((!status.contains("Consent")) && (!val)) {
                Constants.alertId = alertId.get(i).getText();
                driver.findElement(By.xpath("//*[@role='row'][\" + x + \" ]//a"));
                break;
            }
        }
    }

    @When("^Open Alert read only$")
    public void openAlertReadOnly() {
        Constants.alertId = Element.getText(AllAlertsPage.tableCellAlertId);
        Element.javaScriptClick(AllAlertsPage.tableCellAlertId, "Alert ID " + Constants.alertId);
    }

    @When("^Link Alert to new case$")
    public void linkAlertToNewCase() throws InterruptedException {
        if (Element.IsDisplayed(AllAlertsPage.buttonUnlink)) {
            unlinkAlertFromCase();
        }
        String actualStatus = Element.getText(AllAlertsPage.valAlertKeyActions).split(":")[0];
        if (actualStatus.equals("New")) {
            CreateAlertPageComponents a = new CreateAlertPageComponents();
            a.AssignAlert("AutomationUAT SupervisorUK");
            linkAlertToNewCase();
        } else if (actualStatus.equals("Triage")) {
            if (Element.IsDisplayed(AllAlertsPage.buttonLinkToNewCase)) {
                Element.click(AllAlertsPage.buttonLinkToNewCase, "Link alert(s) to a new case");
            } else if (Element.IsDisplayed(AllAlertsPage.buttonLinkAlertToNewCase)) {
                Element.click(AllAlertsPage.buttonLinkAlertToNewCase, "Link To New Case");
            }
            Element.enterText(AllAlertsPage.textAreaComment, "comments", "Test Comments");
            if (Element.IsDisplayed(AllAlertsPage.radioButtonGoToCaseDetails)) {
                Element.click(AllAlertsPage.radioButtonGoToCaseDetails, "Select Go to case details");
            }
            Element.click(AllAlertsPage.buttonSave, "save");
        } else if (actualStatus.equals("To Be Investigated")) {
            if (Element.IsDisplayed(AllAlertsPage.buttonLinkToNewCaseMass)) {
                Element.click(AllAlertsPage.buttonLinkToNewCaseMass, "Link alert(s) to a new case");
            } else if (Element.IsDisplayed(AllAlertsPage.buttonLinkAlertToNewCase)) {
                Element.click(AllAlertsPage.buttonLinkAlertToNewCase, "Link To New Case");
                Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action",
                        "CFG-20009 - Workflow action completed.");
            }
        }
        WebElement caseId = driver.findElement(By.xpath("//div[@class='cs-heading-navigation']/child::h1"));
        String text = caseId.getText().trim().split(":")[2].replaceAll("\\s", "");
        Constants.caseId = text;
    }

    @When("^Link Alert to new case mass$")
    public void linkAlertToNewCaseMass() throws InterruptedException {
        try {
            if (Element.IsDisplayed(AllAlertsPage.buttonLinkToNewCaseMass)) {
                Element.click(AllAlertsPage.buttonLinkToNewCaseMass, "Link alert(s) to a new case");
            } else if (Element.IsDisplayed(AllAlertsPage.buttonLinkToNewCase)) {
                Element.click(AllAlertsPage.buttonLinkToNewCase, "Link To New Case");
            }
            Element.enterText(AllAlertsPage.textAreaComment, "comments", "Test Comments");
            Element.click(AllAlertsPage.buttonSave, "save");
            CreateCasePageComponents.VerifyMandatoryFieldsAndCreateCase("Automation Case Name",
                    "Automation Case Description", "United Kingdom", "AML - Suspicious Activity",
                    "CFG-20009 - Workflow action completed.");
        } catch (Exception e) {
            // TODO: handle exception
        }
    }

    @When("^Link Alert to current case mass$")
    public void linkAlertToCurrentCaseMass() throws InterruptedException {
        Element.click(AllAlertsPage.buttonLinkToCurrentCaseMass, "Link alert(s) to a Current case");
        Element.enterText(AllAlertsPage.textAreaComment, "Comment", "Test");
        Element.click(AllAlertsPage.buttonSave, "Save");
    }

    @Then("^Validate linked Alerts from case$")
    public void validateLinkedAlertsFromCase() throws InterruptedException {
        Element.javaScriptClick(AllAlertsPage.imgButtonEntitiesDropdown1, "Entities");
        Element.click(AllAlertsPage.imgButtonCurrentAlerts, "Current Alerts tab");
        if (Element.IsDisplayed(AllAlertsPage.tableCellAlertId)) {
            String[] alerts = Constants.alertId.split(",");
            for (int i = 0; i < alerts.length; i++) {
                Element.enterText(AllCasesPage.inputFilterAlertId, "Alert Id Filter box", alerts[i]);
                Element.waitFor(4000);
                String linkedalertId = Element.getText(AllAlertsPage.tableCellAlertId);
                if (alerts[i].equals(linkedalertId)) {
                    Allure.step("Alert " + linkedalertId + " is linked to the current case");
                } else {
                    fail("Alert " + linkedalertId + " is not linked to the current case");
                }
            }
        } else {
            fail("Related/Linked alerts not shown to the user");
        }
    }

    @Then("^Unlink Alert from current Alert$")
    public void unlinkAlertFromCurrentAlert() throws InterruptedException {
        if (Element.IsDisplayed(AllAlertsPage.tableCellAlertId)) {
            Element.click(AllCasesPage.buttonLoadView, "Load View");
            Element.click(AllCasesPage.buttonResetToDefaultView, "Reset To View");
            String[] alerts = Constants.alertId.split(",");
            for (int i = 0; i < alerts.length; i++) {
                Element.enterText(AllCasesPage.inputFilterAlertId, "Alert Id Filter box", alerts[i]);
                while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
                    Element.waitFor(1000);
                }
                String unlinkedalertId = Element.getText(AllAlertsPage.tableCellAlertId);
                WebElement element = driver.findElement(By.xpath("//td[contains(@class,'unlink_IMG_SRC')]//a//img"));
                JavascriptExecutor executor = (JavascriptExecutor) driver;
                executor.executeScript("arguments[0].click();", element);
                Element.waitFor(16000);
                if (!Element.IsDisplayed(AllCasesPage.imgButtonUnlinkAlert)) {
                    if (alerts[i].equals(unlinkedalertId)) {
                        Allure.step("Alert " + unlinkedalertId + " is unlinked  from the current case");
                    }
                } else {
                    fail("Alert " + unlinkedalertId + " is not unlinked  from the current case");
                }
            }
        } else {
            fail("Alert not shown to the user");
        }
    }

    @When("^Link Alert to existing case mass$")
    public void linkAlertToExistingCaseMass() throws InterruptedException {
        Element.click(AllAlertsPage.buttonLinkToExistingCaseMass, "Link To Existing Case");
        Element.enterText(AllCasesPage.inputCaseId, "Case ID", "%C%");
        Element.click(AllCasesPage.searchButton, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        Element.scrolldown();
        Element.click(AllCasesPage.tableColumnSelectCase, "Select Case");
        Element.enterText(AllAlertsPage.textAreaComment, "comments", "Test Comments");
        Element.click(AllAlertsPage.radioButtonGoToCaseDetails, "Select Go to case details");
        Element.click(AllAlertsPage.buttonSave, "save");
    }

    @When("^Link Alert to existing case \"([^\\\"]*)\"$")
    public void linkAlertToExistingCase(String successMessage) throws InterruptedException {
        if (Element.IsDisplayed(AllAlertsPage.buttonUnlink)) {
            unlinkAlertFromCase();
        }
        String actualStatus = Element.getText(AllAlertsPage.tabAlertKeyActions).split(":")[0];
        if (actualStatus.equals("New")) {
            CreateAlertPageComponents a = new CreateAlertPageComponents();
            a.AssignAlert("AutomationUAT SupervisorUK");
        }
        Actions action = new Actions(driver);
        WebElement collapsibleBtn = AllAlertsPage.tabAlertKeyActions;
        action.moveToElement(collapsibleBtn).build().perform();
        Thread.sleep(1000);
        Element.click(AllAlertsPage.buttonLinkToExistingCase, "Link To Existing Case");
        Element.enterText(AllCasesPage.inputCaseId, "Case ID", "%C%");
        Element.click(AllCasesPage.searchButton, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        Element.scrolldown();
        Element.click(AllCasesPage.tableColumnSelectCase, "Select Case");
        Element.enterText(AllAlertsPage.textAreaComment, "comments", "Test Comments");
        Element.click(AllAlertsPage.radioButtonGoToCaseDetails, "Select Go to case details");
        Element.click(AllAlertsPage.buttonSave, "save");
        Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action", successMessage);
    }

    @When("^Link my Alert to existing case \"([^\\\"]*)\"$")
    public void linkMyAlertsToExistingCase(String caseId) throws IOException, ParseException, Throwable {
        List<WebElement> myalerts = Element.GetListOfAllElements(AllAlertsPage.tableCellStatus);
        List<WebElement> checkbox = Element.GetListOfAllElements(AllAlertsPage.tableCellCheckbox);
        List<WebElement> alertId = Element.GetListOfAllElements(AllAlertsPage.tableCellAlertId1);
        List<WebElement> consentStatus = Element.GetListOfAllElements(AllAlertsPage.tableCellConsentStatus);
        List<WebElement> Lock = Element.GetListOfAllElements(AllAlertsPage.lockSymbol);
        int locksize = Lock.size();
        boolean val = false;
        WebElement newEle;
        int x;
        Element.scrolldown();
        for (int j = 0; j < myalerts.size(); j++) {
            String statusMyAlerts = myalerts.get(j).getText();
            if ((statusMyAlerts.equals("To Be Investigated")) || (statusMyAlerts.equals("Triage"))) {
                Constants.alertId = alertId.get(j).getText();
                x = j + 1;
                String status = consentStatus.get(j).getText();
                try {
                    try {
                        newEle = driver.findElement(By.xpath("(//*[@class=' ROW_LOCK'])[" + x + "]/img"));
                        val = newEle.isDisplayed();
                    } catch (Exception e) {
                        val = false;
                    }
                    if (val) {
                        System.out.println("Ispresent");
                    }
                } catch (Exception e) {
                }
                System.out.println("Stat:" + status);
                if ((!status.equals("Consent - Pre Event")) && (!status.equals("Consent")) && (!val)) {
                    Element.javaScriptClickWebElement(checkbox.get(j), "Check box of alert " + Constants.alertId);
                    break;
                }
            }
        }
        Element.click(AllAlertsPage.buttonLinkToExistingCaseMass, "Link alert(s) to an existing case");
        if (caseId.startsWith("CaseID")) {
            Constants.caseId = caseId;
            Constants.caseDetails = true;
            JsonHandling.readJSON();
            Element.enterText(AllCasesPage.inputCaseId, "Case ID", Constants.getCaseId());
        } else if (!caseId.equals(" ")) {
            Element.enterText(AllCasesPage.inputCaseId, "Case ID", caseId);
        }
        Element.click(AllCasesPage.searchButton, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        String caseId = Element.getText(AllCasesPage.tableColumnSelectCase).split(":")[1];
        Element.click(AllCasesPage.tableColumnSelectCase, "Select Case " + caseId);
        Element.enterText(AllAlertsPage.textAreaComment, "comments", "Test Comments");
        Element.click(AllAlertsPage.buttonSave, "save");
    }

    @When("^Link my Alerts to existing case consent \"([^\"]*)\"$")
    public void linkMyAlertsToExistingCaseConsent(String caseId) throws Throwable {
        if (Element.IsDisplayed(AllAlertsPage.buttonUnlink)) {
            unlinkAlertFromCase();
        }
        WebDriverWait wait = new WebDriverWait(driver, (60));
        wait.until(ExpectedConditions.elementToBeClickable(AllAlertsPage.buttonLinkToExistingCase));
        Element.click(AllAlertsPage.buttonLinkToExistingCase, "Link alert to an existing case");
        Element.enterText(AllCasesPage.inputCaseId, "Case ID", caseId);
        Element.click(AllCasesPage.searchButton, "Search");
        wait.until(ExpectedConditions.visibilityOfAllElementsLocatedBy(AllCasesPage.tableColumnSelectCase1));
        String caseId = Element.getText(AllCasesPage.tableColumnSelectCase).split(":")[1];
        Constants.caseId = caseId;
        Element.click(AllCasesPage.tableColumnSelectCase, "Select Case " + caseId);
        Element.enterText(AllAlertsPage.textAreaComment, "comments", "Test Comments");
        Element.click(AllAlertsPage.buttonSave, "save");
    }

    @When("^Link Alert to current case \"([^\\\"]*)\"$")
    public void linkAlertToCurrentCase(String successMessage) throws InterruptedException {
        if (Element.IsDisplayed(AllAlertsPage.buttonUnlink)) {
            unlinkAlertFromCase();
        }
        String actualStatus = Element.getText(AllAlertsPage.tabAlertKeyActions).split(":")[0];
        if (actualStatus.equals("New")) {
            CreateAlertPageComponents a = new CreateAlertPageComponents();
            a.AssignAlert("AutomationUAT SupervisorUK");
        }
        Actions action = new Actions(driver);
        WebElement collapsibleBtn = AllAlertsPage.tabAlertKeyActions;
        action.moveToElement(collapsibleBtn).build().perform();
        Element.waitFor(1000);
        Element.click(AllAlertsPage.buttonLinkToCurrentCase, "Link To Current Case");
        Element.enterText(AllAlertsPage.textAreaComment, "comments", "Test Comments");
        Element.click(AllAlertsPage.radioButtonGoToCaseDetails, "Select Go to case details");
        Element.click(AllAlertsPage.buttonSave, "save");
        Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action", successMessage);
    }

    @When("^Link my Alert to current case$")
    public void linkMyAlertToCurrentCase() throws InterruptedException {
        List<WebElement> myalerts = Element.GetListOfAllElements(AllAlertsPage.tableCellStatus);
        List<WebElement> checkbox = Element.GetListOfAllElements(AllAlertsPage.tableCellCheckbox);
        List<WebElement> alertId = Element.GetListOfAllElements(AllAlertsPage.tableCellAlertId1);
        List<WebElement> consentStatus = Element.GetListOfAllElements(AllAlertsPage.tableCellConsentStatus);
        boolean val = false;
        WebElement newEle;
        int x;
        Element.scrolldown();
        Constants.alertId = "";
        for (int j = 0; j < myalerts.size(); j++) {
            x = j + 1;
            String status = consentStatus.get(j).getText();
            try {
                try {
                    newEle = driver.findElement(By.xpath("(//*[@class=' ROW_LOCK'])[" + x + "]/img"));
                    val = newEle.isDisplayed();
                } catch (Exception e) {
                    val = false;
                }
                if (val) {
                }
            } catch (Exception e) {
            }
            System.out.println("Stat:" + status);
            if ((!status.equals("Consent - Pre Event")) && (!status.equals("Consent")) && (!val)) {
                Constants.alertId = alertId.get(j).getText();
                Element.javaScriptClickWebElement(checkbox.get(j), "Check box of alert " + Constants.alertId);
                break;
            }
        }
        Element.click(AllAlertsPage.buttonLinkToCurrentCaseMass, "Link selected alert(s) to the current case");
        Element.enterText(AllAlertsPage.textAreaComment, "comments", "Test Comments");
        Element.click(AllAlertsPage.buttonSave, "save");
        if (Element.IsDisplayed(AllAlertsPage.imgButtonCurrentAlerts)) {
            Element.click(AllAlertsPage.imgButtonCurrentAlerts, "Open Current Alerts tabt");
        }
        Element.enterText(AllCasesPage.inputFilterAlertId, "Alert ID", Constants.alertId);
        Element.waitFor(2000);
        Element.verifyText(AllAlertsPage.tableCellAlertId, "Alert ID", Constants.alertId);
    }

    @When("^Link related Alert to current case$")
    public void linkRelatedAlertToCurrentCase() throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.click(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllAlertsPage.listDropdownRelatedAlerts, "Related Alerts");
        Element.waitForProcessingPopup();
        Actions actions = new Actions(driver);
        actions.sendKeys(Keys.ESCAPE);
        actions.build().perform();
        Element.waitFor(2000);
        List<WebElement> myalerts = Element.GetListOfAllElements(AllAlertsPage.tableCellStatus);
        List<WebElement> checkbox = Element.GetListOfAllElements(AllAlertsPage.tableCellCheckbox);
        List<WebElement> alertId = Element.GetListOfAllElements(AllAlertsPage.tableCellRelatedAlertsAlertId);
        for (int i = 0; i < myalerts.size(); i++) {
            String status = myalerts.get(i).getText();
            if (status.equals("Triage") || status.equals("To Be Investigated") || status.equals("New")) {
                Constants.alertId = alertId.get(i).getText();
                Element.javaScriptClickWebElement(checkbox.get(i), "Check box of alert " + Constants.alertId);
                break;
            }
        }
        Element.waitFor(3000);
        Element.click(AllAlertsPage.buttonLinkToCurrentCaseMass, "Link selected alert(s) to the current case");
        Element.enterText(AllAlertsPage.textAreaComment, "comments", "Test Comments");
        Element.click(AllAlertsPage.buttonSave, "save");
        if (Element.IsDisplayed(AllAlertsPage.imgButtonCurrentAlerts)) {
            Element.click(AllAlertsPage.imgButtonCurrentAlerts, "Open Current Alerts tab");
        }
        Element.waitFor(3000);
        Element.enterText(AllCasesPage.inputFilterAlertId, "Alert ID", Constants.alertId);
        Element.waitFor(4000);
        Element.verifyText(AllAlertsPage.tableCellAlertId, "Alert ID", Constants.alertId);
    }

    @When("^Unlink Alert from case$")
    public void unlinkAlertFromCase() throws InterruptedException {
        if (Element.IsDisplayed(AllAlertsPage.buttonUnlink)) {
            Element.javaScriptClick(AllAlertsPage.buttonUnlink, "unlink button");
            Element.enterText(AllAlertsPage.textAreaComment, "Comments", "unlinking if it is linked to the case");
            Element.click(AllAlertsPage.buttonSave, "Save Button");
        } else {
            linkAlertToNewCase();
            Element.click(HomePage.buttonBack, "Back");
            unlinkAlertFromCase();
        }
    }

    @When("^unlink Alert from case1$")
    public void unlinkAlertFromCase1() throws InterruptedException {
        linkAlertToNewCaseMass();
        Element.click(HomePage.buttonBack, "Back");
        unlinkAlertFromCase();
    }

    @Then("^Link customer to Alert \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkCustomerToAlert(String customerId, String successMessage) throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.javaScriptClick(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK") || Constants.currentUserRole.equals("CBL2")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("HRCM") || Constants.currentUserRole.equals("") || Constants.currentUserRole.equals("l2invconsents") || Constants.currentUserRole.equals("l2cbplusl2consents")) {
            Element.click(AllAlertsPage.imgButtonLinkCustomerToAlert, "Link Customer To Alert");
            Element.enterText(CustomersPage.inputCustomerId, "Customer ID", customerId);
            Element.click(CustomersPage.buttonSearch, "Search");
            Element.click(CustomersPage.tableCellSelectCustomer, "Customer Name");
            Element.verifyTextContains(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
            Element.enterText(AllAlertsPage.inputCustomerIdFilterBox, "Customer ID", customerId);
            Element.waitForProcessingPopup();
        } else {
            if (!Element.IsDisplayed(AllAlertsPage.imgButtonLinkCustomerToAlert)) {
                Allure.step("Link icon is not shown");
            } else {
                fail("Link icon is shown");
            }
        }
    }

    @Then("^Link customer to alert other user \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkCustomerToAlertOtherUser(String customerId, String successMessage) throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.click(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllAlertsPage.listDropdownCustomers, "Customers");
        if (Constants.currentUserRole.equals("TeamManagerUK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("")) {
            Element.click(AllAlertsPage.imgButtonLinkCustomerToAlert, "Link Customer To Alert");
            Element.enterText(CustomersPage.inputCustomerId, "Customer ID", customerId);
            Element.click(CustomersPage.buttonSearch, "Search");
            Element.click(CustomersPage.tableCellSelectCustomer, "Customer Name");
            Element.verifyTextContains(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
            Element.enterText(AllAlertsPage.inputCustomerIdFilterBox, "Customer ID", customerId);
            Element.waitForProcessingPopup();
            Element.verifyText(CustomersPage.tableCellCustomerId, "Customer ID", customerId);
        } else {
            if (!Element.IsDisplayed(AllAlertsPage.imgButtonLinkCustomerToAlert)) {
                Allure.step("Link icon is not shown");
            } else {
                fail("Link icon is shown");
            }
        }
    }

    @Then("^Link customer to Alert via tree view \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkCustomerToAlertViaTreeView(String customerId, String successMessage) throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.click(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllAlertsPage.listDropdownCustomers, "Customers");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(AllAlertsPage.imgButtonLinkCustomerTreeView, "Link Customer To Alert via Tree view");
            Element.enterText(CustomersPage.inputCustomerId, "Customer ID", customerId);
            Element.click(CustomersPage.buttonSearch, "Search");
            Element.click(CustomersPage.tableCellSelectCustomer, "Customer Name");
            Element.verifyTextContains(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
            Element.enterText(AllAlertsPage.inputCustomerIdFilterBox, "Customer ID", customerId);
            Element.waitFor(4000);
            Element.verifyText(CustomersPage.tableCellCustomerId, "Customer ID", customerId);
        } else {
            if (Element.IsDisplayed(AllAlertsPage.imgButtonLinkCustomerTreeViewDisabled)) {
                Allure.step("Link icon is disabled");
            } else {
                fail("Link icon is not disabled");
            }
        }
    }

    @Then("^Link customer to Alert via tree view other user$")
    public void linkCustomerToAlertViaTreeViewOtherUser() throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.click(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllAlertsPage.listDropdownCustomers, "Customers");
        {
            if (Element.IsDisplayed(AllAlertsPage.imgButtonLinkCustomerTreeViewDisabled)) {
                Allure.step("Link icon is disabled");
            } else {
                fail("Link icon is not disabled");
            }
        }
    }

    @Then("^Make customer a main customer$")
    public void makeCustomerAMainCustomer() throws InterruptedException {
        Element.waitFor(3000);
        Element.click(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllAlertsPage.listDropdownCustomers, "Customers");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            if (Element.IsDisplayed(AllAlertsPage.tableCellMakeMainCustomer)) {
                String main = Element.getText(AllAlertsPage.tableCellMakeMainCustomer);
                if (main.equals("Make Main") && !main.equals("Yes")) {
                    Element.click(AllAlertsPage.tableCellMakeMainCustomer, "Make Main");
                } else {
                    Allure.step("Customer Already Main customer for this alert");
                }
            } else {
                Allure.step("Customer Already Main customer for this alert");
            }
        } else {
            if (!Element.IsDisplayed(AllAlertsPage.tableCellMakeMainCustomer)) {
                Allure.step("Make Main hyperlink is not shown or disabled");
            } else {
                fail("Make Main hyperlink is shown or enabled");
            }
        }
    }

    @Then("^Make customer a main customer other user$")
    public void makeCustomerAMainCustomerOtherUser() throws InterruptedException {
        Element.javaScriptClick(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.javaScriptClick(AllAlertsPage.listDropdownCustomers, "Customers");
        {
            if (!Element.IsDisplayed(AllAlertsPage.tableCellMakeMainCustomer)) {
                Allure.step("Make Main hyperlink is not shown or disabled");
            } else {
                fail("Make Main hyperlink is shown or enabled");
            }
        }
    }

    @Then("^Make employee a main customer \"([^\\\"]*)\"$")
    public void makeEmployeeAMainCustomer(String successMessage) throws InterruptedException {
        Element.click(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllAlertsPage.listDropdownEmployees, "Employees");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            String main = Element.getText(AllAlertsPage.tableCellMakeMainEmployee);
            String mainFlag = Element.getText(AllAlertsPage.table_cell_MainEmployee_Flag);
            if (main.equals("Make Main") && !mainFlag.equals("Yes")) {
                Element.click(AllAlertsPage.tableCellMakeMainEmployee, "Make Main");
            } else {
                Allure.step("Employee Already Main Employee for this alert");
            }
            Element.verifyTextContains(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
        } else {
            if (!Element.IsDisplayed(AllAlertsPage.tableCellMakeMainCustomer)) {
                Allure.step("Make Main hyperlink is not shown or disabled for \"+Constants.CurrentUserRole");
            } else {
                fail("Make Main hyperlink is shown or enabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Make employee a main customer other user$")
    public void makeEmployeeAMainCustomerOtherUser() throws InterruptedException {
        Element.click(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllAlertsPage.listDropdownEmployees, "Employees");
        {
            if (!Element.IsDisplayed(AllAlertsPage.tableCellMakeMainCustomer)) {
                Allure.step("Make Main hyperlink is not shown or disabled for \"+Constants.CurrentUserRole");
            } else {
                fail("Make Main hyperlink is shown or enabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @When("^Verify linked customer from Alert$")
    public void verifyLinkedCustomerFromAlert() {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.click(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllAlertsPage.listDropdownCustomers, "Customers");
        String[] customers = Constants.Customers.split(",");
        for (int i = 0; i < customers.length; i++) {
            Element.enterText(AllAlertsPage.inputCustomerIdFilterBox, "Customer ID", customers[i]);
            WebDriverWait wait = new WebDriverWait(driver, (30));
            wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popupProcessing1));
            Element.verifyText(CustomersPage.tableCellCustomerId, "Customer ID", customers[i]);
        }
    }

    @Then("^Unlink customer from Alert \"([^\\\"]*)\"$")
    public void unlinkCustomerFromAlert(String customerId) throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.click(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllAlertsPage.listDropdownCustomers, "Customers");
        Element.waitForProcessingPopup();
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.enterText(AllAlertsPage.inputCustomerIdFilterBox, "Customer ID", customerId);
            Element.waitForProcessingPopup();
            Element.verifyText(CustomersPage.tableCellCustomerId, "Customer ID", customerId);
            WebElement element = driver.findElement(By.xpath("//td[contains(@class,'unlink_IMG_SRC')]/a"));
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].click();", element);
            Thread.sleep(5000);
        } else {
            if (Element.IsDisplayed(AllAlertsPage.imgButtonUnlinkDisabled)) {
                Allure.step("unlink icon is not shown or disabled for \"+Constants.CurrentUserRole");
            } else {
                fail("unlink icon is shown or enabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Unlink customer from Alert other user$")
    public void unlinkCustomerFromAlertOtherUser() throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.click(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllAlertsPage.listDropdownCustomers, "Customers");
        Element.waitForProcessingPopup();
        {
            if (Element.IsDisplayed(AllAlertsPage.imgButtonUnlinkDisabled)) {
                Allure.step("unlink icon is not shown or disabled for \"+Constants.CurrentUserRole");
            } else {
                fail("unlink icon is shown or enabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Link employee to Alert \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkEmployeeToAlert(String employeeId, String successMessage) throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.javaScriptClick(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        driver.findElement(By.xpath("//*[@id='LBG_EIM_AlertEmployeestab']"));
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(AllAlertsPage.imgButtonLinkEmployeesToAlert, "Link Employee To Alert");
            Element.enterText(EmployeesPage.inputEmployeeId, "Employee ID", employeeId);
            Element.click(EmployeesPage.buttonSearch, "Search");
            Element.click(EmployeesPage.tableSelectEmployee, "Employee Name");
            Element.verifyTextContains(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
            Element.enterText(AllAlertsPage.inputEmplopyeeIdFilterBox, "Customer ID", employeeId);
            Element.verifyText(AllAlertsPage.tableCellEmployeeId, "Employee ID", employeeId);
        } else {
            if (!Element.IsDisplayed(AllAlertsPage.imgButtonLinkEmployeesToAlert)) {
                Allure.step("Link icon is disabled/not shown for \"+Constants.CurrentUserRole");
            } else {
                fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Link employee to Alert other user$")
    public void linkEmployeeToAlertOtherUser() throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.click(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllAlertsPage.listDropdownEmployees, "Employees");
        Element.waitForProcessingPopup();
        {
            if (!Element.IsDisplayed(AllAlertsPage.imgButtonLinkEmployeesToAlert)) {
                Allure.step("Link icon is disabled/not shown for \"+Constants.CurrentUserRole");
            } else {
                fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Unlink employee from Alert \"([^\\\"]*)\"$")
    public void unlinkEmployeeFromAlert(String employeeId) throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.click(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        driver.findElement(By.xpath("//*[@id='LBG_EIM_AlertEmployeestab']"));
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.enterText(AllAlertsPage.inputEmplopyeeIdFilterBox, "Employee ID", employeeId);
            Element.waitFor(2000);
            Element.verifyText(AllAlertsPage.tableCellEmployeeId, "Employee ID", employeeId);
            Element.javaScriptClick(AllAlertsPage.imgButtonUnlink, "unlink");
            if (!Element.IsDisplayed(AllAlertsPage.tableCellEmployeeId)) {
                Allure.step("Employee " + employeeId + "successfully unlinked from the alert");
            } else {
                fail("Employee " + employeeId + "not successfully unlinked from the alert");
            }
        } else {
            if (Element.IsDisplayed(AllAlertsPage.imgButtonUnlinkDisabled)) {
                Allure.step("unlink icon is disabled/not shown");
            } else {
                fail("unlink icon is not disabled");
            }
        }
    }

    @Then("^Unlink employee from Alert other user$")
    public void unlinkEmployeeFromAlertOtherUser() throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.javaScriptClick(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllAlertsPage.listDropdownEmployees, "Employees");
        {
            if (!Element.IsDisplayed(AllAlertsPage.imgButtonLinkEmployeesToAlert)) {
                Allure.step("unlink icon is disabled/not shown");
            } else {
                fail("unlink icon is not disabled");
            }
        }
    }

    @Then("^Link account to Alert \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkAccountToAlert(String accountNumber, String successMessage) throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.javaScriptClick(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.javaScriptClick(AllCasesPage.linkAccounts, "Accounts");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("HRCM")) {
            Element.click(AllAlertsPage.imgButtonLinkAccountToAlert, "Link Account To Alert");
            Element.enterText(AccountsPage.inputAccountNumber, "Account Number", accountNumber);
            Element.click(CustomersPage.buttonSearch, "Search");
            Element.waitForProcessingPopup();
            Element.click(AccountsPage.tableCellAccountId1, "Account Number");
            Element.verifyTextContains(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
            Element.enterText(AllAlertsPage.inputAccountFilterBox, "Account Number", accountNumber);
            while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
                Element.waitFor(1000);
            }
        } else {
            if (!Element.IsDisplayed(AllAlertsPage.imgButtonLinkAccountToAlert)) {
                Allure.step("\"Link icon is not shown");
            } else {
                fail("Link icon is shown");
            }
        }
    }

    @Then("^Link account to Alert other user \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkAccountToAlertOtherUser(String accountNumber, String successMessage) throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.click(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllAlertsPage.listDropdownAccounts, "Accounts");
        {
            if (!Element.IsDisplayed(AllAlertsPage.imgButtonLinkAccountToAlert)) {
                Allure.step("\"Link icon is not shown");
            } else {
                fail("Link icon is shown");
            }
        }
    }

    @Then("^Link transaction to Alert \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkTransactionToAlert(String transactionId, String successMessage) throws InterruptedException {
        Element.javaScriptClick(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllAlertsPage.listDropdownTransactions, "Transactions");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.click(AllAlertsPage.imgButtonLinkTransactionToAlert, "Link Transaction to the Alert");
            Element.click(TransactionsPage.buttonClear, "Clear");
            Element.enterText(TransactionsPage.inputTransactionId, "Transaction ID", transactionId);
            Element.click(TransactionsPage.buttonSearch, "Search");
            WebDriverWait wait = new WebDriverWait(driver, (30));
            wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popupProcessing1));
            Element.javaScriptClick(TransactionsPage.checkboxTransaction, "Select Transaction");
            Element.click(TransactionsPage.imgButtonLinkToCurrentAlert, "Link to current Alert");
            Element.verifyText(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
        } else {
            if (!Element.IsDisplayed(AllAlertsPage.imgButtonLinkTransactionToAlert)) {
                Allure.step("Link icon is not shown");
            } else {
                fail("Link icon is shown");
            }
        }
    }

    @Then("^Link transaction to Alert other user$")
    public void linkTransactionToAlertOtherUser() throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.click(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllAlertsPage.listDropdownTransactions, "Transactions");
        {
            if (!Element.IsDisplayed(AllAlertsPage.imgButtonLinkTransactionToAlert)) {
                Allure.step("Link icon is not shown");
            } else {
                fail("Link icon is shown");
            }
        }
    }

    @Then("^Link transaction to Alert other user summary screen$")
    public void linkTransactionToAlertOtherUserSummaryScreen() throws InterruptedException {
        WebElement we = AccountsPage.mouseoverLinkingSingleCaseOrAlert;
        WebElement we1 = AccountsPage.disableLinkToNewAlert;
        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        Thread.sleep(5000);
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
        Thread.sleep(5000);
        if (Constants.currentUserRole.equals("SupervisorUK")) {
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
            Thread.sleep(5000);
            Element.enterText(CreateAlertPage.textAreaAlertDescription, "Type Alert Description",
                    "Alert_Description");
            Element.click(CreateAlertPage.buttonContinue, "Click Continue Button");
            Element.enterText(CreateAlertPage.inputReportingSortCode2, "Enter Reporting Sort code", "111111");
            Element.click(CreateAlertPage.buttonSave, "Click Save");
            Element.verifyText(CreateAlertPage.labelSuccess, "Verify Alert creation",
                    "CFG-20009 - Workflow action completed.");
        } else {
            if (Element.IsEnabled(AccountsPage.disableLinkToNewAlert)) {
                Allure.step("Link icon is disabled shown for \"+Constants.CurrentUserRole");
            } else {
                fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Unlink transaction from Alert \"([^\\\"]*)\"$")
    public void unlinkTransactionFromAlert(String transactionId) {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.javaScriptClick(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllAlertsPage.listDropdownTransactions, "Transactions");
        Element.waitForProcessingPopup();
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.enterText(AllAlertsPage.inputTransactionFilterBox, "Transaction ID", transactionId);
            Element.waitFor(4000);
            Element.verifyText(TransactionsPage.tableCellTransactionId, "Transaction ID", transactionId);
            Element.click(AllAlertsPage.imgButtonUnlink, "unlink");
        }
    }

    @Then("^Unlink Transaction from Alert other user$")
    public void unlinkTransactionFromAlertOtherUser() throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.javaScriptClick(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.javaScriptClick(AllAlertsPage.listDropdownTransactions, "Transactions");
        Element.waitForProcessingPopup();
        {
            if (!Element.IsDisplayed(AllAlertsPage.imgButtonLinkTransactionToAlert)) {
                Allure.step("unlink icon is not shown or disabled for \"+Constants.CurrentUserRole");
            } else {
                fail("unlink icon is shown or enabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @When("^Verify linked account from Alert$")
    public void verifyLinkedAccountFromAlert() throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.javaScriptClick(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllAlertsPage.listDropdownAccounts1, "Accounts");
        String[] accounts = Constants.accounts.split("\\|");
        for (int i = 0; i < accounts.length; i++) {
            Element.enterText(AllAlertsPage.inputAccountFilterBox, "Account ID", accounts[i]);
            while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
                Element.waitFor(1000);
            }
            Element.verifyText(AccountsPage.tableCellAccountId1, "Account ID", accounts[i]);
        }
    }

    @When("^Verify linked transaction from Alert$")
    public void verifyLinkedTransactionFromAlert() {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.click(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.javaScriptClick(AllAlertsPage.listDropdownTransactions, "Transactions");
        String[] transactions = Constants.transactions.split("\\|");
        for (int i = 0; i < transactions.length; i++) {
            Element.enterText(AllAlertsPage.inputTransactionFilterBox, "Transaction ID", transactions[i]);
            Element.waitFor(4000);
            Element.verifyText(TransactionsPage.tableCellTransactionId, "Transaction ID", transactions[i]);
        }
    }

    @Then("^Unlink account from Alert other user$")
    public void unlinkAccountFromAlertOtherUser() throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.javaScriptClick(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.javaScriptClick(AllAlertsPage.listDropdownAccounts1, "Accounts");
        Element.waitForProcessingPopup();
        {
            if (!Element.IsDisplayed(AllAlertsPage.imgButtonLinkAccountToAlert)) {
                Allure.step("unlink icon is not shown or disabled for \"+Constants.CurrentUserRole");
            } else {
                fail("unlink icon is shown or enabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Link associated party to Alert \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkAssociatedPartyToAlert(String associatedPartyFirstName, String associatedPartyLastName,
            String successMessage) throws InterruptedException, IOException, ParseException, Throwable {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.javaScriptClick(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AssociatedPartiesPage.tabAssociatedParty, "Other Associated Parties");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK") || Constants.currentUserRole.equals("CBL2") || Constants.currentUserRole.contains("l2invconsents")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("HRCM")
                || Constants.currentUserRole.equals("l2invconsents") || Constants.currentUserRole.equals("")) {
            Element.javaScriptClick(AllAlertsPage.imgButtonLinkAssociatedPartyToAlert, "Link Associated Party");
            if (!associatedPartyFirstName.equals("") || !associatedPartyLastName.equals("")) {
                String associatedPartyName = associatedPartyFirstName + " " + associatedPartyLastName;
                Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Associated Party Name",
                        associatedPartyName);
            } else {
                Constants.apDetails = true;
                JsonHandling.readJSON();
                String associatedPartyName = Constants.getAssociatedPartyFirstName() + " "
                        + Constants.getAssociatedPartyLastName();
                Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Associated Party Name",
                        associatedPartyName);
            }
            Element.click(AssociatedPartiesPage.buttonSearch, "Search");
            Element.click(AssociatedPartiesPage.tableCellName, "Associated Party Name");
            Element.verifyTextContains(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
        } else {
            if (Element.IsDisplayed(AllAlertsPage.imgButtonLinkDisabled)) {
                Allure.step("Link icon is disabled shown for " + Constants.currentUserRole);
            } else {
                fail("Link icon is not disabled for " + Constants.currentUserRole);
            }
        }
    }

    @Then("^Link associated party to Alert other user$")
    public void linkAssociatedPartyToAlertOtherUser() throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.click(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllAlertsPage.listDropdownOtherAssociatedParties, "Other Associated Parties");
        Element.waitForProcessingPopup();
        {
            if (Element.IsDisplayed(AllAlertsPage.imgButtonLinkDisabled)) {
                Allure.step("Link icon is disabled shown for \"+Constants.CurrentUserRole");
            } else {
                fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Link associated party to Alert other user summary view$")
    public void linkAssociatedPartyToAlertOtherUserSummaryView() throws InterruptedException {
        WebElement we = AccountsPage.mouseoverLinkingSingleCaseOrAlert;
        WebElement we1 = AccountsPage.disableLinkToNewAlert;
        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
        Thread.sleep(5000);
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
        Thread.sleep(5000);
        if (Constants.currentUserRole.equals("SupervisorUK")) {
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
            Thread.sleep(5000);
            Element.enterText(CreateAlertPage.textAreaAlertDescription, "Type Alert Description",
                    "Alert_Description");
            Element.click(CreateAlertPage.buttonContinue, "Click Continue Button");
            Element.enterText(CreateAlertPage.inputReportingSortCode2, "Enter Reporting Sort code", "111111");
            Element.click(CreateAlertPage.buttonSave, "Click Save");
            Element.verifyText(CreateAlertPage.labelSuccess, "Verify Alert creation",
                    "CFG-20009 - Workflow action completed.");
        } else {
            if (Element.IsEnabled(AccountsPage.disableLinkToNewAlert)) {
                Allure.step("Link icon is disabled shown for \"+Constants.CurrentUserRole");

            } else {
                fail("Link icon is not disabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @When("^Link associated party to Alert tree view \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\"$")
    public void linkAssociatedPartyToAlertTreeView(String associatedPartyFirstName, String associatedPartyLastName,
            String successMessage) throws InterruptedException, IOException, ParseException, Throwable {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.click(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllAlertsPage.listDropdownOtherAssociatedParties, "Other Associated Parties");
        Element.click(AllAlertsPage.imgButtonLinkAssociatedPartyTreeView, "Link Associated Party");
        Constants.apDetails = true;
        JsonHandling.readJSON();
        String associatedPartyName = null;
        if (associatedPartyFirstName.equals("")) {
            associatedPartyName = Constants.getAssociatedPartyFirstName() + " "
                    + Constants.getAssociatedPartyLastName();
        } else {
            associatedPartyName = associatedPartyFirstName + " "
                + associatedPartyLastName;
        }
        Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Associated Party Name",
                associatedPartyName);
        Element.click(AssociatedPartiesPage.buttonSearch, "Search");
        Element.click(AssociatedPartiesPage.tableCellName, "Associated Party Name");
        Element.verifyTextContains(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
        Element.enterText(AllAlertsPage.inputAssociatedPartyNameFilterBox, "Associated Party Name",
                associatedPartyName);
        Element.waitForProcessingPopup();
        Element.verifyText(AssociatedPartiesPage.tableCellName, "Associated Party Name", associatedPartyName);
    }

    @When("^Verify linked associated party from Alert$")
    public void verifyLinkedAssociatedPartyFromAlert() throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.javaScriptClick(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllAlertsPage.listDropdownOtherAssociatedParties, "Other Associated Parties");
        String[] parties = Constants.AssociatedPartyName.split(",");
        for (int i = 0; i < parties.length; i++) {
            Element.enterText(AllAlertsPage.inputAssociatedPartyNameFilterBox, "Associated Party Name", parties[i]);
            while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
                Element.waitFor(1000);
            }
            Element.verifyText(AssociatedPartiesPage.tableCellName, "Associated Parties", parties[i]);
        }
    }

    @Then("^Close Alert$")
    public void closeAlert() throws InterruptedException {
        String status = Element.getText(AllAlertsPage.tabAlertKeyActions).split(":")[0];
        if (status.equals("Alert QA") || status.equals("Under Investigation")) {
            if (Constants.currentUserRole.equals("QualityCheckingUK") || Constants.currentUserRole.equals("InvestigatorL2UK")) {
                if (Element.IsDisplayed(AllAlertsPage.buttonClose)) {
                    Element.click(AllAlertsPage.buttonClose, "Close ");
                    Element.enterText(AllAlertsPage.textAreaComment, "Coomments", "Closing this to test the close ");
                    Element.select(AllAlertsPage.dropdownReason, "Reason", "Decision agreed following QA Review");
                    Element.click(AllAlertsPage.buttonSave, "Save Button");
                    Element.verifyTextContains(AllAlertsPage.tabAlertKeyActions, "Alert Status",
                            "Closed Non Suspicious");
                } else {
                    fail("Close button not shown to the user");
                }
            }
        } else {
            if (!Element.IsDisplayed(AllAlertsPage.buttonClose)) {
                Allure.step("Close button not shown to the user");
            } else {
                fail("Close button  shown to the user");
            }
        }
    }

    @Then("^Unlink associated party from Alert \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void unlinkAssociatedPartyFromAlert(String associatedPartyFirstName, String associatedPartyLastName)
            throws InterruptedException, IOException, ParseException, Throwable {
        Constants.apDetails = true;
        String associatedPartyName = null;
        if (associatedPartyFirstName.contains("%") || associatedPartyLastName.contains("%")) {
            Element.click(AllAlertsPage.imgButtonUnlink, "unlink");
        } else {
            if (associatedPartyFirstName.equals("") || associatedPartyLastName.equals("")) {
                associatedPartyName = Constants.getAssociatedPartyFirstName() + " "
                    + Constants.getAssociatedPartyLastName();
            } else {
                associatedPartyName = associatedPartyFirstName + " "
                    + associatedPartyLastName;
            }
            Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                    "Assemble and View Alert Information");
            Element.click(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
            Element.click(AllAlertsPage.listDropdownOtherAssociatedParties, "Other Associated Parties");
            Element.waitForProcessingPopup();
            if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                    || Constants.currentUserRole.equals("SupervisorUK")
                    || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
                List<WebElement> associatedparties = Element.GetListOfAllElements(AssociatedPartiesPage.tableCellName1);
                Element.enterText(AllAlertsPage.inputAssociatedPartyNameFilterBox, "Associated Party Name",
                        associatedPartyName);
                Element.waitForProcessingPopup();
                Element.verifyText(AssociatedPartiesPage.tableCellName, "Associated Party Name", associatedPartyName);
                Element.click(AllAlertsPage.imgButtonUnlink, "unlink");
                int oldcountofassociatedparties = associatedparties.size();
                int newcountofassociatedparties = 0;
                Element.waitForProcessingPopup();
                if (Element.IsDisplayed(AssociatedPartiesPage.tableCellName)) {
                    List<WebElement> newassociatedparties = Element
                            .GetListOfAllElements(AssociatedPartiesPage.tableCellName1);
                    newcountofassociatedparties = newassociatedparties.size();
                }
                if (newcountofassociatedparties < oldcountofassociatedparties) {
                    Allure.step(
                            "Associated Party " + associatedPartyName + " successfully unlinked from the alert");
                } else {
                    fail("Associated Party " + associatedPartyName + " not successfully unlinked from the alert");
                }
            } else {
                if (Element.IsDisplayed(AllAlertsPage.imgButtonUnlinkDisabled)) {
                    Allure.step("unlink icon is not shown or disabled for " + Constants.currentUserRole);
                } else {
                    fail("unlink icon is shown or enabled for  " + Constants.currentUserRole);
                }
            }
        }
    }

    @Then("^Unlink associated party from Alert other user$")
    public void unlinkAssociatedPartyFromAlertOtherUser() throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.javaScriptClick(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllAlertsPage.listDropdownOtherAssociatedParties, "Other Associated Parties");
        Element.waitForProcessingPopup();
        {
            if (Element.IsDisplayed(AllAlertsPage.imgButtonUnlinkDisabled)) {
                Allure.step("unlink icon is not shown or disabled for \"+Constants.CurrentUserRole");
            } else {
                fail("unlink icon is shown or enabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Reopen Alert$")
    public void reopenAlert() throws InterruptedException {
        if (Element.IsDisplayed(AllAlertsPage.linkToolbarAlertId)) {
            Element.click(AllAlertsPage.linkToolbarAlertId, "Link AlertID");
        }
        String status = Element.getText(AllAlertsPage.valAlertKeyActions).split(":")[0];
        if (status.equals("Closed Non Suspicious")) {
            if (Constants.currentUserRole.equals("FrontLineManagerUK")
                    || Constants.currentUserRole.equals("TeamManagerUK")) {
                if (Element.IsDisplayed(AllAlertsPage.buttonReopen)) {
                    Element.click(AllAlertsPage.buttonReopen, "Reopen ");
                    Element.enterText(AllAlertsPage.textAreaComment, "Comments",
                            "Reopening this to test the reopen feature");
                    Element.click(AllAlertsPage.buttonSave, "Save Button");
                    Element.verifyTextContains(AllAlertsPage.tabAlertKeyActions, "Alert Status", "Triage");
                } else {
                    fail("ReOpen button not shown to the user");
                }
            } else if (Constants.currentUserRole.equals("InvestigatorL1UK")
                    || Constants.currentUserRole.equals("InvestigatorL2UK")
                    || Constants.currentUserRole.equals("SupervisorUK")) {
                if (Element.IsDisplayed(AllAlertsPage.buttonReopen)) {
                    fail("ReOpen button shown to the user");
                } else {
                    Allure.step("ReOpen button not shown to the user");
                }
            }
        } else if (status.equals("Alert QA")) {
            if (Constants.currentUserRole.equals("QualityCheckingUK")) {
                if (Element.IsDisplayed(AllAlertsPage.buttonReopen)) {
                    Element.click(AllAlertsPage.buttonReopen, "Reopen ");
                    Element.enterText(AllAlertsPage.textAreaComment, "Comments",
                            "Reopening this to test the reopen feature");
                    Element.select(AllAlertsPage.dropdownReason, "Reason", "Received Information");
                    //
                    Element.click(AllAlertsPage.buttonSave, "Save Button");
                    Element.verifyTextContains(AllAlertsPage.tabAlertKeyActions, "Alert Status", "Triage");
                } else {
                    fail("ReOpen button not shown to the user");
                }
            } else if (Constants.currentUserRole.equals("FrontLineManagerUK")
                    || Constants.currentUserRole.equals("TeamManagerUK")) {
                if (Element.IsDisplayed(AllAlertsPage.buttonReopen)) {
                    fail("ReOpen button shown to the user");
                } else {
                    Allure.step("ReOpen button not shown to the user");
                }
            }
        } else {
            Element.click(AllAlertsPage.buttonReopen, "Reopen ");
            Element.enterText(AllAlertsPage.textAreaComment, "Comments", "Reopening this to test the reopen feature");
            Element.select(AllAlertsPage.dropdownReason, "Reason", "Received Information");
            //
            Element.click(AllAlertsPage.buttonSave, "Save Button");
        }
    }

    @When("^Move Alert to To Be Investigated state \"([^\\\"]*)\"$")
    public void moveAlertToToBeInvestigatedState(String successMessage) throws InterruptedException {
        Actions action = new Actions(driver);
        WebElement collapsibleBtn = AllAlertsPage.tabAlertKeyActions;
        action.moveToElement(collapsibleBtn).build().perform();
        Thread.sleep(1000);
        Element.click(AllAlertsPage.buttonToBeInvestigated, "To Be Investigated");
        Element.enterText(AllAlertsPage.textAreaComment, "comments", "Test Comments");
        Element.click(AllAlertsPage.buttonSave, "save");
        Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action", successMessage);
    }

    @When("^Verify Alert linked to case \"([^\\\"]*)\"$")
    public void verifyAlertLinkedToCase(String alertId) {
        Element.verifyText(AllAlertsPage.tableCellAlertId, "Verify Alert is present", alertId);
    }

    @Then("^Search Alert by case name \"([^\\\"]*)\"$")
    public void searchAlertByCaseName(String caseName) throws InterruptedException {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        if (Element.IsDisplayed(AllAlertsPage.plusButtonLinkedTo)) {
            Element.click(AllAlertsPage.plusButtonLinkedTo, "Plus button");
        }
        Element.enterText(AllAlertsPage.inputCaseName, "Case Name", caseName);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        List<WebElement> searchTableRows = driver.findElements(AllAlertsPage.tableCellCaseId1);
        boolean alertFound = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            List<WebElement> searchTableRows1 = driver.findElements(AllAlertsPage.tableCellCaseId1);
            String cusId = searchTableRows1.get(i).getText();
            searchTableRows1.get(i).click();
            Allure.step("Click Customer Name");
            String caseName = Element.getTextByValue(CreateCasePage.inputCaseName);
            if (caseName.equals(caseName)) {
            } else {
                alertFound = false;
            }
            Element.click(AllAlertsPage.buttonBack1, "Back");
            break;
        }
        if (alertFound == true) {
            Allure.step(
                    "Alerts marked against this \"+CRAFT_DB.getData(\"CaseName\")+ \" Case name successfully displayed to the user");
        } else {
            fail("Alerts marked against this \"+CRAFT_DB.getData(\"CaseName\")+ \" Case name not displayed to the user");
        }
    }

    @Then("^Edit Alert$")
    public void editAlert() {
        String date = Get.GetFutureDateOnly();
        if (Constants.alertId.contains("ASM")) {
            Element.click(AllAlertsPage.linkAlertManagement, "Alert Management");
            Element.enterText(AllAlertsPage.inputDueDate, "Due Date", date);
            Element.click(AllAlertsPage.buttonSaveAlertDetails, "Save");
            String editedDuedate = Element.getTextByValue(AllAlertsPage.inputDueDate);
            if (editedDuedate.equals(Get.GetFutureDate())) {
                Allure.step("Due date updated sucessfully");
            } else {
                fail("Due date not updated sucessfully");
            }
        } else {
            String description = "Testing Alert Discription Edit Functionality";
            String alertcategory = "Cash";
            String SubCategory = "Large cash deposit amount(s)";
            Element.enterText(AllAlertsPage.inputDueDate, "Due Date", date);
            Element.enterText(CreateAlertPage.textAreaAlertDescription, "Alert Description", description);
            Element.select(CreateAlertPage.dropdownAlertCategory, "Alert Category", alertcategory);
            Element.click(AllAlertsPage.buttonSaveAlertDetails, "Save");
            Element.select(CreateAlertPage.dropdownSubCategory, "Sub Category", SubCategory);
            String editedDuedate = Element.getTextByValue(AllAlertsPage.inputDueDate);
            String editedDiscription = Element.getText(CreateAlertPage.textAreaAlertDescription);
            String editedCategory = Element.getSelectedDropdownValue(CreateAlertPage.dropdownAlertCategory);
            if (editedDuedate.equals(date)) {
                Allure.step("Due date updated successfully");
            } else {
                fail("Due date not updated successfully");
            }
            if (editedDiscription.equals(description)) {
                Allure.step("Alert Discription updated successfully");
            } else {
                fail("Alert Discription not updated successfully");
            }
            if (editedCategory.equals(alertcategory)) {
                Allure.step("Alert Category updated successfully");
            } else {
                fail("Alert Category not updated successfully");
            }
            String editedSubCategory = Element.getSelectedDropdownValue(CreateAlertPage.dropdownSubCategory);
            if (editedSubCategory.equals(SubCategory)) {
                Allure.step("Alert  Sub Category updated successfully");
            } else {
                fail("Alert  Sub Category not updated successfully");
            }
        }
    }

    @Then("^Click assign to me and verify \"([^\\\"]*)\"$")
    public void clickAssignToMeAndVerify(String successMessage) throws InterruptedException {
        Constants.alertId = Element.getText(AllAlertsPage.tableCellAlertId);
        Element.scrolldown();
        Element.javaScriptClick(AllAlertsPage.tableCellAssignedToLink, "Assign To Me");
        Element.verifyText(AllDisclosuresPage.labelErrorMsg, "Work Flow Action Status", successMessage);
    }

    @When("^Search my Alerts by status \"([^\\\"]*)\"$")
    public void searchMyAlertsByStatus(String alertStatus) throws InterruptedException {
        if (Element.IsDisplayed(AllAlertsPage.minMaxButtonSearchMyAlerts1)) {
            Element.click(AllAlertsPage.minMaxButtonSearchMyAlerts1, "Maximize icon");
        }
        Element.click(AllAlertsPage.buttonClear, "Clear");
        Element.select(AllAlertsPage.dropdownStatus, "AStatus", alertStatus);
        Select s = new Select(AllAlertsPage.dropdownStatus);
        s.deselectByIndex(0);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        verifySearchResultsInTableWithContains(AllAlertsPage.tableCellStatus, alertStatus, "Alert Status");
    }

    @When("^Select Alert from My Alerts$")
    public void selectAlertFromMyAlerts() throws InterruptedException {
        List<WebElement> myAlerts = Element.GetListOfAllElements(AllAlertsPage.tableCellStatus);
        List<WebElement> checkbox = Element.GetListOfAllElements(AllAlertsPage.tableCellCheckbox);
        List<WebElement> alertId = Element.GetListOfAllElements(AllAlertsPage.tableCellAlertId1);
        for (int i = 0; i < myAlerts.size(); i++) {
            String status = myAlerts.get(i).getText();
            if (!status.equals("Linked") && !status.equals("Linked")) {
                Element.javaScriptClickWebElement(checkbox.get(i), "Check box of alert " + status);
                Constants.alertId = alertId.get(i).getText();
                break;
            }
        }
    }

    @When("^Select three Alerts \"([^\\\"]*)\"$")
    public void selectThreeAlerts(String alertId) {
        List<WebElement> checkboxList = Element.GetListOfAllElements(AllAlertsPage.tableCellCheckbox);
        List<WebElement> alertIdList = Element.GetListOfAllElements(AllAlertsPage.tableCellAlertId1);
        List<WebElement> consentStatus = Element.GetListOfAllElements(AllAlertsPage.tableCellConsentStatus);
        try {
            List<WebElement> Lock = Element.GetListOfAllElements(AllAlertsPage.lockSymbol);
            String[] split = alertId.split(",");
            int locksize = Lock.size();
        } catch (Exception e) {
            // TODO: handle exception
        }
        Constants.alertId = "";
        int count = 0;
        for (int i = 0; i < alertIdList.size(); i++) {
            String alertId = alertIdList.get(i).getText();
            if (!alertId.equals(alertId)) {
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
                    }
                    if (val) {
                    }
                } catch (Exception e) {
                }
                if ((!status.equals("Consent - Pre Event")) && (!status.equals("Consent")) && (!val)) {
                    Element.javaScriptClickWebElement(checkboxList.get(i), "Check Box of " + alertId);
                    Constants.alertId = Constants.alertId + alertId + ",";
                    count++;
                }
                if (count == 3) {
                    break;
                }
            }
        }
    }

    @When("^Select one Alert \"([^\\\"]*)\"$")
    public void selectOneAlert(String alertId) {
        List<WebElement> checkboxList = Element.GetListOfAllElements(AllAlertsPage.tableCellCheckbox);
        List<WebElement> alertIdList = Element.GetListOfAllElements(AllAlertsPage.tableCellAlertId1);
        Constants.alertId = "";
        for (int i = 0; i < 2; i++) {
            String alertId = alertIdList.get(i).getText();
            if (!alertId.equals(alertId)) {
                Element.javaScriptClickWebElement(checkboxList.get(i), "Check Box of " + alertId);
                Constants.alertId = Constants.alertId + alertId + ",";
                break;
            }
        }
    }

    @When("^Triage To Be Investigated \"([^\\\"]*)\"$")
    public void triageToBeInvestigated(String successMessage) throws InterruptedException {
        Actions action = new Actions(driver);
        WebElement collapsibleBtn = AllAlertsPage.tabAlertKeyActions;
        action.moveToElement(collapsibleBtn).build().perform();
        Thread.sleep(1000);
        Element.click(AllAlertsPage.buttonToBeInvestigated, "To Be Investigated");
        Element.enterText(AllAlertsPage.textAreaComment, "comments", "Test Comments");
        Element.click(AllAlertsPage.buttonSave, "save");
        Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action", successMessage);
    }

    @When("^Click My Notifications$")
    public void clickMyNotifications() {
        Element.click(NotificationPage.imgButtonMyNotifications, "My Notification");
        Element.waitFor(2000);
    }

    @Then("^Send notification \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void sendNotification(String name, String successMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Constants.notificationMessage = "";
            Constants.notificationMessage = "testing notification " + System.currentTimeMillis();
            Element.click(AllAlertsPage.imgButtonSendNotification, "icon Notification");
            Element.enterText(AllAlertsPage.inputUserName, "User Name", name);
            Element.select(AllAlertsPage.dropdownInGroup, "Select Role", "GG_NetReveal_UK_Investigator-Level-1");
            Element.click(AllAlertsPage.buttonSearch, "Search");
            Element.click(AllAlertsPage.linkUserNameSearchResult, "User name:" + name);
            Element.enterText(NotificationPage.textAreaNotificationMessage, "Notification",
                    Constants.notificationMessage);
            Element.click(NotificationPage.buttonSend, "Send");
            Element.verifyText(CreateAlertPage.labelSuccess, "Workflow Action",
                    "CFG-20009 - Workflow action completed.");
        } else {
            if (!Element.IsDisplayed(AllAlertsPage.imgButtonSendNotification)) {
                Allure.step("Notification icon is not shown \"+Constants.CurrentUserRole");
            } else {
                fail("Notification icon is shown to \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Send notification L2 \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void sendNotificationL2(String name, String successMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Constants.notificationMessage = "";
            Constants.notificationMessage = "testing notification " + System.currentTimeMillis();
            Element.click(AllAlertsPage.imgButtonSendNotification, "icon Notification");
            Element.enterText(AllAlertsPage.inputUserName, "User Name", name);
            Element.select(AllAlertsPage.dropdownInGroup, "Select Role", "GG_NetReveal_UK_Investigator-Level-2");
            Element.click(AllAlertsPage.buttonSearch, "Search");
            Element.click(AllAlertsPage.linkUserNameSearchResult, "User name:" + name);
            Element.enterText(NotificationPage.textAreaNotificationMessage, "Notification",
                    Constants.notificationMessage);
            Element.click(NotificationPage.buttonSend, "Send");
        } else {
            if (!Element.IsDisplayed(AllAlertsPage.imgButtonSendNotification)) {
                Allure.step("Notification icon is not shown \"+Constants.CurrentUserRole");
            } else {
                fail("Notification icon is shown to \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Send notification TL \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void sendNotificationTl(String name, String successMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Constants.notificationMessage = "";
            Constants.notificationMessage = "testing notification " + System.currentTimeMillis();
            Element.click(AllAlertsPage.imgButtonSendNotification, "icon Notification");
            Element.enterText(AllAlertsPage.inputUserName, "User Name", name);
            Element.select(AllAlertsPage.dropdownInGroup, "Select Role", "GG_NetReveal_UK_Team_Leader");
            Element.click(AllAlertsPage.buttonSearch, "Search");
            Element.click(AllAlertsPage.linkUserNameSearchResult, "User name:" + name);
            Element.enterText(NotificationPage.textAreaNotificationMessage, "Notification",
                    Constants.notificationMessage);
            Element.click(NotificationPage.buttonSend, "Send");
        } else {
            if (!Element.IsDisplayed(AllAlertsPage.imgButtonSendNotification)) {
                Allure.step("Notification icon is not shown \"+Constants.CurrentUserRole");
            } else {
                fail("Notification icon is shown to \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Send notification TOPS \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void sendNotificationTops(String name, String successMessage) throws InterruptedException {
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Constants.notificationMessage = "";
            Constants.notificationMessage = "testing notification " + System.currentTimeMillis();
            Element.click(AllAlertsPage.imgButtonSendNotification, "icon Notification");
            Element.enterText(AllAlertsPage.inputUserName, "User Name", name);
            Element.select(AllAlertsPage.dropdownInGroup, "Select Role", "GG_NetReveal_UK_Tech_Ops_Manager");
            Element.click(AllAlertsPage.buttonSearch, "Search");
            Element.click(AllAlertsPage.linkUserNameSearchResult, "User name:" + name);
            Element.enterText(NotificationPage.textAreaNotificationMessage, "Notification",
                    Constants.notificationMessage);
            Element.click(NotificationPage.buttonSend, "Send");
        } else {
            if (!Element.IsDisplayed(AllAlertsPage.imgButtonSendNotification)) {
                Allure.step("Notification icon is not shown \"+Constants.CurrentUserRole");
            } else {
                fail("Notification icon is shown to \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Send notification other user$")
    public void sendNotificationOtherUser() throws InterruptedException {
        {
            if (!Element.IsDisplayed(AllAlertsPage.imgButtonSendNotification)) {
                Allure.step("Notification icon is not shown \"+Constants.CurrentUserRole");
            } else {
                fail("Notification icon is shown to \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Validate notification sent$")
    public void validateNotificationSent() {
        Element.click(HomePage.buttonRefresh1, "Refresh");
        Element.click(NotificationPage.imgButtonMyNotifications, "My Notifications ");
        List<WebElement> notificationTexts = Element
                .GetListOfAllElements(NotificationPage.tableCellNotificationText1);
        boolean received = true;
        for (int i = 0; i < notificationTexts.size(); i++) {
            String text = notificationTexts.get(i).getText();
            if (Constants.notificationMessage.equals(text)) {
                Allure.step("Notification received successfully");
                received = true;
                break;
            }
        }
        if (!received) {
            fail("Notification not received successfully");
        }
    }

    @Then("^Change relationship type of Alert customer$")
    public void changeRelationshipTypeOfAlertCustomer() throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.click(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllAlertsPage.listDropdownCustomers, "Customers");
        Element.waitForProcessingPopup();
        Element.click(AllAlertsPage.tableCellLinkedAsBubble, "Linked As Column bubble");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK")) {
            Element.select(AllAlertsPage.dropdownLinkedAs, "Linked As", "Referential Information ");
            Element.click(AllAlertsPage.buttonLinkedAsSaveButton, "Save");
            String relationshipType = Element.getText(AllAlertsPage.tableCellLinkedAs);
            if (relationshipType.equals("Referential Information")) {
                Allure.step("Linked As Value changed to Referential Information");
            } else {
                fail("Linked As Value not changed to Referential Information");
            }
        } else {
            if (!Element.IsDisplayed(AllAlertsPage.buttonLinkedAsSaveButton)) {
                Allure.step("Save button is not shown or disabled for \"+Constants.CurrentUserRole");
            } else {
                fail("Save button is shown or enabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Change relationship type of Alert account$")
    public void changeRelationshipTypeOfAlertAccount() throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.javaScriptClick(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllAlertsPage.listDropdownAccounts, "Accounts");
        Element.waitForProcessingPopup();
        Element.click(AllAlertsPage.tableCellLinkedAsBubble, "Linked As Column bubble");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.select(AllAlertsPage.dropdownLinkedAs, "Linked As", "Referential Information");
            Element.click(AllAlertsPage.buttonLinkedAsSaveButton, "Save");
            Element.waitForProcessingPopup();
            String relationshipType = Element.getText(AllAlertsPage.tableCellLinkedAs);
            if (relationshipType.equals("Referential Information")) {
                Allure.step("Linked As Value changed to Referential Information");
            } else {
                fail("Linked As Value not changed to Referential Information");
            }
        } else {
            if (!Element.IsDisplayed(AllAlertsPage.buttonLinkedAsSaveButton)) {
                Allure.step("Save button is not shown or disabled for \"+Constants.CurrentUserRole");
            } else {
                fail("Save button is shown or enabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Change relationship type of Alert account other user$")
    public void changeRelationshipTypeOfAlertAccountOtherUser() throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.javaScriptClick(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.javaScriptClick(AllAlertsPage.listDropdownAccounts, "Accounts");
        Element.waitForProcessingPopup();
        Element.click(AllAlertsPage.tableCellLinkedAsBubble, "Linked As Column bubble");
        {
            if (!Element.IsDisplayed(AllAlertsPage.buttonLinkedAsSaveButton)) {
                Allure.step("Save button is not shown or disabled for \"+Constants.CurrentUserRole");
            } else {
                fail("Save button is shown or enabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Change relationship type of Alert transaction$")
    public void changeRelationshipTypeOfAlertTransaction() throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.javaScriptClick(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllAlertsPage.listDropdownTransactions, "Transactions");
        Element.waitForProcessingPopup();
        Element.click(AllAlertsPage.tableCellLinkedAsBubble, "Linked As Column bubble");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.select(AllAlertsPage.dropdownLinkedAs, "Linked As", "Referential Information");
            Element.click(AllAlertsPage.buttonLinkedAsSaveButton, "Save");
            String relationshipType = Element.getText(AllAlertsPage.tableCellLinkedAs);
            if (relationshipType.equals("Referential Information")) {
                Allure.step("Linked As Value changed to Referential Information ");
            } else {
                fail("Linked As Value not changed to Referential Information");
            }
        } else {
            if (!Element.IsDisplayed(AllAlertsPage.buttonLinkedAsSaveButton)) {
                Allure.step("Save button is not shown or disabled for \"+Constants.CurrentUserRole");
            } else {
                fail("Save button is shown or enabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Change relationship type of Alert transaction other user$")
    public void changeRelationshipTypeOfAlertTransactionOtherUser() throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.javaScriptClick(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.javaScriptClick(AllAlertsPage.listDropdownTransactions, "Transactions");
        Element.waitForProcessingPopup();
        Element.click(AllAlertsPage.tableCellLinkedAsBubble, "Linked As Column bubble");
        {
            if (!Element.IsDisplayed(AllAlertsPage.buttonLinkedAsSaveButton)) {
                Allure.step("Save button is not shown or disabled for \"+Constants.CurrentUserRole");
            } else {
                fail("Save button is shown or enabled for  \"+Constants.CurrentUserRole");
            }
        }
    }

    @When("^Add note to Alert$")
    public void addNoteToAlert() throws InterruptedException {
        Element.click(AllAlertsPage.imgButtonContentDropdown, "Contents");
        Element.click(AllAlertsPage.listDropdownNotes, "Notes");
        Element.click(AllAlertsPage.imgButtonAddNote, "Add Note");
        long currTime = System.currentTimeMillis();
        Element.enterText(AllAlertsPage.textAreaCommentText, "notes", "Add Note sample text" + " " + currTime);
        Element.click(AllAlertsPage.buttonAddNoteSaveButton, "Save Button");
        Element.verifyText(AllAlertsPage.tableCellNote, "Verify Added Note", "Add Note sample text" + " " + currTime);
    }

    @When("^Add attachment to Alert$")
    public void addAttachmentToAlert() throws InterruptedException {
        Element.click(AllAlertsPage.imgButtonContentDropdown, "Contents");
        Element.click(AllAlertsPage.listDropdownAttachedFiles, "Attached Files");
        Element.click(AllAlertsPage.linkAttachedFiles, "Attached Files");
        AllCasesPageComponents alert = new AllCasesPageComponents();
        alert.AttachFile("CFG-20009 - Workflow action completed.");
    }

    @When("^Remove attachment from Alert$")
    public void removeAttachmentFromAlert() throws InterruptedException {
        Element.click(AllAlertsPage.imgButtonContentDropdown, "Contents");
        Element.click(AllAlertsPage.listDropdownAttachedFiles, "Notes");
        Element.click(AllAlertsPage.linkAttachedFiles, "Attached Files");
        AllCasesPageComponents alert = new AllCasesPageComponents();
        alert.RemoveAttachment();

    }

    @When("^Add associated party to Alert other user \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void addAssociatedPartyToAlertOtherUser(String associatedPartyFirstName, String associatedPartyLastName)
            throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.click(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllAlertsPage.listDropdownOtherAssociatedParties, "Other Associated Party");
        {
            if (Element.IsDisplayed(AssociatedPartiesPage.buttonCreateNewAssociatedPartyDisabled)) {
                Allure.step("Create Associated party button is disabled for \"+Constants.CurrentUserRole");
            } else {
                fail("Create Associated party button is not disabled for \"+Constants.CurrentUserRole");
            }
        }
    }

    @When("^Add task to Alert$")
    public void addTaskToAlert() throws InterruptedException {
        Element.click(AllAlertsPage.imgButtonTasks, "Tasks");
        AllCasesPageComponents.AddTask("CFG-20009 - Workflow action completed.");
    }

    @Then("^Link task to Alert$")
    public void linkTaskToAlert() throws InterruptedException {
        String description = "";
        Element.click(AllAlertsPage.imgButtonTasks, "Tasks");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK")) {
            if (!Element.IsDisplayed(TaskPage.tableCellDescription)) {
                AllCasesPageComponents alert = new AllCasesPageComponents();
                description = alert.CreateTask("CFG-20009 - Workflow action completed.");
            } else {
                description = Element.getText(TaskPage.tableCellDescription);
                Element.click(TaskPage.tableCellDescription, "Task Discription " + description);
                Element.click(TaskPage.linkLinkToAlerts, "Link To Alert");
                Element.click(TaskPage.imgButtonLinkAlert, "Link img ");
                Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", Constants.alertId);
                Element.click(AllAlertsPage.buttonSearch, "Search");
                while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
                    Element.waitFor(1000);
                }
                String alertId = "";
                Element.click(AllAlertsPage.tableCellSelectAlert, Constants.alertId);
                Element.enterText(AllAlertsPage.inputAlertIdFilterBox, "Alert Id Filter box", alertId);
                Element.waitFor(2000);
                openAlert();
                Element.click(AllAlertsPage.imgButtonTasks, "Tasks");
                List<WebElement> tasks = Element.GetListOfAllElements(TaskPage.tableCellDescription1);
                boolean found = false;
                String actualDescription = null;
                for (int i = 0; i < tasks.size(); i++) {
                    actualDescription = tasks.get(i).getText();
                    if (actualDescription.equals(description)) {
                        found = true;
                        break;
                    }
                }
                if (found) {
                    Allure.step("Task added successfully");
                } else {
                    fail("Task not added successfully");
                }
            }
        } else {
            description = Element.getText(TaskPage.tableCellDescription);
            Element.click(TaskPage.tableCellDescription, "Task Discription " + description);
            Element.click(TaskPage.linkLinkToAlerts, "Link To Alert");
            if (!Element.IsDisplayed(TaskPage.imgButtonLinkAlert)) {
                Allure.step("Link Alert button not shown ");
            } else {
                fail("Link Alert button is shown to \"+Constants.CurrentUserRole");
            }
        }
    }

    @Then("^Unlink task from Alert$")
    public void unlinkTaskFromAlert() throws InterruptedException {
        String description = "";
        Element.click(AllAlertsPage.imgButtonTasks, "Tasks");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK")) {
            if (!Element.IsDisplayed(TaskPage.tableCellDescription)) {
                AllCasesPageComponents alert = new AllCasesPageComponents();
                description = alert.CreateTask("CFG-20009 - Workflow action completed.");
            } else {
                description = Element.getText(TaskPage.tableCellDescription);
                Element.click(TaskPage.tableCellUnlink, "Unink Icon of  " + description);
                boolean found = false;
                if (Element.IsDisplayed(TaskPage.tableCellDescription)) {
                    List<WebElement> tasks = Element.GetListOfAllElements(TaskPage.tableCellDescription1);
                    String actualDescription = null;
                    for (int i = 0; i < tasks.size(); i++) {
                        actualDescription = tasks.get(i).getText();
                        if (actualDescription.equals(description)) {
                            found = true;
                            break;
                        }
                    }
                }
                if (!found) {
                    Allure.step("Task unlinked successfully.");
                } else {
                    fail("Task not unlinked successfully.");
                }
            }
        } else {
            if (Element.IsDisplayed(TaskPage.tableCellUnlinkDisabled)) {
                Allure.step("unlink task button is disabled");
            } else {
                fail("unlink task button is enabled");
            }
        }
    }

    @Then("^Get customer account transaction details from Alert$")
    public void getCustomerAccountTransactionDetailsFromAlert() {
        Element.click(AllAlertsPage.imgButtonSubjectsDropdown, "Subject Tab");
        Element.click(AllAlertsPage.listDropdownCustomers, "Customers");
        List<WebElement> customerlist = Element.GetListOfAllElements(AllAlertsPage.tableCellCustomerId1);
        for (int i = 0; i < customerlist.size(); i++) {
            if (customerlist.size() == 1) {
                Constants.Customers = customerlist.get(i).getText();
            } else {
                Constants.Customers = customerlist.get(i).getText() + "|";
            }
        }
        Allure.step("Customer IDs Captured.");
        Element.click(AllAlertsPage.imgButtonEntitiesDropdown, "Entities Tab");
        Element.click(AllAlertsPage.listDropdownAccounts, "Accounts");
        List<WebElement> accountsList = Element.GetListOfAllElements(AllAlertsPage.tableCellAccountId1);
        for (int i = 0; i < accountsList.size(); i++) {
            if (accountsList.size() == 1) {
                Constants.accounts = accountsList.get(i).getText();
            } else {
                Constants.accounts = accountsList.get(i).getText() + "|";
            }
        }
        Allure.step("Account IDs Captured.");
        Element.click(AllAlertsPage.imgButtonEntitiesDropdown, "Entities Tab");
        Element.click(AllAlertsPage.listDropdownTransactions, "Transactions");
        List<WebElement> transactionList = Element.GetListOfAllElements(AllAlertsPage.tableCellTransactionId1);
        for (int i = 0; i < transactionList.size(); i++) {
            if (transactionList.size() == 1) {
                Constants.transactions = transactionList.get(i).getText();
            } else {
                Constants.transactions = transactionList.get(i).getText() + "|";
            }
        }
        Allure.step("Transactions IDs Captured.");
    }

    @Then("^Verify search results in table$")
    public void verifySearchResultsInTable(WebElement tableColumn, String expectedData, String label) {
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollBy(0,250)", "");
        String elementAsString = tableColumn.toString();
        By Byelement = By.id(elementAsString);
        List<WebElement> searchTableRows = driver.findElements(Byelement);
        boolean typeFound = true;
        for (int i = 0; i < searchTableRows.size(); i++) {
            String type = searchTableRows.get(i).getText();
            if (type.equals(expectedData)) {
                typeFound = true;
                break;
            } else {
                typeFound = false;
            }
        }
        if (typeFound == true) {
            Allure.step(
                    "Alert marked against " + label + " : " + expectedData + " successfully displayed to the user");
        } else {
            fail("Alert Marked against " + label + ":" + expectedData + " not displayed to the user");
        }
    }

    @Then("^Verify search results in table with contains$")
    public void verifySearchResultsInTableWithContains(By tableColumn, String expectedData, String label) {
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollBy(0,250)", "");
        List<WebElement> searchTableRows = driver.findElements(tableColumn);
        boolean typeFound = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            String type = searchTableRows.get(i).getText();
            if (expectedData.contains(type)) {
                typeFound = true;
            } else {
                typeFound = false;
                break;
            }
        }
        if (typeFound == true) {
            Allure.step(
                    "Alert Marked against " + label + ":" + expectedData + " successfully displayed to the user");
        } else {
            fail("Alert Marked against " + label + ":" + expectedData + " not displayed to the user");
        }
    }

    @Then("^QA review$")
    public void qaReview() throws InterruptedException {
        if (Constants.currentUserRole.equals("QualityCheckingUK") || Constants.currentUserRole.equals("QAUK")) {
            if (Element.IsDisplayed(AllAlertsPage.buttonQaReview)) {
                try {
                    Element.click(AllAlertsPage.buttonQaReview, "QA Review ");
                    Element.enterText(AllAlertsPage.textAreaComment, "Comments",
                            "Clicking on QA Review to test the QA Review feature");
                    Element.click(AllAlertsPage.buttonSave, "Save Button");
                } catch (Exception e) {
                }
            } else {
                fail("QA Review button not shown to the user");
            }
        } else {
            if (!Element.IsDisplayed(AllAlertsPage.buttonQaReview)) {
                Allure.step("QA Review button not shown to the user " + Constants.currentUserRole);
            } else {
            }
        }
    }

    @Then("^QA review other user$")
    public void qaReviewOtherUser() throws InterruptedException {
        {
            if (!Element.IsDisplayed(AllAlertsPage.buttonQaReview)) {
                Allure.step("QA Review button not shown to the user");
            } else {
                fail("QA Review button  shown to the user");
            }
        }
    }

    @When("^Wait for one minute$")
    public void waitForOneMinute() {
        Element.waitFor(60000);
    }

    @Then("^Unlink account from Alert \"([^\\\"]*)\",\\\"([^\\\"]*)\"$")
    public void unlinkAccountFromAlert(String customerId, String accountNumber) throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.javaScriptClick(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllAlertsPage.listDropdownAccounts, "Accounts");
        Element.waitForProcessingPopup();
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            Element.enterText(AllAlertsPage.inputAccountFilterBox, "Account ID", accountNumber);
            Element.waitForProcessingPopup();
            Element.verifyText(AccountsPage.tableCellAccountId1, "Account Number", accountNumber);
            WebElement element = driver.findElement(By.xpath("//td[contains(@class,'unlink_IMG_SRC')]/a"));
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].click();", element);
            Element.waitFor(6000);
            if (!Element.IsDisplayed(AccountsPage.tableCellAccountId1)
                    && !Element.IsDisplayed(AllAlertsPage.imgButtonUnlink)) {
                Allure.step("successfully unlinked from the alert");
            } else {
                fail("not successfully unlinked from the alert");
            }
        } else {
            if (Element.IsDisplayed(AllAlertsPage.imgButtonUnlinkDisabled)) {
                Allure.step("unlink icon is not shown or disabled");
            } else {
                fail("unlink icon is shown or enabled");
            }
        }
    }

    @When("^Add associated party to Alert \"([^\"]*)\",\"([^\"]*)\"$")
    public void addAssociatedPartyToAlert(String associatedPartyFirstName, String associatedPartyLastName)
            throws InterruptedException {
        Element.verifyText(AllAlertsPage.linkAssembleAndAlertInfo, "Assemble and View Alert Information",
                "Assemble and View Alert Information");
        Element.click(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllAlertsPage.listDropdownOtherAssociatedParties, "Other Associated Party");
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK")
                || Constants.currentUserRole.equals("SupervisorUK")
                || Constants.currentUserRole.equals("FrontLineManagerUK") || Constants.currentUserRole.equals("")) {
            WebElement we = AssociatedPartiesPage.buttonCreateNewAssociatedParty1;
            String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
            WebElement we1 = AssociatedPartiesPage.optionPersonalAssociatedParty1;
            ((JavascriptExecutor) driver).executeScript(mouseOverScript, we1);
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we1);
            AssociatedPartiesComponents a = new AssociatedPartiesComponents();
            a.CreatePersonalAssociatedParty("Mr", "Yosuva", "", "Arulanthu", "", "Male", "Other", "SW Developer",
                    "India", "United Kingdom", "", "07/03/1993");
            if (!associatedPartyFirstName.equals("")) {
                Constants.AssociatedPartyName = associatedPartyFirstName + " " + associatedPartyLastName;
            }
            Element.enterText(AllAlertsPage.inputAssociatedPartyNameFilterBox, "Associated Party Name",
                    Constants.AssociatedPartyName);
            while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
                Element.waitFor(1000);
            }
            Element.verifyText(AssociatedPartiesPage.tableCellName, "Associated Party Name",
                    Constants.AssociatedPartyName);
        } else if (Constants.currentUserRole.equals("Readonly")) {
            if (Element.IsDisplayed(AssociatedPartiesPage.buttonCreateNewAssociatedPartyDisabled)) {
                Allure.step("Create Associated party button is disabled");
            } else {
                fail("Create Associated party button is not disabled");
            }
        } else {
            if (Element.IsDisplayed(AssociatedPartiesPage.buttonSaveDisabled)) {
                Allure.step("Submit button is disabled");
            } else {
                fail("Submit button is not disabled");
            }
        }
    }

    @Then("^Save Alert ID to JSON$")
    public void saveAlertIdToJson() throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        Element.click(AllAlertsPage.inputCreatedBetweenTo, "Created To Date");
        Element.click(AllAlertsPage.buttonCalendarToday, "Today");
        Element.click(AllAlertsPage.buttonSearch, "Search");
        while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
            Element.waitFor(1000);
        }
        Element.enterText(AllAlertsPage.tableFilterDescription, "Description", "Automation Alert%");
        Element.hitEnterButton(AllAlertsPage.tableFilterDescription);
        List<WebElement> searchTableRows = driver.findElements(AllAlertsPage.tableCellStatus);
        List<WebElement> alertId = driver.findElements(AllAlertsPage.tableCellAlertId1);
        List<WebElement> alertDesc = driver.findElements(AllAlertsPage.tableCellAlertDesc1);
        boolean typeFound = false;
        Constants.alertId = "";
        for (int i = 0; i < searchTableRows.size(); i++) {
            String type = searchTableRows.get(i).getText();
            String alertDesc = alertDesc.get(i).getText();
            if (alertDesc.startsWith("Automation Alert") && type.equals("New")) {
                typeFound = true;
                String AlertID = alertId.get(i).getText();
                Constants.alertId = Constants.alertId + AlertID + ",";
            }
        }
        JsonHandling.writeJSON();
    }

    @Then("^Link Alerts to cases created by automation \"([^\"]*)\"$")
    public void linkAlertsToCasesCreatedByAutomation(String successMessage)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        boolean detailsFound = false;
        try {
            FileReader reader = new FileReader(
                    "C:\\LBGAutomationPack_08Nov\\NetReveal\\src\\test\\resources\\testDataResources\\json");
            JSONParser jsonParser = new JSONParser();
            Object obj = jsonParser.parse(reader);
            JSONObject jsobj = (JSONObject) obj;
            for (int i = 7; i < 9; i++) {
                String caseId = (String) jsobj.get("CaseID " + i);
                String alertId = (String) jsobj.get("AlertID " + i);
                detailsFound = true;
                Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", alertId);
                Element.click(AllAlertsPage.buttonSearch, "Search");
                if (!Element.getText(AllAlertsPage.tableCellStatus1).equalsIgnoreCase("Linked")) {
                    openAlert();
                    Element.click(AllAlertsPage.buttonLinkToExistingCase, "Link To Existing Case");
                    Element.enterText(AllCasesPage.inputCaseId, "Case Identifier", caseId);
                    Element.click(AllCasesPage.searchButton, "Search");
                    while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
                        Element.waitFor(1000);
                    }
                    Element.click(AllCasesPage.tableColumnSelectCase, "Select Case");
                    Element.enterText(AllAlertsPage.textAreaComment, "comments", "Test Comments");
                    Element.click(AllAlertsPage.radioButtonStayOnThisAlert, "Select Stay on this Alert");
                    Element.click(AllAlertsPage.buttonSave, "save");
                    Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action", successMessage);
                    String status = Element.getText(AllAlertsPage.tabAlertKeyActions).split(":")[0];
                    if (status.equals("Linked")) {
                        Allure.step("Status Validated successfully and it is Linked");
                    } else {
                        fail("Status Validated and not changed to Linked");
                    }
                    Element.click(AllAlertsPage.buttonBack1, "Back Button");
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        if (detailsFound == true) {
            Allure.step("Alerts & Cases found in JSON file");
        } else {
            fail("Alerts & Cases NOT found in JSON file");
        }
    }

    @When("^Set Alert to Triage state \"([^\"]*)\"$")
    public void setAlertToTriageState(String successMessage)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        boolean detailsFound = false;
        try {
            for (int i = 3; i < 5; i++) {
                Constants.alertId = "AlertID " + i;
                Constants.alertDetails = true;
                JsonHandling.readJSON();
                String alertId = Constants.getAlertId();
                detailsFound = true;
                Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", alertId);
                Element.click(AllAlertsPage.buttonSearch, "Search");
                if (!Element.getText(AllAlertsPage.tableCellStatus1).equalsIgnoreCase("Triage")) {
                    clickAssignToMeAndVerify(successMessage);
                    String status = Element.getText(AllAlertsPage.tabAlertKeyActions).split(":")[0];
                    if (status.equals("Triage")) {
                        Allure.step("Status Validated successfully and it is Triage");
                    } else {
                        fail("Status Validated and not changed to Triage");
                    }
                    Element.click(AllAlertsPage.buttonBack1, "Back Button");
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }

        if (detailsFound == true) {
            Allure.step("Alerts found in JSON file");
        } else {
            fail("Alerts NOT found in JSON file");
        }
    }

    @When("^Set Alert to To Be Investigated state \"([^\"]*)\"$")
    public void setAlertToToBeInvestigatedState(String successMessage)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        boolean detailsFound = false;
        try {
            for (int i = 5; i < 9; i++) {
                Constants.alertId = "AlertID " + i;
                Constants.alertDetails = true;
                JsonHandling.readJSON();
                String alertId = Constants.getAlertId();
                detailsFound = true;
                Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", alertId);
                Element.click(AllAlertsPage.buttonSearch, "Search");
                if (!Element.getText(AllAlertsPage.tableCellStatus1).equalsIgnoreCase("To Be Investigated")) {
                    Element.javaScriptClick(AllAlertsPage.tableCellAlertId, "Alert ID");
                    moveAlertToToBeInvestigatedState(successMessage);
                    String status = Element.getText(AllAlertsPage.tabAlertKeyActions).split(":")[0];
                    if (status.equals("To Be Investigated")) {
                        Allure.step("Status Validated successfully and it is To Be Investigated");
                    } else {
                        fail("Status Validated and not changed to To Be Investigated");
                    }
                    Element.click(AllAlertsPage.buttonBack1, "Back Button");
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        if (detailsFound == true) {
            Allure.step("Alerts found in JSON file");
        } else {
            fail("Alerts NOT found in JSON file");
        }
    }

    @When("^Set Alert to Closed Non Suspicious state \"([^\"]*)\"$")
    public void setAlertToClosedNonSuspiciousState(String successMessage)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        boolean detailsFound = false;
        try {
            for (int i = 9; i < 13; i++) {
                Constants.alertId = "AlertID " + i;
                Constants.alertDetails = true;
                JsonHandling.readJSON();
                String alertId = Constants.getAlertId();
                detailsFound = true;
                Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", alertId);
                Element.click(AllAlertsPage.buttonSearch, "Search");
                if (!Element.getText(AllAlertsPage.tableCellStatus1).equalsIgnoreCase("Closed Non Suspicious")) {
                    Element.javaScriptClick(AllAlertsPage.tableCellAlertId, "Alert ID");
                    Actions action = new Actions(driver);
                    WebElement collapsibleBtn = AllAlertsPage.tabAlertKeyActions;
                    action.moveToElement(collapsibleBtn).build().perform();
                    Thread.sleep(1000);
                    Element.click(AllAlertsPage.btn_CloseAs_Non_Suspicious, "Close As Non Suspicious");
                    Element.enterText(AllAlertsPage.textAreaComment, "comments", "Test Comments");
                    Element.click(AllAlertsPage.buttonSave, "save");
                    Element.verifyText(AllAlertsPage.labelNotificationSuccessMessage, " Workflow Action",
                            successMessage);
                    Element.click(AllAlertsPage.buttonBack1, "Back Button");
                    String status = Element.getText(AllAlertsPage.tabAlertKeyActions).split(":")[0];
                    if (status.equals("Closed Non Suspicious")) {
                        Allure.step("Status Validated successfully and it is Closed Non Suspicious");
                    } else {
                        fail("Status Validated and not changed to Closed Non Suspicious");
                    }
                    Element.click(AllAlertsPage.buttonBack1, "Back Button");
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        if (detailsFound == true) {
            Allure.step("Alerts found in JSON file");
        } else {
            fail("Alerts NOT found in JSON file");
        }
    }

    @When("^Set Alert to Alert QA state \"([^\"]*)\"$")
    public void setAlertToAlertQAState(String successMessage)
            throws InterruptedException, IOException, ParseException, Throwable {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        boolean detailsFound = false;
        try {
            for (int i = 11; i < 13; i++) {
                Constants.alertId = "AlertID " + i;
                Constants.alertDetails = true;
                JsonHandling.readJSON();
                String alertId = Constants.getAlertId();
                detailsFound = true;
                Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", alertId);
                Element.click(AllAlertsPage.buttonSearch, "Search");
                if (!Element.getText(AllAlertsPage.tableCellStatus1).equalsIgnoreCase("Alert QA")) {
                    Element.javaScriptClick(AllAlertsPage.tableCellAlertId, "Alert ID");
                    qaReview();
                    String status = Element.getText(AllAlertsPage.tabAlertKeyActions).split(":")[0];
                    if (status.equals("Alert QA")) {
                        Allure.step("Status Validated successfully and it is Alert QA");
                    } else {
                        fail("Status Validated and not changed to Alert QA");
                    }
                    Element.click(AllAlertsPage.buttonBack1, "Back Button");
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        if (detailsFound == true) {
            Allure.step("Alerts found in JSON file");
        } else {
            fail("Alerts NOT found in JSON file");
        }
    }

    @When("^Open Alert consent$")
    public void openAlertConsent() {
        List<WebElement> consentStatus = Element.GetListOfAllElements(AllAlertsPage.tableCellConsentStatus);
        List<WebElement> alertId = Element.GetListOfAllElements(AllAlertsPage.tableCellAlertId1);
        List<WebElement> Lock = Element.GetListOfAllElements(AllAlertsPage.lockSymbol);
        Constants.alertId = Element.getText(AllAlertsPage.tableCellAlertId);
        int locksize = Lock.size();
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
                }
                if (val) {
                }
            } catch (Exception e) {
            }
            if ((!val) && (status.equals("Consent"))) {
                Constants.alertId = alertId.get(i).getText();
                Element.javaScriptClick((driver.findElement(By.xpath("//*[@role='row'][" + (i + 1) + " ]//a"))), "Alert ID " + Constants.alertId);
                break;
            }
        }
    }

    @When("^Update consent \"([^\\\"]*)\"$")
    public void updateConsent(String reason) {
        WebDriverWait wait = new WebDriverWait(driver, (60));
        wait.until(ExpectedConditions.elementToBeClickable(AllAlertsPage.buttonUpdateConsent));
        Element.click(AllAlertsPage.buttonUpdateConsent, "update Consent");
        Element.select(AllAlertsPage.dropdownReason, "", reason);
        if (driver.findElement(By.xpath("//select[@name='ALERT_TO_BE_CONSENT']")).isDisplayed()) {
            Element.selectByIndex(driver.findElement(By.xpath("//select[@name='ALERT_TO_BE_CONSENT']")), "Alert", 1);
        }
        Element.enterText(AllAlertsPage.textAreaComment, "comments", "Test Comments");
        Constants.alertAction = "Update Consent";
        Element.click(AllAlertsPage.buttonSave, "save");
        Element.waitForProcessingPopup();
        Constants.status = "Linked";
        Element.verifyTextContains(AllAlertsPage.textVerifyConsent, "Alert Status", reason);
    }

    @When("^Open Alert consent pre event$")
    public void openAlertConsentPreEvent() {
        List<WebElement> consentStatus = Element.GetListOfAllElements(AllAlertsPage.tableCellConsentStatus);
        List<WebElement> alertId = Element.GetListOfAllElements(AllAlertsPage.tableCellAlertId1);
        List<WebElement> Lock = Element.GetListOfAllElements(AllAlertsPage.lockSymbol);
        Constants.alertId = Element.getText(AllAlertsPage.tableCellAlertId);
        int locksize = Lock.size();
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
                }
                if (val) {
                    System.out.println("present " + i);
                }
            } catch (Exception e) {
            }
            if ((status.equals("Consent - Pre Event")) && (!val)) {
                Constants.alertId = alertId.get(i).getText();
                Element.javaScriptClick((driver.findElement(By.xpath("//*[@role='row'][" + (i + 1) + " ]//a"))), "Alert ID " + Constants.alertId);
                break;
            }
        }
    }

    @When("^Verify consent Alert dashboard$")
    public void verifyConsentAlertDashboard() throws InterruptedException {
        Element.waitForProcessingPopup();
        List<WebElement> searchTableRows = driver.findElements(AllAlertsPage.tableCellConsentAlertId1);
        boolean alertFound = false;
        for (int i = 0; i < searchTableRows.size(); i++) {
            while (Element.IsDisplayed(AllAlertsPage.popupProcessing)) {
                Element.waitFor(1000);
            }
            String alertId = searchTableRows.get(i).getText();
            String alert = Constants.alertId;
            if (alertId.equals(alert)) {
                alertFound = true;
                break;
            } else {
                alertFound = false;
            }
        }
    }

    @Then("^Verify main counterparty is displayed \"([^\"]*)\"$")
    public void verifyMainCounterpartyIsDisplayed(String counterpartyName) throws Throwable {
        String mainCounterparty = driver.findElement(By.xpath("//td[contains(@class,'CUSTOMER_NAME')]//a")).getText();
        assertEquals(counterpartyName, mainCounterparty);
        try {
            driver.findElement(By.xpath("//img[contains(@alt,'Go back to ')]")).click();
        } catch (Exception e) {
            // TODO: handle exception
        }
    }

    @When("^Open AML Alert select alert$")
    public void openAMLAlertSelectAlert() throws Throwable {
        Element.scrolldown();
        Element.javaScriptClick(AllAlertsPage.tableCellAlertId, "Alert");
        Element.scrolldown();
        Element.scrolldown();
        Element.click(AllAlertsPage.imgButtonOpenAmlAlerts, "AML Alert");
        Element.enterText(AllAlertsPage.inputAlertIdFilterBox, "Alert Id2", Constants.alertId1);
        Element.click(AllAlertsPage.tableCellSelectAlert, "Alert2");
    }

    @When("^Open AML Alert$")
    public void openAmlAlert() throws Throwable {
        Element.scrolldown();
        Element.scrolldown();
        Element.click(AllAlertsPage.imgButtonOpenAmlAlerts, "AML Alert");
    }

    @When("^Navigate to Alert details screen$")
    public void navigateToAlertDetailsScreen() throws Throwable {
        Element.click(AllAlertsPage.imgMyAlert, "My Aleert");
        Element.click(AllAlertsPage.imgAlertDetails, "Aleret Details");
    }

    @When("^Print Alert Details$")
    public void printAlertDetails() throws Throwable {
        Element.MouseOver(AllCasesPage.imgButtonSubjectsDropdown, "Subject");
        Element.click(AllAlertsPage.imgPrint, "print");
        String text = Element.getText(AllCasesPage.labelSuccessMessage);
        if (text.contains("CFG-20009 - Workflow action completed.")) {
            Assert.assertTrue(true);
        } else {
            Assert.assertTrue(false);
        }
    }

    @Then("^verify trade summary tab is displayed$")
    public void verifyTradeSummaryTabIsDisplayed() throws Throwable {
        Element.scrolldown();
        Element.scrolldown();
        Element.javaScriptClick(AllAlertsPage.tableCellAlertId, "AlertID");
        if (Constants.alertType.equalsIgnoreCase("AML - Financial Markets")) {
            assertTrue(Element.IsDisplayed(AllAlertsPage.tabTradeSummary));
            Element.click(AllAlertsPage.tabTradeSummary, "TradeSummary");
        } else if (Constants.alertType.equalsIgnoreCase("AML - Correspondent Banking")) {
            assertFalse(Element.IsDisplayed(AllAlertsPage.tabTradeSummary));
        }
    }

    @When("^My open Alert status \"([^\"]*)\"$")
    public void myOpenAlertStatus(String value) throws Throwable {
        if (Element.IsDisplayed(AllAlertsPage.inputAlertId)) {
            Element.enterText(AllAlertsPage.inputAlertId, "AlertId", "A%");
            Element.click(AllDisclosuresPage.buttonSearch, "search");
        }
        if (Element.IsDisplayed(CustomersPage.tabAssociatedInformation)) {
            Element.scrolldown();
            Element.click(CustomersPage.tabAlerts, "Alert");
        }
        Element.click(HomePage.mainMenuMyAlerts, "Alert");
        Element.enterText(AllCasesPage.inputStatusDropdown, "status", value);
        Element.clickEnter(AllCasesPage.inputStatusDropdown);
        Thread.sleep(2500);
        try {
            String text = Element.getText(AllAlertsPage.tableCellStatus1);
            assertTrue(text.equals(value));
        } catch (Exception e) {
            // TODO: handle exception
        }
    }

    @Then("^Verify my open Alert status dropdown values$")
    public void verifyMyOpenAlertStatusDropdownValues() throws Throwable {
        if (!Element.IsDisplayed(AllAlertsPage.dropdownStatus)) {
            Element.click(AllAlertsPage.plusButtonSupplementaryAttributes, "Supplementary");
        }
        Element.select(AllAlertsPage.dropdownActiveStatus, "Active", "Active");
        List<WebElement> options = driver.findElements(By.xpath("//select[@name='STATUS_ID']//option"));
        List<String> expectedValues = Arrays.asList("", "Alert QA", "Close Requested", "Linked", "Linked Pending",
                "New", "To Be Investigated", "Triage");
        List<String> actualValues = new ArrayList<String>();
        boolean match = false;
        for (WebElement option : options) {
            actualValues.add(option.getText());
        }
        if (actualValues.equals(expectedValues)) {
        } else {
            assertFalse(true);
        }
        Element.select(AllAlertsPage.dropdownActiveStatus, "Active", "Inactive");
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
        }
        if (actualValues1.equals(expectedValues1)) {
        } else {
            assertFalse(true);
        }
    }

    @Then("^Verify Alert status \"([^\"]*)\"$")
    public void verifyAlertStatus(String alertStatus) throws Throwable {
        if (!Element.IsDisplayed(AllAlertsPage.tableCellStatus1)) {
            Element.click(AllCasesPage.imgButtonEntitiesDropdown, "Entites");
            Element.click(AllCasesPage.tabCurrentAlert, "current Alert");
            Element.click(AllAlertsPage.tableCellAlertId, "AlertDetails");
            String status = Element.getText(AllCasesPage.labelKeyActionCaseStatus).split(":")[0];
            Assert.assertTrue(status.contains(alertStatus));
        } else {
            verifySearchResultsInTableWithContains(AllAlertsPage.tableCellStatus, alertStatus, "Alert Status");
        }
    }

    @Then("^Create case manage customers$")
    public void createCaseManageCustomers() throws Throwable {
        try {
            Constants.alertAction = "Create Case - Manage Customer(s)";
            Element.click(AllAlertsPage.buttonCreateCaseManageCustomer, "CreateCase_ManageCustomer");
            Element.enterText(NCADisclosureManagementPage.textComment, "Comment", "Testing Practice");
            Element.selectByIndex(AllCasesPage.dropdownCustomerManagementCategory, "category", 1);
            Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
        } catch (Exception e) {
            // TODO: handle exception
        }
    }

    @Then("^Assign to me \"([^\"]*)\"$")
    public void assignToMe(String successMessage) throws Throwable {
        if (driver.findElement(By.xpath("(//td[@class=' ASSIGNED_TO'])[2]")).isDisplayed()) {
            List<WebElement> consentStatus = Element.GetListOfAllElements(AllCasesPage.tableCellCaseConsentStatus1);
            List<WebElement> assignedto = Element.GetListOfAllElements(By.xpath("//td[@class=' ASSIGNED_TO']"));
            JavascriptExecutor je = (JavascriptExecutor) driver;
            int x;
            for (int i = 0; i < consentStatus.size(); i++) {
                int m = i + 1;
                String status = consentStatus.get(i).getText();
                String assigned = assignedto.get(i).getText();
                if ((assigned.contains("Assign to me")) && (!status.contains("Consent"))) {
                    Element.javaScriptClick((driver.findElement(By.xpath("(//td[@class=' ASSIGNED_TO'])[\"+m+\"]//a"))), "Alert ID " + Constants.alertId);
                    break;
                }
            }
        } else {
            Element.scrolldown();
            Element.scrolldown();
            Element.click(AllAlertsPage.linkAssignToMe, "Assign To Me");
        }
        Element.verifyText(AllAlertsPage.labelSuccessMessage, " Workflow Action",successMessage);
    }

    @Then("^Verify consent \"([^\"]*)\" and assigned to \"([^\"]*)\"$")
    public void verifyConsentAndAssignedTo(String consent1, String assignedTo) throws Throwable {
        String consent = Element.getText(AllAlertsPage.textVerifyConsent);
        if (consent1.equals("Not a Consent")) {
            assertEquals(consent, "");
        } else {
            assertTrue(consent1.equalsIgnoreCase(consent));
        }
        if (Element.IsDisplayed(AllAlertsPage.plusButtonPeopleAndDates)) {
            Element.click(AllAlertsPage.plusButtonPeopleAndDates, "PeopleAndDates");
        }
        try {
            String assignedTo = Element.getText(AllAlertsPage.textAssignedTo);
            if (consent1.equals("Not a Consent")) {
                assertEquals(consent, "");
            } else if (assignedTo.equals(" ") || assignedTo.equals("")) {
            } else {
                assertTrue(assignedTo.equalsIgnoreCase(assignedTo));
            }
        } catch (Exception e) {
            // TODO: handle exception
        }
    }

    @Then("^Verify create case manage customer dropdown values in customer management category$")
    public void verifyCreateCaseManageCustomerDropdownValuesInCustomerManagementCategory() throws Throwable {
        Element.click(AllAlertsPage.buttonCreateCaseManageCustomer, "CreateCase_ManageCustomer");
        List<String> Expected = Arrays.asList("", "Ad-hoc referral", "Adverse Media", "Business Banking referral",
                "Business Through Personal", "CPO referral", "Commercial Referral", "GFIU referral",
                "Multiple Instances of Concern (MIOC)", "Sanctions", "Single Instance of Concern");
        List<WebElement> DdnReason = driver
                .findElements(By.xpath("//select[@name='CUSTOMER_MANAGEMENT_CATEGORY']//option"));
        for (WebElement text : DdnReason) {
            String actual = text.getText();
            if (Expected.contains(actual)) {
            } else {
                assertFalse("Option not found ", true);
            }
        }
        Element.click(AllAlertsPage.buttonCreateCaseManageCustomer, "CreateCase_ManageCustomer");
        Element.enterText(AllAlertsPage.textAreaComment, "Comments", "Automation Test");
        Element.selectByIndex(AllCasesPage.dropdownCustomerManagementCategory, "ddn", 1);
        Element.click(AllCasesPage.buttonCancel, "cancel Button");
    }

    @Then("^Customer case management manage customer\"([^\"]*)\",\"([^\"]*)\"$")
    public void customerCaseManagementManageCustomer(String category, String comment) throws Throwable {
        Element.click(AllAlertsPage.buttonCreateCaseManageCustomer, "CreateCase_ManageCustomer");
        Element.enterText(AllAlertsPage.textAreaComment, "Comments", comment);
        Element.select(AllCasesPage.dropdownCustomerManagementCategory, "ddn", category);
        Element.javaScriptClick(NCADisclosureManagementPage.buttonSave, "Save");
    }

    @Then("^Verify create new Alert icon values$")
    public void verifyCreateNewAlertIconValues() throws Throwable {
        Element.MouseOver(CreateAlertPage.buttonQuickCreateAlertHomePage, "Quick Create Alert Icon");
        List<WebElement> elements = Element.GetListOfAllElements(By.xpath(
                "//span[contains(@id,'LBG_EIM_HomePageButtonSectionLBG_AML')]|//span[contains(@id,'_CreateAlert')]"));
        List<String> actualValues = new ArrayList<>();
        for (WebElement element : elements) {
            actualValues.add(element.getText());
        }
        List<String> expectedValues = Arrays.asList("AML - Correspondent Banking", "AML - Suspicious Activity",
                "AML - Manual SAR");
        assert expectedValues.equals(actualValues) : "Expected options: " + expectedValues + ", but got: "
                + actualValues;
    }

    @When("^Verify create Alert on selected customers icon values$")
    public void verifyCreateAlertOnSelectedCustomersIconValues() throws Throwable {
        Element.scrolldown();
        Element.click(CustomersPage.tabAlerts, "Alert");
        Element.MouseOver(CustomersPage.buttonCreateAlertOnCustomer, "Quick Create Alert Icon");
        List<WebElement> elements = Element.GetListOfAllElements(
                By.xpath("//a[contains(@id,'CustomerAlerts_Alert')]//span[contains(text(),'AML - ')]"));
        List<String> actualValues = new ArrayList<>();
        for (WebElement element : elements) {
            actualValues.add(element.getText());
        }
        List<String> expectedValues = Arrays.asList("AML - Correspondent Banking", "AML - Suspicious Activity",
                "AML - Manual SAR");
        assert expectedValues.equals(actualValues) : "Expected options: " + expectedValues + ", but got: "
                + actualValues;
    }

    @Then("^Verify create Alert on selected counterparty icon values$")
    public void verifyCreateAlertOnSelectedCounterpartyIconValues() throws Throwable {
        try {
            Element.scrolldown();
            Element.click(CounterPartiesPage.tabAlert, "Alert");
            Element.MouseOver(CounterPartiesPage.buttonCreateAlertOnCounterparty, "Quick Create Alert Icon");
            List<WebElement> elements = Element.GetListOfAllElements(
                    By.xpath("//a[contains(@id,'EIM_EntityDetails_ToolbarLBG_AML_')]//span[contains(text(),'AML')]"));
            List<String> actualValues = new ArrayList<>();
            for (WebElement element : elements) {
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

    @Then("^Verify create Alert on selected account icon values$")
    public void verifyCreateAlertOnSelectedAccountIconValues() throws Throwable {
        Element.scrolldown();
        Element.click(CounterPartiesPage.tabAlert, "Alert");
        Element.MouseOver(AccountsPage.imgButtonCreateAlertForSelectedAccounts, "Quick Create Alert Icon");
        List<WebElement> elements = Element.GetListOfAllElements(
                By.xpath("//a[contains(@id,'LBG_EIM_InvestigatAlertLinkAccounts')]//span[contains(text(),'AML')]"));
        List<String> actualValues = new ArrayList<>();
        for (WebElement element : elements) {
            actualValues.add(element.getText());
        }
        List<String> expectedValues = Arrays.asList("AML - Correspondent Banking", "AML - Suspicious Activity",
                "AML - Manual SAR");
        assert expectedValues.equals(actualValues) : "Expected options: " + expectedValues + ", but got: "
                + actualValues;
    }

    @When("^Verify key action \"([^\"]*)\"$")
    public void verifyKeyAction(String keyAction) throws Throwable {
        String actual =
                driver.findElement(By.xpath("//*[text()='\" + keyaction + \"']")).getText();
        Assert.assertEquals(keyAction, actual);
    }

    @When("^Search Alert by account or by scenario \"([^\"]*)\"$")
    public void searchAlertByAccountOrByScenario(String scenario) throws Throwable {
        Element.click(AllAlertsPage.buttonSearchForAlertsByAccountOrScenario,
                "Button_SearchForAlertsByAccountOrScenario");
        Element.enterText(AllAlertsPage.inputScenario, "Scenario", scenario);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
    }

    @When("^Verify search for Alerts matching Alerts fields$")
    public void verifySearchForAlertsMatchingAlertsFields() throws Throwable {
        if (!Element.IsDisplayed(AllAlertsPage.fieldReportingSortCode)) {
            Element.click(AllAlertsPage.buttonResetViewToDefault, "ResetViewToDefault");
            Element.click(AllAlertsPage.buttonResetToDefaultView, "ResetToDefaultView");
        }
        if (Element.IsDisplayed(AllAlertsPage.fieldReportingSortCode)) {
            Allure.step("All Fields are displayed");
        } else {
            fail("Reporting Sort Fieled is not displayed");
        }
    }

    @When("^Verify search for Alerts by accounts or scenario matching Alerts fields$")
    public void verifySearchForAlertsByAccountsOrScenarioMatchingAlertsFields() throws Throwable {
        if (!Element.IsDisplayed(AllAlertsPage.fieldReportingSortCode)) {
            Element.click(AllAlertsPage.buttonSelectToClearOrHideShowFilters, "Clear Filter");
            Element.click(AllAlertsPage.buttonClearFilters, "Clear");
        }
        if (Element.IsDisplayed(AllAlertsPage.fieldAlertStatus) && Element.IsDisplayed(AllAlertsPage.labelCreatedOn)
                && Element.IsDisplayed(AllAlertsPage.labelAssignedTo)) {
            Allure.step("AlertsByAccountsOrScenario MatchingAlerts Fields is displayed");
        } else {
            fail("AlertsByAccountsOrScenario MatchingAlerts Fields is not displayed");
        }
    }

    @When("^Close key action is not displayed$")
    public void closeKeyActionIsNotDisplayed() throws Throwable {
        if (!Element.IsDisplayed(AllAlertsPage.buttonClose)) {
            Allure.step("Close Key action is not displayed");
        } else {
            fail("Close Key action is displayed");
        }
    }

    @When("^Search status in active Alerts \"([^\"]*)\"$")
    public void searchStatusInActiveAlerts(String status) throws Throwable {
        //TODO rename argument
        Element.enterText(AllAlertsPage.inputAlertStatusDropdown, "status", status);
        Element.clickEnter(AllAlertsPage.buttonDropdownStatus);
    }

    @When("^Search Alert by Alert ID, Alert type and Alert source \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void searchAlertByAlertIdAlertTypeAndAlertSource(String alertId, String alertTypeOrSubType,
            String alertSource, String customerName) throws ParseException, InterruptedException {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        Thread.sleep(3000);
        Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", alertId);
        if (Element.IsDisplayed(AllAlertsPage.plusButtonLinkedTo)) {
            Element.click(AllAlertsPage.plusButtonLinkedTo, "Linked to expand button");
        }
        Element.enterText(AllAlertsPage.inputMainCustomerName, "Main Customer Name", customerName);
        if (Element.IsDisplayed(AllAlertsPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllAlertsPage.plusButtonSupplementaryAttributes, "Supplementary Attributes expand button");
        }
        Constants.alertType = alertTypeOrSubType;
        Element.select(CreateAlertPage.dropdownTypeOrSubType, "Select Type/Sub Type", alertTypeOrSubType);
        Element.select(AllAlertsPage.dropdownSource, "Alert Source", alertSource);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
    }

    @When("^Filter the search results with main subject as counterparty$")
    public void filterTheSearchResultsWithMainSubjectAsCounterparty() throws InterruptedException {
        Thread.sleep(3000);
        List<WebElement> searchTableRows = driver.findElements(AllAlertsPage.tableCellAlertId1);
        String ab = "(//td[contains(@class,'ALERT_IDENTIFIER')]//a|//td[contains(@class,'SELECT_ALERT')]//a)[X]";
        boolean CP = false;
        for (int i = 1; i <= searchTableRows.size(); i++) {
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
            String checkCP = AllAlertsPage.textCounterParty.getText();
            if (Element.IsDisplayed(AllAlertsPage.linkUserLocked)) {
                Element.click(AllAlertsPage.buttonBackLink, "Back");
            } else {
                if (checkCP.contains("CounterParty")) {
                    CP = true;
                    break;
                } else {
                    Element.click(AllAlertsPage.buttonBackLink, "Back");
                }
            }
        }
    }

    @Then("^Verify whether consent value is getting updated for SM alerts with counterparty as main subject$")
    public void verifyWhetherConsentValueIsGettingUpdatedForSmAlerts() {
        Element.click(AllAlertsPage.tabAlertManagement, "AlertManagementTab");
        Element.waitFor(1000);
        String checkCP = AllAlertsPage.textNilConsent.getText();
        if (checkCP.isEmpty()) {
            Allure.step("Consent is nil as expected");
            Element.click(AllAlertsPage.buttonUpdateConsent, "UpdateConsentBTN");
            Element.select(AllAlertsPage.dropdownConsentReason, "Consent", "Consent");
            Element.enterText(AllAlertsPage.textBoxConsentDescription, "ConsentReason", "Test");
            Element.click(AllAlertsPage.buttonSaveConsent, "SaveConsent");
            String checkCP1 = (AllAlertsPage.textNilConsent).getText();
            if (checkCP1.isEmpty()) {
                fail("Consent Value not getting updated");
            } else {
                Allure.step("Consent value is getting updated");
                Element.click(AllAlertsPage.buttonUpdateConsent, "UpdateConsentButton");
                Element.select(AllAlertsPage.dropdownConsentReason, "Not a Consent", "Not a Consent");
                Element.enterText(AllAlertsPage.textBoxConsentDescription, "ConsentReason", "Test");
                Element.click(AllAlertsPage.buttonSaveConsent, "SaveConsent");
                String checkCP2 = AllAlertsPage.textNilConsent.getText();
                if (checkCP2.isEmpty()) {
                } else {
                    fail("Consent Value not getting updated");
                }
            }
        } else {
            Allure.step("Consent is not nil as expected");
            Element.click(AllAlertsPage.buttonUpdateConsent, "UpdateConsentBTN");
            Element.select(AllAlertsPage.dropdownConsentReason, "Not a Consent", "Not a Consent");
            Element.enterText(AllAlertsPage.textBoxConsentDescription, "ConsentReason", "Test");
            Element.click(AllAlertsPage.buttonSaveConsent, "SaveConsent");
            String checkCP1 = AllAlertsPage.textNilConsent.getText();
            if (checkCP1.isEmpty()) {
                Allure.step("Consent value is getting updated");
            } else {
                fail("Consent Value not getting updated");
            }
        }
    }

    @When("^Search Alert by Alert ID, CaseID and Alert type \"([^\\\"]*)\"$")
    public void searchAlertByAlertIDAlertTypeAndAlertSource(String alertTypeOrSubType) throws ParseException, InterruptedException {
        Element.click(AllAlertsPage.buttonClear, "Clear");
        Thread.sleep(3000);
        Element.enterText(AllAlertsPage.inputAlertId, "Alert ID", Constants.alertId);
        if (Element.IsDisplayed(AllAlertsPage.plusButtonLinkedTo)) {
            Element.click(AllAlertsPage.plusButtonLinkedTo, "Linked to expan button");
        }
        Element.enterText(AllAlertsPage.inputCaseId, "Case ID", Constants.caseId);
        if (Element.IsDisplayed(AllAlertsPage.plusButtonSupplementaryAttributes)) {
            Element.click(AllAlertsPage.plusButtonSupplementaryAttributes, "Supplementary Attributes expan button");
        }
        Constants.alertType = alertTypeOrSubType;
        Element.select(CreateAlertPage.dropdownTypeOrSubType, "Select Type/Sub Type", alertTypeOrSubType);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        Element.waitForProcessingPopup();
    }

    @When("^Verify whether Alert search results are displayed without any error message$")
    public void verifyTheAlertSearchResults() {
        Element.waitFor(2000);
        String alertId = Element.getText(AllAlertsPage.alertResults);
        if (alertId.equalsIgnoreCase(Constants.alertId)) {
            Allure.step("Alert search resutls are displayed");
        } else {
            fail("Alert search resutls are not displayed");
        }
        if (Element.IsDisplayed(CustomersPage.counterPartyErrorText)) {
            fail("Error message displayed for the alert search");
        }
    }
   
    @Then("^Verify Alert status in matching Alerts \"([^\\\"]*)\"$")
    public void verifyAlertStatus(String status) {
        String getStatus = Element.getText(AllAlertsPage.getAlertStatus);
        if (getStatus.equalsIgnoreCase(status)) {
            Allure.step("Alert status is displayed as expected");
        } else {
            fail("Alert status is not displayed as as expected");
        }
    }
   
    @When("^Select Alert ID from search results$")
    public void selectAlertIdFromResults() {
        Element.waitFor(3000);
        Element.scrolldown();
        Element.click(AllAlertsPage.selectAlertId, "Alert ID link");
        Element.waitFor(2000);
    }
   
    @When("^Verify Alert audit log details \"([^\\\"]*)\"$")
    public void auditLogDtlsStatus(String status) {
        Element.click(AllCasesPage.tabAudit, "Audit");
        Element.waitFor(2000);
        Element.click(AllAlertsPage.inputLastUpdatedBetweenTo, "ToDate");
        Element.click(AllAlertsPage.todayButton, "TodayButton");
        Element.click(AllAlertsPage.buttonSearch, "Search Button");
        Element.waitFor(2000);
        String toStatus = Element.getText(AllAlertsPage.auditToStatus);
        if (toStatus.equalsIgnoreCase(status)) {
            Allure.step("Alert status is displayed in audit log as expected");
        } else {
            fail("Alert status is not displayed as as expected in audit log");
        }
    }
   
    @When("^Click on any graph section and check if results are filtered \"([^\\\"]*)\"$")
    public void verifyGraphFilter(String graph) {
        Element.waitFor(2000);
        if (graph.equalsIgnoreCase("ConsentAlertsDashboard")) {
            Element.scrolldown();
            String intialAlertCount = Element.getText(AllAlertsPage.getTotalAlertsFromDasboard);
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
        if (graph.equalsIgnoreCase("ConsentCasesDashboard")) {
            Element.scrolldown();
            String intialCount = Element.getText(AllAlertsPage.getTotalRecordCount);
            Element.click(AllAlertsPage.grpahUnderInvesConsentCase, "Customer type graph");
            Element.waitFor(2000);
            String CountAfterUpdate = Element.getText(AllAlertsPage.getTotalRecordCount);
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
        if ((graph.equalsIgnoreCase("FMAlertsDashboard")) || (graph.equalsIgnoreCase("CBAlertsDashboard")) || (graph.equalsIgnoreCase("AutoTMAllAlertsDashboard")) || (graph.equalsIgnoreCase("ManualSARAlertsDashboard"))) {
            Element.scrolldown();
            String intialFMAlertCount = Element.getText(AllAlertsPage.getTotalAlertsFromDasboard);
            Element.click(AllAlertsPage.graphNoQueueFMAlertDash, "no queue type graph");
            Element.waitFor(2000);
            String alertFMCountAfterUpdate = Element.getText(AllAlertsPage.getTotalAlertsFromDasboard);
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
        if (graph.equalsIgnoreCase("DetectionDashboard")) {
            Element.scrolldown();
            String intialCount = Element.getText(AllAlertsPage.getTotalRecordCount);
            Element.click(AllAlertsPage.graphHighRiskInstrumentDetectionboard, "High Risk instrument");
            Element.waitFor(2000);
            String CountAfterUpdate = Element.getText(AllAlertsPage.getTotalRecordCount);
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
    public void detailedReportColumnsVerify(String dashboard) {
        List<String> columns = new ArrayList<>();
        List<WebElement> dashboardColumns = driver.findElements(AllAlertsPage.getColumns1);
        for (WebElement headerColumn : dashboardColumns) {
            columns.add(headerColumn.getText().replaceAll("\\s", ""));
        }
        String expectedColumn = null;
        if (dashboard.equalsIgnoreCase("ConsentAlertsDashboard")) {
            expectedColumn = "Latest Consent Timestamp,Initial Consent Timestamp,Alert Identifier,Consent,Main Customer,Customer Type,Type/Sub-Type,Type,Status,Previous Status,Assigned To,Case Identifier,Age in Days (Latest Consent Timestamp)";
        }
        if (dashboard.equalsIgnoreCase("ConsentCasesDashboard")) {
            expectedColumn = "Latest Consent Timestamp,Initial Consent Timestamp,Case Number,Type/Sub-Type,Type,Organization Unit,Consent,Case Creator,Case Assignee,DAML Requested,Case Status,Working Days in DAML Requested/Awaiting Approval,Days in Moratorium,Days in Status";
        }
        if (dashboard.equalsIgnoreCase("FMAlertsDashboard")) {
            expectedColumn = "Created On,Alert Identifier,Main Customer,Customer Type,Type,Status,Previous Status,Assigned To,Case Identifier,Alert Frequency Type Totals,FM Book Entity,Age in Days";
        }
        if (dashboard.equalsIgnoreCase("CBAlertsDashboard")) {
            expectedColumn = "Created On,Alert Identifier,Main Customer,Customer Category,Type,Status,Previous Status,Assigned To,Case Identifier,Alert Frequency Type,Age in Days";
        }
        if (dashboard.equalsIgnoreCase("AutoTMAllAlertsDashboard")) {
            expectedColumn = "Created On,Alert Identifier,Main Customer,Customer Type,Type,Status,Previous Status,Assigned To,Case Identifier,Alert Frequency Type,Age in Days";
        }
        if (dashboard.equalsIgnoreCase("ManualSARAlertsDashboard")) {
            expectedColumn = "Created On,Alert Identifier,Main Customer,Customer Type,Type,Status,Previous Status,Assigned To,Case Identifier,Age in Days";
        }
        if (dashboard.equalsIgnoreCase("DetectionDashboard")) {
            expectedColumn = "Alert Identifier,Date,Detection,Status,Organization Unit,Customer Type,Customer ID,Customer Name";
        }
        expectedColumn = expectedColumn.replaceAll("\\s", "");
        String[] expectedColumnArray = expectedColumn.split(",");
        List<String> expectedColumnList =  new ArrayList<>(Arrays.asList(expectedColumnArray));
        if ((columns.get(0)).contains(expectedColumnList.get(0))) {
        } else {
            fail("First Column is not same.");
        }
        columns.remove(0);
        expectedColumnList.remove(0);
        boolean isEqual = columns.equals(expectedColumnList);
        if (isEqual) {
        } else {
            fail("Column order are not same.");
        }
    }

    @When("^Verify whether user navigated to Alert details page from dashboard$")
    public void navigateToAlertDetailsPageFromDashboard() {
        String alertId = Element.getText(AllAlertsPage.alertIdFromTableFromDashboard);
        Element.click(AllAlertsPage.alertIdFromTableFromDashboard, "Alert ID link");
        Element.waitFor(2000);
        String alertIdFromHeader = Element.getText(AllAlertsPage.alertDetailsHeader);
        if (alertIdFromHeader.contains(alertId)) {
        } else {
            fail("Not Navigated to alert details from dashboard");
        }
    }

    @When("^Verify no audit logs are displayed$")
        public void noAuditLogDtls() {
        Element.click(AllCasesPage.tabAudit, "Audit");
        Element.waitFor(2000);
        Element.click(AllAlertsPage.inputLastUpdatedBetweenTo, "ToDate");
        Element.click(AllAlertsPage.todayButton, "TodayButton");
        Element.click(AllAlertsPage.buttonSearch, "Search Button");
        Element.waitFor(2000);
        if (!Element.IsDisplayed(AllAlertsPage.noRowsFound)) {
            fail("Error message displayed for the alert search");
        }
    }

    @When("^Verify whether user navigated to case details page from dashboard$")
    public void navigateToCaseDetailsPageFromDashboard() {
        String caseId = Element.getText(AllAlertsPage.alertIdFromTableFromDashboard);
        Element.click(AllAlertsPage.alertIdFromTableFromDashboard, "Alert ID link");
        Element.waitFor(2000);
        String caseIdFromHeader = Element.getText(AllAlertsPage.alertDetailsHeader);
        if (caseIdFromHeader.contains(caseId)) {
        } else {
            fail("Not Navigated to case details from dashboard");
        }
    }

    @Then("^Change Alert type and verify \"([^\\\"]*)\"$")
    public void changeAlertTypeAndVerify(String type) {
        Element.select(CreateAlertPage.dropdownAlertType, "Alert Type", type);
        Element.click(CreateAlertPage.buttonSave, "Click Save");
        Element.waitFor(2000);
        String getType = AllAlertsPage.getAlertType.replaceAll("X", type);
        if (driver.findElement(By.xpath("getType")).isDisplayed()) {
            fail("alert type not changed");
        }
    }

    @When("^Navigate commentary and click send notification$")
    public void navigateCommentaryAndClickSendNotification() {
        Element.click(AllAlertsPage.imgButtonContentDropdown, "Contents");
        Element.click(AllAlertsPage.imgButtonAddCommentary, "Commentary");
        Element.click(AllAlertsPage.imageSendNotification, "Send Notifcation");
    }

    @SuppressWarnings("static-access")
    @Then("^Link customer to new Alert \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkCustomerToNewAlert(String customerId, String successMessage, String alertDescription,
            String alertTypeOrSubType, String alertOrgUnit, String reportingSortCode, String e2e, String category,
            String alertReason, String reportedBy, String alertType, String subCategory, String dueDate,
            String bureau, String consent) throws InterruptedException {
        Element.waitFor(2000);
        Element.javaScriptClick(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.javaScriptClick(AllAlertsPage.selectCustomerTab, "Customers");
        Element.click(AllAlertsPage.imgButtonLinkCustomerToAlert, "Link Customer To Alert");
        Element.enterText(CustomersPage.inputCustomerId, "Customer ID", customerId);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.click(CustomersPage.tableCellSelectCustomer, "Customer Name");
        Element.verifyTextContains(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
        Element.enterText(AllAlertsPage.inputCustomerIdFilterBox, "Customer ID", customerId);
        Element.waitForProcessingPopup();
        Element.click(AllAlertsPage.selectCheckBox, "Checkbox");
        Element.click(AllAlertsPage.createNewAlertFromCUstomer, "Create New Alert");
        CreateAlertPageComponents createAlert = new CreateAlertPageComponents();
        createAlert.CreateAlertAndVerify(alertDescription, alertTypeOrSubType, alertOrgUnit, reportingSortCode, e2e,
                category, alertReason, reportedBy, alertType, subCategory, dueDate, bureau, consent);
    }

    @SuppressWarnings("static-access")
    @Then("^Link transaction to new Alert \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkTransactionToNewAlert(String transactionId, String successMessage, String alertDescription,
            String alertTypeOrSubType, String alertOrgUnit, String reportingSortCode, String e2e, String category,
            String alertReason, String reportedBy, String alertType, String subCategory, String dueDate,
            String bureau, String consent) throws InterruptedException {
        Element.waitFor(2000);
        Element.javaScriptClick(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllAlertsPage.listDropdownTransactions, "Transactions");
        Element.click(AllAlertsPage.imgButtonLinkTransactionToAlert, "Link Transaction to the Alert");
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.enterText(TransactionsPage.inputTransactionId, "Transaction ID", transactionId);
        Element.click(TransactionsPage.buttonSearch, "Search");
        WebDriverWait wait = new WebDriverWait(driver, (30));
        wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popupProcessing1));
        Element.javaScriptClick(TransactionsPage.checkboxTransaction, "Select Transaction");
        Element.click(TransactionsPage.imgButtonLinkToCurrentAlert, "Link to current Alert");
        Element.waitFor(2000);
        Element.javaScriptClick(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllAlertsPage.listDropdownTransactions, "Transactions");
        Element.enterText(AllAlertsPage.inputTransactionFilterBox, "Transaction ID", transactionId);
        Element.waitFor(4000);
        Element.verifyText(TransactionsPage.tableCellTransactionId, "Transaction ID", transactionId);
        Element.waitForProcessingPopup();
        Element.click(AllAlertsPage.selectCheckBox, "Checkbox");
        Element.click(AllAlertsPage.createNewAlertFromTransaction, "Create New Alert");
        CreateAlertPageComponents createAlert = new CreateAlertPageComponents();
        createAlert.CreateAlertAndVerify(alertDescription, alertTypeOrSubType, alertOrgUnit, reportingSortCode, e2e,
                category, alertReason, reportedBy, alertType, subCategory, dueDate, bureau, consent);
    }

    @Then("^Make associated party a main subject \"([^\\\"]*)\"$")
    public void makeAssociatedPartyAMainCustomer(String successMessage) throws InterruptedException {
        Element.javaScriptClick(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AssociatedPartiesPage.tabAssociatedParty, "Other Associated Parties");
        String main = Element.getText(AllAlertsPage.makeMainAssociatedPartyLink);
        String mainFlag = Element.getText(AllAlertsPage.tableCellGetMainSubAParty);
        if (main.equals("Make Main") && !mainFlag.equals("Yes")) {
            Element.click(AllAlertsPage.makeMainAssociatedPartyLink, "Make Main");
            Element.verifyTextContains(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
        } else {
            Allure.step("Associated party Already acts as a Main subject");
        }
    }

    @When("^Link counterparty to Alert \"([^\\\"]*)\", \"([^\\\"]*)\"$")
    public void linkCounterPartyToAlert(String id, String orgUnit) {
        Element.javaScriptClick(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AssociatedPartiesPage.tabCounterparty, "Counter Party");
        Element.click(AssociatedPartiesPage.linkCounterparty, "Link Counter Party");
        Element.waitFor(2000);
        Element.click(CustomersPage.buttonClear, "Clear");
        if (id.equals("")) {
            Element.enterText(CounterPartiesPage.inputCounterpartyId, "Counterparty ID", Constants.originatorId);
        } else {
            Element.enterText(CounterPartiesPage.inputCounterpartyId, "Counterparty ID", id);
        }
        if (Element.IsDisplayed(AllCasesPage.expandSupplementary)) {
            Element.click(AllCasesPage.expandSupplementary, "expand supplementary plus button");
        }
        Element.select(AllCasesPage.selectOrgUnit, "Select Org Unit", orgUnit);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.waitFor(2000);
        Element.javaScriptClick(AssociatedPartiesPage.selectCpCheckbox, "Checkbox");
        Element.click(AssociatedPartiesPage.linkToCurrentAlert, "LinkToCurrentAlert");
        Element.waitForProcessingPopup();
    }

    @When("^Make counterparty a main subject \"([^\\\"]*)\"$")
    public void makeCounterPartyAMainSubject(String successMessage) {
        Element.javaScriptClick(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AssociatedPartiesPage.tabCounterparty, "Counter Party");
        Element.waitFor(2000);
        String main = Element.getText(AssociatedPartiesPage.makeMainCp);
        String mainFlag = Element.getText(AssociatedPartiesPage.tableIsMainCp);
        if (main.equals("Make Main") && !mainFlag.equals("Yes")) {
            Element.click(AssociatedPartiesPage.makeMainCp, "Make Main");
            Element.verifyTextContains(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
        } else {
            Allure.step("Counter party Already act as a Main subject");
        }
    }

    @Then("^Link card new Alert \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkCardToNewAlert(String successMessage, String alertDescription,
            String alertTypeOrSubType, String alertOrgUnit, String reportingSortCode, String e2e, String category,
            String alertReason, String reportedBy, String alertType, String subCategory, String dueDate,
            String bureau, String consent) throws InterruptedException {
        Element.waitFor(2000);
        Element.javaScriptClick(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllAlertsPage.listDropdownEntitesCards, "Cards");
        Element.click(AllAlertsPage.imgButtonLinkCardToAlert, "Link Transaction to the Alert");
        Element.click(TransactionsPage.buttonClear, "Clear");
        Element.click(AllAlertsPage.inputIssuedDateCard, "IssuedDate");
        Element.click(AllAlertsPage.todayButton, "TodayButton");
        Element.click(TransactionsPage.buttonSearch, "Search");
        Element.click(AllAlertsPage.selectCard, "Link to current Alert");
        Element.waitFor(2000);
        Element.javaScriptClick(AllAlertsPage.imgButtonEntitiesDropdown, "Entities");
        Element.click(AllAlertsPage.listDropdownEntitesCards, "Cards");
        Element.waitFor(4000);
        Element.click(AllAlertsPage.selectCheckBox, "Checkbox");
        Element.click(AllAlertsPage.createNewAlertFromSelectCards, "Create New Alert");
        CreateAlertPageComponents createAlert = new CreateAlertPageComponents();
        createAlert.CreateAlertAndVerify(alertDescription, alertTypeOrSubType, alertOrgUnit, reportingSortCode, e2e,
                category, alertReason, reportedBy, alertType, subCategory, dueDate, bureau, consent);
    }

    @Then("^Link associated party to Alert from customer details \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void linkAssociatedPartyToAlertFromCustomerDetails(String associatedPartyFirstName, String associatedPartyLastName,
            String successMessage) throws InterruptedException, IOException, ParseException, Throwable {
        Element.javaScriptClick(CustomersPage.subjectTab, "Subjects");
        Element.click(AssociatedPartiesPage.tabAssociatedParty, "Associated Parties");
        Element.javaScriptClick(AllAlertsPage.imgButtonLinkAssociatedPartyToAlert, "Link Associated Party");
        if (!associatedPartyFirstName.equals("") || !associatedPartyLastName.equals("")) {
            String associatedPartyName = associatedPartyFirstName + " " + associatedPartyLastName;
            Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Associated Party Name",
                        associatedPartyName);
        } else {
            String associatedPartyName = Constants.getAssociatedPartyFirstName() + " "
                        + Constants.getAssociatedPartyLastName();
            Element.enterText(AssociatedPartiesPage.inputAssociatedPartyName, "Associated Party Name",
                        associatedPartyName);
        }
        Element.click(AssociatedPartiesPage.buttonSearch, "Search");
        Element.click(AssociatedPartiesPage.tableCellName, "Associated Party Name");
        Element.verifyTextContains(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
    }

    @When("^Click key action \"([^\\\"]*)\"$")
    public void clickKeyAction(String keyAction) {
        String keyActionElement = AllAlertsPage.actionButton.replaceAll("X", keyAction);
        Element.waitFor(2000);
        Element.click(driver.findElement(By.xpath(keyActionElement)), "KeyAction");
    }

    @When("^Select group and matching user \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void selectGroupAndMatchingUser(String group, String matchingUser) {
        Element.waitFor(1000);
        Element.select(AllAlertsPage.dropdownInGroup, "Select Role", group);
        Element.click(AllAlertsPage.buttonSearch, "Search");
        String matchingUserElement = AllAlertsPage.actionButton.replaceAll("X", matchingUser);
        Element.click(driver.findElement(By.xpath(matchingUserElement)), "MatchingUser");
        Element.enterText(AllAlertsPage.textAreaComment, "Comment", "Test");
        Element.click(AllAlertsPage.buttonSave, "save");
    }

    @When("^Navigate to Alert details$")
    public void navigateToAlertDetails() throws Throwable {
        Element.waitFor(2000);
        Element.click(AllAlertsPage.imgAlertDetails, "Aleret Details");
    }

    @Then("^Verify list of key actions \"([^\\\"]*)\"$")
    public void verifyListOfKeyActions(String keyActions) {
        Element.waitFor(1000);
        if (keyActions.contains(",")) {
            String[] KeyActionsArray = keyActions.split(",");
            List<String> KeyActionList = new ArrayList<>(Arrays.asList(KeyActionsArray));
            for (String KeyAction : KeyActionList) {
                String keyAction = AllDisclosuresPage.keyActionStatus.replaceAll("X", KeyAction);
                By expectedKeyAction = By.xpath(keyAction);
                if (driver.findElement(By.xpath(keyAction)).isDisplayed()) {
                    Allure.step(KeyAction + " key action is displayed");
                } else {
                    fail(KeyAction + " key action not displayed");
                }
            }
        } else {
            String keyAction = AllDisclosuresPage.keyActionStatus.replaceAll("X", keyActions);
            By expectedKeyAction = By.xpath(keyAction);
            if (driver.findElement(By.xpath(keyAction)).isDisplayed()) {
                Allure.step(keyActions + " key action is displayed");
            } else {
                fail(keyActions + " key action not displayed");
            }
        }
    }

    @When("^Navigate to Alert audit log details$")
        public void navigateToAlertAuditLogDetails() {
        Element.click(AllCasesPage.tabAudit, "Audit");
        Element.waitFor(2000);
        Element.click(AllAlertsPage.inputLastUpdatedBetweenTo, "ToDate");
        Element.click(AllAlertsPage.todayButton, "TodayButton");
        Element.click(AllAlertsPage.buttonSearch, "Search Button");
        Element.waitFor(2000);
    }

    @When("^Verify from and to status in audit log details \"([^\\\"]*)\",\"([^\\\"]*)\"$")
       public void verifyFromAndToStatusInAuditLogDetails(String fromStatus, String toStatus) {
        String FromToStatus = AllAlertsPage.fromToStatusAuditLog.replaceAll("X", fromStatus).replaceAll("Y", toStatus);
        By fromToStatus = By.xpath(FromToStatus);
        if (driver.findElement(By.xpath(FromToStatus)).isDisplayed()) {
            Allure.step("From and To status displayed in audit log: " + fromStatus + " - " + toStatus);
        } else {
            fail("From and To status not displayed in audit log: " + fromStatus + " - " + toStatus);
        }
    }

    @Then("^Link \"([^\\\"]*)\" customer to Alert \"([^\\\"]*)\"$")
    public void linkCustomerTypeToAlert(String type, String successMessage) throws InterruptedException {
        Element.javaScriptClick(AllAlertsPage.imgButtonSubjectsDropdown, "Subjects");
        Element.click(AllAlertsPage.imgButtonLinkCustomerToAlert, "Link Customer To Alert");
        Element.select(CustomersPage.customerTypeDropDown, "Customer Type", type);
        Element.click(CustomersPage.buttonSearch, "Search");
        Element.click(CustomersPage.tableCellSelectCustomer, "Customer Name");
        Element.verifyTextContains(AllCasesPage.labelSuccessMessage, "Success Message", successMessage);
        Element.waitForProcessingPopup();
    }

    @When("^Verify queue count in manual SAR Alerts dashboard$")
    public void verifyQueueCountInManualSarAlertsDashboard() {
        Element.waitFor(2000);
        Element.scrolldown();
        Element.click(AllAlertsPage.personalToBeInvestigatedgraph, "personalToBeInvestigatedgraph type graph");
        Element.waitFor(2000);
        String totalAlertOfTypeToBeInvestigated = Element.getText(AllAlertsPage.getTotalAlertsFromDasboard);
        if (totalAlertOfTypeToBeInvestigated.equalsIgnoreCase(Constants.QueueSize)) {
            Allure.step("Alert Count in queue matched");
        } else {
            fail("Alert Count in queue not matched");
        }
    }

    @Then("^Verify whether the Alert details are loaded without any error message$")
    public void verifyAlertDetailsLoadedWithoutErrorMessage() {
        if (Element.IsDisplayed(CustomersPage.counterPartyErrorText)) {
            assertTrue(false);
        }
        String Header = Element.getText(AllAlertsPage.alertDetailsHeader);
        if (Header.contains("AML - Manual SAR Alert")) {
        } else {
            fail("Not Navigated to alert details");
        }
    }

    @When("^verify queue count in manual SAR Alerts dashboard decreased by one$")
    public void verifyQueueCountInManualSarAlertsDashboardDecreasedByOne() {
        Element.waitFor(2000);
        Element.scrolldown();
        if (Element.IsDisplayed(AllAlertsPage.personalToBeInvestigatedgraph)) {
            Element.click(AllAlertsPage.personalToBeInvestigatedgraph, "personalToBeInvestigatedgraph type graph");
            Element.waitFor(2000);
            String totalAlertOfTypeToBeInvestigated = Element.getText(AllAlertsPage.getTotalAlertsFromDasboard);
            int size = Integer.parseInt(Constants.QueueSize) - 1;
            Constants.QueueSize = Integer.toString(size);
            if (totalAlertOfTypeToBeInvestigated.equalsIgnoreCase(Integer.toString(size))) {
                Allure.step("Alert Count in queue matched");
            } else {
                fail("Alert Count in queue not matched");
            }
        } else {
            Allure.step("Alert Count in queue matched");
        }
    }

    @Then("^Verify date action comment performed by and reason in Alert audit details \"([^\\\"]*)\", \"([^\\\" ]*)\", \"([^\\\"]*)\", \"([^\\\"]*)\"$")
    public void verifyDateActionCommentPerformedByAndReasonInAlertAuditDetails(String action, String performedBy,String reason,String comment) {
        String date = Element.getText(AllAlertsPage.auditDate);
        LocalDate currentDate = LocalDate.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
        String formattedDate = currentDate.format(formatter);
        if (date.contains(formattedDate)) {
            Allure.step("Date matched in audit log details");
        } else {
            fail("Date matched in audit log details");
        }
        String action = Element.getText(AllAlertsPage.auditAction);
        if (action.equalsIgnoreCase(action)) {
            Allure.step("Action matched in audit log details");
        } else {
            fail("Action not matched in audit log details");
        }
        String comment = Element.getText(AllAlertsPage.auditComment);
        if (comment.contains(comment)) {
            Allure.step("Comment matched in audit log details");
        } else {
        }
        String performedBy = Element.getText(AllAlertsPage.actionPerformedBy).replaceAll("\\s", "").toLowerCase();
        if (performedBy.contains(performedBy.toLowerCase())) {
            Allure.step("User name matched in audit log details");
        } else {
            //fail("User name not matched in audit log details");
        }
        String reason = Element.getText(AllAlertsPage.auditReason);
        if (reason.equalsIgnoreCase(reason)) {
            Allure.step("Reason name matched in audit log details");
        } else {
            fail("Reason not matched in audit log details");
        }
    }

    private CharSequence equalsIgnoreCase(String comment) {
        // TODO Auto-generated method stub
        return null;
    }

    @Then("^Verify Alert linked to the case$")
    public void verifyAlertLinkedToTheCase() {
        String alert = AllAlertsPage.updateTextInPage.replaceAll("X", Constants.alertId);
        By alertId = By.xpath(alert);
        if (driver.findElement(By.xpath(alert)).isDisplayed()) {
            Allure.step("AlertLinkedToTheCase");
        } else {
            fail("AlertNotLinkedToTheCase");
        }
    }

    @When("^Navigate to account details from all subjects tree view$")
    public void navigateToAccountDtls() {
        Element.click(AllAlertsPage.accoutnDtlsTreeView, "AccoutnDtlsTreeView");
        Element.click(AllAlertsPage.accountListTab, "AccountListTab");
    }

    @When("^Link to current Alert$")
    public void linkToCurrentAlert() {
        Element.click(AllAlertsPage.mainActionButton, "Main Action Button");
        Element.click(AllAlertsPage.linktoCurrentAlert, "Linkto Current Alert");
    }

    @Then("^Verify no error message is displayed$")
    public void verifyNoErrorMessageIsDisplayed() {
        Element.waitFor(2000);
        if (!Element.IsDisplayed(AllAlertsPage.linkConsentErrorMsg)) {
            fail("AlertNotLinked");
        } else {
            Allure.step("AlertLinked");
        }
    }

    @Then("^Verify error message is displayed$")
    public void verifyErrorMessageIsDisplayed() {
        Element.waitFor(2000);
        if (Element.IsDisplayed(AllAlertsPage.linkConsentErrorMsg)) {
            fail("AlertNotLinked");
        } else {
            Allure.step("AlertLinked");
        }
    }

    @Then("^Make associated party as evidence \"([^\\\"]*)\"$")
    public void makeAssociatedPartyAsEvidence(String successMessage) throws InterruptedException {
        Element.javaScriptClick(AllAlertsPage.imgButtonSubjects, "Subjects");
        Element.click(AssociatedPartiesPage.associatedPartyTab, "Other Associated Parties");
        Element.click(AllAlertsPage.linkedAsBubble, "LinkedAsBubble");
        Element.waitFor(2000);
        Element.select(AllAlertsPage.linkedAsDropdown, "LinkedAsDropdown", "Evidence");
        Element.click(AllAlertsPage.saveLinkedAsType, "SaveLinkedAsType");
        Element.waitFor(2000);
        String mainFlag = Element.getText(AllAlertsPage.getLinkedAsText);
        if (mainFlag.equals("Evidence")) {
            Allure.step("Associated party Linked as evidence");
        } else {
            fail("Associated party not Linked as evidence");
        }
    }

    @Then("^Make customer as evidence \"([^\\\"]*)\"$")
    public void makeCustomerAsEvidence(String successMessage) throws InterruptedException {
        Element.javaScriptClick(AllAlertsPage.imgButtonSubjects, "Subjects");
        Element.click(AssociatedPartiesPage.customersTab, "Customers");
        Element.click(AllAlertsPage.linkedAsBubble, "LinkedAsBubble");
        Element.waitFor(2000);
        Element.select(AllAlertsPage.linkedAsDropdown, "LinkedAsDropdown", "Evidence");
        Element.click(AllAlertsPage.saveCustomerLinkedType, "SaveLinkedAsType");
        Element.waitFor(2000);
        String mainFlag = Element.getText(AllAlertsPage.getLinkedAsText);
        if (mainFlag.equals("Evidence")) {
            Allure.step("Customer Linked as evidence");
        } else {
            fail("Customer not Linked as evidence");
        }
    }

    @Then("^Make counterparty as evidence \"([^\\\"]*)\"$")
    public void makeCounterPartyAsEvidence(String successMessage) throws InterruptedException {
        Element.javaScriptClick(AllAlertsPage.imgButtonSubjects, "Subjects");
        Element.click(AssociatedPartiesPage.counterpartyTab, "counterPartyTab");
        Element.click(AllAlertsPage.linkedAsBubble, "LinkedAsBubble");
        Element.waitFor(2000);
        Element.select(AllAlertsPage.linkedAsDropdown, "LinkedAsDropdown", "Evidence");
        Element.click(AllAlertsPage.saveCpLinkedType, "SaveLinkedAsType");
        Element.waitFor(2000);
        String mainFlag = Element.getText(AllAlertsPage.getLinkTextCp);
        if (mainFlag.equals("Evidence")) {
            Allure.step("Assosiate party Linked as evidence");
        } else {
            fail("Assosiate party not Linked as evidence");
        }
    }

    @When("^Make customer a main subject \"([^\\\"]*)\"$")
    public void makeCustomerAMainSubject(String successMessage) {
        Element.javaScriptClick(AllAlertsPage.imgButtonSubjects, "Subjects");
        Element.click(AllAlertsPage.selectCustomerFromDropDown, "Customers");
        Element.waitFor(2000);
        Element.click(AllAlertsPage.linkedAsBubble, "LinkedAsBubble");
        Element.waitFor(2000);
        Element.select(AllAlertsPage.linkedAsDropdown, "LinkedAsDropdown", "Main Subject");
        Element.click(AllAlertsPage.saveCustomerMainSub, "SaveType");
        Element.waitFor(2000);
        String mainFlag = Element.getText(AllAlertsPage.getLinkType);
        if (mainFlag.equals("Main Subject")) {
            Allure.step("Customer linked as main");
        } else {
            fail("Customer not linked as main");
        }
    }

    @When("^Navigate to unlocked Alert details page$")
    public void navigateToUnlockedAlertDetailsPage() {
        Element.waitFor(1000);
        boolean unlocked = false;
        int i = 1;
        selectAlert(i);
        Element.waitFor(1000);
        unlocked = Element.IsDisplayed(AllAlertsPage.lockedMsg);
        while (unlocked == true) {
            Element.click(AllAlertsPage.buttonBackLink, "Back");
            Element.waitFor(2000);
            selectAlert(i);
            unlocked = Element.IsDisplayed(AllAlertsPage.lockedMsg);
            i++;
        }
    }

    public void selectAlert(Integer i) {
        JavascriptExecutor je = (JavascriptExecutor) driver;
        String moveToAlert = AllAlertsPage.moveToAlertDetails.replaceAll("X", Integer.toString(i));
        WebElement tableresults = driver.findElement(By.xpath(moveToAlert));
        je.executeScript("arguments[0].scrollIntoView(true);", tableresults);
        String selectAlert = AllAlertsPage.selectAlert.replaceAll("X", Integer.toString(i));
        driver.findElement(By.xpath(selectAlert)).click();
    }

    @When("^Click Case ID under people and dates section$")
    public void clickCaseIdUnderPeopleAndDatesSection() {
        Element.click(AllAlertsPage.alertManTab,"Alert Mang Tab");
        Element.click(AllAlertsPage.expandPeopleAndDates,"Expand People And Dates");
        Element.click(AllAlertsPage.selectCaseFromAlertManTab,"select Case");
    }

    @Then("^Verify error message CGF-81002 is not displayed$")
    public void verifyErrorMsgIsNotDisplayed() {
        if (Element.IsDisplayed(AllAlertsPage.errorMsg)) {
            Allure.step("Error message displayed on selecting case id from alert management tab");
        }
    }

    @When("^Click key action if available \"([^\\\"]*)\"$")
    public void clickKeyActionIfAvailable(String keyAction) {
        String keyActionElement = AllAlertsPage.actionButton.replaceAll("X", keyAction);
        By keyAction = By.xpath(keyActionElement);
        Element.waitFor(2000);
        if (driver.findElement(By.xpath(keyActionElement)).isDisplayed()) {
            Element.click(driver.findElement(By.xpath(keyActionElement)), "KeyAction");
        }
    }

    @Then("^Verify whether AP hyperlinked as main customer \"([^\"]*)\",\"([^\"]*)\"$")
    public void verifyWhetherAPHyperlinkedAsMainCustomer(String associatedPartyFirstName,
            String associatedPartyLastName) {
        String alertLink = AllAlertsPage.linkConsentAlertId.replaceAll("X", Constants.alertId);
        Element.waitFor(2000);
        By alertIdLink = By.xpath(alertLink);
        String APName = associatedPartyFirstName + " " + associatedPartyLastName;
        String asPartyAsMainCus = AllAlertsPage.asPartyAsCus.replaceAll("X", Constants.alertId).replaceAll("Y",
                APName);
        By APAsMainCus = By.xpath(asPartyAsMainCus);
        Element.click(driver.findElement(By.xpath(asPartyAsMainCus)), "AP displayed");
        Element.waitFor(1000);
        String alertDetails = AllAlertsPage.AlertDetailsAlertId.replaceAll("X", Constants.alertId);
        By alertIdDetails = By.xpath(alertLink);
        if (!(driver.findElement(By.xpath(alertDetails)).isDisplayed())) {
            fail("AP details not present");
        }
        Element.click(AllAlertsPage.backToconsentAlert, "back navigation");
        Element.waitFor(1000);
    }

    @When("^Make a note of Alert ID$")
    public void makeANoteOfAlertId() {
        String getAlertID = Element.getText(AllAlertsPage.getHeadingText);
        String regex = ".*:\\s*(.*)";
        Pattern pattern = Pattern.compile(regex);
        Matcher matcher = pattern.matcher(getAlertID);
        if (matcher.find()) {
            String extractedText = matcher.group(1).trim();
            String[] splitText = extractedText.split("\\s+", 2);
            if (splitText.length >= 2) {
                String finalOutput = splitText[0];
                Constants.alertId = finalOutput;
            } else {
            }
        } else {
            fail("AlertId Not extracted");
        }
    }

    @Then("^Verify whether customer name is hyperlinked as main subject$")
    public void verifyWhetherCustomerHyperlinkedAsMainSubject() {
        String getCustomer = AllAlertsPage.getCusName.replaceAll("X", Constants.alertId);
        String name = driver.findElement(By.xpath(getCustomer)).getText();
        String hyperlink = AllAlertsPage.cusNameHyperlink.replaceAll("X", Constants.alertId);
        Element.scrolldown();
        Element.javaScriptClick(driver.findElement(By.xpath(hyperlink)), "customer link");
        Element.waitFor(1000);
        String cusDtls = AllAlertsPage.AlertDetailsAlertId.replaceAll("X", name);
        By cusDtlsHeader = By.xpath(cusDtls);
        if (driver.findElement(By.xpath(cusDtls)).isDisplayed()) {
            fail("Customer details not present");
        }
        Element.click(AllAlertsPage.backToconsentAlert, "back navigation");
        Element.waitFor(1000);
    }
}