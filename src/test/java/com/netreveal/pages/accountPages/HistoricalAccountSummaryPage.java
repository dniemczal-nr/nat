package com.netreveal.pages.accountPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import static com.netreveal.support.ScenarioDataContainer.Property.*;

public class HistoricalAccountSummaryPage extends CommonNetRevealPage<HistoricalAccountSummaryPage> {

    @FindBy(xpath = "//div[contains(@id,'outerSection')][contains(@id,'AccountSummary')]")
    private WebElement historicalAccountSummarySection;

    @FindBy(xpath = "//span[contains(@class,'field')][contains(@class,'Id')]")
    private WebElement accountIdValue;

    @FindBy(xpath = "//span[contains(@class,'field')][contains(@class,'AccountName')]")
    private WebElement accountNameValue;

    public static HistoricalAccountSummaryPage initHistoricalAccountSummaryPage() {
        return new HistoricalAccountSummaryPage().get();
    }

    public boolean isPageTitleCorrect() {
        return getHeader().getText().contains("Historical Account Summary");
    }

    public boolean isHistoricalAccountSummarySectionPresent() {
        return utils.isElementPresent(historicalAccountSummarySection);
    }

    public boolean isStoredValueEqualToActualValue(String value) throws Exception {
        switch (value) {
            case "Account ID":
                return scenarioDataContainer.getValue(accountId).toLowerCase()
                        .equals(accountIdValue.getText().toLowerCase());
            case "Account Name":
                return scenarioDataContainer.getValue(accountName).toLowerCase()
                        .equals(accountNameValue.getText().toLowerCase());
            default:
                return false;
        }
    }
}