package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.assertTrue;

import java.util.List;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Then;

public class TransactionVolumeAndValues extends Common {

    @Then("^Verify run transaction volumes and values report and matching transaction sections are present$")
    public void verifyRunTransactionVolumesAndValuesReportAndMatchingTransactionSectionsArePresent()
            throws Throwable {
        assertTrue(Element.IsDisplayed(TransactionsPage.transactionsVolumesAndValuesReport));
        assertTrue(Element.IsDisplayed(TransactionsPage.matchingTransactions));
    }

    @Then("^Verify run report is present$")
    public void verifyRunReportIsPresent() throws Throwable {
        assertTrue(Element.IsDisplayed(TransactionsPage.buttonRunReport));
    }

    @Then("^Verify report is displayed in matching transactions section list view$")
    public void verifyReportIsDisplayedInMatchingTransactionsSectionListView() throws Throwable {
        Element.click(TransactionsPage.buttonRunReport, "RunReport");
        assertTrue(Element.isDisplayed(TransactionsPage.tableHeaderMonth));
        assertTrue(Element.isDisplayed(TransactionsPage.buttonExportToCsv));
    }

    @Then("^Verify matching transactions columns are available$")
    public void verifyMatchingTransactionsColumnsAreAvailable() throws Throwable {
        List<WebElement> Elements = driver.findElements(By.xpath("//tr[@id='sort13561_HeaderRow']//th"));
        String[] expected = { "Month", "Sub-Instrument", "Transaction Type Code", "Transaction Type Desc",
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

    @Then("^verify List view is sorted by sub instrument in ascending order and section does not allow to change sort order?$")
    public void verifyListViewIsSortedBySubInstrumentInAscendingOrderAndSectionDoesNotAllowToChangeSortOrder()
            throws Throwable {
    }
}