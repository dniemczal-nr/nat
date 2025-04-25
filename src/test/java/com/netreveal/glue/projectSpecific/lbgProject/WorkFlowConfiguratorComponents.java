package com.netreveal.glue.projectSpecific.lbgProject;

import java.util.List;

import org.junit.Assert;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

public class WorkflowConfiguratorComponents extends Common {

    @When("^Navigate to edit status code$")
    public void navigateToEditStatusCode() throws Throwable {
        Element.click(WorkflowConfigurator.tabStatusCode, "StatusCode");
        Element.click(WorkflowConfigurator.tableStatusCodesCode,"status code");
    }

    @When("^Filter elements by element code \"([^\"]*)\"$")
    public void filterElementsBy(String elementCode) throws Throwable {
        Element.click(WorkflowConfigurator.buttonClear, "clear");
        Element.enterText(WorkflowConfigurator.inputElementCode, "ElementCode", elementCode);
        Element.click(WorkflowConfigurator.buttonFilter, "Filter");
    }

    @Then("^Verify element code \"([^\"]*)\" and element name \"([^\"]*)\" available$")
    public void verifyElementCodeAndElementNameAvailable(String elementCode, String elementName) throws Throwable {
        Element.click(WorkflowConfigurator.buttonClear, "clear");
        Element.enterText(WorkflowConfigurator.inputElementCode, "ElementCode", elementCode);
        Element.enterText(WorkflowConfigurator.inputElementName, "Elementstatus", elementName);
        Element.click(WorkflowConfigurator.buttonFilter, "Filter");
        Element.click(WorkflowConfigurator.tabStatusCode, "StatusCode");
        List<WebElement> statusCode = Element.getListOfAllElements(WorkflowConfigurator.tableStatusCodesCode);
        Assert.assertTrue(statusCode.size() >= 1);
    }

    @SuppressWarnings("deprecation")
    @Then("^Verify status codes \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" are available$")
    public void verifyStatusCodesAvailable(String statusCode1, String statusCode2, String statusCode3, String statusCode4) throws Throwable {
        Element.click(WorkflowConfigurator.tabStatusCode, "StatusCode");
        WebDriverWait wait = new WebDriverWait(driver, (60));
        wait.until(ExpectedConditions.visibilityOfAllElementsLocatedBy(getByFromElement(
                WorkflowConfigurator.tableStatusCodesCode)));
        List<WebElement> statusCode = Element.getListOfAllElements(WorkflowConfigurator.tableStatusCodesCode);
        String[] expected = { statusCode1, statusCode2, statusCode3, statusCode4 };
        int count = 0;
        for (int i = 0; i < statusCode.size(); i++) {
            for (int j = 0; j < expected.length; j++) {
                if (statusCode.get(i).getText().equalsIgnoreCase(expected[j])) {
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

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" values are available$")
    public void verifyValuesAreAvailable(String applicationLabel, String applicationDropdown, String code, String name, String resourceKey) throws Throwable {
        Assert.assertEquals(applicationLabel,Element.getText(WorkflowConfigurator.labelApplication));
        Assert.assertEquals(applicationDropdown,Element.getSelectedDropdownValue(WorkflowConfigurator.dropdownApplication));
        Assert.assertEquals(code,Element.getTextByValue(WorkflowConfigurator.inputCode));
        Assert.assertEquals(name,Element.getTextByValue(WorkflowConfigurator.inputName));
        Assert.assertEquals(resourceKey,Element.getTextByValue(WorkflowConfigurator.inputResourceKey));
    }
}