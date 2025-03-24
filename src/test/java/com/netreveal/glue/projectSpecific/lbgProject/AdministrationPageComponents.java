package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;

import java.util.List;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

public class AdministrationPageComponents extends Common {

    @Then("^Verify \"([^\"]*)\",\"([^\"]*)\" values present in ParameterValue ddn$")
    public void verifyValuesPresentInParameterValueDdn(String firstExpectedValue, String secondExpectedValue) throws Throwable {
        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='DISCLOSURE_FILING_TYPE']//option"));
        String[] values = { firstExpectedValue, secondExpectedValue };
        int count = 0;
        for (int i = 0; i < elements.size(); i++) {
            for (int j = 0; j < values.length; j++) {
                if (elements.get(i).getText().contains(values[j])) {
                    count++;
                }
            }
        }
        assertTrue(count == 2);
    }

    @When("^Select \"([^\"]*)\" in ddn$")
    public void selectInDdn(String parameterValue) throws Throwable {
        Element.select(AdministrationPage.dropdownParameterFillingValue, "ParameterValue", parameterValue);
        Element.javaScriptClick(AdministrationPage.buttonSave, "Save");
    }

    @When("^Search \"([^\"]*)\"$")
    public void search(String searchTerm) throws Throwable {
        Element.enterText(AdministrationPage.inputParameter, "Parameter", searchTerm);
        Element.javaScriptClick(AdministrationPage.buttonSubmit, "submit");
    }

    @When("^Verify in edit system parameter \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" label \\$ close save button is present$")
    public void verifyInEditSystemParameterLabelCloseSaveButtonIsPresent(String parameter, String value, String description) throws Throwable {
        Element.javaScriptClick(AdministrationPage.imgEdit, "Edit");
        String label1 = driver.findElement(By.xpath("(//label[text()='Parameter'])[2]")).getText().trim();
        String label2 = driver.findElement(By.xpath("//label[text()='Value']")).getText().trim();
        String label3 = driver.findElement(By.xpath("//label[text()='Description']")).getText().trim();
        assertEquals(label1, parameter);
        assertEquals(label2, value);
        assertEquals(label3, description);
        boolean save = Element.IsDisplayed(AdministrationPage.buttonSave);
        boolean close = Element.IsDisplayed(AdministrationPage.buttonClose);
        assertTrue(save && close);
        Element.javaScriptClick(AdministrationPage.buttonClose, "close");
    }

    @When("^Update the parameter \"([^\"]*)\"$")
    public void updateTheParameter(String value) throws Throwable {
        Element.javaScriptClick(AdministrationPage.imgEdit, "Edit");
        Element.clearText(AdministrationPage.inputValue);
        Element.enterText(AdministrationPage.inputValue, "Value", value);
        Element.javaScriptClick(AdministrationPage.buttonSave, "save");
    }

    @When("^Navigate To Reports Tab$")
    public void navigateToReportsTab() throws Throwable {
        Element.click(AdministrationPage.tabReports, "Reports");
    }

    @Then("^verify delete button is enabled$")
    public void verifyDeleteButtonIsEnabled() throws Throwable {
        Constants.number = Element.getText(AdministrationPage.tableReportId);
        Element.click(AdministrationPage.buttonDelete, "Delete");
        Element.click(AdministrationPage.buttonOk, "ok");
        List<WebElement> list = Element.GetListOfAllElements(AdministrationPage.tableReportId1);
        boolean flag = true;
        for (WebElement x : list) {
            if (x.getText().equals(Constants.number)) {
                flag = false;
                break;
            }
        }
        assertTrue(flag);
    }

    @When("^Search for users \"([^\"]*)\",\"([^\"]*)\" in Manage Subscribers$")
    public void searchForUsersInManageSubscribers(String userName, String inGroup) throws Throwable {
        Element.enterText(AdministrationPage.inputUserName, "UserName", userName);
        Element.select(AdministrationPage.dropdownInGroup, "InGroup", inGroup);
        Element.click(AllDisclosuresPage.buttonSearch, "search");
    }

    @Then("^Verify matching user \"([^\"]*)\" is displayed$")
    public void verifyMatchingUserIsDisplayed(String userName) throws Throwable {
        String name = Element.getText(AdministrationPage.tableName);
        assertTrue(userName.equalsIgnoreCase(name));
        Element.click(AdministrationPage.tableName, "table_name");
    }

    @Then("^Subscribe \"([^\"]*)\"$")
public void subscribe(String name) throws Throwable {
        List<WebElement> checkbox = driver.findElements(AdministrationPage.checkboxTableSubscriber1);
        List<WebElement> queuenames = driver.findElements(AdministrationPage.tableNameSubscriber1);
        for (int i = 0; i < queuenames.size(); i++) {
            int m = i + 1;
            String text = queuenames.get(i).getText();
            if (text.equalsIgnoreCase(name)) {
                checkbox.get(i).click();
            }
            if (name.equals(" ")) {
                checkbox.get(i).click();
                Element.click(AdministrationPage.buttonSubscribe, "subscribe");
            }
        }
        Element.click(AdministrationPage.buttonSubscribe, "subscribe");
    }

    @Then("^Unsubscribe \"([^\"]*)\"$")
public void unsubscribe(String name) throws Throwable {
        List<WebElement> checkbox = driver.findElements(AdministrationPage.checkboxTableUnsubscriber1);
        List<WebElement> queuenames = driver.findElements(AdministrationPage.tableNameUnsubscriber1);
        for (int i = 0; i < queuenames.size(); i++) {
            String text = queuenames.get(i).getText();
            if (text.equalsIgnoreCase(name)) {
                checkbox.get(i).click();
            }
            if (name.equals("")) {
                checkbox.get(i).click();
                Element.click(AdministrationPage.buttonUnsubscribe, "Unsubscribe,");
            }
        }
        Element.click(AdministrationPage.buttonUnsubscribe, "Unsubscribe,");
    }
}