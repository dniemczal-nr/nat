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
    public void verifyValuesPresentInParameterValueDdn(String arg1, String arg2) throws Throwable {
        //TODO rename arguments
        List<WebElement> elements = driver.findElements(By.xpath("//select[@name='DISCLOSURE_FILING_TYPE']//option"));
        String[] values = { arg1, arg2 };
        int count = 0;
        for (int i = 0; i < elements.size(); i++) {
            for (int j = 0; j < values.length; j++) {
                if (elements.get(i).getText().contains(values[j])) {
                    System.out.println(values[j]);
                    count++;
                }

            }
        }
        assertTrue(count == 2);
    }

    @When("^Select \"([^\"]*)\" in ddn$")
    public void selectInDdn(String arg1) throws Throwable {
        //TODO rename arguments
        Element.select(AdminstrationPage.ddn_ParameterFillingValue, "ParameterValue", arg1);
        Element.javaScriptClick(AdminstrationPage.btn_Save, "Save");

    }

    @When("^Search \"([^\"]*)\"$")
    public void search(String arg1) throws Throwable {
        //TODO rename arguments
        Element.enterText(AdminstrationPage.input_Parameter, "Parameter", arg1);
        Element.javaScriptClick(AdminstrationPage.btn_Submit, "submit");
    }

    @When("^Verify in edit system parameter \"([^\"]*)\",\"([^\"]*)\",\"([^\"]*)\" label \\$ close save button is present$")
    public void verifyInEditSystemParameterLabelCloseSaveButtonIsPresent(String arg1, String arg2, String arg3) throws Throwable {
        //TODO rename arguments
        Element.javaScriptClick(AdminstrationPage.img_Edit, "Edit");
        String label1 = driver.findElement(By.xpath("(//label[text()='Parameter'])[2]")).getText().trim();
        String label2 = driver.findElement(By.xpath("//label[text()='Value']")).getText().trim();
        String label3 = driver.findElement(By.xpath("//label[text()='Description']")).getText().trim();
        assertEquals(label1, arg1);
        assertEquals(label2, arg2);
        assertEquals(label3, arg3);
        boolean save = Element.IsDisplayed(AdminstrationPage.btn_Save);
        boolean close = Element.IsDisplayed(AdminstrationPage.btn_Close);
        assertTrue(save && close);
        Element.javaScriptClick(AdminstrationPage.btn_Close, "close");
    }

    @When("^Update the parameter \"([^\"]*)\"$")
    public void updateTheParameter(String arg1) throws Throwable {
        //TODO rename arguments
        //WebDriverWait wait=new WebDriverWait(driver,30);
        //wait.until(ExpectedConditions.elementToBeClickable(AdminstrationPage.input_Parameter));
        Element.javaScriptClick(AdminstrationPage.img_Edit, "Edit");

        Element.clearText(AdminstrationPage.input_value);
        Element.enterText(AdminstrationPage.input_value, "Value", arg1);
        Element.javaScriptClick(AdminstrationPage.btn_Save, "save");
    }

    @When("^Navigate To Reports Tab$")
    public void navigateToReportsTab() throws Throwable {
        Element.click(AdminstrationPage.tab_Reports, "Reports");
    }

    @Then("^verify delete button is enabled$")
    public void verifyDeleteButtonIsEnabled() throws Throwable {
        Constants.Number = Element.getText(AdminstrationPage.table_ReportId);
        Element.click(AdminstrationPage.btn_delete, "Delete");
        Element.click(AdminstrationPage.btn_ok, "ok");
        List<WebElement> list = Element.GetListOfAllElements(AdminstrationPage.table_ReportId1);
        boolean flag = true;
        for (WebElement x : list) {
            if (x.getText().equals(Constants.Number)) {
                flag = false;
                break;
            }
        }
        assertTrue(flag);
    }

    @When("^SearchforUsers \"([^\"]*)\",\"([^\"]*)\" in ManageSubscribers$")
    public void searchForUsersInManageSubscribers(String userName, String inGroup) throws Throwable {
        Element.enterText(AdminstrationPage.input_UserName, "UserName", userName);
        Element.select(AdminstrationPage.ddn_InGroup, "InGroup", inGroup);
        Element.click(AllDisclosuresPage.button_Search, "search");
    }

    @Then("^verify matchinguser \"([^\"]*)\" is displayed$")
    public void verifyMatchingUserIsDisplayed(String userName) throws Throwable {
        String name = Element.getText(AdminstrationPage.table_name);
        assertTrue(userName.equalsIgnoreCase(name));
        Element.click(AdminstrationPage.table_name, "table_name");
    }

    @Then("^subscribe \"([^\"]*)\"$")
public void subscribe(String name) throws Throwable {
        List<WebElement> checkbox = driver.findElements(AdminstrationPage.checkBox_TableSubscriber1);
        List<WebElement> queuenames = driver.findElements(AdminstrationPage.table_name_Subscriber1);
        for (int i = 0; i < queuenames.size(); i++) {
            int m = i + 1;
            String text = queuenames.get(i).getText();
            if (text.equalsIgnoreCase(name)) {
                checkbox.get(i).click();
            }
            if (name.equals(" ")) {
                checkbox.get(i).click();
                Element.click(AdminstrationPage.btn_subscribe, "subscribe");
            }
        }
        Element.click(AdminstrationPage.btn_subscribe, "subscribe");
    }

    @Then("^unsubscribe \"([^\"]*)\"$")
public void unsubscribe(String name) throws Throwable {
        List<WebElement> checkbox = driver.findElements(AdminstrationPage.checkBox_TableUnSubscriber1);
        List<WebElement> queuenames = driver.findElements(AdminstrationPage.table_name_UnSubscriber1);
        for (int i = 0; i < queuenames.size(); i++) {
            String text = queuenames.get(i).getText();
            if (text.equalsIgnoreCase(name)) {
                checkbox.get(i).click();
            }
            if (name.equals("")) {
                checkbox.get(i).click();
                Element.click(AdminstrationPage.btn_Unsubscribe, "Unsubscribe,");
            }
        }
        Element.click(AdminstrationPage.btn_Unsubscribe, "Unsubscribe,");
    }

}
