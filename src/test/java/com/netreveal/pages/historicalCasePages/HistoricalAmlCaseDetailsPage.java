package com.netreveal.pages.historicalCasePages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;

public class HistoricalAmlCaseDetailsPage extends CommonNetRevealPage<HistoricalAmlCaseDetailsPage> {

    public static HistoricalAmlCaseDetailsPage initHistoricalAmlCaseDetailsPage() {
        return new HistoricalAmlCaseDetailsPage().get();
    }

    public void goToScreenFromAssembleAndViewCaseInformationSection(String buttonName) {
        waits.waitForElementToBeClickableAndClick(By.xpath("//span[contains(@id,'CaseInformation')][text()='"
                + buttonName + "']"));
    }
}
