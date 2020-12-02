package com.netreveal.pages.customerPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import static com.netreveal.support.ScenarioDataContainer.Property.*;

public class HistoricalCorporateCustomerSummaryPage extends CommonNetRevealPage<HistoricalCorporateCustomerSummaryPage>
{

    @FindBy(xpath = "//div[contains(@id,'outerSection')][contains(@id,'Bio')]")
    private WebElement companyOverviewSection;

    @FindBy(xpath = "//span[contains(@class,'field')][contains(@class,'ID')]")
    private WebElement customerIdValue;

    @FindBy(xpath = "//span[contains(@class,'field')][contains(@class,'name')]")
    private WebElement customerNameValue;

    public static HistoricalCorporateCustomerSummaryPage initHistoricalCorporateCustomerSummaryPage() {
        return new HistoricalCorporateCustomerSummaryPage().get();
    }

    public boolean isPageTitleCorrect() {
        return getHeader().getText().contains("Historical Customer Summary");
    }

    public boolean isCompanyOverviewSectionPresent() {
        return utils.isElementPresent(companyOverviewSection);
    }

    public boolean isStoredValueEqualToActualValue(String value) throws Exception {
        switch (value) {
            case "Customer ID":
                return scenarioDataContainer.getValue(customerId).toLowerCase()
                        .equals(customerIdValue.getText().toLowerCase());
            case "Customer Name":
                return scenarioDataContainer.getValue(customerName).toLowerCase()
                        .equals(customerNameValue.getText().toLowerCase());
            default:
                return false;
        }
    }
}