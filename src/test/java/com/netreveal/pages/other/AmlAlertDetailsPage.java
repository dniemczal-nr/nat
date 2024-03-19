package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

public class AmlAlertDetailsPage extends CommonNetRevealPage<AmlAlertDetailsPage> {

    @FindBy(xpath = "//input[contains(@name, 'CREATED_ON')]")
    WebElement createdOnDate;

    @FindBy(xpath = "//input[contains(@name, 'DUE_TIMESTAMP')]")
    WebElement dueDate;
    
    public static AmlAlertDetailsPage initAmlAlertDetailsPage() {
        return new AmlAlertDetailsPage().get();
    }

    public String getCreatedOnDate() {
        //skipping hours
        //example:
        //full String: 06/03/2024 23:36:19
        //returns: 06/03/2024
        SimpleDateFormat inputFormat = new SimpleDateFormat("MM/dd/yyyy hh:mm:ss");
        SimpleDateFormat outputFormat = new SimpleDateFormat("MM/dd/yyyy");

        try {
            Date date = inputFormat.parse(createdOnDate.getAttribute("value"));
            return outputFormat.format(date);
        } catch (ParseException e) {
            e.printStackTrace();
            return null;
        }
    }

    public String getDueDate() {
        return dueDate.getAttribute("value");
    }
}