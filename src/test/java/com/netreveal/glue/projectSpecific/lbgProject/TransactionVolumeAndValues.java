package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.assertTrue;

import java.util.List;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

//import com.netreveal.pageobjects.HomePage;
//import com.netreveal.pageobjects.TransactionsPage;
//import com.netreveal.resuable.Element;
//
//import commonFunctions.Common;
//import cucumber.api.java.en.Then;

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;


public class TransactionVolumeAndValues extends Common {

    @Then("^verify RunTransactionVolumesAndValuesReport And MatchingTransaction sections are present$")
    public void verify_RunTransactionVolumesAndValuesReport_And_MatchingTransaction_sections_are_present()
            throws Throwable {
        assertTrue(Element.IsDisplayed(TransactionsPage.Transactions_Volumes_and_Values_Report));
        assertTrue(Element.IsDisplayed(TransactionsPage.Matching_Transactions));

    }

    @Then("^verify RunReport is present$")
    public void verify_RunReport_is_present() throws Throwable {
        assertTrue(Element.IsDisplayed(TransactionsPage.button_RunReport));

    }

    @Then("^verify report is displayed in Matching Transactions section list view$")
    public void verify_report_is_displayed_in_Matching_Transactions_section_list_view() throws Throwable {
        Element.click(TransactionsPage.button_RunReport, "RunReport");
        assertTrue(Element.IsDisplayed(TransactionsPage.Tabel_Header_Month));
        assertTrue(Element.IsDisplayed(TransactionsPage.Button_Export_CSV));

    }

    @Then("^verify Matching Transation Columns are available$")
    public void verify_Matching_Transation_Columns_are_available() throws Throwable {
        List<WebElement> Elements = driver.findElements(By.xpath("//tr[@id='sort13561_HeaderRow']//th"));
        String expected[] = { "Month", "Sub-Instrument", "Transaction Type Code", "Transaction Type Desc",
                "Credit or Debit", "Sum Volumes", "Sum Value" };
        int count = 0;
        for (int i = 0; i < Elements.size(); i++) {
            for (int j = 0; j < expected.length; j++) {
                if (Elements.get(i).getText().equalsIgnoreCase(expected[j])) {
                    count++;
                }
            }
        }
        if (count == 7) {
            assertTrue(true);
        } else {
            assertTrue(false);
        }
    }

    @Then("^verify List view is sorted by Sub Instrument?in Ascending order and?The section not allow to change sort order?$")
    public void verify_List_view_is_sorted_by_Sub_Instrument_in_Ascending_order_and_The_section_not_allow_to_change_sort_order()
            throws Throwable {
        System.out.println("Test");

    }

}
