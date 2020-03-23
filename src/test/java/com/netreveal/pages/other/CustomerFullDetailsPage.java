package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.util.ArrayList;
import java.util.List;

public class CustomerFullDetailsPage extends CommonNetRevealPage<CustomerFullDetailsPage> {
    public static CustomerFullDetailsPage initCorporateCustomerFullDetailsPage() {
        return new CustomerFullDetailsPage().get();
    }

    public List<String> getFieldsList() {
        By xpath = By.xpath("//form[@name = 'INS_FullCustomerRecordPersonalForm']//label");
        List<String> listOfFields = new ArrayList<>();
        List<WebElement> listOfWebElements = driver.findElements(xpath);
        for (WebElement webElement : listOfWebElements) {
            listOfFields.add(webElement.getText());
        }
        return listOfFields;
    }

    public List<String> getTabsList() {
        By xpath = By.xpath("//div[@id = 'outerSectionEIM_SubjectDetAlertsHeadAlerts']/div//li/a");
        List<String> listOfTabs = new ArrayList<>();
        List<WebElement> listOfWebElements = driver.findElements(xpath);
        for (WebElement webElement : listOfWebElements) {
            listOfTabs.add(webElement.getText());
        }
        return listOfTabs;
    }
}