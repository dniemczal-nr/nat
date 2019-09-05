package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CorporateCustomerSummaryPage extends CommonNetRevealPage<CorporateCustomerSummaryPage> {
    public static CorporateCustomerSummaryPage initCorporateCustomerSummaryPage() {
        return new CorporateCustomerSummaryPage().get();
    }

    @FindBy(id = "EIM_CustBioSummaryCorporateEIM_SctnBioSummary_1_viewFullCorpDetails0_spanicon")
    private WebElement viewFullDetails;

    public void openFullDetailsView() {
        viewFullDetails.click();
    }

    public boolean isFieldVisible(String field) {
        return driver.findElement(By.xpath("//form[@name=\"EIM_FullCustomerRecordCorporateForm\"]"
                + "//label[contains(text(),\"" + field + "\")]")).isDisplayed();
    }
}
