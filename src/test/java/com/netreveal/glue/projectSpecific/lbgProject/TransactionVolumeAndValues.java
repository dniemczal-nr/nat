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
import io.cucumber.java.en.Then;


public class TransactionVolumeAndValues extends Common {

    @Then("^verify RunTransactionVolumesAndValuesReport And MatchingTransaction sections are present$")
    public void verifyRunTransactionVolumesAndValuesReportAndMatchingTransactionsectionsarepresent()
            throws Throwable {
        assertTrue(Element.isDisplayed(TransactionsPage.Transactions_Volumes_and_Values_Report));
        assertTrue(Element.isDisplayed(TransactionsPage.Matching_Transactions));

    }

    @Then("^verify RunReport is present$")
    public void verifyRunReportispresent() throws Throwable {
        assertTrue(Element.isDisplayed(TransactionsPage.button_RunReport));

    }

    @Then("^verify report is displayed in Matching Transactions section list view$")
    public void verifyReportIsDisplayedInMatchingTransactionsSectionListView() throws Throwable {
        Element.click(TransactionsPage.button_RunReport, "RunReport");
        assertTrue(Element.isDisplayed(TransactionsPage.Tabel_Header_Month));
        assertTrue(Element.isDisplayed(TransactionsPage.Button_Export_CSV));

    }

    @Then("^verify Matching Transation Columns are available$")
    public void verifyMatchingTransactionColumnsAreAvailable() throws Throwable {
        List<WebElement> Elements = driver.findElements(By.xpath("//tr[@id='sort13561_HeaderRow']//th"));
        String [] expected = {"Month", "Sub-Instrument", "Transaction Type Code", "Transaction Type Desc",
                "Credit or Debit", "Sum Volumes", "Sum Value"};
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
    public void verifyListViewIsSortedBySubInstrumentInAscendingOrderAndTheSectionNotAllowToChangeSortOrder()
            throws Throwable {
        System.out.println("Test");

    }

}
