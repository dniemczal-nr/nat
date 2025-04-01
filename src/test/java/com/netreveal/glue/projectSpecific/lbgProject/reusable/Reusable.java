package com.netreveal.glue.projectSpecific.lbgProject.reusable;

import static org.junit.Assert.fail;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.List;

import io.qameta.allure.Allure;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

//import com.cucumber.listener.Reporter;
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

//import SeleniumHelper.SeleniumHelper;
//import SupportLibraries.CRAFT_Report;
//import SupportLibraries.CRAFT_Report.Status;
//import commonFunctions.Common;

public class Reusable extends Common{
    public static void createFileIfNotFound()
    {
        try {

              File file = new File("./Test.txt");

              if (file.createNewFile()){
                System.out.println("File is created!");
                PrintWriter writer = new PrintWriter(file, "UTF-8");
                writer.println("The first line");
                writer.println("The second line");
                writer.close();
              }else{
                System.out.println("File already exists.");
              }

            } catch (IOException e) {
              e.printStackTrace();
        }
    }
    public static void verifySerachResultsInTable(WebElement tableColumn, String expectedData, String label, String tablename) {

        Element.scrolldown();
        List<WebElement> searchTableRows = tableColumn.findElements(By.tagName("tr"));

        boolean typeFound = false;
        for (WebElement searchTableRow : searchTableRows) {
            String type = searchTableRow.getText();


            if (type.equals(expectedData)) {
                typeFound = true;
            } else {
                typeFound = false;
                fail(tablename + " Marked against " + label + ":" + expectedData + " not displayed to the user:Actual:" + type); //modified by BAE
                //CRAFT_Report.LogInfo("Verify Search Result", tablename+" Marked against " +label+":"+expectedData+ " not displayed to the user:Actual:"+type, Status.FAIL);
                break;
            }

        }

        if (typeFound) {
            Allure.step(tablename + "Marked against " + label + ":" + expectedData + " successfully displayed to the user"); //modified by BAE
            //CRAFT_Report.LogInfo("Verify Search Result", tablename+" Marked against " +label+":"+expectedData+ " successfully displayed to the user", Status.PASS);
            //Customers marked against chosen Tax Number successfully displayed to the user
        } else {
            fail(tablename + " Marked against " + label + ":" + expectedData + " not displayed to the user"); //modified by BAE
            //CRAFT_Report.LogInfo("Verify Search Result", tablename+" Marked against " +label+":"+expectedData+ " not displayed to the user", Status.FAIL);
        }
    }

    public static void verifySearchResultsInTable(WebElement contextElement, By columnLocator, String expectedData, String label, String tableName) {
        Element.scrolldown();
        List<WebElement> searchTableRows = contextElement.findElements(columnLocator);

        boolean typeFound = false;
        for (WebElement row : searchTableRows) {
            String type = row.getText();

            if (type.equals(expectedData)) {
                typeFound = true;
            } else {
                typeFound = false;
                fail(tableName + " Marked against " + label + ":" + expectedData + " not displayed to the user: Actual: " + type);
                break;
            }
        }

        if (typeFound) {
            Allure.step(tableName + " Marked against " + label + ":" + expectedData + " successfully displayed to the user");
        } else {
            fail(tableName + " Marked against " + label + ":" + expectedData + " not displayed to the user");
        }
    }


    public static void verifySearchResultsInTableIgnoreCase(WebElement tableColumn, String expectedData, String label, String tablename) {
        Element.scrolldown();
        List<WebElement> searchTableRows = tableColumn.findElements(By.tagName("tr"));

        boolean typeFound = false;
        for (WebElement searchTableRow : searchTableRows) {
            String type = searchTableRow.getText();
            if (type.equalsIgnoreCase(expectedData)) {
                typeFound = true;
            } else {
                typeFound = false;
                break;
            }

        }

        if (typeFound) {
            Allure.step(tablename + " Marked against " + label + ":" + expectedData + " successfully displayed to the user"); //modified by BAE
            //CRAFT_Report.LogInfo("Verify Search Result", tablename+" Marked against " +label+":"+expectedData+ " successfully displayed to the user", Status.PASS);
            //Customers marked against chosen Tax Number successfully displayed to the user
        } else {
            fail(tablename + " Marked against " + label + ":" + expectedData + " not displayed to the user"); //modified by BAE
            //CRAFT_Report.LogInfo("Verify Search Result", tablename+" Marked against " +label+":"+expectedData+ " not displayed to the user", Status.FAIL);
        }
    }

    public static void verifyDatesInSerachResultsTable(WebElement tableColumn, String expectedData, String label, String tablename) throws ParseException {
        SimpleDateFormat format = new SimpleDateFormat("dd/MM/yyyy");
        String[] date = expectedData.split("-");
        Date fromDate = format.parse(date[0]);
        Date toDate = null;
        if (date.length == 2) {
            toDate = format.parse(date[1]);
        } else {
            toDate = format.parse(format.format(Calendar.getInstance().getTime()));
        }

        // Element.enterText(AllAlertsPage.input_Created_Between_From, "Created Between From Date", format.format(fromDate));
        // Element.enterText(AllAlertsPage.input_Created_Between_To, "Created Between To Date", format.format(toDate));
        // Element.click(AllAlertsPage.btn_Search, "Search");
        // JavascriptExecutor jse = (JavascriptExecutor)driver;
        // jse.executeScript("window.scrollTo(0, document.body.scrollHeight)", "");

        List<WebElement> searchTableRows = tableColumn.findElements(By.tagName("tr"));

        boolean dateFound = false;
        for (WebElement searchTableRow : searchTableRows) {
            String tabledate = searchTableRow.getText();
            Date createdDate = format.parse(tabledate);
            System.out.println(createdDate);
            System.out.println(fromDate + " " + toDate);

            if (createdDate.compareTo(fromDate) >= 0 && createdDate.compareTo(toDate) <= 0) {
                dateFound = true;
            } else {
                dateFound = false;
                break;
            }

        }

        if (dateFound) {
            Allure.step(tablename + " Marked against  Created Between:" + expectedData + " successfully displayed to the user"); //modified by BAE
            //CRAFT_Report.LogInfo("Verify Search Result", tablename+" Marked against  Created Between:"+CreatedDates+ " successfully displayed to the user", Status.PASS);
            //Customers marked against chosen Tax Number successfully displayed to the user
        } else {
            fail(tablename + " Marked againstCreated Between:" + expectedData + " not displayed to the user"); //modified by BAE
            //CRAFT_Report.LogInfo("Verify Search Result", tablename+" Marked againstCreated Between:"+CreatedDates+ " not displayed to the user", Status.FAIL);
        }
    }

    public static void sendSummayReportViaEmail(String filepath) {
        driver.get("https://mail.service.group/owa/");
        driver.findElement(By.xpath("//a[contains(text(),'New Message')]")).click();
        //driver.findElement(By.xpath("//input[@name='txtto']")).sendKeys("Yosuva.Arulanthu@lloydsbanking.com;Anand.Lnu@lloydsbanking.com;Vimal.Ali1@lloydsbanking.com");
        driver.findElement(By.xpath("//input[@name='txtto']")).sendKeys("Yosuva.Arulanthu@lloydsbanking.com;");
        driver.findElement(By.xpath("//input[@name='txtsbj']")).sendKeys("Automated Email:Test Automation Execution Report");
        driver.findElement(By.xpath("//textarea[@name='txtbdy']")).sendKeys("Please find the attached Test automation execution summary.\n This is an automated email from Remote execution machine.Please ignore");
        driver.findElement(By.xpath("//img[contains(@src,'attach.gif')]")).click();
        driver.findElement(By.xpath("//input[@name='attach']")).sendKeys(filepath);
        driver.findElement(By.xpath("//input[@name='attachbtn']")).click();
        driver.findElement(By.xpath("//a[@id='lnkHdrdone']")).click();
        driver.findElement(By.xpath("//a[contains(text(),'Send')]")).click();
    }
}

