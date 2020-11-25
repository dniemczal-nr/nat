package com.netreveal.pages.historicalAlertPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;

public class HistoricalAmlAlertDetailsPage extends CommonNetRevealPage<HistoricalAmlAlertDetailsPage> {

    public static HistoricalAmlAlertDetailsPage initHistoricalAmlAlertDetailsPage() {
        return new HistoricalAmlAlertDetailsPage().get();
    }

    public void goToScreenFromAssembleAndViewAlertInformationSection(String buttonName) {
        waits.waitForElementToBeClickableAndClick(By.xpath("//span[contains(@id,'AlertInformation')][text()='"
                + buttonName + "']"));
    }
}