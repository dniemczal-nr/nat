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

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;

public class Reusable extends Common {
    public static void createFileIfNotFound()
    {
        try {
            File file = new File("./Test.txt");
            if (file.createNewFile()) {
                PrintWriter writer = new PrintWriter(file, "UTF-8");
                writer.println("The first line");
                writer.println("The second line");
                writer.close();
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public static void verifySerachResultsInTable(WebElement tableColumn, String expectedData, String label, String tableName) {
        Element.scrolldown();
        List<WebElement> searchTableRows = tableColumn.findElements(By.tagName("tr"));
        boolean typeFound = false;
        for (WebElement searchTableRow : searchTableRows) {
            String type = searchTableRow.getText();
            if (type.equals(expectedData)) {
                typeFound = true;
            } else {
                typeFound = false;
                fail(tableName + " Marked against " + label + ":" + expectedData + " not displayed to the user:Actual:" + type);
                break;
            }
        }
        if (typeFound) {
            Allure.step(tableName + "Marked against " + label + ":" + expectedData + " successfully displayed to the user");
        } else {
            fail(tableName + " Marked against " + label + ":" + expectedData + " not displayed to the user");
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


    public static void verifySearchResultsInTableIgnoreCase(WebElement tableColumn, String expectedData, String label, String tableName) {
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
            Allure.step(tableName + " Marked against " + label + ":" + expectedData + " successfully displayed to the user");
        } else {
            fail(tableName + " Marked against " + label + ":" + expectedData + " not displayed to the user");
        }
    }

    public static void verifyDatesInSerachResultsTable(WebElement tableColumn, String expectedData, String label, String tableName) throws ParseException {
        SimpleDateFormat format = new SimpleDateFormat("dd/MM/yyyy");
        String[] date = expectedData.split("-");
        Date fromDate = format.parse(date[0]);
        Date toDate = null;
        if (date.length == 2) {
            toDate = format.parse(date[1]);
        } else {
            toDate = format.parse(format.format(Calendar.getInstance().getTime()));
        }
        List<WebElement> searchTableRows = tableColumn.findElements(By.tagName("tr"));
        boolean dateFound = false;
        for (WebElement searchTableRow : searchTableRows) {
            String tabledate = searchTableRow.getText();
            Date createdDate = format.parse(tabledate);
            if (createdDate.compareTo(fromDate) >= 0 && createdDate.compareTo(toDate) <= 0) {
                dateFound = true;
            } else {
                dateFound = false;
                break;
            }
        }
        if (dateFound) {
            Allure.step(tableName + " Marked against  Created Between:" + expectedData + " successfully displayed to the user");
        } else {
            fail(tableName + " Marked againstCreated Between:" + expectedData + " not displayed to the user");
        }
    }

    public static void sendSummayReportViaEmail(String filepath) {
        driver.get("https://mail.service.group/owa/");
        driver.findElement(By.xpath("//a[contains(text(),'New Message')]")).click();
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

