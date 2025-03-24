package com.netreveal.glue.projectSpecific.lbgProject;

//import java.time.Duration;

import java.util.List;

import org.junit.Assert;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

//import com.netreveal.pageobjects.WorkFlowConfigurator;
//import com.netreveal.resuable.Element;
//
//import commonFunctions.Common;
//import cucumber.api.java.en.Then;
//import cucumber.api.java.en.When;

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
//import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;


public class WorkFlowConfiguratorComponents extends Common {
    @When("^Navigate to Edit Status Code$")
    public void navigateToEditStatusCode() throws Throwable {
        Element.click(WorkFlowConfigurator.tab_statusCode, "StatusCode");
        Element.click(WorkFlowConfigurator.table_statusCodes_code, "status code");


    }

    @When("^Filter Elements by \"([^\"]*)\"$")
    public void filterElementsBy(String arg1) throws Throwable {
        Element.click(WorkFlowConfigurator.button_Clear, "clear");
        Element.enterText(WorkFlowConfigurator.input_ElementCode, "ElementCode", arg1);
        Element.click(WorkFlowConfigurator.button_Filter, "Filter");


    }

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\" available$")
    public void verifyAvailable(String arg1, String arg2) throws Throwable {
        Element.click(WorkFlowConfigurator.button_Clear, "clear");
        Element.enterText(WorkFlowConfigurator.input_ElementCode, "ElementCode", arg1);
        Element.enterText(WorkFlowConfigurator.input_ElementName, "Elementstatus", arg2);
        Element.click(WorkFlowConfigurator.button_Filter, "Filter");

        Element.click(WorkFlowConfigurator.tab_statusCode, "StatusCode");
        List<WebElement> statusCode = Element.getListOfAllElements(WorkFlowConfigurator.table_statusCodes_code);
        Assert.assertTrue(statusCode.size() >= 1);

    }


    @SuppressWarnings("deprecation")
    @Then("^Verify the status codes \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" and \"([^\"]*)\"$")
    public void verifyTheStatusCodesAnd(String arg1, String arg2, String arg3, String arg4) throws Throwable {
        Element.click(WorkFlowConfigurator.tab_statusCode, "StatusCode");
        WebDriverWait wait = new WebDriverWait(driver, (60));
        wait.until(ExpectedConditions.visibilityOfAllElements(WorkFlowConfigurator.table_statusCodes_code));
        List<WebElement> statusCode = Element.getListOfAllElements(WorkFlowConfigurator.table_statusCodes_code);
        String [] expected = {arg1, arg2, arg3, arg4};
        int count = 0;
        for (int i = 0; i < statusCode.size(); i++) {
            for (int j = 0; j < expected.length; j++) {
                if (statusCode.get(i).getText().equalsIgnoreCase(expected[j])) {
                    System.out.println(expected[j]);
                    count++;
                }

            }
        }
        if (count == 4) {
            Assert.assertTrue(true);
        } else {
            Assert.assertTrue(false);
        }
    }


    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" values$")
    public void verifyValues(String arg1, String arg2, String arg3, String arg4, String arg5) throws Throwable {
        Assert.assertEquals(arg1, Element.getText(WorkFlowConfigurator.label_Application));
        Assert.assertEquals(arg2, Element.getSelectedDropdownValue(WorkFlowConfigurator.ddn_Application));
        Assert.assertEquals(arg3, Element.getTextByValue(WorkFlowConfigurator.input_code));
        Assert.assertEquals(arg4, Element.getTextByValue(WorkFlowConfigurator.input_name));
        Assert.assertEquals(arg5, Element.getTextByValue(WorkFlowConfigurator.input_resource_key));

    }


}